# USD millions and million shares, except rates and the revenue-driver units below.
# Information set at 2026-12-16. All rates used as decimals inside the engine.
$inputData = @{
    Treasury = 0.0484; ERP = 0.0462; Growth = 0.030; Shares = 523
    Liquid = 1662.394; OctoberProceeds = 1990; StubSpend = 210; MinimumCash = 150
    StrategicPublic = 71.598; StrategicPrivate = 178.134
    PublicRecovery = 0.85; PrivateRecovery = 0.40
    InterestReceivable = 14.126; AcquisitionPayable = 3.984
    BalanceAssets = 7852.952; BalanceLiabilities = 2828.513; BookEquity = 5024.439
    FiledDebt = 65.610; DebtFace = 67.114; FinanceLease = 28.392; Pension = 7.269
    WarrantBook = 2124.224; NoncontrollingClaim = 34.066; RestrictedCash = 7.554
    PPE = 859.423; Intangibles = 1145.061; Goodwill = 3222.103
    CurrentOperatingAssets = 454.501; OperatingLiabilities = 467.178
    OperatingLease = 60.252; OperatingROU = 76.899
    PreviousTotalAssets = @(508.388,6570.358)
    PreviousCashInvestments = @(363.834,3336.799)
    PreviousLiabilities = @(124.526,2756.666)
    PreviousWarrants = @(70.688,2471.577)
    PreviousDebtLike = @(0,6.301)
    PreviousStrategic = @(0,91)
    PriorEbit = @(-232.455,-633.715)
    InterimRevenue = 318.549; FY26Revenue = 510; Q4Days = 92; StubDays = 15
    Q4Mix = @(25,9,5,92,37,6.451,9,8)
    Q4Costs = @(42,84,100,75,130,78,47,18,3)
    # Quarterly amounts above: compute direct, foundry direct, cash R&D, overhead,
    # SBC, recurring/core D&A, PPA D&A, capex, other. Core/PPA split is set below by model.
    RateDebt = 0.083; Federal = 0.21; StateAndForeign = 0.04
    OpeningNOL = 580; Credit = 24; NOLAnnualCap = 0.80; NewTaxLossFraction = 0.55
    CreditAnnualLimit = 0.35; EarnoutShares = @(3.0,2.0,1.0,1.0)
    # Warrant counts, thresholds and contractual expiries rest on the SEC terms.
    Warrants = @(@(36.042530,99.88,5.566),@(43.010800,155,5.827),@(100,69.46,6.830))
    WarrantVolatility = 0.78
    CycleFall = 0.13; CycleSmoothing = 0.03
    # Cash and asset realizations at distress year 5, followed by senior/execution claims.
    DistressYear = 5
    DistressAssets = @(140,55,360,105)
    DistressClaims = @(120,260,210,90,35)
    # OAT ranges and predictions recorded in 02-model-evidence-plan.md.
    Ranges = [ordered]@{
        PaidHours = @(0.63,1.28); InstalledSystems = @(0.76,1.25)
        QuantumDirect = @(-0.075,0.10); OperatingDiscipline = @(0.78,1.29)
        Reinvestment = @(0.75,1.40); FoundryProduction = @(0.77,1.22)
        MaturePricing = @(0.82,1.14); TerminalGrowth = @(0.022,0.037)
        CashBridge = @(120,320); AvailableTax = @(0.45,1.32)
        Security = @(0.60,1.35); WarrantVol = @(0.56,0.99)
        Recovery = @(-160,320); ConversionTiming = @(-0.20,0.18)
    }
    Overrides = @{ PaidHours = 0.92 }
}
# Product anchors:
# systems equivalents, $m/system, thousand paid QPU eq. hours, $k/hour,
# supported projects, $m/project, thousand wafer starts, effective yield, $k/wafer,
# ATS project equivalents, $m/ATS project, tool/package equivalents, $m/equivalent,
# security clients in thousands, $k/client, space/sensor packages, $m/package.
# Financial anchors:
# cost ratios for systems, cloud, research, external wafer, ATS, packaging, adjacent;
# fab fixed, cash R&D, cash SG&A, SBC ($m); sustaining+growth capex, physical/core DA,
# other net operating additions, NWC gross operating asset and liability ratios.
$cases = [ordered]@{
 A = @{
  Name='Trapped Ion Scale'; P=0.20; Years=20; Fade=10; Size=@(2500,7500)
  Sales=[ordered]@{
    '1'=@(11,18,36,1.45,12,3.5,88,.86,4.1,32,5.8,32,1.4,1.4,50,24,2.5)
    '3'=@(25,20,105,1.70,18,4.2,106,.89,4.2,29,5.2,27,1.6,3,50,38,2.8)
    '5'=@(38,21.5,245,2.10,25,4.7,125,.91,4.25,27,4.8,25,1.8,5,50,50,3.0)
    '10'=@(94,24,1250,2.50,50,6.4,160,.94,4.75,35,6,33,2.3,10,54,72,3.6)
    '14'=@(133,25,2450,2.52,62,6.4,191,.94,4.95,41,6.3,41,2.5,14,56,90,3.8)
    '17'=@(149,25.5,3000,2.54,70,6.5,220,.94,5.05,48,6.5,49,2.7,17,57,102,4)
    '20'=@(155,26,3250,2.55,75,6.5,245,.94,5.15,52,6.8,54,2.8,18.6,59,112,4.2)
  }
  Costs=[ordered]@{
    '1'=@(.60,.60,.61,.50,.65,.65,.62,89,440,280,370,.17,.124,.028,.48,.40)
    '3'=@(.56,.52,.59,.49,.64,.62,.59,103,535,340,300,.173,.106,.024,.43,.34)
    '5'=@(.52,.46,.57,.48,.62,.60,.56,113,610,380,270,.165,.101,.019,.37,.29)
    '10'=@(.47,.37,.55,.46,.62,.59,.51,158,1060,830,510,.145,.086,.014,.31,.24)
    '14'=@(.47,.37,.55,.46,.62,.59,.50,184,1440,1250,710,.123,.080,.009,.28,.22)
    '20'=@(.50,.42,.56,.46,.63,.60,.51,236,1840,1900,1010,.111,.078,.005,.27,.21)
  }
 }
 B = @{
  Name='Open Supplier Market'; P=0.20; Years=20; Fade=10; Size=@(1750,3600)
  Sales=[ordered]@{
    '1'=@(10,18,34,1.42,12,3.5,88,.86,4.08,32,5.65,32,1.4,1.3,50,24,2.5)
    '3'=@(16,18.5,108,1.57,17,4.0,101,.88,4.1,29,5.4,26,1.65,2.35,50,30,2.8)
    '5'=@(23,19,205,1.59,20,4.3,113,.90,4.2,29,5.1,26,1.75,3.6,50,40,3.0)
    '10'=@(42,20,640,1.71,26,4.45,136,.92,4.58,34,6.1,30,2.2,8.8,53,65,3.6)
    '14'=@(50,20.5,940,1.72,31,4.6,159,.92,4.72,37,6.3,40,2.25,11.5,55,78,3.7)
    '17'=@(54,21,1070,1.74,34,4.8,176,.92,4.83,46,6.4,44,2.4,13,57,88,3.9)
    '20'=@(58,21.4,1190,1.78,36,4.9,194,.92,4.98,48,6.6,49,2.4,14.7,58,97,4.0)
  }
  Costs=[ordered]@{
    '1'=@(.62,.62,.61,.50,.65,.65,.62,89,315,228,233,.146,.114,.020,.48,.40)
    '3'=@(.60,.57,.60,.50,.65,.62,.59,101,246,210,140,.131,.095,.016,.43,.34)
    '5'=@(.59,.54,.58,.49,.64,.60,.56,112,248,209,125,.119,.088,.014,.37,.30)
    '10'=@(.57,.48,.58,.48,.63,.60,.53,134,360,321,174,.107,.074,.009,.30,.23)
    '14'=@(.57,.49,.58,.48,.63,.59,.52,154,456,431,220,.103,.073,.007,.28,.22)
    '20'=@(.58,.51,.59,.48,.63,.60,.52,180,550,535,280,.097,.072,.005,.27,.21)
  }
 }
 C = @{
  Name='Research Plateau'; P=0.30; Years=10; Fade=7; Size=@(1100,1550)
  Sales=[ordered]@{
    '1'=@(9,17.5,32,1.40,12,3.4,87,.86,4.08,32,5.65,32,1.4,1.25,50,24,2.5)
    '3'=@(9,16.5,43,1.38,14,3.7,96,.88,4.11,27,5.6,27,1.7,2.1,49,34,2.5)
    '5'=@(10,16.7,48,1.31,14,3.6,108,.89,4.06,25,5.1,25,1.8,3.24,49,40,2.8)
    '7'=@(13,17,56,1.30,17,3.75,127,.90,4.38,28,5.3,29,1.95,3.88,51,43,3)
    '9'=@(14,17.3,60,1.34,17,3.85,140,.91,4.31,29,5.7,31,2.08,4.05,51,45,3)
    '10'=@(14.5,17.4,61,1.36,17,3.87,145,.91,4.355,31,5.22,31,2.09,4.17,51.5,45,3.0)
  }
  Costs=[ordered]@{
    '1'=@(.63,.62,.62,.50,.65,.65,.62,89,168,143,108,.098,.103,.012,.47,.40)
    '3'=@(.65,.59,.61,.50,.65,.63,.59,92,101,105,63,.089,.090,.009,.41,.34)
    '5'=@(.64,.57,.61,.49,.64,.62,.56,94,101,105,60,.089,.085,.007,.35,.29)
    '7'=@(.64,.56,.61,.49,.63,.61,.55,101,111,117,64,.090,.081,.007,.32,.26)
    '10'=@(.64,.56,.61,.49,.63,.61,.54,110,120,128,70,.094,.077,.006,.30,.24)
  }
 }
 D = @{
  Name='Rival Stack Wins'; P=0.25; Years=10; Fade=7; Size=@(850,1200)
  Sales=[ordered]@{
    '1'=@(9,17.5,31,1.39,10,3.4,86,.86,4.06,31,5.7,32,1.4,1.2,50,24,2.5)
    '3'=@(5,16.5,26,1.15,8,3.1,90,.87,4.1,26,5.7,29,1.65,1.95,50,32,2.65)
    '5'=@(4,14.2,24,.91,8,2.8,103,.88,4.07,24,5.4,23,1.8,2.9,50,30,2.8)
    '7'=@(3,14,24,.90,8,2.5,116,.89,4.21,26,5.55,25,2,4.05,52,40,2.9)
    '9'=@(2.6,14,24,.90,8,2.5,121,.90,4.36,26.5,5.65,27,2.1,4.95,53,46,3)
    '10'=@(2.6,14.2,24,.96,8,2.5,123,.91,4.35,28,5.6,27,2.1,5.18,53,48,3)
  }
  Costs=[ordered]@{
    '1'=@(.64,.63,.63,.50,.65,.65,.62,89,148,134,94,.096,.099,.012,.47,.40)
    '3'=@(.71,.67,.64,.51,.66,.65,.60,92,77,91,57,.088,.087,.009,.40,.34)
    '5'=@(.66,.60,.63,.51,.64,.62,.54,94,67,85,48,.087,.082,.007,.35,.29)
    '7'=@(.65,.58,.62,.50,.64,.61,.53,99,72,92,49,.089,.078,.007,.32,.26)
    '10'=@(.65,.58,.62,.50,.64,.61,.50,107,77,101,56,.093,.075,.006,.30,.24)
  }
 }
}
$ppaAmortization = @(185,167,147,121,104,82,61,45,31,19,8)
$stressYears = @(4,11,17)
$distressProbability = [decimal]0.05
