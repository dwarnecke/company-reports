$ErrorActionPreference = 'Stop'
$culture = [cultureinfo]::InvariantCulture
$segments = @(
    @{Name='Insurance'; Sales25=104212; Sales24=105069; Earnings25=24721}
    @{Name='BNSF'; Sales25=23533; Sales24=23572; Earnings25=8273}
    @{Name='Berkshire Hathaway Energy'; Sales25=26297; Sales24=26348; Earnings25=4984}
    @{Name='Manufacturing'; Sales25=78487; Sales24=77231; Earnings25=13782}
    @{Name='Service and retailing'; Sales25=42647; Sales24=39874; Earnings25=4152}
    @{Name='McLane'; Sales25=50998; Sales24=51907; Earnings25=708}
    @{Name='Pilot'; Sales25=42198; Sales24=46891; Earnings25=417}
    @{Name='Corporate, eliminations and other'; Sales25=3072; Sales24=541; Earnings25=1003}
)
$financial = [ordered]@{
    'Reported revenue' = @(395362,371444,371433,364482)
    'Operating income proxy' = @(61547,58040,60936,48341)
    'Interest, dividends and other investment revenue' = @(22728,23261,21825,15764)
    'Net income attributable to Berkshire' = @(77084,66968,88995,96223)
    'Depreciation and amortization' = @(14242,13476,12855,12486)
    'Cash capital spending, including lease equipment' = @(22339,20927,18976,19409)
    'Working-capital investment proxy, including originated loans' = @(4078,2858,1868,-719)
    'Insurance timing contribution to operating cash' = @(2548,4213,3247,4857)
    'Stock-based compensation' = @($null,$null,$null,$null)
    'Acquisitions, net of acquired cash' = @(16361,1074,396,8604)
    'Standalone purchased intangibles and capitalized software or research' = @($null,$null,$null,$null)
    'Investment gains, before tax' = @(43628,39078,52799,74855)
    'Direct equity-method impairment losses, after tax' = @(4495,8255,0,0)
    'Operating cash flow' = @(45106,45969,30592,49196)
}

function Show-Decimal([decimal]$Value, [int]$Places) {
    [decimal]::Round($Value,$Places,[MidpointRounding]::AwayFromZero).ToString("N$Places",$culture)
}
function Show-ShareValue([decimal]$Value) {
    $places = if ([math]::Abs($Value) -lt 5) { 2 } else { 0 }
    '\$' + (Show-Decimal $Value $places)
}
$refutePath = Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md'
$refute = Get-Content -LiteralPath $refutePath -Encoding UTF8 -Raw
$lastSection = ($refute -split '(?m)^## Outcome table\s*$')[-1]
$tableMatches = [regex]::Matches($lastSection,'(?m)^\|\s*([A-I])\s*\|\s*([^|]+?)\s*\|\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|')
if ($tableMatches.Count -ne 9) { throw 'The final outcome table must include nine outcomes.' }
$weight=[decimal]0
$fairValue=[decimal]0
$outcomes=foreach ($entry in $tableMatches) {
    $probability=[decimal]$entry.Groups[3].Value
    $price=[decimal]$entry.Groups[4].Value
    $weight+=$probability
    $fairValue+=$probability*$price
    [pscustomobject]@{ID=$entry.Groups[1].Value; Name=$entry.Groups[2].Value; Probability=$probability; Price=$price}
}
if ($weight -ne 1) { throw 'The outcome probabilities do not add to one.' }

# Use Berkshire's equity beta from Penmark's December valuation exhibit with the
# recorded US Treasury and adjusted-payout implied premium inputs.
$treasury=[decimal]0.0498
$marketPremium=[decimal]0.0462
$equityBeta=[decimal]0.80
$companyMarketRate=$treasury+$equityBeta*$marketPremium
$halfPercent=[decimal]0.005
$roundedMarketRate=[decimal]::Round($companyMarketRate/$halfPercent,0,[MidpointRounding]::AwayFromZero)*$halfPercent

$consolidatedSales=($segments.Sales25|Measure-Object -Sum).Sum
if ($consolidatedSales -ne 371444 -or ($segments.Sales24|Measure-Object -Sum).Sum -ne 371433 -or
    ($segments.Earnings25|Measure-Object -Sum).Sum -ne 58040) { throw 'Annual segment figures do not reconcile.' }
$md = @(
    '## Headline figures'
    ''
    'Weighted fair value per Class B share ' + (Show-ShareValue $fairValue)
    'Company-specific market rate ' + (Show-Decimal ($roundedMarketRate*100) 1) + '%'
    ''
    '| Outcome | Probability | Value per share |'
    '|---|---:|---:|'
    foreach ($row in $outcomes) { '| {0} | {1} | {2} |' -f $row.Name,$row.Probability.ToString('P0',$culture),(Show-ShareValue $row.Price) }
    ''
    '## Operating segments'
    ''
    '| Segment | Revenue share | Revenue growth | Operating income | Operating margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $segments) {
        '| {0} | {1}% | {2}% | {3} | {4}% |' -f $row.Name,(Show-Decimal (100*[decimal]$row.Sales25/$consolidatedSales) 1),
            (Show-Decimal (([decimal]$row.Sales25/$row.Sales24-1)*100) 1),(Show-Decimal ([decimal]$row.Earnings25/1000) 2),
            (Show-Decimal (100*[decimal]$row.Earnings25/$row.Sales25) 1)
    }
    ''
    '## Financials'
    ''
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in $financial.Keys) {
        $cells=$financial[$line] | ForEach-Object { if ($null -eq $_) { 'Not disclosed' } else { Show-Decimal ([decimal]$_/1000) 2 } }
        '| ' + $line + ' | ' + ($cells -join ' | ') + ' |'
    }
    ''
    '## Year-ten revenue and sensitivities'
    ''
    '| Outcome | Year-ten revenue | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at peak |'
    '|---|---:|---:|---:|---:|---:|'
    $audited = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
    $annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
    foreach ($row in $outcomes) {
        $risk = $audited | Where-Object ID -eq $row.ID
        if ($risk.Name -ne $row.Name -or [decimal]$risk.Value -ne $row.Price) { throw "Outcome mismatch for $($row.Name)." }
        $period = $annual | Where-Object { $_.ID -eq $row.ID -and $_.P -eq 10 }
        $sales = if ($null -eq $period) { '—' } else { Show-Decimal ([decimal]$period.Revenue) 2 }
        '| {0} | {1} | {2} | {3} | {4} | {5} |' -f $row.Name,$sales,(Show-ShareValue ([decimal]$risk.Minus100)),
            (Show-ShareValue ([decimal]$risk.Plus100)),(Show-ShareValue ([decimal]$risk.NoBorrow)),(Show-ShareValue ([decimal]$risk.Peak))
    }
)
$md | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$md
