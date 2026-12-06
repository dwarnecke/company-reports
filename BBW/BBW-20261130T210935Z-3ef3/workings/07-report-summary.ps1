$ErrorActionPreference = 'Stop'

# USD millions for segment financials. Build-A-Bear FY2025 Form 10-K, Note 15.
$segmentInputs = @(
    @{Name='Direct-to-consumer'; Current=485.956; Prior=460.325; Income=125.995}
    @{Name='Commercial'; Current=38.750; Prior=31.387; Income=20.589}
    @{Name='International franchising'; Current=5.126; Prior=4.692; Income=1.351}
)
$annualRevenue = [decimal]529.832
$unallocatedCosts = [decimal]-81.509
$annualOperatingIncome = [decimal]66.426

# Market return judgment made before checking the quote.
$requiredCashYield = [decimal]0.08
$sustainableNominalGrowth = [decimal]0.02
# MarketScreener, market-closed observation for the November 30, 2026 NYSE session.
$regularSessionClose = [decimal]27.90

function Format-ReportPrice([decimal]$Amount) {
    $precision = 0
    if ([Math]::Abs($Amount) -lt 5) { $precision = 2 }
    return [decimal]::Round($Amount,$precision,[MidpointRounding]::AwayFromZero).ToString("F$precision",[cultureinfo]::InvariantCulture)
}

if (([decimal]0.5*10+[decimal]0.5*20) -ne 15 -or (Format-ReportPrice 4.255) -ne '4.26') {
    throw 'Known calculation check failed.'
}

$reviewPath = Join-Path (Split-Path $PSScriptRoot) '06-review.md'
$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$finalBlock = [regex]::Match($review,'(?s)```json\s*(\[.*?\])\s*```\s*$')
if (!$finalBlock.Success) { throw 'Final outcome array is missing from the review.' }
$outcomes = ConvertFrom-Json -InputObject $finalBlock.Groups[1].Value
$weight = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $perShareValue = [decimal]$outcome.fair_value
    $weight += $probability
    $fairValue += $probability*$perShareValue
    '{0} | {1:F2} | {2}' -f $outcome.name,$probability,(Format-ReportPrice $perShareValue)
}
if ($weight -ne 1 -or $outcomes.Count -ne 5 -or
    [decimal]::Round($fairValue,2,[MidpointRounding]::AwayFromZero) -ne [decimal]37.41) {
    throw 'The final outcome values did not reconcile.'
}
'Printed outcome inputs weighted at full precision | report fair value | report close'
@($fairValue,(Format-ReportPrice $fairValue),(Format-ReportPrice $regularSessionClose)) -join ' | '

$marketRate = [decimal]::Round(($requiredCashYield+$sustainableNominalGrowth)*200,0,[MidpointRounding]::AwayFromZero)/200
'Market return requirement | {0:P1}' -f $marketRate
'Segment | revenue share % | revenue growth % | contribution in USDm | contribution margin %'
$revenueCheck = [decimal]0
$incomeCheck = $unallocatedCosts
foreach ($segment in $segmentInputs) {
    $current = [decimal]$segment.Current
    $prior = [decimal]$segment.Prior
    $income = [decimal]$segment.Income
    $revenueCheck += $current
    $incomeCheck += $income
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $segment.Name,($current/$annualRevenue*100),
        (($current/$prior-1)*100),$income,($income/$current*100)
}
if ($revenueCheck -ne $annualRevenue -or $incomeCheck -ne $annualOperatingIncome) {
    throw 'Segment totals did not reconcile.'
}
'Unallocated costs | {0:F2}' -f $unallocatedCosts
