$ErrorActionPreference = 'Stop'
# FY2025, nine months of 2026 and nine months of 2025 in USDm.
# Sources: 2025 10-K consolidated cash flows and Q3 2026 10-Q interim cash flows.
$lines = [ordered]@{
    CashFromOperations=@(387.823d,328.475d,280.545d)
    SBC=@(137.437d,120.334d,101.175d)
    DA=@(14.391d,12.718d,10.583d)
    PhysicalCapex=@(18.096d,18.001d,7.369d)
    SoftwareCapex=@(9.303d,8.718d,6.484d)
    DeferredCash=@(123.321d,17.362d,68.844d)
    ARCash=@(-33.904d,20.771d,4.434d)
    DeferredFeeCash=@(-22.501d,-3.525d,-14.408d)
    PrepaidCash=@(-15.791d,.449d,-11.734d)
    APCash=@(1.617d,5.653d,-2.813d)
    AccrualCash=@(.255d,21.330d,-5.190d)
}
$currentTTMRevenue = 1037.589d + 899.428d - 754.721d
$priorTTMRevenue = 748.024d + 754.721d - 538.474d
$currentTTMGAAPOperatingIncome = 135.570d + 102.668d - 92.116d
if ([decimal]::Round((12d + 8d - 5d) / 12d, 2) -ne 1.25d) { throw 'Known bridge check.' }
$ttm = @{}
foreach ($name in $lines.Keys) {
    $amounts = $lines[$name]
    $ttm[$name] = $amounts[0] + $amounts[1] - $amounts[2]
}
$ttm.NWCInvestment = -($ttm.DeferredCash + $ttm.ARCash + $ttm.DeferredFeeCash +
    $ttm.PrepaidCash + $ttm.APCash + $ttm.AccrualCash)
$ttm.TotalCapex = $ttm.PhysicalCapex + $ttm.SoftwareCapex
$ttm.PPEOnlyReportedFCF = $ttm.CashFromOperations - $ttm.PhysicalCapex
$ttm.CompanyDefinitionFCF = $ttm.PPEOnlyReportedFCF - $ttm.SoftwareCapex
$ttm.FullCapexAndSBCProxy = $ttm.CompanyDefinitionFCF - $ttm.SBC
$ttm.RevenueGrowth = $currentTTMRevenue / $priorTTMRevenue - 1d
$ttm.OperatingMargin = $currentTTMGAAPOperatingIncome / $currentTTMRevenue
[pscustomobject]$ttm | Format-List
