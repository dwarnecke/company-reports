# USD billions, millions of units, USD ASPs, and decimal ratios.
# Product arrays: client units/ASP/other, server units/ASP/other,
# external fab wafers in millions/ASP/packaging & engineering, consolidated All Other.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Growth = [decimal]0.0275
$Shares = [decimal]5.439
$DebtReported = [decimal]50.134
$FinanceLeaseProxy = [decimal]0.125
$CashAndShortInvestments = [decimal]54.005
$OperatingCash = [decimal]10
$RingFencedCash = [decimal]1.5
$EquityInvestmentsBook = [decimal]8.798
$InvestmentRecovery = [decimal]7.0
$TaxClaimsBook = [decimal]9.9
# Collect only the existing claims here. Forecast only credits on future investment.
$TaxClaimCollections = @([decimal]5.9,[decimal]2.2,[decimal]0.6)
$SLPReceivable = [decimal]0.478
$SLPExpenseDue = [decimal]0.215
$EscrowLiability = [decimal]13.7
$EscrowCash = @([decimal]0.44,[decimal]0.44,[decimal]0.44)
$LegalAccrual = [decimal]1.312
$ReportedAssets = [decimal]228.574
$ReportedBookEquity = [decimal]131.556
$TradeReceivables = [decimal]4.093
$Inventory = [decimal]13.068
$Payables = [decimal]8.831
$CompensationAccrual = [decimal]3.905
$CustomerDeposits = [decimal]1.7
$DepreciableAndAmortizableAssets = [decimal]107.758
$StubFraction = [decimal]69 / 91
$FutureQ4Fraction = [decimal]22 / 91
$FY27Fraction = [decimal]343 / 364
$StubCommonIncome = [decimal]1.325
$StubDA = [decimal]3.15
$StubGrossCapex = [decimal]4.5
$StubGrant = [decimal]0.3
$StubWCInvestment = [decimal]0.85
$StubOtherInvestment = [decimal]0.75
$StubBorrowing = [decimal]0
$Q4Sales = @(7.45,7.25,0.32,0.48)
$FY27 = @(154,151,3.55,17,1440,3.72,0,0,1.17,2.03)
$CashTaxRate = [decimal]0.225
$ForeignCashTaxFloor = [decimal]0.006
$TaxShield = [decimal]2.3
$TaxShieldUse = [decimal]0.45
$ClassiqCash = [decimal]1.9
$CycleDepth = [decimal]0.22
$CycleWCBuild = [decimal]1.5
$ClientOtherCost = [decimal]0.68
$ServerOtherCost = [decimal]0.65
$FoundryOtherCost = [decimal]0.65
$OtherOperatingMargin = [decimal]0.12
# Diagnostics for comparable factory loads, inclusive of effective yields.
$OpeningCaptiveShare = @([decimal]0.80,[decimal]0.85)
$EndingCaptiveShare = @{ A=@(.78,.82); B=@(.88,.89); C=@(.22,.19); D=@(.42,.32); E=@(.40,.50) }
$EffectiveClientPlatformsPerWafer = [decimal]150
$EffectiveServerSocketsPerWafer = [decimal]48
$MatureWaferRevenueShare = [decimal]0.60
$MatureMerchantWaferPrice = [decimal]2750
# Historical ROIC proxies use a simpler, consistent FY24/FY25 measure because
# the full Sep-2026 tax/escrow reclassification has no like-for-like history.
$HistoricalCapitalInputs = [ordered]@{
    FY24=@(-11.678,105.032,50.011,22.062)
    FY25=@(-2.214,126.360,46.585,37.416)
}
$HistoricalTTMEBIT = [decimal]1.762
$CommonCostStart = @(102,850,11800,3.55,4.0,7.0,3.1)
# Cost arrays: client good-die/packaged cost, server good-die/packaged cost,
# merchant loaded wafer cost, client and server program overhead, idle/start-up and
# residual manufacturing R&D, and corporate recurring expense (including SBC).
$Profiles = [ordered]@{
 A = @{
  Name='Merchant Breakthrough'; Probability=[decimal]0.25; Return=[decimal]0.130; Rate=[decimal]0.0525
  P2=@(161,160,3.3,17.5,1470,4,0.09,15000,0.95,2.15)
  P3=@(179,166,3.5,18,1480,4,0.22,15000,1.4,2.2)
  P5=@(195,170,3,17,1450,4,0.65,15000,2.25,2)
  P8=@(207,185,3.7,20,1460,5.3,1.12,15750,3.0,2.65)
  P10=@(215,190,4,22,1450,6,1.35,16000,3.4,3)
  Growth10=[decimal]0.042
  Cost5=@(109,835,11600,4.5,5.1,6.7,3.4); Cost8=@(102,760,10300,4.85,5.6,4.3,3.5); Cost10=@(108,790,10600,5.2,6.0,4.6,3.65)
  Gross=@(18.4,20.5,23.5,20.5,23,24.5,25.4,26,25.4,24.5)
  Incentives=@(2.5,2.6,2.2,1.8,1.0,0.6,0.3,0,0,0)
  Dep=@(.117,.119,.122,.126,.130,.136,.140,.143,.142,.142)
  Nwc=@(.067,.070,.074,.080,.084,.086,.088,.090,.091,.092)
  Other=@(1.35,1.0,.9,.65,.55,.48,.42,.38,.35,.33)
  Minority=@(.80,.90,1.0,1.1,1.20,1.28,1.32,1.37,1.42,1.45)
 }
 B = @{
  Name='Captive Recovery'; Probability=[decimal]0.30; Return=[decimal]0.1125; Rate=[decimal]0.055
  P2=@(159,156,3.2,17,1430,3.8,0,0,1.55,2.1)
  P3=@(172,160,3.2,18,1430,3.8,0,0,1.9,2.2)
  P5=@(180,165,3,15,1400,3,0,0,2.5,2)
  P8=@(185,171,3.3,16.8,1410,3.5,0,0,3.25,2.6)
  P10=@(190,175,3.5,18,1400,4,0,0,4,3)
  Growth10=[decimal]0.034
  Cost5=@(107,810,11800,3.95,4.4,6.25,3.2); Cost8=@(101,755,11800,4.0,4.45,4.3,3.1); Cost10=@(105,780,11800,4.1,4.7,4.5,3.15)
  Gross=@(17.8,18.4,19,16.5,17.4,17.9,18.3,18,17.2,16.8)
  Incentives=@(2.4,2.3,1.8,1.25,.65,.35,.15,0,0,0)
  Dep=@(.117,.119,.123,.124,.128,.132,.134,.134,.132,.132)
  Nwc=@(.067,.068,.070,.073,.074,.075,.073,.072,.073,.073)
  Other=@(1.26,.85,.65,.5,.42,.32,.27,.24,.23,.22)
  Minority=@(.80,.9,.97,1.0,1.02,1.05,1.07,1.10,1.13,1.15)
 }
 C = @{
  Name='Outsourced Transition'; Probability=[decimal]0.25; Return=[decimal]0.115; Rate=[decimal]0.0575
  P2=@(154,154,3.2,16.5,1430,3.7,0,0,1.4,2.05)
  P3=@(164,158,3.25,17,1430,3.75,0,0,1.6,2.15)
  P5=@(175,165,3,14,1350,3,0,0,1.8,2)
  P8=@(177,171,3.3,16.8,1380,3.55,0,0,1.20,2.55)
  P10=@(180,175,3.5,18,1400,4,0,0,1,3)
  Growth10=[decimal]0.031
  Cost5=@(114,840,11800,4.1,4.45,4.5,3.05); Cost8=@(111,810,11800,4.0,4.35,1.75,2.8); Cost10=@(113,835,11800,4.1,4.5,1.45,2.85)
  Gross=@(17.3,16.2,14.7,12.6,11.8,10.8,10.4,10.1,9.85,9.9)
  Incentives=@(2.35,1.90,1.2,.75,.4,.15,0,0,0,0)
  Dep=@(.117,.117,.115,.115,.112,.109,.107,.105,.104,.103)
  Nwc=@(.067,.069,.074,.076,.077,.068,.061,.057,.054,.054)
  Other=@(1.45,1.4,1.7,1.25,1.15,.80,.6,.45,.40,.38)
  Minority=@(.8,.89,.97,1,1,1,1,1,1,1)
 }
 D = @{
  Name='Platform Erosion'; Probability=[decimal]0.15; Return=$null; Rate=[decimal]0.070
  P2=@(140,147,3.0,15,1410,3.4,0,0,1.2,2.02)
  P3=@(132,144,2.7,14,1350,3.0,0,0,1.27,1.95)
  P5=@(135,140,2,8,1100,2,0,0,1.2,2)
  P8=@(102,126,1.55,5.15,1070,1.45,0,0,.88,2.25)
  P10=@(100,125,1.5,5,1100,1.5,0,0,.8,2.5)
  Growth10=[decimal]0.025
  Cost5=@(101,785,11800,3.2,3.1,5.2,2.55); Cost8=@(80,690,11800,2.0,1.75,1.4,1.48); Cost10=@(83,735,11800,2.0,1.6,1.25,1.55)
  Gross=@(16.9,14.9,11.6,9.5,7.1,5.7,5.0,4.6,4.35,4.25)
  Incentives=@(2.3,1.7,.8,.4,.15,0,0,0,0,0)
  Dep=@(.117,.118,.113,.105,.097,.088,.082,.077,.075,.074)
  Nwc=@(.067,.080,.089,.095,.095,.085,.081,.080,.079,.078)
  Other=@(1.25,1.55,1.55,1.3,.95,.60,.43,.31,.23,.20)
  Minority=@(.80,.88,.92,.9,.8,.7,.62,.55,.52,.52)
 }
 E = @{
  Name='Foundry Pivot'; Probability=[decimal]0.03; Return=[decimal]0.125; Rate=[decimal]0.063
  P2=@(145,151,3.0,15.5,1430,3.6,.08,15000,1.0,2.05)
  P3=@(140,148,2.6,14,1380,3.0,.22,15000,1.2,2.0)
  P5=@(125,145,2,8,1150,2,.75,15000,2.75,2)
  P8=@(103,141,1.6,6.2,1160,1.85,1.34,15700,3.6,2.62)
  P10=@(95,140,1.5,6,1200,2,1.55,16000,4.2,3)
  Growth10=[decimal]0.038
  Cost5=@(100,780,11800,3.25,3.1,6.0,2.75); Cost8=@(86,720,10500,2.3,2.2,4.2,2.5); Cost10=@(89,760,11000,2.2,2.1,4.15,2.55)
  Gross=@(18.0,18.9,19.8,17.2,18.2,18.9,19.5,18.5,17.8,17.4)
  Incentives=@(2.45,2.45,2.0,1.5,.8,.45,.25,0,0,0)
  Dep=@(.117,.120,.124,.128,.132,.137,.142,.146,.148,.150)
  Nwc=@(.067,.075,.080,.085,.087,.089,.091,.093,.094,.094)
  Other=@(1.35,1.05,1,.75,.6,.48,.4,.32,.3,.28)
  Minority=@(.8,.92,1.04,1.12,1.22,1.26,1.3,1.34,1.37,1.4)
 }
}
$DefaultProbability = [decimal]0.02
# At distress date (period 3): remaining accessible liquidity, product/IP,
# fab/packaging, and other asset proceeds, followed by priority claims.
$DistressAssets = @(14,22,14,5)
$DistressClaims = @(50.259,7,12)
# Absolute levels or incremental sensitivities as identified by the name.
$Assumptions = [ordered]@{
 ClientCostDelta     = @{Base=0; Low=-11; High=12; Units='USD per client platform'}
 ServerCostDelta     = @{Base=0; Low=-125; High=125; Units='USD per server CPU'}
 IdleCostDelta       = @{Base=0; Low=-1.6; High=2.0; Units='annual USD bn residual fab cost for operating fabs'}
 ServerAsmFactor     = @{Base=1; Low=.90; High=1.09; Units='server ASP multiplier at maturity'}
 ClientAsmFactor     = @{Base=1; Low=.94; High=1.07; Units='client ASP multiplier at maturity'}
 ServerUnitFactor    = @{Base=.96; Low=.83; High=1.20; Units='physical CPU units multiplier at maturity'}
 FoundryUnitFactor   = @{Base=1; Low=.65; High=1.27; Units='qualified merchant wafer volume multiplier at maturity'}
 FoundryWaferASP     = @{Base=16000; Low=13300; High=18100; Units='USD per merchant advanced wafer at maturity'}
 FabCapexFactor      = @{Base=1; Low=.85; High=1.20; Units='gross owned-fab capex spend multiplier'}
 DepRateDelta        = @{Base=0; Low=-.010; High=.009; Units='increment to plant D&A rate'}
 WorkingCapitalDelta = @{Base=0; Low=-.022; High=.030; Units='increment to net working-capital share'}
 LongGrowth          = @{Base=$Growth; Low=.020; High=.034; Units='terminal nominal growth rate'}
 CashTaxRate         = @{Base=$CashTaxRate; Low=.19; High=.26; Units='mature effective cash tax'}
 ClaimRealization    = @{Base=1; Low=.68; High=1.13; Units='opening AMIC cash receipt multiplier'}
 MaturityReturnDelta = @{Base=0; Low=-.012; High=.025; Units='increment to moat-bearing R'}
 CreditFactor        = @{Base=1; Low=.70; High=1.25; Units='multiplier on future incremental incentives'}
 CycleDepth          = @{Base=$CycleDepth; Low=.16; High=.27; Units='P4 revenue decline'}
 OtherInvestFactor   = @{Base=1; Low=.65; High=1.65; Units='multiplier on prepaid capacity/reinvestment'}
 OperatingCash       = @{Base=$OperatingCash; Low=8; High=13; Units='continuing operating cash USD bn'}
 PassiveAssets       = @{Base=$InvestmentRecovery; Low=5.5; High=8.8; Units='passive equity recovery USD bn'}
 FinanceRateDelta    = @{Base=0; Low=-.006; High=.012; Units='increment to refinance rates'}
 MinoritiesFactor    = @{Base=1; Low=.75; High=1.35; Units='normalized noncontrolling earnings multiplier'}
 ClassiqCash         = @{Base=$ClassiqCash; Low=0; High=2.25; Units='period-1 cash purchase consideration USD bn'}
}
