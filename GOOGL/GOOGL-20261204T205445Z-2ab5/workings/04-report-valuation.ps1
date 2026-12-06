$ErrorActionPreference = 'Stop'

$outcomes = @(
    [pscustomobject]@{ Name = 'Integrated Search'; Probability = [decimal]0.45; Value = [decimal]141.19 }
    [pscustomobject]@{ Name = 'Agent Bypass'; Probability = [decimal]0.20; Value = [decimal]73.83 }
    [pscustomobject]@{ Name = 'Distribution Reset'; Probability = [decimal]0.10; Value = [decimal]94.50 }
    [pscustomobject]@{ Name = 'TPU Ecosystem'; Probability = [decimal]0.15; Value = [decimal]144.52 }
    [pscustomobject]@{ Name = 'Compute Commoditization'; Probability = [decimal]0.09; Value = [decimal]126.19 }
    [pscustomobject]@{ Name = 'Capital Restructuring'; Probability = [decimal]0.01; Value = [decimal]0.00 }
)
$segments = @(
    [pscustomobject]@{ Name = 'Google Services'; Revenue = [decimal]342.721; Prior = [decimal]304.930; OperatingIncome = [decimal]139.404 }
    [pscustomobject]@{ Name = 'Google Cloud'; Revenue = [decimal]58.705; Prior = [decimal]43.229; OperatingIncome = [decimal]13.910 }
    [pscustomobject]@{ Name = 'Other Bets'; Revenue = [decimal]1.537; Prior = [decimal]1.648; OperatingIncome = [decimal]-7.515 }
)
$annualRevenue = [decimal]402.836
$sensitivities = @(
    ,([decimal[]]@(170.52,120.22,128.14,123.94))
    ,([decimal[]]@(86.83,64.50,66.10,72.44))
    ,([decimal[]]@(112.54,81.57,84.47,89.02))
    ,([decimal[]]@(185.48,116.17,122.83,103.39))
    ,([decimal[]]@(150.55,108.69,115.55,126.77))
    ,([decimal[]]@(0,0,0,0))
)

function Format-PerShare([decimal]$amount) {
    if ([Math]::Abs($amount) -lt 5) {
        return '{0:F2}' -f [Math]::Round($amount, 2, [MidpointRounding]::AwayFromZero)
    }
    return '{0:F0}' -f [Math]::Round($amount, 0, [MidpointRounding]::AwayFromZero)
}

if ((Format-PerShare ([decimal]94.50)) -ne '95' -or (Format-PerShare 0) -ne '0.00') {
    throw 'Per-share rounding checks failed.'
}
[decimal]$totalProbability = 0
[decimal]$fairValue = 0
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
    '{0}: {1}' -f $outcome.Name, (Format-PerShare $outcome.Value)
}
if ($totalProbability -ne 1 -or $fairValue -ne [decimal]120.7866) {
    throw 'Outcome total failed verification.'
}
'Weighted fair value: {0}, display {1}' -f $fairValue, (Format-PerShare $fairValue)

foreach ($segment in $segments) {
    $share = $segment.Revenue/$annualRevenue
    $growth = $segment.Revenue/$segment.Prior-1
    $margin = $segment.OperatingIncome/$segment.Revenue
    '{0}: Revenue share {1:P1}, growth {2:P1}, operating margin {3:P1}' -f $segment.Name,$share,$growth,$margin
}
for ($index = 0; $index -lt $outcomes.Count; $index++) {
    if ($sensitivities[$index].Count -ne 4) { throw 'Sensitivity row is incomplete.' }
    $amounts = $sensitivities[$index] | ForEach-Object { Format-PerShare $_ }
    '{0}: {1}' -f $outcomes[$index].Name, ($amounts -join ' / ')
}
