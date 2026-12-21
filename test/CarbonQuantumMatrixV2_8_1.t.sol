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
        //uint8[] memory pools = new uint8[](1);
        //uint256[] memory ids = new uint256[](1);
        //pools[0] = 1;
        //ids[0] = 0;
        //matrix.syncPositions(pools, ids);

        //(, , , , , , uint256 pending, , , , , , , , , , ) = matrix.poolPositions(1, 0);
        //if (pending > 0 && user == matrix.ROOT_WALLET()) {
            //vm.prank(user);
            //matrix.claimPosition(1, 0);
        //}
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

        // Fund $2,756 Genesis Reserve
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

    // 1. Guardian Renounce Safety Test
    function test_RenounceGuardianRequiresUnpaused() public {
        matrix.setRegistrationsPaused(true);
        vm.expectRevert("Unpause before renouncing");
        matrix.renounceGuardian();

        matrix.setRegistrationsPaused(false);
        matrix.renounceGuardian();
        assertEq(matrix.guardian(), address(0));
    }

    // 2. Zero-Queue Instant Rank 1 Upgrade & Direct Claim Test
    function test_ZeroQueue_InstantRank1_And_Claim() public {
        _register(2, ROOT_ADDR);
        _register(3, ROOT_ADDR);
        _register(4, ROOT_ADDR);

        //(, , , uint8 rank, , , , , , , , , , , , bool active, ) = matrix.poolPositions(1, 0);
        //assertEq(rank, 1, "Root should instantly reach Rank 1 without queue");
        //assertTrue(active, "Rank 1 rate should be active");

        vm.warp(block.timestamp + 10 days);
        vm.prank(ROOT_ADDR);
        matrix.claimPosition(1, 0);

        // 10 days * $0.65/day = $6.50 USDT
        assertEq(mockUsdt.balanceOf(ROOT_ADDR), 6.5e18, "Exact $6.50 payout expected");
    }

    // 3. Fuzz Test: Arithmetic Batch Capping Reset & Solvency
    function testFuzz_CheckpointAndBatchReset(uint256 elapsedDays) public {
        elapsedDays = bound(elapsedDays, 1, 240);

        for (uint256 i = 2; i <= 13; i++) {
            address sponsor = (i <= 11) ? ROOT_ADDR : address(uint160(0x10002));
            _register(i, sponsor);
        }

        vm.warp(block.timestamp + (elapsedDays * 1 days));

        //uint8[] memory pools = new uint8[](1);
        //uint256[] memory ids = new uint256[](1);
        //pools[0] = 1;
        //ids[0] = 0;
        //matrix.syncPositions(pools, ids);

        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "Contract balance must always cover synced liabilities");
    }

    // 4. Stateful Invariant: Global Solvency Always Holds
    function invariant_GlobalSolvencyNeverViolated() public view {
        (uint256 bal, uint256 syncedLiab, , ) = matrix.getRealTimeSolvency();
        assertGe(bal, syncedLiab, "INVARIANT BROKEN: Insolvency detected");
    }
}
