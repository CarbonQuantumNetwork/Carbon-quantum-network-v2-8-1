// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CARBON QUANTUM NETWORK (V2.8.1 - AUDIT REMEDIATION DRAFT)
 * @notice Audit-remediation draft. Zero global workQueue; bounded direct 5-level sync:
 *   1. Zero-Queue Architecture: Every new position updates at most 5 uplines synchronously in the same tx
 *      The implementation bounds parent advancement and aggregates re-topups. Gas must still be measured
 *      with Foundry against worst-case token/router behavior; this is not a production certification.
 *   2. 3 Pools: Pool 1 ($106), Pool 2 ($530), Pool 3 ($2,120) with 3x5 Ternary BFS Matrix (363 team + 1 root).
 *   3. Per-Rank Fresh Cycle & Zero Permanent Expiry:
 *      - Rank 0 has 0% payout and no expiry timer.
 *      - Achieving a new rank settles previous rank accrued payout at exact timestamp, closes previous rank,
 *        and starts a fresh cycle (200 days for Rank 1; 240 days for Ranks 2-5).
 *      - Completing 200/240 days pauses payout for that rank without expiring the ID; achieving the next rank
 *        at any future time resumes payout with a fresh 240-day cycle.
 *      - Permanent Inactive state applies ONLY after Pool 3 Rank 5 completes 240 days, renewable externally
 *        via renewPool3Rank5() with $2,120 USDT ($2,000 Vault + $60 Creator + $60 Buyback/Burn).
 *   4. Rank 1 Capping-Free 100% Cash: $0.65/day (P1), $3.50/day (P2), $14.00/day (P3) for 200 days.
 *   5. Ranks 2-5 Vault-Only Re-Topup (3x Capping Reset): Re-Topups spawn NO new IDs; 94.34% stays in Vault
 *      to reset 3x capping limit while 6% splits 50:50 Creator & Buyback/Burn.
 *   6. Separate Genesis Reserve ($2,756.00 USDT) funding gate before public registrations open.
 */

interface IERC20 {
    function transfer(address to, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
}

interface IPancakeFactory {
    function getPair(address tokenA, address tokenB) external view returns (address pair);
}

interface IPancakePair {
    function token0() external view returns (address);
    function token1() external view returns (address);
    function price0CumulativeLast() external view returns (uint256);
    function price1CumulativeLast() external view returns (uint256);
    function getReserves() external view returns (uint112 reserve0, uint112 reserve1, uint32 blockTimestampLast);
}

interface IPancakeRouter02 {
    function factory() external view returns (address);
    function swapExactTokensForTokensSupportingFeeOnTransferTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external;
}

contract CarbonQuantumMatrixV2_8 {

    IERC20 public constant USDT = IERC20(0x55d398326f99059fF775485246999027B3197955);
    IPancakeRouter02 public constant ROUTER = IPancakeRouter02(0x10ED43C718714eb63d5aA57B78B54704E256024E);
    address public constant DEAD_WALLET = 0x000000000000000000000000000000000000dEaD;
    address public constant CREATOR_WALLET = 0x07197FCa4179e3432077b024053E9257aeF6E97F;
    address public constant ROOT_WALLET = 0x8f789A4E2F43085b2b9d04c483D1f8bE01F4209F;

    IERC20 public immutable CARBON;
    IPancakePair public dexPair;
    address public guardian;
    bool public registrationsPaused;
    bool public genesisReserveFunded;
    uint256 private unlocked = 1;

    uint256 public constant RANK1_CYCLE_DURATION = 200 days;
    uint256 public constant HIGHER_RANK_CYCLE_DURATION = 240 days;
    uint256 public constant GENESIS_RESERVE_REQUIRED = 2756 * 10**18;
    uint256 public constant BUYBACK_THRESHOLD = 5 * 10**18;
    uint256 public constant MAX_BUYBACK_PER_TX = 50 * 10**18;
    uint256 public constant TWAP_MIN_PERIOD = 10 minutes;
    uint256 public constant TWAP_MAX_STALENESS = 6 hours;

    uint256 public buybackBuffer;
    uint256 public totalUsers;

    // TWAP State
    uint256 public priceCumulativeLast;
    uint32 public blockTimestampLast;
    uint256 public lastTwapUpdateTimestamp;
    uint256 public twapCarbonPerUsdt;

    // Strict Separated Accounting Ledger
    struct GlobalLedger {
        uint256 totalExternalNetInflow;
        uint256 totalInternalVaultRetention;
        uint256 totalInternalUpgradeVolume;
        uint256 totalCashPaidOut;
        uint256 totalAccruedCashLiability;
        uint256 totalReTopupReserveLiability;
        uint256 totalUpgradeReserveLiability;
        uint256 totalCappingResets;
        uint256 totalPoolUpgrades;
        uint256 totalPool3Renewals;
        uint256 totalProtocolFeesPaid;
    }

    GlobalLedger public ledger;

    struct UserProfile {
        uint256 userId;
        address wallet;
        address sponsor;
        string username;
        uint256 directCount;
        bool isActive;
    }

    struct Position {
        uint256 posId;
        address owner;
        uint8 pool;
        uint8 rank;
        uint256 rankStartTime;
        uint256 lastClaimTime;
        uint256 pendingPayout;
        uint256 totalCashAccruedInPool;
        uint256 activeCapLimit;
        uint256 upgradeReserve;
        uint256 reTopupReserve;
        uint256 cappingResetsDone;
        uint256 parentPosId;
        uint256[] children;
        uint256[5] levelCounts;
        bool isPermanentlyInactive;
    }

    mapping(address => UserProfile) public users;
    mapping(string => address) public usernameToAddress;
    mapping(uint256 => address) public idToAddress;
    mapping(uint8 => mapping(address => uint256[])) public userPoolPositions;

    mapping(uint8 => mapping(address => bool)) public hasPoolPosition;
    mapping(uint8 => mapping(uint256 => bool)) public hasUpgradedFromPool;
    mapping(uint8 => Position[]) public poolPositions;
    mapping(uint8 => uint256) public queueHead;

    uint256[4] public poolEntryFee = [0, 106e18, 530e18, 2120e18];
    uint256[4] public poolFeeCut = [0, 6e18, 30e18, 120e18];
    uint8[6] public directReq = [0, 3, 4, 5, 6, 10];
    uint256[6] public levelCap = [0, 3, 9, 27, 81, 243];

    event GenesisReserveFunded(address indexed funder, uint256 amount);
    event Registered(uint256 indexed userId, address indexed user, string username, address indexed sponsor);
    event PositionCreated(uint8 indexed pool, uint256 indexed posId, address indexed user, bool isRenewal);
    event RankUpgraded(uint8 indexed pool, uint256 indexed posId, uint8 newRank);
    event CappingReset(uint8 indexed pool, uint256 indexed posId, uint256 newCapLimit);
    event CappingResetsProcessed(uint8 indexed pool, uint256 indexed posId, uint256 resetCount, uint256 totalFee);
    event PoolUpgraded(uint8 indexed fromPool, uint8 indexed toPool, uint256 indexed posId, address user);
    event Pool3Renewed(uint256 indexed oldPosId, uint256 indexed newPosId, address indexed user);
    event PayoutClaimed(address indexed user, uint256 amount);
    event BuybackExecuted(uint256 usdtSpent);
    event TwapUpdated(uint256 twapPrice);
    event RegistrationsPausedChanged(bool isPaused);
    event GuardianRenounced();

    modifier nonReentrant() {
        require(unlocked == 1, "Reentrancy locked");
        unlocked = 0;
        _;
        unlocked = 1;
    }

    modifier whenRegistrationsOpen() {
        require(genesisReserveFunded, "Genesis reserve not funded");
        require(!registrationsPaused, "New registrations paused");
        _;
    }

    modifier onlyGuardian() {
        require(msg.sender == guardian && guardian != address(0), "Not guardian");
        _;
    }

    constructor(address _carbonToken) {
        require(_carbonToken != address(0), "Invalid token");
        CARBON = IERC20(_carbonToken);
        guardian = msg.sender;

        // Initialize Genesis Root ID #1 (FortuneBloom) across all 3 pools
        totalUsers = 1;
        users[ROOT_WALLET] = UserProfile(1, ROOT_WALLET, address(0), "FortuneBloom", 0, true);
        usernameToAddress["FortuneBloom"] = ROOT_WALLET;
        idToAddress[1] = ROOT_WALLET;

        for (uint8 p = 1; p <= 3; p++) {
            _enqueueNewPosition(p, ROOT_WALLET, false);
        }
    }

    function fundGenesisReserve() external nonReentrant {
        require(!genesisReserveFunded, "Already funded");
        _safeTransferFrom(USDT, msg.sender, address(this), GENESIS_RESERVE_REQUIRED);

        uint256 totalFees = poolFeeCut[1] + poolFeeCut[2] + poolFeeCut[3];
        uint256 netVault = GENESIS_RESERVE_REQUIRED - totalFees;
        ledger.totalExternalNetInflow += netVault;
        _distributeProtocolFee(totalFees);

        genesisReserveFunded = true;
        emit GenesisReserveFunded(msg.sender, GENESIS_RESERVE_REQUIRED);
    }

    function setDexPair(address _pair) external onlyGuardian {
        require(_pair != address(0), "Invalid pair");
        IPancakePair pair = IPancakePair(_pair);
        address t0 = pair.token0();
        address t1 = pair.token1();

        require(
            (t0 == address(USDT) && t1 == address(CARBON)) ||
            (t0 == address(CARBON) && t1 == address(USDT)),
            "Pair must contain USDT and CARBON"
        );

        address expectedPair = IPancakeFactory(ROUTER.factory()).getPair(address(USDT), address(CARBON));
        require(expectedPair == _pair, "Pair mismatch with PancakeFactory");

        dexPair = pair;
        (, , uint32 ts) = pair.getReserves();
        blockTimestampLast = ts;
        lastTwapUpdateTimestamp = 0;
        twapCarbonPerUsdt = 0;
        priceCumulativeLast = (t0 == address(USDT))
            ? pair.price0CumulativeLast()
            : pair.price1CumulativeLast();
    }

    function setRegistrationsPaused(bool _state) external onlyGuardian {
        registrationsPaused = _state;
        emit RegistrationsPausedChanged(_state);
    }

    function renounceGuardian() external onlyGuardian {
        // Do not silently reopen registrations during renunciation.
        // A paused contract must be deliberately unpaused before renouncing.
        require(!registrationsPaused, "Unpause before renouncing");
        guardian = address(0);
        emit GuardianRenounced();
    }

    function isActiveMember(address user) external view returns (bool) {
        return users[user].isActive;
    }

    function _currentCumulativePrice() internal view returns (uint256 priceCumulative, uint32 blockTimestamp) {
        blockTimestamp = uint32(block.timestamp);
        bool usdtIsToken0 = dexPair.token0() == address(USDT);

        priceCumulative = usdtIsToken0
            ? dexPair.price0CumulativeLast()
            : dexPair.price1CumulativeLast();

        (uint112 reserve0, uint112 reserve1, uint32 tsLast) = dexPair.getReserves();

        if (tsLast != blockTimestamp && reserve0 > 0 && reserve1 > 0) {
            uint32 timeElapsed = blockTimestamp - tsLast;

            uint256 priceUQ = usdtIsToken0
                ? (uint256(reserve1) << 112) / uint256(reserve0)
                : (uint256(reserve0) << 112) / uint256(reserve1);

            priceCumulative += priceUQ * timeElapsed;
        }
    }

    function updateTwap() public {
        if (address(dexPair) == address(0)) return;

        (uint256 priceCumulative, uint32 blockTimestamp) = _currentCumulativePrice();
        uint32 timeElapsed = blockTimestamp - blockTimestampLast;

        if (timeElapsed >= TWAP_MIN_PERIOD) {
            uint256 avgPriceUQ = (priceCumulative - priceCumulativeLast) / timeElapsed;
            twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112;

            priceCumulativeLast = priceCumulative;
            blockTimestampLast = blockTimestamp;
            lastTwapUpdateTimestamp = block.timestamp;

            emit TwapUpdated(twapCarbonPerUsdt);
        }
    }

    function activateAccount(string calldata _username, address _sponsor)
        external
        nonReentrant
        whenRegistrationsOpen
    {
        require(!users[msg.sender].isActive, "Already active");
        require(bytes(_username).length >= 3 && bytes(_username).length <= 20, "Invalid username");
        require(usernameToAddress[_username] == address(0), "Username taken");
        require(users[_sponsor].isActive, "Invalid sponsor");

        _safeTransferFrom(USDT, msg.sender, address(this), poolEntryFee[1]);

        uint256 netVault = poolEntryFee[1] - poolFeeCut[1];
        ledger.totalExternalNetInflow += netVault;
        _distributeProtocolFee(poolFeeCut[1]);

        totalUsers++;

        users[msg.sender] = UserProfile(
            totalUsers,
            msg.sender,
            _sponsor,
            _username,
            0,
            true
        );

        usernameToAddress[_username] = msg.sender;
        idToAddress[totalUsers] = msg.sender;

        users[_sponsor].directCount++;

        // Direct synchronous rank evaluation on sponsor's Pool 1 position (index 0)
        if (userPoolPositions[1][_sponsor].length > 0) {
            _processRankEvaluation(1, userPoolPositions[1][_sponsor][0]);
        }

        _enqueueNewPosition(1, msg.sender, false);
        _distributeSequentialToken(1, msg.sender);

        emit Registered(totalUsers, msg.sender, _username, _sponsor);
    }

    /**
     * @notice External Renewal ONLY for Pool 3 Rank 5 after its 240-day cycle completes ($2,120 USDT)
     */
    function renewPool3Rank5(uint256 _posId)
        external
        nonReentrant
        whenRegistrationsOpen
    {
        require(_posId < poolPositions[3].length, "Invalid posId");

        Position storage pos = poolPositions[3][_posId];

        require(pos.owner == msg.sender, "Not position owner");
        require(pos.rank == 5, "Only Rank 5 eligible for renewal");

        _lockCheckpointIterative(3, _posId);

        require(pos.isPermanentlyInactive, "240-day cycle not yet completed");

        _safeTransferFrom(USDT, msg.sender, address(this), poolEntryFee[3]);

        uint256 netVault = poolEntryFee[3] - poolFeeCut[3];

        ledger.totalExternalNetInflow += netVault;
        ledger.totalPool3Renewals++;

        _distributeProtocolFee(poolFeeCut[3]);

        // Prevent duplicate renewal from the same expired slot by marking rank = 6
        pos.rank = 6;

        uint256 newPosId = _enqueueNewPosition(3, msg.sender, true);

        _distributeSequentialToken(3, msg.sender);

        emit Pool3Renewed(_posId, newPosId, msg.sender);
    }

    /**
     * @notice Optional permissionless batch sync to checkpoint accrued earnings or trigger auto-upgrades
     */
    function batchSyncPositions(uint8[] calldata _pools, uint256[] calldata _posIds)
        external
        nonReentrant
    {
        require(_pools.length == _posIds.length && _pools.length <= 20, "Invalid batch length");

        for (uint256 i = 0; i < _pools.length; i++) {
            uint8 p = _pools[i];
            uint256 id = _posIds[i];

            if (p >= 1 && p <= 3 && id < poolPositions[p].length) {
                _lockCheckpointIterative(p, id);
            }
        }
    }

    /**
     * @notice Direct 24/7 User Claim — NEVER blocked by queue backlogs or emergency registration pause
     */
    function claimPosition(uint8 _pool, uint256 _posId) external nonReentrant {
        require(_pool >= 1 && _pool <= 3, "Invalid pool");
        require(_posId < poolPositions[_pool].length, "Invalid posId");

        Position storage pos = poolPositions[_pool][_posId];

        require(pos.owner == msg.sender, "Not position owner");

        _lockCheckpointIterative(_pool, _posId);

        uint256 payout = pos.pendingPayout;
        require(payout > 0, "Nothing to claim");

        pos.pendingPayout = 0;

        ledger.totalAccruedCashLiability -= payout;
        ledger.totalCashPaidOut += payout;

        // Full Protected-Reserve Claim Guard
        uint256 remainingProtected =
            ledger.totalAccruedCashLiability +
            ledger.totalReTopupReserveLiability +
            ledger.totalUpgradeReserveLiability +
            buybackBuffer;

        require(
            USDT.balanceOf(address(this)) >= payout + remainingProtected,
            "Protected reserve solvency guard"
        );

        _safeTransfer(USDT, msg.sender, payout);

        emit PayoutClaimed(msg.sender, payout);
    }

    /**
     * @notice O(1) BFS placement + Direct Bounded 5-Level Synchronous Upline Rank Evaluation
     */
    function _enqueueNewPosition(uint8 _pool, address _user, bool _isRenewal)
        internal
        returns (uint256 newPosId)
    {
        Position[] storage list = poolPositions[_pool];

        newPosId = list.length;
        uint256 parentId = type(uint256).max;

        if (newPosId > 0) {
            uint256 head = queueHead[_pool];

            // In a sequential 3-ary BFS, at most the current tail parent can become full
            // between insertions. Advance by no more than one slot per insertion.
            if (list[head].children.length == 3) {
                head++;
            }

            require(head < newPosId, "BFS parent unavailable");
            require(list[head].children.length < 3, "BFS invariant violated");

            queueHead[_pool] = head;
            parentId = head;

            list[head].children.push(newPosId);
        }

        uint256[5] memory emptyCounts;
        uint256[] memory emptyChildren;

        list.push(Position({
            posId: newPosId,
            owner: _user,
            pool: _pool,
            rank: 0,
            rankStartTime: 0,
            lastClaimTime: 0,
            pendingPayout: 0,
            totalCashAccruedInPool: 0,
            activeCapLimit: poolEntryFee[_pool] * 3,
            upgradeReserve: 0,
            reTopupReserve: 0,
            cappingResetsDone: 0,
            parentPosId: parentId,
            children: emptyChildren,
            levelCounts: emptyCounts,
            isPermanentlyInactive: false
        }));

        bool firstTimeInPool = !hasPoolPosition[_pool][_user];

        if (firstTimeInPool && _pool > 1) {
            _settlePreviousPoolOnNextOpen(_pool - 1, _user);
        }

        hasPoolPosition[_pool][_user] = true;
        userPoolPositions[_pool][_user].push(newPosId);

        emit PositionCreated(_pool, newPosId, _user, _isRenewal);

        // Bounded O(1) Loop: Strictly max 5 upline levels updated synchronously
        uint256 curr = parentId;

        for (uint8 lvl = 0; lvl < 5 && curr != type(uint256).max; lvl++) {
            list[curr].levelCounts[lvl]++;

            _processRankEvaluation(_pool, curr);

            curr = list[curr].parentPosId;
        }
    }

    function _settlePreviousPoolOnNextOpen(uint8 _prevPool, address _user) internal {
        uint256[] storage prevIds = userPoolPositions[_prevPool][_user];

        uint256 count = prevIds.length > 5 ? 5 : prevIds.length;

        for (uint256 i = 0; i < count; i++) {
            _lockCheckpointIterative(_prevPool, prevIds[i]);
        }
    }

    function _processRankEvaluation(uint8 _pool, uint256 _posId) internal {
        Position storage pos = poolPositions[_pool][_posId];

        if (pos.isPermanentlyInactive || pos.rank > 5) return;

        uint8 targetRank = pos.rank;

        for (uint8 r = pos.rank + 1; r <= 5; r++) {
            if (pos.levelCounts[r - 1] >= levelCap[r]) {
                if (_pool == 1 && users[pos.owner].directCount < directReq[r]) {
                    break;
                }

                targetRank = r;
            } else {
                break;
            }
        }

        if (targetRank > pos.rank) {
            // Settle any pending accrual from previous rank before switching to new rank
            if (pos.rank > 0) {
                _lockCheckpointIterative(_pool, _posId);
            }

            // Close old rank and start fresh 200d or 240d cycle
            pos.rank = targetRank;
            pos.rankStartTime = block.timestamp;
            pos.lastClaimTime = block.timestamp;

            emit RankUpgraded(_pool, _posId, targetRank);
        }
    }

    function _getRankCycleDuration(uint8 _rank) internal pure returns (uint256) {
        return (_rank == 1) ? RANK1_CYCLE_DURATION : HIGHER_RANK_CYCLE_DURATION;
    }

    function _lockCheckpointIterative(uint8 _pool, uint256 _posId) internal {
        Position storage pos = poolPositions[_pool][_posId];

        if (
            pos.rank == 0 ||
            pos.rank > 5 ||
            pos.lastClaimTime == 0 ||
            pos.isPermanentlyInactive
        ) return;

        uint256 cycleDur = _getRankCycleDuration(pos.rank);
        uint256 endTime = pos.rankStartTime + cycleDur;

        uint256 effectiveNow = block.timestamp > endTime
            ? endTime
            : block.timestamp;

        bool nextPoolOpen = (_pool < 3) && hasPoolPosition[_pool + 1][pos.owner];

        if (effectiveNow > pos.lastClaimTime) {
            uint256 elapsed = effectiveNow - pos.lastClaimTime;

            pos.lastClaimTime = effectiveNow;

            (
                uint256 dailyCash,
                uint256 dailyReTopup,
                uint256 dailyUpgrade
            ) = _getRates(_pool, pos.rank, nextPoolOpen);

            uint256 addCash = (dailyCash * elapsed) / 1 days;
            uint256 addReTopup = (dailyReTopup * elapsed) / 1 days;
            uint256 addUpgrade = (dailyUpgrade * elapsed) / 1 days;

            // Process Vault-Only Re-Topup (3x Capping Reset) for Ranks 2-5
            if (pos.rank > 1 && addReTopup > 0) {
                pos.reTopupReserve += addReTopup;
                ledger.totalReTopupReserveLiability += addReTopup;

                uint256 reTopupCost = poolEntryFee[_pool];

                // Arithmetic batch processing replaces one external fee-distribution call per reset.
                uint256 resetCount = pos.reTopupReserve / reTopupCost;

                if (resetCount != 0) {
                    uint256 grossDebit = resetCount * reTopupCost;
                    uint256 totalFee = resetCount * poolFeeCut[_pool];
                    uint256 retainedVault = grossDebit - totalFee;

                    pos.reTopupReserve -= grossDebit;
                    ledger.totalReTopupReserveLiability -= grossDebit;

                    pos.cappingResetsDone += resetCount;
                    ledger.totalCappingResets += resetCount;

                    ledger.totalInternalVaultRetention += retainedVault;

                    pos.activeCapLimit += (grossDebit * 3);

                    _distributeProtocolFee(totalFee);

                    emit CappingReset(_pool, _posId, pos.activeCapLimit);
                    emit CappingResetsProcessed(_pool, _posId, resetCount, totalFee);
                }
            }

            // Enforce 3x Capping ONLY on Ranks 2-5
            if (pos.rank > 1) {
                if (pos.totalCashAccruedInPool + addCash > pos.activeCapLimit) {
                    addCash = pos.activeCapLimit > pos.totalCashAccruedInPool
                        ? (pos.activeCapLimit - pos.totalCashAccruedInPool)
                        : 0;
                }
            }

            pos.totalCashAccruedInPool += addCash;
            pos.pendingPayout += addCash;
            pos.upgradeReserve += addUpgrade;

            ledger.totalAccruedCashLiability += addCash;
            ledger.totalUpgradeReserveLiability += addUpgrade;
        }

        // Only Pool 3 Rank 5 becomes Permanently Inactive upon completing 240 days
        if (_pool == 3 && pos.rank == 5 && block.timestamp >= endTime) {
            pos.isPermanentlyInactive = true;
        }

        // One-Time Auto-Upgrade from Pool 1 -> Pool 2 and Pool 2 -> Pool 3
        if (_pool < 3) {
            if (
                !hasUpgradedFromPool[_pool][_posId] &&
                !hasPoolPosition[_pool + 1][pos.owner]
            ) {
                uint256 nextCost = poolEntryFee[_pool + 1];

                if (pos.upgradeReserve >= nextCost) {
                    hasUpgradedFromPool[_pool][_posId] = true;

                    pos.upgradeReserve -= nextCost;
                    ledger.totalUpgradeReserveLiability -= nextCost;

                    ledger.totalPoolUpgrades++;

                    uint256 netNextVault = nextCost - poolFeeCut[_pool + 1];

                    ledger.totalInternalUpgradeVolume += netNextVault;

                    _distributeProtocolFee(poolFeeCut[_pool + 1]);

                    _enqueueNewPosition(_pool + 1, pos.owner, false);
                    _distributeSequentialToken(_pool + 1, pos.owner);

                    emit PoolUpgraded(_pool, _pool + 1, _posId, pos.owner);

                    if (pos.upgradeReserve > 0) {
                        uint256 residual = pos.upgradeReserve;

                        pos.upgradeReserve = 0;
                        ledger.totalUpgradeReserveLiability -= residual;

                        pos.pendingPayout += residual;
                        ledger.totalAccruedCashLiability += residual;
                    }
                }
            } else if (pos.upgradeReserve > 0) {
                uint256 residual = pos.upgradeReserve;

                pos.upgradeReserve = 0;
                ledger.totalUpgradeReserveLiability -= residual;

                pos.pendingPayout += residual;
                ledger.totalAccruedCashLiability += residual;
            }
        }
    }

    function _getRates(uint8 _pool, uint8 _rank, bool _nextOpen)
        internal
        pure
        returns (uint256 dailyCash, uint256 dailyReTopup, uint256 dailyUpgrade)
    {
        if (_pool == 1) {
            if (_rank == 1) return (0.65e18, 0, 0);
            if (_rank == 2) return (1.375e18, 1.325e18, 0);

            if (_rank == 3) return _nextOpen
                ? (uint256(4.125e18), uint256(3.975e18), uint256(0))
                : (uint256(3.02e18), uint256(2.65e18), uint256(2.43e18));

            if (_rank == 4) return _nextOpen
                ? (uint256(12.375e18), uint256(11.925e18), uint256(0))
                : (uint256(8.618333333333333333e18), uint256(8.391666666666666667e18), uint256(7.29e18));

            if (_rank == 5) return _nextOpen
                ? (uint256(36.683333333333333333e18), uint256(36.216666666666666667e18), uint256(0))
                : (uint256(25.855e18), uint256(25.175e18), uint256(21.87e18));

        } else if (_pool == 2) {
            if (_rank == 1) return (3.50e18, 0, 0);
            if (_rank == 2) return (5.033333333333333333e18, 4.416666666666666667e18, 0);

            if (_rank == 3) return _nextOpen
                ? (uint256(20.625e18), uint256(19.875e18), uint256(0))
                : (uint256(15.10e18), uint256(13.25e18), uint256(12.15e18));

            if (_rank == 4) return _nextOpen
                ? (uint256(61.875e18), uint256(59.625e18), uint256(0))
                : (uint256(43.091666666666666667e18), uint256(41.958333333333333333e18), uint256(36.45e18));

            if (_rank == 5) return _nextOpen
                ? (uint256(183.416666666666666667e18), uint256(181.083333333333333333e18), uint256(0))
                : (uint256(129.275e18), uint256(125.875e18), uint256(109.35e18));

        } else if (_pool == 3) {
            if (_rank == 1) return (14.00e18, 0, 0);
            if (_rank == 2) return (20.133333333333333333e18, 17.666666666666666667e18, 0);
            if (_rank == 3) return (82.50e18, 79.50e18, 0);
            if (_rank == 4) return (247.50e18, 238.50e18, 0);
            if (_rank == 5) return (733.666666666666666667e18, 724.333333333333333333e18, 0);
        }

        return (0, 0, 0);
    }

    function _distributeProtocolFee(uint256 _fee) internal {
        uint256 half = _fee / 2;

        ledger.totalProtocolFeesPaid += _fee;

        _safeTransfer(USDT, CREATOR_WALLET, half);

        buybackBuffer += (_fee - half);

        if (buybackBuffer >= BUYBACK_THRESHOLD && address(dexPair) != address(0)) {
            updateTwap();

            if (
                twapCarbonPerUsdt == 0 ||
                block.timestamp > lastTwapUpdateTimestamp + TWAP_MAX_STALENESS
            ) {
                return;
            }

            uint256 swapAmount = buybackBuffer > MAX_BUYBACK_PER_TX
                ? MAX_BUYBACK_PER_TX
                : buybackBuffer;

            buybackBuffer -= swapAmount;

            require(USDT.approve(address(ROUTER), swapAmount), "Approve failed");

            address[] memory path = new address[](2);

            path[0] = address(USDT);
            path[1] = address(CARBON);

            uint256 expectedCarbon = (swapAmount * twapCarbonPerUsdt) / 1e18;
            uint256 minOut = (expectedCarbon * 95) / 100;

            try ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(
                swapAmount,
                minOut,
                path,
                DEAD_WALLET,
                block.timestamp
            ) {
                emit BuybackExecuted(swapAmount);
            } catch {
                buybackBuffer += swapAmount;
            }
        }
    }

    function _distributeSequentialToken(uint8 _pool, address _user) internal {
        uint256 posCount = poolPositions[_pool].length;

        bool eligible = (_pool == 1 && posCount <= 199100) ||
                        (_pool == 2 && posCount <= 24900) ||
                        (_pool == 3 && posCount <= 25000);

        if (eligible && CARBON.balanceOf(address(this)) >= 1e18) {
            _safeTransfer(CARBON, _user, 1e18);
        }
    }

    function _safeTransfer(IERC20 token, address to, uint256 value) internal {
        (bool success, bytes memory data) = address(token).call(
            abi.encodeWithSelector(token.transfer.selector, to, value)
        );

        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "SafeTransfer failed"
        );
    }

    function _safeTransferFrom(IERC20 token, address from, address to, uint256 value) internal {
        (bool success, bytes memory data) = address(token).call(
            abi.encodeWithSelector(token.transferFrom.selector, from, to, value)
        );

        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "SafeTransferFrom failed"
        );
    }

    function getPoolPositionCount(uint8 _pool) external view returns (uint256) {
        return poolPositions[_pool].length;
    }

    /// @notice Returns only liabilities already checkpointed in storage.
    /// It does NOT include future or unsynced accrual.
    /// It must not be treated as a forward-looking solvency proof.
    function getRealTimeSolvency() external view returns (
        uint256 contractUsdtBalance,
        uint256 syncedLiabilities,
        uint256 externalNetInflow,
        uint256 internalVaultRetention
    ) {
        uint256 bal = USDT.balanceOf(address(this));

        uint256 synced =
            ledger.totalAccruedCashLiability +
            ledger.totalReTopupReserveLiability +
            ledger.totalUpgradeReserveLiability +
            buybackBuffer;

        return (
            bal,
            synced,
            ledger.totalExternalNetInflow,
            ledger.totalInternalVaultRetention
        );
    }
}

/*
 * V2.8.1 REMEDIATION STATUS — NOT CERTIFIED FOR MAINNET
 *
 * Applied source-level changes:
 * 1. Replaced the BFS parent-selection while-loop with a single-step advancement and invariant checks.
 * 2. Replaced per-reset re-topup while-loop with arithmetic batch accounting and one aggregate fee call.
 * 3. Prevented guardian renunciation from silently unpausing registrations.
 * 4. Clarified that getRealTimeSolvency() reports checkpointed liabilities only,
 *    not future/unsynced liabilities.
 *
 * Mandatory external verification still outstanding:
 * - Compile exact source with solc 0.8.20, optimizer settings and target EVM; resolve every compiler warning.
 * - Foundry unit, fuzz, invariant and adversarial tests for BFS placement, rank transitions, expiry, claims,
 *   renewals, auto-upgrades, all re-topup reset counts, token failures and buyback/TWAP behavior.
 * - Reproduce the 364-position / zero-new-joining / full-claim / full-life-cycle cashflow model.
 * - Prove all unsynced and future liabilities are covered by actual USDT balance,
 *   not merely checkpointed ledgers.
 * - Verify the economic meaning and correctness of every daily rate, cap, internal reserve and fee split.
 * - Worst-case gas test for _enqueueNewPosition(), _lockCheckpointIterative(),
 *   nested auto-upgrade and fee paths.
 * - Independent security audit of the exact final commit.
 *
 * IMPORTANT: This file is a source remediation draft, not a claim of solvency,
 * successful compilation, completed testing, independent audit, or production readiness.
 * No economic rates were recalibrated because that requires a complete validated cashflow model
 * and owner-approved business rules.
 */
