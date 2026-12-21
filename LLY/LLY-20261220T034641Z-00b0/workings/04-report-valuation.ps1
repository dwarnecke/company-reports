$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

$treasuryParYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
# Company-specific equity beta used in the already reviewed Penmark Exhibit 60 DCF.
$lillyEquityBeta = [decimal]0.46
$halfPercentagePoint = [decimal]0.005
$segmentRevenue2025 = [decimal]65.179
$segmentRevenue2024 = [decimal]45.043
$segmentOperatingIncome = [decimal]26.302
$fy25BuybackCashBillions = [decimal]4.108
$fy24IssuedSharesMillions = [decimal]947.9
$fy25IssuedSharesMillions = [decimal]944.8
$workingFolder = $PSScriptRoot
$reportFolder = Split-Path -Parent $workingFolder

$review = Get-Content (Join-Path $reportFolder '03-refute.md') -Raw -Encoding UTF8
$research = Get-Content (Join-Path $reportFolder '01-research.md') -Raw -Encoding UTF8
$jsonMatch = [regex]::Match($review, '(?s)```json\s*(\[.*?\])\s*```\s*$')
if (-not $jsonMatch.Success) { throw 'The review must end with a single JSON outcome table.' }
$rows = ConvertFrom-Json -InputObject $jsonMatch.Groups[1].Value

function Format-ReportPrice([decimal]$value) {
    $precision = if ([Math]::Abs($value) -lt 5) { 2 } else { 0 }
    $rounded = [Math]::Round($value, $precision, [MidpointRounding]::AwayFromZero)
    return '\$' + $rounded.ToString('N' + $precision)
}

$weighted = [decimal]0
$probabilities = [decimal]0
$valuationTable = @('| Outcome | Probability | Value |', '|---|---:|---:|')
foreach ($row in $rows) {
    $probabilities += [decimal]$row.probability
    $weighted += [decimal]$row.probability * [decimal]$row.fair_value
    $valuationTable += '| {0} | {1:F0}% | {2} |' -f $row.name, (100*[decimal]$row.probability), (Format-ReportPrice $row.fair_value)
}
if ($probabilities -ne 1) { throw 'Incorrect probability total.' }
$marketRateRaw = $treasuryParYield + $lillyEquityBeta * $equityRiskPremium
$marketRate = [Math]::Round($marketRateRaw / $halfPercentagePoint, 0, [MidpointRounding]::AwayFromZero) * $halfPercentagePoint
$equityValueOfNetRetiredShares = ($fy24IssuedSharesMillions-$fy25IssuedSharesMillions)*$weighted/1000

$financialSection = [regex]::Match($research, '(?s)## Financials\s+\| Line.*?\r?\n\r?\n').Value
$financialTable = @('| Line | Trailing twelve months to September 2026 | Fiscal 2025 | Fiscal 2024 | Fiscal 2023 |', '|---|---:|---:|---:|---:|')
foreach ($line in ($financialSection -split '\r?\n' | Where-Object { $_ -match '^\| (?!Line|---)' })) {
    $items = @($line.Trim('|') -split '\|' | ForEach-Object { $_.Trim() })
    $amounts = @($items[1..4] | ForEach-Object {
        $billions = [decimal]($_ -replace ',', '')/1000
        [Math]::Round($billions, 2, [MidpointRounding]::AwayFromZero).ToString('N2')
    })
    $financialTable += '| {0} | {1} | {2} | {3} | {4} |' -f ($items[0] -replace ' \(D\)$', ''), $amounts[0], $amounts[1], $amounts[2], $amounts[3]
}
if ($financialTable.Count -ne 16) { throw 'Incomplete financials table.' }

$sensitivitySection = [regex]::Match($review, '(?s)## Sensitivities\r?\n.*?(?=\r?\n## )').Value
$sensitivityTable = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|')
$caseIndex = 0
foreach ($line in ($sensitivitySection -split '\r?\n' | Where-Object { $_ -match '^\| [A-G] \|' })) {
    $items = @($line.Trim('|') -split '\|' | ForEach-Object { $_.Trim() })
    $prices = @($items[1..4] | ForEach-Object { Format-ReportPrice ([decimal]($_ -replace '[\$,]', '')) })
    $sensitivityTable += '| {0} | {1} | {2} | {3} | {4} |' -f $rows[$caseIndex].name, $prices[0], $prices[1], $prices[2], $prices[3]
    $caseIndex++
}
if ($caseIndex -ne $rows.Count) { throw 'Incomplete sensitivity table.' }

$lines = @(
    ('Weighted fair value {0}. Market rate {1:F1}%.' -f (Format-ReportPrice $weighted),(100*$marketRate)),
    ('Segment revenue growth {0:F1}%. Segment operating margin {1:F1}%.' -f (100*($segmentRevenue2025/$segmentRevenue2024-1)),(100*$segmentOperatingIncome/$segmentRevenue2025)),
    ('FY2025 cash spent exceeds value of net shares retired at valuation-date fair value. {0}' -f ($fy25BuybackCashBillions -gt $equityValueOfNetRetiredShares)),
    ''
)
$lines += $valuationTable + @('') + $financialTable + @('') + $sensitivityTable
$lines | Set-Content (Join-Path $workingFolder '04-report-valuation-tables.md') -Encoding UTF8
$lines
