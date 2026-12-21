$ErrorActionPreference = 'Stop'

# Required cash yield judgment for Tencent before looking up its ADS close.
$requiredCashYield = [decimal]0.065
$matureOwnerCashGrowth = [decimal]0.035
$halfPercentagePoint = [decimal]0.005
$regularSessionClose = [decimal]42.97
$segmentRevenueTotal = [decimal]751.766
$segments = @(
    @{ Name='Value-added Services'; Latest=[decimal]369.281; Prior=[decimal]319.168 },
    @{ Name='Marketing Services'; Latest=[decimal]144.973; Prior=[decimal]121.374 },
    @{ Name='FinTech and Business Services'; Latest=[decimal]229.435; Prior=[decimal]211.956 },
    @{ Name='Others'; Latest=[decimal]8.077; Prior=[decimal]7.759 }
)

if (([decimal]0.4 * [decimal]90.52) -ne [decimal]36.208) { throw 'Decimal multiplication check failed' }
$marketRate = [math]::Round(($requiredCashYield+$matureOwnerCashGrowth)/$halfPercentagePoint,0,[MidpointRounding]::AwayFromZero)*$halfPercentagePoint
$finalOutcomes = ConvertFrom-Json (Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Raw)
[decimal]$weightedValue = 0
[decimal]$totalProbability = 0
foreach ($outcome in $finalOutcomes) {
    $totalProbability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($totalProbability -ne 1) { throw 'Probability total failed' }
"Market rate: {0:P1}. Required distributable cash yield of {1:P1} and mature nominal owner cash growth of {2:P1}." -f $marketRate,$requiredCashYield,$matureOwnerCashGrowth
"The required yield reflects demand sensitivity in advertising and games, finite technology replacement lives, repeat usage and the breadth of operating cash generation. Scenario-specific failures remain in the outcome weights."
"Weighted value in USD per ADS: $weightedValue. Reported to nearest dollar: {0:F0}." -f $weightedValue
"December 16 regular close in USD per ADS: $regularSessionClose. Reported to nearest dollar: {0:F0}." -f $regularSessionClose
foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}; growth {2:P1}' -f $segment.Name,($segment.Latest/$segmentRevenueTotal),($segment.Latest/$segment.Prior-1)
}

function ReportPrice([decimal]$price) {
    if ($price -lt 5) { return $price.ToString('F2',[cultureinfo]::InvariantCulture) }
    return [math]::Round($price,0,[MidpointRounding]::AwayFromZero).ToString('F0',[cultureinfo]::InvariantCulture)
}

$checkedCases = ConvertFrom-Json (Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit.json') -Raw)
foreach ($entry in $checkedCases) {
    $lastRevenue = if ($entry.Base.Rows.Count -eq 0) { 'Recovery' } else { ([decimal]$entry.Base.Rows[-1].Sales).ToString('F2',[cultureinfo]::InvariantCulture) }
    '{0} | {1} | {2} | {3}' -f $entry.Name, (ReportPrice $entry.Final), (($entry.Low,$entry.High,$entry.NoBorrow,$entry.Freeze | ForEach-Object { ReportPrice $_ }) -join ' / '), $lastRevenue
}
