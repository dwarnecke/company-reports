$ErrorActionPreference = 'Stop'

# FY26 10-K Note 2, Q3 FY27 earnings slides 4 and 12, and Q3 FY27 10-Q Item 2.
# Dollar figures in USD millions. FY25 and FY26 quarterly inputs use the Q3 FY27 recast.
$families = [ordered]@{
    'AEC'                  = @{ FY26 = 810,878,922,969; FY25 = 670,712,747,795; Ytd27 = 3104; Ytd26 = 2610 }
    'AutoCAD and AutoCAD LT'= @{ FY26 = 424,454,473,494; FY25 = 389,401,412,421; Ytd27 = 1533; Ytd26 = 1351 }
    'Manufacturing'        = @{ FY26 = 311,337,358,383; FY25 = 270,298,310,320; Ytd27 = 1163; Ytd26 = 1006 }
    'Other products'       = @{ FY26 = 88,94,100,111; FY25 = 88,94,101,103; Ytd27 = 340; Ytd26 = 282 }
}
$fy26Revenue = [decimal]7206
$fy25Revenue = [decimal]6131
$fy26USRevenue = [decimal]2566
$fy26DirectRevenue = [decimal]4560
$fy25DirectRevenue = [decimal]2563
$fy26OldFamilyAEC = [decimal]3583
$fy26OldFamilyAutoCAD = [decimal]1787
$fy26GrossProfit = [decimal]6556
$fy26OperatingIncome = [decimal]1578
$q3Revenue = [decimal]2160
$q3PriorRevenue = [decimal]1853
$q3MaintainXRevenueApprox = [decimal]33
$q3OtherProductsRevenue = [decimal]135
$q3OtherProductsPriorRevenue = [decimal]100
$maintainXPriceNetOfCash = [decimal]3538
$fy27MaintainXRevenueGuide = [decimal]60

$rows = foreach ($family in $families.GetEnumerator()) {
    $annual26 = [decimal]0
    $annual25 = [decimal]0
    foreach ($quarter in $family.Value.FY26) { $annual26 += [decimal]$quarter }
    foreach ($quarter in $family.Value.FY25) { $annual25 += [decimal]$quarter }
    $ytd27 = [decimal]$family.Value.Ytd27
    $ytd26 = [decimal]$family.Value.Ytd26
    [pscustomobject]@{
        Family = $family.Key
        FY26 = $annual26
        FY25 = $annual25
        LTM = $annual26 + $ytd27 - $ytd26
        FY26GrowthPct = [decimal]::Round(100 * ($annual26 / $annual25 - 1), 2)
        NineMonthGrowthPct = [decimal]::Round(100 * ($ytd27 / $ytd26 - 1), 2)
    }
}
$ltmTotal = [decimal]0
foreach ($row in $rows) { $ltmTotal += $row.LTM }
if ($ltmTotal -ne ($fy26Revenue + [decimal]6140 - [decimal]5249)) { throw 'Product families do not reconcile to total revenue.' }
$rows | Format-Table -AutoSize | Out-String | Write-Output

[pscustomobject]@{
    FY26NonUSRevenuePct                = [decimal]::Round(100 * (1 - $fy26USRevenue / $fy26Revenue), 2)
    FY26DirectRevenuePct               = [decimal]::Round(100 * $fy26DirectRevenue / $fy26Revenue, 2)
    FY25DirectRevenuePct               = [decimal]::Round(100 * $fy25DirectRevenue / $fy25Revenue, 2)
    FY26OldFamiliesAECAndAutoCADPct    = [decimal]::Round(100 * ($fy26OldFamilyAEC + $fy26OldFamilyAutoCAD) / $fy26Revenue, 2)
    FY26GrossCostPer100Revenue         = [decimal]::Round(100 * ($fy26Revenue - $fy26GrossProfit) / $fy26Revenue, 2)
    FY26OperatingCostPer100Revenue     = [decimal]::Round(100 * ($fy26Revenue - $fy26OperatingIncome) / $fy26Revenue, 2)
    Q3GrowthLessMaintainXOnlyPct       = [decimal]::Round(100 * (($q3Revenue - $q3MaintainXRevenueApprox) / $q3PriorRevenue - 1), 2)
    Q3OtherGrowthLessMaintainXOnlyPct  = [decimal]::Round(100 * (($q3OtherProductsRevenue - $q3MaintainXRevenueApprox) / $q3OtherProductsPriorRevenue - 1), 2)
    MaintainXPriceToAnnualizedQ3Sales  = [decimal]::Round($maintainXPriceNetOfCash / (4 * $q3MaintainXRevenueApprox), 1)
    MaintainXPriceToAnnualizedH2Guide  = [decimal]::Round($maintainXPriceNetOfCash / (2 * $fy27MaintainXRevenueGuide), 1)
} | Format-List | Out-String | Write-Output
