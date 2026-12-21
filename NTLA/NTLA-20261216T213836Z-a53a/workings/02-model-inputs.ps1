# Shared audited and forecast inputs for 02-model-dcf.ps1. USD millions except doses, prices and rates.
$Treasury = [decimal]0.0490
$Premium = [decimal]0.0462
$G = [decimal]0.025
$Initial = @{
    CashSept = 614.807; CashRestricted = 15.404; Kyverna = 7.982; Private = 3.515
    MinCash = 75; DebtBook = 73.731; DebtFace = 75; Shares = 146.943090
    WCSept = -27.087; PPESept = 13.919; ROUSept = 212.489; LeaseSept = 156.413
    OtherSept = 2.204
    WCDec = -22; PPEDec = 13.3; ROUDec = 203; LeaseDec = 151; OtherDec = 2
    CompCashQ4 = 7.8; RDQ4 = 80; SGAQ4 = 49; DAQ4 = 2.0; SBCQ4 = 14
    DebtCashQ4 = 2.05; SecuritiesIncomeQ4 = 5.65; CapexQ4 = 1.3
    # Noncash lease and working-capital movements through valuation date are derived from the two opening sheets.
    LoanCoupon = 0.10; FacilityFee = 0.75; PreApprovalDraw = 75
    Fed = 0.21; State = 0.04; FederalNOL = 1400; StateNOL = 800; Credits = 70
    NOLCap = 0.80; StateNOLCap = 0.65; NewLossCredit = 0.70
    CreditLastYear = 18; StateLastYear = 20
}
$Core = [ordered]@{
    HaePrice = 0.800; HaeStarts = 1.00; HaeRefill = 0.85; CmPrice = 0.440; CmStarts = 1.00
    PnPrice = 0.450; PnStarts = 1.00; DoseCost = 1.00; Commercial = 1.00
    SustainRD = 1.00; WC = 1.00; Capex = 1.00; TaxShield = 1.00
    ReturnMoat = 0.12; RateG = 0.025; Royalty = 0.25; LicenseCash = 55; RunwayBurn = 1.00
    DelayCM = 0; Debtrate = 0.10; CashFloor = 75; Dilution = 146.943090
}
# One-at-a-time ranges, set from research, before the follow-up searches. A scalar of 1 is the base schedule.
$Ranges = [ordered]@{
    HaePrice = @(0.52,0.99)
    HaeStarts = @(0.68,1.28)
    HaeRefill = @(0.67,1.30)
    CmPrice = @(0.30,0.60)
    CmStarts = @(0.65,1.35)
    PnPrice = @(0.30,0.58)
    PnStarts = @(0.65,1.30)
    DoseCost = @(0.70,1.40)
    Commercial = @(0.80,1.25)
    SustainRD = @(0.80,1.30)
    WC = @(0.65,1.45)
    Capex = @(0.70,1.45)
    TaxShield = @(0.50,1.20)
    ReturnMoat = @(0.105,0.15)
    RateG = @(0.01,0.035)
    Royalty = @(0.14,0.32)
    LicenseCash = @(25,90)
    RunwayBurn = @(0.85,1.15)
    DelayCM = @(-1,1)
    Debtrate = @(0.0915,0.125)
    CashFloor = @(50,100)
    Dilution = @(145.868623,152.918641)
}
$Prob = [ordered]@{A=0.35; B=0.30; C=0.10; D=0.06; E=0.08; F=0.06; G=0.03; H=0.02}
$Names = @{A='HAE Franchise'; B='Dual Franchise'; C='Neuropathy Addition'; D='Licensed Niche'; E='ATTR Rescue'; F='Funding Failure'; G='Neuropathy Refocus'; H='Patent Blockade'}

# Each row is period 1 through 10. The first entry is the FY2027 run plan before the short fiscal stub correction.
# Doses are commercial paid treatments across accessible territories. HAE new includes newly diagnosed/accessing patients.
$HaePrevalent = @(120,340,535,640,670,485,310,205,125,115)
$HaeNew = @(20,55,120,205,280,315,355,365,395,410)
$HaePrices = @(0.825,0.825,0.815,0.805,0.800,0.800,0.800,0.800,0.800,0.800)
$CmPrices = @(0.55,0.55,0.54,0.54,0.525,0.505,0.49,0.48,0.475,0.475)
$PnPrices = @(0.50,0.50,0.49,0.485,0.48,0.47,0.46,0.45,0.45,0.45)
$HaeUnitCost = @(0.114,0.105,0.096,0.089,0.084,0.081,0.079,0.077,0.076,0.076)
$AttrUnitCost = @(0.126,0.124,0.124,0.118,0.112,0.103,0.096,0.091,0.089,0.088)
$DepositFull = @(4,12,18,24,28,28,25,22,20,20)
$DepositLean = @(2,3,4,4,4,3,2,2,2,2)
$LeaseNet = @(47,41,34,27,22,16,12,8,5,3)
$LeaseLiab = @(143,130,116,102,89,75,61,48,34,20)
$LeaseNetLean = @(46,29,17,11,8,6,5,4,3,3)
$LeaseLiabLean = @(142,100,72,55,43,31,24,18,14,11)
$WCIncomeRatio = @(0.055,0.095,0.12,0.135,0.145,0.148,0.141,0.135,0.13,0.13)
$CapRate = @(0.025,0.029,0.028,0.024,0.021,0.020,0.019,0.018,0.017,0.017)
# Expenses are fully burdened, including SBC. SGA fields break out ATTR commercial spend for profit sharing.
$Plans = @{
 A = @{
    RDH=@(83,77,70,61,58,51,46,44,43,44); RDC=@(112,105,55,17,0,0,0,0,0,0); RDP=@(42,34,15,0,0,0,0,0,0,0)
    RDX=@(62,58,50,43,38,34,31,29,29,30); SGA=@(177,195,213,230,235,212,182,158,146,150)
    SX=@(0,0,0,0,0,0,0,0,0,0); H=$true; C=@(0,0,0,0,0,0,0,0,0,0); P=@(0,0,0,0,0,0,0,0,0,0)
 }
 B = @{
    RDH=@(83,77,70,62,58,51,46,44,43,44); RDC=@(125,132,136,130,111,99,87,80,79,81); RDP=@(47,49,48,46,44,41,38,35,34,35)
    RDX=@(64,65,69,75,78,79,77,75,75,77); SGA=@(183,208,263,363,455,485,490,474,455,465)
    SX=@(0,5,27,110,181,233,249,251,248,254); H=$true; C=@(0,0,0,525,2200,2390,2560,2700,2745,2800); P=@(0,0,62,150,250,260,255,250,245,250)
 }
 C = @{
    RDH=@(83,77,70,61,58,51,46,44,43,44); RDC=@(116,110,58,16,0,0,0,0,0,0); RDP=@(46,47,44,38,33,31,29,28,27,28)
    RDX=@(62,57,51,46,41,37,34,32,32,33); SGA=@(180,202,236,262,269,247,218,194,182,187)
    SX=@(0,3,19,33,40,42,42,41,40,41); H=$true; C=@(0,0,0,0,0,0,0,0,0,0); P=@(0,0,62,150,250,260,255,250,245,250)
 }
 D = @{
    RDH=@(64,31,12,6,4,4,4,4,4,4); RDC=@(105,28,0,0,0,0,0,0,0,0); RDP=@(35,12,0,0,0,0,0,0,0,0)
    RDX=@(54,23,11,8,7,6,6,6,5,5); SGA=@(148,92,28,20,17,15,13,12,11,11)
    SX=@(0,0,0,0,0,0,0,0,0,0); H=$false; C=@(0,0,0,0,0,0,0,0,0,0); P=@(0,0,0,0,0,0,0,0,0,0)
    Partner=@(0,95,180,235,280,248,219,192,176,180)
 }
 E = @{
    RDH=@(26,7,0,0,0,0,0,0,0,0); RDC=@(123,130,135,123,100,87,80,74,74,76); RDP=@(44,47,45,42,40,37,34,33,33,34)
    RDX=@(52,54,58,63,66,67,66,65,65,67); SGA=@(142,118,144,202,276,328,359,371,380,390)
    SX=@(0,8,25,82,139,195,222,233,242,248); H=$false; C=@(0,0,0,250,1650,2125,2400,2560,2700,2800); P=@(0,0,45,135,220,240,245,250,245,250)
 }
 G = @{
    RDH=@(15,3,0,0,0,0,0,0,0,0); RDC=@(64,11,0,0,0,0,0,0,0,0); RDP=@(38,39,34,23,19,17,16,15,15,16)
    RDX=@(32,23,15,12,9,8,7,7,7,7); SGA=@(80,45,43,37,33,29,27,26,25,25)
    SX=@(0,6,20,23,23,22,21,21,20,21); H=$false; C=@(0,0,0,0,0,0,0,0,0,0); P=@(0,0,62,150,250,260,255,250,245,250)
 }
}
$Recovery = @{
 F=@{Year=2; Burn=406; Asset=17; Restricted=4; Closeout=28; General=22; Lease=61; Fees=5}
 H=@{Year=2; Burn=304; Asset=21; Restricted=5; Closeout=38; General=20; Lease=79; Fees=5}
}
