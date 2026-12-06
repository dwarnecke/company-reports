$ErrorActionPreference = 'Stop'

# USD millions. Full years are from the 2025 Form 10-K, Item 8.
# Interim columns are the nine months ended September 30, from the 2026 Form 10-Q, Item 1.
# Order is FY2025, FY2024, FY2023, 9M2026, 9M2025. Cash outlays are positive.
$source = [ordered]@{
    Revenue               = [decimal[]]@(3134.459, 2856.128, 2528.920, 2609.8, 2311.9)
    OperatingIncome       = [decimal[]]@(1713.567, 1528.518, 1384.609, 1446.5, 1249.9)
    NetIncome             = [decimal[]]@(1202.305, 1109.128, 1148.592, 1099.0, 917.6)
    IntangibleAmortization = [decimal[]]@(169.480, 164.037, 114.429, 130.9, 128.6)
    AcquiredIntangibleAmortization = [decimal[]]@(90.606, 103.041, 72.303, 61.5, 70.8)
    InternallyDevelopedSoftwareAmortization = [decimal[]]@(78.874, 60.996, 42.126, 69.4, 57.8)
    DepreciationAndAmortizationOfProperty = [decimal[]]@(23.405, 16.978, 21.009, 18.6, 15.9)
    RightOfUseAmortization = [decimal[]]@(25.685, 25.260, 23.781, 22.0, 18.5)
    StockBasedCompensation = [decimal[]]@(111.343, 95.204, 71.653, 100.6, 85.8)
    PropertyCapex         = [decimal[]]@(39.319, 33.762, 22.757, 27.2, 26.9)
    CapitalizedSoftware   = [decimal[]]@(90.542, 81.356, 68.094, 96.7, 66.7)
    ExpensedResearchAndDevelopment = [decimal[]]@(177.596, 158.653, 132.121, 143.2, 136.5)
    AcquisitionCash       = [decimal[]]@(0, 27.467, 727.342, 174.7, 0)
    DeferredAcquisitionCash = [decimal[]]@(12.145, 2.006, 0, 10.9, 12.1)
    AccountsReceivable    = [decimal[]]@(-164.236, 10.226, -149.529, 126.8, 79.3)
    PrepaidAndOtherAssets = [decimal[]]@(-7.591, -9.622, 1.564, -12.1, -1.0)
    AccountsPayable       = [decimal[]]@(0.559, 4.963, -6.044, -9.5, 1.1)
    AccruedCompensation   = [decimal[]]@(20.612, 6.445, 23.218, -23.5, -28.5)
    OtherAccruedLiabilities = [decimal[]]@(61.599, 9.589, 3.536, -14.0, 27.3)
    DeferredRevenue       = [decimal[]]@(96.426, 46.060, 171.968, -200.4, -162.3)
    CashFromOperations    = [decimal[]]@(1588.446, 1501.627, 1236.029, 1113.7, 1087.3)
    CashIncomeTaxes       = [decimal[]]@(222.268, 201.028, 240.479, 242.7, 156.2)
    InterestExpense       = [decimal[]]@(209.889, 185.500, 186.679, 214.9, 146.3)
    PretaxIncome          = [decimal[]]@(1494.256, 1356.168, 1369.061, 1234.4, 1105.4)
    IncomeTaxProvision    = [decimal[]]@(291.951, 247.040, 220.469, 135.4, 187.8)
    AcquisitionIntegrationAndTransactionExpense = [decimal[]]@(0, 6.951, 2.427, 2.0, 0)
    PropertySubleaseImpairment = [decimal[]]@(0, 0, 0.477, 0, 0)
    CashShareRepurchases = [decimal[]]@(2484.305, 885.266, 504.188, 1135.8, 1577.5)
    CashDividends = [decimal[]]@(556.521, 509.109, 440.993, 447.8, 421.4)
}

# Additional inputs from 10-K Item 1, Item 7 and Note 13, 10-Q cover, Notes 4/7 and Item 2,
# Q3 2026 Exhibit 99.1, MSCI's monthly linked ETF AUM table and ICI's October ETF data.
$segment = @(
    @{ Name='Index'; FY2025=1786.808d; FY2024=1596.145d; EBITDA=1366.008d },
    @{ Name='Analytics'; FY2025=714.397d; FY2024=675.089d; EBITDA=342.530d },
    @{ Name='Sustainability and Climate'; FY2025=353.915d; FY2024=326.601d; EBITDA=128.477d },
    @{ Name='All Other - Private Assets'; FY2025=279.339d; FY2024=258.293d; EBITDA=69.437d }
)
$cash = 261.0d
$restrictedCash = 3.6d
$debtPrincipal = 6760.0d
$debtCarrying = 6716.9d
$debtFairValue = 6236.5d
$revolverLimit = 1600.0d
$revolverDrawn = 810.0d
$sharesAtOctober13 = 71.5d
$latestQuarterDilution = 0.2d
$clientCount = 6800d
$fy2025CostOfRevenue = 550.366d
$fy2025AssetFees = 770.670d
$fy2025IndexSubscription = 957.897d
$fy2025EtfFeeGrowth = 21.5d
$fy2025EtfAverageAumGrowth = 23.2d
$nineMonth2026EtfFeeGrowth = 32.3d
$nineMonth2026EtfAverageAumGrowth = 39.6d
$fy2025RestructuringTaxCharge = 38.124d  # FY2025 earnings release, adjusted net income bridge.
$q12026RestructuringTaxBenefit = 88d
$fy2025MinorityInvestmentLoss = 11.768d
$fy2023BurgissRemeasurementGain = 143.029d
$septemberEtfAum = 2905.5d
$octoberEtfAum = 2852.3d
$priorOctoberEtfAum = 2273.3d
$nineMonthEtfNetInflows = [decimal[]]@(103, 39, 76)
$nineMonthEtfMarketMove = [decimal[]]@(-41, 376, 11)
$iciOctoberEquityEtfDomestic = 10394.8d
$iciOctoberEquityEtfInternational = 2653.4d
$iciPriorOctoberEquityEtfDomestic = 8451.2d
$iciPriorOctoberEquityEtfInternational = 2039.3d
$blackRockFY2025RevenuePct = 10.8d
$blackRockFY2025AssetFeeSharePct = 96.5d

# FY2022 Form 10-K, Items 7 and 8, market downturn reference period.
$fy2022OpWorkingCapitalCashChanges = [decimal[]]@(-6.624, -3.781, 1.337, -22.432, 10.654, 72.752)
$fy2022PropertyCapex = 13.617d
$fy2022SoftwareCapex = 59.278d
$fy2022IntangibleAmortization = 91.079d
$fy2022PropertyDAndA = 26.893d
$fy2022CashFromOperations = 1095.369d
$fy2021EtfAum = 1451.6d
$fy2022EtfAum = 1222.9d

# Index revenue streams, Item 7 in the 10-K and Item 2 in the 10-Q.
$indexFY2025 = [decimal[]]@(957.897, 770.670, 58.241)
$indexNineMonths2026 = [decimal[]]@(786.7, 704.2, 49.0)
$indexNineMonths2025 = [decimal[]]@(711.5, 559.0, 37.2)

function Get-TrailingValue([decimal]$fiscalYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fiscalYear + $currentYtd - $priorYtd
}

if ((Get-TrailingValue 100d 75d 60d) -ne 115d) {
    throw 'Trailing period arithmetic check failed.'
}

$results = [ordered]@{}
foreach ($line in $source.Keys) {
    $results[$line] = $source[$line]
}
$results.DAndA = [decimal[]]::new(5)
$results.TotalCapex = [decimal[]]::new(5)
$results.WorkingCapitalInvestment = [decimal[]]::new(5)
$results.CashFromOperationsLessCapex = [decimal[]]::new(5)
$results.TotalAcquisitionCash = [decimal[]]::new(5)
$results.OperatingIncomeBeforeIdentifiedItems = [decimal[]]::new(5)
for ($period = 0; $period -lt 5; $period++) {
    $results.DAndA[$period] = $source.IntangibleAmortization[$period] + $source.DepreciationAndAmortizationOfProperty[$period]
    $results.TotalCapex[$period] = $source.PropertyCapex[$period] + $source.CapitalizedSoftware[$period]
    $results.WorkingCapitalInvestment[$period] = -(
        $source.AccountsReceivable[$period] + $source.PrepaidAndOtherAssets[$period] +
        $source.AccountsPayable[$period] + $source.AccruedCompensation[$period] +
        $source.OtherAccruedLiabilities[$period] + $source.DeferredRevenue[$period]
    )
    $results.CashFromOperationsLessCapex[$period] = $source.CashFromOperations[$period] - $results.TotalCapex[$period]
    $results.TotalAcquisitionCash[$period] = $source.AcquisitionCash[$period] + $source.DeferredAcquisitionCash[$period]
    $results.OperatingIncomeBeforeIdentifiedItems[$period] = $source.OperatingIncome[$period] +
        $source.AcquisitionIntegrationAndTransactionExpense[$period] + $source.PropertySubleaseImpairment[$period]
}

$baseline = foreach ($line in $results.Keys) {
    $values = $results[$line]
    [pscustomobject]@{
        Line = $line
        TTM = Get-TrailingValue $values[0] $values[3] $values[4]
        FY2025 = $values[0]
        FY2024 = $values[1]
        FY2023 = $values[2]
        NineMonths2026 = $values[3]
        NineMonths2025 = $values[4]
    }
}
$baseline | Format-Table -AutoSize

$totalSegmentEbitda = 0d
foreach ($entry in $segment) {
    $totalSegmentEbitda += $entry.EBITDA
    '{0}: FY2025 costs {1:F3}, EBITDA margin {2:P2}, revenue growth {3:P2}' -f
        $entry.Name, ($entry.FY2025 - $entry.EBITDA), ($entry.EBITDA / $entry.FY2025),
        ($entry.FY2025 / $entry.FY2024 - 1d)
}
if (($totalSegmentEbitda - $results.DAndA[0]) -ne $source.OperatingIncome[0]) {
    throw 'FY2025 segment reconciliation failed.'
}
$ttmOperatingIncome = Get-TrailingValue $source.OperatingIncome[0] $source.OperatingIncome[3] $source.OperatingIncome[4]
$ttmRevenue = Get-TrailingValue $source.Revenue[0] $source.Revenue[3] $source.Revenue[4]
$ttmTax = Get-TrailingValue $source.IncomeTaxProvision[0] $source.IncomeTaxProvision[3] $source.IncomeTaxProvision[4]
$ttmPretaxIncome = Get-TrailingValue $source.PretaxIncome[0] $source.PretaxIncome[3] $source.PretaxIncome[4]
$unrestrictedCash = $cash - $restrictedCash
'Unrestricted cash {0:F1}, net principal debt {1:F1}, net carrying debt {2:F1}, net fair-value debt {3:F1}, undrawn revolver {4:F1}' -f
    $unrestrictedCash, ($debtPrincipal - $unrestrictedCash), ($debtCarrying - $unrestrictedCash),
    ($debtFairValue - $unrestrictedCash), ($revolverLimit - $revolverDrawn)
'Estimated current diluted shares {0:F1}m' -f ($sharesAtOctober13 + $latestQuarterDilution)
'TTM GAAP operating margin {0:P2}; FY2025 Index share of segment EBITDA {1:P2}' -f
    ($ttmOperatingIncome / $ttmRevenue), ($segment[0].EBITDA / $totalSegmentEbitda)
'FY2025 tax rate ex restructuring {0:P2}; TTM tax rate reported {1:P2}, ex restructuring {2:P2}' -f
    (($source.IncomeTaxProvision[0] - $fy2025RestructuringTaxCharge) / $source.PretaxIncome[0]),
    ($ttmTax / $ttmPretaxIncome),
    (($ttmTax - $fy2025RestructuringTaxCharge + $q12026RestructuringTaxBenefit) / $ttmPretaxIncome)
'FY2025 pretax earnings ex minority investment loss {0:F3}; FY2023 pretax earnings ex Burgiss gain {1:F3}' -f
    ($source.PretaxIncome[0] + $fy2025MinorityInvestmentLoss),
    ($source.PretaxIncome[2] - $fy2023BurgissRemeasurementGain)
'Revenue/client {0:F0}; cost of revenue/client {1:F0}; consolidated operating expense/client {2:F0} (USD)' -f
    ($source.Revenue[0] * 1000000d / $clientCount), ($fy2025CostOfRevenue * 1000000d / $clientCount),
    (($source.Revenue[0] - $source.OperatingIncome[0]) * 1000000d / $clientCount)
'FY2025 asset-linked fees {0:P2} and Index subscriptions {1:P2} of total revenue' -f
    ($fy2025AssetFees / $source.Revenue[0]), ($fy2025IndexSubscription / $source.Revenue[0])
'Implied blended ETF fee yield change, FY2025 {0:P2}; 9M2026 {1:P2}' -f
    ((100d + $fy2025EtfFeeGrowth) / (100d + $fy2025EtfAverageAumGrowth) - 1d),
    ((100d + $nineMonth2026EtfFeeGrowth) / (100d + $nineMonth2026EtfAverageAumGrowth) - 1d)
$netInflows = $nineMonthEtfNetInflows[0] + $nineMonthEtfNetInflows[1] + $nineMonthEtfNetInflows[2]
$netMarketMove = $nineMonthEtfMarketMove[0] + $nineMonthEtfMarketMove[1] + $nineMonthEtfMarketMove[2]
'9M2026 ETF net inflows {0:F0}bn, market appreciation {1:F0}bn' -f $netInflows, $netMarketMove
'October MSCI ETF AUM month over month {0:P2}, year over year {1:P2}' -f
    ($octoberEtfAum / $septemberEtfAum - 1d), ($octoberEtfAum / $priorOctoberEtfAum - 1d)
$iciEquityEtfAssets = $iciOctoberEquityEtfDomestic + $iciOctoberEquityEtfInternational
$iciPriorEquityEtfAssets = $iciPriorOctoberEquityEtfDomestic + $iciPriorOctoberEquityEtfInternational
'ICI October U.S. equity ETF assets {0:F1}bn, year-over-year growth {1:P2}' -f
    $iciEquityEtfAssets, ($iciEquityEtfAssets / $iciPriorEquityEtfAssets - 1d)
$blackRockFY2025Revenue = $source.Revenue[0] * $blackRockFY2025RevenuePct / 100d
'BlackRock FY2025 total revenue approximately {0:F1}m, asset-linked revenue {1:F1}m' -f
    $blackRockFY2025Revenue, ($blackRockFY2025Revenue * $blackRockFY2025AssetFeeSharePct / 100d)

$fy2022WorkingCapitalInvestment = 0d
foreach ($cashChange in $fy2022OpWorkingCapitalCashChanges) {
    $fy2022WorkingCapitalInvestment -= $cashChange
}
$fy2022Capex = $fy2022PropertyCapex + $fy2022SoftwareCapex
'FY2022 working capital investment {0:F3}m, total capex {1:F3}m, operating D&A {2:F3}m, CFO less capex {3:F3}m, ETF AUM change {4:P2}' -f
    $fy2022WorkingCapitalInvestment, $fy2022Capex, ($fy2022IntangibleAmortization + $fy2022PropertyDAndA),
    ($fy2022CashFromOperations - $fy2022Capex), ($fy2022EtfAum / $fy2021EtfAum - 1d)

'Trailing Index subscriptions {0:F1}m, asset-based fees {1:F1}m, non-recurring {2:F1}m' -f
    (Get-TrailingValue $indexFY2025[0] $indexNineMonths2026[0] $indexNineMonths2025[0]),
    (Get-TrailingValue $indexFY2025[1] $indexNineMonths2026[1] $indexNineMonths2025[1]),
    (Get-TrailingValue $indexFY2025[2] $indexNineMonths2026[2] $indexNineMonths2025[2])
