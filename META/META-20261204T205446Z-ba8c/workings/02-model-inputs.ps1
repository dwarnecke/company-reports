# USD billions, billions of common shares. All scenario vectors run from P1 to P10.
$treasury = [decimal]0.0508
$equityPremium = [decimal]0.0462
$terminalGrowth = [decimal]0.035
$shares = [decimal]2.641741253
$septemberNoteBook = [decimal]83.669
$financeLeaseDebt = [decimal]1.5
$septemberBookEquity = [decimal]272.386
$septemberLiquidity = [decimal]82.449
$privateInvestmentBook = [decimal]32.624
$minimumCash = [decimal]15
$privateInvestmentValue = [decimal]25
$euroRate = [decimal]1.0801
$newDebts = [decimal]15 + [decimal]9 * $euroRate
$newNetDebtProceeds = $newDebts - [decimal]0.13
$preferredProceeds = [decimal]12.5
$forwardProceeds = [decimal]28.654
$septemberNetPpe = [decimal]253.222 - [decimal]21.109
$septemberWorkingCapital = [decimal]11.605
$septemberLegacyAccrual = [decimal]26.991
$netOperatingLeaseAsset = [decimal]26.576 - [decimal]31.173
$q4Length = [decimal]92
$q4DaysBeforeValuation = [decimal]65
$q4DaysAfterValuation = [decimal]27
$nextYearFraction = [decimal]338 / [decimal]365
$q4Ad = [decimal]72.0
$q4Other = [decimal]1.4
$q4RL = [decimal]1.1
$q4OperatingIncome = [decimal]30
$q4CashFromOps = [decimal]40
$q4CashPpe = [decimal]52.976
$q4NewFinanceAssets = [decimal]0.30
$q4FinancePrincipal = [decimal]1.20
$q4DAndA = [decimal]8.2
$q4WorkingCapitalInvestment = [decimal]0.7
$q4OtherInvestment = [decimal]1
$q4NetOrdinaryDividendsAndTaxWithholding = [decimal]6.4

# One representative paid unit for each product, since actual mix and fees are unreported.
$messagePrice = [decimal]0.025
$subscriptionPrice = [decimal]95
$commerceTake = [decimal]0.02
$commerceVolume = [decimal[]]@(20,40,55,80,110,225,350,500,650,850)
$overhangImpairments = [decimal[]]@(0,0,0,12,6,0,0,0,0,0)
$questPrice = [decimal]350
$glassesPrice = [decimal]300
$questCogs = [decimal]0.82
$glassesCogs = [decimal]0.71
$softwareCogs = [decimal]0.25
$sbcFoA = [decimal[]]@(0.105,0.102,0.101,0.097,0.094,0.090,0.088,0.086,0.084,0.082)
$sbcRL = [decimal[]]@(3.4,3.2,3.0,2.7,2.4,2.2,2.0,1.9,1.8,1.7)
$shortAssetWeight = [decimal]0.70
$shortDepreciation = [decimal]0.19
$longDepreciation = [decimal]0.05
$firstYearServiceShare = [decimal]0.36
$assetShareFoA = [decimal]0.96
$debtRates = [decimal[]]@(0.054,0.055,0.056,0.057,0.057,0.057,0.057,0.057,0.057,0.057)
$commonTaxRates = [decimal[]]@(0.180,0.185,0.192,0.197,0.200,0.205,0.210,0.210,0.210,0.210)
$preferredDividend = [decimal[]]@(0.8125,0.8125,0.552,0,0,0,0,0,0,0)
$certainLegal = [decimal[]]@(1.35,1.30,1.30,1.30,1.30,1.30,1.30,1.30,1.30,1.30)
$taxResolution = [decimal[]]@(0,0,0,4,3,0,0,0,0,0)
$restrictedReleases = [decimal[]]@(0,2.5,4,4.3,0,0,0,0,0,0)

# DAP, ad impressions/DAP index, realized dollars per baseline impression bundle.
# Message volume in billions, paid accounts/shipments in millions, other revenue in billions.
# Cash engineering/payroll excludes SBC. RL development excludes the separately modeled SBC.
$cases = [ordered]@{
 A = @{
  Name='Advertising compounds'; P=[decimal]0.45; R=[decimal]0.16
  Dap=@(3.75,3.84,3.89,3.96,4,4.07,4.13,4.19,4.25,4.30)
  Imps=@(1.09,1.16,1.26,1.28,1.29,1.32,1.35,1.38,1.41,1.43)
  Price=@(73.2,74.0,60.6,68.5,70.5,73.0,75.5,77.7,79.4,81.1)
  Messages=@(125,245,350,440,550,650,730,800,870,950)
  Accounts=@(31,43,56,69,82,105,128,145,159,170)
  Fees=@(0.25,0.30,0.30,0.40,0.45,0.48,0.50,0.55,0.60,0.65)
  Quest=@(3.6,3.7,3.6,3.5,3.4,3.4,3.4,3.4,3.4,3.4)
  Glasses=@(4.7,5.5,6.3,7.3,8.8,10.1,11.1,12.1,13.1,14.0)
  Content=@(0.35,0.39,0.42,0.48,0.55,0.60,0.64,0.69,0.75,0.82)
  Serve=@(7.4,7.7,8.1,8.2,8.1,8.1,8.0,7.9,7.8,7.7)
  Infra=@(26,32,41,43,42,40,38,37,37,37)
  Staff=@(0.130,0.123,0.125,0.115,0.111,0.107,0.104,0.101,0.099,0.098)
  Trust=@(0.098,0.094,0.100,0.089,0.086,0.082,0.079,0.076,0.074,0.073)
  DeviceRnD=@(11.8,11.2,10.5,9.5,8.0,6.9,6.1,5.5,5.0,4.7)
  Capacity=@(161,182,174,163,151,145,141,142,148,156)
  OtherCap=@(4,4,3,3,2.8,2.7,2.7,2.8,2.9,3)
  Nwc=@(0.040,0.040,0.047,0.044,0.042,0.041,0.040,0.040,0.039,0.039)
  Legacy=@(0,2,8,4,0,0,0,0,0,0)
 }
 B = @{
  Name='Commerce gateway'; P=[decimal]0.20; R=[decimal]0.16
  Dap=@(3.78,3.93,4.00,4.10,4.20,4.32,4.43,4.52,4.59,4.65)
  Imps=@(1.10,1.19,1.29,1.32,1.34,1.39,1.43,1.47,1.50,1.52)
  Price=@(73.8,76.5,63,71.0,73.1,75.0,78.5,82.3,86.3,87.5)
  Messages=@(150,310,470,660,860,1050,1190,1330,1450,1540)
  Accounts=@(35,62,98,145,172,187,208,229,244,258)
  Fees=@(0.4,0.8,1.1,1.6,2.2,4.5,7.0,10,13,17)
  Quest=@(3.7,4.1,4.5,5.0,5.4,5.8,6.1,6.4,6.8,7.1)
  Glasses=@(5.0,7.0,9.5,13.0,17.0,23,30,36,41,46)
  Content=@(0.4,0.53,0.65,0.8,1.0,1.2,1.4,1.55,1.7,1.9)
  Serve=@(7.5,7.8,8.3,8.5,8.7,8.9,9,9,9,9)
  Infra=@(28,39,49,52,54,54,56,57,59,62)
  Staff=@(0.132,0.128,0.127,0.119,0.116,0.112,0.109,0.106,0.103,0.100)
  Trust=@(0.100,0.097,0.103,0.096,0.094,0.091,0.089,0.087,0.085,0.084)
  DeviceRnD=@(12.4,12.2,12.0,11.5,11.0,10.4,9.7,9.2,9.0,9.0)
  Capacity=@(177,201,204,210,207,208,212,215,209,201)
  OtherCap=@(5,6,6,7,7,7,7,7,7,7)
  Nwc=@(0.042,0.046,0.052,0.049,0.048,0.048,0.048,0.047,0.047,0.047)
  Legacy=@(0,2,8,4,0,0,0,0,0,0)
 }
 C = @{
  Name='Audience bypass'; P=[decimal]0.15; R=[decimal]0
  Dap=@(3.72,3.75,3.73,3.66,3.60,3.55,3.50,3.47,3.45,3.45)
  Imps=@(1.075,1.13,1.22,1.22,1.22,1.24,1.26,1.29,1.32,1.33)
  Price=@(72.8,72,58.5,67.3,68,68.6,69,69.2,69.45,70)
  Messages=@(105,175,235,300,340,410,480,560,625,680)
  Accounts=@(27,30,34,36,36,48,58,67,75,83)
  Fees=@(0.2,0.2,0.2,0.2,0.25,0.25,0.28,0.30,0.34,0.36)
  Quest=@(3.6,3.55,3.4,3.25,3.2,3.1,3,2.9,2.85,2.8)
  Glasses=@(4.5,5.2,6,7,8,8.2,8.6,8.8,8.9,9)
  Content=@(0.35,0.39,0.42,0.45,0.48,0.48,0.49,0.50,0.51,0.52)
  Serve=@(7.4,7.8,8.25,8.1,7.8,7.6,7.45,7.35,7.3,7.25)
  Infra=@(26,32,41,42,39,34,30,28,27,27)
  Staff=@(0.132,0.129,0.134,0.127,0.124,0.121,0.119,0.117,0.116,0.115)
  Trust=@(0.098,0.100,0.106,0.108,0.108,0.107,0.105,0.104,0.103,0.102)
  DeviceRnD=@(11.6,10.5,9.0,8.0,6.7,5.6,4.7,4.1,3.7,3.5)
  Capacity=@(154,152,139,120,104,89,80,88,101,109)
  OtherCap=@(4,3.5,3.2,2.6,2,1.7,1.7,1.7,1.8,1.9)
  Nwc=@(0.044,0.047,0.057,0.053,0.047,0.044,0.043,0.043,0.043,0.043)
  Legacy=@(0,2,8,4,0,0,0,0,0,0)
 }
 D = @{
  Name='Targeting separation'; P=[decimal]0.10; R=[decimal]0
  Dap=@(3.74,3.83,3.90,3.95,4,4.05,4.10,4.14,4.17,4.20)
  Imps=@(1.08,1.13,1.23,1.25,1.26,1.28,1.30,1.32,1.34,1.35)
  Price=@(72.3,68.8,54.5,54.9,55.6,56.0,56.9,57.5,58.1,59.26)
  Messages=@(110,170,223,275,330,395,468,545,620,700)
  Accounts=@(28,31,34,36,38,45,54,66,78,87)
  Fees=@(0.2,0.25,0.25,0.3,0.35,0.4,0.45,0.5,0.55,0.65)
  Quest=@(3.5,3.4,3.2,3.1,3.0,2.8,2.7,2.6,2.6,2.6)
  Glasses=@(4.3,4.9,5.2,5.7,6.0,6.0,6.2,6.3,6.4,6.4)
  Content=@(0.35,0.37,0.39,0.4,0.42,0.43,0.44,0.45,0.46,0.46)
  Serve=@(7.4,7.8,8.4,8.6,8.5,8.4,8.25,8.1,7.95,7.8)
  Infra=@(27,32,40,42,38,36,34,32,31,31)
  Staff=@(0.132,0.132,0.145,0.133,0.126,0.120,0.118,0.115,0.114,0.112)
  Trust=@(0.102,0.116,0.132,0.130,0.125,0.121,0.117,0.113,0.111,0.110)
  DeviceRnD=@(11.6,10.5,9.2,7.7,6.7,5.7,4.8,4.2,3.7,3.5)
  Capacity=@(157,154,134,117,103,92,86,89,100,108)
  OtherCap=@(4,4,4,3.8,3,2.5,2.5,2.5,2.5,2.5)
  Nwc=@(0.046,0.048,0.054,0.052,0.049,0.048,0.047,0.047,0.047,0.047)
  Legacy=@(0,5,16,7,3,0,0,0,0,0)
 }
 E = @{
  Name='Capacity overhang'; P=[decimal]0.09; R=[decimal]0.16
  Dap=@(3.75,3.81,3.85,3.88,3.90,3.95,4.01,4.09,4.17,4.25)
  Imps=@(1.09,1.15,1.25,1.24,1.24,1.25,1.28,1.31,1.34,1.37)
  Price=@(73,73.0,59.8,65.5,67,67.8,69.0,70.8,72.7,73)
  Messages=@(110,185,270,330,375,443,505,570,640,710)
  Accounts=@(28,34,36,39,38,41,46,52,62,72)
  Fees=@(0.25,0.25,0.28,0.29,0.33,0.34,0.35,0.36,0.38,0.41)
  Quest=@(3.5,3.45,3.3,3.2,3.0,3.0,3.0,3.1,3.1,3.1)
  Glasses=@(4.2,4.6,5.1,5.5,6.0,6.5,7,7.4,7.8,8.1)
  Content=@(0.35,0.37,0.40,0.41,0.43,0.47,0.49,0.51,0.52,0.54)
  Serve=@(7.5,8.0,8.7,8.9,8.7,8.5,8.2,7.9,7.8,7.7)
  Infra=@(32,47,61,64,59,49,41,37,36,36)
  Staff=@(0.132,0.128,0.130,0.114,0.108,0.102,0.101,0.100,0.099,0.098)
  Trust=@(0.099,0.097,0.103,0.095,0.089,0.085,0.082,0.079,0.077,0.075)
  DeviceRnD=@(11.7,10.3,8.8,7.8,6.5,5.4,4.7,4.2,3.8,3.6)
  Capacity=@(182,207,196,155,124,107,104,108,115,125)
  OtherCap=@(5,5,4,3,2.5,2.1,2.1,2.1,2.2,2.3)
  Nwc=@(0.042,0.045,0.054,0.050,0.044,0.041,0.040,0.040,0.040,0.040)
  Legacy=@(0,2,8,4,0,0,0,0,0,0)
 }
}
$defaultProbability = [decimal]0.01
$recoveryAssets = [decimal]150
$recoveryClaims = [decimal]175
$recoveryPeriod = 3

# Low/current/high scenarios for one-assumption-at-a-time testing.
# Yield and cost adjustments phase in over P4–P10. Signed cost rates apply to FoA sales.
$testRanges = [ordered]@{
  Yield = @(-0.15,0,0.12)
  CoreCost = @(-0.040,0,0.055)
  StableGrowth = @(0.025,0.035,0.045)
  Capacity = @(0.82,1,1.23)
  DebtCost = @(0.047,0.057,0.071)
  DurableReturn = @(0.125,0.16,0.22)
  Tax = @(-0.025,0,0.04)
  Legal = @(0.45,1,1.9)
  AssetLife = @(4.5,5.5,7)
  Users = @(-0.06,0,0.08)
  Commerce = @(0.62,1,1.29)
  WorkingCapital = @(-0.015,0,0.025)
  ShareCount = @(2.640266253,2.641741253,2.646241253)
  AssetCash = @(-23,0,16)
  Device = @(0.55,1,1.50)
  OtherInvestment = @(0.60,1,1.50)
}
