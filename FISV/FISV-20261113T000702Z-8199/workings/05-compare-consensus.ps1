$ErrorActionPreference = 'Stop'

# Fiserv compare-stage calculations.
# USD millions except EPS and per-share values. The corrected refute-stage
# schedules are the model input; consensus estimates are calendar-year figures.
# Outside consensus source: QDD Research, report dated 2026-11-11.

function D5([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function DF5([decimal]$rate,[int]$period) {
    $factor = D5 '1'
    foreach ($n in 1..$period) { $factor = $factor * ((D5 '1') + $rate) }
    $factor
}

# Required known-value decimal test.
$smoke = (D5 '0.1') + (D5 '0.2')
if ($smoke -ne (D5 '0.3')) { throw 'Decimal smoke test failed' }

# Load the corrected schedules without importing their printed report.
. "$PSScriptRoot\04-refute-recompute.ps1" *> $null

# Calendar-year consensus: adjusted revenue and normalized/adjusted EPS.
# The $19.517bn FY2026 estimate matches Fiserv's adjusted-revenue guide rather
# than GAAP revenue including postage reimbursements, despite the feed's
# generic "Sales" label. All model revenue comparisons below therefore remove
# postage reimbursements too.
$consensus = [ordered]@{
    Y2026 = [pscustomobject]@{ Revenue = D5 '19517'; EPS = D5 '7.28' }
    Y2027 = [pscustomobject]@{ Revenue = D5 '20161'; EPS = D5 '7.97' }
    Y2028 = [pscustomobject]@{ Revenue = D5 '20913'; EPS = D5 '8.96' }
}

# Re-base calendar-year estimates onto the run's exact forward periods.
# P1 is 49/365 of FY2026 plus 316/365 of FY2027.
# P2 is 49/365 of FY2027 plus 317/366 of leap-year FY2028.
$p1w26 = (D5 '49') / (D5 '365')
$p1w27 = (D5 '316') / (D5 '365')
$p2w27 = (D5 '49') / (D5 '365')
$p2w28 = (D5 '317') / (D5 '366')

function Rebase-Consensus([decimal]$wA,[int]$yearA,[decimal]$wB,[int]$yearB) {
    $a = $consensus["Y$yearA"]
    $b = $consensus["Y$yearB"]
    $revenue = ($wA * $a.Revenue) + ($wB * $b.Revenue)
    $eps = ($wA * $a.EPS) + ($wB * $b.EPS)
    $netIncome = $eps * $shares
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$eps }
}

$consP1 = Rebase-Consensus $p1w26 2026 $p1w27 2027
$consP2 = Rebase-Consensus $p2w27 2027 $p2w28 2028

function Model-Series([int]$rowIndex) {
    $revenue = D5 '0'; $netIncome = D5 '0'
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        if ($id -eq 'O5') {
            $postage = ($q426Postage*$stub) + (($fy26Postage*(D5 '0.95'))*$nextYear)
            if ($rowIndex -ge 1) { $postage *= (D5 '0.93') }
            if ($rowIndex -ge 2) { $postage *= (D5 '0.90') }
            $adjustedRevenue = $final[$id].Rows[$rowIndex].Revenue - $postage
        } else {
            $adjustedRevenue = $final[$id].Rows[$rowIndex].M + $final[$id].Rows[$rowIndex].F
        }
        $revenue += $final[$id].P * $adjustedRevenue
        $netIncome += $final[$id].P * $final[$id].Rows[$rowIndex].NI
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=($netIncome/$shares) }
}

$weightedP1 = Model-Series 0
$weightedP2 = Model-Series 1
$o1P1 = [pscustomobject]@{ Revenue=($final['O1'].Rows[0].M+$final['O1'].Rows[0].F); NetIncome=$final['O1'].Rows[0].NI; EPS=($final['O1'].Rows[0].NI/$shares); TotalRevenue=$final['O1'].Rows[0].Revenue }
$o1P2 = [pscustomobject]@{ Revenue=($final['O1'].Rows[1].M+$final['O1'].Rows[1].F); NetIncome=$final['O1'].Rows[1].NI; EPS=($final['O1'].Rows[1].NI/$shares); TotalRevenue=$final['O1'].Rows[1].Revenue }

# Split consensus minus highest-probability O1 net income into basis, scale,
# and the residual margin component. Basis is after-tax acquired-intangible
# amortization excluded by Fiserv's adjusted EPS definition but included in
# policy normalized common net income.
function Gap-Parts([int]$rowIndex,[pscustomobject]$cons,[pscustomobject]$model) {
    $afterTaxAcqAmort = $model.TotalRevenue * $acqAmort[$rowIndex] * ((D5 '1') - $tax[$rowIndex])
    $netMargin = $model.NetIncome / $model.Revenue
    $scale = ($cons.Revenue - $model.Revenue) * $netMargin
    $gap = $cons.NetIncome - $model.NetIncome
    $margin = $gap - $afterTaxAcqAmort - $scale
    [pscustomobject]@{ Gap=$gap; Basis=$afterTaxAcqAmort; Scale=$scale; Margin=$margin; ModelNetMargin=$netMargin }
}

$gapP1 = Gap-Parts 0 $consP1 $o1P1
$gapP2 = Gap-Parts 1 $consP2 $o1P2

# Diagnostic only: reprice the corrected owner-cash paths at Morningstar's
# reported 8.9% cost of equity instead of this run's policy rate of 9.51%.
$morningstarCostOfEquity = D5 '0.089'
function Reprice-At([string]$id,[decimal]$rate) {
    $x = $final[$id]
    $pv = D5 '0'
    foreach ($row in $x.Rows) { $pv += $row.OwnerCash / (DF5 $rate $row.Period) }
    if ($id -ne 'O5') {
        $pv += ($x.TerminalOwnerCash / ($rate - $x.G)) / (DF5 $rate 10)
    }
    $perShare = $pv / $shares
    if ($id -eq 'O5' -and $perShare -lt (D5 '0')) { $perShare = D5 '0' }
    $perShare
}

$rateBridge = @{}
$rateBridgeWeighted = D5 '0'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $alt = Reprice-At $id $morningstarCostOfEquity
    $rateBridge[$id] = [pscustomobject]@{ Base=$final[$id].PerShare; At89=$alt; Effect=($alt-$final[$id].PerShare) }
    $rateBridgeWeighted += $final[$id].P * $alt
}
$baseWeighted = Weighted $final
$rateBridgeEffect = $rateBridgeWeighted - $baseWeighted

$morningstarFairValue = D5 '106'
$investingProFairValue = D5 '80.61'
$morningstarReportedDifference = $morningstarFairValue - $baseWeighted
$investingProReportedDifference = $investingProFairValue - $baseWeighted

# Exact controls.
$probabilitySum = D5 '0'
foreach ($id in @('O1','O2','O3','O4','O5')) { $probabilitySum += $final[$id].P }
if ([math]::Abs([double]($probabilitySum - (D5 '1'))) -gt 0.000000001) { throw 'Probability sum failed' }

Write-Output "Decimal test | 0.1 + 0.2 = $smoke"
Write-Output ("Weights | P1 {0}/{1} + {2}/{3}; P2 {4}/{5} + {6}/{7}" -f 49,365,316,365,49,365,317,366)
Write-Output "Calendar consensus"
foreach ($year in $consensus.Keys) {
    Write-Output ("{0} | revenue {1:N3} | EPS {2:N4} | NI on {3:N6} shares {4:N3}" -f $year.Substring(1),$consensus[$year].Revenue,$consensus[$year].EPS,$shares,($consensus[$year].EPS*$shares))
}
Write-Output "`nRebased comparison"
Write-Output 'Period | Series | Revenue | Net income | EPS'
foreach ($row in @(
    [pscustomobject]@{Period='P1 2027-11-12';Series='Consensus adjusted';X=$consP1},
    [pscustomobject]@{Period='P1 2027-11-12';Series='Probability-weighted model';X=$weightedP1},
    [pscustomobject]@{Period='P1 2027-11-12';Series='O1 highest probability';X=$o1P1},
    [pscustomobject]@{Period='P2 2028-11-12';Series='Consensus adjusted';X=$consP2},
    [pscustomobject]@{Period='P2 2028-11-12';Series='Probability-weighted model';X=$weightedP2},
    [pscustomobject]@{Period='P2 2028-11-12';Series='O1 highest probability';X=$o1P2}
)) { Write-Output ("{0} | {1} | {2:N3} | {3:N3} | {4:N4}" -f $row.Period,$row.Series,$row.X.Revenue,$row.X.NetIncome,$row.X.EPS) }

Write-Output "`nGap decomposition: consensus adjusted NI minus O1 policy NI"
Write-Output 'Period | Gap | Basis | Scale | Margin residual | O1 net margin'
Write-Output ("P1 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:P6}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.ModelNetMargin)
Write-Output ("P2 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:P6}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.ModelNetMargin)
if (($gapP1.Basis+$gapP1.Scale+$gapP1.Margin) -ne $gapP1.Gap) { throw 'P1 gap does not add' }
if (($gapP2.Basis+$gapP2.Scale+$gapP2.Margin) -ne $gapP2.Gap) { throw 'P2 gap does not add' }

Write-Output "`nMorningstar rate diagnostic"
Write-Output 'Outcome | Base at 9.51% | At 8.90% | Effect'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N6}" -f $id,$rateBridge[$id].Base,$rateBridge[$id].At89,$rateBridge[$id].Effect)
}
Write-Output ("Weighted | {0:N6} | {1:N6} | {2:N6}" -f $baseWeighted,$rateBridgeWeighted,$rateBridgeEffect)
Write-Output ("Reported outside-value differences only | Morningstar 106 minus model {0:N6} | InvestingPro 80.61 minus model {1:N6}" -f $morningstarReportedDifference,$investingProReportedDifference)
Write-Output ("Probability sum | {0}" -f $probabilitySum)
