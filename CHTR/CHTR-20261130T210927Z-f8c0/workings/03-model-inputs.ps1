# Source dates, amounts and judgments are documented in 03-model.md.
# USD millions, millions of subscribers/lines and shares; rate arrays are basis points.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$shares = 164.814320
$weights = [ordered]@{ A = 0.20d; B = 0.45d; C = 0.30d; D = 0.05d }

# September 30, 2026 GAAP balance sheet, Charter 10-Q and debt schedule.
$sep = @{
    Cash = 573; AR = 4396; Prepaids = 1249; PPE = 62786; Customers = 6091
    Franchises = 67915; Goodwill = 29748; OtherAssets = 5707; CurrentAccruals = 14644
    BookDebt = 107052; FaceDebt = 108574; EIPFunding = 1696; DeferredTax = 18819
    OtherLiabilities = 6434; Equity = 29820; VendorDebt = 1180; CapexPayables = 3041
    AccruedInterest = 1455; EIPCurrent = 1400; EIPLong = 1300; Restricted = 43
    Swap = 387; ParentPrefBook = 159; CoxPrefBook = 5852
}
[decimal]$financeLeaseCurrent = 38
[decimal]$financeLeaseLong = 679
[decimal]$minimumCash = 550
[decimal]$standaloneInvestments = 94
[decimal]$parentPrefFace = 180
[decimal]$parentPrefCoupon = 0.07
[decimal]$coxPrefFace = 6000
[decimal]$coxPrefCoupon = 0.06875
[decimal]$coxConversionUnits = 12.567840
[decimal]$tenderCostAllowance = 25
[decimal]$legacyWeightedInterest = 0.053
[decimal]$vendorLeaseInterest = 0.055
[decimal]$stubRevolverCoupon = 0.0575
[decimal]$stubNetWorkingInvestment = 110
[decimal]$stubStrategicSpend = 75
[decimal]$stubCashTax = 350
$tender = @(@{Face=1274; Price=543.71d; Coupon=0.0385d}, @{Face=917; Price=548.83d; Coupon=0.0395d}, @{Face=528; Price=576.70d; Coupon=0.0370d})

# Q3 combined Charter results and September metrics; December is a forecast.
$productKeys = @('Internet','Mobile','Video','Voice','Small','Enterprise','CoxBusiness','Ads','Other')
[decimal[]]$q3Product = @(7097,1158,3609,366,1090,762,839,487,1097)
[decimal[]]$q2Units = @(32.517,12.503,13.364,5.157)
[decimal[]]$q3Units = @(32.289,12.992,13.298,4.952)
[decimal[]]$decUnits = @(32.04,13.48,13.19,4.78)
[decimal[]]$q4PriceAdj = @(1.000,1.000,0.990,1.005)
[decimal[]]$q4B2BOther = @(1092,770,865,560,1180)
[decimal[]]$q4Costs = @(2360,2300,1670,875,1100,1550,125,200)
[decimal]$q4Capex = 3226
[decimal]$q4TangibleDA = 2600
[decimal]$q4CustomerDA = 440

# Rates compounded in reported categories using end-year volume and average volume for revenue.
# Four volume arrays and prices each use Internet, mobile, video and voice ordering.
# Scalar FY amounts for field, customer care, marketing and overhead start at Q3 x 4.
[decimal[]]$directCostBase = @(1800,3400,2100,1772)
[decimal[]]$sharedCostBase = @(6720,3528,4512,6152)
[decimal[]]$volumeShareOfSharedCosts = @(0.33,0.65,0.46,0.20)
[decimal[]]$sharedCostEscalators = @(0.016,0.019,0.014,0.018)
[decimal]$nominalTax = 0.235
[decimal]$interestDeductionLimit = 0.30
[decimal[]]$cashTaxRates = @(0.17,0.18,0.19,0.205,0.215,0.225,0.23,0.235,0.235,0.235)
[decimal[]]$carryforwardCashUse = @(55,45,35,25,15,0,0,0,0,0)
[decimal[]]$amort = @(1320,1130,920,725,565,435,310,205,125,60)
[decimal]$ppeDepRate = 0.162
[decimal[]]$strategicSpend = @(250,225,200,175,150,125,110,100,100,100)
[decimal[]]$sbcRates = @(0.012,0.012,0.0115,0.011,0.011,0.0108,0.0105,0.0105,0.0105,0.0105)
[decimal[]]$ruralSubsidyRunoff = @(0,0,0,0,0,35,80,114,114,114)
[decimal[]]$electionIncrement = @(0,225,0,180,0,185,0,195,0,205)
[decimal]$baselineAds = 1800
[decimal]$adsCoreGrowth = 0.01
[decimal]$equipmentRevenueShare = 0.55
[decimal]$otherCoreGrowth = 0.02
[decimal]$tradeWCShare = -0.071
[decimal]$programCostBase = 9384
[decimal]$minimumRateSensitivity = 0.01
$preFade = 5

# Rates in bp, and dollars in USD millions for savings, effort and capex.
$cases = [ordered]@{
    A = @{
        Name='Convergence Takes Hold'; G=0.022d; R=0.120d; ProgramInfl=0.024d
        InternetVol=@(-100,50,150,150,140,130,120,100,90,80)
        InternetPrice=@(-70,70,120,150,150,160,160,160,160,160)
        MobileVol=@(1200,1100,900,800,700,600,500,400,350,300)
        MobilePrice=@(0,100,150,150,160,170,170,170,170,170)
        VideoVol=@(-200,-200,-250,-300,-300,-300,-300,-300,-250,-250)
        VideoPrice=@(-200,-100,0,50,50,50,100,100,125,150)
        VoiceVol=@(-1400,-1300,-1200,-1100,-1000,-900,-800,-700,-600,-500)
        BusinessGrowth=@(250,325,350,350,330,300,280,260,240,220)
        SmallGrowth=@(0,100,180,220,230,225,210,200,190,180)
        MobileUnitCost=@(-150,-150,-100,-75,-50,0,50,75,100,100)
        Savings=@(900,1800,2400,2500,2500,2500,2500,2500,2500,2500)
        Transition=@(500,350,180,75,0,0,0,0,0,0)
        Defense=@(220,300,320,290,270,250,240,235,230,230)
        Capex=@(12700,12000,11200,10800,10800,11100,11450,11850,12300,12750)
        Refinancing=@(0.065d,0.065d,0.065d,0.065d,0.064d,0.063d,0.062d,0.062d,0.062d,0.062d)
        DebtCeiling=@(3.95d,3.80d,3.55d,3.50d,3.50d,3.50d,3.50d,3.50d,3.50d,3.50d)
    }
    B = @{
        Name='Local Scale Holds'; G=0.016d; R=0.105d; ProgramInfl=0.026d
        InternetVol=@(-240,-170,-100,-60,-30,0,0,10,15,20)
        InternetPrice=@(-70,0,90,125,150,160,170,170,180,180)
        MobileVol=@(1100,900,800,650,550,450,380,320,275,250)
        MobilePrice=@(30,100,110,120,130,140,150,150,150,150)
        VideoVol=@(-400,-400,-400,-400,-400,-350,-350,-300,-300,-300)
        VideoPrice=@(-100,0,100,150,150,150,150,150,150,150)
        VoiceVol=@(-1450,-1350,-1250,-1150,-1000,-900,-800,-700,-650,-600)
        BusinessGrowth=@(120,160,200,220,220,210,200,190,180,180)
        SmallGrowth=@(-80,-30,40,75,100,130,140,150,150,150)
        MobileUnitCost=@(-25,0,50,75,100,110,125,125,125,125)
        Savings=@(650,1250,1650,1800,1800,1800,1800,1800,1800,1800)
        Transition=@(520,400,235,110,25,0,0,0,0,0)
        Defense=@(275,350,425,450,450,450,450,450,450,450)
        Capex=@(12700,11800,10700,10200,10050,10200,10400,10650,10900,11150)
        Refinancing=@(0.068d,0.068d,0.068d,0.068d,0.067d,0.066d,0.066d,0.066d,0.066d,0.066d)
        DebtCeiling=@(4.00d,3.85d,3.70d,3.60d,3.60d,3.60d,3.60d,3.60d,3.60d,3.60d)
    }
    C = @{
        Name='Access Commoditizes'; G=0.008d; R=0d; ProgramInfl=0.027d
        InternetVol=@(-310,-340,-350,-320,-280,-250,-175,-125,-75,-25)
        InternetPrice=@(-140,-160,-180,-120,-50,0,50,60,100,130)
        MobileVol=@(850,700,600,490,390,320,250,210,190,170)
        MobilePrice=@(-100,-60,0,25,45,65,80,100,100,100)
        VideoVol=@(-525,-600,-600,-575,-525,-500,-450,-400,-350,-300)
        VideoPrice=@(-150,-90,0,50,75,90,100,125,150,150)
        VoiceVol=@(-1500,-1400,-1300,-1200,-1100,-1000,-900,-800,-700,-600)
        BusinessGrowth=@(0,20,45,50,60,80,100,110,120,125)
        SmallGrowth=@(-180,-160,-120,-100,-75,-40,0,30,60,80)
        MobileUnitCost=@(50,75,110,130,145,155,160,160,160,160)
        Savings=@(550,1050,1450,1600,1650,1650,1650,1650,1650,1650)
        Transition=@(520,450,300,160,75,0,0,0,0,0)
        Defense=@(380,535,685,825,900,925,900,875,850,825)
        Capex=@(12800,12400,11900,11600,11300,11000,10800,10700,10800,11000)
        Refinancing=@(0.073d,0.075d,0.077d,0.078d,0.078d,0.077d,0.076d,0.075d,0.075d,0.075d)
        DebtCeiling=@(4.10d,4.15d,4.20d,4.25d,4.25d,4.25d,4.25d,4.25d,4.25d,4.25d)
    }
}
[decimal]$distressHistoricEV = 15400
[decimal]$distressHistoricEBITDA = 2493
[decimal]$distressEarningsHaircut = 0.25
[decimal]$distressCosts = 1200
$distressPeriod = 4
