# USD millions unless specified. Quantities are annual mean active tractors.
$valuation = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$gBase = [decimal]0.03
$shareMillions = [decimal]2206.447857
$minimumCash = [decimal]150
$cashSep = [decimal]1034
$q4CashSpend = [decimal]250
$q4Days = [decimal]92
$q4Remaining = [decimal]15
$q4Capex = [decimal]60
$q4Dep = [decimal]8
$q4 = @{ TRev=3d; TCash=11.3d; RD=164d; GA=40d; SBC=56d; Tm=1.5d }
$balanceSep = @{ PPE=189d; IP=617d; LeaseAsset=81d; LeaseLiability=80d; CurrentOperatingAssets=31d; CurrentOperatingLiabilities=100d; FinancingDebt=0d }
$fy26TaxLoss = [decimal]910
$federalRate = [decimal]0.21
$stateRateNet = [decimal]0.04
$federalNOL2025 = [decimal]2688
$stateNOL2025 = [decimal]3142
$fedNOLVintageAtRisk = [decimal]100
$stateNOLAvailability = [decimal]0.60
$fedNOLAnnualCap = [decimal]0.80
$stateNOLAnnualCap = [decimal]0.60
$federalCredits = [decimal]248
$stateCredits = [decimal]63
# Approximate cumulative expiry by period. FY2023-25 disclosed credit amounts
# inform the last three buckets; individual tax-return vintages are unavailable.
$federalCreditCumulativeExpiry = @{ 12=10d; 16=75d; 18=117d; 19=174d; 20=248d }
$fedCreditUse = [decimal]0.50
$stateCreditUse = [decimal]0.25
$pretaxDebtRate = [decimal]0.075
$taasLinehaulYield = [decimal]1.55
$taasFuelSurcharge = [decimal]0.45
$priorBalance = @{ PPE=106d; IP=617d; LeaseAsset=106d; LeaseLiability=107d; CurrentOperatingAssets=37d; CurrentOperatingLiabilities=72d }
$trailingEBIT = [decimal]-1005
$baseDaaSFeeShift = [decimal]0
$baseDaaSCashCostShift = [decimal]0
$baseDaaSTruckScale = [decimal]1
$basePaidMilesShift = [decimal]-10
$baseOverheadScale = [decimal]1
$unit = @{ TractorCapex=0.25d; TractorYears=6d; IncrementalDaaSInstall=0.023d; PPEOpeningDepRate=0.16d; ReplacementCoverage=0.45d }
$earlyFacilityCapex = [decimal[]]@(120,95,73,58,48,42,37,34,32,30,29,28,27,26,25,25,25,25,25,25)
$cycleMiles = [decimal[]]@(1,1,1,1,1,.95,.85,.90,.97,1,1,1,1,.97,.90,.85,.94,.985,.96,.96)
$cycleFreight = [decimal[]]@(1,1,1,1,1,.96,.8694,.93,.98,1,1,1,1,.975,.91,.8694,.95,.99,.965,.965)
$profiles = [ordered]@{
 A = @{
  Probability=.30d; Name='Differentiated Driver'; Research5=3772d; Research10=12220d; WC=.05d
  TT=[decimal[]]@(330,600,650,560,450,420,410,400,400,400,380,370,360,350,350,350,350,350,350)
  DT=[decimal[]]@(100,1150,3900,9500,19100,24600,30500,40000,56500,65000,74000,83900,94000,102500,111000,119000,125500,131000,136000)
  TM=[decimal[]]@(160,175,183,190,195,195,195,196,197,198,198,198,199,199,199,199,200,200,200)
  DM=[decimal[]]@(175,198,210,222,230,231,232,233,234,235,235,236,237,238,239,240,240,240,240)
  Fee=[decimal[]]@(.84,.85,.85,.84,.82,.81,.80,.80,.80,.80,.79,.78,.77,.76,.75,.74,.735,.73,.73)
  DC=[decimal[]]@(.56,.48,.44,.41,.39,.375,.36,.35,.34,.335,.331,.33,.329,.328,.328,.329,.330,.332,.334)
  Fixed=[decimal[]]@(12,21,34,52,77,102,130,160,195,230,248,268,281,294,305,314,323,329,336)
  RD=[decimal[]]@(650,680,700,750,850,960,1080,1250,1450,1620,1740,1880,2010,2125,2200,2275,2330,2390,2445)
  GA=[decimal[]]@(155,165,184,205,245,300,360,460,560,660,770,880,985,1070,1150,1240,1310,1380,1450)
  SBC=[decimal[]]@(210,215,235,270,320,390,460,525,590,660,715,760,800,830,855,875,895,915,935)
 }
 B = @{
  Probability=.35d; Name='Competitive Drivers'; Research5=1449d; Research10=4001.6d; WC=.055d
  TT=[decimal[]]@(255,440,480,410,365,350,340,320,320,315,310,305,300,300,300,300,300,300,300)
  DT=[decimal[]]@(65,630,1800,4650,9250,12800,16150,20500,26400,31000,35000,38500,42000,45400,48300,50900,53300,55600,57800)
  TM=[decimal[]]@(146,161,174,180,185,185,186,187,187,188,188,188,188,188,189,189,189,190,190)
  DM=[decimal[]]@(170,185,195,205,210,210,207,205,205,205,205,205,205,206,207,208,209,210,211)
  Fee=[decimal[]]@(.83,.79,.75,.71,.69,.67,.65,.63,.62,.61,.60,.59,.585,.58,.58,.58,.585,.59,.59)
  DC=[decimal[]]@(.58,.51,.46,.42,.39,.37,.355,.34,.325,.316,.308,.303,.30,.298,.297,.298,.299,.300,.301)
  Fixed=[decimal[]]@(11,18,26,38,54,65,77,90,107,119,130,141,152,161,168,174,179,184,189)
  RD=[decimal[]]@(470,315,265,240,265,295,325,365,410,455,495,535,575,605,630,655,680,705,730)
  GA=[decimal[]]@(127,100,94,95,112,130,155,185,218,250,285,320,350,380,405,425,445,460,475)
  SBC=[decimal[]]@(164,125,100,96,106,119,132,145,157,169,182,195,210,225,238,249,259,267,275)
 }
 C = @{
  Probability=.20d; Name='Regional Corridors'; Research5=809.25d; Research10=1918.8d; WC=.063d
  TT=[decimal[]]@(170,240,280,315,350,355,360,370,375,380,385,390,395,400,405,410,415,420,425)
  DT=[decimal[]]@(35,320,1000,2300,4230,5400,6300,7500,9200,11250,12300,13400,14600,15700,16700,17600,18400,19200,19900)
  TM=[decimal[]]@(132,149,163,174,180,181,182,183,184,185,185,185,186,186,186,186,186,187,187)
  DM=[decimal[]]@(150,168,180,190,195,195,195,195,195,195,196,197,197,198,198,198,198,199,199)
  Fee=[decimal[]]@(.84,.84,.84,.83,.83,.83,.82,.82,.82,.82,.81,.80,.795,.79,.79,.795,.80,.805,.81)
  DC=[decimal[]]@(.65,.57,.53,.49,.465,.45,.44,.43,.42,.415,.41,.408,.405,.403,.402,.402,.403,.404,.405)
  Fixed=[decimal[]]@(10,14,18,22,28,34,40,46,52,59,63,67,71,75,79,82,85,88,91)
  RD=[decimal[]]@(380,175,123,125,145,160,175,192,207,225,238,253,267,282,290,300,308,318,327)
  GA=[decimal[]]@(107,70,54,55,61,69,77,84,92,100,108,116,123,130,136,142,148,154,160)
  SBC=[decimal[]]@(119,63,51,46,49,53,58,63,70,76,82,88,94,99,104,109,113,117,122)
 }
}
$distress = @{
 Name='Capital Exhaustion'; Probability=.15d; Year=2; PreExitBurn=735d
 RestrictionsReleased=10d; NetReceivables=8d; FleetAndEquipment=45d; IPAndData=10d
 TradeAndEmployeeAccruals=86d; LeaseClaims=50d; SupplierClaims=22d; ExitAdminAndSeverance=32d; OtherClaims=10d
}
