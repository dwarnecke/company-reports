# USD millions and millions of stores/shares except where counts are explicitly given.
[decimal[]]$fy26US = @(485599,350360,110081,25158,4611,482975,99600)
[decimal[]]$fy26Sam = @(95540,82459,10639,2442,601,93015,15000)
[decimal[]]$fy26International = @(131988,102576,24309,5103,5743,130423,35800)
[decimal[]]$fy26Consolidated = @(713163,706413,535395,58851,56435,63061,58666)
[decimal[]]$annualRoy = @(46830,45151,310733,291444)
[decimal[]]$nearTermDebt = @(12277,3221)
[decimal[]]$ltmNormalization = @(33354,181,3000,2445,500)
[decimal[]]$startingPlanSales = @(605881,706413)
[decimal[]]$startSamCategory = @(482975,93015,12886,11570)
[decimal[]]$cashAtInception = @(13432,15000,6000,5780)
[decimal[]]$costcoGrowth = @(192052,297200)
[decimal[]]$searsGrowth = @(36188,16702)
[decimal[]]$revenueStress = @(572754,611289,648125)
[decimal[]]$ebitStress = @(25942,20428,27012)
[decimal]$nonNormalFY23Charges = 4100
[decimal]$days = 365
[decimal]$startNRF = 5600000

[decimal]$check = [decimal]121 / ([decimal]1.1 * [decimal]1.1)
if ($check -ne 100) { throw 'Decimal arithmetic check failed.' }
foreach ($segment in @(
    @{ Name = 'Walmart US'; Metrics = $fy26US },
    @{ Name = 'Sams Club US'; Metrics = $fy26Sam },
    @{ Name = 'Walmart International'; Metrics = $fy26International }
)) {
    $m = $segment.Metrics
    [pscustomobject]@{
        Segment = $segment.Name
        RevenuePerEndingUnitMillions = [decimal]::Round($m[0] / $m[4], 2)
        CostOfSalesPerEndingUnitMillions = [decimal]::Round($m[1] / $m[4], 2)
        SgaPerEndingUnitMillions = [decimal]::Round($m[2] / $m[4], 2)
        EBITPerEndingUnitMillions = [decimal]::Round($m[3] / $m[4], 2)
        ECommercePercentNetSales = [decimal]::Round($m[6] / $m[5] * 100, 2)
    }
}
[pscustomobject]@{
    FY26InventoryDays = $days * ($fy26Consolidated[3] + $fy26Consolidated[4]) / 2 / $fy26Consolidated[2]
    FY26PayableDaysCOGSProxy = $days * ($fy26Consolidated[5] + $fy26Consolidated[6]) / 2 / $fy26Consolidated[2]
    IncrementalFY26ManagementROIPct = ($annualRoy[0] - $annualRoy[1]) / ($annualRoy[2] - $annualRoy[3]) * 100
    ThreeYearPlanStartToFY26SalesFactor = $startingPlanSales[1] / $startingPlanSales[0]
    FY26USCoreRevenue = $startSamCategory[0] + $startSamCategory[1] - $startSamCategory[2] - $startSamCategory[3]
    FY26USCoreMarketScalePct = ($startSamCategory[0] + $startSamCategory[1] - $startSamCategory[2] - $startSamCategory[3]) / $startNRF * 100
    FY26DigitalSalesPct = ($fy26US[6] + $fy26Sam[6] + $fy26International[6]) / $fy26Consolidated[1] * 100
    CostcoFY21ToFY26NetSalesFactor = $costcoGrowth[1] / $costcoGrowth[0]
    SearsFY13ToFY17SalesFactor = $searsGrowth[1] / $searsGrowth[0]
    FY22EBITMarginPct = $ebitStress[0] / $revenueStress[0] * 100
    FY23EBITMarginPct = $ebitStress[1] / $revenueStress[1] * 100
    FY23EBITMarginBeforeIdentifiedChargesPct = ($ebitStress[1] + $nonNormalFY23Charges) / $revenueStress[1] * 100
    LTMEBITExcludingRefundsPlusReorgMM = $ltmNormalization[0] + $ltmNormalization[1] - $ltmNormalization[2]
    LTMEBITCoverageReversingInterestBenefit = $ltmNormalization[0] / ($ltmNormalization[3] + $ltmNormalization[4])
    NearTermDebt = $nearTermDebt[0] + $nearTermDebt[1]
}
