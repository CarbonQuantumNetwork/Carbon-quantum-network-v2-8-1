Multiple frameworks detected: solc, Solc-json. Using solc (highest priority). Use --compile-force-framework to override.
'solc --version' running
'solc src/CarbonQuantumMatrixV2_8_1.sol --combined-json abi,ast,bin,bin-runtime,srcmap,srcmap-runtime,userdoc,devdoc,hashes --via-ir --optimize --allow-paths .,/home/runner/work/Carbon-quantum-network-v2-8-1/Carbon-quantum-network-v2-8-1/src' running
**THIS CHECKLIST IS NOT COMPLETE**. Use `--show-ignored-findings` to show all the results.
Summary
 - [divide-before-multiply](#divide-before-multiply) (5 results) (Medium)
 - [incorrect-equality](#incorrect-equality) (17 results) (Medium)
 - [reentrancy-no-eth](#reentrancy-no-eth) (16 results) (Medium)
 - [uninitialized-local](#uninitialized-local) (2 results) (Medium)
 - [unused-return](#unused-return) (1 results) (Medium)
 - [events-maths](#events-maths) (1 results) (Low)
 - [calls-loop](#calls-loop) (16 results) (Low)
 - [reentrancy-benign](#reentrancy-benign) (5 results) (Low)
 - [reentrancy-events](#reentrancy-events) (9 results) (Low)
 - [timestamp](#timestamp) (9 results) (Low)
 - [costly-loop](#costly-loop) (14 results) (Informational)
 - [cyclomatic-complexity](#cyclomatic-complexity) (1 results) (Informational)
 - [solc-version](#solc-version) (1 results) (Informational)
 - [low-level-calls](#low-level-calls) (2 results) (Informational)
 - [naming-convention](#naming-convention) (12 results) (Informational)
## divide-before-multiply
Impact: Medium
Confidence: Medium
 - [ ] ID-0
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) performs a multiplication on the result of a division:
	- [expectedCarbon = (swapAmount * twapCarbonPerUsdt) / 1e18](src/CarbonQuantumMatrixV2_8_1.sol#L767)
	- [minOut = (expectedCarbon * 95) / 100](src/CarbonQuantumMatrixV2_8_1.sol#L768)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-1
[CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685) performs a multiplication on the result of a division:
	- [resetCount = pos.reTopupReserve / reTopupCost](src/CarbonQuantumMatrixV2_8_1.sol#L592)
	- [totalFee = resetCount * poolFeeCut[_pool]](src/CarbonQuantumMatrixV2_8_1.sol#L596)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-2
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) performs a multiplication on the result of a division:
	- [avgPriceUQ = (priceCumulative - priceCumulativeLast) / timeElapsed](src/CarbonQuantumMatrixV2_8_1.sol#L278)
	- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-3
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) performs a multiplication on the result of a division:
	- [priceCumulative += priceUQ * timeElapsed](src/CarbonQuantumMatrixV2_8_1.sol#L267)
	- [priceUQ = (uint256(reserve0) << 112) / uint256(reserve1)](src/CarbonQuantumMatrixV2_8_1.sol#L263-L265)

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-4
[CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685) performs a multiplication on the result of a division:
	- [resetCount = pos.reTopupReserve / reTopupCost](src/CarbonQuantumMatrixV2_8_1.sol#L592)
	- [grossDebit = resetCount * reTopupCost](src/CarbonQuantumMatrixV2_8_1.sol#L595)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


## incorrect-equality
Impact: Medium
Confidence: High
 - [ ] ID-5
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L727)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-6
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L729)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-7
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L712)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-8
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L728)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-9
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L716)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-10
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L725)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-11
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L710)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-12
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L694)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-13
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L720)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-14
[CarbonQuantumMatrixV2_8._safeTransfer(IERC20,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L796-L805) uses a dangerous strict equality:
	- [require(bool,string)(success && (data.length == 0 || abi.decode(data,(bool))),SafeTransfer failed)](src/CarbonQuantumMatrixV2_8_1.sol#L801-L804)

src/CarbonQuantumMatrixV2_8_1.sol#L796-L805


 - [ ] ID-15
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L704)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-16
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L709)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-17
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L696)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-18
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) uses a dangerous strict equality:
	- [twapCarbonPerUsdt == 0 || block.timestamp > lastTwapUpdateTimestamp + TWAP_MAX_STALENESS](src/CarbonQuantumMatrixV2_8_1.sol#L748-L749)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-19
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L700)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-20
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L693)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-21
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses a dangerous strict equality:
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L726)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


## reentrancy-no-eth
Impact: Medium
Confidence: Medium
 - [ ] ID-22
Reentrancy in [CarbonQuantumMatrixV2_8.activateAccount(string,address)](src/CarbonQuantumMatrixV2_8_1.sol#L289-L330):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[1])](src/CarbonQuantumMatrixV2_8_1.sol#L299)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[1])](src/CarbonQuantumMatrixV2_8_1.sol#L303)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
		- [ledger.totalReTopupReserveLiability += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L587)
		- [ledger.totalReTopupReserveLiability -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L600)
		- [ledger.totalCappingResets += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L603)
		- [ledger.totalInternalVaultRetention += retainedVault](src/CarbonQuantumMatrixV2_8_1.sol#L605)
		- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
		- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
		- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
		- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
		- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
		- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
		- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
		- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
		- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)

src/CarbonQuantumMatrixV2_8_1.sol#L289-L330


 - [ ] ID-23
Reentrancy in [CarbonQuantumMatrixV2_8.renewPool3Rank5(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L335-L368):
	External calls:
	- [_lockCheckpointIterative(3,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L347)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[3])](src/CarbonQuantumMatrixV2_8_1.sol#L351)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	State variables written after the call(s):
	- [ledger.totalExternalNetInflow += netVault](src/CarbonQuantumMatrixV2_8_1.sol#L355)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalPool3Renewals ++](src/CarbonQuantumMatrixV2_8_1.sol#L356)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)

src/CarbonQuantumMatrixV2_8_1.sol#L335-L368


 - [ ] ID-24
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [pos.totalCashAccruedInPool += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L625)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.pendingPayout += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L626)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.upgradeReserve += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L627)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.isPermanentlyInactive = true](src/CarbonQuantumMatrixV2_8_1.sol#L635)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.upgradeReserve -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L649)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L678)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.pendingPayout += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L681)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-25
Reentrancy in [CarbonQuantumMatrixV2_8.renewPool3Rank5(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L335-L368):
	External calls:
	- [_lockCheckpointIterative(3,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L347)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[3])](src/CarbonQuantumMatrixV2_8_1.sol#L351)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [pos.rank = 6](src/CarbonQuantumMatrixV2_8_1.sol#L361)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)

src/CarbonQuantumMatrixV2_8_1.sol#L335-L368


 - [ ] ID-26
Reentrancy in [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500):
	External calls:
	- [_settlePreviousPoolOnNextOpen(_pool - 1,_user)](src/CarbonQuantumMatrixV2_8_1.sol#L482)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [hasPoolPosition[_pool][_user] = true](src/CarbonQuantumMatrixV2_8_1.sol#L485)
	[CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [hasUpgradedFromPool[_pool][_posId] = true](src/CarbonQuantumMatrixV2_8_1.sol#L647)
	[CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
		- [ledger.totalReTopupReserveLiability += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L587)
		- [ledger.totalReTopupReserveLiability -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L600)
		- [ledger.totalCappingResets += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L603)
		- [ledger.totalInternalVaultRetention += retainedVault](src/CarbonQuantumMatrixV2_8_1.sol#L605)
		- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
		- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
		- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
		- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
		- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
		- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
		- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
		- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
		- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [pos.lastClaimTime = effectiveNow](src/CarbonQuantumMatrixV2_8_1.sol#L572)
		- [pos.reTopupReserve += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L586)
		- [pos.rank = targetRank](src/CarbonQuantumMatrixV2_8_1.sol#L538)
		- [pos.rankStartTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L539)
		- [pos.lastClaimTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L540)
		- [pos.reTopupReserve -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L599)
		- [pos.cappingResetsDone += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L602)
		- [pos.activeCapLimit += (grossDebit * 3)](src/CarbonQuantumMatrixV2_8_1.sol#L607)
		- [pos.totalCashAccruedInPool += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L625)
		- [pos.pendingPayout += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L626)
		- [pos.upgradeReserve += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L627)
		- [pos.isPermanentlyInactive = true](src/CarbonQuantumMatrixV2_8_1.sol#L635)
		- [pos.upgradeReserve -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L649)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L668)
		- [pos.pendingPayout += residual](src/CarbonQuantumMatrixV2_8_1.sol#L671)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L678)
		- [pos.pendingPayout += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L681)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [queueHead[_pool] = head](src/CarbonQuantumMatrixV2_8_1.sol#L451)
	[CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [userPoolPositions[_pool][_user].push(newPosId)](src/CarbonQuantumMatrixV2_8_1.sol#L486)
	[CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L502-L510)
	- [CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135)

src/CarbonQuantumMatrixV2_8_1.sol#L430-L500


 - [ ] ID-27
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-28
Reentrancy in [CarbonQuantumMatrixV2_8.renewPool3Rank5(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L335-L368):
	External calls:
	- [_lockCheckpointIterative(3,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L347)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[3])](src/CarbonQuantumMatrixV2_8_1.sol#L351)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[3])](src/CarbonQuantumMatrixV2_8_1.sol#L358)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [hasPoolPosition[_pool][_user] = true](src/CarbonQuantumMatrixV2_8_1.sol#L485)
	[CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [hasUpgradedFromPool[_pool][_posId] = true](src/CarbonQuantumMatrixV2_8_1.sol#L647)
	[CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
		- [ledger.totalReTopupReserveLiability += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L587)
		- [ledger.totalReTopupReserveLiability -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L600)
		- [ledger.totalCappingResets += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L603)
		- [ledger.totalInternalVaultRetention += retainedVault](src/CarbonQuantumMatrixV2_8_1.sol#L605)
		- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
		- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
		- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
		- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
		- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
		- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
		- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
		- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
		- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [pos.lastClaimTime = effectiveNow](src/CarbonQuantumMatrixV2_8_1.sol#L572)
		- [pos.reTopupReserve += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L586)
		- [pos.rank = targetRank](src/CarbonQuantumMatrixV2_8_1.sol#L538)
		- [pos.rankStartTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L539)
		- [pos.lastClaimTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L540)
		- [pos.reTopupReserve -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L599)
		- [pos.cappingResetsDone += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L602)
		- [pos.activeCapLimit += (grossDebit * 3)](src/CarbonQuantumMatrixV2_8_1.sol#L607)
		- [pos.totalCashAccruedInPool += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L625)
		- [pos.pendingPayout += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L626)
		- [pos.upgradeReserve += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L627)
		- [pos.isPermanentlyInactive = true](src/CarbonQuantumMatrixV2_8_1.sol#L635)
		- [pos.upgradeReserve -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L649)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L668)
		- [pos.pendingPayout += residual](src/CarbonQuantumMatrixV2_8_1.sol#L671)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L678)
		- [pos.pendingPayout += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L681)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [queueHead[_pool] = head](src/CarbonQuantumMatrixV2_8_1.sol#L451)
	[CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [newPosId = _enqueueNewPosition(3,msg.sender,true)](src/CarbonQuantumMatrixV2_8_1.sol#L363)
		- [userPoolPositions[_pool][_user].push(newPosId)](src/CarbonQuantumMatrixV2_8_1.sol#L486)
	[CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L502-L510)
	- [CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135)

src/CarbonQuantumMatrixV2_8_1.sol#L335-L368


 - [ ] ID-29
Reentrancy in [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782):
	External calls:
	- [_safeTransfer(USDT,CREATOR_WALLET,half)](src/CarbonQuantumMatrixV2_8_1.sol#L740)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
	- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-30
Reentrancy in [CarbonQuantumMatrixV2_8.claimPosition(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L392-L425):
	External calls:
	- [_lockCheckpointIterative(_pool,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L400)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [ledger.totalAccruedCashLiability -= payout](src/CarbonQuantumMatrixV2_8_1.sol#L407)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalCashPaidOut += payout](src/CarbonQuantumMatrixV2_8_1.sol#L408)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [pos.pendingPayout = 0](src/CarbonQuantumMatrixV2_8_1.sol#L405)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)

src/CarbonQuantumMatrixV2_8_1.sol#L392-L425


 - [ ] ID-31
Reentrancy in [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500):
	External calls:
	- [_settlePreviousPoolOnNextOpen(_pool - 1,_user)](src/CarbonQuantumMatrixV2_8_1.sol#L482)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [hasPoolPosition[_pool][_user] = true](src/CarbonQuantumMatrixV2_8_1.sol#L485)
	[CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137)
	- [userPoolPositions[_pool][_user].push(newPosId)](src/CarbonQuantumMatrixV2_8_1.sol#L486)
	[CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L502-L510)
	- [CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135)

src/CarbonQuantumMatrixV2_8_1.sol#L430-L500


 - [ ] ID-32
Reentrancy in [CarbonQuantumMatrixV2_8.fundGenesisReserve()](src/CarbonQuantumMatrixV2_8_1.sol#L195-L206):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),GENESIS_RESERVE_REQUIRED)](src/CarbonQuantumMatrixV2_8_1.sol#L197)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(totalFees)](src/CarbonQuantumMatrixV2_8_1.sol#L202)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [genesisReserveFunded = true](src/CarbonQuantumMatrixV2_8_1.sol#L204)
	[CarbonQuantumMatrixV2_8.genesisReserveFunded](src/CarbonQuantumMatrixV2_8_1.sol#L67) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.genesisReserveFunded](src/CarbonQuantumMatrixV2_8_1.sol#L67)

src/CarbonQuantumMatrixV2_8_1.sol#L195-L206


 - [ ] ID-33
Reentrancy in [CarbonQuantumMatrixV2_8.activateAccount(string,address)](src/CarbonQuantumMatrixV2_8_1.sol#L289-L330):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[1])](src/CarbonQuantumMatrixV2_8_1.sol#L299)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[1])](src/CarbonQuantumMatrixV2_8_1.sol#L303)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_processRankEvaluation(1,userPoolPositions[1][_sponsor][0])](src/CarbonQuantumMatrixV2_8_1.sol#L323)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [hasPoolPosition[_pool][_user] = true](src/CarbonQuantumMatrixV2_8_1.sol#L485)
	[CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [hasUpgradedFromPool[_pool][_posId] = true](src/CarbonQuantumMatrixV2_8_1.sol#L647)
	[CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
		- [ledger.totalReTopupReserveLiability += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L587)
		- [ledger.totalReTopupReserveLiability -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L600)
		- [ledger.totalCappingResets += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L603)
		- [ledger.totalInternalVaultRetention += retainedVault](src/CarbonQuantumMatrixV2_8_1.sol#L605)
		- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
		- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
		- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
		- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
		- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
		- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
		- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
		- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
		- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [pos.lastClaimTime = effectiveNow](src/CarbonQuantumMatrixV2_8_1.sol#L572)
		- [pos.reTopupReserve += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L586)
		- [pos.rank = targetRank](src/CarbonQuantumMatrixV2_8_1.sol#L538)
		- [pos.rankStartTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L539)
		- [pos.lastClaimTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L540)
		- [pos.reTopupReserve -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L599)
		- [pos.cappingResetsDone += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L602)
		- [pos.activeCapLimit += (grossDebit * 3)](src/CarbonQuantumMatrixV2_8_1.sol#L607)
		- [pos.totalCashAccruedInPool += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L625)
		- [pos.pendingPayout += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L626)
		- [pos.upgradeReserve += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L627)
		- [pos.isPermanentlyInactive = true](src/CarbonQuantumMatrixV2_8_1.sol#L635)
		- [pos.upgradeReserve -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L649)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L668)
		- [pos.pendingPayout += residual](src/CarbonQuantumMatrixV2_8_1.sol#L671)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L678)
		- [pos.pendingPayout += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L681)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [queueHead[_pool] = head](src/CarbonQuantumMatrixV2_8_1.sol#L451)
	[CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8.queueHead](src/CarbonQuantumMatrixV2_8_1.sol#L140)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(1,msg.sender,false)](src/CarbonQuantumMatrixV2_8_1.sol#L326)
		- [userPoolPositions[_pool][_user].push(newPosId)](src/CarbonQuantumMatrixV2_8_1.sol#L486)
	[CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L502-L510)
	- [CarbonQuantumMatrixV2_8.userPoolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L135)

src/CarbonQuantumMatrixV2_8_1.sol#L289-L330


 - [ ] ID-34
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeSequentialToken(_pool + 1,pos.owner)](src/CarbonQuantumMatrixV2_8_1.sol#L661)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	State variables written after the call(s):
	- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L668)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.pendingPayout += residual](src/CarbonQuantumMatrixV2_8_1.sol#L671)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-35
Reentrancy in [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544):
	External calls:
	- [_lockCheckpointIterative(_pool,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L534)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [pos.rank = targetRank](src/CarbonQuantumMatrixV2_8_1.sol#L538)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.rankStartTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L539)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [pos.lastClaimTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L540)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)

src/CarbonQuantumMatrixV2_8_1.sol#L512-L544


 - [ ] ID-36
Reentrancy in [CarbonQuantumMatrixV2_8.activateAccount(string,address)](src/CarbonQuantumMatrixV2_8_1.sol#L289-L330):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[1])](src/CarbonQuantumMatrixV2_8_1.sol#L299)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[1])](src/CarbonQuantumMatrixV2_8_1.sol#L303)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [usernameToAddress[_username] = msg.sender](src/CarbonQuantumMatrixV2_8_1.sol#L316)
	[CarbonQuantumMatrixV2_8.usernameToAddress](src/CarbonQuantumMatrixV2_8_1.sol#L133) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.constructor(address)](src/CarbonQuantumMatrixV2_8_1.sol#L179-L193)
	- [CarbonQuantumMatrixV2_8.usernameToAddress](src/CarbonQuantumMatrixV2_8_1.sol#L133)
	- [users[msg.sender] = UserProfile(totalUsers,msg.sender,_sponsor,_username,0,true)](src/CarbonQuantumMatrixV2_8_1.sol#L307-L314)
	[CarbonQuantumMatrixV2_8.users](src/CarbonQuantumMatrixV2_8_1.sol#L132) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.constructor(address)](src/CarbonQuantumMatrixV2_8_1.sol#L179-L193)
	- [CarbonQuantumMatrixV2_8.isActiveMember(address)](src/CarbonQuantumMatrixV2_8_1.sol#L246-L248)
	- [CarbonQuantumMatrixV2_8.users](src/CarbonQuantumMatrixV2_8_1.sol#L132)
	- [users[_sponsor].directCount ++](src/CarbonQuantumMatrixV2_8_1.sol#L319)
	[CarbonQuantumMatrixV2_8.users](src/CarbonQuantumMatrixV2_8_1.sol#L132) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.constructor(address)](src/CarbonQuantumMatrixV2_8_1.sol#L179-L193)
	- [CarbonQuantumMatrixV2_8.isActiveMember(address)](src/CarbonQuantumMatrixV2_8_1.sol#L246-L248)
	- [CarbonQuantumMatrixV2_8.users](src/CarbonQuantumMatrixV2_8_1.sol#L132)

src/CarbonQuantumMatrixV2_8_1.sol#L289-L330


 - [ ] ID-37
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	[CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.blockTimestampLast](src/CarbonQuantumMatrixV2_8_1.sol#L83)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
		- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
		- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	[CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.buybackBuffer](src/CarbonQuantumMatrixV2_8_1.sol#L78)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [hasPoolPosition[_pool][_user] = true](src/CarbonQuantumMatrixV2_8_1.sol#L485)
	[CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasPoolPosition](src/CarbonQuantumMatrixV2_8_1.sol#L137)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [hasUpgradedFromPool[_pool][_posId] = true](src/CarbonQuantumMatrixV2_8_1.sol#L647)
	[CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.hasUpgradedFromPool](src/CarbonQuantumMatrixV2_8_1.sol#L138)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	[CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.lastTwapUpdateTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L84)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [ledger.totalProtocolFeesPaid += _fee](src/CarbonQuantumMatrixV2_8_1.sol#L738)
		- [ledger.totalReTopupReserveLiability += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L587)
		- [ledger.totalReTopupReserveLiability -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L600)
		- [ledger.totalCappingResets += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L603)
		- [ledger.totalInternalVaultRetention += retainedVault](src/CarbonQuantumMatrixV2_8_1.sol#L605)
		- [ledger.totalAccruedCashLiability += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L629)
		- [ledger.totalUpgradeReserveLiability += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L630)
		- [ledger.totalUpgradeReserveLiability -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L650)
		- [ledger.totalPoolUpgrades ++](src/CarbonQuantumMatrixV2_8_1.sol#L652)
		- [ledger.totalInternalUpgradeVolume += netNextVault](src/CarbonQuantumMatrixV2_8_1.sol#L656)
		- [ledger.totalUpgradeReserveLiability -= residual](src/CarbonQuantumMatrixV2_8_1.sol#L669)
		- [ledger.totalAccruedCashLiability += residual](src/CarbonQuantumMatrixV2_8_1.sol#L672)
		- [ledger.totalUpgradeReserveLiability -= residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L679)
		- [ledger.totalAccruedCashLiability += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L682)
	[CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8.getRealTimeSolvency()](src/CarbonQuantumMatrixV2_8_1.sol#L825-L845)
	- [CarbonQuantumMatrixV2_8.ledger](src/CarbonQuantumMatrixV2_8_1.sol#L102)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [pos.lastClaimTime = effectiveNow](src/CarbonQuantumMatrixV2_8_1.sol#L572)
		- [pos.reTopupReserve += addReTopup](src/CarbonQuantumMatrixV2_8_1.sol#L586)
		- [pos.rank = targetRank](src/CarbonQuantumMatrixV2_8_1.sol#L538)
		- [pos.rankStartTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L539)
		- [pos.lastClaimTime = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L540)
		- [pos.reTopupReserve -= grossDebit](src/CarbonQuantumMatrixV2_8_1.sol#L599)
		- [pos.cappingResetsDone += resetCount](src/CarbonQuantumMatrixV2_8_1.sol#L602)
		- [pos.activeCapLimit += (grossDebit * 3)](src/CarbonQuantumMatrixV2_8_1.sol#L607)
		- [pos.totalCashAccruedInPool += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L625)
		- [pos.pendingPayout += addCash](src/CarbonQuantumMatrixV2_8_1.sol#L626)
		- [pos.upgradeReserve += addUpgrade](src/CarbonQuantumMatrixV2_8_1.sol#L627)
		- [pos.isPermanentlyInactive = true](src/CarbonQuantumMatrixV2_8_1.sol#L635)
		- [pos.upgradeReserve -= nextCost](src/CarbonQuantumMatrixV2_8_1.sol#L649)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L668)
		- [pos.pendingPayout += residual](src/CarbonQuantumMatrixV2_8_1.sol#L671)
		- [pos.upgradeReserve = 0](src/CarbonQuantumMatrixV2_8_1.sol#L678)
		- [pos.pendingPayout += residual_scope_0](src/CarbonQuantumMatrixV2_8_1.sol#L681)
	[CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794)
	- [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500)
	- [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685)
	- [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544)
	- [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)](src/CarbonQuantumMatrixV2_8_1.sol#L818-L820)
	- [CarbonQuantumMatrixV2_8.poolPositions](src/CarbonQuantumMatrixV2_8_1.sol#L139)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	[CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8.priceCumulativeLast](src/CarbonQuantumMatrixV2_8_1.sol#L82)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	[CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85) can be used in cross function reentrancies:
	- [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782)
	- [CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231)
	- [CarbonQuantumMatrixV2_8.twapCarbonPerUsdt](src/CarbonQuantumMatrixV2_8_1.sol#L85)
	- [CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


## uninitialized-local
Impact: Medium
Confidence: Medium
 - [ ] ID-38
[CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool).emptyCounts](src/CarbonQuantumMatrixV2_8_1.sol#L457) is a local variable never initialized

src/CarbonQuantumMatrixV2_8_1.sol#L457


 - [ ] ID-39
[CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool).emptyChildren](src/CarbonQuantumMatrixV2_8_1.sol#L458) is a local variable never initialized

src/CarbonQuantumMatrixV2_8_1.sol#L458


## unused-return
Impact: Medium
Confidence: Medium
 - [ ] ID-40
[CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231) ignores return value by [(None,None,ts) = pair.getReserves()](src/CarbonQuantumMatrixV2_8_1.sol#L224)

src/CarbonQuantumMatrixV2_8_1.sol#L208-L231


## events-maths
Impact: Low
Confidence: Medium
 - [ ] ID-41
[CarbonQuantumMatrixV2_8.setDexPair(address)](src/CarbonQuantumMatrixV2_8_1.sol#L208-L231) should emit an event for: 
	- [blockTimestampLast = ts](src/CarbonQuantumMatrixV2_8_1.sol#L225) 
	- [priceCumulativeLast = pair.price0CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L228-L230) 
	- [priceCumulativeLast = pair.price1CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L228-L230) 

src/CarbonQuantumMatrixV2_8_1.sol#L208-L231


## calls-loop
Impact: Low
Confidence: Medium
 - [ ] ID-42
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has external calls inside a loop: [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-43
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [priceCumulative = dexPair.price1CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L254-L256)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-44
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has external calls inside a loop: [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-45
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [usdtIsToken0 = dexPair.token0() == address(USDT)](src/CarbonQuantumMatrixV2_8_1.sol#L252)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-46
[CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794) has external calls inside a loop: [eligible && CARBON.balanceOf(address(this)) >= 1e18](src/CarbonQuantumMatrixV2_8_1.sol#L791)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L784-L794


 - [ ] ID-47
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [usdtIsToken0 = dexPair.token0() == address(USDT)](src/CarbonQuantumMatrixV2_8_1.sol#L252)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-48
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has external calls inside a loop: [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-49
[CarbonQuantumMatrixV2_8._safeTransfer(IERC20,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L796-L805) has external calls inside a loop: [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L796-L805


 - [ ] ID-50
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [(reserve0,reserve1,tsLast) = dexPair.getReserves()](src/CarbonQuantumMatrixV2_8_1.sol#L258)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-51
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has external calls inside a loop: [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-52
[CarbonQuantumMatrixV2_8._safeTransfer(IERC20,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L796-L805) has external calls inside a loop: [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L796-L805


 - [ ] ID-53
[CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794) has external calls inside a loop: [eligible && CARBON.balanceOf(address(this)) >= 1e18](src/CarbonQuantumMatrixV2_8_1.sol#L791)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L784-L794


 - [ ] ID-54
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [priceCumulative = dexPair.price0CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L254-L256)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-55
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [(reserve0,reserve1,tsLast) = dexPair.getReserves()](src/CarbonQuantumMatrixV2_8_1.sol#L258)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-56
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [priceCumulative = dexPair.price0CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L254-L256)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-57
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) has external calls inside a loop: [priceCumulative = dexPair.price1CumulativeLast()](src/CarbonQuantumMatrixV2_8_1.sol#L254-L256)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)
		CarbonQuantumMatrixV2_8.updateTwap()

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


## reentrancy-benign
Impact: Low
Confidence: Medium
 - [ ] ID-58
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [hasUpgradedFromPool[_pool][_posId] = true](src/CarbonQuantumMatrixV2_8_1.sol#L647)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-59
Reentrancy in [CarbonQuantumMatrixV2_8.activateAccount(string,address)](src/CarbonQuantumMatrixV2_8_1.sol#L289-L330):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[1])](src/CarbonQuantumMatrixV2_8_1.sol#L299)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	- [_distributeProtocolFee(poolFeeCut[1])](src/CarbonQuantumMatrixV2_8_1.sol#L303)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	State variables written after the call(s):
	- [idToAddress[totalUsers] = msg.sender](src/CarbonQuantumMatrixV2_8_1.sol#L317)
	- [totalUsers ++](src/CarbonQuantumMatrixV2_8_1.sol#L305)

src/CarbonQuantumMatrixV2_8_1.sol#L289-L330


 - [ ] ID-60
Reentrancy in [CarbonQuantumMatrixV2_8.fundGenesisReserve()](src/CarbonQuantumMatrixV2_8_1.sol#L195-L206):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),GENESIS_RESERVE_REQUIRED)](src/CarbonQuantumMatrixV2_8_1.sol#L197)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	State variables written after the call(s):
	- [ledger.totalExternalNetInflow += netVault](src/CarbonQuantumMatrixV2_8_1.sol#L201)

src/CarbonQuantumMatrixV2_8_1.sol#L195-L206


 - [ ] ID-61
Reentrancy in [CarbonQuantumMatrixV2_8.activateAccount(string,address)](src/CarbonQuantumMatrixV2_8_1.sol#L289-L330):
	External calls:
	- [_safeTransferFrom(USDT,msg.sender,address(this),poolEntryFee[1])](src/CarbonQuantumMatrixV2_8_1.sol#L299)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)
	State variables written after the call(s):
	- [ledger.totalExternalNetInflow += netVault](src/CarbonQuantumMatrixV2_8_1.sol#L302)

src/CarbonQuantumMatrixV2_8_1.sol#L289-L330


 - [ ] ID-62
Reentrancy in [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782):
	External calls:
	- [_safeTransfer(USDT,CREATOR_WALLET,half)](src/CarbonQuantumMatrixV2_8_1.sol#L740)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	State variables written after the call(s):
	- [updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L745)
		- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
	- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
	- [updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L745)
		- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	- [updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L745)
		- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	- [updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L745)
		- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


## reentrancy-events
Impact: Low
Confidence: Medium
 - [ ] ID-63
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [CappingReset(_pool,_posId,pos.activeCapLimit)](src/CarbonQuantumMatrixV2_8_1.sol#L611)
	- [CappingResetsProcessed(_pool,_posId,resetCount,totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L612)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-64
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [BuybackExecuted(swapAmount)](src/CarbonQuantumMatrixV2_8_1.sol#L777)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [CappingReset(_pool,_posId,pos.activeCapLimit)](src/CarbonQuantumMatrixV2_8_1.sol#L611)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [CappingResetsProcessed(_pool,_posId,resetCount,totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L612)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [PoolUpgraded(_pool,_pool + 1,_posId,pos.owner)](src/CarbonQuantumMatrixV2_8_1.sol#L663)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [PositionCreated(_pool,newPosId,_user,_isRenewal)](src/CarbonQuantumMatrixV2_8_1.sol#L488)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [RankUpgraded(_pool,_posId,targetRank)](src/CarbonQuantumMatrixV2_8_1.sol#L542)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
	- [TwapUpdated(twapCarbonPerUsdt)](src/CarbonQuantumMatrixV2_8_1.sol#L285)
		- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-65
Reentrancy in [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500):
	External calls:
	- [_settlePreviousPoolOnNextOpen(_pool - 1,_user)](src/CarbonQuantumMatrixV2_8_1.sol#L482)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [BuybackExecuted(swapAmount)](src/CarbonQuantumMatrixV2_8_1.sol#L777)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [CappingReset(_pool,_posId,pos.activeCapLimit)](src/CarbonQuantumMatrixV2_8_1.sol#L611)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [CappingResetsProcessed(_pool,_posId,resetCount,totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L612)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [PoolUpgraded(_pool,_pool + 1,_posId,pos.owner)](src/CarbonQuantumMatrixV2_8_1.sol#L663)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [PositionCreated(_pool,newPosId,_user,_isRenewal)](src/CarbonQuantumMatrixV2_8_1.sol#L488)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [RankUpgraded(_pool,_posId,targetRank)](src/CarbonQuantumMatrixV2_8_1.sol#L542)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)
	- [TwapUpdated(twapCarbonPerUsdt)](src/CarbonQuantumMatrixV2_8_1.sol#L285)
		- [_processRankEvaluation(_pool,curr)](src/CarbonQuantumMatrixV2_8_1.sol#L496)

src/CarbonQuantumMatrixV2_8_1.sol#L430-L500


 - [ ] ID-66
Reentrancy in [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782):
	External calls:
	- [_safeTransfer(USDT,CREATOR_WALLET,half)](src/CarbonQuantumMatrixV2_8_1.sol#L740)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
	- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [BuybackExecuted(swapAmount)](src/CarbonQuantumMatrixV2_8_1.sol#L777)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-67
Reentrancy in [CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782):
	External calls:
	- [_safeTransfer(USDT,CREATOR_WALLET,half)](src/CarbonQuantumMatrixV2_8_1.sol#L740)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	Event emitted after the call(s):
	- [TwapUpdated(twapCarbonPerUsdt)](src/CarbonQuantumMatrixV2_8_1.sol#L285)
		- [updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L745)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-68
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [BuybackExecuted(swapAmount)](src/CarbonQuantumMatrixV2_8_1.sol#L777)
		- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
	- [TwapUpdated(twapCarbonPerUsdt)](src/CarbonQuantumMatrixV2_8_1.sol#L285)
		- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-69
Reentrancy in [CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685):
	External calls:
	- [_distributeProtocolFee(totalFee)](src/CarbonQuantumMatrixV2_8_1.sol#L609)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeProtocolFee(poolFeeCut[_pool + 1])](src/CarbonQuantumMatrixV2_8_1.sol#L658)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_enqueueNewPosition(_pool + 1,pos.owner,false)](src/CarbonQuantumMatrixV2_8_1.sol#L660)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	- [_distributeSequentialToken(_pool + 1,pos.owner)](src/CarbonQuantumMatrixV2_8_1.sol#L661)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
	Event emitted after the call(s):
	- [PoolUpgraded(_pool,_pool + 1,_posId,pos.owner)](src/CarbonQuantumMatrixV2_8_1.sol#L663)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-70
Reentrancy in [CarbonQuantumMatrixV2_8._processRankEvaluation(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L512-L544):
	External calls:
	- [_lockCheckpointIterative(_pool,_posId)](src/CarbonQuantumMatrixV2_8_1.sol#L534)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [RankUpgraded(_pool,_posId,targetRank)](src/CarbonQuantumMatrixV2_8_1.sol#L542)

src/CarbonQuantumMatrixV2_8_1.sol#L512-L544


 - [ ] ID-71
Reentrancy in [CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L430-L500):
	External calls:
	- [_settlePreviousPoolOnNextOpen(_pool - 1,_user)](src/CarbonQuantumMatrixV2_8_1.sol#L482)
		- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)
		- [require(bool,string)(USDT.approve(address(ROUTER),swapAmount),Approve failed)](src/CarbonQuantumMatrixV2_8_1.sol#L760)
		- [ROUTER.swapExactTokensForTokensSupportingFeeOnTransferTokens(swapAmount,minOut,path,DEAD_WALLET,block.timestamp)](src/CarbonQuantumMatrixV2_8_1.sol#L770-L780)
	Event emitted after the call(s):
	- [PositionCreated(_pool,newPosId,_user,_isRenewal)](src/CarbonQuantumMatrixV2_8_1.sol#L488)

src/CarbonQuantumMatrixV2_8_1.sol#L430-L500


## timestamp
Impact: Low
Confidence: Medium
 - [ ] ID-72
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) uses timestamp for comparisons
	Dangerous comparisons:
	- [timeElapsed >= TWAP_MIN_PERIOD](src/CarbonQuantumMatrixV2_8_1.sol#L277)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-73
[CarbonQuantumMatrixV2_8._getRates(uint8,uint8,bool)](src/CarbonQuantumMatrixV2_8_1.sol#L687-L733) uses timestamp for comparisons
	Dangerous comparisons:
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L693)
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L694)
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L696)
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L700)
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L704)
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L709)
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L710)
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L712)
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L716)
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L720)
	- [_rank == 1](src/CarbonQuantumMatrixV2_8_1.sol#L725)
	- [_rank == 2](src/CarbonQuantumMatrixV2_8_1.sol#L726)
	- [_rank == 3](src/CarbonQuantumMatrixV2_8_1.sol#L727)
	- [_rank == 4](src/CarbonQuantumMatrixV2_8_1.sol#L728)
	- [_rank == 5](src/CarbonQuantumMatrixV2_8_1.sol#L729)

src/CarbonQuantumMatrixV2_8_1.sol#L687-L733


 - [ ] ID-74
[CarbonQuantumMatrixV2_8._safeTransfer(IERC20,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L796-L805) uses timestamp for comparisons
	Dangerous comparisons:
	- [require(bool,string)(success && (data.length == 0 || abi.decode(data,(bool))),SafeTransfer failed)](src/CarbonQuantumMatrixV2_8_1.sol#L801-L804)

src/CarbonQuantumMatrixV2_8_1.sol#L796-L805


 - [ ] ID-75
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) uses timestamp for comparisons
	Dangerous comparisons:
	- [buybackBuffer >= BUYBACK_THRESHOLD && address(dexPair) != address(0)](src/CarbonQuantumMatrixV2_8_1.sol#L744)
	- [twapCarbonPerUsdt == 0 || block.timestamp > lastTwapUpdateTimestamp + TWAP_MAX_STALENESS](src/CarbonQuantumMatrixV2_8_1.sol#L748-L749)
	- [buybackBuffer > MAX_BUYBACK_PER_TX](src/CarbonQuantumMatrixV2_8_1.sol#L754-L756)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-76
[CarbonQuantumMatrixV2_8.claimPosition(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L392-L425) uses timestamp for comparisons
	Dangerous comparisons:
	- [require(bool,string)(_posId < poolPositions[_pool].length,Invalid posId)](src/CarbonQuantumMatrixV2_8_1.sol#L394)
	- [require(bool,string)(pos.owner == msg.sender,Not position owner)](src/CarbonQuantumMatrixV2_8_1.sol#L398)
	- [require(bool,string)(USDT.balanceOf(address(this)) >= payout + remainingProtected,Protected reserve solvency guard)](src/CarbonQuantumMatrixV2_8_1.sol#L417-L420)

src/CarbonQuantumMatrixV2_8_1.sol#L392-L425


 - [ ] ID-77
[CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685) uses timestamp for comparisons
	Dangerous comparisons:
	- [effectiveNow > pos.lastClaimTime](src/CarbonQuantumMatrixV2_8_1.sol#L569)
	- [pos.rank > 1 && addReTopup > 0](src/CarbonQuantumMatrixV2_8_1.sol#L585)
	- [resetCount != 0](src/CarbonQuantumMatrixV2_8_1.sol#L594)
	- [pos.totalCashAccruedInPool + addCash > pos.activeCapLimit](src/CarbonQuantumMatrixV2_8_1.sol#L618)
	- [_pool == 3 && pos.rank == 5 && block.timestamp >= endTime](src/CarbonQuantumMatrixV2_8_1.sol#L634)
	- [block.timestamp > endTime](src/CarbonQuantumMatrixV2_8_1.sol#L563-L565)

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


 - [ ] ID-78
[CarbonQuantumMatrixV2_8.renewPool3Rank5(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L335-L368) uses timestamp for comparisons
	Dangerous comparisons:
	- [require(bool,string)(_posId < poolPositions[3].length,Invalid posId)](src/CarbonQuantumMatrixV2_8_1.sol#L340)
	- [require(bool,string)(pos.owner == msg.sender,Not position owner)](src/CarbonQuantumMatrixV2_8_1.sol#L344)
	- [require(bool,string)(pos.rank == 5,Only Rank 5 eligible for renewal)](src/CarbonQuantumMatrixV2_8_1.sol#L345)
	- [require(bool,string)(pos.isPermanentlyInactive,240-day cycle not yet completed)](src/CarbonQuantumMatrixV2_8_1.sol#L349)

src/CarbonQuantumMatrixV2_8_1.sol#L335-L368


 - [ ] ID-79
[CarbonQuantumMatrixV2_8._currentCumulativePrice()](src/CarbonQuantumMatrixV2_8_1.sol#L250-L269) uses timestamp for comparisons
	Dangerous comparisons:
	- [tsLast != blockTimestamp && reserve0 > 0 && reserve1 > 0](src/CarbonQuantumMatrixV2_8_1.sol#L260)

src/CarbonQuantumMatrixV2_8_1.sol#L250-L269


 - [ ] ID-80
[CarbonQuantumMatrixV2_8._distributeSequentialToken(uint8,address)](src/CarbonQuantumMatrixV2_8_1.sol#L784-L794) uses timestamp for comparisons
	Dangerous comparisons:
	- [eligible = (_pool == 1 && posCount <= 199100) || (_pool == 2 && posCount <= 24900) || (_pool == 3 && posCount <= 25000)](src/CarbonQuantumMatrixV2_8_1.sol#L787-L789)
	- [eligible && CARBON.balanceOf(address(this)) >= 1e18](src/CarbonQuantumMatrixV2_8_1.sol#L791)

src/CarbonQuantumMatrixV2_8_1.sol#L784-L794


## costly-loop
Impact: Informational
Confidence: Medium
 - [ ] ID-81
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-82
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-83
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-84
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [blockTimestampLast = blockTimestamp](src/CarbonQuantumMatrixV2_8_1.sol#L282)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-85
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-86
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-87
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer += (_fee - half)](src/CarbonQuantumMatrixV2_8_1.sol#L742)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-88
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-89
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [priceCumulativeLast = priceCumulative](src/CarbonQuantumMatrixV2_8_1.sol#L281)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-90
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-91
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer -= swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L758)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-92
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [lastTwapUpdateTimestamp = block.timestamp](src/CarbonQuantumMatrixV2_8_1.sol#L283)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


 - [ ] ID-93
[CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L735-L782) has costly operations inside a loop:
	- [buybackBuffer += swapAmount](src/CarbonQuantumMatrixV2_8_1.sol#L779)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L735-L782


 - [ ] ID-94
[CarbonQuantumMatrixV2_8.updateTwap()](src/CarbonQuantumMatrixV2_8_1.sol#L271-L287) has costly operations inside a loop:
	- [twapCarbonPerUsdt = (avgPriceUQ * 1e18) >> 112](src/CarbonQuantumMatrixV2_8_1.sol#L279)
	Calls stack containing the loop:
		CarbonQuantumMatrixV2_8.constructor(address)
		CarbonQuantumMatrixV2_8._enqueueNewPosition(uint8,address,bool)
		CarbonQuantumMatrixV2_8._settlePreviousPoolOnNextOpen(uint8,address)
		CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)
		CarbonQuantumMatrixV2_8._distributeProtocolFee(uint256)

src/CarbonQuantumMatrixV2_8_1.sol#L271-L287


## cyclomatic-complexity
Impact: Informational
Confidence: High
 - [ ] ID-95
[CarbonQuantumMatrixV2_8._lockCheckpointIterative(uint8,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L550-L685) has a high cyclomatic complexity (14).

src/CarbonQuantumMatrixV2_8_1.sol#L550-L685


## solc-version
Impact: Informational
Confidence: High
 - [ ] ID-96
Version constraint ^0.8.20 contains known severe issues (https://solidity.readthedocs.io/en/latest/bugs.html)
	- VerbatimInvalidDeduplication
	- FullInlinerNonExpressionSplitArgumentEvaluationOrder
	- MissingSideEffectsOnSelectorAccess.
It is used by:
	- [^0.8.20](src/CarbonQuantumMatrixV2_8_1.sol#L2)

src/CarbonQuantumMatrixV2_8_1.sol#L2


## low-level-calls
Impact: Informational
Confidence: High
 - [ ] ID-97
Low level call in [CarbonQuantumMatrixV2_8._safeTransfer(IERC20,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L796-L805):
	- [(success,data) = address(token).call(abi.encodeWithSelector(token.transfer.selector,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L797-L799)

src/CarbonQuantumMatrixV2_8_1.sol#L796-L805


 - [ ] ID-98
Low level call in [CarbonQuantumMatrixV2_8._safeTransferFrom(IERC20,address,address,uint256)](src/CarbonQuantumMatrixV2_8_1.sol#L807-L816):
	- [(success,data) = address(token).call(abi.encodeWithSelector(token.transferFrom.selector,from,to,value))](src/CarbonQuantumMatrixV2_8_1.sol#L808-L810)

src/CarbonQuantumMatrixV2_8_1.sol#L807-L816


## naming-convention
Impact: Informational
Confidence: High
 - [ ] ID-99
Parameter [CarbonQuantumMatrixV2_8.getPoolPositionCount(uint8)._pool](src/CarbonQuantumMatrixV2_8_1.sol#L818) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L818


 - [ ] ID-100
Parameter [CarbonQuantumMatrixV2_8.claimPosition(uint8,uint256)._pool](src/CarbonQuantumMatrixV2_8_1.sol#L392) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L392


 - [ ] ID-101
Parameter [CarbonQuantumMatrixV2_8.setRegistrationsPaused(bool)._state](src/CarbonQuantumMatrixV2_8_1.sol#L233) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L233


 - [ ] ID-102
Contract [CarbonQuantumMatrixV2_8](src/CarbonQuantumMatrixV2_8_1.sol#L55-L846) is not in CapWords

src/CarbonQuantumMatrixV2_8_1.sol#L55-L846


 - [ ] ID-103
Parameter [CarbonQuantumMatrixV2_8.claimPosition(uint8,uint256)._posId](src/CarbonQuantumMatrixV2_8_1.sol#L392) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L392


 - [ ] ID-104
Variable [CarbonQuantumMatrixV2_8.CARBON](src/CarbonQuantumMatrixV2_8_1.sol#L63) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L63


 - [ ] ID-105
Parameter [CarbonQuantumMatrixV2_8.renewPool3Rank5(uint256)._posId](src/CarbonQuantumMatrixV2_8_1.sol#L335) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L335


 - [ ] ID-106
Parameter [CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])._pools](src/CarbonQuantumMatrixV2_8_1.sol#L373) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L373


 - [ ] ID-107
Parameter [CarbonQuantumMatrixV2_8.batchSyncPositions(uint8[],uint256[])._posIds](src/CarbonQuantumMatrixV2_8_1.sol#L373) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L373


 - [ ] ID-108
Parameter [CarbonQuantumMatrixV2_8.activateAccount(string,address)._username](src/CarbonQuantumMatrixV2_8_1.sol#L289) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L289


 - [ ] ID-109
Parameter [CarbonQuantumMatrixV2_8.activateAccount(string,address)._sponsor](src/CarbonQuantumMatrixV2_8_1.sol#L289) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L289


 - [ ] ID-110
Parameter [CarbonQuantumMatrixV2_8.setDexPair(address)._pair](src/CarbonQuantumMatrixV2_8_1.sol#L208) is not in mixedCase

src/CarbonQuantumMatrixV2_8_1.sol#L208


