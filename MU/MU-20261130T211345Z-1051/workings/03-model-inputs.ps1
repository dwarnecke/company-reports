# Monetary entries are USD billions and shares are in billions.
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$filedDate = [datetime]'2026-09-03'
$guidedQuarterEnd = [datetime]'2026-12-03'
$nextFiscalYearStart = [datetime]'2027-09-02'
$nextQuarterEnd = [datetime]'2027-12-02'
$dilutedShares = [decimal]1.149748958
$alternativeShares = [decimal]1.297934313

# FY2026 Form 10-K, Consolidated Balance Sheets and Notes 5, 7, 8, 9, 16 and 18.
$filedAssets = [decimal]195.888
$filedEquity = [decimal]138.378
$filedCashAndMarketable = [decimal]73.453
$filedRestrictedCash = [decimal]0.027
$foreignLiquidityReserve = [decimal]5.120
$privateInvestments = [decimal]1.300
$filedDebt = [decimal]5.179
$filedRevenue = [decimal]133.188
$filedReceivables = [decimal]36.197
$filedGrantReceivables = [decimal]3.319
$filedInventory = [decimal]10.372
$filedOtherCurrentAssets = [decimal]1.067
$filedPpe = [decimal]63.310
$filedConstruction = [decimal]17.544
$filedAccruedPayables = [decimal]22.605
$filedCapexPayable = [decimal]8.618
$filedCurrentTaxes = [decimal]5.626
$filedNoncurrentTaxes = [decimal]9.820
$filedDeposits = [decimal]12.895
$filedOtherCurrentLiabilities = [decimal]4.386

# Quarter-guidance and stub judgments. Segment order is CMBU, CDBU, MCBU, AEBU, All Other.
$quarterRevenue = [decimal[]]@(18.50, 20.55, 14.55, 7.87, 0.03)
$guidedGrossMargin = [decimal]0.8595
$guidedOperatingExpenses = [decimal]2.31
$guidedTax = [decimal]0.155
$guidedCashCapex = [decimal]11.5
$quarterAssumedDandA = [decimal]2.65
$quarterPretaxInterestIncome = [decimal]0.85
$declaredDividendPerShare = [decimal]0.15
$octoberBasicShares = [decimal]1.132748958
$stubCurrentTaxSettlement = [decimal]0.50
$capitalCashFloor = [decimal]0.025
$borrowingCost = [decimal]0.055
$shareOfInterestEmbeddedInGuidedCapex = [decimal]0.70
$stubDepositChange = [decimal]0
$stubBorrowing = [decimal]0
$directInService = [decimal]0.20
$depreciationRate = [decimal]0.195
$quarterRAndDShare = [decimal]0.74
$otherRevenueLongGrowth = [decimal]0.03
$baselineDomesticRate = [decimal]0.21
$receivableDays = [decimal[]]@(62, 60, 58, 56, 55, 55, 55, 55, 55, 55)
$inventoryDays = [decimal[]]@(128, 115, 106, 98, 93, 90, 88, 87, 86, 85)
$accrualDays = [decimal[]]@(86, 75, 65, 62, 60, 60, 60, 60, 60, 60)
$otherAssetRate = [decimal]0.007
$customerCurrentAccrualRate = [decimal]0.030
$researchRamp = [decimal[]]@(0.65, 0.85, 1, 1, 1, 1, 1, 1, 1)
$sellingRamp = [decimal[]]@(0.75, 0.90, 1, 1, 1, 1, 1, 1, 1)
$modeledCreditUse = [decimal[]]@(0, 0.08, 0.04, 0, 0, 0, 0, 0, 0, 0)
$quarterSbc = [decimal[]]@(0.4345, 0.46, 0.48, 0.51, 0.55)
$annualSbcGrowth = [decimal]0.05

# Scenario inputs in percentages unless the label says otherwise. Annual segment rows run P2 to P10.
$bitGrowth = @(
    '21 15 14 13 11 10 9 8 8',
    '17 13 11 10 9 8 7 7 7',
    '8 7 7 6 6 5 5 5 5',
    '12 10 9 8 8 7 7 6 6'
)
$basePrice = @(
    '-13 -33 -13 -4 -5 -4 -5 -4 -4',
    '-22 -30 -12 -4 -4 -4 -3 -3.5 -3.5',
    '-26 -32 -9 -3 -3 -3 -2 -2 -2',
    '-18 -26 -9 -3 -3 -3 -3 -3 -3'
)
$noChanges = @('0 0 0 0 0 0 0 0 0', '0 0 0 0 0 0 0 0 0', '0 0 0 0 0 0 0 0 0', '0 0 0 0 0 0 0 0 0')
$commonQuarters = @('11 13 8 8 0', '10 10 6 6 0', '9 6 4 5 0')
$cases = [ordered]@{
    A = @{
        Name = 'Contract renewal'; Probability = [decimal]0.20; G = [decimal]0.035; Return = [decimal]0.16
        FY27Quarters = $commonQuarters; NextQuarter = '8 4 1 4 0'
        QuarterGM = '85.95 86.3 86.8 87.2 83.5'; QuarterOpex = '2.31 2.50 2.75 2.95 3.18'
        QuarterCapex = '11.5 13.5 15.2 17.0 16.0'
        VolumeAdjustment = $noChanges
        PriceAdjustment = @('5 8 4 0 1 0 0 0 0','5 8 4 0 1 0 0 0 0','5 8 4 0 0 0 0 0 0','5 8 4 0 0 0 0 0 0')
        NormalGM = '57 51 41 40'; OperatingDrag = '0 0.6 0.5 0.2 0 0 0 0 0'
        RAndD = '6.1 6.1 6.1 6.1 6.1 6.1 6.1 6.1 6.1'; SGandA = '2.5 2.5 2.5 2.5 2.5 2.5 2.5 2.5 2.5'
        CapexRates = '20 20 21 21 21 21 21 21'; Commission = '22 30 33 34 34 34 34 34 34 34'
        DepositBalances = '22 25 24 22 22 22 22.5 23 23.5 24'; OtherInvestment = [decimal]0.0020
        Taxes = '15.5 16 16 16.5 17 17.5 18 18.5 19 19'
    }
    B = @{
        Name = 'Platform differentiation'; Probability = [decimal]0.15; G = [decimal]0.035; Return = [decimal]0.15
        FY27Quarters = $commonQuarters; NextQuarter = '12 4 0 2 0'
        QuarterGM = '85.95 86.3 86.8 87.2 84.2'; QuarterOpex = '2.31 2.50 2.75 2.95 3.32'
        QuarterCapex = '11.5 13.5 15.5 17.3 16.5'
        VolumeAdjustment = @('3 3 3 2 2 2 2 2 2','1 1 1 1 1 1 0 0 0','0 0 0 0 0 0 0 0 0','0 0 0 0 0 0 0 0 0')
        PriceAdjustment = @('6 11 6 2 1 1 1 -1.5 -1.5','3 4 1 0 0 0 0 0 0','0 0 0 0 0 0 0 0 0','0 0 0 0 0 0 0 0 0')
        NormalGM = '62.5 48 34 34'; OperatingDrag = '0.3 1.2 0.9 0.5 0.4 0.3 0.2 0.1 0'
        RAndD = '7.7 7.7 7.7 7.7 7.7 7.7 7.7 7.7 7.7'; SGandA = '2.4 2.4 2.4 2.4 2.4 2.4 2.4 2.4 2.4'
        CapexRates = '21 23 24 23 23 23 23 22'; Commission = '22 29 32 34 35 35 35 35 35 35'
        DepositBalances = '20 22 18 10 2 0 0 0 0 0'; OtherInvestment = [decimal]0.0025
        Taxes = '15.5 16 16 16.5 17 17.5 18 18.5 19 19'
    }
    C = @{
        Name = 'Competitive cycle'; Probability = [decimal]0.45; G = [decimal]0.030; Return = [decimal]0.115
        FY27Quarters = $commonQuarters; NextQuarter = '7 2 -3 1 0'
        QuarterGM = '85.95 86.3 86.8 87.2 81.0'; QuarterOpex = '2.31 2.50 2.75 2.95 3.12'
        QuarterCapex = '11.5 13.5 15.0 16.5 14.3'
        VolumeAdjustment = $noChanges; PriceAdjustment = $noChanges
        NormalGM = '50 40 33 31'; OperatingDrag = '0.8 2.8 2.4 1.0 0.3 0 0 0 0'
        RAndD = '6.5 6.5 6.5 6.5 6.5 6.5 6.5 6.5 6.5'; SGandA = '2.5 2.5 2.5 2.5 2.5 2.5 2.5 2.5 2.5'
        CapexRates = '19 22 24 23 22 22 22 22'; Commission = '22 27 30 32 33 33 33 33 33 33'
        DepositBalances = '20 20 15 7 1 0 0 0 0 0'; OtherInvestment = [decimal]0.0020
        Taxes = '15.5 16 16.5 17 17.5 18 18.5 19 19 19'
    }
    D = @{
        Name = 'Competitive displacement'; Probability = [decimal]0.15; G = [decimal]0.025; Return = $null
        FY27Quarters = @('11 13 8 8 0','9 10 6 6 0','3 6 4 5 0'); NextQuarter = '-6 1 -3 1 0'
        QuarterGM = '85.95 86.3 85.8 84.6 78.5'; QuarterOpex = '2.31 2.50 2.75 2.95 3.15'
        QuarterCapex = '11.5 13.5 15.0 15.6 13.0'
        VolumeAdjustment = @('-12 -14 -12 -8 -6 -4 -3 -2 -1','-5 -7 -6 -5 -3 -2 -1 -1 -1','-1 -1 -1 0 0 0 0 0 0','0 0 0 0 0 0 0 0 0')
        PriceAdjustment = @('-8 -8 -3 0 -1 -1 0 0 0','-4 -6 -1 -1 0 0 0 0 0','-1 -1 0 0 0 0 0 0 0','0 0 0 0 0 0 0 0 0')
        NormalGM = '35.5 34 28 29'; OperatingDrag = '3 6 6 4 3 2 1.2 0.6 0'
        RAndD = '8.4 8.4 8.4 8.4 8.4 8.4 8.4 8.4 8.4'; SGandA = '3.3 3.3 3.3 3.3 3.3 3.3 3.3 3.3 3.3'
        CapexRates = '18 21 23 24 24 23 23 23'; Commission = '22 25 29 31 34 34 34 34 34 34'
        DepositBalances = '18 18 12 5 0 0 0 0 0 0'; OtherInvestment = [decimal]0.0010
        Taxes = '15.5 16 16.5 17 17.5 18 18.5 19 19 19'
    }
    E = @{
        Name = 'Regional disruption'; Probability = [decimal]0.04; G = [decimal]0.028; Return = $null
        FY27Quarters = $commonQuarters; NextQuarter = '7 2 -3 1 0'
        QuarterGM = '85.95 86.3 86.8 87.2 81.0'; QuarterOpex = '2.31 2.50 2.75 2.95 3.12'
        QuarterCapex = '11.5 13.5 15.0 16.5 14.3'
        VolumeAdjustment = @('-55 -8 9 10 7 4 2 0 0','-44 -6 8 10 7 4 2 0 0','-28 -4 6 5 4 2 1 0 0','-20 -2 5 4 3 2 1 0 0')
        PriceAdjustment = @('17 6 -5 -3 -1 0 0 0 0','17 6 -5 -3 -1 0 0 0 0','13 5 -4 -2 -1 0 0 0 0','11 4 -3 -2 -1 0 0 0 0')
        NormalGM = '40 35 28 30'; OperatingDrag = '10 12 9 7 5 3 2 1 0'
        RAndD = '7.5 7.5 7.5 7.5 7.5 7.5 7.5 7.5 7.5'; SGandA = '3.1 3.1 3.1 3.1 3.1 3.1 3.1 3.1 3.1'
        CapexRates = '26 33 34 30 28 25 24 23'; Commission = '22 16 20 27 33 34 34 34 34 34'
        DepositBalances = '20 13 8 3 0 0 0 0 0 0'; OtherInvestment = [decimal]0.0015
        Taxes = '15.5 17 18 19 19 19.5 20 20 20 20'
    }
}
$restructuringProbability = [decimal]0.01
$restructuringPeriod = 3

# Illustrative stressed realization at a creditor-led resolution, USD billions.
$distressCash = [decimal]2
$distressReceivables = [decimal]10
$distressInventory = [decimal]4
$distressPlantAndIP = [decimal]15
$distressAdministration = [decimal]2
$distressSecuredAndLeaseClaims = [decimal]6
$distressUnsecuredFunding = [decimal]14
$distressTaxesDepositsAndTradeClaims = [decimal]12
