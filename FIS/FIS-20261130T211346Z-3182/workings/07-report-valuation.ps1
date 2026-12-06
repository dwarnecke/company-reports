$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# FIS FY2025 Form 10-K, Note 20. Amounts are in USD millions.
$consolidatedRevenue = [decimal]10677
$consolidatedOperatingIncome = [decimal]1741
$segmentInputs = @(
    @{ Name = 'Banking Solutions'; LatestRevenue = [decimal]7285; PriorRevenue = [decimal]6892; AdjustedEBITDA = [decimal]3165; DA = [decimal]740 }
    @{ Name = 'Capital Market Solutions'; LatestRevenue = [decimal]3196; PriorRevenue = [decimal]2979; AdjustedEBITDA = [decimal]1657; DA = [decimal]426 }
)
$corporateAdjustedEBITDA = [decimal]-491
$corporateDA = [decimal]717
$reconcilingOperatingCharges = [decimal]689 + [decimal]18

$treasuryYield = [decimal]0.0493
$impliedEquityPremium = [decimal]0.0441
$marketReturn = [decimal]0.09
$filedBasicShares = [decimal]515470244
$quarterlyBasicShares = [decimal]516000000
$quarterlyDilutedShares = [decimal]517000000
$septemberFundedDebt = [decimal]20769
$septemberOperatingCapital = [decimal]37274
$close = [decimal]27.60 # Google Finance, regular-session close, November 30, 2026.

$knownWeighted = [decimal]0.25 * [decimal]80 + [decimal]0.75 * [decimal]40
if ($knownWeighted -ne [decimal]50) { throw 'Known weighted calculation failed.' }

function Format-PerShare([decimal]$amount) {
    $digits = 0
    if ([math]::Abs($amount) -lt [decimal]5) { $digits = 2 }
    $rounded = [decimal]::Round($amount,$digits,[MidpointRounding]::AwayFromZero)
    $rounded.ToString("F$digits",[Globalization.CultureInfo]::InvariantCulture)
}

$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$reviewText = Get-Content -LiteralPath $reviewPath -Encoding UTF8 -Raw
$finalTable = [regex]::Match($reviewText,'(?s)```json\s*(\[.*?\])\s*```')
if (!$finalTable.Success) { throw 'The final review outcome array was missing.' }
$outcomes = ConvertFrom-Json -InputObject $finalTable.Groups[1].Value
$weighted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $value = [decimal]$outcome.fair_value
    $weight = [decimal]$outcome.probability
    $weighted += $weight*$value
    $probability += $weight
    $side = 'above'
    if ($close -lt $value) { $side = 'below' }
    if ($close -eq $value) { $side = 'equal to' }
    '{0}: probability {1:F2}, report value {2}, close {3} outcome value' -f `
        $outcome.name,$weight,(Format-PerShare $value),$side
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

$operatingTotal = [decimal]0
foreach ($segment in $segmentInputs) {
    $operatingIncome = $segment.AdjustedEBITDA - $segment.DA
    $operatingTotal += $operatingIncome
    [pscustomobject][ordered]@{
        Segment = $segment.Name
        RevenueShare = $segment.LatestRevenue/$consolidatedRevenue
        RevenueGrowth = $segment.LatestRevenue/$segment.PriorRevenue - 1
        OperatingIncome = $operatingIncome
        OperatingMargin = $operatingIncome/$segment.LatestRevenue
    } | Format-List
}
$unallocatedOperating = $corporateAdjustedEBITDA - $corporateDA - $reconcilingOperatingCharges
if ($operatingTotal+$unallocatedOperating -ne $consolidatedOperatingIncome) {
    throw 'Unallocated and reportable segment operating income do not reconcile.'
}
$shares = $filedBasicShares + $quarterlyDilutedShares - $quarterlyBasicShares
'Unallocated operating income {0}; exact weighted value {1}; report fair value {2}; report close {3}' -f `
    $unallocatedOperating,$weighted,(Format-PerShare $weighted),(Format-PerShare $close)
'Discount rate {0:P2}; market return {1:P1}; diluted shares {2:F6} million; funding debt share {3:P1}' -f `
    ($treasuryYield+$impliedEquityPremium),$marketReturn,($shares/[decimal]1000000),($septemberFundedDebt/$septemberOperatingCapital)

$compareReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Encoding UTF8 -Raw
$sensitivityPattern = '(?m)^\| ([A-C]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|'
$sensitivityRows = [regex]::Matches($compareReport,$sensitivityPattern)
if ($sensitivityRows.Count -ne 3) { throw 'Expected three going-concern sensitivity rows.' }
foreach ($sensitivity in $sensitivityRows) {
    $values = for ($col=2;$col -le 5;$col++) {
        Format-PerShare ([decimal]::Parse($sensitivity.Groups[$col].Value,[Globalization.CultureInfo]::InvariantCulture))
    }
    '{0}: {1}' -f $sensitivity.Groups[1].Value,($values -join ', ')
}
