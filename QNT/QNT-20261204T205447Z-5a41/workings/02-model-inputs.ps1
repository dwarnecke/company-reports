# Dollar figures in USD millions. Forecast counts are annual system equivalents or paying organizations.
$valuationDate = [datetime]'2026-12-04'
$treasuryYield = [decimal]0.0508
$equityPremium = [decimal]0.0462
$shareCount = [decimal]271.713028
$septemberCash = [decimal]1936.114
$minimumCash = [decimal]90
$scaledCashRatio = [decimal]0.025
$growth = [decimal]0.030
$matureTaxRate = [decimal]0.245
$debtRate = [decimal]0.0884
$septemberAssets = [decimal]3084.876
$septemberEquity = [decimal]2919.836
$septemberDebt = [decimal]59.952 + [decimal]3.974
$septemberReceivables = [decimal]3.254 + [decimal]0.336
$septemberInventory = [decimal]8.057
$septemberOperatingLeaseReceivable = [decimal]11.546
$septemberPrepaid = [decimal]39.894
$septemberTradePayables = [decimal]19.478
$septemberOtherAccruals = [decimal]60.475 - [decimal]4.607 - [decimal]3.974 - [decimal]2.858
$septemberProductiveAssets = [decimal]162.598 + [decimal]101.027
$legacyOperatingAssets = [decimal]771.506 + [decimal]20.373 + [decimal]30.171
$legacyOperatingLiabilities = [decimal]31.995 + [decimal]0.605
$fy24EquityIncludingPreferred = [decimal]994.804
$fy24Warrants = [decimal]35.5
$fy24Cash = [decimal]172.343
$fy25EquityIncludingPreferred = [decimal]1687.593
$fy25Warrants = [decimal]38.4
$fy25Cash = [decimal]762.642
$fy25LicensePrincipal = [decimal]59.952
$fy25OperatingIncome = [decimal]-199.295
$ukOpeningLosses = [decimal]54.546 / [decimal]0.25
$openingEligibleHistoricalLosses = [decimal]0 # Disclosed UK amount tracked separately.
$ukProfitShare = [decimal]0.20
$ukTaxRate = [decimal]0.25
$ukTaxLossUseLimit = [decimal]0.50
$usTaxLossUseLimit = [decimal]0.80
$usLossPortability = [decimal]0.156
$taxDeductibleLossShare = [decimal]0.85
$preFadeYear = @{ A = 13; B = 8; C = 8; D = 8; F = 8 }
$probabilities = [ordered]@{ A = [decimal]0.25; B = [decimal]0.25; C = [decimal]0.25; D = [decimal]0.15; E = [decimal]0.07; F = [decimal]0.03 }
$names = @{ A = 'Differentiated platform'; B = 'Competitive supplier'; C = 'Research persists'; D = 'Hardware displacement'; E = 'Equity impairment'; F = 'License loss' }
$researchSizes = @{ A = @(420, 2800); B = @(200, 800); C = @(125, 210); D = @(95, 135); F = @(65, 90) }

# Q4 2026 estimates are for the entire quarter. Midpoint of guidance less nine-month revenue.
$q4 = @{
    Hardware = [decimal]0; Cloud = [decimal]5.715; Services = [decimal]4.5
    HardwareCost = [decimal]0; CloudCost = [decimal]1.8; ServicesCost = [decimal]1.6
    Research = [decimal]71; Selling = [decimal]10; Admin = [decimal]12; Sbc = [decimal]27
    Capex = [decimal]26; Da = [decimal]10; WorkingInvestment = [decimal]5
    TreasuryIncome = [decimal]15; CashTax = [decimal]0.1; OtherCashOut = [decimal]4
}

# Distress at year-end four. Gross liquidity, discounted asset realizations and settlement reserves.
$distress = @{ Year = 4; Cash = [decimal]75; AssetRealization = [decimal]40; Collections = [decimal]12
    LicenseClaim = [decimal]65; OtherClaims = [decimal]44; WindDown = [decimal]25 }

# Each row has units, system price, accounts, yield per account and separate services revenue.
# P1 row is calendar 2027; the engine blends its duration with the remaining 2026 stub.
$revenues = @{}
$revenues.A = @'
1,23,30,1.10,16
2,23,48,.99,23
3,25,70,1.10,30
5,27,105,1.15,45
7,30,150,1,60
10,33,200,1.28,85
13,35,270,1.5,115
17,36,355,1.78,150
21,38,470,2.15,195
25,40,600,2.60,240
31,41,720,2.65,287
36,42,820,2.70,340
41,43,940,2.75,380
45,43.5,1025,2.8,413
48,44,1100,2.82,450
51,44.5,1170,2.84,488
53,45,1230,2.86,520
55,45.3,1280,2.88,549
57,45.5,1325,2.90,575
59,45.7,1370,2.92,601
'@
$revenues.B = @'
1,22,30,1.08,16
2,18,38,1,19
2,19,45,1.05,23
3,20,59,1.08,26
5,20,80,.9,28
7,21,100,1.14,45
9,21,140,1.31,65
12,21,190,1.40,80
15,21.5,238,1.49,88
15,22,250,1.52,90
'@
$revenues.C = @'
1,22,29,1.06,16
2,19,34,1.02,16
2,20,40,.97,18
3,19,46,1.0,15
3,20,50,1,15
3,20,59,1,25
3,21,65,1,34
4,20,68,1,37
4,21,70,1,48
4,22,72,1,50
'@
$revenues.D = @'
1,22,29,1.06,16
2,18,34,1,17
1,16,38,1,21
0,0,49,1,29
0,0,60,1,35
0,0,72,1,34
0,0,82,1,34
0,0,90,1,34
0,0,96,1,34
0,0,100,1,35
'@
$revenues.F = @'
1,22,29,1.06,16
0,0,23,.90,18
0,0,25,.92,22
0,0,30,1,28
0,0,35,1,30
0,0,42,1,30
0,0,47,1,31
0,0,50,1,33
0,0,53,1,34
0,0,55,1,35
'@

# Cost anchors sorted by period: year, hardware cost/unit as share of neutral price,
# cloud delivery cost/account as share of neutral yield, services direct cost share,
# cash R&D dollars, sales dollars, general/admin dollars, SBC dollars, capex dollars,
# D&A dollars and incremental one-time reinvestment dollars. Interpolate between anchors.
# R&D is net of recurring local credits. Capex excludes capitalized cash in the last column.
$costs = @{}
$costs.A = @'
1,.64,.36,.38,284,38,48,90,115,42,10
3,.60,.37,.49,330,54,58,98,145,59,8
5,.54,.35,.51,330,63,65,105,155,83,5
7,.49,.33,.53,355,90,83,110,180,115,4
10,.45,.29,.55,420,185,145,160,305,147,3
13,.44,.29,.56,585,305,230,254,435,233,3
16,.47,.30,.56,737,416,306,318,545,320,3
20,.50,.32,.57,881.208,513.968,367.12,367.12,670,396.4896,3
'@
$costs.B = @'
1,.64,.36,.38,277,38,47,83,104,40,8
3,.62,.39,.48,235,38,43,60,77,43,4
5,.58,.38,.52,173,41,40,40,56,39,2
7,.54,.36,.53,131,52,46,37,48,35,2
8,.52,.36,.54,122,52,44,36,47,37,2
10,.55,.40,.56,128,63,48,40,56,38,1
'@
$costs.C = @'
1,.64,.37,.38,268,35,45,77,96,38,8
3,.64,.42,.53,135,24,27,31,42,31,5
5,.61,.46,.53,70,16,19,14,22,21,2
8,.54,.37,.46,35,13,15,9,15,12,1
10,.55,.39,.48,39,14,16,9,16,12,1
'@
$costs.D = @'
1,.64,.37,.38,270,35,46,79,96,39,8
3,.67,.54,.55,121,25,34,38,32,28,12
4,.66,.51,.57,62,20,21,16,11,18,6
5,.65,.47,.57,33,14,17,12,7,10,2
8,.65,.41,.48,19,11,13,6,7,5,1
10,.65,.43,.49,20,12,13,6,8,5,1
'@
$costs.F = @'
1,.64,.37,.38,268,35,45,77,96,38,8
2,.69,.59,.56,118,22,37,30,24,27,21
3,.68,.57,.58,53,15,23,16,9,14,10
5,.66,.51,.57,26,10,13,7,5,6,2
8,.65,.43,.51,12,6,8,4,5,4,1
10,.65,.45,.52,13,6.5,8,4,5,4,1
'@

# Explicit adjustments outside steady EBIT; impairment is noncash, excluded from normalized income.
$grants = @{ A = @(56,32,12); B = @(56,32,12); C = @(56,32,0); D = @(56,32,0); F = @(56,0,0) }
$impairments = @{ A = @{}; B = @{}; C = @{3 = 60}; D = @{3 = 180}; F = @{2 = 225} }

# Range values use observable reference cases or operating thresholds. Tests change one driver at a time.
$assumptions = @(
    @{Key='CloudPrice'; Base=2.60; Low=1.70; High=3.55; Covers='A'; Unit='P10 annual revenue per paid organization ($m)'},
    @{Key='CloudAccounts'; Base=600; Low=360; High=820; Covers='A'; Unit='P10 paying organizations'},
    @{Key='SystemAcceptances'; Base=25; Low=16; High=32; Covers='A'; Unit='P10 system acceptances'},
    @{Key='SystemPrice'; Base=40; Low=25; High=50; Covers='A'; Unit='P10 average revenue per system ($m)'},
    @{Key='CloudDelivery'; Base=.32; Low=.24; High=.49; Covers='A B'; Unit='mature A cloud direct cash cost share'},
    @{Key='HardwareDelivery'; Base=.50; Low=.43; High=.67; Covers='A B C'; Unit='mature A hardware direct cash cost share'},
    @{Key='FrontierResearch'; Base=420; Low=305; High=610; Covers='A'; Unit='P10 engineering cash expense ($m)'},
    @{Key='NicheResearch'; Base=39; Low=28; High=63; Covers='C D F'; Unit='P10 C engineering cash expense ($m)'},
    @{Key='FleetCapex'; Base=.09125; Low=.068; High=.122; Covers='A B'; Unit='mature A annual capex / neutral revenue'},
    @{Key='DandA'; Base=.054; Low=.043; High=.071; Covers='A B'; Unit='mature A D&A / revenue'},
    @{Key='Sbc'; Base=.05; Low=.035; High=.085; Covers='A B C D F'; Unit='mature A recurring SBC / revenue'},
    @{Key='CashCycle'; Base=44; Low=30; High=78; Covers='A B C D F'; Unit='mature receivables days'},
    @{Key='Growth'; Base=.03; Low=.02; High=.04; Covers='A B C D F'; Unit='terminal growth'},
    @{Key='Tax'; Base=.245; Low=.21; High=.28; Covers='A B C D F'; Unit='gross cash tax rate on profit'},
    @{Key='CashReserve'; Base=90; Low=65; High=135; Covers='A B C D F'; Unit='current minimum cash ($m)'},
    @{Key='RecoveryAssets'; Base=40; Low=15; High=95; Covers='E'; Unit='realizable assets besides cash/collections ($m)'},
    @{Key='DebtRate'; Base=.0884; Low=.065; High=.12; Covers='A B C D F'; Unit='borrowing interest rate'},
    @{Key='EligibleTaxLosses'; Base=0; Low=0; High=120; Covers='A B C D F'; Unit='opening usable tax losses ($m)'}
    @{Key='SalesCost'; Base=.07; Low=.05; High=.10; Covers='A B C D F'; Unit='mature A sales expense / revenue'},
    @{Key='AdminCost'; Base=.05; Low=.035; High=.075; Covers='A B C D F'; Unit='mature A general and administrative expense / revenue'},
    @{Key='GrantReceipt'; Base=1; Low=0; High=1; Covers='A B C D F'; Unit='share of scheduled eligible Commerce funds received'},
    @{Key='ServiceRevenue'; Base=240; Low=150; High=325; Covers='A'; Unit='P10 distinct service and research revenue ($m)'}
)

# Targeted primary evidence revisions, applied after the initial range screen.
$evidenceRevisions = @{ CloudPrice = [decimal]2.25; SystemPrice = [decimal]35 }
