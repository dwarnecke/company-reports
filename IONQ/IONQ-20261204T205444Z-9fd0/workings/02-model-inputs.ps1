# USD millions except share count in millions, per-unit prices and ratios.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$growth = [decimal]0.035
$shares = [decimal]522.040151
$taxRate = [decimal]0.25
$federalRate = [decimal]0.21
$taxableShare = [decimal]0.80
$initialNol = [decimal]500
$initialCredit = [decimal]30
$lossEligibleShare = [decimal]0.50
$annualNolLimit = [decimal]125
$annualCreditLimit = [decimal]8
$debtRate = [decimal]0.0775
$minimumCash = [decimal]200
$reportedLiquidity = [decimal]1662.394
$offering = [decimal]1990
$stubCashUse = [decimal]175
$outsideInvestmentValue = [decimal]125
$openingDebt = [decimal]95.506 # $67.114 funded gross + $28.392 finance leases.
$sepWorkingCapital = [decimal]69.905 # $53.566m plus $14.034m operating and $2.305m finance current leases removed from accrued WC.
$sepPpe = [decimal]859.423
$sepIntangible = [decimal]1145.061
$sepGoodwill = [decimal]3222.103
$sepOtherNetOperating = [decimal]-67.522 # Acquisition deferred taxes, no separable cash liability.
$openingWc = [decimal]86
$openingPlatformPpe = [decimal]170
$openingFoundryPpe = [decimal]716
$openingIntangible = [decimal]1280
$openingGoodwill = [decimal]4090
$openingOtherNetOperating = [decimal]-67.522
$parentPpeDepRate = [decimal]0.23
$foundryPpeDepRate = [decimal]0.115
$softwareFraction = [decimal]0.65
$openingSoftware = [decimal]10
$openingPension = [decimal]7.269 # Net defined-benefit claim, valued as a financing-like claim outside L.
$priorInvested = [decimal]2999.872 # FY25 corresponding net operating balances, with $8.850m current lease accrual removed.
$reportedTrailingEBIT = [decimal]-1270.456
$reportedFY25EBIT = [decimal]-633.715
$fy26GuidanceMid = [decimal]510
$ytd26Sales = [decimal]318.549
$restOfQ4Days = [decimal]27
$q4Days = [decimal]92
$fy27DaysInP1 = [decimal]338
$fy27Days = [decimal]365
$pathWeights = [ordered]@{A=[decimal]0.20;B=[decimal]0.30;C=[decimal]0.35;E=[decimal]0.10;D=[decimal]0.05}

# Sys, system net price, paying compute estates, net use/support per estate, funded programs;
# adjacent nonsecurity sales, security estates, annual price per estate;
# external wafer volume (thousands), ASP (thousands), funded development, tools/packaging.
$revColumns = 'Systems','SystemPrice','ComputeEstates','UseRate','Programs','Adjacent','SecurityEstates','SecurityRate','Wafers','WaferPrice','Development','Tools'
$q4Revenue = 2,24,10,1,17,23,39,0.22,49,1.1,24,6.971
$fy27Revenue = 6,24,24,2.3,36.8,68,75,0.56,245,1.08,158,32.4
$revenuePlan = @{
A = @(
# P2 to P20
,@(10,24,36,3,62,95,100,0.60,270,1.10,166,32)
,@(17,24,50,3.5,55,160,115,0.70,330,1.16,198,39.2)
,@(25,25,63,4,68,230,125,0.80,264,1.16,211,42.76)
,@(35,25,75,5,100,330,150,0.80,330,1.20,245,59)
,@(48,25,100,6,110,390,175,0.86,371,1.24,270,60)
,@(65,25,150,6.5,150,448,203,0.88,411,1.28,300,64)
,@(83,25,200,7.4,170,540,245,0.90,450,1.32,326,70)
,@(99,25,270,8.2,216,630,286,0.91,499,1.36,355,76)
,@(115,25,350,9,225,700,300,1,555,1.40,385,88)
,@(124,25,425,9.2,270,750,340,1,584,1.42,415,96)
,@(133,25,525,9.2,270,800,380,1,611,1.44,450,100)
,@(140,25,625,9.2,290,855,405,1,641,1.46,472,104)
,@(144,25,715,9.25,310,880,450,1,670,1.47,487,108)
,@(148,25,790,9.3,330,910,480,1,694,1.48,503,111)
,@(151,25,858,9.3,350,945,505,1,720,1.49,520,117)
,@(154,25,925,9.24,365,970,530,1,747,1.50,543,117)
,@(157,25,985,9.2,378,995,555,1,776,1.50,550,126)
,@(160,25,1042,9.16,395,1020,580,1,810,1.50,555,130)
,@(163,25,1100,9,430,1045,605,1,840,1.50,565,135)
)
B = @(
,@(8,22,29,2.5,55,90,95,0.65,270,1.10,166,32)
,@(9,21,30,2.8,56,135,105,0.70,330,1.16,192,40)
,@(9,20,30,3.2,49,209,120,0.80,264,1.16,211,42.76)
,@(10,20,30,3.5,45,330,150,0.80,330,1.20,245,59)
,@(15,20,45,4,85,342,160,0.82,342,1.20,250,57)
,@(20,20,62,5.0,100,356,175,0.85,361,1.20,260,55)
,@(24,20,79,6.1,125,365,185,0.88,383,1.20,267,55)
,@(28,20,96,8.3,138,369,192,0.90,406,1.20,280,48)
,@(30,20,100,8.5,150,370,200,0.90,425,1.20,290,50)
)
C = @(
,@(6,22,22,2.2,49,70,100,0.61,263,1.08,161,32)
,@(5,21,20,2,55,74,115,0.68,305,1.08,173,40)
,@(4,20,16,2,51,91,130,0.73,244,1.08,191,42)
,@(4,20,15,2,45,90,140,0.75,270,1.05,224.5,42)
,@(4,20,16,2,45,98,151,0.78,307,1.10,227,41)
,@(4,20,15,2,39,103,164,0.80,327,1.13,246,40)
,@(4,20,15,2,37,110,173,0.82,350,1.15,259,40)
,@(4,20,14,2,32,115,173,0.83,382,1.18,265,40)
,@(4,20,14,2,32,115,174,0.8333333333333333333333333333,400,1.20,280,40)
)
E = @(
,@(6,22,22,2.2,49,66,100,0.65,262,1.08,161,32)
,@(5,21,19,2,48,79,135,0.72,285,1.08,150,37)
,@(4,20,17,2,42,103,180,0.82,228,1.08,153,31)
,@(2,20,8,2,9,185,250,1,0,0,0,0)
,@(2,20,8,1.75,6,190,280,1,0,0,0,0)
,@(2,20,7,1.7,3.1,195,310,1,0,0,0,0)
,@(2,20,5,1.5,2.5,201,340,1,0,0,0,0)
,@(2,19,4,1.25,2,205,370,1,0,0,0,0)
,@(2,18,4,1,0,210,400,1,0,0,0,0)
)
}

# Per-year cost and capital inputs. Variable COGS as percent of revenue, then cash fixed cost,
# R&D, sales/admin and SBC in dollars. D&A is modeled separately.
# Columns: hardware, usage/support, programs, other hardware, security, foundry wafers,
# foundry development, foundry tools, fixed foundry cost, R&D, sales/admin, SBC,
# platform capital, foundry capital, NWC on revenue, intangible amortization, other organic reinvestment.
$costColumns = 'HwCost','UseCost','ProgCost','AdjCost','SecCost','WaferCost','DevCost','ToolCost','FabFixed','RD','SGA','SBC','PlatformCapex','FoundryCapex','WcRate','AcqAmort','Other'
$q4Costs = 0.76,0.60,0.75,0.70,0.25,0.65,0.78,0.94,24,92,100,150,30,25,0.11,55,5
$fy27Costs = 0.74,0.58,0.73,0.69,0.25,0.64,0.76,0.92,96,345,300,520,105,100,0.11,195,25
$costPlan = @{
A = @(
,@(0.72,0.55,0.73,0.68,0.25,0.63,0.75,0.92,102,360,325,420,145,115,0.115,180,30)
,@(0.69,0.51,0.72,0.67,0.25,0.62,0.74,0.92,105,375,350,350,225,125,0.125,165,35)
,@(0.66,0.48,0.71,0.66,0.24,0.63,0.74,0.92,106,390,365,300,310,105,0.135,150,40)
,@(0.63,0.44,0.70,0.65,0.24,0.61,0.73,0.91,110,420,390,285,430,140,0.13,130,50)
,@(0.61,0.41,0.70,0.64,0.24,0.60,0.72,0.91,116,475,440,290,560,165,0.13,110,55)
,@(0.59,0.38,0.69,0.63,0.23,0.59,0.71,0.91,125,530,490,315,715,195,0.125,90,65)
,@(0.57,0.35,0.69,0.62,0.23,0.58,0.70,0.91,134,620,565,360,870,220,0.125,72,80)
,@(0.56,0.34,0.69,0.61,0.23,0.58,0.70,0.90,146,720,645,405,1020,245,0.12,58,95)
,@(0.55,0.33,0.68,0.60,0.22,0.57,0.69,0.90,158,850,740,465,1175,270,0.12,45,110)
,@(0.55,0.32,0.68,0.60,0.22,0.57,0.69,0.90,166,950,820,520,1290,285,0.118,35,125)
,@(0.55,0.31,0.68,0.59,0.22,0.56,0.69,0.90,172,1050,910,575,1390,295,0.116,26,138)
,@(0.55,0.30,0.68,0.59,0.22,0.56,0.69,0.90,181,1150,1000,635,1500,305,0.114,18,145)
,@(0.55,0.30,0.68,0.59,0.22,0.56,0.69,0.90,188,1250,1100,695,1590,315,0.112,12,153)
,@(0.55,0.30,0.68,0.59,0.22,0.56,0.69,0.90,195,1330,1180,745,1660,325,0.11,7,160)
,@(0.552,0.305,0.68,0.59,0.224,0.562,0.69,0.90,202,1400,1250,790,1720,335,0.108,4,167)
,@(0.555,0.310,0.68,0.59,0.228,0.565,0.69,0.90,210,1460,1320,835,1770,345,0.106,2,174)
,@(0.560,0.315,0.68,0.59,0.232,0.568,0.69,0.90,216,1520,1390,875,1815,355,0.104,1,181)
,@(0.565,0.320,0.68,0.59,0.236,0.570,0.69,0.90,223,1580,1470,910,1860,365,0.102,0,187)
,@(0.570,0.325,0.68,0.59,0.240,0.573,0.69,0.90,230,1640,1550,945,1905,375,0.100,0,193)
)
B = @(
,@(0.74,0.57,0.74,0.69,0.25,0.64,0.75,0.92,104,348,300,355,115,108,0.115,172,26)
,@(0.72,0.55,0.73,0.68,0.25,0.64,0.75,0.92,108,300,270,250,125,110,0.12,150,25)
,@(0.70,0.53,0.72,0.67,0.25,0.66,0.75,0.92,108,240,230,175,130,88,0.13,130,24)
,@(0.68,0.50,0.71,0.66,0.25,0.63,0.74,0.91,112,210,215,125,135,95,0.12,105,23)
,@(0.67,0.48,0.70,0.65,0.24,0.62,0.73,0.91,116,220,225,115,143,100,0.115,88,24)
,@(0.67,0.46,0.70,0.65,0.24,0.61,0.73,0.91,120,230,232,118,160,103,0.112,68,25)
,@(0.68,0.445,0.70,0.64,0.24,0.61,0.72,0.91,123,245,240,125,175,107,0.11,50,27)
,@(0.69,0.45,0.71,0.64,0.25,0.62,0.72,0.91,126,255,252,135,191,111,0.105,40,29)
,@(0.70,0.46,0.71,0.64,0.25,0.62,0.72,0.91,130,268,270,145,207,117,0.10,34,30)
)
C = @(
,@(0.76,0.60,0.75,0.70,0.25,0.65,0.76,0.93,103,300,258,340,102,100,0.12,160,22)
,@(0.76,0.59,0.74,0.69,0.25,0.65,0.75,0.93,105,205,190,190,78,92,0.13,137,18)
,@(0.77,0.59,0.74,0.68,0.25,0.67,0.75,0.93,105,115,130,105,55,67,0.14,115,14)
,@(0.75,0.58,0.73,0.67,0.24,0.63,0.74,0.92,100,70,95,53,43,78,0.12,90,12)
,@(0.74,0.56,0.73,0.66,0.24,0.61,0.73,0.92,101,62,85,42,41,79,0.115,72,10)
,@(0.74,0.56,0.73,0.66,0.24,0.60,0.72,0.92,104,55,79,35,40,81,0.11,56,10)
,@(0.74,0.56,0.73,0.65,0.24,0.60,0.72,0.92,105,50,76,32,39,84,0.107,42,10)
,@(0.745,0.565,0.74,0.65,0.25,0.605,0.73,0.93,107,46,73,30,40,86,0.105,34,11)
,@(0.75,0.57,0.74,0.65,0.25,0.61,0.73,0.93,109,43,72,30,41,88,0.103,28,11)
)
E = @(
,@(0.76,0.60,0.75,0.70,0.25,0.65,0.76,0.93,104,300,260,340,97,90,0.12,160,24)
,@(0.76,0.59,0.74,0.69,0.25,0.67,0.76,0.93,103,205,190,185,73,70,0.13,137,20)
,@(0.77,0.59,0.74,0.68,0.25,0.71,0.76,0.93,96,105,130,95,49,60,0.13,110,65)
,@(0.75,0.57,0.73,0.67,0.24,0,0,0,0,47,84,40,42,0,0.08,42,13)
,@(0.74,0.56,0.73,0.66,0.23,0,0,0,0,45,82,38,38,0,0.075,36,12)
,@(0.74,0.55,0.73,0.65,0.22,0,0,0,0,44,82,36,35,0,0.07,29,10)
,@(0.74,0.55,0.73,0.65,0.21,0,0,0,0,45,85,36,34,0,0.068,24,10)
,@(0.75,0.56,0.74,0.65,0.22,0,0,0,0,47,89,38,34,0,0.066,19,10)
,@(0.76,0.57,0.74,0.65,0.23,0,0,0,0,49,93,40,35,0,0.065,15,10)
)
}
$fadeYear = @{ A=15; B=8; C=8; E=8 }
$initialAssumptions = [ordered]@{
    MatureQuantumUse = [decimal]1.00 # Multiplier on net use/support yield, full strength by P10.
    MatureQuantumCost = [decimal]0.000 # Cost-point change on compute usage/support, full by P10.
    EarlySpend = [decimal]1.00 # Early R&D, cash overhead and SBC. P1-P5 only, fades after P3.
    QuantumCapex = [decimal]1.00 # Platform asset cohort purchasing on all paths.
    FoundryEconomics = [decimal]0.000 # Direct cost points on foundry wafers/development.
    MatureSecurity = [decimal]1.00 # Security per-estate net realized sales, full by P10.
    WorkingCapital = [decimal]1.00
    Sale = [decimal]450
    StubUse = $stubCashUse
    LongGrowth = $growth
    DurableReturn = [decimal]0.14
    Nols = $initialNol
    NetDebtRate = $debtRate
    SystemPrice = [decimal]1.00
    OtherAdj = [decimal]1.00
    StrategicValue = $outsideInvestmentValue
}
$finalOverrides = @{ MatureQuantumUse = [decimal]0.85 }
# Range entries are fixed before follow-up research. Early spreads apply to forecast only.
$assumptionRange = [ordered]@{
    MatureQuantumUse=@(0.55,1.35)
    MatureQuantumCost=@(-0.09,0.15)
    EarlySpend=@(0.75,1.27)
    QuantumCapex=@(0.67,1.55)
    FoundryEconomics=@(-0.05,0.08)
    MatureSecurity=@(0.60,1.24)
    WorkingCapital=@(0.62,1.6)
    Sale=@(200,700)
    StubUse=@(95,300)
    LongGrowth=@(0.025,0.04)
    DurableReturn=@(0.097,0.175)
    Nols=@(150,800)
    NetDebtRate=@(0.055,0.105)
    SystemPrice=@(0.75,1.24)
    OtherAdj=@(0.72,1.27)
    StrategicValue=@(71.598,200)
}
