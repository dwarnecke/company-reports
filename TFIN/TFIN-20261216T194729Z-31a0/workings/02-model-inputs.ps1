# Statutory data, observations and forecast assumptions as of December 16, 2026.
# USD millions, invoice volumes in millions and diluted shares in millions.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$shares = [decimal]24.154951
$excessAssets = [decimal]0
$structuralOtherNet = [decimal]120
$preferred = [decimal]45
$preferredAnnual = $preferred * [decimal]0.07125
$openingDebt = [decimal]113.491
$openingCommon = [decimal]933.560
$baseIC = $openingCommon + $preferred + $openingDebt - $excessAssets
$leverage = $openingDebt / $baseIC
$openRiskAssets = [decimal]6197.9125
$openCET1 = [decimal]563.549
# September 2026 Form 10-Q balance sheet, Note 17, and Item 2 segment tables.
$sep = @{
  Core = [decimal]2365.419; Warehouse = [decimal]1081.012
  Factor = [decimal]1835.139; Quick = [decimal]402.935
  ACL = [decimal]38.595; Liquidity = [decimal]1238.569
  PPE = [decimal]86.628; Software = [decimal]50.803
  Goodwill = [decimal]355.296; Intangibles = [decimal]40.765
  Assets = [decimal]7680.282; Deposits = [decimal]6467.973
  WarehouseD = [decimal]2639.810; Float = [decimal]570.352
  NonintCore = [decimal]1058.286; OtherLiab = [decimal]120.258
}
$sep.OtherAssets = $sep.Assets - ($sep.Core+$sep.Warehouse+$sep.Factor+$sep.Quick-$sep.ACL+$sep.Liquidity+$sep.PPE+$sep.Software+$sep.Goodwill+$sep.Intangibles)
$sep.WC = $sep.OtherAssets - $sep.OtherLiab
$sep.NetFinancial = $sep.Core+$sep.Warehouse+$sep.Factor+$sep.Quick-$sep.ACL+$sep.Liquidity-$sep.Deposits
# Calendar Q4 and September-to-calendar-year-end balance estimates, common to A-C.
$q4 = @{
  Bank = [decimal]55.5; Factoring = [decimal]46.5; Payments = [decimal]24.5; Intelligence = [decimal]2.6
  Expense = [decimal]100; Provision = [decimal]5.6; PPECapex = [decimal]3.3
  SWCapex = [decimal]5.0; PPEDA = [decimal]3.05; SWDA = [decimal]3.7; Amort = [decimal]2.4
  Core = [decimal]2375; Warehouse = [decimal]1090; Factor = [decimal]1900; Quick = [decimal]420
  ACL = [decimal]40; Liquidity = [decimal]1215; WarehouseD = [decimal]2550; Float = [decimal]595
  NonintCore = [decimal]1065; OtherAssets = $sep.OtherAssets; OtherLiab = $sep.OtherLiab
  ParentRate = [decimal]0.065
}
$pastQuarter = [decimal]77 / [decimal]92
$stubQuarter = [decimal]15 / [decimal]92
$p1FYWeight = [decimal]350 / [decimal]365
# Remaining federal NOL pools after assumed 2026 use, by acquired group, USDm.
$startNOL = [decimal[]]@(1.644d,5.816d,11.074d,11.607d)
$annualNOLCaps = [decimal[]]@(.341d,2.040d,1.594d,5.527d)
# Scheduled purchased-intangible amortization, years 2027 through 2036.
$amortSchedule = [decimal[]]@(9d,8d,7d,5.7d,4.1d,2.5d,1.35d,.6d,0d,0d)
# Annual industry cycle shocks to the smooth freight driver. The combined industry
# volume/face indices take roughly 14% off the previous peak in period 4.
$cycleVolume = [decimal[]]@(1d,1d,.93d,.855d,.97d,1d,1d,1d,1d,1d)
$cyclePrice = [decimal[]]@(1d,1d,.971d,.935d,.965d,.992d,1d,1d,1d,1d)
$parentRate = [decimal[]]@(.069d,.070d,.066d,.062d,.061d,.061d,.060d,.060d,.060d,.060d)
$shortYield = [decimal[]]@(.044d,.043d,.037d,.035d,.038d,.039d,.039d,.039d,.039d,.039d)
$bookCoreYield = [decimal[]]@(.0675d,.0680d,.0655d,.0635d,.0650d,.0655d,.0655d,.0655d,.0655d,.0655d)
$depositRate = [decimal[]]@(.0197d,.0200d,.0185d,.0180d,.0190d,.0192d,.0192d,.0192d,.0192d,.0192d)
$lossBank = [decimal[]]@(.0023d,.0024d,.0040d,.0060d,.0038d,.0023d,.0023d,.0025d,.0026d,.0026d)
$lossFactor = [decimal[]]@(.0040d,.0040d,.0068d,.0098d,.0060d,.0038d,.0040d,.0047d,.0053d,.0053d)
$lossQuick = [decimal[]]@(.0016d,.0017d,.0028d,.0040d,.0025d,.0016d,.0017d,.0018d,.0020d,.0020d)
$aclPct = [decimal[]]@(.0072d,.0077d,.0105d,.0120d,.0093d,.0074d,.0072d,.0075d,.0078d,.0078d)
$preFadeYear = 7
# Smooth anchors: P1, P5, P8, P10. The common industry shocks are applied on top.
$anchorTimes = @(1,5,8,10)
$case = [ordered]@{
 A = @{
  Name='Partner Network'; Probability=.25d; RefP5=665d; RefP10=1040d
  Core=@(2410d,2475d,2610d,2780d); Warehouse=@(1135d,1200d,1280d,1370d); WarehouseD=@(2550d,2325d,2450d,2575d)
  FactorCount=@(8.55d,11.8d,14.05d,15.25d); FactorFace=@(2160d,2245d,2370d,2460d); FactorFee=@(.0127d,.0126d,.01245d,.0124d)
  Paid=@(42d,53d,60d,64d); PaidFee=@(1.31d,2.05d,2.83d,2.95d); Audit=@(12d,20d,25d,27d); AuditFee=@(.47d,.55d,.65d,.67d)
  Quick=@(445d,510d,610d,650d); Float=@(620d,735d,875d,940d); Wallet=@(7900d,20000d,41000d,48000d)
  Subs=@(340d,800d,1280d,1490d); SubPrice=@(39000d,40900d,42700d,44600d); API=@(1d,12d,28d,35d)
  BankFixed=@(88d,98d,105d,109d); FactorFixed=@(36d,40d,45d,48d)
  PayFixed=@(37d,43d,49d,52d); IntelFixed=@(13.2d,18d,24d,27d); CorpFixed=@(101d,110d,121d,128d)
  PayCostShare=@(.045d,.115d,.150d,.165d); FactorUnit=@(4.15d,3.86d,3.71d,3.73d)
  CapSW=@(19.0d,26d,33d,35.5d); CapPPE=@(16.0d,17.5d,19d,20d); WCRatio=@(.046d,.044d,.041d,.039d)
 }
 B = @{
  Name='Embedded Workflow'; Probability=.55d; RefP5=610d; RefP10=835d
  Core=@(2410d,2465d,2580d,2735d); Warehouse=@(1135d,1180d,1240d,1310d); WarehouseD=@(2550d,2250d,2350d,2470d)
  FactorCount=@(8.55d,11.35d,13.0d,13.85d); FactorFace=@(2160d,2245d,2370d,2460d); FactorFee=@(.0127d,.0123d,.0120d,.01195d)
  Paid=@(42d,47d,50d,51.5d); PaidFee=@(1.31d,1.86d,2.28d,2.38d); Audit=@(12d,18d,21.5d,23d); AuditFee=@(.47d,.52d,.58d,.60d)
  Quick=@(445d,480d,530d,565d); Float=@(620d,680d,745d,790d); Wallet=@(7900d,16000d,25400d,28400d)
  Subs=@(340d,620d,845d,955d); SubPrice=@(39000d,39300d,40000d,41100d); API=@(1d,3d,5.5d,7d)
  BankFixed=@(88d,97d,103d,108d); FactorFixed=@(36d,39d,43d,46d)
  PayFixed=@(37d,43d,49d,52d); IntelFixed=@(13.2d,15.3d,18d,19d); CorpFixed=@(101d,107d,117d,124d)
  PayCostShare=@(.045d,.09d,.12d,.13d); FactorUnit=@(4.15d,3.90d,3.82d,3.91d)
  CapSW=@(19d,23d,27d,29d); CapPPE=@(16d,17.2d,18d,19d); WCRatio=@(.046d,.045d,.042d,.041d)
 }
 C = @{
  Name='Broker Control'; Probability=.15d; RefP5=490d; RefP10=555d
  Core=@(2410d,2400d,2480d,2620d); Warehouse=@(1135d,1070d,1125d,1190d); WarehouseD=@(2550d,1965d,2075d,2210d)
  FactorCount=@(8.55d,9.45d,9.80d,10.2d); FactorFace=@(2160d,2245d,2370d,2460d); FactorFee=@(.0127d,.0118d,.01135d,.01135d)
  Paid=@(42d,31.5d,29.0d,30.0d); PaidFee=@(1.31d,1.34d,1.41d,1.44d); Audit=@(12d,15d,16d,17d); AuditFee=@(.47d,.43d,.43d,.44d)
  Quick=@(445d,390d,405d,425d); Float=@(620d,530d,545d,570d); Wallet=@(7900d,9000d,10800d,11600d)
  Subs=@(340d,360d,390d,420d); SubPrice=@(39000d,33000d,33300d,34200d); API=@(1d,1d,1.2d,1.2d)
  BankFixed=@(88d,94d,100d,105d); FactorFixed=@(36d,35d,37d,39d)
  PayFixed=@(37d,32d,34d,36d); IntelFixed=@(13.2d,9.5d,8.9d,9.1d); CorpFixed=@(101d,96d,99d,105d)
  PayCostShare=@(.045d,.065d,.075d,.079d); FactorUnit=@(4.15d,4.18d,4.28d,4.36d)
  CapSW=@(19d,16d,16.8d,17.8d); CapPPE=@(16d,14.4d,15.2d,16.2d); WCRatio=@(.046d,.043d,.041d,.040d)
 }
}
# Distressed disposal assumptions at end P4. Applied to gross balances pre allowance.
$distress = @{
  Name='Capital Restructuring'; Probability=.05d; Year=4
  CoreRecovery=.90d; WarehouseRecovery=.97d; FactorRecovery=.80d; QuickRecovery=.90d
  LiquidityRecovery=.985d; PPERecovery=.55d; SoftwareRecovery=.00d; OtherRecovery=.50d
  RunoffCost=90d; FranchiseBid=0d
}
# Use one named override at a time. Ranges independently reflect observed variation
# and distinct economic bounds. Parameter effects phase in after the initial book.
$base = @{
 Growth=.0325d; Tax=.25d; PaymentPrice=.93d; PaymentVolumes=1d
 FactorFeeShift=0d; FactorVolumes=1d; CoreYieldShift=0d; FundingShift=0d
 CreditLoss=1d; CorporateCostShift=0d; RiskCapital=.105d; SoftwareCapex=1d
 PartnerRevenue=1d; AReturn=.114d; WC=1d; DebtRateShift=0d
}
$ranges = [ordered]@{
 Growth=@(.025d,.038d); Tax=@(.23d,.27d); PaymentPrice=@(.78d,1.17d); PaymentVolumes=@(.84d,1.13d)
 FactorFeeShift=@(-.00095d,.00085d); FactorVolumes=@(.88d,1.11d); CoreYieldShift=@(-.0055d,.0035d); FundingShift=@(-.0020d,.0030d)
 CreditLoss=@(.74d,1.55d); CorporateCostShift=@(-15d,28d); RiskCapital=@(.085d,.132d); SoftwareCapex=@(.85d,1.3d)
 PartnerRevenue=@(.55d,1.60d); AReturn=@(.0946d,.137d); WC=@(.88d,1.18d); DebtRateShift=@(-.0075d,.0125d)
}

