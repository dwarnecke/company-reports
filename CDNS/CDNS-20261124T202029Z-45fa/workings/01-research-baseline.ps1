# Cadence Design Systems (CDNS) research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.
# Sources: FY2025 Form 10-K and Q3 2026 Form 10-Q, as cited in the research document.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Ttm([decimal]$fy2025, [decimal]$nineMonths2026, [decimal]$nineMonths2025) {
    return $fy2025 + $nineMonths2026 - $nineMonths2025
}

function Sum-Decimal([decimal[]]$values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += $value }
    return $total
}

# Sanity check: 100 + 30 - 20 must equal 110 using decimal arithmetic.
[decimal]$known = Ttm 100 30 20
if ($known -ne [decimal]110) { throw "TTM sanity check failed: $known" }

# Income-statement and cash-flow inputs.
$inputs = [ordered]@{
    Revenue =               @([decimal]5296.759, [decimal]4691.982, [decimal]3856.645)
    OperatingIncome =       @([decimal]1492.042, [decimal]1310.360, [decimal]1028.707)
    NetIncome =             @([decimal]1108.888, [decimal]992.483,  [decimal]720.752)
    DepreciationAmort =     @([decimal]227.828,  [decimal]320.159,  [decimal]163.269)
    Capex =                 @([decimal]141.871,  [decimal]163.254,  [decimal]100.830)
    StockCompensation =     @([decimal]455.175,  [decimal]429.836,  [decimal]342.011)
    BusinessCombinations =  @([decimal]429.538,  [decimal]2143.429, [decimal]250.695)
    PurchasedIntangibles =  @([decimal]0,        [decimal]6.975,    [decimal]0)
    ResearchDevelopment =   @([decimal]1768.772, [decimal]1577.251, [decimal]1304.190)
    Restructuring =         @([decimal]29.194,   [decimal]41.802,   [decimal]27.332)
    ProductRevenue =        @([decimal]4821.589, [decimal]4266.901, [decimal]3489.063)
    ProductCost =           @([decimal]518.673,  [decimal]502.362,  [decimal]374.672)
    ServicesRevenue =       @([decimal]475.170,  [decimal]425.081,  [decimal]367.582)
    ServicesCost =          @([decimal]203.576,  [decimal]187.123,  [decimal]158.823)
    OperatingCashFlow =     @([decimal]1728.781, [decimal]1414.436, [decimal]1175.286)
    InvestmentDivestGain =  @([decimal]69.089,   [decimal]88.611,   [decimal]22.135)
}

# Cash-flow effects of changes in operating assets and liabilities.
# A negative aggregate is a cash use; "investment" is reported as its inverse.
$wc2025 = @(
    [decimal]-274.894, # receivables
    [decimal]-91.029,  # inventories
    [decimal]43.382,   # prepaid expenses and other
    [decimal]-18.569,  # other assets
    [decimal]184.897,  # accounts payable and accrued liabilities
    [decimal]69.411,   # deferred revenue
    [decimal]13.551    # other long-term liabilities
)
$wc9m2026 = @(
    [decimal]-84.285,
    [decimal]-172.927,
    [decimal]39.812,
    [decimal]-38.982,
    [decimal]-263.024,
    [decimal]148.835,
    [decimal]7.295
)
$wc9m2025 = @(
    [decimal]-90.666,
    [decimal]-60.858,
    [decimal]-14.834,
    [decimal]5.811,
    [decimal]-23.237,
    [decimal]44.456,
    [decimal]14.546
)

$results = [ordered]@{}
foreach ($name in $inputs.Keys) {
    $series = $inputs[$name]
    $results[$name] = Ttm $series[0] $series[1] $series[2]
}

[decimal]$wcEffect2025 = Sum-Decimal $wc2025
[decimal]$wcEffect9m2026 = Sum-Decimal $wc9m2026
[decimal]$wcEffect9m2025 = Sum-Decimal $wc9m2025
[decimal]$wcEffectTtm = Ttm $wcEffect2025 $wcEffect9m2026 $wcEffect9m2025
[decimal]$wcInvestmentTtm = -$wcEffectTtm
[decimal]$wcInvestment2025 = -$wcEffect2025
[decimal]$wcInvestment2024 = -([decimal]-180.287 - [decimal]82.771 - [decimal]81.529 + [decimal]11.866 + [decimal]33.676 + [decimal]66.478 + [decimal]23.592)
[decimal]$wcInvestment2023 = -([decimal]-11.748 - [decimal]65.895 + [decimal]39.015 - [decimal]45.784 + [decimal]5.415 - [decimal]21.583 + [decimal]1.802)

# Product-category revenues are estimates derived from company-reported whole percentages.
[decimal]$fy2025Revenue = 5296.759
[decimal]$fy2024Revenue = 4641.264
$categoryRevenue = [ordered]@{
    CoreEDA2025 = $fy2025Revenue * [decimal]0.70
    CoreEDA2024 = $fy2024Revenue * [decimal]0.71
    IP2025 = $fy2025Revenue * [decimal]0.14
    IP2024 = $fy2024Revenue * [decimal]0.13
    SDA2025 = $fy2025Revenue * [decimal]0.16
    SDA2024 = $fy2024Revenue * [decimal]0.16
}

# Latest four reported EDMD quarters (Q3 2025 through Q2 2026), USD billions.
[decimal]$edmdLatestFourQuarters = [decimal]5.5664 + [decimal]5.4663 + [decimal]5.7478 + [decimal]5.7108

[decimal]$productGrossMarginTtm = ($results.ProductRevenue - $results.ProductCost) / $results.ProductRevenue
[decimal]$servicesGrossMarginTtm = ($results.ServicesRevenue - $results.ServicesCost) / $results.ServicesRevenue
[decimal]$operatingMarginTtm = $results.OperatingIncome / $results.Revenue
[decimal]$freeCashFlowTtm = $results.OperatingCashFlow - $results.Capex

Write-Output "SanityCheck_TTM=$known"
Write-Output "TTM through 2026-09-30 (USD millions):"
foreach ($name in $results.Keys) {
    Write-Output ("{0}={1:N3}" -f $name, $results[$name])
}
Write-Output ("WorkingCapitalCashEffect_TTM={0:N3}" -f $wcEffectTtm)
Write-Output ("WorkingCapitalInvestment_TTM={0:N3}" -f $wcInvestmentTtm)
Write-Output ("WorkingCapitalInvestment_FY2025={0:N3}" -f $wcInvestment2025)
Write-Output ("WorkingCapitalInvestment_FY2024={0:N3}" -f $wcInvestment2024)
Write-Output ("WorkingCapitalInvestment_FY2023={0:N3}" -f $wcInvestment2023)
Write-Output "Derived category revenue (USD millions; approximate because reported mix is rounded):"
foreach ($name in $categoryRevenue.Keys) {
    Write-Output ("{0}={1:N3}" -f $name, $categoryRevenue[$name])
}
Write-Output ("EDMD_latest_four_reported_quarters_USD_bn={0:N4}" -f $edmdLatestFourQuarters)
Write-Output ("TTM_product_and_maintenance_gross_margin={0:P2}" -f $productGrossMarginTtm)
Write-Output ("TTM_services_gross_margin={0:P2}" -f $servicesGrossMarginTtm)
Write-Output ("TTM_operating_margin={0:P2}" -f $operatingMarginTtm)
Write-Output ("TTM_free_cash_flow_before_acquisitions={0:N3}" -f $freeCashFlowTtm)
