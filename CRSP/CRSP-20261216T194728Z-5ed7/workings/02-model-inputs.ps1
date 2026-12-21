# Inputs for 02-model-dcf.ps1. USD millions and prices per course in USD millions.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$reportedDebt = [decimal]586.934
$principal = [decimal]600
$reportedEquity = [decimal]1648.068
$shareCount = [decimal]105.629390
$reportedLiquid = [decimal]2276.569
$restricted = [decimal]8.006
$minimumCash = [decimal]110
$outsideUS = [decimal]308.6
$trappedCash = [decimal]0
$privateInvestmentBookValue = [decimal]31.9
$openingPpe = [decimal]104.295
$openingRou = [decimal]122.611
$openingRentLiab = [decimal]192.893
$openingWcAssets = [decimal]12.531 - 0.377
$openingWcLiab = [decimal]140.962 - 18.680 - 0.900
$openingOtherNet = [decimal]0.877 - 6.235
$oldCoupon = [decimal]0.017308
$valuationDate = [datetime]'2026-12-16'
$q4 = @{
    GlobalCasgevy=123; NetPrice=[decimal]1.66; GlobalUnitCost=[decimal]0.64
    HemeFixed=54; Rd=72; Ga=18; Sbc=18; Dna=4; Capex=1
    Grants=[decimal]0.35; InvestmentsIncome=20; CashTax=[decimal]0.75
    SiriusPayment=[decimal]12.5; WcInvestment=3; LeaseNetInvestment=1
}
$fy27 = @{
    GlobalCasgevy=520; NetPrice=[decimal]1.65; GlobalUnitCost=[decimal]0.63
    HemeFixed=211; Rd=299; Ga=73; Sbc=68; Capex=5; Grants=1
}
$jurisdiction = @{
    SwissRate=[decimal]0.119; TopUpRate=[decimal]0.15; TurnoverTrigger=[decimal]810; FederalRate=[decimal]0.21; StateRate=[decimal]0.06
    SwissFraction=[decimal]0.65; USServiceTax=3; OverlapSwissNol=[decimal]2017.4
    StateNol=[decimal]9.4; FederalResearchCredit=[decimal]31.1; FederalOrphanCredit=[decimal]27
    StateCredit=[decimal]25.1; FederalCreditUtilization=[decimal]0.70; StateCreditUtilization=[decimal]0.50
}
$distributionShares = @{ Heme=[decimal]0.40; Lipid=[decimal]1; Cell=[decimal]1; Anti=[decimal]0.50; Direct=[decimal]1 }

# Shared Heme arrays begin P2. Early, priced courses are separately bridged in P1.
$hemeStandard = @{
    Units=@(445,575,725,850,837,780,737,700,700)
    Prices=@(1.65,1.61,1.56,1.55,1.53,1.50,1.48,1.44,1.45)
    UnitCosts=@(.59,.53,.47,.42,.40,.40,.40,.40,.40)
    Fixed=@(176,150,125,112,103,94,88,83,80)
    LongTermUnitsGrowth=[decimal]0.006
    LongTermPriceGrowth=[decimal]0.014
}
$hemeErosion = @{
    Units=@(400,375,345,320,265,210,167,160,160)
    Prices=@(1.55,1.50,1.45,1.40,1.37,1.33,1.29,1.25,1.25)
    UnitCosts=@(.62,.59,.56,.53,.53,.52,.52,.52,.52)
    Fixed=@(160,116,72,48,35,29,25,22,21)
}
$hemeSuccessor = @{
    Units=@(445,575,725,850,837,765,660,490,340,280,240,216,200,190,185,182,180,180,180)
    Prices=@(1.65,1.61,1.56,1.55,1.53,1.50,1.46,1.43,1.40,1.39,1.38,1.37,1.36,1.35,1.35,1.35,1.35,1.35,1.35)
    UnitCosts=@(.59,.53,.47,.42,.40,.41,.43,.45,.47,.49,.50,.51,.51,.52,.52,.52,.52,.52,.52)
    Fixed=@(176,150,125,112,103,94,85,75,62,50,43,39,36,34,32,30,29,28,28)
}
# Launch schedules are P1 forward. Fixed launch costs include commercial and non-unit manufacturing.
$products = @{
    Lipid=@{
        Units=@(0,0,0,0,1000,3800,7900,12200,16100,17000)
        Prices=@(0,0,0,0,.15,.136,.123,.111,.102,.10)
        UnitCosts=@(0,0,0,0,.027,.023,.020,.018,.0165,.016)
        Fixed=@(0,0,8,23,52,77,106,138,158,166)
    }
    Cell=@{
        Units=@(0,0,0,0,700,1550,2400,3000,3375,3500)
        Prices=@(0,0,0,0,.30,.30,.30,.30,.30,.30)
        UnitCosts=@(0,0,0,0,.104,.092,.083,.077,.073,.072)
        Fixed=@(0,0,9,28,67,91,116,138,152,160)
    }
    Anti=@{
        Units=@(0,0,0,0,50000,120000,220000,350000,485000,600000,690000,770000,850000,925000,990000,1045000,1090000,1130000,1165000,1200000)
        Prices=@(0,0,0,0,.003,.003,.003,.003,.003,.003,.00294,.00290,.00286,.00283,.00280,.00278,.00277,.00276,.00276,.00276)
        UnitCosts=@(0,0,0,0,.00069,.00063,.00060,.00056,.00053,.00050,.00049,.00048,.00047,.00046,.00046,.00045,.00045,.00045,.00045,.00045)
        Fixed=@(0,0,7,17,34,47,64,85,105,121,139,153,169,184,196,207,217,226,234,242)
    }
    Direct=@{
        Units=@(0,0,0,0,0,0,0,300,1500,3000,4800,6350,7650,8800,9800,10600,11200,11700,12100,12450)
        Prices=@(0,0,0,0,0,0,0,.58,.54,.50,.48,.46,.445,.43,.42,.413,.407,.403,.401,.400)
        UnitCosts=@(0,0,0,0,0,0,0,.160,.138,.125,.114,.107,.101,.098,.095,.093,.092,.091,.091,.091)
        Fixed=@(0,0,0,0,0,12,32,75,117,159,212,266,314,365,412,452,483,506,525,541)
    }
}
# R&D and G&A include SBC and booked operating depreciation. Spend is a management-path judgment.
$cases = [ordered]@{
    A=@{ Name='CASGEVY Franchise'; Probability=[decimal]0.55; Heme='Standard'; Products=@(); Fade=5; TerminalReturn=[decimal]0.11
         Rd=@(0,263,180,125,100,82,76,72,68,65); Ga=@(0,65,55,49,46,45,44,43,42,42)
         Capex=@(0,5,7,9,11,12,12,12,12,12); EndLease=88; EndLeaseGap=19; MatureCash=110 }
    B=@{ Name='Lipid Editing Launch'; Probability=[decimal]0.15; Heme='Standard'; Products=@('Lipid'); Fade=7
         Rd=@(0,320,355,350,300,260,234,218,211,213); Ga=@(0,76,79,85,91,97,102,108,111,114)
         Capex=@(0,8,15,30,43,38,35,35,35,35); EndLease=150; EndLeaseGap=30; MatureCash=155 }
    C=@{ Name='Cell Therapy Launch'; Probability=[decimal]0.10; Heme='Standard'; Products=@('Cell'); Fade=7
         Rd=@(0,318,335,322,268,224,191,172,165,169); Ga=@(0,75,79,83,89,94,98,101,103,105)
         Capex=@(0,12,23,38,52,44,41,38,37,37); EndLease=162; EndLeaseGap=31; MatureCash=140 }
    D=@{ Name='Franchise Erosion'; Probability=[decimal]0.05; Heme='Erosion'; Products=@(); Fade=8
         Rd=@(0,215,110,51,27,16,11,8,8,8); Ga=@(0,56,33,19,12,10,9,8,8,8)
         Capex=@(0,4,4,3,3,3,3,3,3,4); EndLease=27; EndLeaseGap=4; MatureCash=48 }
    E=@{ Name='Anticoagulant Launch'; Probability=[decimal]0.05; Heme='Standard'; Products=@('Anti'); Fade=13
         Rd=@(0,314,345,329,287,240,204,186,172,172,177,182,188,194,200,206,213,220,226,233)
         Ga=@(0,74,77,81,86,91,97,103,108,114,120,126,133,140,147,154,161,168,175,182)
         Capex=@(0,7,12,17,23,27,27,27,28,29,30,32,34,36,38,40,42,44,46,48)
         EndLease=160; EndLeaseGap=28; MatureCash=168 }
    F=@{ Name='Multiple Franchises'; Probability=[decimal]0.05; Heme='Standard'; Products=@('Lipid','Cell'); Fade=7
         Rd=@(0,386,437,470,402,349,314,297,291,300); Ga=@(0,80,90,103,118,132,144,155,163,169)
         Capex=@(0,16,32,58,86,73,69,65,64,65); EndLease=205; EndLeaseGap=37; MatureCash=196 }
    G=@{ Name='Capital Restructuring'; Probability=[decimal]0.03 }
    H=@{ Name='Blood Therapy Successor'; Probability=[decimal]0.02; Heme='Successor'; Products=@('Direct'); Fade=14
         Rd=@(0,294,308,329,358,388,425,448,464,471,471,463,457,459,466,474,483,494,506,517)
         Ga=@(0,72,77,81,88,96,107,119,131,146,162,177,191,205,220,235,250,264,277,289)
         Capex=@(0,8,12,16,23,34,49,68,83,104,111,119,128,137,146,155,164,173,181,189)
         EndLease=275; EndLeaseGap=40; MatureCash=225 }
}
$siriusRemaining = @{ 2=10; 3=20; 4=30; 6=15 }
$distress = @{ Period=5; ResidualCash=575; ReceivableAndEquipment=37; AssetSale=97; Debt=600; LeaseSettlement=40; TradePriorityAndWinddown=69 }
$researchSizes = @{ A=@(527,406); B=@(677,2106); C=@(737,1456); D=@(179.2,80); E=@(602,1306); F=@(887,3156); H=@(527,1690.4) }

# Low and high levels are model tests. Each tests one input with the remaining paths fixed.
# Unit targets scale an established annual shape gradually, reaching the specified level at its anchor.
$assumptions = [ordered]@{
    HemeUnits=@(850,600,1120)
    HemePrice=@(1.45,1.15,1.72)
    HemeUnitCost=@(.40,.27,.60)
    HemeFixed=@(80,55,121)
    EarlyRd=@(299,255,390)
    MatureRd=@(65,45,100)
    LipidUnits=@(17000,8500,27500)
    LipidPrice=@(.085,.060,.125)
    LipidUnitCost=@(.016,.009,.028)
    CellUnits=@(3500,1850,5150)
    CellPrice=@(.30,.225,.365)
    AntiUnits=@(1200000,625000,1750000)
    DirectUnits=@(12450,6300,16000)
    WcNewRatio=@(.09,.035,.16)
    DepRate=@(.165,.13,.21)
    CapexScale=@(1,.72,1.42)
    SwissFraction=@(.65,.45,.83)
    MinCash=@(110,80,165)
    RecoveryCap=@(55,35,85)
    RefiCoupon=@(.0625,.051,.083)
    Growth=@(.02,.0125,.0275)
    RestructuringSale=@(97,35,275)
    PrivateAssetValue=@(31.9,0,31.9)
    CellUnitCost=@(.072,.05,.115)
    AntiPrice=@(.003,.0017,.004)
    DirectPrice=@(.50,.30,.65)
    DirectShare=@(1,.50,1)
}
