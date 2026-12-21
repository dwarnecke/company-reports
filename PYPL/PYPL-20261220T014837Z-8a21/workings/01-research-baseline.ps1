$ErrorActionPreference = 'Stop'

# PayPal SEC filings. Dollar inputs are in millions. Cash-flow inputs retain filed signs.
$periods = @('FY2023', 'FY2024', 'FY2025', '9M2025', '9M2026')
$income = [ordered]@{
    Revenue = @(29771, 31797, 33172, 24496, 25619)
    EBIT = @(5028, 5325, 6065, 4554, 4317)
    NetIncome = @(4246, 4147, 5233, 3796, 3290)
    TransactionRevenue = @(26857, 28842, 29798, 21979, 23044)
    DandA = @(1072, 1032, 963, 729, 735)
    SBCExpense = @(1530, 1293, 1084, 851, 846)
    CFOSBCAddback = @(1475, 1230, 1002, 792, 767)
    CapitalizedSBC = @(52, 109, 134, 101, 90)
    RestructuringAndOther = @(-84, 438, 331, 251, 442)
    LoanSaleAndMarkLoss = @(53, 125, 193, 122, 206)
    StrategicInvestmentGain = @(201, -285, 162, 69, -181)
    InterestExpense = @(347, 382, 441, 330, 375)
    OperatingCashFlow = @(4843, 7450, 6416, 4032, 4709)
    Capex = @(623, 683, 852, 658, 600)
    ReceivablesCashChange = @(-114, 85, 144, 11, 124)
    OtherOperatingAssetsCashChange = @(-116, -393, -493, -371, 178)
    PayablesCashChange = @(7, 83, 4, -6, -53)
    OtherOperatingLiabilitiesCashChange = @(97, 798, 599, -119, -37)
    HeldForSaleOriginations = @(-11470, -24498, -36730, -24040, -36426)
    HeldForSaleRepaymentsAndSales = @(10795, 24352, 35414, 23160, 35558)
    HeldForInvestmentOriginations = @(-25198, -21807, -20190, -15904, -12322)
    HeldForInvestmentRepaymentsAndSales = @(26660, 20272, 19688, 15945, 11662)
    TreasuryShareCashPurchases = @(5002, 6047, 6052, 4551, 4553)
}
$equity = @{ FY2022 = 20274; FY2023 = 21051; FY2024 = 20417; FY2025 = 20256; Sep25 = 20198; Sep26 = 19483 }
$shares = @{ Oct21Basic = 830.658298; Q3Basic = 849; Q3Diluted = 858; FY22Ending = 1136; FY23Ending = 1072; FY24Ending = 993; FY25Ending = 920 }
$credit = @{ Cash = 7160; ShortTermInvestments = 3120; CorporateCashAndInvestments = 13337; GrossDebtCarrying = 13472; RevolverUnused = 5000; MaturityOctober = 1250; CommercialPaper = 200 }
$maturities = [ordered]@{ Remaining2026 = 1250; FY2027 = 1083; FY2028 = 1797; FY2029 = 1512; FY2030 = 1011; Thereafter = 6700 }

$data = @{}
foreach ($key in $income.Keys) {
    $series = [ordered]@{}
    for ($index = 0; $index -lt $periods.Count; $index++) {
        $series[$periods[$index]] = $income[$key][$index]
    }
    $series['LTM'] = $series['FY2025'] + $series['9M2026'] - $series['9M2025']
    $data[$key] = $series
}

$results = foreach ($period in @('LTM', 'FY2025', 'FY2024', 'FY2023')) {
    $heldForSale = -($data.HeldForSaleOriginations[$period] + $data.HeldForSaleRepaymentsAndSales[$period])
    $heldForInvestment = -($data.HeldForInvestmentOriginations[$period] + $data.HeldForInvestmentRepaymentsAndSales[$period])
    $priorEquity, $currentEquity = switch ($period) {
        LTM { $equity.Sep25, $equity.Sep26 }
        FY2025 { $equity.FY2024, $equity.FY2025 }
        FY2024 { $equity.FY2023, $equity.FY2024 }
        FY2023 { $equity.FY2022, $equity.FY2023 }
    }
    [pscustomobject][ordered]@{
        Period = $period
        Revenue = $data.Revenue[$period]
        OperatingIncome = $data.EBIT[$period]
        OperatingMarginPct = [math]::Round(100 * $data.EBIT[$period] / $data.Revenue[$period], 2)
        NetIncome = $data.NetIncome[$period]
        DandA = $data.DandA[$period]
        SBCExpense = $data.SBCExpense[$period]
        CFOSBCAddback = $data.CFOSBCAddback[$period]
        CapitalizedSBC = $data.CapitalizedSBC[$period]
        Capex = $data.Capex[$period]
        OtherOperatingWorkingCapitalInvestment = -($data.ReceivablesCashChange[$period] + $data.OtherOperatingAssetsCashChange[$period] + $data.PayablesCashChange[$period] + $data.OtherOperatingLiabilitiesCashChange[$period])
        HeldForSaleNetLoanInvestment = $heldForSale
        HeldForInvestmentNetLoanInvestment = $heldForInvestment
        TotalNetLoanInvestment = $heldForSale + $heldForInvestment
        RestructuringAndOther = $data.RestructuringAndOther[$period]
        LoanSaleAndMarkLossIncludedAbove = $data.LoanSaleAndMarkLoss[$period]
        StrategicInvestmentGain = $data.StrategicInvestmentGain[$period]
        InterestExpense = $data.InterestExpense[$period]
        EBITCoverage = [math]::Round($data.EBIT[$period] / $data.InterestExpense[$period], 2)
        CFO = $data.OperatingCashFlow[$period]
        CFOlessCapex = $data.OperatingCashFlow[$period] - $data.Capex[$period]
        GAAPROEPct = [math]::Round(200 * $data.NetIncome[$period] / ($priorEquity + $currentEquity), 2)
        TreasuryShareCashPurchases = $data.TreasuryShareCashPurchases[$period]
    }
}
$results | Format-List
[pscustomobject][ordered]@{
    PointDilutedShareProxy = $shares.Oct21Basic + $shares.Q3Diluted - $shares.Q3Basic
    EndingShareReductionSinceFY2022Pct = [math]::Round(100 * (1 - $shares.Oct21Basic / $shares.FY22Ending), 2)
    FY23Through9M26TreasuryShareCashPurchases = $data.TreasuryShareCashPurchases.FY2023 + $data.TreasuryShareCashPurchases.FY2024 + $data.TreasuryShareCashPurchases.FY2025 + $data.TreasuryShareCashPurchases['9M2026']
    SeptemberNearCash = $credit.Cash + $credit.ShortTermInvestments
    SeptemberNearCashPlusUnusedRevolver = $credit.Cash + $credit.ShortTermInvestments + $credit.RevolverUnused
    ProFormaDebtAfterScheduledOctoberMaturity = $credit.GrossDebtCarrying - $credit.MaturityOctober
    ProFormaNearCashAfterScheduledOctoberMaturity = $credit.Cash + $credit.ShortTermInvestments - $credit.MaturityOctober
    GrossDebtToLtmEBITDA = [math]::Round($credit.GrossDebtCarrying / ($data.EBIT.LTM + $data.DandA.LTM), 2)
    SeptemberScheduledMaturitiesExcludingCP = ($maturities.Values | Measure-Object -Sum).Sum
} | Format-List
