# Research-stage industry and operating metrics
# Units: USD millions unless stated. Census inputs are USD thousands.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
$census2023EmployerSalesThousands = [decimal]29710890
$census2024EmployerSalesThousands = [decimal]33083259
$fy2025Revenue = [decimal]7291
$fy2025StoreRevenue = [decimal]5582
$fy2025DirectRevenue = [decimal]1395
$fy2025InternationalRevenue = [decimal]314
$ttmRevenue = [decimal]7193
$ttmOperatingIncome = [decimal]1154
$ttmCompanyAdjustedOperatingIncome = [decimal]1111
$ttmEconomicAdjustedOperatingIncome = [decimal]1031
$fy2025OperatingIncome = [decimal]1126
$fy2024Revenue = [decimal]7307
$fy2024OperatingIncome = [decimal]1266
$fy2023Revenue = [decimal]7429
$fy2023OperatingIncome = [decimal]1285

# ---------- Known arithmetic check ----------
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Known decimal check: 10 / 4 = $known"

# ---------- Results ----------
$industryGrowthPct = (($census2024EmployerSalesThousands / $census2023EmployerSalesThousands) - [decimal]1) * [decimal]100
Write-Output ("Census cosmetics/beauty/perfume store employer-sales growth, 2023 to 2024: {0:N1}%" -f $industryGrowthPct)

$storeMix = $fy2025StoreRevenue / $fy2025Revenue * [decimal]100
$directMix = $fy2025DirectRevenue / $fy2025Revenue * [decimal]100
$internationalMix = $fy2025InternationalRevenue / $fy2025Revenue * [decimal]100
Write-Output ("FY2025 channel mix: stores={0:N1}%; direct={1:N1}%; international={2:N1}%" -f $storeMix, $directMix, $internationalMix)

$ttmMargin = $ttmOperatingIncome / $ttmRevenue * [decimal]100
$ttmCompanyAdjustedMargin = $ttmCompanyAdjustedOperatingIncome / $ttmRevenue * [decimal]100
$ttmEconomicAdjustedMargin = $ttmEconomicAdjustedOperatingIncome / $ttmRevenue * [decimal]100
$fy2025Margin = $fy2025OperatingIncome / $fy2025Revenue * [decimal]100
$fy2024Margin = $fy2024OperatingIncome / $fy2024Revenue * [decimal]100
$fy2023Margin = $fy2023OperatingIncome / $fy2023Revenue * [decimal]100
Write-Output ("Operating margins: TTM GAAP={0:N1}%; TTM company-adjusted={1:N1}%; TTM further IEEPA-adjusted={2:N1}%; FY2025={3:N1}%; FY2024={4:N1}%; FY2023={5:N1}%" -f
    $ttmMargin, $ttmCompanyAdjustedMargin, $ttmEconomicAdjustedMargin, $fy2025Margin, $fy2024Margin, $fy2023Margin)
