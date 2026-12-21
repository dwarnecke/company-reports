$ErrorActionPreference = 'Stop'

# USD billions. Reported NIKE revenues and published market data.
$fy26Revenue = 46.398
$currentSixMonths = 22.236
$priorSixMonths = 24.147
$fy19Revenue = 39.117
$fy24Revenue = 51.362
$yearsSinceFy19 = 7.5
$yearsSinceFy24 = 2.5
$market2026 = 460
$market2029 = 548
$marketPost2029Growth = 0.04
$yearsAfterMarket2029 = 7
$olderSubstituteAllowance = 0.05
$nikeEquipmentShare = 0.05
$nikeWholesaleMix = 0.60
$retailerGrossMargin = 0.30
$cases = @(
    [pscustomobject]@{ Id='A'; Probability=[decimal]0.45; Period5=46; Period10=58 }
    [pscustomobject]@{ Id='B'; Probability=[decimal]0.20; Period5=50; Period10=74 }
    [pscustomobject]@{ Id='C'; Probability=[decimal]0.25; Period5=39; Period10=43 }
    [pscustomobject]@{ Id='D'; Probability=[decimal]0.09; Period5=42; Period10=49 }
    [pscustomobject]@{ Id='E'; Probability=[decimal]0.01; Period5=$null; Period10=$null }
)

function Get-Growth($start, $end, $years) { 100 * ([math]::Pow($end / $start, 1 / $years) - 1) }

$ttm = $fy26Revenue + $currentSixMonths - $priorSixMonths
$marketToday = $market2026 * (1 + $olderSubstituteAllowance)
$marketPeriod10 = $market2029 * [math]::Pow(1 + $marketPost2029Growth, $yearsAfterMarket2029) * (1 + $olderSubstituteAllowance)
$retailFactor = (1 - $nikeEquipmentShare) * ((1 - $nikeWholesaleMix) + $nikeWholesaleMix / (1 - $retailerGrossMargin))
$probabilitySum = [decimal]0
foreach ($case in $cases) {
    $probabilitySum += $case.Probability
    if ($case.Probability -lt 0.01 -or ($case.Probability -ge 0.10 -and $case.Probability % [decimal]0.05 -ne 0)) {
        throw "Check probability for case $($case.Id)."
    }
}
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to exactly 1.' }

[pscustomobject]@{
    TtmRevenue=$ttm; MarketToday=$marketToday; MarketPeriod10=$marketPeriod10
    MarketAnnualGrowth=Get-Growth $marketToday $marketPeriod10 10
    RetailEquivalentFactor=$retailFactor; ShareToday=100 * $ttm * $retailFactor / $marketToday
    GrowthFy19ToTtm=Get-Growth $fy19Revenue $ttm $yearsSinceFy19
    GrowthFy24ToTtm=Get-Growth $fy24Revenue $ttm $yearsSinceFy24
    ProbabilitySum=$probabilitySum
} | Format-List

foreach ($case in $cases) {
    if ($null -eq $case.Period5) { continue }
    [pscustomobject]@{
        ID=$case.Id; Probability=$case.Probability; P5Revenue=$case.Period5; P10Revenue=$case.Period10
        P0toP5Growth=Get-Growth $ttm $case.Period5 5
        P5toP10Growth=Get-Growth $case.Period5 $case.Period10 5
        P0toP10Growth=Get-Growth $ttm $case.Period10 10
        P10RetailEquivalentShare=100 * $case.Period10 * $retailFactor / $marketPeriod10
    }
}
