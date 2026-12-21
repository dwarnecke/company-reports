# USD millions except per-share amounts, unit counts, rates and per-store values.
$riskFree = .0498
$equityPremium = .0462
$r = $riskFree + $equityPremium
$g = .0275
$shares = 192.242899
$prob = [ordered]@{ A=.45d; B=.20d; C=.15d; D=.05d; E=.10d; F=.05d }
$target5 = @{ A=2400; B=2650; C=1950; D=2500 }
$target10 = @{ A=2950; B=3550; C=2100; D=3150 }

# September 27, 2026 filing and fiscal Q4 cash bridge.
$q3 = @{
    Cash=373.704; Restricted=39.381; DebtBook=2742.477; Equity=124.453
    Ar=102.575; LessorCurrent=11.379; Inventory=6.565; Prepaids=77.552; AdAssets=93.333
    AP=22.787; Accrued=141.497; AdLiabilities=92.176; Properties=881.879
}
$q4 = @{
    Weeks=14; DaysElapsed=83; DaysRemaining=15; NextFiscalElapsed=350; NextFiscalDays=364
    CFO=65; Capex=33; Fund=8; LeasePrincipal=6.5; ScheduledDebt=7.4375; Dividend=.07*191.242899
    UsOwn=235; UsFr=2650; IntOwn=7; IntFr=560; CapexDa=28; OtherDA=12; Cloud=6
    Rent=57; RealFees=1.2; UsFees=20; IntFees=2.5; UsRoyalty=.0392; IntRoyalty=.037
    UsAd=.0385; IntAd=.018; UsFood=.320; UsLabor=.330; UsOccupancy=.244; IntCost=7.6
    HeadRent=30; LeaseCash=18; LessorYield=6.5; JVCash=3.7; Support=24
    UsGA=23; IntGA=8.5; RealGA=4.5; CorpGA=36; SBC=4.5; AdDeficit=2; OtherCosts=3
}
$minCash = 100.0
$creditGross = 300.0
$lettersOfCredit = 29.186
$refiFees = .015
$tranches = @(
    [pscustomobject]@{ Principal=428.037; Coupon=.03884; ARD=2; Installment=4.75 },
    [pscustomobject]@{ Principal=95.750; Coupon=.04236; ARD=3; Installment=1 },
    [pscustomobject]@{ Principal=410.894; Coupon=.02370; ARD=3; Installment=4.5 },
    [pscustomobject]@{ Principal=390.748; Coupon=.04080; ARD=3; Installment=4.5 },
    [pscustomobject]@{ Principal=615.655; Coupon=.02775; ARD=5; Installment=6.5 },
    [pscustomobject]@{ Principal=379.134; Coupon=.04535; ARD=6; Installment=4 },
    [pscustomobject]@{ Principal=446.625; Coupon=.05422; ARD=6; Installment=4.5 }
)
$intlRoyalty = .037
$intlAd = .018
$fx = 1.0
$taxRate = .275
$taxCarry = 8.016
$price = @(.020,.026,.026,.023,.020,.025,.025,.025,.023,.023)
$cycleDrawdown = .108
$cycleYear = 5
$cycleFood = @(0,0,0,0,.007,.003,0,0,0,0)
$cycleRent = @(0,0,0,0,.027,.012,0,0,0,0)
$cycleFees = @(1,1,1,1,.90,.96,1,1,1,1)
$cycleMarketing = @(0,0,0,0,8,4,0,0,0,0)
$cycleSupport = @(0,0,0,0,18,9,0,0,0,0)
$trafficDefenseInTrough = 18.0
$terminalCycleCost = @(0,0,0,0,0,0,0,0,0,.0075)
$trafficLaborFlex = .41
$unitGrowthSupport = .0075
$intlVariableSupport = .014
$domesticVariableGA = .0014
$usRoyalties = .0392
$leaseYield = 26.5
$jvDistribution = 14.8
$fixedHeadRent = 120.0
$financeRentProperty = 53.0
$fixedRentOwned = 59.0
$fixedRentSubleased = 110.0
$baseUsFrSales = 10250.0
$baseAuFr = 1.925
$baseAuOwn = 2.17
$baseUsUnits = 5250.0
$baseUsOwnUnits = 420.0
$baseIntLegacy = 1120.0
$baseIntGrowth = 375.0
$baseIntLegacyAuv = 1.56
$baseIntGrowthAuv = 1.03
$baseIntOwnUnits = 10.0
$baseIntOwnAuv = 2.40

# Counts are annual effective units (partial year weighted). Price/check & traffic are per mature equivalent store.
# Per-case support, investment and financing assume a discrete Meritage transaction in period 1.
$cases = [ordered]@{
    A = @{
      Name='Portfolio Stabilization'; Fr=@(5110,5090,5140,5210,5150,5200,5250,5290,5330,5370); Own=@(475,457,435,425,412,412,415,420,421,422)
      Traffic=@(-.043,.030,.022,.019,0,.081,.050,.024,.015,.009)
      IntLegacy=@(1140,1165,1195,1225,1235,1270,1310,1350,1380,1405); IntGrowth=@(430,505,585,670,730,815,900,975,1050,1115)
      IntComp=@(.001,.023,.026,.028,-.018,.039,.040,.030,.023,.020)
      Property=@(.962,.952,.963,.975,.965,.970,.984,.994,1.00,1.01); Food=@(.322,.318,.316,.315,.315,.315,.315,.316,.317,.318)
      Support=@(94,84,77,74,76,76,78,80,83,85); Corp=@(135,130,126,125,126,129,134,140,146,152)
      Capex=@(99,107,117,124,115,118,137,145,157,173); Cloud=@(23,24,24,25,25,25,26,27,28,29); Fund=@(25,25,27,28,20,24,28,32,34,35)
      Meritage=45; Transfers=@(0,-8,-12,-4,0,0,0,0,0,0); Claims=@(8,5,3,2,3,2,2,2,2,2)
      WCAdjust=@(13,7,3,0,15,9,3,0,0,0); TaxCarryUse=@(1.5,1.5,1.0,1.0,.75,.5,0,0,0,0)
      RefiRate=.068; GrowthLend=@(0,0,0,25,5,15,35,55,65,75); RefiPay=@(0,45,65,0,45,45,0,0,0,0); TerminalCoupon=.065
    }
    B = @{
      Name='Traffic Recapture'; Fr=@(5130,5210,5340,5500,5450,5550,5675,5800,5910,5960); Own=@(484,468,457,450,445,445,450,455,460,462)
      Traffic=@(-.025,.054,.048,.037,0,.105,.070,.035,.021,.008)
      IntLegacy=@(1140,1175,1210,1245,1265,1305,1350,1390,1430,1470); IntGrowth=@(440,530,625,720,790,890,985,1075,1160,1240)
      IntComp=@(.006,.030,.034,.032,-.012,.045,.044,.033,.026,.022)
      Property=@(.965,.971,.990,1.014,1.005,1.016,1.032,1.052,1.071,1.085); Food=@(.324,.319,.315,.311,.312,.312,.311,.312,.315,.316)
      Support=@(102,98,94,94,95,97,100,104,108,111); Corp=@(137,138,137,139,142,146,150,158,166,175)
      Capex=@(113,130,145,159,139,149,170,181,191,200); Cloud=@(24,26,27,28,28,29,30,31,32,33); Fund=@(31,35,38,44,31,37,45,48,51,53)
      Meritage=55; Transfers=@(0,-7,-9,-5,0,0,0,0,0,0); Claims=@(7,4,3,2,3,2,2,2,2,2)
      WCAdjust=@(13,6,1,0,13,7,2,0,0,0); TaxCarryUse=@(1.5,1.5,1.25,1.25,1,1,0,0,0,0)
      RefiRate=.062; GrowthLend=@(0,15,30,60,30,50,75,90,100,105); RefiPay=@(0,25,30,0,25,25,0,0,0,0); TerminalCoupon=.061
    }
    C = @{
      Name='Franchise Network Fracture'; Fr=@(4810,4490,4260,4150,4040,3990,3990,4010,4045,4070); Own=@(440,410,375,337,315,300,298,298,300,303)
      Traffic=@(-.055,-.020,-.003,.011,0,.078,.044,.025,.013,.004)
      IntLegacy=@(1130,1140,1150,1160,1160,1175,1195,1215,1235,1255); IntGrowth=@(418,455,490,520,550,580,615,648,680,715)
      IntComp=@(-.012,.005,.014,.020,-.027,.028,.028,.021,.020,.019)
      Property=@(.907,.843,.790,.760,.728,.706,.711,.724,.737,.749); Food=@(.327,.326,.324,.324,.324,.323,.322,.321,.321,.321)
      Support=@(110,99,89,77,71,68,66,66,67,69); Corp=@(134,118,105,97,95,94,96,99,102,105)
      Capex=@(78,73,67,66,65,69,78,98,119,139); Cloud=@(22,20,18,18,17,17,18,19,20,21); Fund=@(12,8,7,7,6,7,8,9,9,10)
      Meritage=25; Transfers=@(0,-28,-42,-48,-35,-15,0,0,0,0); Claims=@(24,29,23,14,10,6,4,3,3,3)
      WCAdjust=@(28,30,23,15,24,16,8,5,4,4); TaxCarryUse=@(.3,.3,0,0,0,0,.4,.4,.4,.4)
      RefiRate=.083; GrowthLend=@(0,0,0,0,0,0,0,0,0,0); RefiPay=@(0,65,80,0,35,30,0,0,0,0); TerminalCoupon=.077
    }
    D = @{
      Name='International Franchise Breakout'; Fr=@(5110,5090,5140,5210,5150,5200,5250,5290,5330,5370); Own=@(475,457,435,425,412,412,415,420,421,422)
      Traffic=@(-.043,.030,.022,.019,0,.081,.050,.024,.015,.009)
      IntLegacy=@(1140,1170,1200,1235,1250,1290,1330,1370,1400,1430); IntGrowth=@(460,645,865,1100,1330,1600,1860,2100,2310,2450)
      IntComp=@(.005,.031,.033,.039,-.015,.053,.050,.035,.033,.030)
      Property=@(.962,.952,.963,.975,.965,.970,.984,.994,1.00,1.01); Food=@(.322,.318,.316,.315,.315,.315,.315,.316,.317,.318)
      Support=@(94,84,77,74,76,76,78,80,83,85); Corp=@(136,133,133,135,139,145,153,161,169,176)
      Capex=@(102,113,124,131,123,129,149,160,172,184); Cloud=@(24,25,26,28,28,28,30,31,32,33); Fund=@(26,29,33,37,27,32,38,42,46,49)
      Meritage=45; Transfers=@(0,-8,-12,-4,0,0,0,0,0,0); Claims=@(8,5,3,2,3,2,2,2,2,2)
      WCAdjust=@(14,8,5,2,17,11,5,2,2,2); TaxCarryUse=@(1.5,1.5,1.25,1.25,1,1,0,0,0,0)
      RefiRate=.067; GrowthLend=@(0,0,15,35,10,25,45,60,70,85); RefiPay=@(0,40,60,0,40,35,0,0,0,0); TerminalCoupon=.065
    }
}
$deal = @{ Price=8.25; Time=1.25; Dividend=.07; PaymentTimes=@(.25,.50,.75,1.00); PremiumReference=7.35 }
$distress = @{ Time=3.0; Ebitda=310.; Multiple=7.; Cash=125.; Costs=125.; Senior=2650.; OtherClaims=110. }
