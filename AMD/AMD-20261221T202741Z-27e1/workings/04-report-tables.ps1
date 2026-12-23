$ErrorActionPreference = 'Stop'
$TreasuryYield = .0498d
$EquityRiskPremium = .0462d
# AMD FY2025 Form 10-K, Item 5, Comparison of Five-Year Cumulative Total Returns.
$AmdTotalReturnIndex = @(100d,159d,71d,161d,136d,234d)
$MarketTotalReturnIndex = @(100d,129d,107d,135d,171d,201d)
$Segments = @(
    @{Name='Data Center'; CurrentRevenue=16635d; PriorRevenue=12579d; OperatingIncome=3603d},
    @{Name='Client and Gaming'; CurrentRevenue=14550d; PriorRevenue=9649d; OperatingIncome=2855d},
    @{Name='Embedded'; CurrentRevenue=3454d; PriorRevenue=3557d; OperatingIncome=1243d}
)
$Unallocated = -4007d
$Review = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md')
$Research = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) '01-research.md')
$Culture = [cultureinfo]::InvariantCulture

function Money($Amount) {
    $amount = [decimal]$Amount
    $format = if ([math]::Abs($amount) -lt 5d) {'0.00'} else {'0'}
    $places = if ($format -eq '0.00') {2} else {0}
    return '\$' + [math]::Round($amount,$places,[MidpointRounding]::AwayFromZero).ToString($format,$Culture)
}

$amdReturns = for ($i=1; $i -lt $AmdTotalReturnIndex.Count; $i++) { $AmdTotalReturnIndex[$i]/$AmdTotalReturnIndex[$i-1]-1d }
$marketReturns = for ($i=1; $i -lt $MarketTotalReturnIndex.Count; $i++) { $MarketTotalReturnIndex[$i]/$MarketTotalReturnIndex[$i-1]-1d }
$amdMean = [decimal]($amdReturns | Measure-Object -Average).Average
$marketMean = [decimal]($marketReturns | Measure-Object -Average).Average
$covarianceNumerator = 0d
$marketVarianceNumerator = 0d
for ($i=0; $i -lt $marketReturns.Count; $i++) {
    $marketDeviation = $marketReturns[$i]-$marketMean
    $covarianceNumerator += ($amdReturns[$i]-$amdMean)*$marketDeviation
    $marketVarianceNumerator += $marketDeviation*$marketDeviation
}
$beta = $covarianceNumerator/$marketVarianceNumerator
$marketRate = $TreasuryYield+$beta*$EquityRiskPremium
$marketRateDisplayed = [math]::Round($marketRate/.005d,0,[MidpointRounding]::AwayFromZero)*.005d

$result = [regex]::Match($Review,'(?s)```json\s*(\[.*?\])\s*```')
if (!$result.Success) { throw 'The review final outcome table is missing.' }
$outcomes = $result.Groups[1].Value | ConvertFrom-Json
$weighted = 0d
$probabilities = 0d
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability*[decimal]$outcome.fair_value
    $probabilities += [decimal]$outcome.probability
}
if ($outcomes.Count -ne 8 -or $probabilities -ne 1d) { throw 'Unexpected final outcome count or total probability.' }
$totalRevenue = [decimal]($Segments | ForEach-Object {$_.CurrentRevenue} | Measure-Object -Sum).Sum
$output = [Collections.Generic.List[string]]::new()
$output.Add(('Market regression beta {0} and unrounded return {1}; reported return {2:0.0%}.' -f $beta,$marketRate,$marketRateDisplayed))
$output.Add(('Valuation from final outcomes {0}; reported {1}.' -f $weighted,(Money $weighted)))
$output.Add('')
$output.Add('| Outcome | Probability | Value |')
$output.Add('|---|---:|---:|')
foreach ($outcome in $outcomes) { $output.Add(('| {0} | {1:0.0%} | {2} |' -f $outcome.name,[decimal]$outcome.probability,(Money $outcome.fair_value))) }

$output.Add('')
$output.Add('| Segment | Revenue share | Revenue growth | Operating income in USD billions | Operating margin |')
$output.Add('|---|---:|---:|---:|---:|')
foreach ($segment in $Segments) {
    $output.Add(('| {0} | {1:0.0%} | {2:0.0%} | {3:0.00} | {4:0.0%} |' -f $segment.Name,($segment.CurrentRevenue/$totalRevenue),($segment.CurrentRevenue/$segment.PriorRevenue-1d),($segment.OperatingIncome/1000d),($segment.OperatingIncome/$segment.CurrentRevenue)))
}
$output.Add(('| Unallocated | n/a | n/a | {0:0.00} | n/a |' -f ($Unallocated/1000d)))

$output.Add('')
$output.Add('| Line, USD billions | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |')
$output.Add('|---|---:|---:|---:|---:|')
$financialSection = [regex]::Match($Research,'(?ms)^### Financials\s+(.*?)^Fiscal-year figures').Groups[1].Value
foreach ($line in ($financialSection -split '\r?\n' | Select-Object -Skip 2 | Where-Object {$_ -match '^\|'})) {
    $cells = @($line.Trim('|').Split('|') | ForEach-Object {$_.Trim()})
    if ($cells[0] -like 'Selected one-off items*') {
        $output.Add($line)
        continue
    }
    $converted = foreach ($cell in $cells[1..4]) {
        ([math]::Round(([decimal]($cell.Replace(',',''))/1000d),2,[MidpointRounding]::AwayFromZero)).ToString('0.00',$Culture)
    }
    $output.Add('| '+$cells[0]+' | '+($converted -join ' | ')+' |')
}

$sensitivitySection = [regex]::Match($Review,'(?ms)^## Sensitivities\s+(.*?)^## Change log').Groups[1].Value
$sensitivityTable = @{}
foreach ($line in ($sensitivitySection -split '\r?\n' | Where-Object {$_ -match '^\| [A-H] \|'})) {
    $cells = @($line.Trim('|').Split('|') | ForEach-Object {$_.Trim()})
    $sensitivityTable[$cells[0]] = @($cells[1..4] | ForEach-Object {Money ($_.TrimStart('$'))})
}
$withId = [regex]::Match($Review,'(?ms)^## Final outcome table\s+(.*?)^```json').Groups[1].Value
$output.Add('')
$output.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$output.Add('|---|---:|---:|---:|---:|')
foreach ($line in ($withId -split '\r?\n' | Where-Object {$_ -match '^\| [A-H] \|'})) {
    $cells = @($line.Trim('|').Split('|') | ForEach-Object {$_.Trim()})
    $sourceValues = $sensitivityTable[$cells[0]]
    if ($sourceValues.Count -ne 4) { throw "Missing final sensitivities for $($cells[1])." }
    $output.Add('| '+$cells[1]+' | '+($sourceValues -join ' | ')+' |')
}
$output | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
$output
