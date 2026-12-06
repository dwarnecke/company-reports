$ErrorActionPreference = 'Stop'

# USD millions unless noted. Income and CFO are signed; outlays are positive.
# Moderna FY2025 Form 10-K pp. 102-107 and notes 3, 7, 11-13;
# Q3 2026 Form 10-Q pp. 6-11 and notes 3, 10-12, 15; FY2023 Form 10-K pp. 95, 104-109.
# Working-capital inputs are signed cash-flow statement movements.
$periods = [ordered]@{
    FY2025 = [decimal[]](1944,1818,126,-3074,-2822,215,192,483,0,10,0,3132,1018,868,-1873,156,-34,-92,-2,41)
    FY2024 = [decimal[]](3236,3109,127,-3945,-3561,189,1051,429,0,0,0,4543,1174,1464,-3004,534,83,-69,-385,-439)
    FY2023 = [decimal[]](6848,6671,177,-4239,-4714,621,707,305,85,0,23,4845,1549,4693,-3118,493,747,13,-340,-2060)
    FY2022 = [decimal[]](19263,18435,828,9420,8362,348,400,226,0,0,40,3295,1132,5416,4981,1790,492,240,612,-4157)
    FY2021 = [decimal[]](18471,17675,796,13296,12202,232,284,142,0,0,30,1991,567,2617,13620,-1784,-1394,204,989,2824)
    YTD2026 = [decimal[]](1847,1719,128,-2073,-1963,190,146,351,0,74,0,1883,671,1366,-2715,-1184,-159,-32,35,160)
    YTD2025 = [decimal[]](1266,1172,94,-2217,-1996,148,153,370,0,10,0,2357,710,416,-2803,-703,-213,-114,-196,108)
}
$lines = 'Revenue','ProductSales','OtherRevenue','OperatingIncome','NetIncome','DA','Capex','SBC',
    'BusinessAcquisitions','PurchasedIntangibles','StrategicSecurities','RD','SGA','CostOfSales','CFO',
    'Receivables','Inventory','Payables','AccruedLiabilities','DeferredRevenue'
$balanceCashAndInvestments = [decimal[]](7976,8135,9519,13281)
$balanceDebtPrincipal = [decimal[]](3600,600,0,0)
$leaseFinancingPresentValue = [decimal]27
$earningsSettlementCharge = [decimal]876
$settlementAmortization = [decimal]14
$settlementOperatingCash = [decimal]876
$settlementInvestingCash = [decimal]74
$termLoanDrawn = [decimal]600
$termLoanSepRate = [decimal]0.0923
$termLoanSpreadReduction = [decimal]0.0075
$convertFees = [decimal]43
$cappedCallCost = [decimal]329
$convertPrincipal = [decimal]3000
$convertSharesPerThousand = [decimal]4.7487
$interestExpense = [decimal[]](10,52,2) # FY2025, YTD2026, YTD2025
$grossProductSales = [decimal[]](3304,4517,8203,3069,2251) # FY2025/24/23, YTD2026/25
$covidSales = [decimal[]](1810,1680,1168) # FY2025, YTD2026, YTD2025
$rsvSales = [decimal[]](8,39,4)
$standReadyRevenue = [decimal[]](80,94,49)
$blackstoneEstimateBenefit = [decimal]33
$fy2026RevenueGuidanceGrowth = [decimal[]](0.15,0.25)
$basicSharesOctober = [decimal]404.620975
$q3EquityAwardIncrement = [decimal]24
$historicBuybacks = [decimal[]](857,3329,1153)
$yearEndShares2023 = [decimal]382

# Known decimal check. Discount factors are compounded by multiplication.
$discountFactor = [decimal]1.10 * [decimal]1.10
if (([decimal]121 / $discountFactor) -ne [decimal]100) { throw 'Decimal calculation check failed.' }

$ltm = for ($i = 0; $i -lt $lines.Count; $i++) {
    $periods.FY2025[$i] + $periods.YTD2026[$i] - $periods.YTD2025[$i]
}
$periods['LTM'] = [decimal[]]$ltm

$results = foreach ($period in $periods.Keys) {
    $values = $periods[$period]
    $row = [ordered]@{ Period = $period }
    for ($i = 0; $i -lt $lines.Count; $i++) { $row[$lines[$i]] = $values[$i] }
    if ($row.ProductSales + $row.OtherRevenue -ne $row.Revenue -or
        $row.Revenue - $row.CostOfSales - $row.RD - $row.SGA -ne $row.OperatingIncome) {
        throw "Income statement does not tie for $period."
    }
    $row['CoreWorkingCapitalInvestment'] = -($row.Receivables + $row.Inventory + $row.Payables + $row.AccruedLiabilities + $row.DeferredRevenue)
    $row['CFOAfterCapex'] = $row.CFO - $row.Capex
    $row['OperatingIncomeBeforeRD'] = $row.OperatingIncome + $row.RD
    $row['ProductGrossMarginPct'] = [decimal]100 * ($row.ProductSales - $row.CostOfSales) / $row.ProductSales
    [pscustomobject]$row
}
$results | ConvertTo-Csv -NoTypeInformation

$ltmRow = $results | Where-Object Period -eq LTM
$ltmInterest = $interestExpense[0] + $interestExpense[1] - $interestExpense[2]
$ltmGross = $grossProductSales[0] + $grossProductSales[3] - $grossProductSales[4]
$guidanceLow = $periods.FY2025[0] * ([decimal]1 + $fy2026RevenueGuidanceGrowth[0])
$guidanceHigh = $periods.FY2025[0] * ([decimal]1 + $fy2026RevenueGuidanceGrowth[1])
$q4OldRevenue = $periods.FY2025[0] - $periods.YTD2025[0]
$ltmStandReady = $standReadyRevenue[0] + $standReadyRevenue[1] - $standReadyRevenue[2]
[pscustomobject][ordered]@{
    LtmOperatingIncomeExOneTimeSettlementCharge = $ltmRow.OperatingIncome + $earningsSettlementCharge
    LtmOperatingIncomeExAllSettlementExpense = $ltmRow.OperatingIncome + $earningsSettlementCharge + $settlementAmortization
    LtmOperatingIncomeExSettlementChargeAndBlackstoneBenefit = $ltmRow.OperatingIncome + $earningsSettlementCharge - $blackstoneEstimateBenefit
    LtmOperatingIncomeBeforeRDExSettlementCharge = $ltmRow.OperatingIncomeBeforeRD + $earningsSettlementCharge
    LtmProductGrossMarginExSettlementChargePct = [decimal]100 * ($ltmRow.ProductSales - $ltmRow.CostOfSales + $earningsSettlementCharge) / $ltmRow.ProductSales
    LtmProductAndStandReadyGrossMarginExSettlementChargePct = [decimal]100 * ($ltmRow.ProductSales + $ltmStandReady - $ltmRow.CostOfSales + $earningsSettlementCharge) / ($ltmRow.ProductSales + $ltmStandReady)
    LtmCfoExOperatingSettlementCash = $ltmRow.CFO + $settlementOperatingCash
    LtmCfoAfterCapexAndPurchasedIntangibles = $ltmRow.CFOAfterCapex - $ltmRow.PurchasedIntangibles
    LtmCfoAfterCapexExSettlementCash = $ltmRow.CFOAfterCapex + $settlementOperatingCash
    TotalSettlementCash = $settlementOperatingCash + $settlementInvestingCash
    LtmGrossToNetDeductionPct = [decimal]100 * ($ltmGross - $ltmRow.ProductSales) / $ltmGross
    FY2025GrossToNetDeductionPct = [decimal]100 * ($grossProductSales[0] - $periods.FY2025[1]) / $grossProductSales[0]
    FY2024GrossToNetDeductionPct = [decimal]100 * ($grossProductSales[1] - $periods.FY2024[1]) / $grossProductSales[1]
    FY2025CovidShareOfRevenuePct = [decimal]100 * $covidSales[0] / $periods.FY2025[0]
    LtmCovidSales = $covidSales[0] + $covidSales[1] - $covidSales[2]
    LtmRsvSales = $rsvSales[0] + $rsvSales[1] - $rsvSales[2]
    LtmStandReadyRevenue = $ltmStandReady
    LtmInterestExpense = $ltmInterest
    LtmEbitInterestCoverage = $ltmRow.OperatingIncome / $ltmInterest
    LtmChargeAdjustedEbitInterestCoverage = ($ltmRow.OperatingIncome + $earningsSettlementCharge) / $ltmInterest
    SeptemberNetCashExFinanceLeases = $balanceCashAndInvestments[0] - $balanceDebtPrincipal[0]
    SeptemberNetCashInclFinanceLeases = $balanceCashAndInvestments[0] - $balanceDebtPrincipal[0] - $leaseFinancingPresentValue
    TermCashInterestAtSeptemberRate = $termLoanDrawn * $termLoanSepRate
    TermAnnualInterestReductionAtUnchangedBenchmark = $termLoanDrawn * $termLoanSpreadReduction
    ConvertibleNetProceeds = $convertPrincipal - $convertFees - $cappedCallCost
    InitialConvertibleSharesMillions = $convertPrincipal * $convertSharesPerThousand / [decimal]1000
    BasicPlusQ3EquityAwardProxyMillions = $basicSharesOctober + $q3EquityAwardIncrement
    FY2021ToFY2023Buybacks = $historicBuybacks[0] + $historicBuybacks[1] + $historicBuybacks[2]
    CommonShareGrowthSinceFY2023Pct = [decimal]100 * ($basicSharesOctober - $yearEndShares2023) / $yearEndShares2023
    FY2026GuidanceRevenueLow = $guidanceLow
    FY2026GuidanceRevenueHigh = $guidanceHigh
    Q4RevenueImpliedLow = $guidanceLow - $periods.YTD2026[0]
    Q4RevenueImpliedHigh = $guidanceHigh - $periods.YTD2026[0]
    PriorQ4Revenue = $q4OldRevenue
} | Format-List | Out-String
