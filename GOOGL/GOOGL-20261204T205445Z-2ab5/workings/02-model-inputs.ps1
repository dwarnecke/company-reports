# USD billions. Physical units are documented beside each driver.
$treasuryYield = [decimal] 0.0508
$equityPremium = [decimal] 0.0462
$valuationDate = [datetime] '2026-12-04'
$shares = [decimal] 12.455
$prefFace = [decimal] 19.25
$preferredCoupon = [decimal] 0.0625
$cashFloor = [decimal] 25
$operatingCashShare = [decimal] 0.049
$publishedCashAndDebtSecurities = [decimal] 175.179
$publishedEquities = [decimal] 90.384
$publishedPrivate = [decimal] 135.230
$restrictedPublic = [decimal] 75.2
$investmentDeferredTax = [decimal] 27.833
$brokerPayable = [decimal] 3.886
$capitalPayable = [decimal] 21.398
$legacyTaxAndFines = [decimal] 26.026
$minorityClaim = [decimal] 6.9
$gfiberAssets = [decimal] 7.1
$gfiberNetRecovery = [decimal] 4
$fundedDebt = [decimal] 126.118
$financeLeaseDebt = [decimal] 3.705
$novNotePrincipal = [decimal] 10.68556
$waymoNewDebt = [decimal] 5
$capexFY26 = [decimal] 200
$ytdCapexFY26 = [decimal] 131.953
$q4SourcedRevenueYtd = [decimal[]] @(187.020,32.145,21.729,39.585,75.505,1.165)
$q4Revenue = [decimal[]] @(70,12.2,7.9,16,38,0.48)
$q4CashFromOps = [decimal] 44
$q4DA = [decimal] 10.0
$q4CapexAdditions = ($capexFY26 - $ytdCapexFY26) + [decimal] 3
$q4WCChange = [decimal] 7
$preValStub = [decimal] 65 / 92
$bridgeDebtCash = [decimal] 10.6
$bridgeTaxesAndBrokerSettlements = [decimal] 0
$bridgePreferredDividend = [decimal] 0.30
$bridgeOtherCash = [decimal] 0
$openingFinanceBuy = [decimal] 3 * $preValStub
$openingFinanceRepay = [decimal] 0.75 * $preValStub
$period1FY27IntangibleSpend = [decimal] 1.5
$period1FY27FinanceAdditions = [decimal] 7
$prefPeriod3Fraction = [decimal] 162 / 365
$recoveryAssets = [decimal[]] @(40,70,135,40)
$recoverySeniorClaims = [decimal[]] @(240,30,45,65)
$recoveryPeriod = 4

# Expense, working-capital and reinvestment inputs and one-variable ranges.
$drivers = [ordered]@{
    G = [decimal] 0.035
    SearchYield = [decimal] 1
    SearchTAC = [decimal] 0.176
    SearchSessions = [decimal] 1
    CloudYield = [decimal] 1
    CloudUtilization = [decimal] 1
    CloudCost = [decimal] 7
    EarlyCapex = [decimal] 246
    ServerDecay = [decimal] 0.24
    SharedAI = [decimal] 0.046
    Tax = [decimal] 0.19
    ReturnSpread = [decimal] 0.030
    PortfolioRecovery = [decimal] 0.75
    ARDays = [decimal] 56
    DebtRate = [decimal] 0.052
}
$ranges = [ordered]@{
    G = [decimal[]] @(0.027,0.04)
    SearchYield = [decimal[]] @(0.82,1.16)
    SearchTAC = [decimal[]] @(0.145,0.197)
    SearchSessions = [decimal[]] @(0.93,1.08)
    CloudYield = [decimal[]] @(0.78,1.21)
    CloudUtilization = [decimal[]] @(0.92,1.07)
    CloudCost = [decimal[]] @(5,10)
    EarlyCapex = [decimal[]] @(223,281)
    ServerDecay = [decimal[]] @(0.19,0.31)
    SharedAI = [decimal[]] @(0.036,0.064)
    Tax = [decimal[]] @(0.168,0.22)
    ReturnSpread = [decimal[]] @(0.012,0.06)
    PortfolioRecovery = [decimal[]] @(0.5,0.95)
    ARDays = [decimal[]] @(46,70)
    DebtRate = [decimal[]] @(0.043,0.067)
}

# Each row has the component's raw operating inputs.
# Search: Google intent sessions (tn), paid actions per session, dollars per action.
# YouTube: watch hours (tn), ad impressions per hour, CPM in dollars.
# Network: impressions (tn), CPM in dollars.
# Plans and devices: accounts (m), monthly ARPU, Play billings, commission, devices (m), ASP in thousands.
# Cloud: equivalent capacity (m), utilization, dollars per hour, seats (m), monthly ARPU,
#        delivered systems (thousands) and ASP (millions). Capacity units are normalization proxies.
# Other: paid trips (m), recognized dollars per trip, remaining revenue (billions).
$p1Drivers = @{
  Search=[decimal[]]@(5.55,0.075,0.70); YouTube=[decimal[]]@(1.09,6.8,7)
  Network=[decimal[]]@(8,3.65); Plans=[decimal[]]@(235,13.8,62,0.21,20,0.69)
  Cloud=[decimal[]]@(3,0.76,5.8,130,12,18,0.92); Other=[decimal[]]@(70,17,0.45)
}
$p5Drivers = @{
  Search=[decimal[]]@(6.15,0.076,0.73); YouTube=[decimal[]]@(1.30,7.6,7.6)
  Network=[decimal[]]@(7.1,3.80); Plans=[decimal[]]@(325,15,86,0.22,24,0.74)
  Cloud=[decimal[]]@(4.6,0.78,5.45,155,14,16,0.85); Other=[decimal[]]@(450,16.5,0.575)
}
$p10Drivers = @{
  Search=[decimal[]]@(7.5,0.08,0.75); YouTube=[decimal[]]@(1.65,8,8.35)
  Network=[decimal[]]@(6,4.15); Plans=[decimal[]]@(435,18,132,0.22,27,0.82)
  Cloud=[decimal[]]@(8,0.79,5.25,203,16,18,0.85); Other=[decimal[]]@(1000,17,1)
}
$paths = [ordered]@{
 A=@{Name='Integrated Search';P=[decimal]0.45;N=10;Fade=5;Early=[decimal[]]@(246,235,205,185,165); TACAdj=[decimal]-0.012; CloudAdj=[decimal]0; RMult=[decimal]1; Premium=[decimal]0; SearchSupport=[decimal]0}
 B=@{Name='Agent Bypass';P=[decimal]0.20;N=10;Fade=5;Early=[decimal[]]@(238,219,184,151,136); TACAdj=[decimal]0.005; CloudAdj=[decimal]0.3; RMult=[decimal]0.55; Premium=[decimal]0.006; SearchSupport=[decimal]0.045;
   Y1=@{Search=[decimal[]]@(5.48,0.074,0.70);Cloud=[decimal[]]@(2.98,0.76,5.8,130,12,18,0.92)};
   Y5=@{Search=[decimal[]]@(5.25,0.065,0.70);YouTube=[decimal[]]@(1.24,7.4,7.3);Network=[decimal[]]@(6.5,3.70);Plans=[decimal[]]@(290,15,78,0.21,23,0.72);Cloud=[decimal[]]@(4.4,0.76,5.2,155,14,13,0.85)};
   Y10=@{Search=[decimal[]]@(4.8,0.065,0.705);YouTube=[decimal[]]@(1.48,7.8,8.23);Network=[decimal[]]@(4.8,3.95);Plans=[decimal[]]@(375,17,109,0.21,25,0.82);Cloud=[decimal[]]@(7.25,0.77,5.15,195,16,21,0.85)}}
 C=@{Name='Distribution Reset';P=[decimal]0.10;N=10;Fade=5;Early=[decimal[]]@(242,225,200,175,155); TACAdj=[decimal]0.021; CloudAdj=[decimal]0.2; RMult=[decimal]0.55; Premium=[decimal]0.004; SearchSupport=[decimal]0.029;
   Y1=@{Search=[decimal[]]@(5.50,0.074,0.70)};
   Y5=@{Search=[decimal[]]@(5.55,0.074,0.695);Network=[decimal[]]@(6.1,3.75);Plans=[decimal[]]@(315,15,83,0.22,23,0.74);Cloud=[decimal[]]@(4.5,0.77,5.45,155,14,15,0.85)};
   Y10=@{Search=[decimal[]]@(5.7,0.077,0.73);Network=[decimal[]]@(4.6,3.9);Plans=[decimal[]]@(420,18,130,0.21,26.7,0.82);Cloud=[decimal[]]@(7.3,0.77,5.2,200,16,22,0.86)}}
 D=@{Name='TPU Ecosystem';P=[decimal]0.15;N=20;Fade=10;Early=[decimal[]]@(265,300,324,342,359,400,430,440,455,465);TACAdj=[decimal]-0.012;CloudAdj=[decimal]-0.7;RMult=[decimal]1.35;Premium=[decimal]0;SearchSupport=[decimal]0;
   Y1=@{Cloud=[decimal[]]@(3.35,0.79,5.9,130,12,18,0.92)};
   Y5=@{Cloud=[decimal[]]@(6.4,0.83,5.8,260,14,28,0.93)};
   Y10=@{Cloud=[decimal[]]@(15,0.84,6.25,211,16,50,1)}}
 E=@{Name='Compute Commoditization';P=[decimal]0.09;N=10;Fade=5;Early=[decimal[]]@(231,212,183,147,127);TACAdj=[decimal]-0.012;CloudAdj=[decimal]1.0;RMult=[decimal]0.8;Premium=[decimal]0.006;SearchSupport=[decimal]0;
   Y1=@{Cloud=[decimal[]]@(2.90,0.74,5.75,130,12,17,0.92)};
   Y5=@{Cloud=[decimal[]]@(4,0.65,4.9,173,14,17,0.85)};
   Y10=@{Cloud=[decimal[]]@(5.7,0.66,4.5,190,16,13,0.80)}}
 F=@{Name='Capital Restructuring';P=[decimal]0.01;N=0}
}
$keys = @('Search','YouTube','Network','Plans','Cloud','Other')
$earlyProgress = [decimal[]] @(0,0.30,0.57,0.80,1)
$laterProgress = [decimal[]] @(0,0.24,0.47,0.68,0.86,1)
$cloudBeyond10 = [decimal[]] @(0.107,0.096,0.086,0.077,0.069,0.062,0.055,0.049,0.044,0.039)
$adBeyond10 = [decimal[]] @(0.049,0.047,0.046,0.045,0.043,0.042,0.041,0.040,0.039,0.038)
