$ErrorActionPreference = 'Stop'

# USD billions. Current business anchor is filed FY25 plus 9M26 less 9M25.
$todayRevenue = 1.159634
$fy23Revenue = 1.107080
$fy25Revenue = 1.128365
$nineMonths2025 = 0.833109
$nineMonths2026 = 0.864378
$vendorMarketReference = @(3.5,3.0,1.0,1.5,1.5)
$incrementalManualOrganizationEquivalents = 100000
$incrementalManualAnnualCostDollars = 25000
$nominalMarketGrowth = 0.035
$period5 = 5
$period10 = 10
$cases = @(
    [pscustomobject]@{ Id='A'; Probability=0.50; P5=1.45; P10=1.72 }
    [pscustomobject]@{ Id='B'; Probability=0.20; P5=1.65; P10=2.22 }
    [pscustomobject]@{ Id='C'; Probability=0.15; P5=1.12; P10=1.20 }
    [pscustomobject]@{ Id='D'; Probability=0.06; P5=1.30; P10=1.51 }
    [pscustomobject]@{ Id='E'; Probability=0.04; P5=1.20; P10=1.43 }
    [pscustomobject]@{ Id='F'; Probability=0.02; P5=$null; P10=$null }
    [pscustomobject]@{ Id='G'; Probability=0.03; P5=1.41; P10=1.67 }
)

$probabilitySum = ($cases | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
if ([decimal]$probabilitySum -ne [decimal]1) {
    throw "Scenario probabilities sum to $probabilitySum."
}
$vendorMarket = ($vendorMarketReference | Measure-Object -Sum).Sum
$manualEquivalent = $incrementalManualOrganizationEquivalents*$incrementalManualAnnualCostDollars/1e9
$marketToday = $vendorMarket + $manualEquivalent
$marketP10 = $marketToday*[math]::Pow(1+$nominalMarketGrowth,$period10)
$shareToday = 100*$todayRevenue/$marketToday

[pscustomobject]@{
    ProbabilitySum = $probabilitySum
    VendorMarketReference = $vendorMarket
    IncrementalManualEquivalent = $manualEquivalent
    MarketToday = $marketToday
    MarketP10 = [math]::Round($marketP10,3)
    ShareTodayPct = [math]::Round($shareToday,2)
    GAAPGrowthFY23ToFY25AnnualPct = [math]::Round(100*([math]::Pow($fy25Revenue/$fy23Revenue,0.5)-1),2)
    GAAPGrowthNineMonths2026Pct = [math]::Round(100*($nineMonths2026/$nineMonths2025-1),2)
} | Format-List

$output = foreach ($case in $cases) {
    if ($null -eq $case.P5) {
        [pscustomobject]@{ Id=$case.Id; Probability=$case.Probability; P5=$null; P10=$null; CagrStartP5=$null; CagrP5P10=$null; CagrStartP10=$null; ShareP10=$null }
        continue
    }
    [pscustomobject]@{
        Id=$case.Id; Probability=$case.Probability; P5=$case.P5; P10=$case.P10
        CagrStartP5=[math]::Round(100*([math]::Pow($case.P5/$todayRevenue,1/$period5)-1),2)
        CagrP5P10=[math]::Round(100*([math]::Pow($case.P10/$case.P5,1/($period10-$period5))-1),2)
        CagrStartP10=[math]::Round(100*([math]::Pow($case.P10/$todayRevenue,1/$period10)-1),2)
        ShareP10=[math]::Round(100*$case.P10/$marketP10,2)
    }
}
$output | Format-Table -AutoSize
