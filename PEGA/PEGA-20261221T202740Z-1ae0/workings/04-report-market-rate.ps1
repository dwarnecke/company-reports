$ErrorActionPreference = 'Stop'
$sourceFolder = Split-Path $PSScriptRoot -Parent
$review = Get-Content (Join-Path $sourceFolder '03-refute.md') -Encoding UTF8 -Raw
$research = Get-Content (Join-Path $sourceFolder '01-research.md') -Encoding UTF8 -Raw

# FY2025 Form 10-K revenue mix and FY2025/FY2024 segment history, as recorded.
$currentSales = 1745.812
$priorSales = 1497.180
$cloudRevenue = 695.902
$maintenance = 314.593
$operatingProfit = 263.100
$corporateCosts = -1061.330
$buybackCash = @(499.689,432.700)
$sharesRepurchased = @(10.659,10.878)

# Market-rate assumptions relative to the broad equity market. The ratable
# contract streams are more resilient to broad purchasing cycles. License and
# services exposure carries more operating leverage and sensitivity to deal timing.
$contractBusinessBeta = 0.9
$transactionBusinessBeta = 1.4
$treasury = 0.0498
$marketPremium = 0.0462
$contractWeight = ($cloudRevenue + $maintenance) / $currentSales
$businessBeta = $contractWeight * $contractBusinessBeta + (1-$contractWeight) * $transactionBusinessBeta
$marketReturn = $treasury + $businessBeta * $marketPremium
$marketHalfPoint = [math]::Round($marketReturn * 200) / 200

function Format-PerShare([decimal]$Value) {
    if ([math]::Abs($Value) -lt 5) { return '\$' + $Value.ToString('F2') }
    return '\$' + $Value.ToString('F0')
}

# Read the published Markdown table, the source of the analytical conclusion.
$outcomeSection = ($review -split '(?m)^## Outcome table\s*$')[1]
$outcomeMatches = [regex]::Matches($outcomeSection, '(?m)^\| ([A-Z]) \| ([^|]+?) \| ([.\d]+) \| \$([.\d]+) \|')
if ($outcomeMatches.Count -ne 5) { throw 'Expected five published outcomes.' }
$sum = [decimal]0
$weightSum = [decimal]0
$names = @{}
foreach ($entry in $outcomeMatches) {
    $name = $entry.Groups[2].Value
    $probability = [decimal]$entry.Groups[3].Value
    $value = [decimal]$entry.Groups[4].Value
    $names[$entry.Groups[1].Value] = $name
    $sum += $probability * $value
    $weightSum += $probability
    '{0} | {1:P0} | {2}' -f $name,$probability,(Format-PerShare $value)
}
if ($weightSum -ne 1.0) { throw 'Probabilities do not sum to one.' }
"Weighted value $sum, reported $(Format-PerShare $sum)"
"Ratable weight $contractWeight, operating beta $businessBeta, required return $marketReturn; reported $('{0:P1}' -f $marketHalfPoint)"
'FY2025 operating margin, revenue growth, and first-tier unallocated expenses'
'{0:P1} | {1:P1} | {2:N1}' -f ($operatingProfit/$currentSales),($currentSales/$priorSales-1),$corporateCosts
'FY2025 and first nine months of 2026 cash spent per share repurchased'
for ($idx=0; $idx -lt $buybackCash.Count; $idx++) {
    Format-PerShare ($buybackCash[$idx]/$sharesRepurchased[$idx])
}

$financialBlock = (($research -split '(?m)^### Financials\s*$')[1] -split '(?m)^### Segments\s*$')[0]
$financialData = [regex]::Matches($financialBlock, '(?m)^\| (?!Line|---)([^|]+?) \| (.*?) \| (.*?) \| (.*?) \| (.*?) \|')
$financial = @('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |',
    '|---|---:|---:|---:|---:|')
foreach ($line in $financialData) {
    $cells = @(for ($idx=1; $idx -le 5; $idx++) {
        $cell = $line.Groups[$idx].Value
        if ($idx -eq 1) { $cell; continue }
        $converted = [decimal]0
        if ([decimal]::TryParse($cell.Replace([char]0x2212,[char]0x002D), [ref]$converted)) {
            $converted.ToString('N1').Replace([char]0x002D,[char]0x2212)
        } elseif ($cell -eq 'ND') { 'Undisclosed' } else { $cell }
    })
    $financial += '| ' + ($cells -join ' | ') + ' |'
}
$financial | Set-Content (Join-Path $PSScriptRoot '04-report-financials.md') -Encoding UTF8

$sensitivityBlock = (($review -split '(?m)^## Sensitivities\s*$')[1] -split '(?m)^## Change log\s*$')[0]
$sensitivityData = [regex]::Matches($sensitivityBlock, '(?m)^\| ([A-Z]) \| \$([.\d]+) \| \$([.\d]+) \| \$([.\d]+) \| \$([.\d]+) \|')
$sensitivities = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |',
    '|---|---:|---:|---:|---:|')
foreach ($row in $sensitivityData) {
    $values = @($names[$row.Groups[1].Value])
    $values += @(2..5 | ForEach-Object { Format-PerShare ([decimal]$row.Groups[$_].Value) })
    $sensitivities += '| ' + ($values -join ' | ') + ' |'
}
if ($sensitivityData.Count -ne 5) { throw 'Expected five current sensitivity rows.' }
$sensitivities | Set-Content (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding UTF8
