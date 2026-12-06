# All amounts in USD billions unless the input description gives another unit.
# Treasury par 10-year 2026-11-30 and NYU Stern trailing-12-month adjusted ERP 2026-11-01.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$discountRate = $treasury + $erp
$shares = [decimal]14.231063709
$echoShares = [decimal]0.2618
$echoStockBook = [decimal]11.1

# SpaceX 2026-09-30 Form 10-Q, balance sheet, Notes 6-9 and 11.
$spaceCashAndSecurities = [decimal]89.855
$spaceLongTermBonds = [decimal]0.297
$spaceDigitalBook = [decimal]1.573
$spaceDigitalBasis = [decimal]0.661
$bitcoinSpot = [decimal]58056
$spaceBitcoinUnits = [decimal]18712
$spaceMinCash = [decimal]8
$spaceBookDebt = [decimal]38.844
$spacePrincipalAndLeases = [decimal]38.989
$spaceEquity = [decimal]176.768
$spaceNetAssets = [decimal]89.483 + [decimal]1.040 + [decimal]6.354 - [decimal]11.827
$spaceGoodwill = [decimal]48.423
$spaceWC = [decimal]4.772 + [decimal]2.891 + ([decimal]3.457 - [decimal]0.555 - [decimal]0.634 - [decimal]0.341) -
    ([decimal]13.259 + [decimal]5.997 - [decimal]11.827 - [decimal]0.374 - [decimal]0.642 - [decimal]0.387) -
    [decimal]17.520

# October-November estimates, around the Q4 capex outlook and December exit ramp.
$stubRevenue = [decimal]13.25
$stubNetIncome = [decimal]0.50
$stubDA = [decimal]4.40
$stubCapex = [decimal]23
$stubWCInvestment = [decimal]-3
$stubOther = [decimal]0.257
$stubNetDebt = [decimal]0

# Tesla 2026-09-30 10-Q. SpaceX cross-holding excluded from Tesla cash flows and excess value.
$teslaCashAndSecurities = [decimal]45.447
$teslaDigital = [decimal]0.962
$teslaDigitalBasis = [decimal]0.386
$teslaBitcoinUnits = [decimal]11509
$teslaSpaceXInvestmentBook = [decimal]2.865
$teslaMinCash = [decimal]8
$teslaBookDebt = [decimal]9.523
$teslaAutoABS = [decimal]2.655
$teslaEnergyABS = [decimal]0.644
$teslaAutoABSRate = [decimal]0.044
$teslaEnergyABSRate = [decimal]0.057
$teslaEquity = [decimal]89.289
$teslaNetAssets = [decimal]50.591 + [decimal]4.047 + [decimal]4.453
$teslaWC = [decimal]4.636 + [decimal]14.092 + [decimal]6.227 - [decimal]17.239 - [decimal]17.205 - [decimal]4.661 - [decimal]4.126
$teslaStubCashUse = [decimal]2.50

# Income taxes and borrowing assumptions.
$federalRate = [decimal]0.21
$cashTaxRate = [decimal]0.23
$taxableDomesticShare = [decimal]0.75
$cashTaxFloorOnConnectivity = [decimal]0.012
$usableFederalNOL = [decimal]5.00
$usableFederalCredits = [decimal]2.00
$annualNOLLimit = [decimal]0.90
$annualCreditLimit = [decimal]0.35
$combinedNOLAccess = [decimal]0.50
$cashAsSales = [decimal]0.055
$teslaDebtCost = [decimal]0.055
$apolloDraw = [decimal]40
$apolloRate = [decimal]0.0825
$apolloRepayments = [decimal[]](6, 8, 8, 8, 8, 2, 0, 0, 0, 0)
$spectrumCash = [decimal]8.500 + [decimal]0.828 + [decimal]0.128
$acquisitionSBC = [decimal[]](8, 8, 4.683, 0, 0, 0, 0, 0, 0, 0)
$recurringSBC = [decimal[]](.033,.032,.032,.031,.030,.029,.028,.027,.026,.025)
$curves = [int[]](1,3,6,9,10)
$preFade = 6

# P1 blocks: December 2026, Jan-Mar 2027, Apr-Jun, Jul-Sep, Oct-Nov.
# Space revenue = paid primary launches x recognized yield + development.
# Connectivity = average million service lines x monthly USD ARPU x months / 1,000 + fleet/government/mobile/kit.
# Compute = billable GW-equivalent x realized USD bn/GW/month x months.
# SI apps uses aggregate paid-equivalent receipts plus X ads, including Cursor, Grok and X non-ad.
$months = [decimal[]](1,3,3,3,2)
$p1LaunchCount = [decimal[]](4,12,13,13,9)
$p1LaunchYield = [decimal[]](.088,.0875,.088,.090,.090)
$p1Development = [decimal[]](.198,.400,.550,.560,.375)
$p1Lines = [decimal[]](15.5,16.6,18.4,20.0,21.2)
$p1ARPU = [decimal[]](65,65,64,63,62)
$p1ConnectivityOther = [decimal[]](1.02,3.70,3.82,3.96,2.78)
$p1XAds = [decimal[]](.22,.55,.56,.57,.44)
$p1Apps = [decimal[]](.78,1.50,1.65,1.80,1.35)
$p1ComputeGW = @{
    A = [decimal[]](2.75,3.75,4.4,4.4,4.2)
    B = [decimal[]](2.75,4.10,5.2,6.4,7.5)
    C = [decimal[]](2.75,3.95,4.9,5.3,5.6)
    D = [decimal[]](2.75,4.10,5.2,6.2,6.9)
    E = [decimal[]](2.75,3.60,3.9,3.7,3.4)
}
$p1ComputePrice = @{
    A = [decimal[]](1.80,1.78,1.47,1.25,1.16)
    B = [decimal[]](1.80,2.00,1.82,1.68,1.60)
    C = [decimal[]](1.80,1.90,1.65,1.46,1.39)
    D = [decimal[]](1.80,2.00,1.78,1.62,1.51)
    E = [decimal[]](1.80,1.75,1.40,1.15,1.05)
}

# Driver points at the ends of periods 3, 6 and 9, with straight-line transitions in driver units.
# Space: launch equivalents, realized USD bn per launch, development USD bn.
# Connectivity: million average lines, monthly USD ARPU, non-subscription USD bn.
# SI: terrestrial GW-equivalent, annual USD bn per GW, million paid-equivalent seats,
# annual USD per seat, X advertising USD bn, orbital GW-equivalent, orbital USD bn/GW/year.
$driverNames = @('Launches','LaunchPrice','Development','Lines','ARPU','ConnOther','CloudGW','CloudPrice','Seats','SeatPrice','Ads','OrbitalGW','OrbitalPrice')
$caseInputs = @{
    A = @{
        Name='Connectivity Cash Engine'; Probability=[decimal]0.35; Growth=[decimal]0.032; R=[decimal]0.110
        DebtCost=[decimal]0.0715; P1Capex=[decimal]89; P1DA=[decimal]25; P1WC=[decimal]-14
        Drivers=@(
            [decimal[]](60,.086,2.65,32,57,22,2.4,10.0,7,510,2.4,0,0),
            [decimal[]](74,.089,3.4,46,55,35,2.5,7.8,9,570,2.7,0,0),
            [decimal[]](87,.094,4.0,58,55,48,2.7,7.0,11,620,3.0,0,0))
        ConnGross=[decimal[]](.53,.55,.55,.53); CloudGross=[decimal[]](.43,.36,.31,.29)
        Capex=[decimal[]](.30,.205); DA=[decimal[]](.36,.195,.164); WC=[decimal[]](-.115,-.093,-.075)
    }
    B = @{
        Name='Terrestrial Compute Platform'; Probability=[decimal]0.30; Growth=[decimal]0.032; R=[decimal]0.105
        DebtCost=[decimal]0.070; P1Capex=[decimal]133; P1DA=[decimal]32; P1WC=[decimal]-19
        Drivers=@(
            [decimal[]](64,.088,2.8,34,58,24,9.5,15.25,8,540,2.5,0,0),
            [decimal[]](81,.091,3.8,49,56,39,14,11.5,12,620,2.9,0,0),
            [decimal[]](94,.097,4.6,63,56,53,18.3,10.3,16,670,3.3,0,0))
        ConnGross=[decimal[]](.54,.56,.56,.54); CloudGross=[decimal[]](.48,.47,.43,.40)
        Capex=[decimal[]](.54,.315); DA=[decimal[]](.29,.229,.205); WC=[decimal[]](-.123,-.105,-.094)
    }
    C = @{
        Name='Software Workflow Platform'; Probability=[decimal]0.05; Growth=[decimal]0.038; R=[decimal]0.120
        DebtCost=[decimal]0.071; P1Capex=[decimal]109; P1DA=[decimal]29; P1WC=[decimal]-16
        Drivers=@(
            [decimal[]](62,.087,2.7,33,57,23,5.0,12.5,15,685,2.65,0,0),
            [decimal[]](78,.090,3.5,47,55,36,5.4,8.8,42,850,3.5,0,0),
            [decimal[]](90,.095,4.3,61,55,50,5.8,8.3,72,900,4.4,0,0))
        ConnGross=[decimal[]](.54,.55,.55,.54); CloudGross=[decimal[]](.45,.40,.34,.31)
        Capex=[decimal[]](.425,.265); DA=[decimal[]](.295,.205,.169); WC=[decimal[]](-.115,-.104,-.096)
    }
    D = @{
        Name='Orbital Compute Network'; Probability=[decimal]0.03; Growth=[decimal]0.039; R=[decimal]0.125
        DebtCost=[decimal]0.074; P1Capex=[decimal]130; P1DA=[decimal]31; P1WC=[decimal]-18
        Drivers=@(
            [decimal[]](71,.086,3.4,36,58,25,8.5,13.8,8,550,2.5,.08,18.75),
            [decimal[]](109,.084,4.5,56,56,45,11.5,10.3,12,620,3.0,2.4,13.0),
            [decimal[]](152,.083,5.5,76,54,67,14.0,9.5,16,670,3.6,10,11.2))
        ConnGross=[decimal[]](.54,.57,.59,.57); CloudGross=[decimal[]](.47,.44,.40,.37)
        Capex=[decimal[]](.58,.415); DA=[decimal[]](.28,.225,.195); WC=[decimal[]](-.113,-.104,-.100)
    }
    E = @{
        Name='Connectivity Advantage Erodes'; Probability=[decimal]0.15; Growth=[decimal]0.022; R=[decimal]0
        DebtCost=[decimal]0.082; P1Capex=[decimal]90; P1DA=[decimal]26; P1WC=[decimal]-10
        Drivers=@(
            [decimal[]](54,.078,2.6,26,49,13,2.5,9.8,6,490,2.25,0,0),
            [decimal[]](58,.078,2.65,31,43,17,2.5,7.6,8,510,2.3,0,0),
            [decimal[]](61,.081,2.7,33,45,20,2.7,7.0,9,550,2.45,0,0))
        ConnGross=[decimal[]](.49,.43,.39,.38); CloudGross=[decimal[]](.40,.34,.28,.27)
        Capex=[decimal[]](.345,.24); DA=[decimal[]](.41,.258,.201); WC=[decimal[]](-.068,-.052,-.045)
    }
    F = @{
        Name='Tesla Combination'; Probability=[decimal]0.10; Growth=[decimal]0.030; R=[decimal]0.103
        DebtCost=[decimal]0.0715
    }
    G = @{Name='Financial Restructuring'; Probability=[decimal]0.02}
}

# Segment gross, R&D, SG&A ratios before explicitly charged SBC. Points P1/P3/P6/P10.
$spaceCost = @(
    [decimal[]](.69,.68,.68,.66),
    [decimal[]](.64,.48,.36,.31),
    [decimal[]](.075,.073,.070,.065))
$spaceE = @(
    [decimal[]](.67,.60,.57,.56),
    [decimal[]](.66,.47,.38,.35),
    [decimal[]](.085,.085,.082,.080))
$connRD = [decimal[]](.069,.065,.060,.056)
$connSGA = [decimal[]](.080,.077,.073,.071)
$connERD = [decimal[]](.077,.076,.074,.072)
$connESGA = [decimal[]](.095,.101,.105,.104)
$cloudRD = [decimal[]](.105,.090,.084,.080)
$cloudSGA = [decimal[]](.048,.052,.052,.051)
$softwareCost = @(
    [decimal[]](.48,.55,.58,.59),
    [decimal[]](.24,.24,.215,.20),
    [decimal[]](.21,.205,.192,.185))
$softwareC = @(
    [decimal[]](.49,.58,.65,.66),
    [decimal[]](.25,.24,.205,.180),
    [decimal[]](.205,.192,.173,.150))
$orbitalCost = @(
    [decimal[]](0,.11,.40,.54),
    [decimal[]](0,.35,.175,.130),
    [decimal[]](0,.13,.095,.075))
$orbitalProgramRD = [decimal[]](0,1.7,2.0,0)
$extraSpectrumReinvestment = [decimal]0.004
$siOtherReinvestment = [decimal]0.003

# Tesla FY2027 stub blocks are December plus the first 11 months, not TTM.
# Drivers: million vehicle deliveries, ASP USD thousands, GWh storage, realized USD bn/GWh, services USD bn.
$teslaP1 = @(
    [decimal[]](.151,42,4.8,.230,1.55),
    [decimal[]](.425,41.5,14,.225,4.7),
    [decimal[]](.46,41.3,17,.222,5.0),
    [decimal[]](.49,41,19,.218,5.4),
    [decimal[]](.34,40.8,14,.215,3.8))
$teslaDrivers = @(
    [decimal[]](2.14,39,96,.199,26),
    [decimal[]](2.7,37,144,.180,36),
    [decimal[]](3.18,36,179,.164,45))
$teslaGross = @(
    [decimal[]](.188,.196,.204,.198),
    [decimal[]](.300,.292,.284,.276),
    [decimal[]](.136,.152,.173,.177))
$teslaRD = [decimal[]](.096,.089,.077,.073)
$teslaSGA = [decimal[]](.072,.069,.064,.061)
$teslaSBC = [decimal[]](.035,.032,.026,.024)
$teslaCapex = [decimal[]](.19,.135,.093,.079)
$teslaDA = [decimal[]](.067,.071,.071,.067)
$teslaWCShare = [decimal[]](-.145,-.132,-.119,-.110)
$teslaNCI = [decimal]0.10
$mergerSynergy = [decimal[]](0,.002,.005,.005)
$intercompanySales = [decimal]0.005
$historical = @(
    # Period, EBIT, carrying debt, preferred, common equity, cash/securities, Bitcoin.
    @('FY2024',.466,13.793,20.941,4.863,12.185,1.749),
    @('FY2025',-2.589,22.896,38.752,2.573,24.747,1.637),
    @('Sep-26 TTM',-.668,38.844,0,176.768,90.152,1.573))
# Base case of the G waterfall is a stressed outcome at the end of P2.
$distress = [ordered]@{
    Cash=7; EncumberedCompute=24; LaunchAndConnectivity=35; NetReceivablesInventory=7; SpectrumAndOther=7
    ExistingAndIncrementalDebt=70; OperatingAndPriorityClaims=18; ProcessCosts=4
}



