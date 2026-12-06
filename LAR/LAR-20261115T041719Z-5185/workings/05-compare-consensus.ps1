$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Compare-stage calculations for Lithium Argentina AG (LAR).
# Units: US$ millions except EPS and per-share values.
# Valuation date: 2026-11-14. Each model period ends one and two years later.
# The outcome inputs below are the corrected values and schedules from the
# refute stage. The outside consensus inputs are QDD Research's 2026-11-13
# fiscal-year mean estimates; 2028 sales is treated as unavailable because the
# feed displays $0 sales together with $192m EBITDA.

$known = [decimal]1 / [decimal]8
if ($known -ne [decimal]0.125) { throw 'Decimal arithmetic test failed' }

$shares = [decimal]173.1
$probability = [ordered]@{
    O1=[decimal]0.18; O2=[decimal]0.27; O3=[decimal]0.14; O4=[decimal]0.13
    O5=[decimal]0.18; O6=[decimal]0.08; O7=[decimal]0.02
}
$value = [ordered]@{
    O1=[decimal]'2.3483862242440312045215212832'
    O2=[decimal]'3.4940500212710410687419211575'
    O3=[decimal]'6.4050002173707073658758487117'
    O4=[decimal]'5.0611499738701041757286904443'
    O5=[decimal]'9.142092031242557211585510309'
    O6=[decimal]0
    O7=[decimal]0
}
$period1Revenue = [ordered]@{
    O1=[decimal]293.5296; O2=[decimal]293.5296; O3=[decimal]293.5296
    O4=[decimal]293.5296; O5=[decimal]293.5296; O6=[decimal]243.85536
    O7=[decimal]204.71808
}
$period1NI = [ordered]@{
    O1=[decimal]35.512772620; O2=[decimal]35.512772620; O3=[decimal]35.512772620
    O4=[decimal]35.512772620; O5=[decimal]35.512772620; O6=[decimal]4.417988620
    O7=[decimal]-16.798779380
}
$period2Revenue = [ordered]@{
    O1=[decimal]283.136; O2=[decimal]297.2928; O3=[decimal]283.136
    O4=[decimal]283.136; O5=[decimal]283.136; O6=[decimal]191.1168
    O7=[decimal]90.24960
}
$period2NI = [ordered]@{
    O1=[decimal]'31.158138022121193217707352816'
    O2=[decimal]'36.954056552850346072198633756'
    O3=[decimal]'31.158138022121193217707352816'
    O4=[decimal]'31.158138022121193217707352816'
    O5=[decimal]'31.158138022121193217707352816'
    O6=[decimal]'-19.661628422899984633093006162'
    O7=[decimal]-47.60092480
}

$probabilitySum=[decimal]0
$weightedValue=[decimal]0
$weightedRevenue1=[decimal]0; $weightedNI1=[decimal]0
$weightedRevenue2=[decimal]0; $weightedNI2=[decimal]0
foreach($id in $probability.Keys) {
    $p=$probability[$id]
    $probabilitySum += $p
    $weightedValue += $p*$value[$id]
    $weightedRevenue1 += $p*$period1Revenue[$id]
    $weightedNI1 += $p*$period1NI[$id]
    $weightedRevenue2 += $p*$period2Revenue[$id]
    $weightedNI2 += $p*$period2NI[$id]
}
if ([math]::Abs($probabilitySum-[decimal]1) -gt [decimal]'0.000000001') { throw 'Probabilities do not sum to one' }

# Calendar-day rebasing: P1 is 47/365 of FY2026 plus 318/365 of FY2027.
# P2 is 47/366 of FY2027 plus 319/366 of leap-year FY2028.
$p1FY26Days=[decimal]47; $p1FY27Days=[decimal]318; $p1Days=[decimal]365
$p2FY27Days=[decimal]47; $p2FY28Days=[decimal]319; $p2Days=[decimal]366
$fy26Revenue=[decimal]233; $fy27Revenue=[decimal]215
$fy26EPS=[decimal]0.17; $fy27EPS=[decimal]0.17; $fy28EPS=[decimal]0.11
$exarNineMonthSales=[decimal]526.797; $larEconomicInterest=[decimal]0.448
$nineMonthAttributedSales=$exarNineMonthSales*$larEconomicInterest
$consensusRevenue1=($fy26Revenue*$p1FY26Days+$fy27Revenue*$p1FY27Days)/$p1Days
$consensusEPS1=($fy26EPS*$p1FY26Days+$fy27EPS*$p1FY27Days)/$p1Days
$consensusNI1=$consensusEPS1*$shares
$consensusEPS2=($fy27EPS*$p2FY27Days+$fy28EPS*$p2FY28Days)/$p2Days
$consensusNI2=$consensusEPS2*$shares

# A second public feed, StockAnalysis relaying S&P Global, labels FY2026/FY2027
# EPS as non-GAAP adjusted and reports 0.69/0.75. It publishes no revenue and
# its own table shows FY2026 GAAP net income of -$14m, so the EPS-implied amount
# below is an adjusted-earnings diagnostic, not GAAP consensus net income.
$spFY26AdjustedEPS=[decimal]0.69; $spFY27AdjustedEPS=[decimal]0.75
$spAdjustedEPS1=($spFY26AdjustedEPS*$p1FY26Days+$spFY27AdjustedEPS*$p1FY27Days)/$p1Days
$spAdjustedNIImplied1=$spAdjustedEPS1*$shares

$o2Margin1=$period1NI.O2/$period1Revenue.O2
$gap1=$period1NI.O2-$consensusNI1
$scale1=($period1Revenue.O2-$consensusRevenue1)*$o2Margin1
$margin1=$gap1-$scale1 # no measurable basis item; basis is shown as N/C in report
$gap2=$period2NI.O2-$consensusNI2

[pscustomobject]@{
    ProbabilitySum=$probabilitySum
    WeightedValue=$weightedValue
    WeightedRevenueP1=$weightedRevenue1
    WeightedNIP1=$weightedNI1
    WeightedEPSP1=$weightedNI1/$shares
    O2RevenueP1=$period1Revenue.O2
    O2NIP1=$period1NI.O2
    O2EPSP1=$period1NI.O2/$shares
    ConsensusRevenueP1=$consensusRevenue1
    NineMonthAttributedSales=$nineMonthAttributedSales
    FY26OutsideSalesLessNineMonthAttributed=$fy26Revenue-$nineMonthAttributedSales
    ConsensusNIP1=$consensusNI1
    ConsensusEPSP1=$consensusEPS1
    O2MinusConsensusNIGapP1=$gap1
    ScaleP1=$scale1
    MarginResidualP1=$margin1
    WeightedRevenueP2=$weightedRevenue2
    WeightedNIP2=$weightedNI2
    WeightedEPSP2=$weightedNI2/$shares
    O2RevenueP2=$period2Revenue.O2
    O2NIP2=$period2NI.O2
    O2EPSP2=$period2NI.O2/$shares
    ConsensusRevenueP2='N/C: FY2028 sales estimate is missing'
    ConsensusNIP2=$consensusNI2
    ConsensusEPSP2=$consensusEPS2
    O2MinusConsensusNIGapP2=$gap2
    SPAdjustedEPSP1=$spAdjustedEPS1
    SPAdjustedNIImpliedP1=$spAdjustedNIImplied1
}
