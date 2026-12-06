$ErrorActionPreference = 'Stop'

# Source amounts are USD millions, from Research's FY2025 segment table.
$segments = @'
Segment,Latest,Prior,OperatingIncome
Upstream,39389,37131,26503
Energy Products,244451,260856,8695
Chemical Products,22209,22896,83
Specialty Products,17771,18253,3525
Corporate and Financing,85,111,-5268
'@ | ConvertFrom-Csv
$latestOperatingRevenue = 323905d
# MarketWatch and MarketScreener, regular NYSE session close on November 30, 2026.
$regularSessionClose = 161.50d
# September 30 financing debt and invested capital, including the finance lease proxy.
$financingDebt = 34.359d
$investedCapital = 299.726d
$parentDirectory = Split-Path $PSScriptRoot
$review = Join-Path $parentDirectory '06-review.md'
$research = Join-Path $parentDirectory '01-research.md'
$refute = Join-Path $parentDirectory '04-refute.md'
$rounding = [MidpointRounding]::AwayFromZero
$culture = [Globalization.CultureInfo]::InvariantCulture

if ((2.5d * 0.6d) + (1.25d * 0.4d) -ne 2d) {
    throw 'Known probability-weighted calculation failed.'
}
[decimal]$revenueCheck = 0d
foreach ($segment in $segments) {
    $revenueCheck += [decimal]$segment.Latest
    [pscustomobject]@{
        Segment = $segment.Segment
        RevenueSharePercent = 100d*[decimal]$segment.Latest/$latestOperatingRevenue
        RevenueGrowthPercent = 100d*([decimal]$segment.Latest/[decimal]$segment.Prior-1d)
        OperatingIncomeBillions = [decimal]$segment.OperatingIncome/1000d
        OperatingMarginPercent = 100d*[decimal]$segment.OperatingIncome/[decimal]$segment.Latest
    }
}
if ($revenueCheck -ne $latestOperatingRevenue) { throw 'Segment sales do not reconcile.' }

$reviewText = Get-Content -LiteralPath $review -Raw -Encoding UTF8
$reviewRows = [regex]::Matches($reviewText, '(?m)^\| [A-F] \| ([^|\r\n]+) \| (\d+\.\d{2}) \| \$([\d.]+) \|')
if ($reviewRows.Count -ne 6) { throw 'Review outcome count changed.' }
[decimal]$weightedValue = 0d
[decimal]$probabilitySum = 0d
foreach ($row in $reviewRows) {
    $probability = [decimal]$row.Groups[2].Value
    $caseValue = [decimal]$row.Groups[3].Value
    $probabilitySum += $probability
    $weightedValue += $probability * $caseValue
}
if ($probabilitySum -ne 1d) { throw 'Probabilities must sum to one.' }
Write-Output "Weighted fair value before display rounding: $weightedValue"
Write-Output ('Reported fair value: ' + [math]::Round($weightedValue,0,$rounding))
Write-Output ('Reported regular-session close: ' + [math]::Round($regularSessionClose,0,$rounding))
Write-Output ('Debt share of invested capital, percent: ' + [math]::Round(100d*$financingDebt/$investedCapital,1,$rounding))

$researchText = Get-Content -LiteralPath $research -Raw -Encoding UTF8
$baseline = [regex]::Match($researchText, '(?ms)^## Baseline\s*(.*?)^## Segments').Groups[1].Value
$historicalRows = [regex]::Matches($baseline, '(?m)^\| ([^|\r\n]+) \| ([^|\r\n]+) \| ([^|\r\n]+) \| ([^|\r\n]+) \| ([^|\r\n]+) \|')
if ($historicalRows.Count -lt 20) { throw 'Baseline table not found.' }
foreach ($historicalRow in $historicalRows) {
    $cells = foreach ($index in 2..5) {
        $raw = $historicalRow.Groups[$index].Value
        if ($raw -notmatch '^\(?[\d,]+\)?$') { $raw; continue }
        $amount = [decimal]::Parse($raw,[Globalization.NumberStyles]::Number -bor
            [Globalization.NumberStyles]::AllowParentheses,$culture)
        $rounded = [math]::Round($amount/1000d,2,$rounding)
        $rounded.ToString('0.00;(0.00);0.00',$culture)
    }
    Write-Output ('| '+$historicalRow.Groups[1].Value+' | '+($cells -join ' | ')+' |')
}

$refuteText = Get-Content -LiteralPath $refute -Raw -Encoding UTF8
$caseNames = @{}
foreach ($row in $reviewRows) { $caseNames[$row.Value.Substring(2,1)] = $row.Groups[1].Value }
$sensitivityRows = [regex]::Matches($refuteText, '(?m)^\| ([A-F]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
if ($sensitivityRows.Count -ne 5) { throw 'Unexpected number of post-tender sensitivity rows.' }
foreach ($row in $sensitivityRows) {
    $figures = foreach ($index in 2..5) {
        [math]::Round([decimal]$row.Groups[$index].Value,0,$rounding)
    }
    Write-Output ('| '+$caseNames[$row.Groups[1].Value]+' | '+($figures -join ' | ')+' |')
}
