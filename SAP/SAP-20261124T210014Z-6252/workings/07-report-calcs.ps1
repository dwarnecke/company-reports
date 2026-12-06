$ErrorActionPreference = 'Stop'

# Inputs from the reviewed analysis
[decimal]$groupRevenue2025 = 36800
[decimal]$atsRevenue2025 = 32847
[decimal]$atsRevenue2024 = 30248
[decimal]$atsProfit2025 = 13345
[decimal]$servicesRevenue2025 = 3953
[decimal]$servicesRevenue2024 = 3927
[decimal]$servicesProfit2025 = 432

[decimal[]]$probabilities = @(0.30, 0.45, 0.20, 0.05)
[decimal[]]$fairValuesExact = @(161.9575, 128.5797, 84.9104, 73.3379)
[decimal[]]$minus100bp = @(188.80, 146.80, 94.96, 82.19)
[decimal[]]$plus100bp = @(142.12, 114.69, 76.99, 66.36)

# Small known control
[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne [decimal]5) { throw 'Decimal control failed.' }

function Weighted-Sum([decimal[]]$values, [decimal[]]$weights) {
    [decimal]$total = 0
    for ($i = 0; $i -lt $values.Count; $i++) {
        $total += $values[$i] * $weights[$i]
    }
    return $total
}

Write-Output "Decimal control: $control"
Write-Output ("ATS revenue share: {0:N4}%" -f (($atsRevenue2025 / $groupRevenue2025) * 100))
Write-Output ("ATS revenue growth: {0:N4}%" -f ((($atsRevenue2025 / $atsRevenue2024) - 1) * 100))
Write-Output ("ATS operating margin: {0:N4}%" -f (($atsProfit2025 / $atsRevenue2025) * 100))
Write-Output ("Services revenue share: {0:N4}%" -f (($servicesRevenue2025 / $groupRevenue2025) * 100))
Write-Output ("Services revenue growth: {0:N4}%" -f ((($servicesRevenue2025 / $servicesRevenue2024) - 1) * 100))
Write-Output ("Services operating margin: {0:N4}%" -f (($servicesProfit2025 / $servicesRevenue2025) * 100))
Write-Output ("Weighted fair value from exact values: EUR {0:N6}" -f (Weighted-Sum $fairValuesExact $probabilities))
Write-Output ("Weighted value at discount rate minus 100 basis points: EUR {0:N4}" -f (Weighted-Sum $minus100bp $probabilities))
Write-Output ("Weighted value at discount rate plus 100 basis points: EUR {0:N4}" -f (Weighted-Sum $plus100bp $probabilities))
