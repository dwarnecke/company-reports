$ErrorActionPreference = 'Stop'

# FY2025 424B4 F-7/F-9; comparative nine months from September 2026 10-Q pp. 4/6.
$history = [ordered]@{
    Revenue = [decimal[]]@(30.931, 22.285, 23.908)
    EBIT = [decimal[]]@(-199.295, -764.992, -133.841)
    NetIncome = [decimal[]]@(-192.561, -850.964, -139.442)
    DA = [decimal[]]@(29.775, 27.868, 22.442)
    Capex = [decimal[]]@(65.077, 64.705, 61.021)
    SBC = [decimal[]]@(0, 484.699, 0)
    CFO = [decimal[]]@(-160.273, -229.912, -96.859)
    WarrantLoss = [decimal[]]@(2.900, 111.815, 9.900)
    LicensePayments = [decimal[]]@(10, 0, 0)
}
$workingCashEffects = @(
    [decimal[]]@(-.258, -.098, -6.762, -5.431, 1.155, 11.746),
    [decimal[]]@(1.804, .224, -20.836, 4.864, -1.126, 12.481),
    [decimal[]]@(1.769, .424, -1.064, 5.718, .076, 7.052)
)
$otherOperatingCashEffects = [decimal[]]@(5.197, -12.023, 5.340)
$shares = [decimal[]]@(45555575, 220260482, -2369528, 189452, 5584728, 122791)
$q2 = @{ CFO = [decimal]-129.085; Capex = [decimal]39.177; DA = [decimal]18.460
    Financing = [decimal]1513.256; Withholding = [decimal]91.984 }
$q3ytd = @{ Financing = [decimal]1468.336; Withholding = [decimal]130.780; Cash = [decimal]1936.114 }
$ipoSbc = [decimal]431.651

$discount = [decimal]1
foreach ($year in 1..2) { $discount *= [decimal]1.25 }
if ([decimal]100 / $discount -ne [decimal]64) { throw 'Discount control failed.' }

$ttm = @{}
foreach ($item in $history.Keys) {
    $input = $history[$item]
    $ttm[$item] = $input[0] + $input[1] - $input[2]
    Write-Output ("TTM {0} = {1}" -f $item, $ttm[$item])
}
$wc = [decimal[]]@(0, 0, 0)
foreach ($period in 0..2) {
    foreach ($item in $workingCashEffects[$period]) { $wc[$period] -= $item }
}
$workingInvestment = $wc[0] + $wc[1] - $wc[2]
$broadInvestment = $workingInvestment - $otherOperatingCashEffects[0] - $otherOperatingCashEffects[1] + $otherOperatingCashEffects[2]
Write-Output "TTM working capital investment narrow $workingInvestment and broad $broadInvestment."
Write-Output "TTM cash after operations, capex and license $($ttm.CFO - $ttm.Capex - $ttm.LicensePayments)."
Write-Output "TTM underlying EBIT $($ttm.EBIT + $ipoSbc); net income pre-tax normalizations $($ttm.NetIncome + $ipoSbc + $ttm.WarrantLoss)."
$diluted = [decimal]0
foreach ($item in $shares) { $diluted += $item }
Write-Output "Gross economic share denominator $diluted."
$cfoQ3 = $history.CFO[1] - $q2.CFO
$capexQ3 = $history.Capex[1] - $q2.Capex
$daQ3 = $history.DA[1] - $q2.DA
$financingQ3 = $q3ytd.Financing - $q2.Financing
$withholdingQ3 = $q3ytd.Withholding - $q2.Withholding
Write-Output "Q3 CFO/capex/D&A/net financing/withholding $cfoQ3 / $capexQ3 / $daQ3 / $financingQ3 / $withholdingQ3."
Write-Output "December cash $($q3ytd.Cash + [decimal]2 * ($cfoQ3 - $capexQ3) / [decimal]3)."

$companyGrossTaxAsset = [decimal]55.676
$companyLossTaxAsset = [decimal]54.546
Write-Output "Gross tax assets $companyGrossTaxAsset; component from losses $companyLossTaxAsset."
