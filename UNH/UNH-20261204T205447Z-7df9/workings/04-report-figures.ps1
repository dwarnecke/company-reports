$ErrorActionPreference = 'Stop'
$outcomeFile = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$operatingSegments = @(
    @{ Name='UnitedHealthcare'; Latest=[decimal]344.903; Prior=[decimal]298.208; Income=[decimal]9.425 }
    @{ Name='Optum Health'; Latest=[decimal]101.957; Prior=[decimal]105.358; Income=[decimal]-0.278 }
    @{ Name='Optum Insight'; Latest=[decimal]19.417; Prior=[decimal]18.757; Income=[decimal]2.624 }
    @{ Name='Optum Rx'; Latest=[decimal]154.726; Prior=[decimal]133.231; Income=[decimal]7.193 }
)

if (([decimal]3/[decimal]4)*100 -ne 75) { throw 'Percentage check failed.' }
$outcomes = Get-Content -Raw -LiteralPath $outcomeFile | ConvertFrom-Json
$weight = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $weight += $probability
    $fairValue += $probability * [decimal]$outcome.fair_value
}
if ($weight -ne 1 -or $fairValue -ne [decimal]349.1682) { throw 'Final valuation check failed.' }
'Probability-weighted fair value {0:F4}; reported {0:F0}' -f $fairValue

$grossRevenue = [decimal]0
foreach ($segment in $operatingSegments) { $grossRevenue += $segment.Latest }
foreach ($segment in $operatingSegments) {
    '{0} | {1:P1} | {2:P1} | {3:F2} | {4:P1}' -f $segment.Name,($segment.Latest/$grossRevenue),
        ($segment.Latest/$segment.Prior-1),$segment.Income,($segment.Income/$segment.Latest)
}
