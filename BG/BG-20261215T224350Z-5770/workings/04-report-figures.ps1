$ErrorActionPreference = 'Stop'

# Bunge FY2025 and FY2024 external sales and FY2025 segment EBIT, in USD millions.
$segmentFigures = @(
    @{ Name='Soybean Processing and Refining'; Revenue=36313; Prior=31930; EBIT=1225 }
    @{ Name='Softseed Processing and Refining'; Revenue=11252; Prior=6951; EBIT=521 }
    @{ Name='Other Oilseeds Processing and Refining'; Revenue=4633; Prior=4151; EBIT=118 }
    @{ Name='Grain Merchandising and Milling'; Revenue=18128; Prior=10073; EBIT=465 }
)
$annualSales = [decimal]70329
$corporateRevenue = [decimal]3
$marketCashReturns = [decimal[]](0.121,0.094)
$quote = [decimal]86.28
$quoteDate = 'December 15, 2026'
$quoteSource = 'Stock Analysis, Bunge Global SA (BG), At close'
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'

if ([decimal]::Round([decimal]10.75*2,0,[MidpointRounding]::AwayFromZero)/2 -ne 11) { throw 'Known rounding check failed.' }

$sums = [decimal]$corporateRevenue
foreach ($segment in $segmentFigures) {
    $sums += $segment.Revenue
    $revenueShare = $segment.Revenue/$annualSales
    $growth = [decimal]$segment.Revenue/$segment.Prior-1
    $margin = [decimal]$segment.EBIT/$segment.Revenue
    '{0} | {1:P1} | {2:P1} | {3:N0} | {4:P1}' -f $segment.Name,$revenueShare,$growth,$segment.EBIT,$margin
}
if ($sums -ne $annualSales) { throw 'Segment revenue sum differs from filed total.' }

$marketMean = ($marketCashReturns[0]+$marketCashReturns[1])/2
$marketRate = [decimal]::Round($marketMean*200,0,[MidpointRounding]::AwayFromZero)/200
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath $outcomePath)
[decimal]$probabilities = 0
[decimal]$weighted = 0
foreach ($case in $outcomes) {
    $weighted += [decimal]$case.probability*[decimal]$case.fair_value
    $probabilities += [decimal]$case.probability
    $digits = if ([decimal]$case.fair_value -lt 5) { 2 } else { 0 }
    '{0} | {1:F2} | {2}' -f $case.name,$case.probability,([decimal]$case.fair_value).ToString("N$digits")
}
if ($probabilities -ne 1 -or $weighted -ne [decimal]112.774) { throw 'The final outcome table did not reconcile.' }
'Weighted fair value {0:F6}, report display {0:F0}; market rate {1:P1}; regular close {2:F2}, report display {2:F0}, {3}, {4}.' -f $weighted,$marketRate,$quote,$quoteDate,$quoteSource

foreach ($row in (Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))) {
    $digits = if ([decimal]$row.Corrected -lt 5) { 2 } else { 0 }
    $figures = 'Minus','Plus','NoBorrow','Frozen' | ForEach-Object { ([decimal]$row.$_).ToString("N$digits") }
    $row.Name + ' | ' + ($figures -join ' | ')
}
