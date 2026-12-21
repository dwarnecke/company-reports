$ErrorActionPreference = 'Stop'
$refutePath = Join-Path $PSScriptRoot '../03-refute.md'
$schedulePath = Join-Path $PSScriptRoot '03-refute-schedules.csv'
$outputPath = Join-Path $PSScriptRoot '04-report-valuation-tables.md'
$treasuryYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$fmcMonthlyEquityBeta = [decimal]0.60
$marketRateIncrement = [decimal]0.005
$usdPerEuro = [decimal]1.0704
$inrPerEuro = [decimal]98.8130
$cnyPerEuro = [decimal]7.1757
$annualSales = [decimal]3467.4
$priorAnnualSales = [decimal]4246.1
$annualOperatingIncome = [decimal]-1628.3
$expectedRows = 6
$formatProvider = [cultureinfo]::InvariantCulture
$rounding = [MidpointRounding]::AwayFromZero

function Read-Section([string]$Heading) {
    $inside = $false
    foreach ($line in Get-Content -LiteralPath $refutePath -Encoding UTF8) {
        if ($line -eq "## $Heading") {
            $inside = $true
            continue
        }
        if ($inside -and $line.StartsWith('## ')) { break }
        if ($inside -and $line -match '^\| [A-F] \|') {
            $fields = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
            [pscustomobject]@{ ID=$fields[0]; Fields=$fields }
        }
    }
}

function Format-PerShare([decimal]$Value) {
    if ([math]::Abs($Value) -lt 5) {
        return '\$' + [math]::Round($Value, 2, $rounding).ToString('0.00', $formatProvider)
    }
    '\$' + [math]::Round($Value, 0, $rounding).ToString('0', $formatProvider)
}

$base = @(Read-Section 'Outcome table')
$sensitivities = @(Read-Section 'Sensitivities')
if ($base.Count -ne $expectedRows -or $sensitivities.Count -ne $expectedRows) {
    throw 'Unexpected number of outcome or sensitivity rows in the final review.'
}
$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
$outcomeNames = @{}
$outcomeRows = foreach ($row in $base) {
    $name = $row.Fields[1]
    $probability = [decimal]$row.Fields[2]
    $perShare = [decimal]$row.Fields[3]
    $probabilitySum += $probability
    $weightedFairValue += $probability * $perShare
    $outcomeNames[$row.ID] = $name
    '| {0} | {1} | {2} |' -f $name,$probability.ToString('0%', $formatProvider),(Format-PerShare $perShare)
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities must sum to one.' }

$sensitivityRows = foreach ($row in $sensitivities) {
    $amounts = $row.Fields[1..4] | ForEach-Object { Format-PerShare ([decimal]$_) }
    '| ' + $outcomeNames[$row.ID] + ' | ' + ($amounts -join ' | ') + ' |'
}
$segmentGrowth = $annualSales / $priorAnnualSales - 1
$segmentMargin = $annualOperatingIncome / $annualSales
$marketRate = $treasuryYield + $fmcMonthlyEquityBeta * $equityRiskPremium
$reportedMarketRate = [math]::Round($marketRate / $marketRateIncrement, 0, $rounding) * $marketRateIncrement

$yearTen = Import-Csv -LiteralPath $schedulePath | Where-Object {$_.P -eq 10} | ForEach-Object {
    [pscustomobject]@{
        Outcome = $outcomeNames[$_.ID]
        RevenueBillions = ([decimal]$_.Sales / 1000).ToString('0.00', $formatProvider)
    }
}

@(
    'Weighted fair value ' + (Format-PerShare $weightedFairValue)
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    $outcomeRows
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    $sensitivityRows
) | Set-Content -LiteralPath $outputPath -Encoding UTF8

[pscustomobject]@{
    ProbabilitySum = $probabilitySum
    WeightedFairValue = $weightedFairValue
    ReportedFairValue = Format-PerShare $weightedFairValue
    DiscountRate = $treasuryYield + $equityRiskPremium
    MarketRate = $marketRate
    ReportedMarketRate = $reportedMarketRate
    INRPerDollar = ($inrPerEuro / $usdPerEuro).ToString('0.0000', $formatProvider)
    CNYPerDollar = ($cnyPerEuro / $usdPerEuro).ToString('0.0000', $formatProvider)
    ReportedSegmentGrowth = $segmentGrowth.ToString('0.0%', $formatProvider)
    ReportedSegmentMargin = $segmentMargin.ToString('0.0%', $formatProvider)
    YearTen = $yearTen
} | ConvertTo-Json -Depth 4
Get-Content -LiteralPath $outputPath -Encoding UTF8
