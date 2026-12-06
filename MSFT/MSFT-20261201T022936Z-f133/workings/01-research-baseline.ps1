$ErrorActionPreference = 'Stop'

# USD millions and millions of shares unless a field says otherwise.
# FY26 Form 10-K, Item 8 and MD&A, and FY27 Q1 Form 10-Q, Items 1 and 2.
$periods = 'FY26', 'FY25', 'FY24', 'Sep26Q', 'Sep25Q'
$inputs = [ordered]@{
    Revenue                     = [decimal[]](331839, 281724, 245122, 92279, 77673)
    OperatingIncome             = [decimal[]](155237, 128528, 109433, 45915, 37961)
    PretaxIncome                = [decimal[]](165934, 123627, 107787, 45953, 34301)
    IncomeTax                   = [decimal[]](32185, 21795, 19651, 9324, 6554)
    NetIncome                   = [decimal[]](133749, 101832, 88136, 36629, 27747)
    OpenAIAdjustedNetIncome     = [decimal[]](128786, 105452, 89262, 36422, 30833)
    Depreciation                = [decimal[]](34300, 22000, 15200, 11100, 7100)
    IntangibleAmortization      = [decimal[]](4700, 6000, 4800, 1000, 1500)
    CashFlowDAAndOther          = [decimal[]](38534, 29433, 20958, 11744, 8147)
    CashCapex                   = [decimal[]](115948, 64551, 44477, 39367, 19394)
    NewFinanceLeaseAssets       = [decimal[]](24608, 20511, 11633, 5192, 9147)
    FinanceLeaseCashPrincipal   = [decimal[]](3101, 2283, 1286, 1000, 639)
    StockCompensation           = [decimal[]](12405, 11974, 10734, 3134, 2983)
    AcquisitionsAndOtherAssets  = [decimal[]](1743, 5978, 69132, 397, 578)
    OtherInvestingOutflow       = [decimal[]](19861, -2317, 1298, 12949, 6209)
    ResearchAndDevelopment      = [decimal[]](35562, 32488, 29510, 9047, 8146)
    CashFromOperations          = [decimal[]](182935, 136162, 118548, 58000, 45057)
    InterestExpense             = [decimal[]](3051, 2385, 2935, 870, 698)
    ReceivablesCashChange       = [decimal[]](-12737, -10581, -7191, 17104, 16490)
    InventoryCashChange         = [decimal[]](-461, 309, 1284, -436, -192)
    OtherCurrentAssetsChange    = [decimal[]](-2627, -3044, -1648, -1903, -1162)
    PayablesCashChange          = [decimal[]](5268, 569, 3545, 525, -614)
    UnearnedRevenueCashChange   = [decimal[]](9361, 5438, 5348, -5942, -5418)
    OtherCurrentLiabilitiesChange = [decimal[]](6847, 5922, 4867, -4528, -5507)
    OtherLongTermAssetsChange   = [decimal[]](-3964, -2950, -6817, -6389, -394)
    OtherLongTermLiabilitiesChange = [decimal[]](-4707, -975, 749, 4240, -477)
    DilutedAverageShares        = [decimal[]](7453, 7465, 7469, 7446, 7466)
    BuybackProgramSpend         = [decimal[]](16719, 13000, 11960, 2925, 3955)
    CashFlowRepurchases         = [decimal[]](22271, 18420, 17254, 4379, 5650)
    CashDividendsPaid           = [decimal[]](26445, 24082, 21771, 6757, 6169)
}

# FY26 Form 10-K and FY25 Form 10-K balance sheets and lease notes, plus FY27 Q1 Form 10-Q.
$balancePeriods = 'Jun24', 'Jun25', 'Jun26', 'Sep26'
$bookEquity = [decimal[]](268477, 343479, 442387, 470509)
$shortTermDebt = [decimal[]](6693, 0, 0, 0)
$currentDebt = [decimal[]](2249, 2999, 9227, 4391)
$longTermDebt = [decimal[]](42688, 40152, 31067, 31090)
$financeLeaseLiabilities = [decimal[]](27145, 46172, 66594, 70973)
$liquidAssets = [decimal[]](75543, 94565, 76843, 64509)
$restrictedShortTermInvestments = [decimal]4000
$septemberOperatingLeaseLiabilities = [decimal]27477
$septemberPrincipal = [decimal]41269
$coverSharesMillion = [decimal]'7426.194552'
$recentDilutiveAwardsMillion = [decimal]20
$juneSharesMillion = [decimal[]](7434, 7434, 7427)
$annualBuybackSharesMillion = [decimal[]](36, 31, 32)
$quarterBuybackShares = [decimal[]](2921818, 1394620, 2172432)
$quarterBuybackPrices = [decimal[]](393.77, 494.12, 499.62)

# October 28 Form 8-K recast, Exhibit 99.1, Note 18; comparative-quarter 10-Q, Note 16.
$segmentPeriods = 'FY26', 'FY25', 'FY24', 'Sep26Q', 'Sep25Q'
$agentsRevenue = [decimal[]](268127, 218783, 186910, 76795, 61672)
$agentsOperatingIncome = [decimal[]](136365, 110814, 94462, 40558, 32718)
$devicesRevenue = [decimal[]](63712, 62941, 58212, 15484, 16001)
$devicesOperatingIncome = [decimal[]](18872, 17714, 14971, 5357, 5243)
$azureRevenue = [decimal[]](101938, 72610, 54070, 33165, 22384)
$fiscalYearDays = [decimal]365
$septemberQuarterDays = [decimal]92
$openAIAnnualRevenue = [decimal]24100
$openAIQuarterRevenue = [decimal]10000

# October 29 prospectus cover and Capitalization; November 4 Form 8-K.
$newBondPrincipal = [decimal[]](1000, 2000, 1000, 3250, 3250, 2500, 4000, 2000, 4000, 2000)
$newBondRates = [decimal[]]('0.0035', '0.0485', '0.0053', '0.05', '0.052', '0.0535', '0.0555', '0.0615', '0.0625', '0.0635')
$newBondProceedsBeforeExpenses = [decimal[]](999.2, 1997.68, 999, 3243.5325, 3245.5475, 2491.075, 3978.36, 1986.48, 3980.76, 1990.28)
$prospectusAdjustedDebt = [decimal]60358
$septemberMaturities = [decimal[]](4400, 0, 1988, 0, 500, 34381)
$newMaturities = [decimal[]](0, 0, 3000, 4250, 0, 17750)

$discount = [decimal]1
foreach ($year in 1..2) { $discount = $discount * [decimal]'1.10' }
if ([decimal]121 / $discount -ne [decimal]100) { throw 'Decimal arithmetic check failed' }
Write-Output 'Decimal check: 121 / 1.10 / 1.10 = 100'

$history = foreach ($i in 0..4) {
    $row = [ordered]@{ Period = $periods[$i] }
    foreach ($line in $inputs.Keys) { $row[$line] = $inputs[$line][$i] }
    [pscustomobject]$row
}

$ttm = [ordered]@{ Period = 'TTM Sep26' }
foreach ($line in $inputs.Keys) {
    $ttm[$line] = $inputs[$line][0] + $inputs[$line][3] - $inputs[$line][4]
}
$ttm.DilutedAverageShares = $inputs.DilutedAverageShares[0] +
    ($inputs.DilutedAverageShares[3] - $inputs.DilutedAverageShares[4]) * $septemberQuarterDays / $fiscalYearDays

$baseline = foreach ($row in @([pscustomobject]$ttm) + $history) {
    $workingCapitalInvestment = -($row.ReceivablesCashChange + $row.InventoryCashChange +
        $row.OtherCurrentAssetsChange + $row.PayablesCashChange + $row.UnearnedRevenueCashChange +
        $row.OtherCurrentLiabilitiesChange)
    [pscustomobject][ordered]@{
        Period = $row.Period
        Revenue = $row.Revenue
        OperatingIncome = $row.OperatingIncome
        NetIncome = $row.NetIncome
        OpenAIAdjustedNetIncome = $row.OpenAIAdjustedNetIncome
        NotesDepreciationAndAmortization = $row.Depreciation + $row.IntangibleAmortization
        CashFlowDAAndOther = $row.CashFlowDAAndOther
        CashCapex = $row.CashCapex
        NewFinanceLeaseAssets = $row.NewFinanceLeaseAssets
        CashCapexPlusLeaseAssets = $row.CashCapex + $row.NewFinanceLeaseAssets
        FinanceLeaseCashPrincipal = $row.FinanceLeaseCashPrincipal
        WorkingCapitalInvestment = $workingCapitalInvestment
        BroaderOperatingAssetInvestment = $workingCapitalInvestment - $row.OtherLongTermAssetsChange - $row.OtherLongTermLiabilitiesChange
        StockCompensation = $row.StockCompensation
        AcquisitionsAndOtherAssets = $row.AcquisitionsAndOtherAssets
        OtherInvestingOutflow = $row.OtherInvestingOutflow
        ResearchAndDevelopment = $row.ResearchAndDevelopment
        CashFromOperations = $row.CashFromOperations
        CFOAfterCashCapex = $row.CashFromOperations - $row.CashCapex
        CFOAfterCashCapexAndLeasePrincipal = $row.CashFromOperations - $row.CashCapex - $row.FinanceLeaseCashPrincipal
        InterestExpense = $row.InterestExpense
        OperatingInterestCoverage = [decimal]::Round($row.OperatingIncome / $row.InterestExpense, 2)
        EffectiveTaxPct = [decimal]::Round(100 * $row.IncomeTax / $row.PretaxIncome, 2)
        OperatingMarginPct = [decimal]::Round(100 * $row.OperatingIncome / $row.Revenue, 2)
        DilutedAverageShares = [decimal]::Round($row.DilutedAverageShares, 2)
        BuybackProgramSpend = $row.BuybackProgramSpend
        CashFlowRepurchases = $row.CashFlowRepurchases
        CashDividendsPaid = $row.CashDividendsPaid
    }
}
$baseline | Format-List | Out-String -Width 140 | Write-Output

$capital = foreach ($i in 0..3) {
    $debt = $shortTermDebt[$i] + $currentDebt[$i] + $longTermDebt[$i]
    [pscustomobject]@{
        Date = $balancePeriods[$i]
        Debt = $debt
        InvestedCapital = $bookEquity[$i] + $debt + $financeLeaseLiabilities[$i] - $liquidAssets[$i]
    }
}
$capital | Format-Table | Out-String -Width 140 | Write-Output
foreach ($i in 0..1) {
    $closingBalance = 2 - $i
    $averageCapital = ($capital[$closingBalance].InvestedCapital + $capital[$closingBalance - 1].InvestedCapital) / 2
    $nopat = $inputs.OperatingIncome[$i] * (1 - $inputs.IncomeTax[$i] / $inputs.PretaxIncome[$i])
    [pscustomobject]@{
        Period = $periods[$i]
        NOPAT = [decimal]::Round($nopat, 2)
        AverageCapital = $averageCapital
        IllustrativeROICPct = [decimal]::Round(100 * $nopat / $averageCapital, 2)
        ApproxProgramBuybackPrice = [decimal]::Round($inputs.BuybackProgramSpend[$i] / $annualBuybackSharesMillion[$i], 2)
    } | Format-List | Out-String -Width 140 | Write-Output
}

foreach ($i in 0..4) {
    if ($agentsRevenue[$i] + $devicesRevenue[$i] -ne $inputs.Revenue[$i] -or
        $agentsOperatingIncome[$i] + $devicesOperatingIncome[$i] -ne $inputs.OperatingIncome[$i]) {
        throw "Segment reconciliation failed for $($segmentPeriods[$i])"
    }
    [pscustomobject]@{
        Period = $segmentPeriods[$i]
        AgentsMarginPct = [decimal]::Round(100 * $agentsOperatingIncome[$i] / $agentsRevenue[$i], 2)
        DevicesMarginPct = [decimal]::Round(100 * $devicesOperatingIncome[$i] / $devicesRevenue[$i], 2)
        AzureShareOfRevenuePct = [decimal]::Round(100 * $azureRevenue[$i] / $inputs.Revenue[$i], 2)
    }
}
[pscustomobject][ordered]@{
    TTMAgentsRevenue = $agentsRevenue[0] + $agentsRevenue[3] - $agentsRevenue[4]
    TTMAgentsOperatingIncome = $agentsOperatingIncome[0] + $agentsOperatingIncome[3] - $agentsOperatingIncome[4]
    TTMDevicesRevenue = $devicesRevenue[0] + $devicesRevenue[3] - $devicesRevenue[4]
    TTMDevicesOperatingIncome = $devicesOperatingIncome[0] + $devicesOperatingIncome[3] - $devicesOperatingIncome[4]
    TTMAzureRevenue = $azureRevenue[0] + $azureRevenue[3] - $azureRevenue[4]
    FY26AzureShareOfRevenueGrowthPct = [decimal]::Round(100 * ($azureRevenue[0] - $azureRevenue[1]) /
        ($inputs.Revenue[0] - $inputs.Revenue[1]), 2)
    Sep26AzureShareOfRevenueGrowthPct = [decimal]::Round(100 * ($azureRevenue[3] - $azureRevenue[4]) /
        ($inputs.Revenue[3] - $inputs.Revenue[4]), 2)
} | Format-List | Out-String -Width 140 | Write-Output
$quarterBuybackSpend = [decimal]0
$quarterBuybackTotalShares = [decimal]0
foreach ($i in 0..2) {
    $quarterBuybackSpend += $quarterBuybackShares[$i] * $quarterBuybackPrices[$i]
    $quarterBuybackTotalShares += $quarterBuybackShares[$i]
}
$principal = [decimal]0
$couponExcludingSOFR = [decimal]0
$proceeds = [decimal]0
foreach ($i in 0..9) {
    $principal += $newBondPrincipal[$i]
    $couponExcludingSOFR += $newBondPrincipal[$i] * $newBondRates[$i]
    $proceeds += $newBondProceedsBeforeExpenses[$i]
}
$principalSchedule = foreach ($i in 0..5) { $septemberMaturities[$i] + $newMaturities[$i] }
if ($principalSchedule[0] + $principalSchedule[1] + $principalSchedule[2] + $principalSchedule[3] +
    $principalSchedule[4] + $principalSchedule[5] -ne $septemberPrincipal + $principal) {
    throw 'Debt maturities failed to reconcile with total face principal'
}
$unrestrictedLiquidAssets = $liquidAssets[3] - $restrictedShortTermInvestments
[pscustomobject][ordered]@{
    LatestDilutedShareProxyMillion = $coverSharesMillion + $recentDilutiveAwardsMillion
    Jun24ToJun26BasicSharesChangeMillion = $juneSharesMillion[2] - $juneSharesMillion[0]
    FY24ApproxProgramBuybackPrice = [decimal]::Round($inputs.BuybackProgramSpend[2] / $annualBuybackSharesMillion[2], 2)
    Sep26ProgramBuybackWeightedPrice = [decimal]::Round($quarterBuybackSpend / $quarterBuybackTotalShares, 2)
    FY26OpenAIRevenueSharePct = [decimal]::Round(100 * $openAIAnnualRevenue / $inputs.Revenue[0], 2)
    Sep26OpenAIRevenueSharePct = [decimal]::Round(100 * $openAIQuarterRevenue / $inputs.Revenue[3], 2)
    Sep26UnrestrictedLiquidAssets = $unrestrictedLiquidAssets
    Sep26NetDebtIncludingFinanceLeases = $capital[3].Debt + $financeLeaseLiabilities[3] - $unrestrictedLiquidAssets
    Sep26TotalRecognizedLeaseLiabilities = $financeLeaseLiabilities[3] + $septemberOperatingLeaseLiabilities
    NovemberNewPrincipal = $principal
    NewBondAnnualCouponExcludingSOFR = $couponExcludingSOFR
    BondProceedsBeforeOtherExpenses = $proceeds
    IssueOnlyProFormaUnrestrictedLiquidityBeforeOtherExpenses = $unrestrictedLiquidAssets + $proceeds
    IssueOnlyProFormaNetDebtIncludingFinanceLeases = $prospectusAdjustedDebt + $financeLeaseLiabilities[3] - $unrestrictedLiquidAssets - $proceeds
    ProFormaTotalFacePrincipal = $septemberPrincipal + $principal
    ProFormaFiscalMaturitiesFY27ToFY31ThenThereafter = $principalSchedule -join ', '
} | Format-List | Out-String -Width 140 | Write-Output
