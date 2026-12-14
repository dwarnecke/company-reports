# 01-research-comparisons.ps1. USD millions unless otherwise indicated.
$edaFY25=4369.7d
$edaFY26=4839.3d
$ipFY25=1751.8d
$ipFY26=1858.4d
$productRevenue=6613.311d
$productCost=1002.357d
$maintenanceRevenue=3160.647d
$maintenanceCost=622.266d
$chinaRevenue=979.7d
$fy26Revenue=9773.958d
$annualEBIT=1027.275d
$annualInterest=562.251d
$acquiredAmortization=1612.5d
$ansysConsideration=33926.740d
$ansysFY24Revenue=2544.809d
$tsmcCapexPeak=103762d
$tsmcCapexTrough=55236d
$narrowESDPeak=4464.8d
$narrowESDTrough=3850d
$oct2024Basic=154.112d
$oct2026Basic=190.525d
if (((120d - 100d) / 100d) -ne .2d) { throw 'Decimal arithmetic test failed.' }
[pscustomobject]@{
    FY26EDAGrowthPct = [decimal]::Round(100d * ($edaFY26 / $edaFY25 - 1d), 2)
    FY26IPGrowthPct = [decimal]::Round(100d * ($ipFY26 / $ipFY25 - 1d), 2)
    ProductContributionPct = [decimal]::Round(100d * (1d - $productCost / $productRevenue), 2)
    MaintenanceContributionPct = [decimal]::Round(100d * (1d - $maintenanceCost / $maintenanceRevenue), 2)
    FY26ChinaRevenuePct = [decimal]::Round(100d * $chinaRevenue / $fy26Revenue, 2)
    EBITCoverageExAcquiredAmortization = [decimal]::Round(($annualEBIT + $acquiredAmortization) / $annualInterest, 2)
    AnsysPurchaseConsiderationToRevenue = [decimal]::Round($ansysConsideration / $ansysFY24Revenue, 2)
    TSMCCapexDeclinePct = [decimal]::Round(100d * (1d - $tsmcCapexTrough / $tsmcCapexPeak), 2)
    NarrowESDDeclinePct = [decimal]::Round(100d * (1d - $narrowESDTrough / $narrowESDPeak), 2)
    BasicSharesGrowthFY24ToFY26Pct = [decimal]::Round(100d * ($oct2026Basic / $oct2024Basic - 1d), 2)
} | Format-List
