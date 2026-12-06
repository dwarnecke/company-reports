# Sources and units: 01-research financials, capital, outcomes. USD millions unless noted.
# Discount source inputs are entered as quoted decimals. Scenario operating inputs are judgments.
$valuationDate = [datetime]'2026-12-04'
$treasuryYield = [decimal]'0.0508'
$impliedPremium = [decimal]'0.0462'
$shareCount = [decimal]'318.401512'
$septemberCash = [decimal]'191.329'
$septemberGrossDebt = [decimal]'2499.233'
$septemberEquity = [decimal]'2801.163'
$debtCostOffset = [decimal]'28.4'
$termIssue = [decimal]600
$revolverRepayment = [decimal]270
$repurchases = [decimal]360
$goodwill = [decimal]'1710.684'
$openingPhysical = [decimal]'604.920'
$openingIntangible = [decimal]'862.900' + [decimal]'386.621'
$leaseAsset = [decimal]'233.558'
$leaseLiability = [decimal]'30.499' + [decimal]'216.600'
$otherAssets = [decimal]'25.173' + [decimal]'7.768' + [decimal]'2.832'
$otherLiabilities = [decimal]'16.419' + [decimal]'147.020' + [decimal]'6.915' + [decimal]'5.851'
$openingReceivables = [decimal]'912.770'
$openingContractAssets = [decimal]'1335.587'
$openingInventory = [decimal]'752.715'
$openingPrepaids = [decimal]'34.251'
$openingPayables = [decimal]'802.342' + [decimal]'97.470' + [decimal]'90.511'
$openingAdvances = [decimal]'375.485'

# FY2026 implied Q4 from November midpoint and September YTD. Fixed overhead ties to the guidance bridge.
$q4EngineRevenue = [decimal]5820 - [decimal]'4220.985'
$q4ComponentRevenue = [decimal]765 - [decimal]'563.014'
$q4EngineContribution = [decimal]815 - [decimal]'587.909'
$q4ComponentContribution = [decimal]'207.5' - [decimal]'152.238'
$q4ConsolidatedAdjusted = [decimal]'912.5' - [decimal]'657.977'
$q4DA = [decimal]'50.5'
$q4SBC = [decimal]'5.6'
$q4RecurringAdjustment = [decimal]4
$q4PhysicalCapex = [decimal]29
$q4LicenseCapex = [decimal]8
$q4Days = [decimal]92
$remainingQ4Days = [decimal]27
$fy27Days = [decimal]365
$preFadeYear = 6

# Each range is stressed independently. Offsets are signed percentage-point changes unless a multiplier is named.
$baseInputs = [ordered]@{
    Growth = [decimal]'0.025'
    CashFloor = [decimal]150
    ShortTax = [decimal]'0.234'
    LongTax = [decimal]'0.25'
    OpeningDebtRate = [decimal]'0.062'
    RefinanceRate = [decimal]'0.065'
    CommercialPrice = [decimal]1
    CommercialVolume = [decimal]1
    LeapDelay = [decimal]'0.04'
    NoncommercialVolume = [decimal]1
    MaterialsOffset = [decimal]0
    LaborHoursOffset = [decimal]0
    FixedCostOffset = [decimal]0
    ComponentCostOffset = [decimal]0
    WCOffset = [decimal]0
    CapexOffset = [decimal]0
    LicenseOffset = [decimal]0
    DAOffset = [decimal]0
    SBCRatio = [decimal]'0.0035'
    RecurringRatio = [decimal]'0.0040'
    RampVisitFactor = [decimal]'0.75'
    RampScopeFactor = [decimal]'0.90'
    RecoveryFactor = [decimal]'0.93'
    DirectReturn = [decimal]'0.115'
    DistressProceeds = [decimal]2450
    DistressExtraDraw = [decimal]300
}
$inputRanges = @'
Name,Low,High
Growth,0.020,0.033
CashFloor,120,161
ShortTax,0.215,0.265
LongTax,0.227,0.275
OpeningDebtRate,0.053,0.074
RefinanceRate,0.055,0.080
CommercialPrice,0.92,1.07
CommercialVolume,0.87,1.12
LeapDelay,0,0.075
NoncommercialVolume,0.91,1.07
MaterialsOffset,-0.021,0.013
LaborHoursOffset,-0.08,0.06
FixedCostOffset,-0.008,0.012
ComponentCostOffset,-0.025,0.025
WCOffset,-0.038,0.040
CapexOffset,-0.004,0.006
LicenseOffset,-0.003,0.004
DAOffset,-0.0035,0.0035
SBCRatio,0.0025,0.0050
RecurringRatio,0.0020,0.0070
RampVisitFactor,0.66,0.88
RampScopeFactor,0.85,0.97
RecoveryFactor,0.87,0.98
DirectReturn,0.10,0.135
DistressProceeds,1700,3600
DistressExtraDraw,100,650
'@ | ConvertFrom-Csv

$probabilities = [ordered]@{ A = [decimal]'0.55'; B = [decimal]'0.20'; C = [decimal]'0.20'; D = [decimal]'0.05' }
$distressYear = 4
$distressPriorityClaims = [decimal]300
$researchSizes = @{ A = @(8500,11100); B = @(10100,14100); C = @(6400,7000) }

# New July 2026 LEAP-1B certification after the June 2026 IATA/Emerton forecast.
# Peak 4% modeled deferral in P5-P6, tapering to 2% by P10 as visits catch up.
$leapDelayShape = @(0, 0, 0, [decimal]'.75', 1, 1, [decimal]'.75', [decimal]'.65', [decimal]'.55', [decimal]'.50')

# C, L, O are visits on CFM56, LEAP and other commercial engines. B and M are blended
# business and military events. Prices are millions per event. Parts and ShopOther
# are external component jobs and miscellaneous engine service units. Field is commercial nonvisit revenue.
# P3 uses P2's commercial event basis before applying shock. P5 inputs precede the recovery haircut.
$volumePlan = @'
Id,Year,C,L,O,CP,LP,OP,B,BP,M,MP,ShopOther,OtherP,Field,Parts,PartP
X,1,610,240,235,3.40,3.50,2.80,2520,.490,1370,.785,1050,.170,309,310000,.00255
A,2,635,380,240,3.47,3.60,2.84,2650,.504,1390,.798,1070,.172,320,337000,.00258
A,3,635,380,240,3.47,3.60,2.84,2500,.498,1390,.798,1020,.170,304,287000,.00257
A,4,585,448,230,3.52,3.84,2.87,2710,.510,1415,.805,1090,.174,328,342000,.00260
A,5,520,630,250,3.60,4.00,2.85,2890,.520,1435,.810,1100,.176,315,359000,.00264
A,6,485,725,260,3.64,4.15,2.91,3000,.525,1450,.815,1130,.178,330,384000,.00265
A,7,444,801,275,3.68,4.27,2.96,3065,.530,1470,.820,1150,.180,330,398000,.00266
A,8,401,875,285,3.72,4.38,3.02,3125,.534,1495,.825,1165,.182,327,411000,.00268
A,9,374,920,292,3.76,4.43,3.07,3160,.544,1515,.830,1180,.183,326,423000,.00270
A,10,340,960,300,3.80,4.50,3.12,3190,.550,1540,.835,1190,.185,325,435000,.00271
B,2,638,393,244,3.48,3.65,2.86,2680,.505,1400,.800,1080,.172,326,343000,.00260
B,3,638,393,244,3.48,3.65,2.86,2520,.500,1400,.800,1040,.170,308,297000,.00259
B,4,592,540,248,3.55,3.93,2.90,2760,.515,1430,.810,1110,.175,345,376000,.00263
B,5,500,850,320,3.65,4.22,2.93,2960,.529,1490,.823,1130,.178,360,414000,.00270
B,6,483,972,380,3.69,4.44,2.98,3060,.540,1530,.836,1170,.181,362,449000,.00274
B,7,463,1062,431,3.72,4.63,3.03,3180,.550,1580,.850,1210,.185,362,473000,.00277
B,8,446,1117,466,3.76,4.71,3.07,3250,.559,1620,.862,1240,.190,358,493000,.00281
B,9,430,1149,494,3.81,4.78,3.11,3290,.569,1660,.873,1265,.193,350,510000,.00284
B,10,410,1180,510,3.85,4.88,3.15,3340,.576,1700,.882,1290,.196,345,525000,.00287
C,2,614,320,230,3.44,3.51,2.80,2600,.500,1380,.794,1070,.172,296,325000,.00256
C,3,614,320,230,3.44,3.51,2.80,2450,.491,1380,.794,1000,.169,280,272000,.00253
C,4,537,295,220,3.42,3.52,2.82,2535,.499,1380,.797,1020,.173,251,303000,.00256
C,5,490,300,230,3.46,3.62,2.85,2535,.505,1380,.799,1020,.174,215,309000,.00261
C,6,445,315,232,3.46,3.69,2.87,2570,.513,1400,.803,1030,.175,211,309000,.00264
C,7,397,328,238,3.48,3.73,2.91,2610,.517,1420,.807,1040,.177,207,311000,.00266
C,8,359,346,243,3.50,3.78,2.95,2650,.526,1440,.815,1050,.179,203,313000,.00269
C,9,333,367,246,3.53,3.82,2.99,2685,.532,1460,.827,1060,.181,200,318000,.00273
C,10,315,385,250,3.55,3.85,3.02,2720,.539,1480,.838,1075,.183,200,324000,.00278
'@ | ConvertFrom-Csv

# Mid-cycle ratios and relative inputs. Material savings and hours reflect platform maturity, access,
# insourcing and expected work scope. Fixed facility costs remain sticky through the trough.
# Operating cash is retained at $150m initially and scales with sales on a partial, sticky basis.
$costPlan = @'
Id,Year,MaterialShift,HoursFactor,EngineSites,ComponentSites,CorporateRate,DA,Capex,Lic,WC
X,1,0,1,450,108,.0168,.030,.0165,.0075,.277
A,2,-.003,.97,475,117,.0162,.0295,.0180,.0080,.279
A,3,-.006,.93,490,119,.0190,.0325,.0150,.0070,.306
A,4,-.007,.95,500,124,.0167,.0305,.0175,.0085,.290
A,5,-.010,.92,530,131,.0155,.0290,.0190,.0090,.278
A,6,-.015,.89,580,142,.0151,.0280,.0195,.0085,.277
A,7,-.015,.88,640,150,.0151,.0270,.0187,.0080,.276
A,8,-.013,.87,680,158,.0151,.0260,.0180,.0078,.275
A,9,-.011,.86,715,167,.0152,.0254,.0175,.0076,.274
A,10,-.010,.85,745,175,.0153,.0250,.0170,.0075,.274
B,2,-.004,.97,487,120,.0163,.0300,.0190,.0090,.286
B,3,-.007,.93,513,127,.0190,.0335,.0170,.0080,.318
B,4,-.010,.92,548,140,.0168,.0310,.0210,.0110,.305
B,5,-.016,.89,590,151,.0157,.0295,.0220,.0115,.295
B,6,-.022,.86,655,174,.0150,.0280,.0230,.0105,.292
B,7,-.024,.84,737,191,.0149,.0272,.0220,.0100,.289
B,8,-.023,.82,795,211,.0150,.0264,.0210,.0095,.287
B,9,-.022,.81,857,230,.0150,.0257,.0200,.0093,.286
B,10,-.020,.80,918,245,.0150,.0252,.0195,.0090,.286
C,2,.004,.99,462,115,.0170,.0300,.0170,.0080,.286
C,3,.004,.95,470,117,.0195,.0340,.0130,.0080,.318
C,4,.008,.96,466,117,.0180,.0320,.0135,.0080,.307
C,5,.009,.94,457,116,.0175,.0300,.0140,.0080,.297
C,6,.009,.92,458,116,.0172,.0294,.0140,.0075,.293
C,7,.008,.90,464,117,.0172,.0288,.0142,.0072,.290
C,8,.008,.89,472,119,.0171,.0280,.0144,.0070,.287
C,9,.007,.87,480,122,.0171,.0270,.0145,.0070,.285
C,10,.006,.85,490,125,.0170,.0263,.0145,.0070,.284
'@ | ConvertFrom-Csv

$engineMaterials = @( [decimal]'.638', [decimal]'.659', [decimal]'.590', [decimal]'.614', [decimal]'.613', [decimal]'.595', [decimal]'.507' )
$engineHours = @( [decimal]5700, [decimal]6100, [decimal]4550, [decimal]727, [decimal]1320, [decimal]211 )
$commercialWage = [decimal]82
$wageInflation = [decimal]'.03'
$noncommercialHoursFactor = [decimal]'.96'
$partHours = [decimal]'7.45'
$componentMaterials = [decimal]'.352'
$componentWarranty = [decimal]'.022'
$engineRoyaltyWarranty = [decimal]'.023'
$physicalDAFraction = [decimal]'.36'
$cashSalesElasticity = [decimal]'.45'
$componentRepairCommercialShares = @{ A = [decimal]'.56'; B = [decimal]'.62'; C = [decimal]'.49' }
