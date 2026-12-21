# Original stated input literals from 02-model-dcf.ps1. No calculation functions.
$treasury = [decimal]0.0498
$riskPremium = [decimal]0.0462
$baseRate = $treasury + $riskPremium
$shares = [decimal]155.912399
$base = [ordered]@{
    TerminalGrowth = [decimal]0.02
    LegacyPrice = [decimal]1
    LaunchScale = [decimal]1
    NewMarginFade = [decimal]0.110
    ManufacturingSavings = [decimal]105
    CashTaxRate = [decimal]0.20
    WorkingCapitalIntensity = [decimal]1
    DebtCost = [decimal]0
    RefinanceCapacity = [decimal]1
    LegacyCashSpend = [decimal]1
    IndiaReceipts = [decimal]185
    NewarkNet = [decimal]0
    AvailableForeignCash = [decimal]0
    SustainingCapex = [decimal]1
    SGAndA = [decimal]1.15
    ResearchExpense = [decimal]1
    TaxCreditUse = [decimal]1
    CycleDepth = [decimal]0.10
    DefaultAssetValue = [decimal]3050
}

# Endpoints are set independently by input economics, before ranking. For example
# an input of 1.08 for LegacyPrice is a cumulative realized price delta, not a
# standard percentage band applied to every driver.
$ranges = [ordered]@{
    TerminalGrowth = @(0.0125,0.0275)
    LegacyPrice = @(0.90,1.08)
    LaunchScale = @(0.68,1.28)
    NewMarginFade = @(0.065,0.150)
    ManufacturingSavings = @(45,200)
    CashTaxRate = @(0.155,0.255)
    WorkingCapitalIntensity = @(0.82,1.28)
    DebtCost = @(-0.01,0.0175)
    RefinanceCapacity = @(0.82,1.14)
    LegacyCashSpend = @(0.80,1.35)
    IndiaReceipts = @(100,225)
    NewarkNet = @(0,75)
    AvailableForeignCash = @(0,175)
    SustainingCapex = @(0.80,1.40)
    SGAndA = @(1.04,1.22)
    ResearchExpense = @(0.93,1.15)
    TaxCreditUse = @(0,2)
    CycleDepth = @(0.075,0.13)
    DefaultAssetValue = @(2300,4200)
}
$quarter = [ordered]@{
    Days = 92; Elapsed = 80; Revenue = 1090; EBITDA = 220; DA = 39; Interest = 75
    Tax = 12; Restructuring = 64.9; Environmental = 23; Capex = 20.3
    CompanyFCF = 38.9; DividendPaid = 12.6
    # Normalized receipts by cohort, no commercial-business revenue from India.
    Branded = 645; Partner = 169; New = 130; Other = 146
    ManufacturingCash = 615; SellingCash = 182; ResearchCash = 66; SBC = 7
}
$sep = [ordered]@{
    Cash = 735.8; ForeignCash = 486.1; CashMinimum = 150; NonOperatingInvestment = 21
    Debt = 4177.7; Equity = 9.5; DeferredTaxAssets = 435; Env = 679.1; Pension = 19.8
    AR = 1723.1; Inventory = 1326.5; Payables = 723.9
    Advances = 67.8; Rebates = 811.9; CreditGuarantees = 51.6
    Property = 491.9; Intangibles = 1995.9; HeldForSale = 282.6; CortevaAdvance = 200
}
$estate = @{ Cash=300; PriorityRefund=200; Fees=80; Environmental=300; PriorityAndOperating=170; ResolutionPeriod=2 }

# Revenue is physical volume expressed at a common reference price for each
# cohort, in USDm. Annual unit realization and the stock/replenishment cycle
# are applied separately. P5 is the local trough; values below are ex-cycle.
$cases = [ordered]@{
    A = @{
        Probability=0.45; Name='Portfolio Reset'
        Branded=@(1880,1920,1990,2010,2020,2040,2070,2110,2150,2190)
        Partner=@(590,550,545,550,550,560,570,580,590,595)
        Fluindapyr=@(245,295,340,360,390,405,410,422,425,430)
        Isoflex=@(91,155,215,230,255,278,290,303,318,325)
        Dodhylex=@(55,95,132,160,190,224,244,260,270,282)
        Rimisoxafen=@(0,20,70,105,120,177,205,232,255,274)
        Other=@(430,433,438,440,450,454,467,482,491,509)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=378; RD=240; Ramp=0.00; PricePenalty=0.00; FixedPenalty=0
        CashCostOfDebt=@(.069,.071,.073,.074,.074,.073,.072,.071,.071,.071)
        WC=0.285; Capex=@(66,75,85,92,85,97,105,115,125,125)
        IP=@(4,6,8,10,8,12,16,20,24,26)
        Credit=@(11,15,17,16,14,11,9,6,0,0)
        Prepay=@(0,0,15,25,30,35,35,35,25,0)
        Refi=@(6.25,4.45,3.70,3.50,3.85,3.50,3.35,3.25,3.20,3.20)
    }
    B = @{
        Probability=0.20; Name='Program Adoption'
        Branded=@(1880,1950,2050,2100,2120,2190,2270,2350,2410,2450)
        Partner=@(600,570,600,610,620,630,650,655,660,665)
        Fluindapyr=@(255,330,415,465,515,558,585,615,640,652)
        Isoflex=@(100,185,260,325,385,442,495,538,564,578)
        Dodhylex=@(55,125,210,280,330,400,442,468,495,505)
        Rimisoxafen=@(0,45,145,220,325,425,490,552,602,630)
        Other=@(430,438,445,462,470,493,520,527,539,550)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=390; RD=252; Ramp=0.014; PricePenalty=0.00; FixedPenalty=5
        CashCostOfDebt=@(.069,.070,.070,.068,.067,.065,.064,.064,.064,.064)
        WC=0.278; Capex=@(72,92,107,122,120,140,147,155,165,165)
        IP=@(7,11,17,23,25,29,31,34,36,38)
        Credit=@(13,19,22,22,19,15,12,8,0,0)
        Prepay=@(0,10,30,35,40,45,40,0,0,0)
        Refi=@(6.25,4.45,3.70,3.15,3.30,3.00,2.90,2.80,2.75,2.75)
    }
    C = @{
        Probability=0.15; Name='Protection Bypassed'
        Branded=@(1810,1760,1680,1670,1640,1660,1690,1720,1740,1770)
        Partner=@(555,490,470,455,445,450,460,468,473,480)
        Fluindapyr=@(210,220,223,211,204,212,215,219,220,223)
        Isoflex=@(78,92,100,99,100,104,107,111,112,114)
        Dodhylex=@(45,54,57,57,60,63,65,66,68,70)
        Rimisoxafen=@(0,4,12,18,25,27,29,30,32,33)
        Other=@(423,420,411,409,412,414,430,444,455,470)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=356; RD=225; Ramp=-0.008; PricePenalty=0.023; FixedPenalty=-25
        CashCostOfDebt=@(.071,.085,.089,.086,.084,.081,.079,.078,.078,.078)
        WC=0.30; Capex=@(60,62,65,67,63,69,76,81,85,85)
        IP=@(4,5,5,6,6,8,10,12,12,14)
        Credit=@(8,7,7,5,5,4,3,0,0,0)
        Prepay=@(0,0,60,10,15,20,25,25,25,20)
        Refi=@(6.25,4.80,4.00,3.70,4.05,3.65,3.45,3.40,3.35,3.35)
    }
    D = @{ Probability=0.15; Name='Creditor Restructuring' }
    E = @{
        Probability=0.05; Name='India Retained'
        Branded=@(1880,1920,1990,2010,2020,2040,2070,2110,2150,2190)
        Partner=@(590,550,545,550,550,560,570,580,590,595)
        Fluindapyr=@(245,295,340,360,390,405,410,422,425,430)
        Isoflex=@(91,155,215,230,255,278,290,303,318,325)
        Dodhylex=@(55,95,132,160,190,224,244,260,270,282)
        Rimisoxafen=@(0,20,70,105,120,177,205,232,255,274)
        Other=@(430,433,438,440,450,454,467,482,491,509)
        India=@(112,137,154,161,169,176,184,190,196,203)
        SGFixed=397; RD=246; Ramp=-0.002; PricePenalty=0; FixedPenalty=6
        CashCostOfDebt=@(.070,.075,.078,.079,.078,.077,.076,.075,.075,.075)
        WC=0.305; Capex=@(72,81,89,97,91,103,112,122,129,129)
        IP=@(5,7,9,11,10,13,17,21,25,27)
        Credit=@(11,15,17,16,14,11,9,6,0,0)
        Prepay=@(0,0,15,25,30,35,35,35,25,0)
        Refi=@(6.25,4.55,3.75,3.55,3.85,3.50,3.35,3.25,3.20,3.20)
    }
}

$priceBranded = @(1,.975,.952,.935,.920,.910,.905,.903,.902,.901)
$pricePartner = @(1,.94,.91,.90,.90,.90,.90,.90,.90,.90)
$priceNew = @(1,1.02,1.02,1.02,1.01,1,.99,.984,.980,.976)
$cycle = @(0,0,0,.044,.10,.071,.041,.008,0,0)
$savingRamp = @(.24,.57,.83,.93,1,1,1,1,1,1)
$phase = @(0,.21,.43,.64,.80,.89,.95,.98,1,1)
$licenseFade = @(0,0,0,0,0,.12,.24,.50,.76,1)
$debtReprice = @(0.20,0.40,0.55,0.60,0.85,0.90,0.94,0.97,1,1)
$assetDA = @(59,61,62,62,60,61,63,64,66,68)
$purchasedAmortization = @(72,71,67,66,64,59,56,53,50,47)
$remediation = @(69,66,63,58,54,49,45,40,37,33)
$pensionRunoff = @(4,4,4,3.8,2.2,0,0,0,0,0)
$transition = @(80,31,14,6,3,0,0,0,0,0)
$creditCollectionExposure = @(55,35,10,0,0,0,0,0,0,0)
$creditSettlement = [decimal]100


