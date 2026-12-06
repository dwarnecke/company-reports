$ErrorActionPreference = 'Stop'

# Outside inputs are confined to diagnostics. USD millions and USD per diluted share.
# MarketScreener Projected Income Statement, November 30 retrieval, annual and quarterly rows.
$fy26VendorRevenue=20830D
$fy26VendorIncome=1448D
$fy27VendorRevenue=23476D
$fy27VendorIncome=1955D
$fy28VendorRevenue=26145D
$fy28VendorIncome=2242D
$q4_26VendorRevenue=5450D
$q4_26VendorIncome=361.5D
$q4_27VendorRevenue=6196D
$q4_27VendorIncome=515D
$firstThree28VendorRevenue=6191D,6389D,6602D
$firstThree28VendorIncome=511D,538D,522D
$simplyWallStRate=0.0877D
$swsShownStableBook=92.13D
$swsShownStableEPS=29.42D
$swsShownEquityCharge=8.74D
$levinMultiple=14D
$fadeYears=10 # One diagnostic within the Morningstar methodology's wide-moat range.
$truistInterest=425D,435D,479D # FY2026 through FY2028, secondary summary of November 24 sell-side note.
$vendorEBIT27=2906D
$vendorInterest27=460.1D
$vendorEBT27=2643D
$octoberInsuredSweep=37300D # LPL October monthly historical activity, insured cash account sweep.
$octoberTotalBankSweep=52900D # LPL October monthly historical activity, Total Bank Sweep.
$outsideSweepShock=0.005D # Levin's public 50 bp cash sensitivity, isolated here from other changes.

# Use all corrected schedules as valuation controls, with both refute corrections enabled.
$null = . (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')

function Shift-FiscalYear([decimal]$Annual, [decimal]$IncomingFourthQuarter, [decimal]$OutgoingFourthQuarter) {
    $Annual + ($IncomingFourthQuarter-$OutgoingFourthQuarter)/3D
}
if ((Shift-FiscalYear 120D 33D 30D) -ne 121D) { throw 'Known stub calculation failed.' }

function Annual-CompoundRate([decimal]$Start,[decimal]$End,[int]$Years) {
    $low=-0.99D
    $high=1D
    foreach ($iteration in 1..90) {
        $mid=($low+$high)/2D
        $estimate=$Start
        foreach ($i in 1..$Years) { $estimate*=1D+$mid }
        if ($estimate -lt $End) { $low=$mid } else { $high=$mid }
    }
    ($low+$high)/2D
}
if ([decimal]::Round((Annual-CompoundRate 100D 121D 2),8) -ne 0.10D) { throw 'Known compounding check failed.' }

$q4_28VendorRevenue=$fy28VendorRevenue-(Sum-Decimal $firstThree28VendorRevenue)
$q4_28VendorIncome=$fy28VendorIncome-(Sum-Decimal $firstThree28VendorIncome)
$vendorRevenue=@(
    (Shift-FiscalYear $fy27VendorRevenue $q4_26VendorRevenue $q4_27VendorRevenue)
    (Shift-FiscalYear $fy28VendorRevenue $q4_27VendorRevenue $q4_28VendorRevenue)
)
$vendorIncome=@(
    (Shift-FiscalYear $fy27VendorIncome $q4_26VendorIncome $q4_27VendorIncome)
    (Shift-FiscalYear $fy28VendorIncome $q4_27VendorIncome $q4_28VendorIncome)
)
$rebuilt = [ordered]@{}
$withSwsRate = [ordered]@{}
foreach ($id in $scenarios.Keys) {
    $rebuilt[$id] = Rebuild $scenarios[$id] $r $debtFraction $false $true $true
    $withSwsRate[$id] = Rebuild $scenarios[$id] $simplyWallStRate $debtFraction $false $true $true
}

$theConsensus = foreach ($period in 1..2) {
    $index=$period-1
    $anchor=$rebuilt.A.Rows[$index]
    $weightedSales=0D
    $weightedNI=0D
    foreach ($id in $scenarios.Keys) {
        $weightedSales+=$scenarios[$id].P*$rebuilt[$id].Rows[$index].Revenue
        $weightedNI+=$scenarios[$id].P*$rebuilt[$id].Rows[$index].NI
    }
    [pscustomobject]@{Period=$period; Series='Rebased consensus'; Revenue=$vendorRevenue[$index]; NI=$vendorIncome[$index]; EPS=$vendorIncome[$index]/$diluted}
    [pscustomobject]@{Period=$period; Series='Probability weighted'; Revenue=$weightedSales; NI=$weightedNI; EPS=$weightedNI/$diluted}
    [pscustomobject]@{Period=$period; Series='A Platform Holds'; Revenue=$anchor.Revenue; NI=$anchor.NI; EPS=$anchor.NI/$diluted}
}

$gaps = foreach ($period in 1..2) {
    $index=$period-1
    $anchor=$rebuilt.A.Rows[$index]
    $diff=$vendorIncome[$index]-$anchor.NI
    $revDiff=$vendorRevenue[$index]-$anchor.Revenue
    $scale=$revDiff*($anchor.NI/$anchor.Revenue)
    [pscustomobject]@{Period=$period; RevenueGap=$revDiff; NIGap=$diff; AMargin=$anchor.NI/$anchor.Revenue; Scale=$scale; UnassignedBasisAndMargin=$diff-$scale}
}

function At-ResidualIncomeBasis($Path,$Case,[decimal]$Rate) {
    # Clean-surplus restatement of the same assets and distributions.
    $beginBook=$bookIC-$faceDebt
    $endBook=$beginBook
    $total=$beginBook
    $df=1D
    foreach ($row in $Path.Rows) {
        $economicNI=$row.NI
        if ($row.Period -eq 1) { $economicNI-=$Case.Conversion }
        $df/=(1D+$Rate)
        $total+=($economicNI-$Rate*$endBook)*$df
        $endBook=$row.Equity
    }
    $total+=($Path.TV-$endBook)*$df+$excessBefore-$dividendCash
    [math]::Max(0D,$total/$diluted)
}

function With-ExtendedTerminal($Path,$Case,[bool]$Fade) {
    # Preserve the model's terminal earnings growth and funding conventions.
    # The only change in the fade case is the return on marginal reinvestment.
    $df=1D
    foreach ($i in 1..10) { $df/=(1D+$r) }
    $targetReturn=$Case.R
    if ($targetReturn -eq 0D) { $targetReturn=$r }
    $ni=$Path.Payout+(1D-$debtFraction)*$Path.Reinvest
    $nopat=$Path.NOPAT
    $pv=$Path.PVYears
    foreach ($i in 1..$fadeYears) {
        $currentReturn=$targetReturn
        if ($Fade) { $currentReturn=$r+($targetReturn-$r)*[decimal]($fadeYears-$i+1)/[decimal]$fadeYears }
        $df/=(1D+$r)
        $pv+=($ni-(1D-$debtFraction)*$Case.G/$currentReturn*$nopat)*$df
        $ni*=1D+$Case.G
        $nopat*=1D+$Case.G
    }
    $continuingReturn=$targetReturn
    if ($Fade) { $continuingReturn=$r }
    $pv+=($ni-(1D-$debtFraction)*$Case.G/$continuingReturn*$nopat)*$df/($r-$Case.G)
    [math]::Max(0D,($pv+$excessBefore-$dividendCash)/$diluted)
}

function With-StableBookRetention($Path,$Case,[decimal]$Rate) {
    # Apply the outside stable-book formula at our own explicit forecast endpoint.
    $endBook=$Path.Rows[-1].Equity
    $nextNI=$Path.Payout+(1D-$debtFraction)*$Path.Reinvest
    $terminal=$endBook+($nextNI-$Rate*$endBook)/($Rate-$Case.G)
    $df=1D
    foreach ($i in 1..10) { $df/=(1D+$Rate) }
    [math]::Max(0D,($Path.PVYears+$terminal*$df+$excessBefore-$dividendCash)/$diluted)
}

$anchorValue=0D
$residualValue=0D
$residualSwsRate=0D
$swsStableBookValue=0D
$extendedValue=0D
$morningstarFade=0D
$weightedP1Income=0D
$weightedFY27Income=0D
# December EBIT from the model's Q4 operating estimate and one month of corrected opening cash coupon.
$decemberIncome=(($q4-(Sum-Decimal $q4Costs))/3D-(Sum-Decimal @($contracts | ForEach-Object { $_[0]*$_[1] }))/12D)*(1D-$tax)
foreach ($id in $scenarios.Keys) {
    $p=$scenarios[$id].P
    $case=$scenarios[$id]
    $path=$rebuilt[$id]
    $anchorValue+=$p*$path.Value
    $residualValue+=$p*(At-ResidualIncomeBasis $path $case $r)
    $residualSwsRate+=$p*(At-ResidualIncomeBasis $withSwsRate[$id] $case $simplyWallStRate)
    $swsStableBookValue+=$p*(With-StableBookRetention $withSwsRate[$id] $case $simplyWallStRate)
    $extendedValue+=$p*(With-ExtendedTerminal $path $case $false)
    $morningstarFade+=$p*(With-ExtendedTerminal $path $case $true)
    $weightedP1Income+=$p*$path.Rows[0].NI
    $weightedFY27Income+=$p*(($path.Rows[0].NI-$decemberIncome-$credit)*12D/11D+$credit)
}
if ([decimal]::Round($anchorValue,2) -ne 316.75D -or
    [math]::Abs($residualValue-$anchorValue) -gt 0.0000001D -or
    [math]::Abs($extendedValue-$anchorValue) -gt 0.0000001D) { throw 'Bridge invariance check failed.' }
$levinP1=$levinMultiple*$weightedP1Income/$diluted
$levinFY27=$levinMultiple*$weightedFY27Income/$diluted

$theConsensus | Format-Table -AutoSize | Out-String -Width 190
$gaps | Format-Table -AutoSize | Out-String -Width 190
[pscustomobject]@{
    ReconstructedQ4FY28Revenue=$q4_28VendorRevenue; ReconstructedQ4FY28NI=$q4_28VendorIncome
    FY26AnnualImpliedQ4Revenue=$fy26VendorRevenue-$history.Revenue[1]
    FY26AnnualImpliedQ4NI=$fy26VendorIncome-($history.Pretax[1]-$history.Tax[1])
    Anchor=$anchorValue; ExtendNoFadeValue=$extendedValue; ExtendNoFadeEffect=$extendedValue-$anchorValue
    MorningstarFadeValue=$morningstarFade; MorningstarFadeEffect=$morningstarFade-$extendedValue
    ResidualIncomeValue=$residualValue; ResidualIncomeEffect=$residualValue-$anchorValue
    SwsRateValue=$residualSwsRate; SwsRateEffect=$residualSwsRate-$residualValue
    SwsStableBookValue=$swsStableBookValue; SwsStableBookEffect=$swsStableBookValue-$residualSwsRate
    SwsRebuiltEquityCharge=$swsShownStableBook*$simplyWallStRate
    SwsRebuiltExcessEarnings=$swsShownStableEPS-$swsShownStableBook*$simplyWallStRate
    SwsEquityChargeDiscrepancy=$swsShownEquityCharge-$swsShownStableBook*$simplyWallStRate
    LevinP1Value=$levinP1; LevinP1Effect=$levinP1-$anchorValue; LevinFY27Value=$levinFY27; LevinCalendarEffect=$levinFY27-$levinP1
    KnownModelIncomeStripAfterTax=$strippedIncome*(1D-$tax); AInterestP1=$rebuilt.A.Rows[0].Interest; AInterestP2=$rebuilt.A.Rows[1].Interest
    TruistInterestP1=($truistInterest[0]-$history.Interest[1])/3D+11D*$truistInterest[1]/12D
    TruistInterestP2=($truistInterest[1]+11D*$truistInterest[2])/12D
    VendorUnreconciledFY27EBT=$vendorEBT27-($vendorEBIT27-$vendorInterest27)
    ARevenueTenYearCAGR=Annual-CompoundRate $previousSales $rebuilt.A.Rows[-1].Revenue 10
    IsolatedInsuredSweepShockEPS=$octoberInsuredSweep*$outsideSweepShock*(1D-$tax)/$diluted
    IsolatedAllBankSweepShockEPS=$octoberTotalBankSweep*$outsideSweepShock*(1D-$tax)/$diluted
} | Format-List | Out-String -Width 190
