# USD millions and millions of common shares, except dates, ratios and indexes.
$ModelInputs = [ordered]@{
    ValuationDate = [datetime]'2026-12-16'
    Treasury = [decimal]0.0490
    Premium = [decimal]0.0462
    Shares = [decimal]198.824759
    BasicShares = [decimal]197.824759
    Growth = [decimal]0.025
    CycleDepth = [decimal]0.1221
    ReferenceCycleDepth = [decimal]0.1221
    FadeStart = 7
    BaseTax = [decimal]0.260
    LossShield = [decimal]20
    OperatingCash = [decimal]250
    TrappedCash = [decimal]0
    EastonRecovery = [decimal]0.85
    StubSalesElapsed = [decimal]0.59
    StubCashElapsed = [decimal]0.60
    StubCapexElapsed = [decimal]0.51
    ExtraStubUses = [decimal]0
    Q4Interest = [decimal]57
    Q4MerchRate = [decimal]0.429
    Q4OccupancyRate = [decimal]0.147
    Q4SellingRate = [decimal]0.140
    Q4MarketingRate = [decimal]0.040
    Q4GandAExSBCRate = [decimal]0.066
    Q4SBCRate = [decimal]0.004
    Q4SalesChange = [decimal]-0.0375
    PriorQ4Sales = [decimal]2724
    Ytd26 = [decimal[]](3363,827,221,58)
    Q4NonStore = [decimal[]](585,88,27)
    Q4Capex = [decimal]60
    Q4Da = [decimal]59
    Q4Tax = [decimal]0.257
    FCF26 = [decimal]600
    YtdCFO = [decimal]251
    YtdCapex = [decimal]155
    Dividend = [decimal]0.20
    OctCash = [decimal]318
    OctAR = [decimal]177
    OctInventory = [decimal]1281
    OctPrepaid = [decimal]139
    OctAP = [decimal]916
    OctAccrued = [decimal]601
    OctPPE = [decimal]1103
    OctROU = [decimal]996
    OctLease = [decimal]1112
    GoodwillAndName = [decimal]793
    OctDTA = [decimal]108
    OctDTL = [decimal]118
    OctOtherAssets = [decimal]93
    OctLongOther = [decimal]84
    EastonCurrent = [decimal]81
    EastonOther = [decimal]35
    FinanceLease = [decimal]24
    BondBook = [decimal]3367
    ReportedCommonEquity = [decimal]-1111
    Minority = [decimal]2
    StubInventory = [decimal]1000
    StubAP = [decimal]740
    ABLAvailable = [decimal]741
    ABLReserve = [decimal]75
    ABLRate = [decimal]0.060
    EligibleAR = [decimal]0.75
    EligibleFinishedGoods = [decimal]0.75
    NOLV = [decimal]0.55
    ARAdvance = [decimal]0.85
    InventoryAdvance = [decimal]0.90
    ARPartnerDays = [decimal]57
    StoreTrafficAdj = [decimal]0
    OwnDirectAdj = [decimal]0
    PartnerAdj = [decimal]0
    ProductRateAdj = [decimal]0
    # Evidence update: September 2026 BLS ECI Table 8 retail wages +3.4%,
    # or +2.9% excluding incentive-paid occupations. Model the latter for regular store labor.
    WageEscalator = [decimal]0.029
    OverheadEscalator = [decimal]0.023
    OverheadSavingsFactor = [decimal]1
    PruningSavingsFactor = [decimal]1
    CompetitiveSupportFactor = [decimal]1
    MarketingAdj = [decimal]0
    CapexAdj = [decimal]0
    DAndARate = [decimal]0.211
    StockDaysAdj = [decimal]0
    PayableDaysAdj = [decimal]0
    RefiAdj = [decimal]0
    SBC = [decimal]0.0043
    BOPurchaseFixed = [decimal]700
    BOPurchaseFlex = [decimal]286
    SellingFixed = [decimal]805
    HOFixed = [decimal]415
    HOVariable = [decimal]0.0036
    InvestmentRate = [decimal]0.023
    StorePrice = [decimal[]](0.010,0.013,-0.010,0.020,0.017,0.017,0.018,0.017,0.016,0.016)
    BasketUnits = [decimal[]](0,0,0,0.006,0.003,0.002,0.002,0.001,0,0)
    DirectShipMix = [decimal]0.025
    DirectShipGrowth = [decimal]0.005
    IntlRoyaltyMix = [decimal]0.25
    IntlNetPriceGrowth = [decimal]0.018
    DomesticWholesalePrice = [decimal]0.009
    BaselineSpace = [decimal]5.52
    BaselinePartners = [decimal]623
    BaselineUltaDoors = [decimal]600
    WholesaleStoreMix = [decimal]0.50
}

$Bonds = @(
    @{ Principal = [decimal]444; Coupon = [decimal]0.0525; Refi = 2 }
    @{ Principal = [decimal]232; Coupon = [decimal]0.0750; Refi = 3 }
    @{ Principal = [decimal]844; Coupon = [decimal]0.06625; Refi = 4 }
    @{ Principal = [decimal]284; Coupon = [decimal]0.0695; Refi = 7 }
    @{ Principal = [decimal]802; Coupon = [decimal]0.06875; Refi = 9 }
    @{ Principal = [decimal]575; Coupon = [decimal]0.0675; Refi = 10 }
    @{ Principal = [decimal]201; Coupon = [decimal]0.0760; Refi = 11 }
)

$Cases = [ordered]@{
    A = @{
        Name = 'Core Renewal'; Probability = [decimal]0.50; Size = [decimal[]](7700,8800)
        Space = [decimal[]](.007,.004,-.004,.006,.008,.006,.006,.004,.004,.004)
        Traffic = [decimal[]](-.017,-.008,0,.095,.017,.008,.010,.008,.007,.006)
        Orders = [decimal[]](.035,.038,0,.135,.045,.036,.034,.031,.028,.026)
        IntlDoors = [decimal[]](.075,.070,.02,.080,.069,.055,.051,.046,.041,.038)
        PartnerVelocity = [decimal[]](.015,.009,0,.030,.012,.006,.006,.005,.005,.004)
        UltaDoors = [decimal[]](.16,.13,0,.10,.08,.07,.04,.035,.030,.025)
        AmazonOrders = [decimal[]](.28,.20,0,.14,.10,.085,.078,.065,.05,.04)
        PartnerPrice = [decimal]0
        Product = [decimal[]](.410,.406,.418,.400,.398,.397,.397,.398,.400,.401)
        Marketing = [decimal[]](.043,.041,.040,.040,.039,.038,.038,.038,.038,.038)
        Projects = [decimal[]](55,48,10,52,58,51,47,44,42,40)
        FixedSavings = [decimal]55; LaborSavings = [decimal]0.055
        RecurringReinvestment = [decimal]0.018
        PruningSavings = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        PruningCharges = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        DebtRetirement = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        CycleRecovery = [decimal]1
        RefiRate = [decimal]0.070; StockDays = [decimal]120; PayDays = [decimal]90
        InventoryStress = [decimal]8; CreditHaircut = [decimal]1
    }
    B = @{
        Name = 'Wholesale Breakout'; Probability = [decimal]0.15; Size = [decimal[]](8600,11400)
        Space = [decimal[]](.009,.008,-.003,.008,.012,.010,.008,.007,.007,.005)
        Traffic = [decimal[]](-.007,.008,0,.115,.025,.019,.020,.015,.011,.005)
        Orders = [decimal[]](.065,.073,0,.17,.073,.066,.061,.052,.045,.031)
        IntlDoors = [decimal[]](.120,.115,.035,.12,.105,.095,.085,.077,.067,.043)
        PartnerVelocity = [decimal[]](.032,.042,0,.060,.028,.026,.022,.019,.015,.012)
        UltaDoors = [decimal[]](.32,.33,0,.37,.23,.16,.11,.084,.062,.050)
        AmazonOrders = [decimal[]](.63,.70,0,.50,.38,.31,.24,.19,.14,.075)
        PartnerPrice = [decimal]0.005
        Product = [decimal[]](.408,.402,.413,.395,.391,.389,.389,.389,.389,.391)
        Marketing = [decimal[]](.044,.044,.043,.045,.044,.043,.042,.042,.042,.042)
        Projects = [decimal[]](65,65,24,82,90,86,83,80,75,70)
        FixedSavings = [decimal]70; LaborSavings = [decimal]0.060
        RecurringReinvestment = [decimal]0.030
        PruningSavings = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        PruningCharges = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        DebtRetirement = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        CycleRecovery = [decimal]1
        RefiRate = [decimal]0.0675; StockDays = [decimal]123; PayDays = [decimal]89
        InventoryStress = [decimal]8; CreditHaircut = [decimal]1
    }
    C = @{
        Name = 'Franchise Erosion'; Probability = [decimal]0.30; Size = [decimal[]](6000,5800)
        Space = [decimal[]](-.007,-.014,-.032,-.024,-.018,-.021,-.018,-.011,-.006,0)
        Traffic = [decimal[]](-.049,-.039,0,.034,-.027,-.016,-.014,-.006,0,.001)
        Orders = [decimal[]](-.017,-.010,0,.049,.008,.005,.006,.009,.012,.014)
        IntlDoors = [decimal[]](.03,.02,-.01,.025,.014,.008,.006,.006,.006,.007)
        PartnerVelocity = [decimal[]](-.03,-.025,0,-.010,-.021,-.012,-.009,-.007,-.003,-.003)
        UltaDoors = [decimal[]](.10,.04,0,.025,0,-.015,-.015,0,0,.008)
        AmazonOrders = [decimal[]](.15,.08,0,.02,0,-.015,-.012,0,.008,.01)
        PartnerPrice = [decimal]-0.012
        Product = [decimal[]](.425,.432,.449,.431,.435,.435,.435,.435,.436,.435)
        Marketing = [decimal[]](.043,.044,.039,.042,.042,.041,.040,.040,.040,.040)
        Projects = [decimal[]](43,29,0,19,21,20,18,17,16,16)
        FixedSavings = [decimal]55; LaborSavings = [decimal]0.070
        RecurringReinvestment = [decimal]0
        PruningSavings = [decimal[]](0,55,105,165,230,270,305,340,365,380)
        PruningCharges = [decimal[]](0,15,25,22,15,8,0,0,0,0)
        DebtRetirement = [decimal[]](0,140,0,210,0,0,0,0,0,0)
        CycleRecovery = [decimal]0.80
        RefiRate = [decimal]0.0825; StockDays = [decimal]132; PayDays = [decimal]84
        InventoryStress = [decimal]13; CreditHaircut = [decimal]0
    }
}

$Distress = @{
    Name = 'Credit Restructuring'; Probability = [decimal]0.05
    ReceivableRecovery = [decimal]0.80; StockRecovery = [decimal]0.45
    PPERecovery = [decimal]0.35; IPProceeds = [decimal]275
    ProcessCosts = [decimal]125; PriorityAndOtherClaims = [decimal]300
}

# Pre-research ranges. Absolute shifts are applied to the driver shown, holding all others constant.
$Ranges = [ordered]@{
    ProductRateAdj      = [decimal[]](-.018,.019)
    StoreTrafficAdj     = [decimal[]](-.020,.018)
    Growth               = [decimal[]](.020,.035)
    WageEscalator        = [decimal[]](.017,.040)
    OverheadEscalator    = [decimal[]](.015,.037)
    OwnDirectAdj        = [decimal[]](-.020,.028)
    PartnerAdj          = [decimal[]](-.05,.085)
    MarketingAdj        = [decimal[]](-.005,.008)
    OverheadSavingsFactor = [decimal[]](.45,1.40)
    PruningSavingsFactor = [decimal[]](.70,1.18)
    CompetitiveSupportFactor = [decimal[]](.72,1.30)
    CapexAdj            = [decimal[]](-.004,.007)
    DAndARate           = [decimal[]](.18,.24)
    StockDaysAdj        = [decimal[]](-14,21)
    PayableDaysAdj      = [decimal[]](-14,8)
    ARPartnerDays       = [decimal[]](45,75)
    RefiAdj             = [decimal[]](-.009,.018)
    BaseTax             = [decimal[]](.245,.282)
    LossShield          = [decimal[]](0,45)
    OperatingCash       = [decimal[]](200,350)
    EastonRecovery      = [decimal[]](.60,1)
    StubCashElapsed     = [decimal[]](.42,.73)
    StubSalesElapsed    = [decimal[]](.50,.67)
    CycleDepth          = [decimal[]](.055,.165)
    SBC                 = [decimal[]](.0032,.0065)
    NOLV                 = [decimal[]](.35,.70)
}
