# 02-model-tests.ps1. The ranges were written before follow-up source work.
[CmdletBinding()] param([switch]$PreReview)
$driverRanges=@(
  @{ID='T01'; Name='TerminalGrowth'; Low=.0275d; High=.041d; Up='Long-run real output and paid design workloads compound faster'; Down='Mature nominal spend or achievable pricing grows more slowly'}
  @{ID='T02'; Name='EdaDemand'; Low=-.025d; High=.022d; Up='Paid designs and usage across multiple cohorts increase'; Down='Start counts are flat or extra machine work displaces paid seats'}
  @{ID='T03'; Name='SimulationDemand'; Low=-.022d; High=.028d; Up='ACV expansion and newly purchased physics workloads separate from booked revenue'; Down='Existing test budgets shift slowly and recognized sales overstate recurring buying'}
  @{ID='T04'; Name='IPAttach'; Low=-.026d; High=.029d; Up='More reusable IP content per successful chip and repeat royalties'; Down='Custom engineering fees displace reusable blocks and royalty per unit falls'}
  @{ID='T05'; Name='CostLeverage'; Low=-.047d; High=.036d; Up='Sustained R&D or sales leverage after charging share pay'; Down='Comparable pricing requires maintaining field engineering and product investment'}
  @{ID='T06'; Name='NetPrice'; Low=-.019d; High=.015d; Up='Usage uplifts and effective annual renewal realization'; Down='Bundled discounts and pool consolidation offset price lists'}
  @{ID='T07'; Name='CashTax'; Low=.18d; High=.255d; Up='Share-deduction effects and research credits fade or geographic mix raises cash tax'; Down='Research credits and domestic expensing keep real cash rates below statutory totals'}
  @{ID='T08'; Name='CapexFactor'; Low=.77d; High=1.28d; Up='Owned emulation and compute capacity require more purchases'; Down='Hosted compute and third-party infrastructure substitute for owned assets'}
  @{ID='T09'; Name='DeferredFactor'; Low=.82d; High=1.12d; Up='Ratable renewal cohorts and longer prepayment terms'; Down='Customer bargaining or early-payment reversal reduces the funding float'}
  @{ID='T10'; Name='TerminalROIC'; Low=-.020d; High=.035d; Up='Operating capital productivity rises after fully charging lifetime reinvestment'; Down='Excess returns reflect omitted development capital or acquired moat decay'}
  @{ID='T11'; Name='CycleDepth'; Low=.075d; High=.22d; Up='New project deferrals reach a larger fraction of purchase budgets'; Down='Contract commitments defer reported and monetary effects'}
  @{ID='T12'; Name='InterestSpread'; Low=-.006d; High=.013d; Up='Investment-grade spreads widen amid weaker cash conversion'; Down='Faster paydown or investment-grade refinancing narrows spreads'}
  @{ID='T13'; Name='CashBuffer'; Low=.04d; High=.10d; Up='Greater intrayear payment and payroll volatility'; Down='Committed revolving availability and prepaid subscriptions allow low buffers'}
  @{ID='T14'; Name='TrappedCash'; Low=0d; High=.45d; Up='Restricted remittances, collateral, or permanent regional working balances'; Down='Repatriation and local available credit prove funding access'}
  @{ID='T15'; Name='StubCashWC'; Low=0d; High=.24d; Up='Collections slow and advance receipts unwind faster before valuation'; Down='Recurring billings and collection discipline leave more cash'}
  @{ID='T17'; Name='NondeductibleAcq'; Low=.70d; High=1d; Up='Asset transfer and recognized tax bases imply little tax amortization'; Down='More purchase value receives usable tax basis'}
  @{ID='T16'; Name='DistressAssetSale'; Low=3.5d; High=10.5d; Up='Competitive bids for anchor assets preserve portfolio value'; Down='Loss of qualification or licenses cuts buyer participation'}
)
$scriptPath=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$base=& $scriptPath -Mode Results -PreReview:$PreReview
$results=foreach ($test in $driverRanges) {
    $change=@{}
    $change[$test.Name]=$test.Low
    $low=& $scriptPath -Mode Weighted -Change $change -PreReview:$PreReview
    $change[$test.Name]=$test.High
    $high=& $scriptPath -Mode Weighted -Change $change -PreReview:$PreReview
    [pscustomobject]@{
        Test=$test.ID; Assumption=$test.Name; Low=$test.Low; High=$test.High
        LowValue=[decimal]::Round($low,2); HighValue=[decimal]::Round($high,2)
        Move=[decimal]::Round([Math]::Abs([decimal]($high-$low)),2)
    }
}
$results | Sort-Object Move -Descending | Format-Table -AutoSize
$lower=& $scriptPath -Mode Results -RateShift (-.01d) -PreReview:$PreReview
$higher=& $scriptPath -Mode Results -RateShift .01d -PreReview:$PreReview
$noBorrow=& $scriptPath -Mode Results -NoBorrowing -PreReview:$PreReview
$hold=& $scriptPath -Mode Results -HoldRatios -PreReview:$PreReview
for ($i=0; $i -lt $base.Paths.Count; $i++) {
    [pscustomobject]@{
        ID=$base.Paths[$i].ID; Base=[decimal]::Round($base.Paths[$i].Value,2)
        Minus100bp=[decimal]::Round($lower.Paths[$i].Value,2); Plus100bp=[decimal]::Round($higher.Paths[$i].Value,2)
        NoNewBorrowing=[decimal]::Round($noBorrow.Paths[$i].Value,2); HoldRatios=[decimal]::Round($hold.Paths[$i].Value,2)
    }
} 
[pscustomobject]@{
    Weighted=[decimal]::Round($base.Weighted,2); Minus100bp=[decimal]::Round($lower.Weighted,2)
    Plus100bp=[decimal]::Round($higher.Weighted,2); NoNewBorrowing=[decimal]::Round($noBorrow.Weighted,2)
    HoldRatios=[decimal]::Round($hold.Weighted,2)
} | Format-List


