# All amounts are USD billions unless indicated. Arrays cover periods 1 through 10.
$treasuryRate = [decimal]0.0508
$riskPremium = [decimal]0.0462
$terminalGrowth = [decimal]0.0275
$shares = [decimal]0.326197152
$optionProceeds = [decimal]0.6074
$latestCash = [decimal]7.4256
$minimumCash = [decimal]3.0
$latestDebt = [decimal]14.1628
$otherShortDebt = [decimal]0.028
$avrideSafe = [decimal]0.1771
$latestEquity = [decimal]12.2992
$investmentBook = [decimal]1.6039
$investmentRealizable = [decimal]1.35
$latestPpe = [decimal]19.4238
$latestDeferred = [decimal]9.4092
$stubCapex = [decimal]6.8
$stubDandA = [decimal]0.32
$stubAdvances = [decimal]1.8
$stubBorrowing = [decimal]2.0
$stubUnderlyingCfo = [decimal]-0.7
$stubAfterTaxIncome = [decimal]-0.23
$openingNol = [decimal]0.40
$taxRate = [decimal]0.25
$lossCreditShare = [decimal]0.35
$taxableIncomeOffsetLimit = [decimal]0.50
$initialDebtCost = [decimal]0.055
$avrideParentEconomicShare = [decimal]0.85
$preFadeYear = 6
$peerMoatReturn = [decimal]0.13

# Dedicated and open IT GW, annual contracted USD thousands per kW,
# merchant $ thousands per available kW at full occupancy, and billed tokens in quadrillions.
$cases = [ordered]@{
    A = @{
        Name = 'Embedded AI Platform'; P = [decimal]0.25
        Dedicated = [decimal[]]@(1.22, 1.84, 2.08, 2.12, 2.22, 2.49, 2.96, 3.37, 3.66, 3.80)
        Open = [decimal[]]@(.21, .46, .72, .78, .91, 1.24, 1.54, 1.85, 2.10, 2.23)
        Contract = [decimal[]]@(8.1, 8.1, 8.0, 7.85, 7.65, 7.55, 7.4, 7.25, 7.1, 7.05)
        Merchant = [decimal[]]@(10.5, 10.3, 10.0, 5.17, 8.4, 9.75, 9.65, 9.55, 9.40, 9.35)
        Tokens = [decimal[]]@(.60, 1.00, 1.70, 2.00, 2.50, 3.55, 4.85, 6.40, 8.00, 8.60)
        BuildGW = [decimal[]]@(1.65, 1.24, 1.0, .56, .61, .76, .83, .83, .66, .54)
        RefreshGW = [decimal[]]@(.16, .23, .29, .36, .63, .79, 1.0, 1.20, 1.51, 1.75)
        AdvanceBalance = [decimal[]]@(21, 26, 24, 21, 20, 19, 20, 21, 22, 22.7)
        AvrideMiles = [decimal[]]@(2, 4, 7, 13, 23, 38, 60, 85, 110, 127)
        LegacyDA = [decimal[]]@(4.45, 4.85, 4.9, 4.8, 2.5, .8, .43, .43, .43, .43)
        Interest = [decimal]0.064; SiteCash = [decimal]0.91; FixedCloud = [decimal]0.43
        CorePayroll = [decimal]0.098; NetCost = [decimal]0.065
        OtherInvestment = [decimal]0.16
    }
    B = @{
        Name = 'Contracted Capacity Provider'; P = [decimal]0.40
        Dedicated = [decimal[]]@(1.20, 1.72, 1.99, 1.97, 1.73, 1.82, 2.04, 2.27, 2.42, 2.49)
        Open = [decimal[]]@(.19, .39, .56, .63, .64, .70, .80, .88, .93, .96)
        Contract = [decimal[]]@(8.1, 8.0, 7.9, 7.7, 7.45, 7.35, 7.25, 7.15, 7.02, 7.00)
        Merchant = [decimal[]]@(10.0, 9.75, 9.5, 4.91, 7.95, 9.05, 8.95, 8.85, 8.75, 8.70)
        Tokens = [decimal[]]@(.36, .55, .75, .90, 1.05, 1.13, 1.28, 1.45, 1.60, 1.72)
        BuildGW = [decimal[]]@(1.62, 1.07, .67, .26, .23, .32, .37, .40, .37, .31)
        RefreshGW = [decimal[]]@(.16, .21, .26, .33, .62, .67, .74, .86, .98, 1.11)
        AdvanceBalance = [decimal[]]@(20, 23, 20, 16, 13, 12.2, 12.4, 12.8, 13.2, 13.6)
        AvrideMiles = [decimal[]]@(2, 4, 7, 12, 19, 29, 40, 53, 65, 74)
        LegacyDA = [decimal[]]@(4.45, 4.85, 4.9, 4.8, 2.5, .8, .43, .43, .43, .43)
        Interest = [decimal]0.070; SiteCash = [decimal]1.00; FixedCloud = [decimal]0.43
        CorePayroll = [decimal]0.104; NetCost = [decimal]0.070
        OtherInvestment = [decimal]0.10
    }
    C = @{
        Name = 'Customer Insourcing'; P = [decimal]0.20
        Dedicated = [decimal[]]@(1.17, 1.61, 1.69, 1.48, 1.06, .76, .65, .58, .57, .58)
        Open = [decimal[]]@(.18, .34, .60, .79, .69, .56, .52, .52, .53, .54)
        Contract = [decimal[]]@(8.05, 7.9, 7.7, 7.15, 6.5, 6.15, 5.85, 5.7, 5.68, 5.70)
        Merchant = [decimal[]]@(9.8, 9.5, 9.0, 4.65, 6.5, 6.55, 6.60, 6.65, 6.70, 6.76)
        Tokens = [decimal[]]@(.28, .35, .43, .48, .51, .49, .48, .47, .47, .48)
        BuildGW = [decimal[]]@(1.40, .69, .28, .04, .00, .00, .02, .03, .04, .05)
        RefreshGW = [decimal[]]@(.13, .16, .17, .17, .24, .20, .22, .24, .25, .26)
        AdvanceBalance = [decimal[]]@(18.5, 18.8, 15.0, 10.4, 6.2, 3.6, 2.6, 2.3, 2.2, 2.26)
        AvrideMiles = [decimal[]]@(2, 4, 6, 9, 14, 19, 24, 29, 34, 39)
        LegacyDA = [decimal[]]@(4.40, 4.72, 4.70, 4.45, 2.15, .55, .40, .36, .33, .33)
        Retire = [decimal[]]@(0, 0, 1, 4, 6, 4, 1.5, 1.25, .25, 0)
        AssetSales = [decimal[]]@(0, 0, 0, 1, 2.5, 3, 2.5, 1.5, .5, 0)
        SiteSavings = [decimal]0.27; OverheadSavings = [decimal]0.55; DAPerSurvivingGw = [decimal]1.30
        Interest = [decimal]0.080; SiteCash = [decimal]1.05; FixedCloud = [decimal]0.40
        CorePayroll = [decimal]0.110; NetCost = [decimal]0.078
        OtherInvestment = [decimal]0.045
    }
    E = @{
        Name = 'Deployment Bottlenecks'; P = [decimal]0.10
        Dedicated = [decimal[]]@(.83, .99, .86, .76, .77, .88, .97, 1.06, 1.15, 1.20)
        Open = [decimal[]]@(.13, .20, .28, .38, .40, .43, .47, .48, .48, .48)
        Contract = [decimal[]]@(7.9, 7.85, 7.7, 7.5, 7.35, 7.20, 7.10, 7.0, 6.9, 6.85)
        Merchant = [decimal[]]@(10.2, 9.95, 9.7, 5.02, 7.85, 8.0, 7.65, 7.45, 7.25, 7.20)
        Tokens = [decimal[]]@(.25, .36, .45, .50, .55, .57, .61, .66, .71, .75)
        BuildGW = [decimal[]]@(.80, .42, .13, .08, .11, .16, .19, .18, .15, .12)
        RefreshGW = [decimal[]]@(.11, .13, .14, .16, .20, .29, .31, .34, .36, .37)
        AdvanceBalance = [decimal[]]@(14.5, 11.0, 7.7, 6.5, 6.0, 5.4, 5.6, 5.8, 6.0, 6.17)
        AvrideMiles = [decimal[]]@(2, 4, 6, 9, 14, 21, 28, 33, 41, 46)
        LegacyDA = [decimal[]]@(4.16, 4.15, 4.05, 3.72, 1.67, .50, .36, .36, .36, .36)
        Retire = [decimal[]]@(0, 2.0, 3.0, 2.0, 1.0, 0, 0, 0, 0, 0)
        AssetSales = [decimal[]]@(0, .75, 1.25, 1.75, 1.50, 1.25, .50, 0, 0, 0)
        SiteSavings = [decimal]0.21; OverheadSavings = [decimal]0.40; DAPerSurvivingGw = [decimal]1.62
        Interest = [decimal]0.083; SiteCash = [decimal]1.11; FixedCloud = [decimal]0.42
        CorePayroll = [decimal]0.111; NetCost = [decimal]0.078
        OtherInvestment = [decimal]0.05
    }
}

$defaultProbability = [decimal]0.05
$poweredBuildCost = [decimal[]]@(24.8, 20.5, 16.5, 13.0, 11.7, 10.2, 9.7, 9.5, 9.4, 9.4)
$refreshCost = [decimal[]]@(5, 5, 5, 4.8, 4.7, 4.6, 4.6, 4.6, 4.6, 4.6)
$occupancy = [decimal[]]@(.78, .80, .80, .65, .73, .78, .80, .80, .80, .80)
$inferencePrice = [decimal[]]@(.95, .91, .88, .84, .80, .77, .75, .73, .71, .70)
$tripleTenStarts = [decimal[]]@(13, 14, 15, 16, 17, 18, 19, 20, 20.5, 21)
$tuition = [decimal]3.3
$avrideDollarPerMile = [decimal]1.65
$tradeNwcRate = [decimal[]]@(.24, .28, .24, .20, .17, .16, .15, .15, .15, .15)
$effectivePowerCost = [decimal]0.72
$tokenCostShare = [decimal]0.32
$gpuCapexShare = [decimal]0.56
$placementFirstWeight = [decimal]0.18
$baseGpuLife = [decimal]5
$siteLife = [decimal]19

# Preliminary one-at-a-time endpoints recorded in 02-model-research-plan.md.
$ranges = [ordered]@{
    BuildCost = [decimal[]]@(.75, 1.20)
    MaturePrice = [decimal[]]@(.83, 1.13)
    LateLoad = [decimal[]]@(.78, 1.19)
    Advances = [decimal[]]@(.68, 1.15)
    GpuLife = [decimal[]]@(4, 6)
    Refinance = [decimal[]]@(-.008, .021)
    OperatingCost = [decimal[]]@(.83, 1.22)
    Growth = [decimal[]]@(.020, .035)
    Assets = [decimal[]]@(.85, 1.65)
    TaxRate = [decimal[]]@(.21, .28)
    MoatReturn = [decimal[]]@(.105, .16)
    StubBorrowing = [decimal[]]@(0, 3.5)
    ExitRecovery = [decimal[]]@(0.55, 1.20)
    TaxLossPool = [decimal[]]@(0.10, 0.83)
    OperatingReserve = [decimal[]]@(2, 4)
    TroughPriceDrop = [decimal[]]@(0.30, 0.56)
}

