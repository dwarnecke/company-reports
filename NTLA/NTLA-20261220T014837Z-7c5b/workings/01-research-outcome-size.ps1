$ErrorActionPreference = 'Stop'

# All revenue inputs are USD millions. Product amounts are conditional research judgments.
# ATTR product revenue precedes Regeneron's share of commercial profit.
$revenueToday = 52.887  # September 2026 TTM collaboration revenue, derived in the baseline script.
$markets = [ordered]@{
    HAE = @{ Today = 3500; Period10 = 5000 }
    ATTR = @{ Today = 12000; Period10 = 20000 }
}
$outcomes = @(
    [pscustomobject]@{ ID='A'; Name='Dual Launch';          Probability=0.35d; Hae5=1100; Attr5=1400; Hae10=650; Attr10=3300 }
    [pscustomobject]@{ ID='B'; Name='Cardiac Setback';     Probability=0.25d; Hae5=1100; Attr5=150;  Hae10=650; Attr10=350 }
    [pscustomobject]@{ ID='C'; Name='Restricted Access';   Probability=0.15d; Hae5=350;  Attr5=350;  Hae10=325; Attr10=850 }
    [pscustomobject]@{ ID='D'; Name='ATTR Rescue';          Probability=0.10d; Hae5=0;    Attr5=1100; Hae10=0;   Attr10=2900 }
    [pscustomobject]@{ ID='E'; Name='Rights Disruption';   Probability=0.05d; Hae5=600;  Attr5=600;  Hae10=300; Attr10=1750 }
    [pscustomobject]@{ ID='F'; Name='Distressed Winddown'; Probability=0.10d; Hae5=$null; Attr5=$null; Hae10=$null; Attr10=$null }
)

function Get-Cagr([double]$Initial, [double]$Final, [int]$Years) {
    [math]::Pow($Final / $Initial, 1.0 / $Years) - 1
}

$sum = [decimal](($outcomes | Measure-Object Probability -Sum).Sum)
if ($sum -ne 1d) { throw "Outcome probabilities sum to $sum." }
foreach ($outcome in $outcomes) {
    $probability = $outcome.Probability
    if ($probability -lt 0.01d -or ($probability -ge 0.10d -and ($probability % 0.05d) -ne 0)) {
        throw "Invalid probability step for outcome $($outcome.ID)."
    }
}
'Probability sum: {0:F2}' -f $sum
foreach ($market in $markets.Keys) {
    $inputs = $markets[$market]
    '{0} market (USDm): {1:N0} to {2:N0}, annual growth {3:P1}' -f $market, $inputs.Today, $inputs.Period10, (Get-Cagr $inputs.Today $inputs.Period10 10)
}
'ID | Probability | Revenue P5 | Revenue P10 | HAE share P10 | ATTR share P10 | Total share P10 | TTM-P5 CAGR | P5-P10 CAGR'
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Hae5) {
        '{0} | {1:F2} | -- | -- | -- | -- | -- | -- | --' -f $outcome.ID, $outcome.Probability
        continue
    }
    $period5 = $outcome.Hae5 + $outcome.Attr5
    $period10 = $outcome.Hae10 + $outcome.Attr10
    $haeShare = $outcome.Hae10 / $markets.HAE.Period10
    $attrShare = $outcome.Attr10 / $markets.ATTR.Period10
    $totalShare = $period10 / ($markets.HAE.Period10 + $markets.ATTR.Period10)
    '{0} | {1:F2} | {2:N0} | {3:N0} | {4:P1} | {5:P1} | {6:P1} | {7:P1} | {8:P1}' -f $outcome.ID, $outcome.Probability, $period5, $period10, $haeShare, $attrShare, $totalShare, (Get-Cagr $revenueToday $period5 5), (Get-Cagr $period5 $period10 5)
}
