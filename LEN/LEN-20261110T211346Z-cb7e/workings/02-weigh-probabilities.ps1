# Lennar Corporation (LEN) weigh-stage probability and partition checks
# Valuation date and period endpoints are calendar anniversaries, not fiscal years.
# Dollar inputs are $ millions. Probabilities are unconditional decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reproduced research-stage TTM owner-cash bridge.
$revenue = [decimal]31973.076
$netIncome = [decimal]1308.268
$da = [decimal]139.594
$capex = [decimal]126.034
$workingCapitalInvestment = [decimal]1148.711
$otherReinvestment = [decimal]0
$netBorrowing = [decimal]497.548

$preFinancingOwnerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
$policyOwnerCash = $preFinancingOwnerCash + $netBorrowing
$preFinancingMargin = $preFinancingOwnerCash / $revenue
$policyMargin = $policyOwnerCash / $revenue

# Final unconditional outcome probabilities. Do not rescale these values.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Scale Flywheel'; Probability=[decimal]0.25},
    [pscustomobject]@{ID='O2'; Name='Land-Light Continuity'; Probability=[decimal]0.47},
    [pscustomobject]@{ID='O3'; Name='Demand Reset'; Probability=[decimal]0.20},
    [pscustomobject]@{ID='O4'; Name='Architecture Reset'; Probability=[decimal]0.06},
    [pscustomobject]@{ID='O5'; Name='Financial Failure'; Probability=[decimal]0.02}
)

$sum = ($outcomes | Measure-Object Probability -Sum).Sum
$tolerance = [decimal]0.000000001
$difference = $sum - [decimal]1
if ($difference -lt 0) { $difference = -$difference }
if ($difference -gt $tolerance) {
    throw "Probability sum $sum is outside tolerance."
}

'Research-stage owner-cash bridge check ($m):'
'  Pre-financing owner cash = NI + D&A - capex - WC - other = {0:N3}' -f $preFinancingOwnerCash
'  Policy owner cash = pre-financing owner cash + net borrowing = {0:N3}' -f $policyOwnerCash
'  Pre-financing owner-cash margin = {0:P4}' -f $preFinancingMargin
'  Policy owner-cash margin = {0:P4}' -f $policyMargin
''
'Unconditional probabilities:'
foreach ($o in $outcomes) {
    '  {0} {1,-47} {2:P2}' -f $o.ID,$o.Name,$o.Probability
}
'  Sum                                             {0:N12}' -f $sum
''

# The ordered partition tests O5, O4 and O3 first. O1 is then tested; O2 is residual.
$pO5 = ($outcomes | Where-Object ID -eq 'O5').Probability
$pO4 = ($outcomes | Where-Object ID -eq 'O4').Probability
$pO3 = ($outcomes | Where-Object ID -eq 'O3').Probability
$pO1 = ($outcomes | Where-Object ID -eq 'O1').Probability
$pO2 = ($outcomes | Where-Object ID -eq 'O2').Probability
$survive = [decimal]1 - $pO5
$noArchitectureReset = $survive - $pO4
$noProductionReset = $noArchitectureReset - $pO3
'Conditional branch checks implied by the ordered tests:'
'  P(O5) = {0:P4}' -f $pO5
'  P(O4 | no O5) = {0:P4}' -f ($pO4 / $survive)
'  P(O3 | no O5/O4) = {0:P4}' -f ($pO3 / $noArchitectureReset)
'  P(O1 | no O5/O4/O3) = {0:P4}' -f ($pO1 / $noProductionReset)
'  P(O2 | no O5/O4/O3) = {0:P4}' -f ($pO2 / $noProductionReset)
''

$valuationDate = [datetime]'2026-11-10'
'Partition endpoints:'
1..10 | ForEach-Object {
    $endpoint = $valuationDate.AddYears($_)
    '  P{0}: {1:yyyy-MM-dd}' -f $_,$endpoint
}

''
'Outcome owner-cash margin ranges (percentage of revenue):'
'  Formula: NI + D&A - capex - WC investment - other reinvestment + net borrowing.'
$economics = @(
    [pscustomobject]@{ID='O1 stabilized'; NILow=7.5; NIHigh=9.5; DALow=.4; DAHigh=.4; CapexLow=.5; CapexHigh=.6; WCLow=1.0; WCHigh=2.0; OtherLow=0; OtherHigh=.3; BorrowLow=-1.0; BorrowHigh=0},
    [pscustomobject]@{ID='O2 continuing'; NILow=5.0; NIHigh=7.0; DALow=.4; DAHigh=.4; CapexLow=.5; CapexHigh=.6; WCLow=2.0; WCHigh=4.0; OtherLow=0; OtherHigh=.3; BorrowLow=0; BorrowHigh=.5},
    [pscustomobject]@{ID='O3 contraction'; NILow=-2.0; NIHigh=3.0; DALow=.4; DAHigh=.4; CapexLow=.4; CapexHigh=.6; WCLow=-6.0; WCHigh=-2.0; OtherLow=0; OtherHigh=.5; BorrowLow=-1.0; BorrowHigh=1.0},
    [pscustomobject]@{ID='O3 stabilized'; NILow=3.5; NIHigh=6.0; DALow=.4; DAHigh=.4; CapexLow=.5; CapexHigh=.6; WCLow=1.0; WCHigh=3.0; OtherLow=0; OtherHigh=.3; BorrowLow=-1.0; BorrowHigh=0},
    [pscustomobject]@{ID='O4 reset'; NILow=-1.0; NIHigh=3.0; DALow=.4; DAHigh=.4; CapexLow=.5; CapexHigh=.7; WCLow=3.0; WCHigh=7.0; OtherLow=1.0; OtherHigh=2.0; BorrowLow=2.0; BorrowHigh=5.0},
    [pscustomobject]@{ID='O4 rebuilt'; NILow=2.5; NIHigh=6.0; DALow=.4; DAHigh=.4; CapexLow=.5; CapexHigh=.7; WCLow=1.5; WCHigh=4.0; OtherLow=.2; OtherHigh=1.0; BorrowLow=0; BorrowHigh=2.0}
)
foreach ($e in $economics) {
    # Worst case uses low earnings/D&A/borrowing and high uses of cash.
    $low = [decimal]$e.NILow + [decimal]$e.DALow - [decimal]$e.CapexHigh - [decimal]$e.WCHigh - [decimal]$e.OtherHigh + [decimal]$e.BorrowLow
    # Best case uses high earnings/D&A/borrowing and low uses of cash.
    $high = [decimal]$e.NIHigh + [decimal]$e.DAHigh - [decimal]$e.CapexLow - [decimal]$e.WCLow - [decimal]$e.OtherLow + [decimal]$e.BorrowHigh
    $preFinLow = $low - [decimal]$e.BorrowLow
    $preFinHigh = $high - [decimal]$e.BorrowHigh
    '  {0,-15} pre-financing={1,6:N1}% to {2,5:N1}%  policy={3,6:N1}% to {4,5:N1}%' -f $e.ID,$preFinLow,$preFinHigh,$low,$high
}
