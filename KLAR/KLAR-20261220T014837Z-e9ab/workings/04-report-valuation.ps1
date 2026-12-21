$ErrorActionPreference = 'Stop'
# Rate inputs at December 19, 2026. Daily closes use the immediately preceding 252 return observations.
$TreasuryParYield = .0498d
$ImpliedPremium = .0462d
$RequiredReturnStep = .005d
$NumberOfReturns = 252
$PriceInput = Join-Path $PSScriptRoot '04-report-market-prices.csv'
$Refute = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$SegmentRevenue = 3509d
$SegmentPriorRevenue = 2811d
$SegmentOperatingIncome = -230d
$TablesOutput = Join-Path $PSScriptRoot '04-report-valuation-tables.md'

$closes = @(Import-Csv $PriceInput | Sort-Object Date | Select-Object -Last ($NumberOfReturns + 1))
if ($closes.Count -ne ($NumberOfReturns + 1) -or $closes[-1].Date -ne '2026-12-18') {
    throw 'Market sample date or length differs from the declared input.'
}
$daily = for ($i=1; $i -lt $closes.Count; $i++) {
    [pscustomobject]@{
        Company = [double]$closes[$i].Klarna / [double]$closes[$i-1].Klarna - 1
        Index = [double]$closes[$i].SP500 / [double]$closes[$i-1].SP500 - 1
    }
}
$companyMean = ($daily | Measure-Object Company -Average).Average
$indexMean = ($daily | Measure-Object Index -Average).Average
$crossProduct = 0.0
$indexSquares = 0.0
foreach ($row in $daily) {
    $marketMove = $row.Index - $indexMean
    $crossProduct += ($row.Company - $companyMean) * $marketMove
    $indexSquares += $marketMove * $marketMove
}
$equityBeta = $crossProduct / $indexSquares
$marketRate = $TreasuryParYield + [decimal]$equityBeta * $ImpliedPremium
$displayMarketRate = [math]::Round($marketRate / $RequiredReturnStep, 0) * $RequiredReturnStep

$lines = Get-Content -LiteralPath $Refute -Encoding UTF8
$heading = ($lines | Select-String '^\| ID \| Name \| Probability \| Per-share value \|$' | Select-Object -Last 1).LineNumber
if (!$heading) { throw 'Final outcome heading not found.' }
$paths = for ($j=$heading+1; $j -lt $lines.Count -and $lines[$j].StartsWith('|'); $j++) {
    $cells = $lines[$j].Trim('|').Split('|').Trim()
    [pscustomobject]@{ Key=$cells[0]; Name=$cells[1]; Probability=[decimal]$cells[2]; FairValue=[decimal]$cells[3] }
}
$probabilities = 0d
$fairValue = 0d
foreach ($path in $paths) {
    $probabilities += $path.Probability
    $fairValue += $path.FairValue * $path.Probability
}
if ($probabilities -ne 1d -or $paths.Count -ne 7) { throw 'Final outcome weights or row count failed.' }

function Display-Money([decimal]$value) {
    $format = if ($value -lt 5d) { 'F2' } else { 'F0' }
    '\$' + $value.ToString($format, [cultureinfo]::InvariantCulture)
}

$summaryGrid = @('| Outcome | Probability | Value |','|---|---:|---:|')
foreach ($path in $paths) {
    $summaryGrid += ('| {0} | {1:F2} | {2} |' -f $path.Name,$path.Probability,(Display-Money $path.FairValue))
}
$sensitivityHeading = ($lines | Select-String '^\| ID \| Base minus 100 bp \| Base plus 100 bp \| Without new borrowing \| Ratios held at the peak margin \|$' | Select-Object -Last 1).LineNumber
if (!$sensitivityHeading) { throw 'Sensitivity heading not found.' }
$sensitivityGrid = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
for ($j=$sensitivityHeading+1; $j -lt $lines.Count -and $lines[$j].StartsWith('|'); $j++) {
    $cells = $lines[$j].Trim('|').Split('|').Trim()
    $path = $paths | Where-Object Key -eq $cells[0]
    $formatted = $cells[1..4] | ForEach-Object {Display-Money ([decimal]$_)}
    $sensitivityGrid += '| ' + $path.Name + ' | ' + ($formatted -join ' | ') + ' |'
}
if ($sensitivityGrid.Count -ne ($paths.Count+2)) { throw 'Sensitivity table is incomplete.' }
($summaryGrid + @('') + $sensitivityGrid) | Set-Content $TablesOutput -Encoding UTF8

[pscustomobject]@{
    ReturnObservations=$daily.Count; FirstClose=$closes[0].Date; LastClose=$closes[-1].Date
    EquityBeta=$equityBeta; UnroundedMarketRate=$marketRate; DisplayMarketRate=$displayMarketRate
    ExactWeightedValue=$fairValue; DisplayWeightedValue=(Display-Money $fairValue)
    SegmentRevenueGrowth=($SegmentRevenue / $SegmentPriorRevenue - 1)
    SegmentOperatingMargin=($SegmentOperatingIncome / $SegmentRevenue)
} | Format-List
$paths | Select-Object Name,Probability,FairValue,@{Name='Report value';Expression={Display-Money $_.FairValue}} | Format-Table -AutoSize
