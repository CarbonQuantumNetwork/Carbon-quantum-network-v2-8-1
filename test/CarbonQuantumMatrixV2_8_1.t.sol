// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/CarbonQuantumMatrixV2_8_1.sol";

contract MockERC20 {
    string public name;
    string public symbol;
    uint8 public decimals = 18;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    constructor(string memory _n, string memory _s) {
        name = _n;
        symbol = _s;
    }

    function mint(address to, uint256 amount) external {
        balanceOf[to] += amount;
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        return true;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        require(balanceOf[from] >= amount, "Insufficient balance");
        require(allowance[from][msg.sender] >= amount, "Insufficient allowance");
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}

contract MatrixHandler is Test {
    CarbonQuantumMatrixV2_8 public matrix;
    MockERC20 public usdt;
    address[] public registeredUsers;

    constructor(CarbonQuantumMatrixV2_8 _matrix, MockERC20 _usdt, address root) {
        matrix = _matrix;
        usdt = _usdt;
        registeredUsers.push(root);
    }

    function registerUser(uint256 sponsorSeed) external {
        uint256 idx = registeredUsers.length + 1;
        if (idx > 500) return;

        address sponsor = registeredUsers[sponsorSeed % registeredUsers.length];
        address newUser = address(uint160(0x20000 + idx));
        usdt.mint(newUser, 106e18);

        vm.startPrank(newUser);
        usdt.approve(address(matrix), 106e18);
        matrix.activateAccount(string(abi.encodePacked("u", vm.toString(idx))), sponsor);
        vm.stopPrank();

        registeredUsers.push(newUser);
    }

    function warpTime(uint256 daysSeed) external {
        uint256 step = (daysSeed % 15) + 1;
        vm.warp(block.timestamp + (step * 1 days));
    }

    function syncAndClaim(uint256 userSeed) external {
        address user = registeredUsers[userSeed % registeredUsers.length];
        uint8[] memory pools = new uint8[](1);
        uint256[] memory ids = new uint256[](1);
        pools[0] = 1;
        ids[0] = 0;
        matrix.batchSyncPositions(pools, ids);

        (, , , , , , uint256 pending, , , , , , , ) = matrix.poolPositions(1, 0);
        if (pending > 0 && user == matrix.ROOT_WALLET()) {
            vm.prank(user);
            matrix.claimPosition(1, 0);
        }
    }
}

contract CarbonQuantumMatrixV2_8_Test is Test {
    CarbonQuantumMatrixV2_8 public matrix;
    MockERC20 public mockUsdt;
    MockERC20 public mockCarbon;
    MatrixHandler public handler;

    address constant USDT_ADDR = 0x55d398326f99059fF775485246999027B3197955;
    address constant ROOT_ADDR = 0x8f789A4E2F43085b2b9d04c483D1f8bE01F4209F;

    function setUp() public {
        MockERC20 tempUsdt = new MockERC20("Tether USD", "USDT");
        vm.etch(USDT_ADDR, address(tempUsdt).code);
        mockUsdt = MockERC20(USDT_ADDR);

        mockCarbon = new MockERC20("CARBON QUANTUM NETWORK", "CARBON");
        matrix = new CarbonQuantumMatrixV2_8(address(mockCarbon));
        mockCarbon.mint(address(matrix), 249_000e18);

        mockUsdt.mint(address(this), 2756e18);
        mockUsdt.approve(address(matrix), 2756e18);
        matrix.fundGenesisReserve();

        handler = new MatrixHandler(matrix, mockUsdt, ROOT_ADDR);
        targetContract(address(handler));
    }

    function _register(uint256 idx, address sponsor) internal returns (address user) {
        user = address(uint160(0x10000 + idx));
        mockUsdt.mint(user, 106e18);
        vm.startPrank(user);
        mockUsdt.approve(address(matrix), 106e18);
        matrix.activateAccount(string(abi.encodePacked("user", vm.toString(idx))), sponsor);
        vm.stopPrank();
    }

    function test_RenounceGuardianRequiresUnpaused() public {
        matrix.setRegistrationsPaused(true);
        vm.expectRevert("Unpause before renouncing");
        matrix.renounceGuardian();

        matrix.setRegistrationsPaused(false);
        matrix.renounceGuardian();
        assertEq(matrix.guardian(), address(0));
    }

    function test_ZeroQueue_InstantRank1_And_Claim() public {
        _register(2, ROOT_ADDR);
        _register(3, ROOT_ADDR);
        _register(4, ROOT_ADDR);

        (, , , uint8 rank, , , , , , , , , , bool isPermanentlyInactive) = matrix.poolPositions(1, 0);
        assertEq(rank, 1, "Root should immediately reach Rank 1");
        assertFalse(isPermanentlyInactive, "Rank 1 should not be permanently inactive");

        vm.warp(block.timestamp + 10 days);
        vm.prank(ROOT_ADDR);
        matrix.claimPosition(1, 0);
        assertEq(mockUsdt.balanceOf(ROOT_ADDR), 6.5e18, "Rank 1 10-day payout should be $6.50");
    }

    function testFuzz_CheckpointAndBatch(uint256 warpDays) public {
        warpDays = bound(warpDays, 1, 250);
        _register(2, ROOT_ADDR);
        _register(3, ROOT_ADDR);
        _register(4, ROOT_ADDR);

        vm.warp(block.timestamp + (warpDays * 1 days));

        uint8[] memory pools = new uint8[](1);
        uint256[] memory ids = new uint256[](1);
        pools[0] = 1;
        ids[0] = 0;
        matrix.batchSyncPositions(pools, ids);

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Contract USDT balance must cover checkpointed liabilities");
    }

    function invariant_StrictSolvency() public view {
        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Invariant violated: USDT balance < checkpointed liabilities");
    }
    function test_WorstCase_BatchSyncGas_MaxBatch() public {
        for (uint256 i = 2; i <= 25; i++) {
            _register(i, ROOT_ADDR);
        }

        vm.warp(block.timestamp + 240 days);

        uint8[] memory bigPools = new uint8[](50);
        uint256[] memory bigIds = new uint256[](50);
        vm.expectRevert("Invalid batch length");
        matrix.batchSyncPositions(bigPools, bigIds);

        uint8[] memory pools = new uint8[](20);
        uint256[] memory ids = new uint256[](20);
        for (uint256 j = 0; j < 20; j++) {
            pools[j] = 1;
            ids[j] = j;
        }

        uint256 gasBefore = gasleft();
        matrix.batchSyncPositions(pools, ids);
        uint256 gasUsed = gasBefore - gasleft();

        assertLt(gasUsed, 10_000_000, "Max 20-position batch sync must stay well below BSC block limit");

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Solvency must hold after max batch sync");
    }

    function test_MultiLevel_Full240DayCycle_Solvency() public {
        address u2 = _register(2, ROOT_ADDR);
        address u3 = _register(3, ROOT_ADDR);
        address u4 = _register(4, ROOT_ADDR);

        for (uint256 i = 5; i <= 15; i++) {
            _register(i, u2);
        }
        for (uint256 i = 16; i <= 25; i++) {
            _register(i, u3);
        }
        for (uint256 i = 26; i <= 35; i++) {
            _register(i, u4);
        }

        vm.warp(block.timestamp + 240 days);

        uint8[] memory pools = new uint8[](10);
        uint256[] memory ids = new uint256[](10);
        for (uint256 k = 0; k < 10; k++) {
            pools[k] = 1;
            ids[k] = k;
        }
        matrix.batchSyncPositions(pools, ids);

        vm.prank(ROOT_ADDR);
        matrix.claimPosition(1, 0);

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Multi-level & full 240-day cycle liabilities must remain 100% solvent");
    }

    function test_DeepAccounting_AllReserves_And_FutureLiabilities() public {
        address u2 = _register(2, ROOT_ADDR);
        address u3 = _register(3, ROOT_ADDR);
        address u4 = _register(4, ROOT_ADDR);

        for (uint256 i = 5; i <= 16; i++) {
            _register(i, u2);
        }
        for (uint256 i = 17; i <= 28; i++) {
            _register(i, u3);
        }
        for (uint256 i = 29; i <= 40; i++) {
            _register(i, u4);
        }

        vm.warp(block.timestamp + 240 days);

        for (uint256 batch = 0; batch < 2; batch++) {
            uint8[] memory pools = new uint8[](20);
            uint256[] memory ids = new uint256[](20);
            for (uint256 idx = 0; idx < 20; idx++) {
                pools[idx] = 1;
                ids[idx] = (batch * 20) + idx;
            }
            matrix.batchSyncPositions(pools, ids);
        }

        uint256 totalPositionProtectedLiabilities = 0;
        for (uint8 p = 1; p <= 4; p++) {
            uint256 count = matrix.poolPositionCount(p);
    function test_WorstCase_BatchSyncGas_MaxBatch() public {
        for (uint256 i = 2; i <= 25; i++) {
            _register(i, ROOT_ADDR);
        }

        vm.warp(block.timestamp + 240 days);

        uint8[] memory bigPools = new uint8[](50);
        uint256[] memory bigIds = new uint256[](50);
        vm.expectRevert("Invalid batch length");
        matrix.batchSyncPositions(bigPools, bigIds);

        uint8[] memory pools = new uint8[](20);
        uint256[] memory ids = new uint256[](20);
        for (uint256 j = 0; j < 20; j++) {
            pools[j] = 1;
            ids[j] = j;
        }

        uint256 gasBefore = gasleft();
        matrix.batchSyncPositions(pools, ids);
        uint256 gasUsed = gasBefore - gasleft();

        assertLt(gasUsed, 10_000_000, "Max 20-position batch sync must stay well below BSC block limit");

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Solvency must hold after max batch sync");
    }

    function test_MultiLevel_Full240DayCycle_Solvency() public {
        address u2 = _register(2, ROOT_ADDR);
        address u3 = _register(3, ROOT_ADDR);
        address u4 = _register(4, ROOT_ADDR);

        for (uint256 i = 5; i <= 15; i++) {
            _register(i, u2);
        }
        for (uint256 i = 16; i <= 25; i++) {
            _register(i, u3);
        }
        for (uint256 i = 26; i <= 35; i++) {
            _register(i, u4);
        }

        vm.warp(block.timestamp + 240 days);

        uint8[] memory pools = new uint8[](10);
        uint256[] memory ids = new uint256[](10);
        for (uint256 k = 0; k < 10; k++) {
            pools[k] = 1;
            ids[k] = k;
        }
        matrix.batchSyncPositions(pools, ids);

        vm.prank(ROOT_ADDR);
        matrix.claimPosition(1, 0);

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Multi-level & full 240-day cycle liabilities must remain 100% solvent");
    }

    function test_DeepAccounting_AllReserves_And_FutureLiabilities() public {
        address u2 = _register(2, ROOT_ADDR);
        address u3 = _register(3, ROOT_ADDR);
        address u4 = _register(4, ROOT_ADDR);

        for (uint256 i = 5; i <= 16; i++) {
            _register(i, u2);
        }
        for (uint256 i = 17; i <= 28; i++) {
            _register(i, u3);
        }
        for (uint256 i = 29; i <= 40; i++) {
            _register(i, u4);
        }

        vm.warp(block.timestamp + 240 days);

        for (uint256 batch = 0; batch < 2; batch++) {
            uint8[] memory pools = new uint8[](20);
            uint256[] memory ids = new uint256[](20);
            for (uint256 idx = 0; idx < 20; idx++) {
                pools[idx] = 1;
                ids[idx] = (batch * 20) + idx;
            }
            matrix.batchSyncPositions(pools, ids);
        }

        uint256 totalPositionProtectedLiabilities = 0;
        for (uint8 p = 1; p <= 4; p++) {
            for (uint256 posId = 0; posId < 50; posId++) {
                try matrix.poolPositions(p, posId) returns (
                    address, uint256, uint256, uint8, uint256, uint256,
                    uint256 pendingPayout,
                    uint256 retopupReserve,
                    uint256 upgradeReserve,
                    uint256, uint256, bool, bool, bool
                ) {
                    totalPositionProtectedLiabilities += (pendingPayout + retopupReserve + upgradeReserve);
                } catch {
                    break;
                }
            }
        }

        (uint256 contractBalance, uint256 syncedLiab, uint256 surplus, bool isSolvent) = matrix.getRealTimeSolvency();

        assertTrue(isSolvent, "Contract must report isSolvent == true across all reserves");
        assertEq(syncedLiab, totalPositionProtectedLiabilities, "Checkpointed liabilities must equal sum of pending + re-topup + upgrade reserves");
        assertEq(contractBalance, syncedLiab + surplus, "Contract USDT balance must reconcile liabilities + surplus");
        assertGe(contractBalance, totalPositionProtectedLiabilities, "Contract USDT must cover 100% of all reserves");
    }
}
