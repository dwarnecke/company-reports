# Walmart Inc. (WMT) compare-stage calculations
# Valuation date: 2026-11-15. Monetary amounts are USD millions except per-share values.
# Consensus source inputs are fiscal-year estimates current on 2026-11-13.
# All arithmetic uses [decimal]; discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Complete three-year aggregator consensus from QDD Research, cross-checked for
# FY2027-FY2028 against the S&P Global series surfaced by StockAnalysis.
[decimal]$ConsensusFY27Revenue = 752602
[decimal]$ConsensusFY28Revenue = 784183
[decimal]$ConsensusFY29Revenue = 820863
[decimal]$ConsensusFY27EPS = 2.88
[decimal]$ConsensusFY28EPS = 3.22
[decimal]$ConsensusFY29EPS = 3.61

# Rebase January fiscal years to the model's November 15-to-November 15 periods.
[decimal]$StubMonths = 2.5
[decimal]$ForwardMonths = 9.5
[decimal]$Months = 12

# Refute-corrected model and policy constants/schedules.
. .\04-refute-recompute.ps1 | Out-Null

# Outside-method inputs from Morningstar's latest accessible detailed model
# (valuation dated 2025-11-21): 7.3% WACC and 7,970m projected diluted shares.
[decimal]$MorningstarWACC = 0.073
[decimal]$MorningstarDetailedShares = 7970

function F2([decimal]$x) { return $x.ToString('N2') }
function F4([decimal]$x) { return $x.ToString('N4') }

"KNOWN TEST: 1.25 + 2.75 = $([decimal]1.25+[decimal]2.75); repeated 1.10 x 1.10 = $([decimal]1.10*[decimal]1.10)"

[decimal]$ConsensusP1Revenue = ($ConsensusFY27Revenue*$StubMonths + $ConsensusFY28Revenue*$ForwardMonths)/$Months
[decimal]$ConsensusP2Revenue = ($ConsensusFY28Revenue*$StubMonths + $ConsensusFY29Revenue*$ForwardMonths)/$Months
[decimal]$ConsensusP1EPS = ($ConsensusFY27EPS*$StubMonths + $ConsensusFY28EPS*$ForwardMonths)/$Months
[decimal]$ConsensusP2EPS = ($ConsensusFY28EPS*$StubMonths + $ConsensusFY29EPS*$ForwardMonths)/$Months
[decimal]$ConsensusP1NI = $ConsensusP1EPS*$Shares
[decimal]$ConsensusP2NI = $ConsensusP2EPS*$Shares

[decimal]$WeightedP1Revenue=0; [decimal]$WeightedP1NI=0
[decimal]$WeightedP2Revenue=0; [decimal]$WeightedP2NI=0
foreach($x in $all){
    $WeightedP1Revenue += $x.O.Probability*$x.F.Schedule[0].Revenue
    $WeightedP1NI += $x.O.Probability*$x.F.Schedule[0].CommonNI
    $WeightedP2Revenue += $x.O.Probability*$x.F.Schedule[1].Revenue
    $WeightedP2NI += $x.O.Probability*$x.F.Schedule[1].CommonNI
}
$O2Result = ($all | Where-Object {$_.O.ID -eq 'O2'})
$O2P1 = $O2Result.F.Schedule[0]
$O2P2 = $O2Result.F.Schedule[1]

"CONSENSUS REBASE: Period|Revenue|NetIncomeOnRunShares|EPS"
"P1|$(F2 $ConsensusP1Revenue)|$(F2 $ConsensusP1NI)|$(F4 $ConsensusP1EPS)"
"P2|$(F2 $ConsensusP2Revenue)|$(F2 $ConsensusP2NI)|$(F4 $ConsensusP2EPS)"
"MODEL COMPARISON: Period|Series|Revenue|NetIncome|EPS"
"P1|Probability-weighted|$(F2 $WeightedP1Revenue)|$(F2 $WeightedP1NI)|$(F4 ($WeightedP1NI/$Shares))"
"P1|O2 Store-Led Compounder|$(F2 $O2P1.Revenue)|$(F2 $O2P1.CommonNI)|$(F4 ($O2P1.CommonNI/$Shares))"
"P2|Probability-weighted|$(F2 $WeightedP2Revenue)|$(F2 $WeightedP2NI)|$(F4 ($WeightedP2NI/$Shares))"
"P2|O2 Store-Led Compounder|$(F2 $O2P2.Revenue)|$(F2 $O2P2.CommonNI)|$(F4 ($O2P2.CommonNI/$Shares))"

# Split consensus less O2 net income. Scale uses O2's net margin. The basis range is
# an upper bound for ordinary interest income that adjusted consensus can include but
# the policy model removes with excess assets: TTM $352m scaled with O2 revenue, after tax.
"GAP SPLIT: Period|ConsensusLessO2NI|BasisLow|BasisHigh|Scale|MarginLow|MarginHigh"
$gapRows=@()
foreach($i in 0..1){
    $consRev = @($ConsensusP1Revenue,$ConsensusP2Revenue)[$i]
    $consNI = @($ConsensusP1NI,$ConsensusP2NI)[$i]
    $row = $O2Result.F.Schedule[$i]
    [decimal]$gap = $consNI-$row.CommonNI
    [decimal]$netMargin = $row.CommonNI/$row.Revenue
    [decimal]$scale = ($consRev-$row.Revenue)*$netMargin
    [decimal]$basisHigh = [decimal]352*($row.Revenue/$TTMRevenue)*(1-$O2Result.O.TaxRate)
    [decimal]$marginLow = $gap-$scale-$basisHigh
    [decimal]$marginHigh = $gap-$scale
    $gapRows += [pscustomobject]@{Period=$i+1;Gap=$gap;BasisHigh=$basisHigh;Scale=$scale;MarginLow=$marginLow;MarginHigh=$marginHigh}
    "P$($i+1)|$(F2 $gap)|0.00|$(F2 $basisHigh)|$(F2 $scale)|$(F2 $marginLow)|$(F2 $marginHigh)"
}

# Diagnostic effect if only P1/P2 common net income were replaced with consensus,
# leaving reinvestment, later periods and terminal value unchanged.
"CONSENSUS NI-ONLY EFFECT: ID|PerShareEffect"
[decimal]$weightedConsensusEffect=0
foreach($x in $all){
    [decimal]$df1=1+$R
    [decimal]$df2=$df1*(1+$R)
    [decimal]$effect=(($ConsensusP1NI-$x.F.Schedule[0].CommonNI)/$df1 + ($ConsensusP2NI-$x.F.Schedule[1].CommonNI)/$df2)/$Shares
    $weightedConsensusEffect += $x.O.Probability*$effect
    "$($x.O.ID)|$(F2 $effect)"
}
"Weighted|$(F2 $weightedConsensusEffect)"

# One-convention-at-a-time bridge diagnostics toward Morningstar's disclosed method.
"MORNINGSTAR RATE BRIDGE: ID|ModelValue|ValueAt7.3Pct|Effect"
[decimal]$weightedRateEffect=0
foreach($x in $all){
    [decimal]$atOutsideRate=Value-AtRate -Result $x.F -Rate $MorningstarWACC
    [decimal]$effect=$atOutsideRate-$x.F.PerShare
    $weightedRateEffect += $x.O.Probability*$effect
    "$($x.O.ID)|$(F2 $x.F.PerShare)|$(F2 $atOutsideRate)|$(F2 $effect)"
}
"Weighted|$(F2 $weightedFull)|$(F2 ($weightedFull+$weightedRateEffect))|$(F2 $weightedRateEffect)"

# Isolate Morningstar's perpetuity convention that marginal RONIC equals the discount
# rate. Keep the policy r unchanged and alter only period-10 terminal reinvestment.
"TERMINAL RONIC BRIDGE: ID|CurrentRONIC|TargetRONIC|Effect"
[decimal]$weightedRonicEffect=0
[decimal]$df10=1
1..10 | ForEach-Object { $df10 *= (1+$R) }
foreach($x in $all){
    [decimal]$terminalNOPAT=$x.F.TerminalNetInvestment/$x.F.ReinvestmentRate
    [decimal]$targetNetInvestment=$terminalNOPAT*($x.F.TerminalGrowth/$R)
    [decimal]$targetOwnerCash=$x.F.TerminalOwnerCash+(1-$x.F.Leverage)*($x.F.TerminalNetInvestment-$targetNetInvestment)
    [decimal]$effect=(($targetOwnerCash-$x.F.TerminalOwnerCash)/($R-$x.F.TerminalGrowth)/$df10)/$Shares
    $weightedRonicEffect += $x.O.Probability*$effect
    "$($x.O.ID)|$(F2 ($x.F.RONIC*100))%|$(F2 ($R*100))%|$(F2 $effect)"
}
"Weighted|n/a|$(F2 ($R*100))%|$(F2 $weightedRonicEffect)"

"MORNINGSTAR SHARE BRIDGE: ID|RunShares|OutsideDetailedShares|Effect"
[decimal]$weightedShareEffect=0
foreach($x in $all){
    [decimal]$effect=($x.F.Unfloored/$MorningstarDetailedShares)-$x.F.PerShare
    $weightedShareEffect += $x.O.Probability*$effect
    "$($x.O.ID)|$(F2 $Shares)|$(F2 $MorningstarDetailedShares)|$(F2 $effect)"
}
"Weighted|$(F2 $Shares)|$(F2 $MorningstarDetailedShares)|$(F2 $weightedShareEffect)"

if([math]::Abs([double](($StubMonths+$ForwardMonths)-$Months)) -gt 1e-12){throw 'Rebase months do not sum to 12'}
if([math]::Abs([double]($prob-1)) -gt 1e-9){throw 'Outcome probabilities do not sum to one'}
"VALIDATION: consensus periods use 2.5/12 + 9.5/12; shares=$(F2 $Shares); probability=$(F2 $prob); all calculations completed."
