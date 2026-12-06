# Boeing compare-stage calculations
# USD millions except per-share amounts; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$compareDecimalTest = [decimal]17 / [decimal]8
if ($compareDecimalTest -ne [decimal]2.125) { throw 'Decimal arithmetic sanity test failed' }

# Load the refute-stage independently rebuilt schedules and corrected steady-state
# terminal values. Suppress its report output; this script prints only compare work.
. .\04-refute-audit.ps1 | Out-Null

# Current consensus from S&P Global Market Intelligence as displayed by Simply
# Wall St on 2026-11-09. "Earnings" is GAAP common-attributable income: its
# historical values equal Boeing's filed common-attributable figures.
$consensus = @{
    2026 = [pscustomobject]@{ Revenue=[decimal]96788; Earnings=[decimal]-1133 }
    2027 = [pscustomobject]@{ Revenue=[decimal]109368; Earnings=[decimal]1837 }
    2028 = [pscustomobject]@{ Revenue=[decimal]121903; Earnings=[decimal]5180 }
}

$runShares = [decimal]829.349940

# P1 is 52 days of calendar 2026 plus 313 days of calendar 2027.
# P2 spans leap day: 52/365 of 2027 plus 314/366 of 2028.
function Get-RebasedConsensus([int]$period) {
    if ($period -eq 1) {
        $revenue = $consensus[2026].Revenue*[decimal]52/[decimal]365 + $consensus[2027].Revenue*[decimal]313/[decimal]365
        $earnings = $consensus[2026].Earnings*[decimal]52/[decimal]365 + $consensus[2027].Earnings*[decimal]313/[decimal]365
    } elseif ($period -eq 2) {
        $revenue = $consensus[2027].Revenue*[decimal]52/[decimal]365 + $consensus[2028].Revenue*[decimal]314/[decimal]366
        $earnings = $consensus[2027].Earnings*[decimal]52/[decimal]365 + $consensus[2028].Earnings*[decimal]314/[decimal]366
    } else { throw 'Only P1 and P2 are defined' }
    return [pscustomobject]@{ Revenue=$revenue; Earnings=$earnings; EPS=$earnings/$runShares }
}

# The capital-reset outcome has no going-concern income schedule. For the P1/P2
# operating-series diagnostic only, use O2 as the model's disclosed pre-reset
# reference; O1's common receipts remain zero in the valuation.
function Get-WeightedModel([int]$period) {
    $i=$period-1
    $revenue=[decimal]0.03*$audits['O2'].Rows[$i].Revenue
    $earnings=[decimal]0.03*$audits['O2'].Rows[$i].CommonIncome
    foreach($config in $configs) {
        $revenue += $config.Probability*$audits[$config.Id].Rows[$i].Revenue
        $earnings += $config.Probability*$audits[$config.Id].Rows[$i].CommonIncome
    }
    return [pscustomobject]@{ Revenue=$revenue; Earnings=$earnings; EPS=$earnings/$runShares }
}

function Get-O5([int]$period) {
    $row=$audits['O5'].Rows[$period-1]
    return [pscustomobject]@{ Revenue=$row.Revenue; Earnings=$row.CommonIncome; EPS=$row.CommonIncome/$runShares }
}

function Get-Gap([int]$period) {
    $c=Get-RebasedConsensus $period
    $o=Get-O5 $period
    $gap=$c.Earnings-$o.Earnings
    # Both series are GAAP common-attributable earnings. No identified basis
    # adjustment is needed. Any undisclosed forecast non-operating-income
    # difference consequently remains in the margin residual.
    $basis=[decimal]0
    $outcomeNetMargin=$o.Earnings/$o.Revenue
    $scale=($c.Revenue-$o.Revenue)*$outcomeNetMargin
    $margin=$gap-$basis-$scale
    return [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin-$gap }
}

# Mechanical bridge to the disclosed conventions of valueinvesting.io. This is
# diagnostic only: 8.27% is its FCFF WACC, whereas the run discounts equity owner
# cash at r. Each convention is changed separately from the corrected $85.41 base.
$outsideWacc=[decimal]0.0827
$outsideShares=[decimal]790.37
$weightedAtOutsideRate=[decimal]0
foreach($config in $configs) {
    $weightedAtOutsideRate += $config.Probability*(Get-CorrectedValueAtRate $audits[$config.Id] $outsideWacc)
}
$weightedAtOutsideShares=$weightedCorrected*$runShares/$outsideShares

"DECIMAL TEST: 17 / 8 = $compareDecimalTest"
"CONSENSUS CALENDAR INPUTS"
"Year|Revenue|GAAP common earnings"
foreach($year in 2026,2027,2028) { "$year|$($consensus[$year].Revenue)|$($consensus[$year].Earnings)" }
"PERIOD COMPARISON"
"Period|Series|Revenue|Net income|EPS"
foreach($period in 1,2) {
    $c=Get-RebasedConsensus $period
    $w=Get-WeightedModel $period
    $o=Get-O5 $period
    "P$period|Consensus rebased|{0:F6}|{1:F6}|{2:F6}" -f $c.Revenue,$c.Earnings,$c.EPS
    "P$period|Probability-weighted model|{0:F6}|{1:F6}|{2:F6}" -f $w.Revenue,$w.Earnings,$w.EPS
    "P$period|O5 disciplined recovery|{0:F6}|{1:F6}|{2:F6}" -f $o.Revenue,$o.Earnings,$o.EPS
}
"GAP DECOMPOSITION: CONSENSUS MINUS O5"
"Period|Net income gap|Basis|Scale|Margin|Add-up check"
foreach($period in 1,2) {
    $g=Get-Gap $period
    "P$period|{0:F6}|{1:F6}|{2:F6}|{3:F6}|{4:F12}" -f $g.Gap,$g.Basis,$g.Scale,$g.Margin,$g.Check
}
"OUTSIDE-METHOD DIAGNOSTICS"
"Corrected weighted base=$weightedCorrected"
"8.27% mechanical rate value=$weightedAtOutsideRate; effect=$($weightedAtOutsideRate-$weightedCorrected)"
"790.37m mechanical share value=$weightedAtOutsideShares; effect=$($weightedAtOutsideShares-$weightedCorrected)"
"OUTCOME RATE DIAGNOSTICS"
foreach($id in 'O1','O2','O3','O4','O5','O6') {
    if($id -eq 'O1') { "$id|0|0|0" }
    else {
        $base=$audits[$id].CorrectedPerShare
        $outside=Get-CorrectedValueAtRate $audits[$id] $outsideWacc
        "$id|{0:F6}|{1:F6}|{2:F6}" -f $base,$outside,($outside-$base)
    }
}
"OUTCOME SHARE-COUNT DIAGNOSTICS"
foreach($id in 'O1','O2','O3','O4','O5','O6') {
    if($id -eq 'O1') { "$id|0|0|0" }
    else {
        $base=$audits[$id].CorrectedPerShare
        $outside=$base*$runShares/$outsideShares
        "$id|{0:F6}|{1:F6}|{2:F6}" -f $base,$outside,($outside-$base)
    }
}
