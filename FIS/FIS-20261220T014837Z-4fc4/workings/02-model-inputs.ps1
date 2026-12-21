# USD millions unless indicated. Rates in this file are decimals except driver arrays marked percent.
$Model = @{
    ValuationDate = [datetime]'2026-12-19'
    Treasury = 0.0498
    RiskPremium = 0.0462
    Shares = 516.470244
    StableGrowth = 0.025
    DurableReturn = 0.12
    TaxRate = 0.24
    AnnualFiniteTaxShield = 90.0
    LastTaxShieldYear = 14
    NOLBenefits = @(16,16,16,12,8,0,0,0,0,0)
    MinorityEarnings = 3.0
    PaidOutDividends = 227.0
    FY26NineMonthRevenue = 10126.0
    FY26QuarterFourCashFlow = 310.0
    DivestitureNetCash = 90.0
    OtherDatedCashUse = 0.0
    CurrentCashMinimum = 740.0
    CarryingDebt = 20769.0
    TotalAssets = 43735.0
    TotalLiabilities = 27504.0
    TotalEquity = 16231.0
    EquityPositions = 209.0
    AcquisitionClaim = 125.0
    FinancingHedgeAssets = 303.0
    FinancingHedgeLiabilities = 808.0
    Goodwill = 25002.0
    TangibleAndSoftware = 6222.0
    PurchasedSoftwareRemaining = 1750.0
    OtherAcquiredIntangibles = 4127.0
    Contracts = 1306.0
    TradeAndOtherReceivables = 2604.0
    ModelCurrentPrepaids = 1150.0
    ModelOperatingAccruals = 1900.0
    CurrentDeferredRevenue = 939.0
    SettlementAssets = 587.0
    SettlementLiabilities = 638.0
    PurchaseAmortization = @(900,840,795,755,700,650,550,410,210,67)
    RecoveryYear = 3
    RecoveryEBITDA = 3250.0
    RecoveryMultiple = 5.5
    RecoveryFaceDebt = 20350.0
    RecoveryCosts = 650.0
    RecoveryOtherClaims = 825.0
    RecoveryAssetProceeds = 150.0
}
# Core recurring, Core nonrecurring, Payments account, Payments transaction, Payments services,
# Payments nonrecurring, Capital Markets recurring, Capital Markets nonrecurring and Corporate.
$RevenueNames = @('CoreRecurring','CoreNon','PayAccount','PayTxn','PayService','PayNon','MarketRecurring','MarketNon','Other')
$FY26Revenue = @(3700,520,2100,2250,1010,300,2520,746,329)
$FY27Revenue = @(3840,380,2195,2310,1000,210,2646,575,245)

# Segment cash operating costs using direct / personnel / infrastructure / shared and other as % of sales.
# These rates include ordinary SBC, which the schedule separately identifies within personnel.
$CashCostStart = @(
    @(0.110,0.290,0.062,0.090),
    @(0.197,0.237,0.065,0.049),
    @(0.075,0.226,0.028,0.157)
)
$CashCostMature = @(
    @(0.111,0.275,0.063,0.090),
    @(0.197,0.222,0.065,0.052),
    @(0.075,0.222,0.030,0.152)
)
$CapexStart = @(0.111,0.086,0.138)
$CapexMature = @(0.120,0.112,0.120)
$RegularAmortStart = @(0.086,0.082,0.086)
$RegularAmortMature = @(0.080,0.075,0.078)
$ContractAddStart = @(0.034,0.027,0.034)
$ContractAddMature = @(0.039,0.033,0.039)
$ContractAmortStart = @(0.031,0.027,0.034)
$ContractAmortMature = @(0.030,0.025,0.031)
$CorporateGrossCostStart = 875.0
$CorporateMarginMature = 0.043
$CorporateCapex = 30.0
$CorporateAmortization = 20.0
$CorporateReinvestment = 5.0
$OperatingCostShock = @(0.0365,0.0395,0.0365)
$StableCycleCost = 0.0055
$Cycle = @{ Year = 3; CoreRecurring = 0.994; CoreNon = 0.82; PayAccount = 0.994; PayTxn = 0.960; PayService = 0.99; PayNon = 0.80; MarketRecurring = 0.992; MarketNon = 0.73; Other = 1.0 }

# Revenue drivers in percent, periods 2 through 10. Attrition is netted into the count/volume drivers.
# P1Shift is a dollar adjustment to FY27 inputs, in RevenueNames order.
# CostPremium changes segment cost rates by the mature period, in segment order.
$Cases = @(
    @{
        ID='A'; Name='Managed Renewal'; Probability=0.50; Target5=16200; Target10=20000; Durable=$true
        P1Shift=@(0,0,0,0,0,0,0,0,0)
        CoreAccounts=@(4.1,4.3,4.2,4,3.9,3.6,3.4,3.2,2.8); CoreYield=1.35
        CoreNon=@(1,1,2,2,2,2,2,2,2)
        PayAccounts=@(3.6,4,4,4,3.8,3.5,3.2,3,2.7); PayAccountYield=0.75
        CardVolume=@(5.2,5.4,5.4,5.2,5,4.8,4.6,4.3,3.9); CardYield=@(-0.6,-0.6,-0.6,-0.6,-0.6,-0.6,-0.6,-0.6,-0.6)
        PayService=@(5,5,5,5,4.5,4.5,4,4,3.5); PayNon=@(0,1,2,2,2,2,2,2,2)
        MarketRecurring=@(6.0,6.1,6.3,6.0,5.6,5.2,4.8,4.5,4.1); MarketNon=@(-4,-3,-1,0,1,1,2,2,2)
        CostPremium=@(0.000,0.000,0.000); CapitalPremium=@(0,0,0); CorporatePremium=0.000
        Integration=@(365,235,145,90,60,45,35,30,25,25)
        Rates=@(0.046,0.048,0.053,0.052,0.054,0.055,0.056,0.057,0.057,0.057)
        DebtCap=@(3.64,3.62,3.70,3.63,3.60,3.60,3.60,3.60,3.60,3.60)
    },
    @{
        ID='B'; Name='Integrated Adoption'; Probability=0.20; Target5=18000; Target10=25500; Durable=$true
        P1Shift=@(20,0,10,15,10,0,10,0,0)
        CoreAccounts=@(6.8,7.4,8,7.6,7.4,7,6,5,2.4); CoreYield=2.0
        CoreNon=@(3,4,5,4,4,4,3,3,3)
        PayAccounts=@(6.3,7.1,7.5,7.4,7.0,6.7,6.3,5.4,3); PayAccountYield=1.25
        CardVolume=@(8,8.5,9,8.7,8.4,8,7.5,6,4.3); CardYield=@(0.15,0.2,0.25,0.3,0.25,0.2,0.15,0.1,-0.15)
        PayService=@(9.5,10,11,10,10,9.0,8.3,7.3,4.6); PayNon=@(3,4,4,4,3,3,3,3,2)
        MarketRecurring=@(7.3,8,8.7,8.5,8.4,7.8,7.3,6.2,4.5); MarketNon=@(-2,-2,0,2,2,2,2,2,2)
        CostPremium=@(-0.017,-0.021,-0.010); CapitalPremium=@(0.004,0.006,0.006); CorporatePremium=-0.004
        Integration=@(425,305,225,145,95,65,50,40,35,35)
        Rates=@(0.046,0.048,0.052,0.051,0.052,0.053,0.053,0.054,0.054,0.054)
        DebtCap=@(3.64,3.60,3.70,3.62,3.60,3.60,3.60,3.60,3.60,3.60)
    },
    @{
        ID='C'; Name='Portable Workflows'; Probability=0.15; Target5=12500; Target10=14300; Durable=$false
        P1Shift=@(-25,-20,-10,-15,-7,-5,-10,-5,0)
        CoreAccounts=@(-2.5,-3.8,-3.1,-1.1,0.0,0.8,1.4,1.5,1.5); CoreYield=-0.15
        CoreNon=@(-6,-6,-5,-2,0,1,1,2,2)
        PayAccounts=@(-1,-2.7,-2.9,-1.8,-0.5,0.4,1.4,1.8,2.0); PayAccountYield=-0.35
        CardVolume=@(2.2,1.0,0.7,1.4,2.5,3.2,3.9,4.0,3.8); CardYield=@(-2.6,-2.8,-2.6,-2.1,-1.4,-1.0,-0.7,-0.6,-0.6)
        PayService=@(-0.5,-1.0,-1.0,0.7,2.0,3.0,3.7,3.9,3.6); PayNon=@(-9,-8,-5,-3,0,1,1,1,2)
        MarketRecurring=@(2.0,2.3,3.0,4.2,4.7,4.8,4.6,4.4,3.8); MarketNon=@(-6,-4,-2,0,2,2,2,2,2)
        CostPremium=@(0.044,0.050,0.026); CapitalPremium=@(-0.001,-0.001,-0.003); CorporatePremium=0.003
        Integration=@(415,300,310,235,145,82,55,42,36,36)
        Rates=@(0.048,0.052,0.061,0.063,0.065,0.065,0.064,0.062,0.061,0.061)
        DebtCap=@(3.65,3.65,4.15,3.90,3.72,3.68,3.65,3.65,3.65,3.65)
    },
    @{
        ID='D'; Name='Card Rail Substitution'; Probability=0.08; Target5=14250; Target10=17000; Durable=$true
        P1Shift=@(0,0,0,-10,5,0,0,0,0)
        CoreAccounts=@(3.6,3.6,3.7,3.6,3.5,3.4,3.1,2.9,2.6); CoreYield=1.15
        CoreNon=@(0,0,1,1,1,1,1,1,1)
        PayAccounts=@(1.3,0.6,0.6,0.9,1.4,1.9,2.0,2.1,2.2); PayAccountYield=0.15
        CardVolume=@(0,-1.2,-1.8,-1.4,0,1.3,2.3,2.7,2.8); CardYield=@(-2.0,-2.3,-2.4,-2.2,-1.8,-1.4,-1.3,-1.2,-1.2)
        PayService=@(2.8,3.1,3.6,3.7,4.5,4.7,4.6,4.3,3.8); PayNon=@(-1,-2,-3,-3,-1,1,1,1,1)
        MarketRecurring=@(5.4,5.5,5.7,5.4,5.1,4.7,4.4,4.2,3.9); MarketNon=@(-4,-3,-1,0,1,1,2,2,2)
        CostPremium=@(0.003,0.063,0.004); CapitalPremium=@(0,0.006,0); CorporatePremium=0.002
        Integration=@(375,250,175,125,77,58,50,41,38,38)
        Rates=@(0.047,0.049,0.057,0.057,0.059,0.061,0.061,0.060,0.059,0.059)
        DebtCap=@(3.64,3.64,4.05,3.83,3.68,3.65,3.65,3.65,3.65,3.65)
    },
    @{
        ID='E'; Name='Integration Reset'; Probability=0.05; Target5=15500; Target10=19000; Durable=$true
        P1Shift=@(-5,-10,0,0,-10,-5,0,0,0)
        CoreAccounts=@(2.9,3.2,3.7,3.7,3.7,3.5,3.2,3.0,2.7); CoreYield=1.15
        CoreNon=@(-3,-2,-1,0,1,2,2,2,2)
        PayAccounts=@(2.0,2.2,2.8,3.2,3.5,3.4,3.1,2.9,2.6); PayAccountYield=0.6
        CardVolume=@(4.5,4.5,4.7,4.7,4.5,4.4,4.2,4.0,3.7); CardYield=@(-0.7,-0.7,-0.7,-0.7,-0.7,-0.7,-0.7,-0.7,-0.7)
        PayService=@(2.0,2.5,3.0,3.3,4.1,4.2,4.1,3.7,3.4); PayNon=@(-5,-5,-1,1,1,2,2,2,2)
        MarketRecurring=@(5.4,5.5,5.7,5.6,5.3,5.0,4.7,4.4,4.0); MarketNon=@(-4,-3,-1,0,1,1,2,2,2)
        CostPremium=@(0.019,0.030,0.006); CapitalPremium=@(0.005,0.008,0); CorporatePremium=0.008
        Integration=@(525,430,375,235,130,82,57,47,40,40)
        Rates=@(0.047,0.051,0.060,0.059,0.060,0.061,0.060,0.059,0.059,0.059)
        DebtCap=@(3.64,3.64,4.05,3.85,3.70,3.65,3.65,3.65,3.65,3.65)
    }
)
