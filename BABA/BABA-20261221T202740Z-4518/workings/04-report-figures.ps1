$ErrorActionPreference = 'Stop'

# Opening-source inputs and the company-specific market beta.
$treasuryYield = .0498
$adjustedPayoutPremium = .0462
$adsFiveYearBeta = .43
$yuanPerEuro = 7.1782
$dollarsPerEuro = 1.0707
$segments = @(
    @{Name='Alibaba China E-commerce Group'; Description='Merchant marketing and transaction services, direct retail, instant delivery, wholesale and travel.'; Sales=554217; Prior=508380; Income=107509; Margin=$true}
    @{Name='Alibaba International Digital Commerce Group'; Description='Cross-border and local marketplaces, logistics, direct sales and wholesale memberships.'; Sales=144170; Prior=132300; Income=-2051; Margin=$true}
    @{Name='Cloud Intelligence Group'; Description='Metered compute, storage, networking, databases and AI services.'; Sales=158132; Prior=118028; Income=14265; Margin=$true}
    @{Name='All others'; Description='Retail, logistics, health, mapping, media, gaming and enterprise and consumer applications.'; Sales=254367; Prior=338347; Income=-35737; Margin=$true}
    @{Name='Unallocated costs and revenue'; Description='Corporate functions and miscellaneous income.'; Sales=2340; Prior=1924; Income=-5150; Margin=$false}
    @{Name='Intersegment eliminations'; Description='Internal sales and profit adjustments.'; Sales=-89556; Prior=-102632; Income=-2420; Margin=$false}
    @{Name='GAAP reconciling expenses'; Description='Share-based compensation, amortization, impairment and other adjustments.'; Sales=$null; Prior=$null; Income=-(11180+5079+10007); Margin=$false}
    @{Name='Consolidated'; Description='Group operating income.'; Sales=1023670; Prior=996347; Income=50150; Margin=$true}
)
$descriptions = @(
    'Alibaba remains a shopping gateway and adds cloud capacity selectively as businesses combine public cloud services with privately run AI.'
    'Enterprises move production agents and data workflows onto Alibaba''s infrastructure and software, replacing customer-run systems and expanding paid application use.'
    'Export controls and limited domestic substitutes slow advanced training and cloud deployments, while commerce and mature cloud services continue operating.'
    'Rival marketplaces, social commerce and external assistants take checkout and discovery, forcing Alibaba to scale back marginal retail and delivery investment.'
    'Cross-cloud tools, private inference and competing managed services make switching easier, causing Alibaba to lose renewals, usage and pricing power.'
    'A binding ownership or control decision reduces offshore investors'' access to cash flows while the underlying businesses continue serving customers.'
    'A funding squeeze forces a coercive exchange, default or liquidation after Alibaba cuts spending, pursues asset sales and seeks refinancing.'
)
$reportPath = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$source = Get-Content -Raw -Encoding UTF8 -LiteralPath $reportPath
$rows = $source.Substring($source.IndexOf('## Outcome table'))
$matches = [regex]::Matches($rows,'(?m)^\| (A[1-7]) \| ([^|]+?) \| (0\.[0-9]+) \| \$?([0-9]+\.[0-9]{2}) \|')
if ($matches.Count -ne 7) { throw "Expected seven rows in the final outcome table, got $($matches.Count)." }
$currency = $yuanPerEuro/$dollarsPerEuro
$marketRate = [Math]::Round(($treasuryYield+$adsFiveYearBeta*$adjustedPayoutPremium)/.005,0,[MidpointRounding]::AwayFromZero)*.005

function Fmt($number,$pattern) { $number.ToString($pattern,[CultureInfo]::InvariantCulture) }
function Format-ShareValue([decimal]$value) {
    $precision = if ([Math]::Abs($value) -lt 5) {2} else {0}
    '\$' + (Fmt ([Math]::Round($value,$precision,[MidpointRounding]::AwayFromZero)) $(if ($precision) {'0.00'} else {'0'}))
}
function MRow($values) { '| ' + ($values -join ' | ') + ' |' }
function Save($name,$lines) { $lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot $name) }

$outcomes = @('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
$names = @{}
$probability = [decimal]0
$weighted = [decimal]0
for ($i=0; $i -lt $matches.Count; $i++) {
    $row = $matches[$i]
    $name = $row.Groups[2].Value
    $chance = [decimal]$row.Groups[3].Value
    $value = [decimal]$row.Groups[4].Value
    $names[$row.Groups[1].Value] = $name
    $probability += $chance
    $weighted += $chance*$value
    $outcomes += MRow @($name,$descriptions[$i],(Fmt $chance '0.00'),(Format-ShareValue $value))
}
if ($probability -ne 1) { throw 'Final probabilities do not sum to one.' }
$sensitivityTable = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$sensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-sensitivities.csv')
foreach ($row in $sensitivity) {
    $sensitivityTable += MRow @($names[$row.ID],(Format-ShareValue ([decimal]$row.Minus)),(Format-ShareValue ([decimal]$row.Plus)),(Format-ShareValue ([decimal]$row.NoBorrow)),(Format-ShareValue ([decimal]$row.Peak)))
}
$segmentTable = @('| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |','|---|---|---:|---:|---:|---:|')
$unavailable = [string][char]0x2014
foreach ($item in $segments) {
    $share = if ($null -ne $item.Sales) {Fmt ($item.Sales/$segments[-1].Sales) '0.0%'} else {$unavailable}
    $growth = if ($null -ne $item.Prior) {Fmt ($item.Sales/$item.Prior-1) '0.0%'} else {$unavailable}
    $margin = if ($item.Margin) {Fmt ($item.Income/$item.Sales) '0.0%'} else {$unavailable}
    $segmentTable += MRow @($item.Name,$item.Description,$share,$growth,(Fmt ($item.Income/$currency/1000) '0.00'),$margin)
}
$financialTable = Get-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md')
$financialTable = $financialTable | Where-Object { $_ -like '|*' }
$financialTable[0] = '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
Save '04-report-valuations.md' $outcomes
Save '04-report-segments.md' $segmentTable
Save '04-report-financials.md' $financialTable
Save '04-report-risk-sensitivities.md' $sensitivityTable
"Weighted fair value: $(Format-ShareValue $weighted)"
"Market rate: $(Fmt $marketRate '0.0%')"
$outcomes
$segmentTable
$sensitivityTable
