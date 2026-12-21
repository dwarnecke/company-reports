$ErrorActionPreference = 'Stop'
$treasuryYield = [decimal]0.0484
$equityRiskPremium = [decimal]0.0462
$debtShare = [decimal]0.500699005
$operatingBeta = [decimal]0.78
$debtBeta = [decimal]0.20
$consolidatedSales = [decimal]1530.589
$segments = @(
    @{Name='Upstream/Midstream'; Sales=[decimal]983; PriorSales=[decimal]553.212; EBIT=[decimal]274.826},
    @{Name='Power'; Sales=[decimal]523.540; PriorSales=[decimal]459.880; EBIT=[decimal]68.560}
)
$finalOutcomes = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json') | ConvertFrom-Json

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Known decimal calculation failed' }
$weightedValue = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $finalOutcomes) {
    $weightedValue += [decimal]$outcome.fair_value * [decimal]$outcome.probability
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1) { throw 'Probabilities must sum to one' }
$equityBeta = ($operatingBeta-$debtShare*$debtBeta)/(1-$debtShare)
$marketRate = [math]::Round(($treasuryYield+$equityRiskPremium*$equityBeta)*200,0,[MidpointRounding]::AwayFromZero)/[decimal]200
'Weighted fair value {0:F6}, reported {0:F0}; discount rate {1:P2}; market rate {2:P1}' -f $weightedValue,($treasuryYield+$equityRiskPremium),$marketRate
foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}; growth {2:P1}; EBIT margin {3:P1}' -f $segment.Name,($segment.Sales/$consolidatedSales),($segment.Sales/$segment.PriorSales-1),($segment.EBIT/$segment.Sales)
}
