# USD billions except per-share, per-unit, quantity and rates specified in comments.
# All forecasts in this file are judgments. Filed anchors are identified in the stage document.
$valuationDate = [datetime]'2026-11-30'
[decimal]$riskFree = '0.0493'
[decimal]$premium = '0.0441'
[decimal]$shares = '3.543585269'
[decimal]$sensitivity = '0.01'
$odds = [ordered]@{ M = [decimal]'.30'; A = [decimal]'.20'; R = [decimal]'.08'; E = [decimal]'.15'; C = [decimal]'.15'; P = [decimal]'.10'; D = [decimal]'.02' }

# Tesla Q3 Form 10-Q, balance sheet, Notes 1, 2, 6–8, 13.
$t = @{
    Assets = [decimal]'157.517'; CurrentAssets = [decimal]'70.402'
    Liab = [decimal]'67.628'; CurrentLiab = [decimal]'40.492'
    Cash = [decimal]'45.447'; RestrictedSecurities = [decimal]'.231'
    Reserve = [decimal]'6.000'; DTA = [decimal]'7.908'
    Digital = [decimal]'.962'; EquityInvestment = [decimal]'2.865'
    CurrentDebt = [decimal]'1.387'; TotalDebt = [decimal]'9.523'
    LinkedCurrent = [decimal]'1.311'; LinkedNoncurrent = [decimal]'1.988'
    CurrentOpLease = [decimal]'1.075'; CapitalPayables = [decimal]'3.667'
    BridgeDeltaWC = [decimal]'.900'; BridgeOther = [decimal]'.020'
    BridgeRate = [decimal]'.025'; BridgeTax = [decimal]'.23'
    BridgeNCI = [decimal]'.016'; BridgeInterestLinked = [decimal]'.045'
}
# SpaceX Q3 Form 10-Q, balance sheet, Notes 8–11; GPU commitment filed October 26.
$s = @{
    Assets = [decimal]'254.045'; CurrentAssets = [decimal]'100.975'
    Liab = [decimal]'77.277'; CurrentLiab = [decimal]'32.738'
    Cash = [decimal]'89.855'; RestrictedSecurities = [decimal]'0'
    Reserve = [decimal]'10'; DTA = [decimal]'.388'
    Digital = [decimal]'1.573'; EquityInvestment = [decimal]'.653'
    CurrentDebt = [decimal]'2.698'; TotalDebt = [decimal]'38.844'
    LinkedCurrent = [decimal]'0'; LinkedNoncurrent = [decimal]'0'
    CurrentOpLease = [decimal]'.374'; CapitalPayables = [decimal]'11.827'
    BridgeDeltaWC = [decimal]'.900'; BridgeOther = [decimal]'.30'
    BridgeRate = [decimal]'.067'; BridgeTax = [decimal]'.24'
    BridgeNCI = [decimal]'0'; BridgeInterestLinked = [decimal]'0'
}

# FY22–FY25, then September 2026 TTM. Same IC bridge definition as the forecast.
# Year-end/minimum cash proxies are defined against the smaller earlier business.
[decimal[]]$histAssets = @(82.338,106.618,122.070,137.806,157.517)
[decimal[]]$histLiab = @(36.440,43.009,48.390,54.941,67.628)
[decimal[]]$histCash = @(22.185,29.094,36.563,44.059,45.447)
[decimal[]]$histReserve = @(4,5,5.5,6,6)
[decimal[]]$histRestrictedShort = @(0,0,.232,.254,.231)
[decimal[]]$histDTA = @(.247,6.733,6.524,6.925,7.908)
[decimal[]]$histOtherExcess = @(.184,.184,1.076,1.008,3.827)
[decimal[]]$histDebt = @(3.099,5.230,8.213,8.376,9.523)
[decimal[]]$histLinked = @(1.541,3.760,4.802,3.629,3.299)
[decimal[]]$histEBIT = @(13.656,8.891,7.076,4.355,3.466)
[decimal[]]$histTaxes = @(1.132,-5.001,1.837,1.423,.935)
[decimal[]]$histPretax = @(13.719,9.973,8.990,5.278,4.214)
[decimal[]]$histCashTaxes = @(1.203,1.119,1.330,1.232)
[decimal[]]$histAdjEBIT = @(12.056,7.101,4.997,2.856,2.000)
[decimal]$historyTaxNorm = '.23'

# Common Q4 2026 Tesla assumptions (quarter figures) and FY 2027–2036 drivers below.
# Vehicle units million, net vehicle yield USD thousand, $/month for FSD, GWh, USD B per GWh.
$qTesla = @{
    Units = [decimal]'.486'; Yield = [decimal]'40.8'; FSD = [decimal]'.95'; FsdPrice = [decimal]'83'
    Lease = [decimal]'.32'; Credits = [decimal]'.17'; Services = [decimal]'4.70'
    Storage = [decimal]'16.0'; StorageYield = [decimal]'.213'; Solar = [decimal]'.19'
    AutoGM = [decimal]'.155'; ServicesGM = [decimal]'.137'; EnergyGM = [decimal]'.240'
    FsdGM = [decimal]'.72'; LeaseGM = [decimal]'.43'
    RD = [decimal]'2.90'; SGA = [decimal]'2.06'; SBC = [decimal]'1.20'
    DA = [decimal]'1.80'; Capex = [decimal]'7.35'; Other = [decimal]'.030'
}
[decimal]$openingActiveFleet = '8.55'
[decimal]$annualRetirement = '.042'
[decimal]$openingStorageInstalled = '120'
[decimal]$storageRetirement = '.029'
[decimal]$fleetVehicleCost = '26'
[decimal]$fleetLife = '5'
[decimal]$fleetDepotCapex = '.16'
[decimal]$fleetDepotDA = '.12'
[decimal]$tslaTaxShield = '.700'
[decimal]$tslaShieldAnnualLimit = '.24'
[decimal]$lossUseLimit = '.80'

$core = @{
    Units      = [decimal[]]@(1.88,2.05,2.24,2.44,2.62,2.78,2.92,3.05,3.17,3.235)
    Yield      = [decimal[]]@(40.5,39.8,39.4,39.2,39.0,39.1,39.3,39.6,39.9,40.2)
    FSD        = [decimal[]]@(1.15,1.42,1.73,2.07,2.41,2.72,2.99,3.20,3.38,3.50)
    FsdPrice   = [decimal[]]@(83,82,81,80,79,78,77,77,77,77)
    Lease      = [decimal[]]@(1.31,1.39,1.49,1.59,1.68,1.76,1.83,1.89,1.96,2.03)
    Credits    = [decimal[]]@(.55,.41,.30,.22,.14,.10,.06,.03,.01,0)
    ServYield  = [decimal[]]@(1.98,1.99,2.00,2.00,2.00,2.00,1.99,1.98,1.97,1.96)
    Storage    = [decimal[]]@(67,81,96,112,128,143,157,169,179,185)
    StorageYield = [decimal[]]@(.202,.194,.186,.180,.175,.172,.170,.169,.168,.167)
    Solar      = [decimal[]]@(.77,.81,.85,.89,.93,.97,1.01,1.05,1.09,1.13)
    AutoGM     = [decimal[]]@(.161,.175,.183,.190,.194,.196,.196,.194,.191,.188)
    ServicesGM = [decimal[]]@(.134,.141,.146,.152,.153,.153,.152,.150,.147,.145)
    EnergyGM   = [decimal[]]@(.244,.240,.236,.231,.228,.224,.220,.218,.215,.215)
    FsdGM      = [decimal[]]@(.72,.72,.72,.71,.70,.70,.69,.68,.67,.67)
    LeaseGM    = [decimal[]]@(.43,.43,.43,.43,.43,.43,.43,.43,.43,.43)
    RD         = [decimal[]]@(10.5,9.8,9.1,8.8,8.6,8.7,8.9,9.1,9.4,9.7)
    SGA        = [decimal[]]@(8.0,8.1,8.2,8.5,8.9,9.3,9.7,10.1,10.5,10.9)
    SBC        = [decimal[]]@(4.7,4.5,4.2,4.1,4.1,4.1,4.2,4.3,4.4,4.5)
    CAPRate    = [decimal[]]@(.151,.114,.094,.085,.079,.074,.071,.069,.067,.066)
    DARate     = [decimal[]]@(.073,.077,.076,.073,.069,.065,.062,.059,.057,.056)
    WC         = [decimal[]]@(-.034,-.031,-.029,-.028,-.027,-.026,-.026,-.026,-.026,-.026)
    Other      = [decimal[]]@(.14,.14,.14,.14,.14,.14,.14,.14,.14,.14)
}
$erosion = @{
    Units      = [decimal[]]@(1.69,1.62,1.59,1.57,1.60,1.63,1.65,1.67,1.69,1.71)
    Yield      = [decimal[]]@(39.6,38.3,37.5,37.1,36.8,36.7,36.7,36.9,37.2,37.6)
    FSD        = [decimal[]]@(1.03,1.12,1.19,1.24,1.27,1.30,1.33,1.36,1.38,1.40)
    FsdPrice   = [decimal[]]@(80,77,74,72,70,69,68,68,68,68)
    Lease      = [decimal[]]@(1.15,1.08,1.04,1.02,1.00,1.00,1.00,1.00,1.00,1.00)
    Credits    = [decimal[]]@(.45,.30,.20,.13,.08,.04,.01,0,0,0)
    ServYield  = [decimal[]]@(1.94,1.89,1.85,1.82,1.80,1.78,1.76,1.74,1.73,1.72)
    Storage    = [decimal[]]@(62,69,76,83,89,94,99,103,107,111)
    StorageYield = [decimal[]]@(.196,.179,.166,.157,.151,.148,.146,.146,.146,.146)
    Solar      = [decimal[]]@(.71,.70,.69,.68,.68,.68,.68,.68,.68,.68)
    AutoGM     = [decimal[]]@(.141,.126,.119,.124,.129,.134,.138,.140,.140,.140)
    ServicesGM = [decimal[]]@(.125,.120,.115,.111,.105,.101,.099,.098,.098,.098)
    EnergyGM   = [decimal[]]@(.221,.200,.184,.168,.158,.153,.150,.150,.150,.150)
    FsdGM      = [decimal[]]@(.69,.67,.65,.64,.63,.61,.60,.60,.60,.60)
    LeaseGM    = [decimal[]]@(.40,.39,.38,.37,.36,.35,.35,.35,.35,.35)
    RD         = [decimal[]]@(9.3,8.2,7.1,6.1,5.5,5.4,5.4,5.4,5.5,5.6)
    SGA        = [decimal[]]@(7.8,7.2,6.7,6.3,5.9,5.7,5.7,5.7,5.8,5.9)
    SBC        = [decimal[]]@(4.3,3.9,3.6,3.4,3.3,3.3,3.3,3.3,3.4,3.4)
    CAPRate    = [decimal[]]@(.138,.089,.068,.059,.056,.055,.055,.055,.055,.055)
    DARate     = [decimal[]]@(.076,.081,.080,.074,.066,.061,.057,.054,.052,.051)
    WC         = [decimal[]]@(-.018,-.013,-.011,-.010,-.010,-.010,-.010,-.010,-.010,-.010)
    Other      = [decimal[]]@(.10,.08,.07,.06,.06,.06,.06,.06,.06,.06)
}

# A: end-of-year owned active fleet, millions. Paid miles thousand/year per active vehicle.
$a = @{
    Fleet = [decimal[]]@(.036,.095,.190,.320,.480,.645,.790,.905,.983,1.013)
    InitialFleet = [decimal]'.005'
    Miles = [decimal[]]@(18,22,25,28,30,31,32,33,34,34.3)
    Fare = [decimal[]]@(1.25,1.21,1.16,1.12,1.08,1.05,1.03,1.02,1.01,1.00)
    GM = [decimal[]]@(-.18,.01,.13,.22,.28,.33,.35,.36,.36,.35)
    RD = [decimal[]]@(1.05,1.50,1.72,1.92,2.08,2.15,2.15,2.13,2.12,2.10)
    SGA = [decimal[]]@(.32,.42,.52,.67,.80,.92,1.01,1.10,1.17,1.23)
    ComputeCap = [decimal[]]@(2.0,2.2,1.9,1.5,1.3,1.15,1.05,1,1,1)
    SBC = [decimal[]]@(.25,.34,.42,.48,.56,.60,.65,.70,.72,.75)
}
# R: units million at average hardware plus earned service revenue per unit in USD thousand.
$rob = @{
    Units = [decimal[]]@(.006,.021,.062,.133,.226,.323,.412,.481,.538,.568)
    Yield = [decimal[]]@(34,31,29,27,26,25.5,25,24.8,24.7,24.6)
    GM = [decimal[]]@(-.25,-.07,.09,.18,.24,.28,.31,.32,.32,.31)
    RD = [decimal[]]@(.70,.87,1.02,1.15,1.25,1.32,1.37,1.40,1.42,1.44)
    SGA = [decimal[]]@(.16,.22,.31,.44,.58,.71,.82,.90,.96,1.02)
    Cap = [decimal[]]@(.9,1.23,1.7,2.0,2.2,2.12,1.84,1.65,1.55,1.48)
    DA = [decimal[]]@(.16,.28,.47,.68,.91,1.12,1.22,1.27,1.30,1.32)
    SBC = [decimal[]]@(.15,.21,.26,.30,.34,.37,.39,.40,.41,.42)
}
# E: GWh, fraction of cumulative installed storage on service, USD/kWh/year.
$energy = @{
    GWh = [decimal[]]@(75,95,119,146,175,204,230,249,264,274)
    Attach = [decimal[]]@(.30,.34,.38,.42,.46,.50,.54,.57,.60,.62)
    Fee = [decimal[]]@(7,7.3,7.6,7.9,8.2,8.5,8.7,8.8,8.9,9)
    HardwareLift = [decimal[]]@(.003,.008,.018,.025,.031,.035,.037,.039,.039,.038)
    ServiceGM = [decimal]'.60'; AdditionalRD = [decimal]'.30'
    AdditionalSGA = [decimal]'.013'; BuildCap = [decimal]'.067'
    ExtraDA = [decimal]'.044'; ExtraSBC = [decimal]'.15'
}

# SpaceX: external launches times realized billions per launch plus program revenue;
# average Starlink service lines million times monthly ARPU plus non-consumer sales;
# average billable-equivalent computing GW times revenue/GW plus software and X.
$qSpace = @{
    Space = [decimal]'1.85'; Connect = [decimal]'5.70'; SI = [decimal]'8.20'
    GMSp = [decimal]'.74'; GMCo = [decimal]'.55'; GMSI = [decimal]'.63'
    RD = [decimal]'4.60'; SGA = [decimal]'1.73'; SBC = [decimal]'2.10'
    DA = [decimal]'3.90'; Capex = [decimal]'16.00'; Other = [decimal]'.30'
}
$sx = @{
    Launch = [decimal[]]@(47,52,57,63,69,75,80,85,89,93)
    LaunchYield = [decimal[]]@(.104,.105,.104,.104,.103,.102,.102,.102,.102,.102)
    Programs = [decimal[]]@(2.5,2.85,3.2,3.6,4.0,4.4,4.75,5.0,5.20,5.40)
    Subs = [decimal[]]@(19,25,32,39,46,53,59,64,68.5,72)
    ARPU = [decimal[]]@(66,63,61,59,57,56,55,54,54,54)
    Enterprise = [decimal[]]@(12.4,15.4,18.5,21.1,23.7,26.2,28.3,30.3,32,33.5)
    GW = [decimal[]]@(3.10,4.4,5.8,7.2,8.4,9.4,10.3,11.0,11.5,12.0)
    BillPerGW = [decimal[]]@(12.5,11.6,10.7,10.0,9.5,9.0,8.7,8.5,8.4,8.3)
    Software = [decimal[]]@(8.0,10.6,13.4,16.0,18.3,20.2,21.7,23.0,24.3,25.4)
    GMSp = [decimal[]]@(.71,.70,.69,.68,.67,.67,.66,.65,.64,.64)
    GMCo = [decimal[]]@(.553,.563,.570,.573,.572,.567,.561,.554,.549,.545)
    GMSI = [decimal[]]@(.60,.57,.55,.53,.52,.51,.50,.49,.48,.48)
    RD = [decimal[]]@(21,24,26,28,29,30,31,31,31.5,32)
    SGA = [decimal[]]@(8,10,12,13.6,14.9,16.1,17.2,18.1,18.8,19.5)
    SBC = [decimal[]]@(7.4,8.0,8.5,8.8,9.0,9.1,9.3,9.4,9.5,9.6)
    DA = [decimal[]]@(22,29,35,38,39,39,38,37,36,36)
    CapBase = [decimal[]]@(49,46,46,45,45,44,43,42,42,42)
    LeaseDraw = [decimal[]]@(40,0,0,0,0,0,0,0,0,0)
    LeaseRepay = [decimal[]]@(4,8,8,8,8,4,0,0,0,0)
    Other = [decimal[]]@(1.15,1.10,1.05,1.0,1.0,1.0,.95,.90,.90,.90)
    WC = [decimal[]]@(.035,.032,.031,.030,.030,.032,.034,.036,.038,.040)
}
# Transaction pro forma: related-party billings and matching basis, and integration burden.
[decimal]$spaceStakeShares = '.018990195'
[decimal]$spaceCommonShares = '13.579'
[decimal]$relatedAsset = '.729'
[decimal]$relatedDeferredCurrent = '.516'
[decimal]$relatedDeferredLong = '.132'
[decimal]$relatedDeferred = '.648'
[decimal]$relatedCashRevenue = '1.0'
[decimal]$relatedSellerMargin = '.235'
[decimal[]]$integration = @(1.35,.8,.35,.15,0,0,0,0,0,0)
[decimal]$transactionCost = '.8'

$policies = @{
    C = @{ G=[decimal]'.0275'; Spread=[decimal]'.0100'; Tax=[decimal]'.23'; DebtRate=[decimal]'.033'; WCShift=[decimal]0 }
    A = @{ G=[decimal]'.0300'; Spread=[decimal]0; Tax=[decimal]'.24'; DebtRate=[decimal]'.043'; WCShift=[decimal]'.010' }
    R = @{ G=[decimal]'.0275'; Spread=[decimal]0; Tax=[decimal]'.24'; DebtRate=[decimal]'.037'; WCShift=[decimal]'.004' }
    E = @{ G=[decimal]'.0300'; Spread=[decimal]'.0116'; Tax=[decimal]'.23'; DebtRate=[decimal]'.034'; WCShift=[decimal]'-.012' }
    P = @{ G=[decimal]'.0200'; Spread=[decimal]0; Tax=[decimal]'.23'; DebtRate=[decimal]'.050'; WCShift=[decimal]0 }
    M = @{ G=[decimal]'.0300'; Spread=[decimal]'.0104'; Tax=[decimal]'.25'; DebtRate=[decimal]'.059'; WCShift=[decimal]0 }
    S = @{ G=[decimal]'.0325'; Spread=[decimal]'.0104'; Tax=[decimal]'.25'; DebtRate=[decimal]'.067'; WCShift=[decimal]0 }
}
[decimal]$linkedInterestRate = '.045'
[decimal]$tslaNCI = '.00065'
[decimal[]]$nonDeductibleCEO = @(.95,.95,.95,.95,.90,.85,.65,.40,.15,0)
[decimal[]]$robotAwardCost = @(0,0,0,.25,.60,.90,1.05,1.05,.65,0)
[decimal[]]$erosionExitCost = @(.45,.55,.25,0,0,0,0,0,0,0)
[int]$preFadePeriod = 5
[decimal]$mergeOwnershipSensitivity = '.05'
[decimal]$period9CalibrationWeight = '.5'

# Distressed parent/group recovery in USD B, using the latest hard assets as ceiling.
# Haircuts are judgments at resolution. Disposal and claim frictions are incremental.
$distress = @{
    Period=5; ResidualCash=[decimal]6; ClaimDebt=[decimal]21
    Receivables=[decimal]'4.636'; ReceivableRecovery=[decimal]'.72'
    Inventory=[decimal]'14.092'; InventoryRecovery=[decimal]'.45'
    HardAssets=[decimal]'59.091'; HardRecovery=[decimal]'.47'
    OtherAssets=[decimal]3; OtherRecovery=[decimal]'.30'
    SupplierAndEmployeeClaims=[decimal]24; WarrantyDepositsAndPriority=[decimal]11
    SaleCosts=[decimal]4; NCIAndOtherPriority=[decimal]1
}
