# All currency and transaction volumes are in billions, except per-unit prices.
$Treasury = [decimal]0.0508
$EquityPremium = [decimal]0.0462
$Shares = [decimal]2.053667070
$UsdPerEur = [decimal]1.0801
$DateValued = [datetime]'2026-12-04'
$LastBalanceDate = [datetime]'2026-09-30'
$Q4End = [datetime]'2026-12-31'
$Q4FractionBefore = [decimal]($DateValued - $LastBalanceDate).Days / ($Q4End - $LastBalanceDate).Days
$Q4FractionAfter = 1 - $Q4FractionBefore
$FY27Fraction = [decimal](($DateValued.AddYears(1) - $Q4End).Days) / ($Q4End.AddYears(1) - $Q4End).Days

$ReportedCash = [decimal]10.068
$MinimumCash = [decimal]2.5
$ReportedEquity = [decimal]28.575
$RedeemableEquity = [decimal]0.388
$LegacyMinority = [decimal]1.304
$ReportedNotes = [decimal]15.664
$EstimatedFinanceLease = [decimal]0.12
$OpeningTaxAssets = [decimal]10.093
$ReportedStrategicHoldings = [decimal]11.473
$ReportedSwaps = [decimal]1.50
$TargetDirectStake = [decimal]3.10
$PledgedAurora = [decimal]0.87
$VatCashPayment = [decimal]1.50
$VATP1 = [decimal]1.50

$DealFullEquityEur = [decimal]13.0
$DealCurrentOwnership = [decimal]0.245
$DealSecuredOwnership = [decimal]0.8713
$DealSellerProceeds = [decimal]1.6
$DealTermFundingEur = [decimal]4
$DealBridgeDraw = [decimal]0.68
$DealInheritedNetDebt = [decimal]1.4
$DealOpeningWorkingCapital = [decimal]-0.55
$DealPurchaseIntangibles = [decimal]1.35
$DealIntegration = [decimal[]]@(0.12,0.45,0.32,0.19,0.12,0,0,0,0,0)

$OpeningTradeAssets = [decimal]7.185
$OpeningTradeLiability = [decimal]9.990
$OpeningCollateral = [decimal]11.372
$OpeningClaims = [decimal]13.709
$OpeningPlant = [decimal]3.186
$OpeningGoodwill = [decimal]10.577
$OperatingLeaseAssets = [decimal]1.634
$OperatingLeaseLiability = [decimal]2.073

$Quarter = @{
    Rides = [decimal]2.55; Orders = [decimal]1.83
    MobilityBooked = [decimal]32; DeliveryBooked = [decimal]30.4
    FreightRevenue = [decimal]1.85; Loads = [decimal]0.00108
    MobilityRecognized = [decimal]8.24; DeliveryRecognized = [decimal]5.95
    NormalizedEBIT = [decimal]2.43; DA = [decimal]0.21
    Capex = [decimal]0.13; InsuranceNetInvestment = [decimal]-0.12
    TradeInvestment = [decimal]0.1; ContractInvestment = [decimal]0.12
    Interest = [decimal]0.16; CashTax = [decimal]0.10
    ShareRepurchasesAndOtherNetOutflows = [decimal]0.80
}
$FY27 = @{
    Rides = [decimal]11.2; Orders = [decimal]7.20; Loads = [decimal]0.0042
    MobilityFare = [decimal]12.80; DeliveryBasket = [decimal]16.80
    MobilityRecognizedPerRide = [decimal]3.28
    DeliveryRecognizedPerOrder = [decimal]3.51; FreightRate = [decimal]1680
}

# From P1 to P10. P1 units below are built from the stub and calendar FY27.
$MobilityFare = [decimal[]]@(12.8,13,13.25,13.55,13.85,14.17,14.5,14.82,15.10,15.40)
$AvFare = [decimal[]]@(12.0,12,11.9,11.8,11.7,11.65,11.7,11.8,11.9,12.02)
$DeliveryBasket = [decimal[]]@(16.8,17.00,17.22,17.45,17.69,17.95,18.22,18.50,18.82,19.17)
$DeliveryOrders = [decimal[]]@(0,7.65,8.17,8.66,9.05,9.81,10.52,11.13,11.63,11.91)
$LaborOrders = [decimal[]]@(0,7.62,7.82,7.95,8.10,8.48,8.96,9.38,9.70,9.99)
$TargetOrders = [decimal[]]@(0,3.56,3.78,4.00,4.24,4.54,4.85,5.11,5.35,5.48)
$TargetBasket = [decimal[]]@(0,12.5,12.6,12.72,12.86,13.02,13.21,13.4,13.58,13.80)
$TargetTake = [decimal[]]@(0,.306,.303,.300,.297,.294,.292,.291,.290,.290)
$DeliveryFee = [decimal[]]@(.178,.177,.176,.175,.174,.173,.172,.171,.1705,.170)
$DeliveryAncillary = [decimal[]]@(.031,.032,.033,.034,.035,.036,.038,.040,.042,.044)
$DeliveryPayout = [decimal[]]@(.087,.087,.0865,.086,.0855,.085,.085,.085,.085,.085)
$DeliveryService = [decimal[]]@(1.12,1.115,1.11,1.108,1.11,1.119,1.130,1.144,1.16,1.176)
$PaymentDelivery = [decimal[]]@(.0145,.0144,.0142,.014,.0138,.0136,.0134,.0133,.0132,.0131)
$TargetDirect = [decimal[]]@(0,.183,.179,.175,.173,.169,.166,.164,.163,.162)
$TargetService = [decimal[]]@(0,1.165,1.160,1.155,1.151,1.146,1.143,1.145,1.148,1.150)

$FreightLoads = [decimal[]]@(0,.00433,.00453,.00419,.00365,.00391,.00418,.00433,.00451,.00465)
$ShipperRate = [decimal[]]@(0,1690,1634,1535,1488,1542,1629,1684,1704,1720)
$CarrierRate = [decimal[]]@(0,1535,1484,1396,1362,1401,1477,1523,1546,1564)
$FreightOverhead = [decimal[]]@(157,155,153,151,149,149,150,151,153,154)
$CorporateVariable = [decimal[]]@(.052,.049,.046,.043,.041,.039,.038,.038,.038,.038)
$CorporateBase = [decimal]1.08
$CorporateInflation = [decimal]0.025
$LegalRunRate = [decimal]0.0035
$CoreCapexRate = [decimal[]]@(.0085,.009,.0095,.010,.010,.0105,.0105,.011,.011,.011)
$CoreDARate = [decimal[]]@(.0133,.0127,.0122,.0118,.0115,.0113,.0111,.011,.011,.011)
$CoreSbcRates = [decimal[]]@(.035,.034,.033,.032,.031,.030,.029,.028,.028,.028)
$TradeNetRate = [decimal[]]@(-.030,-.029,-.028,-.027,-.027,-.027,-.026,-.026,-.025,-.025)
$ReserveRate = [decimal]0.114
$CollateralRatio = [decimal[]]@(.84,.85,.86,.87,.88,.89,.90,.90,.90,.90)
$TaxRatePath = [decimal[]]@(.09,.12,.15,.18,.20,.22,.23,.24,.24,.24)
$BaseCashNormalTax = [decimal]0.24
$InterestRates = [decimal[]]@(.041,.049,.052,.055,.056,.057,.057,.057,.057,.057)
$TargetCapexRate = [decimal]0.025
$TargetDA = [decimal]0.024
$TargetTradeRate = [decimal]-0.04
$TargetPpaDA = [decimal[]]@(0,.25,.24,.22,.19,.16,.13,.09,.05,.02)
$FarePayment = [decimal]0.014
$PlatformSbcShareInCost = [decimal]1
$AvReplacementRate = [decimal]0.20
$AvUnitPrice = [decimal]60000
$AnnualTripsPerRobotaxi = [decimal]6500
$OperatingCashSalesRate = [decimal]0.035

$Mobility = @{
    Hybrid = @{
        Rides = [decimal[]]@(0,12.55,13.85,15.05,16.05,17.80,19.45,21.06,22.72,23.60)
        Av = [decimal[]]@(.005,.035,.10,.22,.42,.59,.77,.96,1.14,1.27)
        Fee = [decimal[]]@(.252,.247,.241,.237,.234,.230,.226,.222,.219,.217)
        Direct = [decimal[]]@(.050,.049,.048,.047,.046,.045,.044,.043,.042,.042)
        Support = [decimal[]]@(.97,.968,.969,.973,.978,.986,.995,1.005,1.02,1.035)
        AvFee = [decimal[]]@(.28,.275,.27,.26,.25,.246,.243,.241,.239,.238)
        AvDirect = [decimal]0.080; AvSupport = [decimal]0.85
        Owned = [decimal[]]@(.32,.27,.22,.17,.14,.11,.10,.09,.08,.08)
        PartnerSpend = [decimal[]]@(.33,.43,.49,.52,.46,.37,.28,.22,.19,.18)
    }
    Aggregator = @{
        Rides = [decimal[]]@(0,12.68,14.30,16.30,18.40,22.30,27.25,31.90,35.40,36.82)
        Av = [decimal[]]@(.005,.055,.19,.45,.89,1.66,2.75,4.02,5.45,6.00)
        Fee = [decimal[]]@(.252,.247,.241,.235,.228,.222,.216,.210,.206,.204)
        Direct = [decimal[]]@(.050,.049,.048,.046,.044,.042,.040,.038,.036,.036)
        Support = [decimal[]]@(.97,.963,.962,.967,.968,.972,.982,.993,1.012,1.03)
        AvFee = [decimal[]]@(.28,.270,.258,.246,.235,.225,.217,.212,.208,.206)
        AvDirect = [decimal]0.072; AvSupport = [decimal]0.75
        Owned = [decimal[]]@(.32,.30,.27,.24,.20,.17,.14,.12,.115,.11)
        PartnerSpend = [decimal[]]@(.33,.60,.78,.90,.92,.86,.69,.49,.37,.31)
    }
    Bypass = @{
        Rides = [decimal[]]@(0,12.44,13.50,14.35,15.02,15.60,15.94,16.20,16.56,16.99)
        Av = [decimal[]]@(.005,.035,.11,.23,.39,.46,.50,.52,.53,.54)
        Fee = [decimal[]]@(.252,.244,.231,.218,.207,.198,.192,.188,.186,.185)
        Direct = [decimal[]]@(.050,.050,.049,.048,.047,.046,.045,.043,.042,.041)
        Support = [decimal[]]@(.97,.986,1.012,1.029,1.04,1.048,1.043,1.038,1.032,1.03)
        AvFee = [decimal[]]@(.28,.27,.25,.23,.21,.20,.19,.182,.179,.178)
        AvDirect = [decimal]0.092; AvSupport = [decimal]0.88
        Owned = [decimal[]]@(.32,.28,.23,.18,.15,.12,.10,.09,.085,.08)
        PartnerSpend = [decimal[]]@(.33,.47,.55,.58,.50,.37,.27,.22,.19,.17)
    }
    Labor = @{
        Rides = [decimal[]]@(0,12.47,13.37,14.01,14.52,15.41,16.56,17.52,18.41,19.00)
        Av = [decimal[]]@(.005,.038,.105,.235,.43,.59,.78,.96,1.11,1.24)
        Fee = [decimal[]]@(.252,.244,.235,.229,.224,.219,.215,.210,.207,.205)
        Direct = [decimal[]]@(.050,.053,.055,.058,.060,.061,.060,.058,.057,.056)
        Support = [decimal[]]@(.97,.995,1.025,1.08,1.10,1.12,1.12,1.125,1.129,1.132)
        AvFee = [decimal[]]@(.28,.275,.27,.26,.25,.246,.243,.241,.239,.238)
        AvDirect = [decimal]0.080; AvSupport = [decimal]0.86
        Owned = [decimal[]]@(.32,.27,.22,.17,.14,.11,.10,.09,.08,.08)
        PartnerSpend = [decimal[]]@(.33,.45,.52,.54,.48,.40,.33,.27,.23,.20)
    }
}

$Cases = @(
    @{ ID='A'; Path='Hybrid'; Close=$true;  Probability=[decimal]0.40; Size5=102; Size10=152 },
    @{ ID='B'; Path='Hybrid'; Close=$false; Probability=[decimal]0.07; Size5=91; Size10=133 },
    @{ ID='C'; Path='Aggregator'; Close=$true;  Probability=[decimal]0.25; Size5=109; Size10=181 },
    @{ ID='D'; Path='Aggregator'; Close=$false; Probability=[decimal]0.04; Size5=98; Size10=163 },
    @{ ID='E'; Path='Bypass'; Close=$true;  Probability=[decimal]0.15; Size5=93; Size10=119 },
    @{ ID='F'; Path='Bypass'; Close=$false; Probability=[decimal]0.03; Size5=82; Size10=101 },
    @{ ID='G'; Path='Labor'; Close=$true;  Probability=[decimal]0.04; Size5=89; Size10=119 },
    @{ ID='H'; Path='Labor'; Close=$false; Probability=[decimal]0.01; Size5=78; Size10=101 },
    @{ ID='I'; Path='Distress'; Close=$false; Probability=[decimal]0.01; Size5=0; Size10=0 }
)

# Low / starting / high. Driver changes ramp from P2 unless the row is inherently a spot amount.
$Ranges = [ordered]@{
    'TerminalGrowth'   = [decimal[]]@(.021,.030,.038)
    'MobilitySpread'   = [decimal[]]@(-.022,0,.014)
    'DeliverySpread'   = [decimal[]]@(-.022,0,.017)
    'MobilityVolume'   = [decimal[]]@(-.15,0,.16)
    'DeliveryVolume'   = [decimal[]]@(-.14,0,.15)
    'CorporateCosts'   = [decimal[]]@(-.009,0,.012)
    'NormalCashTax'    = [decimal[]]@(.21,.24,.29)
    'AvOwnership'      = [decimal[]]@(.05,.11,.27)
    'TargetSpread'     = [decimal[]]@(-.015,0,.015)
    'TargetVolume'     = [decimal[]]@(-.15,0,.15)
    'TerminalReturn'   = [decimal[]]@(.115,.14,.19)
    'ReserveCollateral'= [decimal[]]@(.80,.90,1)
    'TradeCapital'     = [decimal[]]@(-.015,0,.03)
    'CoreCapex'        = [decimal[]]@(.007,.011,.019)
    'PortfolioRecovery'= [decimal[]]@(.65,.85,1)
    'DealFunding'     = [decimal[]]@(3.1,5,7.5)
    'DebtRate'        = [decimal[]]@(.049,.057,.068)
    'MinimumCash'     = [decimal[]]@(1.5,2.5,4.25)
    'BlockStakeRecovery'= [decimal[]]@(.40,.70,.95)
    'VatRecovery'     = [decimal[]]@(0,.25,.65)
    'PartnerCapital'  = [decimal[]]@(.72,1,1.65)
}
$Inputs = @{}
foreach ($Key in $Ranges.Keys) { $Inputs[$Key] = $Ranges[$Key][1] }
if ($Mode -eq 'Base') {
    $Inputs.DeliveryVolume = [decimal]0.03 # Broader grocery distribution and repeat-order evidence.
}
if ($Assumption) {
    if (!$Inputs.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $Inputs[$Assumption] = $Endpoint
}



