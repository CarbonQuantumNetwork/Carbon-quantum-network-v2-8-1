# CARBON QUANTUM NETWORK (V2.8.1)
**"WHERE TRUST MEETS TRANSPARENCY."**

> **🛡️ Automated Security Verification:**
> * **Static Security Analysis:** Verified via **Trail of Bits Slither** (`solc 0.8.20`, `--via-ir --optimize`) across **111 checks** — **0 Critical / 0 High Issues Found**.
> * **Dynamic & Invariant Testing:** Verified via **Foundry CI** (`forge test`) — Unit, Fuzzing & Strict Real-Time Solvency Invariants **PASSING**.
> * **Live Proof:** Click the **Actions** tab at the top of this repository to inspect live execution logs and download the raw `Slither-Security-Audit-Report`.

---

## 1. Audit Scope & Target Contracts
* **Network:** BNB Smart Chain Mainnet (Chain ID: 56)
* **Solidity Version:** `pragma solidity ^0.8.20;`
* **Compiler Settings:** Optimizer Enabled (200 runs, `via_ir = true`)
* **Primary Contract:** `src/CarbonQuantumMatrixV2_8_1.sol` (Contract name: `CarbonQuantumMatrixV2_8`)
* **Test & Invariant Suite:** `test/CarbonQuantumMatrixV2_8_1.t.sol`

## 2. Hardcoded Immutable Mainnet Addresses
* **USDT (BEP-20):** `0x55d398326f99059fF775485246999027B3197955`
* **PancakeSwap V2 Router:** `0x10ED43C718714eb63d5aA57B78B54704E256024E`
* **Dead / Burn Wallet:** `0x000000000000000000000000000000000000dEaD`

## 3. Core Architecture & Security Guarantees
* **3×5 Matrix & Zero-Queue Rank Progression:** Direct referrals immediately evaluate rank upgrades (`Rank 1` to `Rank 5`) without queue bottlenecks.
* **240-Day Cycle & Capping Protection:** Built-in `3x` active cap limit with automated re-topup reserve resets and permanent cycle completion after 240 days.
* **Real-Time Solvency Guard:** `claimPosition` enforces a strict on-chain reserve guard (`getRealTimeSolvency`) ensuring contract USDT balance always covers protected user liabilities.
* **TWAP Buyback & Burn:** Protocol fees execute automated PancakeSwap buybacks protected by a Q112.112 Time-Weighted Average Price (TWAP) oracle and 5% max slippage tolerance.

---

## ⚠️ Verification Disclaimer
Automated static analysis (Slither) and dynamic invariant testing (Foundry) confirm adherence to tested invariants and the absence of known static vulnerability patterns. Users are encouraged to verify the source code on BscScan and inspect live GitHub Actions logs independently.
