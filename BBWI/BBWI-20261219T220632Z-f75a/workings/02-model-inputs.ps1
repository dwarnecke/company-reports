# BBWI 2026-12-19. USD millions except dates, shares in millions, prices and ratios.
# Market inputs: Treasury nominal daily curve 2026-12-18, Damodaran adjusted-payout ERP 2026-12-01.
$valuationDate = [datetime]'2026-12-19'
$treasuryYield = [decimal]0.0498
$equityPremium = [decimal]0.0462
$rBase = $treasuryYield + $equityPremium
$valuationShares = [decimal]198.824759

# BBWI Q3 FY26 10-Q, balance sheet, Notes 2, 3 and 7 and Liquidity.
$book = @{
    Cash=318; AR=177; Inventory=1281; Prepaid=139; Easton=81; PPE=1103; ROU=996
    GoodwillTrade=793; DTA=108; OtherAsset=93; OtherEastonBook=35; AP=916; Accrued=601
    OpLease=1112; DTL=118; BookNotes=3367; OtherLiab=84; Equity=-1109; Minority=2
}
$notePrincipal = [decimal[]]@(444,232,844,284,802,575,201)
$noteCoupon = [decimal[]]@(.0525,.075,.06625,.0695,.06875,.0675,.076)
$noteMaturity = @(2,3,4,7,9,10,11)
$financeLeaseOpening = [decimal]25
$financeLeaseCurrent = [decimal]10
$financeLeaseRunoff = [decimal[]]@(7,7,6,5,0,0,0,0,0,0)
$financeLeaseRate = [decimal]0.06
$financingAccrual = [decimal]60
$foreignCash = [decimal]141
$domesticMinimum = [decimal]150
$eastNet = [decimal]73

# Board FY26 Q3 deck, pp. 26-27 and 38; Q3 10-Q year-to-date actuals.
$fy25Q4 = [decimal]2724
$q4ForecastGrowth = ([decimal]-0.0375)
$ytd = @{ Store=3363; Direct=827; Wholesale=40; Intl=239; CFO=251; Capex=155; DA=177 }
$q4Store = [decimal]1930
$q4Direct = [decimal]570
$q4Wholesale = [decimal]45
$q4COGS = [decimal]0.408
$q4Buying = [decimal]0.168
$q4Selling = [decimal]0.144
$q4Marketing = [decimal]0.039
$q4GA = [decimal]0.067
$q4ExtraCost = [decimal]10
$fy26CFO = [decimal]815
$fy26Capex = [decimal]215
$fy26DA = [decimal]235
$q4RevenueElapsed = [decimal]0.60
$q4CFOElapsed = [decimal]0.60
$q4CapexElapsed = [decimal]35
$q4DAElapsed = [decimal]35
# End-of-October to valuation-date seasonal balance movements. Domestic cash balance remains an estimate.
$cashBridge = @{ AR=185; Inventory=981; Prepaid=134; AP=756; Accrued=524; Dividend=.20; Buyback=20; LeasePayment=2 }
$storeBaseCount = [decimal]1945
$storeBasket = [decimal]30
$storeUnits = [decimal]3
$directBasket = [decimal]52
$directUnits = [decimal]4
$directConversion = [decimal]0.032
$wholesaleUnitPrice = [decimal]7.50
$intlBaseCount = [decimal]600
$intlRetailPerDoor = [decimal]1.45
$intlRoyaltyRate = [decimal]0.07
# Baseline tax rates are economic equivalents of current plus deferred tax; NOL uptake is embedded.
$taxBase = [decimal]0.255
$gBase = [decimal]0.025
$terminalRA = [decimal]0.13
$assetLienCapacityCap = [decimal]750
$letterOfCredit = [decimal]9
$creditCashBuffer = [decimal]75
$eligibility = [decimal]0.75
$inventoryNOLV = [decimal]0.55
$securedReceivableAdvance = [decimal]0.85
$securedInventoryAdvance = [decimal]0.90
$ablFee = [decimal]2.25
$financeRefiCost = [decimal]0.008
$caseCRecovery = @{
    ResYear=4; Cash=240; Receivables=110; Inventory=370; FixturesEtc=220; IP=390
    Easton=65; WindDown=90; TradeAndEmployee=450; LeaseUnsecured=140; FundedDebt=2900
}

# One input per material sensitivity. Range testing occurs before changes from the second research pass.
$initial = @{
    GrossCost=0; StoreDemand=0; FixedCost=1; Growth=.025; BorrowRate=0; CapitalCosts=1
    Marketing=0; DAndA=1; WorkingCapital=1; WholesaleAdoption=1; TerminalRA=.13
    Tax=.255; DistressGross=0; InterestTaxLimit=0; CashBridgeShare=.60; Easton=73; OtherEastonCash=0; CountOtherEaston=0; CycleDepth=1; LenderRoom=1; IntlAdoption=1
}
$finalOverride = @{ Marketing=[decimal]0.003; InterestTaxLimit=1; OtherEastonCash=28; CountOtherEaston=1 }

$cases = [ordered]@{
    A=@{
        Probability=[decimal]0.30; Name='Incremental Discovery'; Refi=[decimal]0.070; MaxLeverage=[decimal]2.85
        StoreCount= @(1970,1985,1990,2010,2040,2085,2120,2150,2175,2195)
        StoreTraffic=@(-.017,-.015,-.045,.090,.028,.030,.025,.018,.015,.010)
        StoreItems=  @(0,0,-.008,.005,.005,.004,.003,.003,.002,.001)
        StorePrice=  @(.010,.013,.008,.015,.017,.017,.016,.015,.015,.015)
        SiteTraffic= @(.035,.027,-.035,.082,.062,.055,.049,.043,.032,.028)
        Conversion=  @(.018,.013,-.008,.020,.017,.014,.011,.008,.005,.004)
        DirectItems= @(.002,.002,0,.004,.003,.003,.003,.002,.002,.001)
        DirectPrice= @(.015,.015,.010,.015,.017,.016,.015,.014,.014,.014)
        WholesaleUnits=@(.42,.35,.10,.24,.19,.16,.13,.11,.08,.06)
        IntlDoors= @(650,692,715,775,826,870,906,940,972,1000)
        IntlProductivity=@(.045,.038,-.038,.060,.048,.042,.038,.033,.029,.022)
        Openings=@(84,84,76,88,95,105,105,100,94,88)
        OwnedCost=@(.413,.410,.418,.406,.395,.392,.392,.393,.394,.395)
        OccBase=@(602,596,591,591,603,625,658,690,717,744)
        StorePayroll=@(652,647,645,659,681,710,741,770,799,831)
        OHBase=@(368,365,358,366,388,407,434,457,475,495)
        Brand=@(.048,.047,.048,.046,.046,.045,.045,.046,.046,.046)
        CloseCost=@(22,20,18,10,8,4,0,0,0,0)
        DA=@(.033,.033,.033,.033,.033,.0325,.032,.0315,.031,.0305)
        Tech=@(79,83,88,99,116,131,139,146,156,166)
        InventoryTilt=@(1,.99,1.03,.99,.97,.96,.95,.96,.97,.98)
        Paydown=@(0,0,0,0,0,0,0,0,0,0)
    }
    B=@{
        Probability=[decimal]0.45; Name='Core Stabilization'; Refi=[decimal]0.077; MaxLeverage=[decimal]3.05
        StoreCount= @(1960,1950,1915,1900,1900,1905,1910,1915,1920,1925)
        StoreTraffic=@(-.034,-.024,-.065,.036,-.007,.007,.004,.003,.003,.003)
        StoreItems=  @(-.003,-.003,-.008,.004,-.002,0,0,0,0,0)
        StorePrice=  @(.008,.010,.002,.012,.010,.016,.015,.015,.015,.015)
        SiteTraffic= @(.024,.004,-.040,.062,.029,.023,.022,.022,.021,.019)
        Conversion=  @(.006,.003,-.005,.006,.004,.005,.004,.004,.003,.003)
        DirectItems= @(0,0,-.004,.002,0,0,0,0,0,0)
        DirectPrice= @(.011,.012,.007,.012,.012,.012,.012,.012,.012,.012)
        WholesaleUnits=@(.32,.22,-.01,.16,.13,.10,.08,.067,.055,.046)
        IntlDoors= @(638,666,668,700,731,758,780,802,824,845)
        IntlProductivity=@(.020,.021,-.047,.040,.030,.030,.028,.025,.022,.020)
        Openings=@(72,66,54,62,66,70,69,67,65,63)
        OwnedCost=@(.419,.418,.426,.415,.408,.405,.404,.406,.406,.407)
        OccBase=@(597,600,596,601,611,622,634,650,664,679)
        StorePayroll=@(653,658,647,650,662,676,691,705,716,729)
        OHBase=@(346,345,332,334,342,352,362,372,382,392)
        Brand=@(.047,.046,.048,.045,.043,.042,.041,.041,.042,.042)
        CloseCost=@(21,19,22,15,9,4,2,0,0,0)
        DA=@(.033,.033,.033,.033,.0328,.0326,.0325,.0323,.032,.0318)
        Tech=@(77,76,70,75,81,88,95,101,109,116)
        InventoryTilt=@(1,1.005,1.055,1.01,1,.99,.99,.99,.995,1)
        Paydown=@(0,0,0,0,0,0,0,0,0,0)
    }
    C=@{
        Probability=[decimal]0.20; Name='Brand Substitution'; Refi=[decimal]0.090; MaxLeverage=[decimal]3.55
        StoreCount= @(1940,1880,1790,1700,1630,1570,1515,1470,1450,1440)
        StoreTraffic=@(-.053,-.059,-.080,.005,-.015,-.005,-.001,.002,.006,.011)
        StoreItems=  @(-.010,-.008,-.011,-.001,-.002,0,0,0,0,0)
        StorePrice=  @(.000,-.006,-.010,.010,.008,.014,.014,.015,.016,.016)
        SiteTraffic= @(.003,-.019,-.050,.020,.003,-.004,.003,.004,.006,.010)
        Conversion=  @(.000,-.004,-.011,.002,.000,.001,.002,.002,.003,.003)
        DirectItems= @(-.004,-.005,-.008,0,0,0,0,0,0,0)
        DirectPrice= @(.005,.005,.005,.008,.010,.010,.012,.012,.012,.012)
        WholesaleUnits=@(.24,.10,-.04,.10,.075,.055,.043,.035,.030,.028)
        IntlDoors= @(633,656,660,682,700,717,733,747,762,775)
        IntlProductivity=@(.010,.006,-.052,.030,.018,.017,.016,.014,.013,.012)
        Openings=@(60,46,33,35,35,34,34,35,38,40)
        OwnedCost=@(.425,.436,.448,.433,.423,.419,.417,.417,.416,.418)
        OccBase=@(584,582,570,540,513,503,492,495,496,502)
        StorePayroll=@(639,634,608,576,545,527,510,506,507,514)
        OHBase=@(355,335,309,296,283,273,268,270,277,285)
        Brand=@(.046,.046,.048,.044,.042,.042,.042,.041,.041,.041)
        CloseCost=@(27,38,49,43,29,17,12,8,4,3)
        DA=@(.033,.035,.036,.036,.035,.034,.033,.032,.031,.031)
        Tech=@(72,62,57,58,62,67,70,73,75,79)
        InventoryTilt=@(1.01,1.05,1.13,1.04,1.01,1,.99,.985,.99,1)
        Paydown=@(0,130,55,140,0,0,0,0,0,0)
    }
}

# Low/high endpoints are absolute scenario parameters. StoreDemand and GrossCost are percentage points.
$tests = [ordered]@{
    GrossCost=@(-.017,.021); StoreDemand=@(-.010,.012); FixedCost=@(.94,1.075)
    Growth=@(.0175,.0335); BorrowRate=@(-.009,.017); CapitalCosts=@(.84,1.20)
    Marketing=@(-.006,.008); DAndA=@(.90,1.11); WorkingCapital=@(.72,1.45)
    WholesaleAdoption=@(.38,1.43); TerminalRA=@(.096,.17)
    Tax=@(.239,.271); DistressGross=@(970,2600); CashBridgeShare=@(.39,.76); Easton=@(50,95); OtherEastonCash=@(15,35)
    CycleDepth=@(.70,1.36); LenderRoom=@(.80,1.15); IntlAdoption=@(.56,1.35)
}






