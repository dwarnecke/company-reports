# USD millions, decimal fractions, and millions of common shares. Change inputs here.
$rate = [decimal]'0.0484' + [decimal]'0.0462'
$valuationDate = [datetime]'2026-12-16'
$shares = [decimal]'516.470244'
$reportedDebt = [decimal]20769
$reportedEquity = [decimal]16231
$nonOperatingInvestment = [decimal]13 + [decimal]196
$contingentConsideration = [decimal]125
$minorityEquity = [decimal]3
$operatingCash = [decimal]765  # 740 cash and 25 separately classified operating restricted cash
$fundingShare = $reportedDebt / ($reportedDebt + $reportedEquity - $nonOperatingInvestment + $contingentConsideration)
$netExcessAssets = $nonOperatingInvestment - $contingentConsideration
$freeCashGuidance = [decimal]2200
$reportedYtdFreeCash = [decimal]1861  # Excludes Worldpay transaction taxes
$saleProceeds = [decimal]100        # Reported gross proceeds were greater than this amount
$dividendAlreadyEx = [decimal]'0.44' * [decimal]'515.470244'
$q4PastDays = [decimal]77
$q4Days = [decimal]92
$fy27IncludedDays = [decimal]350
$fy27Days = [decimal]365
$postQuarterCash = ($freeCashGuidance - $reportedYtdFreeCash) * $q4PastDays / $q4Days
$openingSweep = $postQuarterCash + $saleProceeds - $dividendAlreadyEx
$openingDebt = $reportedDebt - $openingSweep

# Historical business perimeter. FY26 Q4 is guidance midpoint less reported YTD.
# Core/payments breakdown and Q4 segment allocations are model estimates.
$reportedYtd = [decimal[]]@(3385,4020,2456,265)
$q4 = [decimal[]]@(1145,1290,850,64)
$fy26 = for ($s=0; $s -lt 4; $s++) { $reportedYtd[$s] + $q4[$s] }

# Initial comparable operating capital. Old opening noncash balances use September anchors.
# NWC includes operating trade/prepaid/deferred-revenue balances; matched settlement is net.
# PP&E + software + intangibles = 10,349; that pool is split using an estimated PPA runoff.
$openingNwc = [decimal]522
$openingContractAssets = [decimal]1306
$openingTechnicalAssets = [decimal]4339
$openingAcquisitionAssets = [decimal]6010
$openingGoodwill = [decimal]25002
$openingOtherAssets = [decimal]1840 - [decimal]196
$openingOtherOpLiabilities = [decimal]832 + [decimal]1965 - $contingentConsideration
$openingIC = $reportedDebt + $reportedEquity - $nonOperatingInvestment + $contingentConsideration

# The other opening pool is the residual reported noncurrent operating asset/liability net.
# It contains operating leases, deferred taxes, pension and other operating balances.
# The assertion in DCF reconciles this pool to reported capital.

# Initial fitted segment rate card: direct, personnel incl. SBC, infrastructure,
# costs allocated by usage, and other delivery cost. Corporate below is after allocations.
$costRates = @(
    [decimal[]]@(.095,.270,.042,.087,.027),
    [decimal[]]@(.238,.170,.036,.080,.029),
    [decimal[]]@(.076,.218,.020,.145,.020)
)
$fixedCostFractions = [decimal[]]@(.08,.43,.54,.48,.15)
$sbcShare = [decimal]'.0143'           # included in personnel, disclosed again as a memorandum
$corpCost = [decimal]955
$baseWageGrowth = [decimal]'.029'
$baseCloudInflation = [decimal]'.026'
$baseDirectInflation = [decimal]'.021'
$baseOtherInflation = [decimal]'.023'
$baseAllocatedInflation = [decimal]'.025'
$corpFixedInflation = [decimal]'.024'
$corpVariableSplit = [decimal]'.28'
$techDepRate = [decimal]'.068'
$contractAmortRate = [decimal]'.032'
$longContractSpend = [decimal]'.035'
$baseCapex = [decimal]'.105'
$baseLongCapex = [decimal]'.105'
$targetNwc = [decimal]'.043'
$netInterestOpening = [decimal]'.040'
$longInterestRate = [decimal]'.047'
$cashTaxRate = [decimal]'.25'
$bookTaxRate = [decimal]'.25'
$minorityIncome = [decimal]3
$treasuryTermGrowth = [decimal]'.0275'
$moatReturn = [decimal]'.12'
$recessionDepth = [decimal]'.10'
$variablePaymentFraction = [decimal]'.55'
$cycleShape = [decimal[]]@(0,0,1,.4,0,0,0,0,0,0)
$ppaRoll = [decimal[]]@(1150,1080,950,810,680,520,385,255,180,0)
$taxShelter = [decimal[]]@(123,116,108,106,104,100,96,93,90,86) # cash taxes saved
$capitalMarketsMixRate = [decimal]'.52'
$refinancePressure = [decimal[]]@(0,.15,.35,.6,.76,.86,.93,.97,1,1)
$integrationPreFade = 7

$scenarioRows = [ordered]@{
    A = @{
        Name='Incumbent Renewal'; Probability=[decimal]'.60'; Research5=16500; Research10=20500; Moat=$true
        CoreUnits=[decimal[]]@(.012,.019,.020,.024,.025,.024,.020,.018,.016,.012)
        PayUnits=[decimal[]]@(.022,.025,.026,.028,.029,.033,.031,.028,.024,.018)
        CapitalUnits=[decimal[]]@(.028,.032,.034,.034,.035,.030,.027,.025,.020,.016)
        CorePrice=[decimal[]]@(.017,.019,.020,.021,.021,.021,.021,.020,.020,.020)
        PayPrice=[decimal[]]@(.012,.014,.014,.016,.016,.015,.015,.014,.014,.013)
        CapitalPrice=[decimal[]]@(.018,.019,.022,.022,.022,.022,.021,.021,.020,.020)
        Corporate=[decimal[]]@(235,200,170,145,125,112,102,94,90,90)
        Productivity=[decimal[]]@(.008,.013,.016,.018,.019,.017,.015,.012,.011,.010)
        Transition=[decimal[]]@(500,425,370,310,280,250,238,227,218,210)
        CapexExtra=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        ContractExtra=[decimal[]]@(.003,.003,.002,.002,.001,.001,0,0,0,0)
        FundingCeiling=[decimal]'2.8'; Dividends=[decimal[]]@(909,929,948,968,988,1008,1029,1050,1071,1093)
        Spread=[decimal]0
    }
    B = @{
        Name='Platform Consolidation'; Probability=[decimal]'.20'; Research5=18500; Research10=25000; Moat=$true
        CoreUnits=[decimal[]]@(.021,.037,.047,.061,.064,.052,.045,.036,.030,.022)
        PayUnits=[decimal[]]@(.029,.041,.055,.064,.064,.055,.048,.040,.034,.024)
        CapitalUnits=[decimal[]]@(.035,.042,.050,.055,.056,.052,.047,.039,.031,.022)
        CorePrice=[decimal[]]@(.018,.020,.021,.022,.024,.024,.023,.022,.021,.020)
        PayPrice=[decimal[]]@(.014,.018,.020,.022,.023,.023,.021,.019,.016,.013)
        CapitalPrice=[decimal[]]@(.018,.021,.024,.025,.025,.025,.023,.022,.021,.020)
        Corporate=[decimal[]]@(235,202,176,152,135,125,115,106,98,94)
        Productivity=[decimal[]]@(.005,.009,.014,.024,.026,.024,.022,.018,.015,.013)
        Transition=[decimal[]]@(565,520,478,410,342,292,266,239,226,220)
        CapexExtra=[decimal[]]@(.010,.014,.014,.012,.010,.007,.005,.003,.001,0)
        ContractExtra=[decimal[]]@(.006,.007,.007,.006,.005,.004,.003,.002,.001,0)
        FundingCeiling=[decimal]'2.8'; Dividends=[decimal[]]@(909,929,950,980,1010,1040,1070,1110,1150,1190)
        Spread=[decimal]'-0.002'
    }
    C = @{
        Name='Modular Displacement'; Probability=[decimal]'.15'; Research5=12500; Research10=14000; Moat=$false
        CoreUnits=[decimal[]]@(-.018,-.050,-.060,-.052,-.031,-.004,.009,.016,.017,.019)
        PayUnits=[decimal[]]@(-.005,-.035,-.042,-.040,-.026,.002,.014,.020,.021,.019)
        CapitalUnits=[decimal[]]@(.026,.029,.027,.027,.026,.025,.024,.022,.019,.016)
        CorePrice=[decimal[]]@(.010,.002,-.008,-.007,.003,.008,.010,.012,.012,.013)
        PayPrice=[decimal[]]@(.007,-.004,-.008,-.007,0,.006,.009,.010,.010,.011)
        CapitalPrice=[decimal[]]@(.016,.017,.017,.018,.018,.018,.019,.019,.019,.020)
        Corporate=[decimal[]]@(225,184,158,136,114,100,92,88,86,85)
        Productivity=[decimal[]]@(.002,.001,.003,.010,.014,.019,.020,.018,.015,.014)
        Transition=[decimal[]]@(530,565,620,575,490,373,302,249,222,210)
        CapexExtra=[decimal[]]@(.003,.006,.008,.008,.005,.003,0,-.001,-.002,-.003)
        ContractExtra=[decimal[]]@(.002,.002,.001,0,-.001,-.002,-.002,-.001,0,0)
        FundingCeiling=[decimal]'3.3'; Dividends=[decimal[]]@(680,350,0,0,450,650,720,750,785,810)
        Spread=[decimal]'.009'
    }
    D = @{
        Name='Operational Rupture'; Probability=[decimal]'.04'; Research5=13500; Research10=16500; Moat=$false
        CoreUnits=[decimal[]]@(.010,-.105,-.026,.014,.030,.031,.030,.027,.024,.020)
        PayUnits=[decimal[]]@(.021,-.140,-.029,.022,.034,.034,.032,.028,.025,.022)
        CapitalUnits=[decimal[]]@(.028,-.016,.018,.030,.031,.030,.028,.025,.021,.018)
        CorePrice=[decimal[]]@(.017,-.004,.004,.014,.017,.018,.019,.019,.019,.019)
        PayPrice=[decimal[]]@(.012,-.012,-.004,.010,.013,.014,.013,.013,.013,.013)
        CapitalPrice=[decimal[]]@(.018,.010,.015,.019,.020,.020,.020,.020,.020,.020)
        Corporate=[decimal[]]@(230,185,156,142,127,115,102,95,92,90)
        Productivity=[decimal[]]@(.007,-.014,-.008,.004,.013,.018,.019,.018,.016,.013)
        Transition=[decimal[]]@(505,1430,1150,800,545,390,318,274,238,220)
        CapexExtra=[decimal[]]@(0,.029,.026,.019,.012,.008,.005,.002,.001,0)
        ContractExtra=[decimal[]]@(.003,.001,.001,.003,.003,.002,.001,0,0,0)
        FundingCeiling=[decimal]'3.3'; Dividends=[decimal[]]@(909,0,0,0,250,500,620,680,720,760)
        Spread=[decimal]'.012'
    }
}

# Workout recovery. Operating enterprise bid is a forward cash yield proxy.
# Acquirer gets the operating cash required for continuity. Cash on hand in excess
# of that, and other non-operating assets, are separately recoverable if available.
$distress = @{
    Name='Creditor Restructuring'; Probability=[decimal]'.01'; Year=3
    BuyerAnnualCash=[decimal]1850; BuyerCashMultiple=[decimal]8
    DebtClaims=[decimal]18500; PriorityAndWorkout=[decimal]650; OtherClaims=[decimal]125
    AdditionalAssets=$nonOperatingInvestment; Minority=[decimal]3
}

# Input endpoints independently screened before targeted research.
$assumptions = [ordered]@{
    Growth=@{Base=$treasuryTermGrowth; Low=[decimal]'.020'; High=[decimal]'.0375'}
    CoreUnits=@{Base=[decimal]0; Low=[decimal]'-.010'; High=[decimal]'.014'}
    PaymentFees=@{Base=[decimal]'-.004'; Low=[decimal]'-.014'; High=[decimal]'.008'}
    Personnel=@{Base=[decimal]'.012'; Low=[decimal]'-.022'; High=[decimal]'.029'}
    Capex=@{Base=[decimal]0; Low=[decimal]'-.008'; High=[decimal]'.019'}
    Delivery=@{Base=[decimal]0; Low=[decimal]'-.010'; High=[decimal]'.014'}
    CapitalUnits=@{Base=[decimal]0; Low=[decimal]'-.012'; High=[decimal]'.015'}
    Cycle=@{Base=$recessionDepth; Low=[decimal]'.050'; High=[decimal]'.115'}
    Nwc=@{Base=$targetNwc; Low=[decimal]'.027'; High=[decimal]'.073'}
    Contracts=@{Base=[decimal]0; Low=[decimal]'-.006'; High=[decimal]'.008'}
    Tax=@{Base=$cashTaxRate; Low=[decimal]'.22'; High=[decimal]'.29'}
    Refinance=@{Base=$longInterestRate; Low=[decimal]'.041'; High=[decimal]'.059'}
    Return=@{Base=$moatReturn; Low=[decimal]'.105'; High=[decimal]'.15'}
    OpeningSweep=@{Base=$openingSweep; Low=[decimal]0; High=[decimal]315}
    Recovery=@{Base=$distress.BuyerAnnualCash; Low=[decimal]1350; High=[decimal]2200}
}
