# Amounts in USD million, thousands of tonnes, or explicitly identified unit prices.
$Constants = @{
    Date = [datetime]'2026-12-16'
    Treasury = 0.0484d; Premium = 0.0462d
    Shares = 118.009849d + 0.536d + 2.299769d * ((7.618d + 9.140d) / 2d)
    Cash = 1845.999d; LocalCashReserve = 300d; CashMinimum = 900d
    OutsideSecurities = 26.773d; OutsideBookInvestment = 79.773d
    ConsolidatedDebt = 1881.352d; WindfieldDebt = 776.111d
    WindfieldCash = 126.925d; WindfieldOwnership = 0.49d
    TotalEquity = 10820.029d; FiledPlant = 8383.981d; MinePlantProxy = 1200d
    CurrentAssets = 4232.763d; TradePayables = 1014.156d; Accruals = 530.903d; TaxesPayable = 124.260d
    DeferredSeptember = 196.875d; CurrentDeferredInAccruals = 87.5d
    QuarterCashCapex = 74.219d; NoncashKemerton = 2200d
    OctoberCommon = 118.009849d * 0.41d; DecemberPreferred = 2.299769d * 18.125d
    MarchPreferred = 2.299769d * 18.125d
    QuarterDays = 92d; QuarterBeforeValuation = 77d; QuarterAfterValuation = 15d
    Historical2026Sales9M = 4725d; GuideDepreciation = 670d; Historical2026DA9M = 482.010d
}
$Assumptions = @{
    MiddleIndex = 15d; LowIndex = 10.5d; HighIndex = 22d
    Realization = 0.94d; ConversionCost = 3.20d; FeedSlope = 0.19d
    SalesRamp = 1d; GrowthCapital = 22d; GreenCost = 360d; MineLink = 0.10d
    CyclePeak = 1d; WorkingCapital = 1d; EconomicTax = 0.24d; DebtRate = 0.0575d
    LongGrowth = 0.02d; MoatReturn = 0.12d; SpecialCash = 0.255d
    DLECapital = 23d; DLECost = 0.55d; PostRightsReserve = 0.55d
    OutsideAsset = 53d; CashMinimum = 900d; Shares = $Constants.Shares
    SustainingCapital = 1d
}
# All lithium indices and costs in 2026 purchasing power. Mine tonnes are 100%-basis dry SC6 kt.
$Scenarios = @(
    @{ID='A1'; Name='Brownfield Balance'; Probability=0.45d; Index='MiddleIndex'; Peak=55d; Bottom=8d; Real5=6816d; Real10=8998d;
      Tonnes=@(244,265,290,315,345,360,321,386,465,470); Chile=@(73,75,78,80,82,84,78,85,89,89); MineShock=0d; Exception=0d}
    @{ID='A2'; Name='Low-Cost Supply'; Probability=0.20d; Index='LowIndex'; Peak=45d; Bottom=7d; Real5=4693d; Real10=5741d;
      Tonnes=@(240,249,260,269,280,287,252,294,342,345); Chile=@(72,73,74,76,77,77,73,77,80,80); MineShock=0d; Exception=-0.22d}
    @{ID='A3'; Name='Costly New Mines'; Probability=0.15d; Index='HighIndex'; Peak=65d; Bottom=9d; Real5=9738d; Real10=13795d;
      Tonnes=@(252,276,306,339,375,412,357,451,541,550); Chile=@(75,78,81,83,87,88,80,88,89,89); MineShock=0d; Exception=0.40d}
    @{ID='A4'; Name='Chile Restriction'; Probability=0.08d; Index='MiddleIndex'; Peak=55d; Bottom=8d; Real5=6104d; Real10=7288d;
      Tonnes=@(244,256,267,279,295,306,270,307,347,350); Chile=@(73,64,53,46,42,41,37,40,40,40); MineShock=0d; Exception=0.28d}
    @{ID='A5'; Name='Direct Extraction'; Probability=0.05d; Index='MiddleIndex'; Peak=55d; Bottom=8d; Real5=6888d; Real10=10138d;
      Tonnes=@(244,265,290,317,350,379,347,437,542,550); Chile=@(73,75,78,82,87,103,104,136,166,169); MineShock=0d; Exception=0d}
    @{ID='A6'; Name='Greenbushes Restriction'; Probability=0.05d; Index='MiddleIndex'; Peak=55d; Bottom=8d; Real5=6318d; Real10=7858d;
      Tonnes=@(244,259,274,290,310,327,287,330,386,390); Chile=@(73,75,78,80,82,84,78,85,89,89); MineShock=0.53d; Exception=0.43d}
    @{ID='A7'; Name='Credit Restructuring'; Probability=0.02d}
)
$Paths = @{
    # Availability falls during the cyclical trough. Site capital is in addition to attributable mine spending.
    MineOutput = @(1650,1700,1775,1775,1630,1680,1280,1480,1540,1540)
    MineCapital = @(108,103,82,75,73,76,62,69,71,71)
    MineDA = @(92,96,98,99,99,99,96,96,93,93)
    ChileTransition = @(0,0,0,0,0,0,0,0,0.5d,1)
    TaxPhase = @(0.82d,0.88d,0.93d,0.96d,1,1,1,1,1,1)
    CapacitySpend = @(0.45d,0.70d,0.88d,1,1,1,0.45d,0.82d,0.38d,0.10d)
    Closure = @(69,79,68,48,2,0,0,0,0,0)
    DLEPhasing = @(0,0,4,8,12,14,13,15,11,3)
    # Unit index, with FY2026 proxy set at 100. Market volume and price are independent.
    SpecialUnits = @(103,106,109,112,115,117,113,119,121,122)
    PCSUnits = @(102,103,105,107,108,110,104,111,112,113)
    MinimumCapex = @(250,301,333,354,374,412,305,398,450,462)
    ConsolidatedDA = @(492,495,505,522,540,565,575,590,610,620)
}


