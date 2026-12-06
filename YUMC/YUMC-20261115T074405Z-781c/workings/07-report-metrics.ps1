$ErrorActionPreference = 'Stop'

# Report-only inputs copied from the completed analysis.
[decimal]$consolidatedRevenue2025 = 11797
$segments = @(
    [pscustomobject]@{ Name = 'KFC'; Revenue2025 = [decimal]8871; Revenue2024 = [decimal]8509; OperatingIncome2025 = [decimal]1285 }
    [pscustomobject]@{ Name = 'Pizza Hut'; Revenue2025 = [decimal]2324; Revenue2024 = [decimal]2260; OperatingIncome2025 = [decimal]183 }
    [pscustomobject]@{ Name = 'All Other'; Revenue2025 = [decimal]184; Revenue2024 = [decimal]181; OperatingIncome2025 = [decimal]-1 }
)

$outcomes = @(
    [pscustomobject]@{ Name = 'Brand platform'; Probability = [decimal]0.12; Value = [decimal]64.752401829 }
    [pscustomobject]@{ Name = 'White-space compounding'; Probability = [decimal]0.38; Value = [decimal]54.277878515 }
    [pscustomobject]@{ Name = 'Value-volume balance'; Probability = [decimal]0.28; Value = [decimal]44.232821313 }
    [pscustomobject]@{ Name = 'Network saturation'; Probability = [decimal]0.17; Value = [decimal]28.707719195 }
    [pscustomobject]@{ Name = 'Brand displacement'; Probability = [decimal]0.05; Value = [decimal]14.244815258 }
)

# Known arithmetic test before report calculations.
[decimal]$test = [decimal]2 + [decimal]3
if ($test -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

Write-Output 'SEGMENT METRICS'
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue2025 / $consolidatedRevenue2025
    [decimal]$growth = ($segment.Revenue2025 / $segment.Revenue2024) - [decimal]1
    [decimal]$margin = $segment.OperatingIncome2025 / $segment.Revenue2025
    Write-Output ("{0}: revenue share={1:P6}; revenue growth={2:P6}; operating margin={3:P6}" -f $segment.Name, $share, $growth, $margin)
}

[decimal]$probabilitySum = [decimal]0
[decimal]$weightedValue = [decimal]0
Write-Output 'OUTCOME CONTRIBUTIONS'
foreach ($outcome in $outcomes) {
    [decimal]$contribution = $outcome.Probability * $outcome.Value
    $probabilitySum += $outcome.Probability
    $weightedValue += $contribution
    Write-Output ("{0}: {1:N12}" -f $outcome.Name, $contribution)
}
Write-Output ("Probability sum: {0:N12}" -f $probabilitySum)
Write-Output ("Weighted value: {0:N12}" -f $weightedValue)

[decimal]$debt = 1549
[decimal]$investedCapital = 5439
[decimal]$leverage = $debt / $investedCapital
Write-Output ("Debt share of invested capital: {0:P8}" -f $leverage)
