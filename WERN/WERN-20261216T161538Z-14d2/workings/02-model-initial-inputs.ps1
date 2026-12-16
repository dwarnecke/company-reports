# USD millions except per-share data, annual weeks, tractors, miles and unit rates.
$treasury = [decimal]0.0484
$equityPremium = [decimal]0.0462
$shares = [decimal]60.305156
$valueDate = [datetime]'2026-12-16'
$forecastYears = 10
$weeks = [decimal]52
$annualGrowth = [decimal]0.026
$taxRate = [decimal]0.25
$openingCredits = [decimal]5.5
$minCash = [decimal]39.2
$priorAssets = [decimal]3206.589
$priorEquity = [decimal]1359.770
$priorCash = [decimal]39.2
$priorReceivable = [decimal]517.080
$priorOtherCurrentAssets = [decimal]139.614
$priorOtherCurrentLiabilities = [decimal]414.56
$priorLongTax = [decimal]278.317
$priorLongOperating = [decimal]159.144
$priorFinanceDebt = [decimal]472.353
$priorOperatingFunding = [decimal]375
$priorLeaseAsset = [decimal]143.427
$priorLeaseLiability = [decimal]147.445
$priorFleet = [decimal]1860.593
$priorEarnout = [decimal]30.628
$priorECM = [decimal]26.9
$hedgeAsset = [decimal]4.627
$hedgeLiability = [decimal]0.308
$mlsiBook = [decimal]109.9
$mlsiEquityValue = [decimal]85
$otherNonOperatingBook = [decimal]16.7 # $14.2m funds, $2.0m capitalized public investment cash and $0.5m other holdings, rounded.
$otherNonOperatingValue = [decimal]14
$investmentTax = [decimal]12
$newRevolver = [decimal]465
$revolverPayoff = [decimal]431.7
$stubFinanceLeasePay = [decimal]12
$octDividend = [decimal]0.14
$remainingCashCapex2026 = [decimal]197.5 - [decimal]28.654
$elapsedQ4CapexFraction = [decimal]0.67
$firstQuarterBorrowingBase = [decimal]375
$operatingFundingArFraction = [decimal]0.74
$operatingFundingLimit = [decimal]375
$financeLeaseNewShare = [decimal]0.075
$payoutListedTaxRate = [decimal]0.25
$creditUse = [decimal]1.25
$preFadeYear = 8

# Common Q4 bridge before the alternative paths diverge. Loads are in millions.
$q4 = @{ D=7140; DP=4930; W=1700; WM=2400; WP=2.54; Loads=.158; Yield=1370; Other=20; Surcharge=.18; EBIT=33; DA=81; WC=10 }

# Asset service assumptions, with yearly recovery, downturn and stabilization.
$paths = [ordered]@{
 A = @{
  Name='Dedicated Integration'; Prob=.60; Size5=4000; Size10=5150
  D=@(7310,7560,7860,8100,7860,7940,8310,8540,8710,8830)
  DP=@(5010,5180,5350,5510,5220,5400,5610,5820,5960,6080)
  W=@(1775,1840,1890,1910,1830,1740,1820,1870,1900,1920)
  WM=@(2420,2460,2490,2500,2330,2410,2470,2490,2510,2520)
  WP=@(2.57,2.67,2.76,2.83,2.51,2.65,2.81,2.94,3.01,3.06)
  Loads=@(.645,.665,.681,.696,.678,.678,.716,.742,.758,.773)
  Yield=@(1370,1400,1425,1455,1390,1430,1465,1500,1540,1570)
  Other=@(79,81,83,85,83,85,88,90,92,94)
  GrowthEquip=@(240,315,350,280,-150,230,315,280,200,140)
  Acquired=@(0,0,0,0,0,0,0,0,0,0)
  DProductivity=@(0,85,135,190,45,130,195,205,198,205)
  WProductivity=@(0,85,120,173,-110,55,135,170,155,155)
  Bought=@(.859,.851,.846,.845,.859,.852,.845,.843,.846,.847)
  Capex=@(.078,.086,.089,.086,.065,.081,.089,.087,.085,.081)
  DATarget=.080; CreditSpread=.056; MinLossDefense=0
 }
 B = @{
  Name='Dedicated Consolidation'; Prob=.20; Size5=4750; Size10=6850
  D=@(7310,8000,8870,9600,9550,10400,11240,12200,13040,13350)
  DP=@(5010,5160,5290,5440,5150,5360,5520,5680,5850,5935)
  W=@(1775,1840,1890,1950,1790,1870,1930,2000,2070,2120)
  WM=@(2420,2460,2490,2500,2350,2410,2470,2490,2510,2520)
  WP=@(2.57,2.67,2.76,2.83,2.51,2.65,2.81,2.94,3.01,3.06)
  Loads=@(.645,.682,.714,.754,.697,.741,.793,.837,.874,.896)
  Yield=@(1370,1400,1425,1455,1390,1430,1465,1500,1540,1570)
  Other=@(79,81,83,85,83,85,88,90,92,94)
  GrowthEquip=@(240,340,330,310,-60,260,320,365,310,295)
  Acquired=@(0,440,620,460,500,220,620,680,550,200)
  DProductivity=@(0,57,100,158,29,105,164,192,210,215)
  WProductivity=@(0,77,110,158,-110,46,130,160,152,155)
  Bought=@(.859,.850,.846,.844,.859,.851,.843,.841,.843,.845)
  Capex=@(.078,.083,.085,.085,.069,.081,.086,.085,.083,.080)
  DATarget=.077; CreditSpread=.059; MinLossDefense=0
 }
 C = @{
  Name='Customer Insourcing'; Prob=.10; Size5=3350; Size10=4100
  D=@(7310,7150,6630,6440,6300,6250,6430,6690,6790,6900)
  DP=@(5010,5090,5075,5220,4950,5140,5320,5490,5620,5730)
  W=@(1775,1810,1830,1820,1670,1720,1750,1780,1800,1820)
  WM=@(2420,2440,2440,2440,2320,2400,2440,2470,2490,2500)
  WP=@(2.57,2.65,2.73,2.80,2.50,2.63,2.77,2.88,2.96,3.01)
  Loads=@(.645,.642,.630,.624,.612,.600,.614,.631,.640,.650)
  Yield=@(1370,1400,1425,1455,1390,1430,1465,1500,1540,1570)
  Other=@(79,80,79,79,77,78,80,82,84,86)
  GrowthEquip=@(240,-75,-300,-200,-230,210,200,225,120,120)
  Acquired=@(0,0,0,0,0,0,0,0,0,0)
  DProductivity=@(0,-24,-130,-105,-155,0,65,130,176,218)
  WProductivity=@(0,35,50,98,-141,25,123,160,181,198)
  Bought=@(.859,.854,.851,.849,.865,.854,.852,.849,.850,.851)
  Capex=@(.078,.071,.061,.063,.064,.077,.080,.082,.081,.079)
  DATarget=.083; CreditSpread=.064; MinLossDefense=0
 }
 D = @{
  Name='Autonomous Repricing'; Prob=.07; Size5=3550; Size10=4450
  D=@(7310,7520,7680,7750,7660,7610,7870,8020,8140,8270)
  DP=@(5010,5140,5205,5270,4900,5010,5070,5170,5310,5440)
  W=@(1775,1800,1810,1770,1735,1690,1740,1790,1840,1890)
  WM=@(2420,2470,2500,2560,2390,2540,2670,2750,2790,2820)
  WP=@(2.57,2.63,2.65,2.60,2.26,2.32,2.39,2.45,2.48,2.53)
  Loads=@(.645,.660,.670,.671,.653,.630,.650,.678,.705,.722)
  Yield=@(1370,1400,1400,1390,1325,1355,1380,1400,1425,1450)
  Other=@(79,81,82,83,81,83,85,88,90,91)
  GrowthEquip=@(240,235,175,95,-120,145,240,190,160,180)
  Acquired=@(0,0,0,0,0,0,0,0,0,0)
  DProductivity=@(0,65,105,165,40,155,218,275,322,364)
  WProductivity=@(0,72,120,145,-20,195,350,500,650,790)
  Bought=@(.859,.852,.850,.852,.866,.856,.852,.849,.851,.853)
  Capex=@(.078,.084,.086,.086,.071,.082,.088,.086,.084,.081)
  DATarget=.084; CreditSpread=.061; MinLossDefense=0
 }
 E = @{Name='Financial Restructuring'; Prob=.03}
}

# Costs are USD per seated tractor-week before inflation, except ratios.
# D&A is modeled in the fleet roll-forward to recognize leased and acquired equipment.
$dedDriver = [decimal]2440
$oneDriver = [decimal]2700
$dedMaintenance = [decimal]575
$oneMaintenance = [decimal]680
$dedClaims = [decimal]353
$oneClaims = [decimal]480
$dedRent = [decimal]465
$oneRent = [decimal]565
$dedTaxOverhead = [decimal]291
$oneTaxOverhead = [decimal]326
$annualWageStep = [decimal]0.023
$annualOtherCostStep = [decimal]0.024
$surchargeRates = @(.151,.144,.141,.14,.138,.14,.14,.14,.14,.14)
$unrecoveredFuelRate = @(.010,.006,.004,.004,.006,.005,.004,.004,.004,.004)
$logLabor = [decimal]0.086
$logOther = [decimal]0.033
$corporateLossRate = [decimal]0.0045
$sbcRate = [decimal]0.0034
$acquisitionPricePerTractor = [decimal]0.127
$acquisitionFixedShare = [decimal]0.63
$acquisitionNwcShare = [decimal]0.10
$acqIntegrationShare = [decimal]0.025
$growthUnitCapex = [decimal]0.098
$startingDA = [decimal]327
$nominalInterestRate1 = [decimal]0.056
$fundingRate = [decimal]0.047
$netWorkingCapitalRate = [decimal]0.053
$stateTaxLimit = [decimal]0.045
$fundingRequiredToRefinance = [decimal]375
$closureYear = 2
$recoveryEquipment = [decimal]0.40
$recoveryReceivables = [decimal]0.83
$recoveryInvestments = [decimal]0.52
$debtAtFailure = [decimal]550
$claimsAtFailure = [decimal]225
$leaseAndEmployees = [decimal]103
$tradeAndOtherPriority = [decimal]112
$windDown = [decimal]88
$assetSaleDelay = 2

# Bounds and signed movements frozen before new assumption-specific searches.
# Pct-point entries are fractions, e.g. 0.005 equals 50 basis points.
$bounds = @(
 @{Key='DedEconomics'; Base=0; Low=-120; High=180; Desc='Incremental Dedicated operating savings per tractor-week at maturity'; Up='Renewals and matched fleet costs show a retained margin advantage or repeatable purchased and maintenance savings'; Down='Comparable dedicated margins depend on fuel or ancillary services, or claims, pay and rebids consume savings'},
 @{Key='Wage'; Base=.023; Low=.017; High=.035; Desc='Annual TTS wage and benefit escalation'; Up='Published private truck wages, agreements or driver shortages imply sticky increases'; Down='Pay per hour moderates and dispatch/driver productivity absorbs wages without service deterioration'},
 @{Key='Capex'; Base=0; Low=-.012; High=.018; Desc='Fleet net replacement capex adjustment, proportion of sales'; Up='New truck prices, retained fleet age or poor disposal prices imply greater cash needs'; Down='Documented longer replacement lives or resale values reduce sustainable net fleet cost'},
 @{Key='Growth'; Base=.026; Low=.018; High=.035; Desc='Perpetual nominal growth'; Up='Official long-horizon physical demand and service inflation imply stronger nominal value per truck-mile'; Down='Lower forecasts for truck activity or substitution as shippers shift modes suppress nominal growth'},
 @{Key='DedYield'; Base=0; Low=-.042; High=.045; Desc='Change to long-run Dedicated net revenue per tractor-week'; Up='Dedicated peers obtain recurring price increases at constant utilization or new contracts fund inflation'; Down='Rebids and customer alternatives keep repricing close to inflation or customer mix depresses realized yield'},
 @{Key='OneYield'; Base=0; Low=-.045; High=.055; Desc='Change to long-run One-Way yield per total mile'; Up='Firm lane utilization and capacity cuts strengthen contract prices, measured ex fuel'; Down='Equipment deliveries or alternative capacity restore competitive pricing'},
 @{Key='LogSpread'; Base=0; Low=-.018; High=.015; Desc='Change to Logistics gross spread as proportion of billings'; Up='Primary brokerage KPI shows a recurring recovery in buy/sell spread'; Down='Contracts reset slowly or a large broker retains shipper savings'},
 @{Key='Claims'; Base=0; Low=-.12; High=.23; Desc='Change in recurring claims expense per truck'; Up='Actuarial development, premiums or litigation severity deteriorate'; Down='Accident frequency and reserve development improve durably'},
 @{Key='DandA'; Base=0; Low=-.008; High=.005; Desc='Change in mature D&A as share of sales'; Up='Larger recent asset basis or shorter useful lives'; Down='Older assets retired or smaller fair value basis and durable leasing mix'},
 @{Key='WorkingCapital'; Base=.053; Low=.035; High=.075; Desc='Normalized NWC before receivables funding as proportion of sales'; Up='Slower collections, shorter carrier terms or higher fuel receivables'; Down='Faster collection or greater accrued operating payables'},
 @{Key='BorrowRate'; Base=0; Low=-.008; High=.015; Desc='Adjustment to sustainable financing debt rate'; Up='Covenant pricing tiers or credit spreads rise'; Down='Debt reduction or stable benchmark decline improves refinancing'},
 @{Key='Tax'; Base=.25; Low=.23; High=.275; Desc='Normalized tax burden'; Up='State, foreign or cash reversals outweigh available tax assets'; Down='Credits and verified tax preferences lower sustainable burden'},
 @{Key='AcqCost'; Base=.127; Low=.105; High=.175; Desc='B all-in purchase investment in USDm per acquired tractor'; Up='Comparable acquisitions cost more after leases and real estate'; Down='Smaller acquisitions close at better unit prices'},
 @{Key='Excess'; Base=0; Low=-45; High=29; Desc='Adjustment to net realizable excess investments'; Up='Outside shareholder transactions support full equity security carrying value'; Down='Minority liquidity discounts or collateral restrictions reduce realizability'},
 @{Key='DistressEquipment'; Base=.40; Low=.30; High=.61; Desc='E hard equipment recovery as share of opening book'; Up='Asset sales show usable tractors and trailers clear near book'; Down='Forced fleet placements and aged equipment clear at deep discounts'}
)
