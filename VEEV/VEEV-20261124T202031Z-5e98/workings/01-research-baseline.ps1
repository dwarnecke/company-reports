# Veeva research-stage baseline calculations.
# Monetary inputs are USD thousands unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Audited FY2026 Form 10-K inputs (years ended January 31).
$fy = @{
    Revenue = @([decimal]3195311, [decimal]2746619, [decimal]2363673)
    OperatingIncome = @([decimal]916369, [decimal]691435, [decimal]429334)
    NetIncome = @([decimal]908906, [decimal]714138, [decimal]525705)
    DepreciationAndAmortization = @([decimal]37972, [decimal]39383, [decimal]32628)
    CapitalExpenditures = @([decimal]29131, [decimal]20519, [decimal]26196) # Cash-flow line "long-term assets"
    StockBasedCompensation = @([decimal]472703, [decimal]437350, [decimal]393733)
    DeferredCommissionAdditions = @([decimal]20001, [decimal]17995, [decimal]10268)
    OperatingCashFlow = @([decimal]1415225, [decimal]1090051, [decimal]911339)
    AcquisitionsNetCash = @([decimal]0, [decimal]0, [decimal]0)
}

# Six months ended July 31, 2026 and July 31, 2025 from the FY2027 Q2 Form 10-Q.
$h1Current = @{
    Revenue = [decimal]1810911
    OperatingIncome = [decimal]548130
    NetIncome = [decimal]534365
    DepreciationAndAmortization = [decimal]22458
    CapitalExpenditures = [decimal]9773
    StockBasedCompensation = [decimal]256062
    DeferredCommissionAdditions = [decimal]7679
    OperatingCashFlow = [decimal]1365825
    AcquisitionsNetCash = [decimal]81833
}
$h1Prior = @{
    Revenue = [decimal]1548124
    OperatingIncome = [decimal]429640
    NetIncome = [decimal]428499
    DepreciationAndAmortization = [decimal]19948
    CapitalExpenditures = [decimal]12213
    StockBasedCompensation = [decimal]234176
    DeferredCommissionAdditions = [decimal]7721
    OperatingCashFlow = [decimal]1115591
    AcquisitionsNetCash = [decimal]0
}

# Cash-flow effects of operating working-capital accounts. Positive means cash source.
# Definition excludes deferred commissions, leases, and other long-term liabilities.
$wcFy = @(
    @([decimal]-244704, [decimal]-9848, [decimal]-33825, [decimal]6080, [decimal]2982, [decimal]-2326, [decimal]213056),
    @([decimal]-164572, [decimal]-4396, [decimal]-17453, [decimal]-1961, [decimal]-1414, [decimal]-2838, [decimal]227838),
    @([decimal]-149810, [decimal]45809, [decimal]414, [decimal]-10230, [decimal]-4249, [decimal]6916, [decimal]188164)
)
$wcH1Current = @([decimal]768314, [decimal]-18361, [decimal]-21394, [decimal]-652, [decimal]-1578, [decimal]-3945, [decimal]-200001)
$wcH1Prior = @([decimal]593032, [decimal]-9587, [decimal]-21232, [decimal]3361, [decimal]23763, [decimal]-5362, [decimal]-180888)

# Dilution inputs: latest filing data plus valuation-date intraday market price.
$basicSharesLatest = [decimal]161908850 # August 25, 2026 cover-page count
$optionsOutstanding = [decimal]14922449 # July 31, 2026
$optionWeightedAverageExercisePrice = [decimal]181.57
$unreleasedRsus = [decimal]3771874
$valuationDateSharePrice = [decimal]274.86 # November 24, 2026 intraday; judgmental snapshot

# Product-area revenue and customer-count inputs.
$commercialFy = @(
    [decimal](1257568 + 189307),
    [decimal](1104888 + 185302),
    [decimal](995803 + 185981)
)
$researchAndQualityFy = @(
    [decimal](1426626 + 321810),
    [decimal](1179771 + 276658),
    [decimal](905790 + 276099)
)
$commercialH1Current = [decimal](685255 + 117315)
$commercialH1Prior = [decimal](612934 + 94270)
$researchAndQualityH1Current = [decimal](811684 + 196657)
$researchAndQualityH1Prior = [decimal](681017 + 159903)
$endingCustomers = @([decimal]1552, [decimal]1477, [decimal]1432)
$subscriptionRevenueFy = @([decimal]2684194, [decimal]2284659, [decimal]1901593)

# Latest balance-sheet inputs (July 31, 2026), USD thousands.
$cashAndCashEquivalentsLatest = [decimal]1812012
$shortTermInvestmentsLatest = [decimal]5430935
$operatingLeaseLiabilitiesLatest = [decimal](14635 + 137060)

# Discrete litigation-success fee recorded in the TTM and FY2026 periods.
$iqviaSuccessFee = [decimal]30627

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentInterim, [decimal]$PriorInterim) {
    return $FiscalYear + $CurrentInterim - $PriorInterim
}

if (([decimal]1.2 + [decimal]2.3) -ne [decimal]3.5) {
    throw 'Decimal arithmetic self-check failed.'
}

$labels = @('Revenue','OperatingIncome','NetIncome','DepreciationAndAmortization','CapitalExpenditures','StockBasedCompensation','DeferredCommissionAdditions','OperatingCashFlow','AcquisitionsNetCash')
$ttm = @{}
foreach ($label in $labels) {
    $ttm[$label] = Ttm $fy[$label][0] $h1Current[$label] $h1Prior[$label]
}

$wcInvestmentFy = @()
foreach ($period in $wcFy) { $wcInvestmentFy += -(Sum-Decimal $period) }
$wcTtmCashEffect = (Sum-Decimal $wcFy[0]) + (Sum-Decimal $wcH1Current) - (Sum-Decimal $wcH1Prior)
$ttm['WorkingCapitalInvestment'] = -$wcTtmCashEffect

$incrementalOptions = $optionsOutstanding * ([decimal]1 - ($optionWeightedAverageExercisePrice / $valuationDateSharePrice))
$estimatedDilutedShares = $basicSharesLatest + $incrementalOptions + $unreleasedRsus

"Known decimal check: 1.2 + 2.3 = $([decimal]1.2 + [decimal]2.3)"
"All money below is USD millions."
""
"Line`tTTM`tFY2026`tFY2025`tFY2024"
foreach ($label in $labels) {
    $ttmValue = $ttm[$label] / [decimal]1000
    $fy0 = $fy[$label][0] / [decimal]1000
    $fy1 = $fy[$label][1] / [decimal]1000
    $fy2 = $fy[$label][2] / [decimal]1000
    "{0}`t{1:N3}`t{2:N3}`t{3:N3}`t{4:N3}" -f $label,$ttmValue,$fy0,$fy1,$fy2
}
"WorkingCapitalInvestment`t{0:N3}`t{1:N3}`t{2:N3}`t{3:N3}" -f ($ttm.WorkingCapitalInvestment/[decimal]1000),($wcInvestmentFy[0]/[decimal]1000),($wcInvestmentFy[1]/[decimal]1000),($wcInvestmentFy[2]/[decimal]1000)
"FreeCashFlowBeforeAcquisitions`t{0:N3}`t{1:N3}`t{2:N3}`t{3:N3}" -f (($ttm.OperatingCashFlow-$ttm.CapitalExpenditures)/[decimal]1000),(($fy.OperatingCashFlow[0]-$fy.CapitalExpenditures[0])/[decimal]1000),(($fy.OperatingCashFlow[1]-$fy.CapitalExpenditures[1])/[decimal]1000),(($fy.OperatingCashFlow[2]-$fy.CapitalExpenditures[2])/[decimal]1000)
""
"Dilution estimate at valuation-date price:"
"Basic shares (latest disclosed): {0:N3}m" -f ($basicSharesLatest/[decimal]1000000)
"Incremental option shares (treasury-stock method): {0:N3}m" -f ($incrementalOptions/[decimal]1000000)
"Unreleased RSUs: {0:N3}m" -f ($unreleasedRsus/[decimal]1000000)
"Estimated current diluted shares: {0:N3}m" -f ($estimatedDilutedShares/[decimal]1000000)
""
"Derived margins and growth:"
"TTM GAAP operating margin: {0:N1}%" -f (($ttm.OperatingIncome/$ttm.Revenue)*[decimal]100)
for ($i = 0; $i -lt 3; $i++) {
    "FY{0} GAAP operating margin: {1:N1}%; SBC/revenue: {2:N1}%" -f (2026-$i),(($fy.OperatingIncome[$i]/$fy.Revenue[$i])*[decimal]100),(($fy.StockBasedCompensation[$i]/$fy.Revenue[$i])*[decimal]100)
}
"FY2026 Commercial revenue growth: {0:N1}%" -f ((($commercialFy[0]/$commercialFy[1])-[decimal]1)*[decimal]100)
"FY2026 R&D and Quality revenue growth: {0:N1}%" -f ((($researchAndQualityFy[0]/$researchAndQualityFy[1])-[decimal]1)*[decimal]100)
"FY2026 consolidated revenue growth: {0:N1}%" -f ((($fy.Revenue[0]/$fy.Revenue[1])-[decimal]1)*[decimal]100)
"FY2026 ending-customer growth: {0:N1}%" -f ((($endingCustomers[0]/$endingCustomers[1])-[decimal]1)*[decimal]100)
"FY2026 crude revenue-per-ending-customer growth: {0:N1}%" -f (((($fy.Revenue[0]/$endingCustomers[0])/($fy.Revenue[1]/$endingCustomers[1]))-[decimal]1)*[decimal]100)
"TTM SBC/revenue: {0:N1}%" -f (($ttm.StockBasedCompensation/$ttm.Revenue)*[decimal]100)
"TTM operating income excluding the IQVIA success fee: {0:N3}m; margin: {1:N1}%" -f (($ttm.OperatingIncome+$iqviaSuccessFee)/[decimal]1000),((($ttm.OperatingIncome+$iqviaSuccessFee)/$ttm.Revenue)*[decimal]100)
"FY2026 operating income excluding the IQVIA success fee: {0:N3}m; margin: {1:N1}%" -f (($fy.OperatingIncome[0]+$iqviaSuccessFee)/[decimal]1000),((($fy.OperatingIncome[0]+$iqviaSuccessFee)/$fy.Revenue[0])*[decimal]100)
""
"Latest liquidity:"
"Cash plus short-term investments: {0:N3}m" -f (($cashAndCashEquivalentsLatest+$shortTermInvestmentsLatest)/[decimal]1000)
"Operating lease liabilities: {0:N3}m" -f ($operatingLeaseLiabilitiesLatest/[decimal]1000)
'Cash and short-term investments per latest basic share: ${0:N2}' -f (($cashAndCashEquivalentsLatest+$shortTermInvestmentsLatest)/$basicSharesLatest*[decimal]1000)
""
"Product-area revenue (USD millions; operating profit is not allocated):"
"Commercial Solutions TTM/FY26/FY25/FY24: {0:N3} / {1:N3} / {2:N3} / {3:N3}" -f ((Ttm $commercialFy[0] $commercialH1Current $commercialH1Prior)/[decimal]1000),($commercialFy[0]/[decimal]1000),($commercialFy[1]/[decimal]1000),($commercialFy[2]/[decimal]1000)
"R&D and Quality Solutions TTM/FY26/FY25/FY24: {0:N3} / {1:N3} / {2:N3} / {3:N3}" -f ((Ttm $researchAndQualityFy[0] $researchAndQualityH1Current $researchAndQualityH1Prior)/[decimal]1000),($researchAndQualityFy[0]/[decimal]1000),($researchAndQualityFy[1]/[decimal]1000),($researchAndQualityFy[2]/[decimal]1000)
""
"Crude unit economics (year revenue divided by ending customer count; USD millions):"
for ($i = 0; $i -lt 3; $i++) {
    "FY{0}: revenue/customer {1:N3}; subscription revenue/customer {2:N3}" -f (2026-$i),($fy.Revenue[$i]/$endingCustomers[$i]/[decimal]1000),($subscriptionRevenueFy[$i]/$endingCustomers[$i]/[decimal]1000)
}
