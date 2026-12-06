# USD millions, millions of Class A shares, and basis points for fiscal-year ratios.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$shares = [decimal]536.420
$valuationDate = [datetime]'2026-11-30'
$convertMaturity = [datetime]'2028-03-15'
$termB1Maturity = [datetime]'2032-03-04'
$termB2Maturity = [datetime]'2033-08-25'

# September 30, 2026 Form 10-Q, balance sheet and Notes 5, 12 and 13.
$balance = @{
    Cash = [decimal]1100.921; Restricted = [decimal]11.402; UsersCash = [decimal]557.020
    Receivables = [decimal]100.449; Prepaid = [decimal]121.519
    Property = [decimal]90.734; Intangibles = [decimal]809.503; Goodwill = [decimal]1597.647
    LeaseAssets = [decimal]76.790; Investments = [decimal]46.572; Deposits = [decimal]98.839
    Payables = [decimal]858.953; UsersLiability = [decimal]1029.824; OtherCurrent = [decimal]17.997
    LeaseLiability = [decimal]89.727; LongTax = [decimal]100.079; OtherLong = [decimal]141.700
    DebtCarrying = [decimal]2193.480; BookEquity = [decimal]179.636; TotalAssets = [decimal]4611.396
    TermOne = [decimal]591; TermTwo = [decimal]700; Convert = [decimal]945
    TermOneRate = [decimal]0.0554; TermTwoRate = [decimal]0.0567
    Revolver = [decimal]750; Letters = [decimal]11.9; SpringingUse = [decimal]0.40
    UnfundedInvestments = [decimal]20.1
}

# Q4 2026 anchors. Midpoints are issuer guidance on November 5, not realized values.
$interim = @{
    Revenue = [decimal]4418.374; AdjustedEBITDA = [decimal]-34.449
    SportsRevenue = [decimal]2770.062; Casino = [decimal]1384.153; Other = [decimal]264.159
    SportsVolume = [decimal]41242.267; PredictionRevenue = [decimal]15
}
# Q3 earnings presentation slide 6, January–September consumer-volume bars, annualized USD millions.
$predictionVolumeBars = [decimal[]](300,400,700,1000,1300,2800,3600,3400,7000)
$stub = @{
    FYRevenue = [decimal]6450; FYAdjustedEBITDA = [decimal]225
    SportsHandle = [decimal]18500; SportsTake = [decimal]0.078; Casino = [decimal]490; Predictions = [decimal]20
    SportsGross = [decimal]0.40; CasinoGross = [decimal]0.48; PredictionsGross = [decimal]0.50; OtherGross = [decimal]0.50
    Technology = [decimal]145; Overhead = [decimal]180; DA = [decimal]80; SBC = [decimal]90
    Capex = [decimal]52; Access = [decimal]4; CashTax = [decimal]5
    OctoberNovemberShare = [decimal]0.60; WCRelease = [decimal]30; Withholding = [decimal]20
    Buybacks = [decimal]0; OtherCashMovement = [decimal]0
}
$december = @{
    Sports = [decimal]0.15; Casino = [decimal]0.095; Predictions = [decimal]0.145; Other = [decimal]0.09
    Marketing = [decimal]0.12; Technology = [decimal]1/12; Overhead = [decimal]1/12
    DA = [decimal]1/12; SBC = [decimal]1/12; Capex = [decimal]1/12; Access = [decimal]1/12
}
$operations = @{
    MinimumCash = [decimal]650; IncrementalCashRatio = [decimal]0.02
    NoncashCurrentAssetRatio = [decimal]0.035; RevolverUndrawnFee = [decimal]0.003125
    BaseTtmRevenue = [decimal]6407.567; PreFadeYear = 5
    FederalRate = [decimal]0.21; OtherTaxRate = [decimal]0.05; TaxFloor = [decimal]8
    FederalPre2018Nol = [decimal]600; FederalNol = [decimal]3700; FederalNolLimit = [decimal]0.80
    StateNol = [decimal]900; StateNolLimit = [decimal]0.50; StateNolAnnualExpiry = [decimal]75
    FederalCredits = [decimal]25; FederalAnnualCredit = [decimal]6
    StateCredits = [decimal]5; StateAnnualCredit = [decimal]0.75
    ContingentSettlement = [decimal[]](15,13.993,0,0,0,0,0,0,0,0)
}

# FY2027–FY2036 arrays. Casino yield change is applied to a FY2026 index of 100.
# Prediction margin is net fee/market making revenue after incentives classified in revenue.
# Product gross ratios include direct D&A and SBC. Consolidated D&A and SBC are memorandum lines.
$scenarios = [ordered]@{
    A = @{
        Name = 'Exchange Franchise'; Probability = [decimal]0.15; G = [decimal]0.030; R = [decimal]0.120
        SportsGrowth = 900,800,750,700,600,500,450,400,350,330
        SportsTake = 725,755,780,800,800,795,790,785,780,780
        CasinoGrowth = 1050,1120,1000,900,750,650,550,450,380,330
        CasinoYield = 45,40,35,25,20,0,0,0,0,0
        OtherGrowth = 500,500,450,400,350,350,300,300,300,300
        PredictionInitial = 10400; PredictionGrowth = 0,3800,2900,2300,1700,1200,900,600,500,320
        PredictionTake = 680,660,640,620,610,600,600,590,590,590
        SportsGross = 4000,4150,4280,4370,4420,4400,4380,4360,4350,4350
        CasinoGross = 4900,5000,5050,5100,5150,5120,5100,5090,5070,5070
        PredictionGross = 5800,6100,6400,6500,6500,6450,6400,6350,6300,6300
        CoreMarketing = 1740,1710,1670,1610,1560,1560,1560,1560,1560,1560
        CoreTech = 710,700,685,670,650,650,650,650,650,650
        CoreOverhead = 920,895,865,830,795,790,785,780,780,780
        PredictionMarketing = 615,635,650,665,675,670,660,650,650,660
        PredictionSupport = 120,130,145,155,165,170,178,185,192,198
        DA = 450,410,380,345,315,285,260,250,240,230
        SBC = 455,420,390,350,325,295,275,260,255,250
        Capex = 330,350,375,402,433,460,480,500,520,545
        Access = 14,15,16,17,18,19,20,20,21,22
        WorkingCapital = -990,-975,-955,-930,-905,-880,-855,-830,-810,-800
        IncrementalDebtCap = 285; RefinanceConvert = 945; RefinanceFee = 1.5
        ConvertRate = [decimal]0.0625; TermRefiRate = [decimal]0.0575; IncrementalRate = [decimal]0.061
    }
    B = @{
        Name = 'Rival Venues'; Probability = [decimal]0.25; G = [decimal]0.025; R = $null
        SportsGrowth = 500,500,500,450,400,380,350,310,300,275
        SportsTake = 715,730,740,750,750,745,740,735,735,735
        CasinoGrowth = 950,900,850,750,650,550,480,400,335,285
        CasinoYield = 45,35,25,20,0,0,0,0,0,0
        OtherGrowth = 300,300,300,275,275,250,250,250,250,250
        PredictionInitial = 8500; PredictionGrowth = 0,2100,1700,1100,800,600,500,400,350,280
        PredictionTake = 540,510,480,460,450,440,440,430,430,430
        SportsGross = 3970,4030,4090,4130,4160,4150,4130,4100,4080,4080
        CasinoGross = 4750,4780,4830,4860,4900,4880,4870,4860,4850,4850
        PredictionGross = 5000,5150,5200,5250,5250,5200,5150,5100,5050,5050
        CoreMarketing = 1840,1810,1780,1760,1740,1750,1760,1770,1770,1770
        CoreTech = 725,710,700,688,675,670,665,660,660,660
        CoreOverhead = 950,925,900,880,860,850,845,840,840,840
        PredictionMarketing = 480,450,425,405,385,365,350,345,345,350
        PredictionSupport = 95,100,104,108,110,110,110,111,112,114
        DA = 450,415,385,350,315,290,270,255,242,235
        SBC = 465,435,405,380,355,330,310,295,285,275
        Capex = 310,325,345,365,380,388,397,405,420,427
        Access = 11,12,13,14,15,15,16,16,16,17
        WorkingCapital = -975,-945,-915,-885,-855,-830,-805,-785,-765,-755
        IncrementalDebtCap = 200; RefinanceConvert = 945; RefinanceFee = 1.5
        ConvertRate = [decimal]0.070; TermRefiRate = [decimal]0.0625; IncrementalRate = [decimal]0.065
    }
    C = @{
        Name = 'Licensed Core'; Probability = [decimal]0.45; G = [decimal]0.030; R = [decimal]0.110
        SportsGrowth = 800,900,800,750,600,550,450,400,360,330
        SportsTake = 720,760,790,810,820,820,815,810,805,805
        CasinoGrowth = 1150,1300,1120,1000,820,695,560,460,390,340
        CasinoYield = 45,45,40,30,25,15,0,0,0,0
        OtherGrowth = 400,425,400,375,350,325,300,300,300,300
        PredictionInitial = 4200; PredictionGrowth = 0,-6500,-1000,800,800,600,500,400,350,300
        PredictionTake = 400,350,350,350,350,350,350,350,350,350
        SportsGross = 4000,4220,4370,4500,4550,4540,4510,4490,4470,4470
        CasinoGross = 4880,4990,5060,5130,5180,5150,5120,5100,5090,5090
        PredictionGross = 5000,5000,5200,5300,5300,5300,5300,5300,5300,5300
        CoreMarketing = 1810,1760,1730,1700,1660,1650,1650,1650,1650,1650
        CoreTech = 715,700,690,680,675,675,675,675,675,675
        CoreOverhead = 925,890,860,830,800,800,800,800,800,800
        PredictionMarketing = 315,90,35,29,28,28,29,29,30,31
        PredictionSupport = 80,45,25,20,20,20,21,21,22,23
        DA = 450,410,375,342,309,279,258,247,235,227
        SBC = 460,420,382,350,325,302,285,270,262,255
        Capex = 300,314,335,359,387,408,440,460,499,536
        Access = 13,15,17,19,21,21,22,22,23,24
        WorkingCapital = -1000,-980,-960,-935,-910,-890,-870,-855,-845,-840
        IncrementalDebtCap = 275; RefinanceConvert = 945; RefinanceFee = 1.5
        ConvertRate = [decimal]0.065; TermRefiRate = [decimal]0.060; IncrementalRate = [decimal]0.0625
    }
    D = @{
        Name = 'License Erosion'; Probability = [decimal]0.10; G = [decimal]0.0175; R = $null
        SportsGrowth = -100,-600,-350,0,150,270,250,230,210,190
        SportsTake = 700,670,660,670,690,700,700,695,695,695
        CasinoGrowth = 200,-400,-300,0,200,230,230,210,200,185
        CasinoYield = 0,-100,-75,0,15,15,0,0,0,0
        OtherGrowth = -200,-300,-200,0,150,175,175,175,175,175
        PredictionInitial = 2500; PredictionGrowth = 0,-6000,-2000,0,150,175,175,175,175,175
        PredictionTake = 350,300,300,300,300,300,300,300,300,300
        SportsGross = 3700,3400,3300,3350,3430,3500,3540,3550,3550,3550
        CasinoGross = 4400,4320,4300,4370,4440,4490,4510,4510,4510,4510
        PredictionGross = 4500,4500,4700,4800,4900,4900,4900,4900,4900,4900
        CoreMarketing = 1850,1760,1650,1580,1550,1550,1560,1570,1570,1570
        CoreTech = 745,750,735,710,690,675,665,660,660,660
        CoreOverhead = 1070,1120,1110,1060,1000,960,920,900,900,900
        PredictionMarketing = 250,87,30,20,17,17,17,17,18,18
        PredictionSupport = 65,44,27,19,16,16,16,16,17,17
        DA = 455,425,395,370,345,320,295,275,255,240
        SBC = 500,480,445,410,370,345,325,309,300,295
        Capex = 290,260,245,245,247,250,285,315,340,350
        Access = 7,6,5,5,6,6,6,6,6,6
        WorkingCapital = -930,-870,-815,-780,-755,-740,-725,-715,-710,-710
        IncrementalDebtCap = 0; RefinanceConvert = 650; RefinanceFee = 3.0
        ConvertRate = [decimal]0.085; TermRefiRate = [decimal]0.0775; IncrementalRate = [decimal]0.085
    }
    E = @{
        Name = 'Financial Restructuring'; Probability = [decimal]0.05
        CashAtDistress = 400; ReceivablesRecovery = [decimal]0.80; PrepaidsRecovery = [decimal]0.25
        PPERecovery = [decimal]0.55; IntangiblesRecovery = [decimal]0.35
        DepositsRecovery = [decimal]0.50; EquityInvestmentRecovery = [decimal]0.50
        ClaimsAndCostsBeyondDebt = 250; RecoveryPeriod = 2
    }
}
