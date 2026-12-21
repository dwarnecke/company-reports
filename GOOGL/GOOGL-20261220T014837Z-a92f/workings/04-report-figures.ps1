$ErrorActionPreference = 'Stop'

# December 2026 observations. Quantellect measured the Class A monthly beta against SPY.
$treasuryYield = 0.0498d
$equityRiskPremium = 0.0462d
$classABeta = 1.21d
$marketRateStep = 0.005d

# Annual values in USD billions at filed precision, from 2025 Form 10-K Note 15.
$companyRevenue = 402.836d
$segments = @(
    @{ Name='Google Services'; Sales=342.721d; PriorSales=304.930d; OperatingIncome=139.404d }
    @{ Name='Google Cloud'; Sales=58.705d; PriorSales=43.229d; OperatingIncome=13.910d }
    @{ Name='Other Bets'; Sales=1.537d; PriorSales=1.648d; OperatingIncome=-7.515d }
)
$valuationFile = Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md'
$valuation = Get-Content -LiteralPath $valuationFile -Encoding UTF8 -Raw
$ending = [regex]::Match($valuation, '(?ms)^## Outcome table\s*\r?\n(?<table>.*?)(?:^```json\s*\r?\n)(?<json>.*?)(?:^```)')
$outcomeRows = [regex]::Matches($ending.Groups['table'].Value, '(?m)^\|\s*(B\d+)\s*\|\s*([^|]+?)\s*\|\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|')
$json = ConvertFrom-Json -InputObject $ending.Groups['json'].Value
if ($outcomeRows.Count -ne 7 -or $json.Count -ne $outcomeRows.Count) { throw "Missing final outcomes: $($outcomeRows.Count) table rows and $($json.Count) JSON entries" }

function Format-Value ([decimal]$number) {
    $places = if ([math]::Abs($number) -lt 5) { 2 } else { 0 }
    '\$'+[math]::Round($number,$places,[MidpointRounding]::AwayFromZero).ToString('F'+$places,[Globalization.CultureInfo]::InvariantCulture)
}

$names = @{}
$weighted = 0d
$probabilities = 0d
$valuationRows = foreach ($i in 0..($outcomeRows.Count-1)) {
    $row = $outcomeRows[$i]
    $id = $row.Groups[1].Value
    $name = $row.Groups[2].Value
    $probability = [decimal]$row.Groups[3].Value
    $value = [decimal]$row.Groups[4].Value
    if ($json[$i].name -ne $name -or [decimal]$json[$i].probability -ne $probability -or [decimal]$json[$i].fair_value -ne $value) { throw "Outcome table differs from its JSON for $name" }
    $names[$id] = $name
    $weighted += $probability*$value
    $probabilities += $probability
    "| $name | $($probability.ToString('F2')) | $(Format-Value $value) |"
}
if ($probabilities -ne 1d) { throw 'Final probabilities do not sum to one' }

$sensitivityTable = [regex]::Match($valuation, '(?ms)^## Sensitivities\s*\r?\n(?<table>.*?)(?=^## )').Groups['table'].Value
$sensitivityRows = [regex]::Matches($sensitivityTable, '(?m)^\|\s*(B\d+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*(?:\$([0-9.]+)\s*\(P(\d+)\)|(N/A))\s*\|')
if ($sensitivityRows.Count -ne $names.Count) { throw 'Missing final sensitivities' }
$formattedSensitivity = foreach ($row in $sensitivityRows) {
    $name = $names[$row.Groups[1].Value]
    $figures = foreach ($column in 2..4) { Format-Value ([decimal]$row.Groups[$column].Value) }
    $peak = if ($row.Groups[7].Success) { 'N/A' } else { Format-Value ([decimal]$row.Groups[5].Value) }
    '| '+(@($name)+$figures+@($peak) -join ' | ')+' |'
}

$segmentRows = foreach ($segment in $segments) {
    $share = $segment.Sales/$companyRevenue
    $growth = $segment.Sales/$segment.PriorSales-1
    $margin = $segment.OperatingIncome/$segment.Sales
    "| $($segment.Name) | $($share.ToString('P1')) | $($growth.ToString('P1')) | $($segment.OperatingIncome.ToString('F2')) | $($margin.ToString('P1')) |"
}
$marketRate = $treasuryYield+$classABeta*$equityRiskPremium
$reportedMarketRate = $marketRateStep*[math]::Round($marketRate/$marketRateStep,0,[MidpointRounding]::AwayFromZero)
$lines = @(
    "Full-precision weighted fair value: $weighted"
    ('Weighted fair value for the report: '+(Format-Value $weighted))
    "Probability total: $probabilities"
    ('Market rate for the report: '+$reportedMarketRate.ToString('P1'))
    ''
) + $valuationRows + @('') + $formattedSensitivity + @('') + $segmentRows
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-figures.md') -Encoding UTF8
$lines
