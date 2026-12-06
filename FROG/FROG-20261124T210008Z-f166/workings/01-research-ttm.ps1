# JFrog research-stage financial bridge. All currency inputs are USD millions
# except per-share data and share counts, which are millions of shares.

$fy25 = @{
    Revenue = [decimal]531.840; OperatingIncome = [decimal]-91.853; NetIncome = [decimal]-71.819
    DA = [decimal]24.503; Capex = [decimal]3.460; SBC = [decimal]156.657; CFO = [decimal]145.729
    AR = [decimal]-29.328; Prepaids = [decimal]-5.491; AP = [decimal]3.618
    Accrued = [decimal]20.775; DeferredRevenue = [decimal]67.757
    DeferredContractCostIncrease = [decimal]15.069; DeferredContractCostAmortization = [decimal]19.900
    AcquisitionCash = [decimal]0; AcquisitionCosts = [decimal]6.338
    AcquiredIntangibleAmortization = [decimal]20.918
}
$fy24 = @{
    Revenue = [decimal]428.488; OperatingIncome = [decimal]-91.098; NetIncome = [decimal]-69.236
    DA = [decimal]21.460; Capex = [decimal]3.143; SBC = [decimal]131.106; CFO = [decimal]110.924
    AR = [decimal]-13.512; Prepaids = [decimal]-7.821; AP = [decimal]-7.317
    Accrued = [decimal]13.839; DeferredRevenue = [decimal]60.131
    DeferredContractCostIncrease = [decimal]12.084; DeferredContractCostAmortization = [decimal]14.400
    AcquisitionCash = [decimal]156.714; AcquisitionCosts = [decimal]5.758
    AcquiredIntangibleAmortization = [decimal]17.578
}
$fy23 = @{
    Revenue = [decimal]349.886; OperatingIncome = [decimal]-75.548; NetIncome = [decimal]-61.256
    DA = [decimal]15.303; Capex = [decimal]1.982; SBC = [decimal]95.171; CFO = [decimal]74.155
    AR = [decimal]-14.109; Prepaids = [decimal]2.162; AP = [decimal]1.705
    Accrued = [decimal]10.681; DeferredRevenue = [decimal]38.390
    DeferredContractCostIncrease = [decimal]7.807; DeferredContractCostAmortization = [decimal]10.200
    AcquisitionCash = [decimal]0; AcquisitionCosts = [decimal]7.607
    AcquiredIntangibleAmortization = [decimal]11.776
}
$ytd26 = @{
    Revenue = [decimal]496.919; OperatingIncome = [decimal]-28.029; NetIncome = [decimal]-5.879
    DA = [decimal]15.142; Capex = [decimal]7.200; SBC = [decimal]120.997; CFO = [decimal]164.726
    AR = [decimal]-16.994; Prepaids = [decimal]-14.317; AP = [decimal]1.315
    Accrued = [decimal]9.934; DeferredRevenue = [decimal]80.622
    DeferredContractCostIncrease = [decimal]24.260; DeferredContractCostAmortization = [decimal]20.000
    AcquisitionCash = [decimal]0; AcquisitionCosts = [decimal]4.530
    AcquiredIntangibleAmortization = [decimal]12.367; AcquisitionRelatedTaxCredit = [decimal]3.612
}
$ytd25 = @{
    Revenue = [decimal]386.534; OperatingIncome = [decimal]-70.531; NetIncome = [decimal]-56.609
    DA = [decimal]18.931; Capex = [decimal]2.620; SBC = [decimal]115.714; CFO = [decimal]95.034
    AR = [decimal]-13.922; Prepaids = [decimal]-2.973; AP = [decimal]6.712
    Accrued = [decimal]4.301; DeferredRevenue = [decimal]34.533
    DeferredContractCostIncrease = [decimal]6.661; DeferredContractCostAmortization = [decimal]14.200
    AcquisitionCash = [decimal]0; AcquisitionCosts = [decimal]4.887
    AcquiredIntangibleAmortization = [decimal]16.245; AcquisitionRelatedTaxCredit = [decimal]0
}

$shares = @{
    Outstanding20261030 = [decimal]124.622515; Options20260930 = [decimal]0.761775
    RSUs20260930 = [decimal]8.050150; AcquisitionShares = [decimal]0.251452
    ESPPPurchaseRights = [decimal]0.043324; Q3DilutedWeightedAverage = [decimal]129.461337
}
$operatingMetrics = @{
    FY25Customers = [decimal]6600; YTD26GrowthFromExistingCustomers = [decimal]96.300
}

function Get-TTM([decimal]$annual, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $annual + $currentYtd - $priorYtd
}
function Get-CoreWorkingCapitalInvestment($period) {
    # Cash-flow statement signs are retained. Negative output is a source/release of cash.
    $cashSource = $period.AR + $period.Prepaids + $period.AP + $period.Accrued + $period.DeferredRevenue
    return -$cashSource
}
function Get-GrossDeferredContractCostAdditions($period) {
    return $period.DeferredContractCostIncrease + $period.DeferredContractCostAmortization
}

# Small known calculation check before using the same TTM bridge throughout.
$known = Get-TTM ([decimal]100) ([decimal]40) ([decimal]30)
if ($known -ne [decimal]110) { throw "Known TTM bridge failed: $known" }
Write-Output "Known TTM bridge check: PASS (100 + 40 - 30 = $known)"

$metricKeys = @('Revenue','OperatingIncome','NetIncome','DA','Capex','SBC','CFO','AcquisitionCash')
$ttm = @{}
foreach ($key in $metricKeys) {
    $ttm[$key] = Get-TTM $fy25[$key] $ytd26[$key] $ytd25[$key]
}
$ttm.CoreWorkingCapitalInvestment = Get-TTM `
    (Get-CoreWorkingCapitalInvestment $fy25) `
    (Get-CoreWorkingCapitalInvestment $ytd26) `
    (Get-CoreWorkingCapitalInvestment $ytd25)
$ttm.GrossDeferredContractCostAdditions = Get-TTM `
    (Get-GrossDeferredContractCostAdditions $fy25) `
    (Get-GrossDeferredContractCostAdditions $ytd26) `
    (Get-GrossDeferredContractCostAdditions $ytd25)
$ttm.AcquisitionCosts = Get-TTM $fy25.AcquisitionCosts $ytd26.AcquisitionCosts $ytd25.AcquisitionCosts
$ttm.AcquiredIntangibleAmortization = Get-TTM `
    $fy25.AcquiredIntangibleAmortization $ytd26.AcquiredIntangibleAmortization $ytd25.AcquiredIntangibleAmortization
$ttm.AcquisitionRelatedTaxCredit = Get-TTM `
    ([decimal]0) $ytd26.AcquisitionRelatedTaxCredit $ytd25.AcquisitionRelatedTaxCredit
$ttm.FCF = $ttm.CFO - $ttm.Capex
$ttm.CompanyAdjustedOperatingIncome = $ttm.OperatingIncome + $ttm.SBC + $ttm.AcquisitionCosts + `
    $ttm.AcquiredIntangibleAmortization - $ttm.AcquisitionRelatedTaxCredit
$ttm.GrossMargin = ([decimal]503.785 / $ttm.Revenue) * [decimal]100
$ttm.SBCPercentRevenue = ($ttm.SBC / $ttm.Revenue) * [decimal]100

Write-Output "TTM through 2026-09-30 (USD millions)"
foreach ($key in @('Revenue','OperatingIncome','NetIncome','DA','Capex','SBC','CFO','FCF','CoreWorkingCapitalInvestment',
        'GrossDeferredContractCostAdditions','AcquisitionCash','AcquisitionCosts','AcquiredIntangibleAmortization',
        'AcquisitionRelatedTaxCredit','CompanyAdjustedOperatingIncome')) {
    Write-Output ("{0}: {1:N3}" -f $key, $ttm[$key])
}
Write-Output ("Gross margin: {0:N2}%" -f $ttm.GrossMargin)
Write-Output ("SBC / revenue: {0:N2}%" -f $ttm.SBCPercentRevenue)
$fy25RevenuePerCustomerThousands = ($fy25.Revenue * [decimal]1000) / $operatingMetrics.FY25Customers
$ytd26RevenueGrowth = $ytd26.Revenue - $ytd25.Revenue
$existingCustomerGrowthShare = ($operatingMetrics.YTD26GrowthFromExistingCustomers / $ytd26RevenueGrowth) * [decimal]100
Write-Output ("FY2025 revenue / year-end customer count: USD {0:N1} thousand (coarse, not unit economics)" -f $fy25RevenuePerCustomerThousands)
Write-Output ("YTD 2026 revenue-growth share from existing customers: {0:N2}%" -f $existingCustomerGrowthShare)

Write-Output "Annual core working-capital investment (negative = cash source)"
Write-Output ("FY2025: {0:N3}" -f (Get-CoreWorkingCapitalInvestment $fy25))
Write-Output ("FY2024: {0:N3}" -f (Get-CoreWorkingCapitalInvestment $fy24))
Write-Output ("FY2023: {0:N3}" -f (Get-CoreWorkingCapitalInvestment $fy23))
Write-Output "Annual gross capitalized deferred contract-cost additions"
Write-Output ("FY2025: {0:N3}" -f (Get-GrossDeferredContractCostAdditions $fy25))
Write-Output ("FY2024: {0:N3}" -f (Get-GrossDeferredContractCostAdditions $fy24))
Write-Output ("FY2023: {0:N3}" -f (Get-GrossDeferredContractCostAdditions $fy23))

$fullyDilutedUpperBound = $shares.Outstanding20261030 + $shares.Options20260930 + $shares.RSUs20260930 + `
    $shares.AcquisitionShares + $shares.ESPPPurchaseRights
$incrementalAwards = $fullyDilutedUpperBound - $shares.Outstanding20261030
$upperBoundDilutionPercent = ($incrementalAwards / $shares.Outstanding20261030) * [decimal]100
Write-Output "Share-count reference (millions)"
Write-Output ("Basic shares outstanding at 2026-10-30: {0:N6}" -f $shares.Outstanding20261030)
Write-Output ("Q3 diluted weighted-average shares: {0:N6}" -f $shares.Q3DilutedWeightedAverage)
Write-Output ("Award-inclusive upper bound before treasury method: {0:N6}" -f $fullyDilutedUpperBound)
Write-Output ("Upper-bound incremental dilution: {0:N2}%" -f $upperBoundDilutionPercent)
