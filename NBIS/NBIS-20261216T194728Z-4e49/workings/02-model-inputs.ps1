# Inputs in USD billions except shares (billions), capacity (MW), prices and ratios.
$Inputs = [ordered]@{
    Treasury = [decimal]0.0484
    ERP = [decimal]0.0462
    Growth = [decimal]0.030
    Shares = [decimal]0.326197152
    CashSept = [decimal]7.4256
    RestrictedSept = [decimal]1.2155
    ReportDebt = [decimal]14.1908
    PrincipalSept = [decimal]16.5060 # Note 12 face plus the $28m current debt difference at carrying
    PPESept = [decimal]19.3419
    CapitalPayableSept = [decimal]0.3836
    IntangibleSept = [decimal]0.0819
    GoodwillSept = [decimal]0.6057
    LeaseAssetSept = [decimal]2.1343
    LeaseLiabilitySept = [decimal]1.8815
    CurrentAssetsSept = [decimal]13.1604
    OtherLongAssetsSept = [decimal]1.7765
    AccrualsSept = [decimal]0.7790
    TaxesPayableSept = [decimal]0.0684
    OtherLongLiabilitiesSept = [decimal]0.2287
    AcquisitionClaimsSept = [decimal]0.0498
    SafeClaim = [decimal]0.1771
    DeferredTaxLiabilitySept = [decimal]0.0117
    DeferredSept = [decimal]9.4092
    CashFloor = [decimal]2.500
    Portfolio = [decimal]1.250
    Year2026Revenue = [decimal]3.050
    Year2026Capex = [decimal]27.000
    NineMonthsRevenue = [decimal]1.9621
    NineMonthsCapex = [decimal]15.4307
    StubOperatingBeforeWC = [decimal]0.100 # cash operating result inclusive of cash interest/tax
    StubAdvanceInflow = [decimal]5.100
    StubOtherWC = [decimal]0.350
    StubSiteLoan = [decimal]0.2306
    StubCitiDraw = [decimal]2.500
    StubOrdinaryDebtPaydown = [decimal]0.045
    StubAccretion = [decimal]0.040
    StubDandA = [decimal]0.480
    StubInferize = [decimal]0.050
    PriceFactor = [decimal]1.00
    OwnedMWFactor = [decimal]1.00
    VintageCost = [decimal]30.0
    FleetLife = [decimal]5.0
    GrowthMWCost = [decimal]34.0
    DirectSiteCost = [decimal]4.00 # $m/MW-year excluding power and depreciation
    PowerPrice = [decimal]78.0 # $/MWh, expressed as blended delivered price
    GPUPerMW = [decimal]520
    PartnerFee = [decimal]1.75 # $m per partner MW-year, revenue legally earned by NBIS
    PlatformPartnerFactor = [decimal]1.00
    PlatformManagedFactor = [decimal]1.00
    MerchantUtilFactor = [decimal]1.00
    OverheadSpread = [decimal]0.00
    ReceivableFloor = [decimal]0.145
    AdvanceFactor = [decimal]1.00
    TaxRate = [decimal]0.245
    UsableOpeningNOL = [decimal]0.450
    InterestLong = [decimal]0.065
    MaintenanceRatio = [decimal]0.96
    TerminalFade = [decimal]1.00
    RecoveryGross = [decimal]1.70 + [decimal]1.80 + [decimal]9.20 + [decimal]2.30 + [decimal]1.10 # cash, collections, hardware, sites and portfolio
    SaleRecoveryFactor = [decimal]1.00
}

$Probabilities = [ordered]@{ A = [decimal]0.35; B = [decimal]0.20; C = [decimal]0.20; D = [decimal]0.10; E = [decimal]0.05; F = [decimal]0.10 }
$Cases = [ordered]@{
    A = @{
        Name = 'Independent Compute'; Fiscal2027Capex = 42.5; Prefade = 5; CapacityCost = 1.00; Util = .77; TokenIntensity = .80; FacilityPenalty = 0.00
        Dedicated = @(535,850,1038,1174,1230,1340,1490,1660,1800,1960,2130,2300,2460,2590,2720,2840,2960,3070,3170,3250)
        Merchant = @(115,180,230,295,350,435,520,620,720,810,920,1030,1140,1250,1360,1460,1560,1645,1720,1780)
        Partners = @(80,100,140,180,250,320,400,450,520,600,680,760,840,910,980,1045,1110,1170,1225,1270)
        Advances = @(23,28,30,28,25,23,21,20,19,18,17,17,17,17,17,17,17,17,17,17)
        ExitCost = @(0,0,0,0,0,0,0,0,0,0)
        SupplementalCapex = @(0,7.0,3.0,1.0,0,0,0,0,0,0)
    }
    B = @{
        Name = 'Managed Platform'; Fiscal2027Capex = 44.0; Prefade = 6; CapacityCost = .91; Util = .83; TokenIntensity = 2.90; FacilityPenalty = 0.00
        Dedicated = @(535,905,1167,1382,1500,1690,1900,2110,2310,2500,2700,2890,3070,3240,3400,3540,3670,3795,3900,3990)
        Merchant = @(115,220,310,430,520,650,760,900,1030,1200,1390,1590,1790,1990,2180,2370,2550,2700,2835,2950)
        Partners = @(80,260,590,950,1450,2000,2450,2900,3400,3950,4550,5200,5850,6460,7070,7650,8200,8700,9140,9500)
        Advances = @(25,31,35,36,35,33,32,31,30,29,29,29,29,29,29,29,29,29,29,29)
        ExitCost = @(0,0,0,0,0,0,0,0,0,0)
        SupplementalCapex = @(0,10.0,3.0,1.5,0,0,0,0,0,0)
    }
    C = @{
        Name = 'Buyer Insourcing'; Fiscal2027Capex = 41.0; Prefade = 4; CapacityCost = 1.02; Util = .70; TokenIntensity = .60; FacilityPenalty = .14
        Dedicated = @(535,795,821,785,730,695,680,675,679,710)
        Merchant = @(115,160,195,225,245,237,231,228,229,239)
        Partners = @(80,90,100,120,140,160,180,200,220,230)
        Advances = @(22,25,21,17,13,9,7,5,4.7,4.8)
        ExitCost = @(0,0,.25,.55,.66,.47,.22,.10,.04,0)
        SupplementalCapex = @(0,4.0,1.0,0,0,0,0,0,0,0)
        BookSales = @(0,1.5,4.5,6,6,6,4,3.5,2,0)
        SaleRecovery = .78
    }
    D = @{
        Name = 'Site Retrenchment'; Fiscal2027Capex = 18.0; Prefade = 5; CapacityCost = 1.12; Util = .69; TokenIntensity = .55; FacilityPenalty = .26
        Dedicated = @(354,375,340,320,315,335,363,385,410,433)
        Merchant = @(95,107,114,128,143,156,169,181,192,201)
        Partners = @(55,65,75,90,105,115,128,145,155,165)
        Advances = @(13.5,11.7,9.5,7.6,6,4.8,4.1,3.4,2.9,2.75)
        ExitCost = @(1.25,1.05,.58,.36,.22,.12,.07,.04,.02,0)
        SupplementalCapex = @(0,2.0,.7,0,0,0,0,0,0,0)
        BookSales = @(2,6,7,6,4,3,2,1,0.5,0)
        SaleRecovery = .65
    }
    F = @{
        Name = 'Demand Repricing'; Fiscal2027Capex = 33.5; Prefade = 4; CapacityCost = 1.04; Util = .64; TokenIntensity = .48; FacilityPenalty = .20
        Dedicated = @(535,727,694,601,540,518,504,510,531,559)
        Merchant = @(113,132,164,189,204,200,193,191,200,210)
        Partners = @(80,95,105,120,130,140,145,153,162,170)
        Advances = @(21.5,22,18,14,10,8,6,4.8,3.5,3.0)
        ExitCost = @(0,.25,.50,.66,.54,.35,.22,.10,.04,0)
        SupplementalCapex = @(0,3.5,.45,0,0,0,0,0,0,0)
        BookSales = @(0,3,6,8,8,7,5,3,2,0)
        SaleRecovery = .55
    }
}

$DedicatedRates = [decimal[]](18.8,20.5,20.1,19.9,20.0,19.2,18.5,17.9,17.4,16.9,16.6,16.3,16.0,15.8,15.7,15.65,15.65,15.7,15.75,15.82)
$MerchantRates = [decimal[]](4.65,4.55,4.35,4.13,4.02,3.90,3.79,3.69,3.61,3.55,3.49,3.45,3.40,3.36,3.33,3.31,3.30,3.30,3.30,3.31)
$VintageCostFactors = [decimal[]](1,.995,.965,.942,.915,.89,.87,.85,.83,.82,.81,.80,.795,.79,.785,.78,.78,.78,.78,.78)
$SecularPriceFactors = [decimal[]](1,1,.95,.88,.83,.80,.79,.79,.80,.81)

# Each range changes one primitive. Bounds come from the early evidence and operating mechanics.
$Ranges = [ordered]@{
    PriceFactor = @(0.84,1.11)
    OwnedMWFactor = @(0.80,1.14)
    VintageCost = @(25.0,38.0)
    FleetLife = @(4.0,6.0)
    GrowthMWCost = @(25.0,42.0)
    DirectSiteCost = @(3.65,5.35)
    PartnerFee = @(0.80,3.40)
    PlatformPartnerFactor = @(0.68,1.18)
    PlatformManagedFactor = @(0.60,1.23)
    MerchantUtilFactor = @(0.89,1.08)
    OverheadSpread = @(-0.010,0.020)
    ReceivableFloor = @(0.11,0.20)
    AdvanceFactor = @(0.65,1.16)
    StubAdvanceInflow = @(3.6,6.35)
    StubCitiDraw = @(0,3.5)
    InterestLong = @(0.055,0.0875)
    MaintenanceRatio = @(0.87,1.10)
    Growth = @(0.018,0.038)
    TaxRate = @(0.21,0.275)
    Portfolio = @(0.78,1.60)
    PowerPrice = @(55.0,110.0)
    RecoveryGross = @(12.0,22.0)
    SaleRecoveryFactor = @(0.62,1.17)
}
