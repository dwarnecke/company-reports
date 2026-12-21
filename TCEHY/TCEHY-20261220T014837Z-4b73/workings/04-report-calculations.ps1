$ErrorActionPreference = 'Stop'

$finalTableFile = Join-Path (Split-Path $PSScriptRoot) '03-refute.md'
$reportedAnnualRevenue = 751766D
$segmentRevenue = @(
    @{ Name = 'Value-added Services'; Fiscal2025 = 369281D; Fiscal2024 = 319168D; MarketSensitivity = 1.00D },
    @{ Name = 'Marketing Services'; Fiscal2025 = 144973D; Fiscal2024 = 121374D; MarketSensitivity = 1.30D },
    @{ Name = 'FinTech and Business Services'; Fiscal2025 = 229435D; Fiscal2024 = 211956D; MarketSensitivity = 1.15D },
    @{ Name = 'Others'; Fiscal2025 = 8077D; Fiscal2024 = 7759D; MarketSensitivity = 1.00D }
)
$treasuryPar = 0.0498D
$adjustedPayoutPremium = 0.0462D
$marketRateIncrement = 0.005D

$reportText = Get-Content -LiteralPath $finalTableFile -Encoding UTF8 -Raw
$tableSection = ($reportText -split '(?m)^## Outcome table\s*$', 2)[1]
$rows = [regex]::Matches($tableSection, '(?m)^\| [A-I] \| ([^|]+?) \| (\d+)% \| \$([\d.]+) \|\s*$')
if ($rows.Count -ne 9) { throw 'The final Markdown outcome table does not contain nine outcomes.' }

$weightSum = 0D
$weightedValue = 0D
foreach ($row in $rows) {
    $name = $row.Groups[1].Value
    $probability = [decimal]$row.Groups[2].Value / 100D
    $value = [decimal]$row.Groups[3].Value
    $weightSum += $probability
    $weightedValue += $probability * $value
    $display = if ($value -lt 5D) { '{0:F2}' -f $value } else { '{0:F0}' -f $value }
    '{0} | {1:P0} | {2}' -f $name, $probability, $display
}
if ($weightSum -ne 1D) { throw 'The final outcome probabilities do not sum to one.' }
'Weighted value in dollars per ADS {0:F5}, displayed {0:F0}' -f $weightedValue

# Revenue weights proxy the relative market exposure of the operating streams.
# The sensitivities are judgments about exposure to broad market activity. They
# exclude specific legal, customer migration and credit-tail outcomes.
$lookThroughSensitivity = 0D
foreach ($segment in $segmentRevenue) {
    $share = $segment.Fiscal2025 / $reportedAnnualRevenue
    $growth = $segment.Fiscal2025 / $segment.Fiscal2024 - 1D
    $lookThroughSensitivity += $share * $segment.MarketSensitivity
    '{0} | revenue share {1:P1} | FY2025 growth {2:P1}' -f $segment.Name, $share, $growth
}
$marketRate = $treasuryPar + $lookThroughSensitivity * $adjustedPayoutPremium
$marketRateDisplayed = [decimal]::Round($marketRate / $marketRateIncrement, 0) * $marketRateIncrement
'Estimated market rate {0:P1}' -f $marketRateDisplayed

$sensitivitySection = ($reportText -split '(?m)^## Sensitivities\s*$', 2)[1]
$sensitivitySection = ($sensitivitySection -split '(?m)^## Change log\s*$', 2)[0]
$sensitivityRows = [regex]::Matches($sensitivitySection, '(?m)^\| [A-I] \| ([\d.]+) \| ([\d.]+) \| ([\d.]+) \| ([\d.]+) \|\s*$')
if ($sensitivityRows.Count -ne $rows.Count) { throw 'Sensitivity and outcome counts differ.' }
for ($i = 0; $i -lt $sensitivityRows.Count; $i++) {
    $displayedSensitivities = foreach ($cell in $sensitivityRows[$i].Groups | Select-Object -Skip 1) {
        $value = [decimal]$cell.Value
        if ($value -lt 5D) { '{0:F2}' -f $value } else { '{0:F0}' -f $value }
    }
    '{0} | {1}' -f $rows[$i].Groups[1].Value, ($displayedSensitivities -join ' | ')
}
