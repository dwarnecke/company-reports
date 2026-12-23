# USD millions except MW, USD/kW, per-share values and fractions.
$asOf = [datetime]'2026-12-21'
$filedDate = [datetime]'2026-09-30'
$fiscalEnd = [datetime]'2026-12-31'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$rate = [double]($treasury + $erp)
$g = 0.025
$shares = 309.955589
$optionProceeds = 4.979585 * 15.44
$minimumCash = 650.0
$openingCashRate = 0.10
$q4ReportedProduct = 1260.0
$fiscal26Revenue = 4500.0
$nineMonthRevenue = 3052.256
$q4Install = 85.0
$q4Power = 12.0
$q4ReportedEbit = 262.0
$q4DA = 16.0
$q4SBC = 65.0
$q4Taxes = 14.0
$q4Interest = 5.0
$q4Minority = 2.0
$q4Net = $q4ReportedEbit - $q4Taxes - $q4Interest - $q4Minority
$q4Capex = 105.0
$q4WcRelease = 15.0
$q4JVFunding = 10.0
$q4OracleAmort = 35.0
$q4DebtPay = 2.950
$q4FinancingPay = 5.456
$q4CashCfo = $q4Net + $q4DA + $q4SBC + $q4OracleAmort + $q4WcRelease

$filedBalance = [ordered]@{
    Cash=2486.702; Restricted=21.444; AR=634.743; Contract=858.646
    Inventory=927.670; DeferredCost=117.610; CurrentPrepay=178.244
    LongVendor=327.014; OtherLT=45.101; PPandE=539.726; OperatingROU=99.947
    JV=28.236; CustomerAsset=306.500; AP=493.033; Warranty=70.267
    Accrual=479.782; Deposits=754.380; OpLease=120.531; BookFinance=184.995
    OtherLiability=8.974; DeferredJV=20.062; BookLoans=2476.449
    FaceLoans=2525.721; LeaseFundingPV=35.694; FinanceLease=4.619
    CurrentFinanceLease=1.387; NonCurrentFinanceLease=3.232
    BookEquity=1963.110; Minority=30.233; Assets=6571.583
}
$zeroCoupon = 2500.0
$greenPrincipal = 22.771
$greenCoupon = 0.03
$revolverLeft = 510.0
$legacyLeaseRate = 0.09
$standbyFee = 2.0
$minimumInterestCoverage = 3.0
$federalTax = 0.21
$otherTax = 0.04
$federalOldNol = 950.0
$federalNewNol = 550.0
$stateNol = 675.0
$newNolLimit = 0.80
$stateLimit = 0.60
$creditUsed = 0.0
$initialServiceFleet = 2900.0
$initialDataFleet = 800.0
$initialFactory = 2000.0
$cycleDrawdown = 0.116
$cycleRecoveryCarry = 0.45
$normalizedCycleLength = 8.0
$servicePrice = 105.0
$powerPrice = 110.0
$cashTaxMinimum = 5.0
$assetUtilization = 0.85
$oracleAmortSchedule = @(90.0,100.0,81.5)
$dcEnablement = 0.82
$installExecution = 0.975
$firstReplacementSpend = 0.115
$fitRevenue = 13.9
$fitDeliveredMW = 8.75
$aepEquipmentValue = 2650.0
$aepNetMW = 702.0

# Each scenario contains physical volumes and prices, followed by the assumptions for its costs and capital.
$cases = @(
    [ordered]@{ ID='A'; Name='Recurring Bridge'; Probability=0.35; Size5=10000; Size10=13000
      MW=@(1800,2400,2150,2350,2750,3000,3300,3450,3500,3575); Price=@(3200,3100,2940,2925,2900,2890,2875,2860,2850,2850)
      UnitCost=@(1950,1740); FactoryFixed=@(205,365); RnD=@(285,.040); Sales=@(245,.047); GA=@(300,.049); Sbc=@(.047,.028)
      InstallKW=@(155,100); ServiceGM=@(.18,.24); ServiceAttach=.87; ServiceSurvival=.925; DC=.64; DCSurvival=.87; PowerMWh=300000
      ReceivableDays=@(49,40); ContractRatio=@(.165,.105); InventoryDays=@(140,105); VendorRatio=@(.115,.075); APDays=@(69,64); DepositRatio=@(.16,.13)
      FactoryCost=.300; SteadyCapex=.047; JVRate=.0030; Spread=.0225; MatureDebtCap=2.35; Trough=3; DelayWc=.018; FailCost=0; RSpread=0.0 }
    [ordered]@{ ID='B'; Name='Permanent Microgrids'; Probability=0.20; Size5=16000; Size10=24000
      MW=@(1900,2800,3100,3550,4350,4750,5300,5850,6250,6650,7100,7500,7900,8300,8650,9000,9300,9600,9850,10100)
      Price=@(3220,3210,3060,3080,3100,3100,3080,3050,3040,3030,3020,3010,3000,2990,2990,2990,3000,3010,3030,3040)
      UnitCost=@(1935,1785); FactoryFixed=@(225,1050); RnD=@(300,.043); Sales=@(255,.045); GA=@(315,.049); Sbc=@(.048,.026)
      InstallKW=@(160,110); ServiceGM=@(.19,.27); ServiceAttach=.90; ServiceSurvival=.947; DC=.73; DCSurvival=.92; PowerMWh=320000
      ReceivableDays=@(50,44); ContractRatio=@(.17,.11); InventoryDays=@(145,110); VendorRatio=@(.13,.08); APDays=@(70,63); DepositRatio=@(.18,.15)
      FactoryCost=.350; SteadyCapex=.052; JVRate=.0040; Spread=.0175; MatureDebtCap=2.65; Trough=3; DelayWc=.016; FailCost=0; RSpread=0.0 }
    [ordered]@{ ID='C'; Name='Grid Catches Up'; Probability=0.15; Size5=6500; Size10=7000
      MW=@(1750,2050,1550,1650,1820,1840,1860,1890,1890,1930); Price=@(3130,3030,2830,2810,2780,2750,2740,2740,2740,2750)
      UnitCost=@(1940,1830); FactoryFixed=@(202,215); RnD=@(278,.044); Sales=@(238,.050); GA=@(291,.056); Sbc=@(.047,.030)
      InstallKW=@(145,91); ServiceGM=@(.18,.22); ServiceAttach=.84; ServiceSurvival=.90; DC=.45; DCSurvival=.85; PowerMWh=280000
      ReceivableDays=@(50,46); ContractRatio=@(.16,.12); InventoryDays=@(147,111); VendorRatio=@(.11,.065); APDays=@(68,62); DepositRatio=@(.15,.10)
      FactoryCost=.260; SteadyCapex=.037; JVRate=.0020; Spread=.0260; MatureDebtCap=2.10; Trough=3; DelayWc=.030; FailCost=0; RSpread=0.0 }
    [ordered]@{ ID='D'; Name='Gas Permits Tighten'; Probability=0.10; Size5=5000; Size10=5000
      MW=@(1575,1660,1190,1240,1400,1330,1310,1310,1350,1380); Price=@(3200,3100,2910,2860,2850,2850,2840,2840,2840,2850)
      UnitCost=@(1960,1870); FactoryFixed=@(209,180); RnD=@(268,.044); Sales=@(228,.052); GA=@(285,.055); Sbc=@(.047,.031)
      InstallKW=@(160,105); ServiceGM=@(.18,.22); ServiceAttach=.84; ServiceSurvival=.89; DC=.39; DCSurvival=.86; PowerMWh=250000
      ReceivableDays=@(55,47); ContractRatio=@(.195,.13); InventoryDays=@(154,120); VendorRatio=@(.135,.07); APDays=@(69,63); DepositRatio=@(.15,.095)
      FactoryCost=.245; SteadyCapex=.035; JVRate=.0015; Spread=.0330; MatureDebtCap=1.90; Trough=3; DelayWc=.052; FailCost=0; RSpread=0.0 }
    [ordered]@{ ID='E'; Name='Compute Efficiency Wins'; Probability=0.10; Size5=4500; Size10=6000
      MW=@(1625,1750,1180,1220,1300,1430,1510,1590,1700,1755); Price=@(3160,3050,2820,2780,2750,2740,2730,2730,2735,2740)
      UnitCost=@(1960,1820); FactoryFixed=@(208,197); RnD=@(270,.044); Sales=@(230,.051); GA=@(290,.055); Sbc=@(.047,.030)
      InstallKW=@(145,97); ServiceGM=@(.18,.23); ServiceAttach=.85; ServiceSurvival=.90; DC=.47; DCSurvival=.87; PowerMWh=275000
      ReceivableDays=@(52,46); ContractRatio=@(.175,.115); InventoryDays=@(157,109); VendorRatio=@(.125,.06); APDays=@(68,61); DepositRatio=@(.15,.10)
      FactoryCost=.245; SteadyCapex=.037; JVRate=.0015; Spread=.0300; MatureDebtCap=2.00; Trough=3; DelayWc=.034; FailCost=0; RSpread=0.0 }
    [ordered]@{ ID='F'; Name='Fleet Reliability Breaks'; Probability=0.05; Size5=5000; Size10=5500
      MW=@(1680,1750,1230,1250,1390,1430,1460,1480,1530,1580); Price=@(3160,3090,2910,2850,2820,2810,2800,2800,2810,2820)
      UnitCost=@(1975,1920); FactoryFixed=@(209,192); RnD=@(295,.054); Sales=@(231,.052); GA=@(296,.057); Sbc=@(.047,.032)
      InstallKW=@(145,100); ServiceGM=@(.18,.18); ServiceAttach=.81; ServiceSurvival=.88; DC=.36; DCSurvival=.82; PowerMWh=260000
      ReceivableDays=@(54,47); ContractRatio=@(.175,.125); InventoryDays=@(160,125); VendorRatio=@(.12,.065); APDays=@(66,61); DepositRatio=@(.14,.095)
      FactoryCost=.248; SteadyCapex=.038; JVRate=.0014; Spread=.0400; MatureDebtCap=1.85; Trough=3; DelayWc=.04; FailCost=150; RSpread=0.0 }
)

$restructuring = [ordered]@{
    ID='G'; Name='Creditor Restructuring'; Probability=.05; ResolutionYear=4
    ResidualCash=500.0; Receivable=820.0; ReceivableRecovery=.60; Inventory=1050.0; InventoryRecovery=.35
    DistressedMultiple=3.0; SaleEBITDA=280.0
    Other=80.0; FundedDebt=2600.0; PriorityTradeAndLease=600.0; RejectedSupply=325.0; Admin=150.0
}
