$ErrorActionPreference = 'Stop'

# All financial amounts and common shares in millions. Rates below are fractions.
# Treasury Daily Treasury Par Yield Curve Rates, Dec 18 2026; NYU Stern ERP, Dec 1.
$riskFree = 0.0498
$premium = 0.0462
$g = 0.0275
$shares = 168.548545
$baseTax = 0.25
$excessReturn = 0.13
$valuationDate = [datetime]'2026-12-21'
$forecastYears = 10
$researchMargins = @(0.1507,0.0561)
$historyPretax = @(95.440,142.636,280.627,75.996)
$historyTaxProvision = @(27.632,43.447,-112.810,15.806)
$historyCashTaxes = @(11.664,82.317,21.630,22.609)

# PEGA FY2025 10-K, Q3 2026 10-Q, FY25 and Q3 releases; forecasts are judgments.
$nineMonth = @(637.890, 222.498, 232.458, 151.202)
$quarter3 = @(218.925, 72.653, 55.578, 46.203)
$priorQ4 = @(193.487, 79.305, 178.215, 53.310)
$q4 = @(235.0, 70.0, 150.0, 47.0)
$q4GrossMargins = @(.780,.920,.995,-.060)
$q4OperatingCosts = @{ Sales=164.0; Research=82.0; General=36.0; Sbc=36.0 }
$q4Other2026 = @{ Legal=10.0; Restructuring=3.0; NetInterestIncome=2.0; NineMonthNetIncome=60.190; NineMonthDilutedShares=173.064 }
$startingAcv = @(1040.0, 253.0, 417.0)
$stub2026 = @((10/92), (10/92), 0.18, (10/92))
$laterStub = @(0.030, 0.030, 0.075, 0.030)
$bridge = @{
    MarketableAndCash=309.711; Domestic=101.700; CfoBeforeAccruedSettlement=155.0
    AccruedSettlementPaid=16.0; Capex=5.4; Buybacks=54.0; Dividend=4.906
    DomesticShareOfOperatingCash=0.60; MinimumCash=90.0; Venture=21.313; VentureRealization=0.75
    Debt=0.0; LatestEquity=549.061; FY26FullQuarterReportedCfo=155.0; FY26FullQuarterCapex=6.0
}
$opening = @{
    Cash=90.0; Billed=225.0; Unbilled=246.0; Contract=58.0; OtherAssets=113.0
    Deferred=500.0; OtherLiabilities=268.0; LeaseAsset=54.0; LeaseLiability=69.0
    Commission=91.0; Fixed=56.0; Goodwill=81.270; GrowthAssets=0.0; Debt=0.0; Settlement=0.0
}
$baseWc = @{
    Cash=0.0515; Billed=0.130; Contract=0.033; OtherAssets=0.064
    OtherLiabilities=0.153; LeaseAsset=0.030; LeaseLiability=0.038; Commission=0.058
}
# Portion of incremental run-rate investment built before the explicit horizon ends.
$growthSpendPhase = @(0,0,0,0,0,0,0.20,0.45,0.75,1.00)
$agreementInterest = 0.058
$fundedSettlementAccrued = 475.0
$fundedSettlementPaid = @(0,300,50,50,50,25,0,0,0,0)
$defaultCase = @{
    SalePeriod=2; Sales=1650.0; SaleMultiple=1.0; EstateCash=175.0
    Secured=90.0; Administration=85.0; OtherPriority=30.0; Appian=2180.0
    OtherUnsecured=35.0; Receivables=400.0; ReceivableRecovery=0.75
    Fixed=60.0; FixedRecovery=0.40; IP=140.0; VentureRecovery=10.0; OperatingEstateClaims=320.0
}

# Inputs are chronological FY2027-36. Cloud volume is existing expansion net of churn.
# New production ACV is a fraction of opening Cloud ACV; migration is neutral per
# dollar of removed license/support ACV. License and maintenance retention are
# net of organic expansion/adds and before migrations. Timing is revenue/avg ACV.
$commonPrice = @(0.010,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)
$commonLicensePrice = @(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
$smallLegal = @(34,38,6,0,0,0,0,0,0,0)
$taxRelief = @(7,7,6,5,4,2,0,0,0,0)
$config = [ordered]@{
    C = @{
        Name='Cloud Conversion'; Probability=0.50; Target5=2450; Target10=3300; R=$excessReturn
        Existing=@(.038,.050,.048,.043,.037,.031,.027,.021,.015,.012)
        New=@(.055,.059,.053,.049,.046,.043,.037,.030,.022,.016)
        Price=$commonPrice; LicensePrice=$commonLicensePrice
        Migration=@(.09,.09,.09,.08,.08,.07,.07,.06,.05,.04)
        LicenseBase=@(1.02,1.02,1.015,1.015,1.01,1.01,1.00,1.00,1.00,1.00)
        MaintBase=@(.99,.985,.98,.98,.98,.98,.98,.98,.98,.98)
        Delivery=@(.963,.965,.970,.973,.977,.980,.983,.985,.988,.990)
        Timing=@(1.015,1.02,1.01,1.00,.99,.99,.98,.98,.98,.98)
        ServiceGrowth=@(-.035,-.025,-.02,-.01,0,.015,.02,.02,.02,.02)
        CloudGM=@(.767,.782,.792,.800,.807,.814,.818,.822,.817,.813)
        MaintGM=@(.922,.922,.920,.917,.914,.910,.907,.903,.900,.898)
        ServiceGM=@(-.065,-.040,-.020,-.010,0,.005,.010,.010,.005,0)
        Sales=@(.377,.361,.351,.343,.337,.331,.327,.323,.325,.329)
        RD=@(.192,.191,.188,.185,.181,.179,.176,.174,.175,.176)
        GA=@(.091,.088,.086,.085,.084,.083,.082,.082,.082,.083)
        Sbc=@(.083,.080,.077,.074,.071,.069,.067,.066,.066,.066)
        Capex=@(.012,.011,.0105,.010,.010,.010,.010,.010,.010,.010)
        DA=@(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)
        Unbilled=.60; Deferred=@(.438,.438,.438,.437,.435,.433,.43,.428,.425,.425)
        Relief=$taxRelief; Legal=$smallLegal; Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Modernization Breakout'; Probability=0.20; Target5=3150; Target10=5300; R=$excessReturn
        Existing=@(.042,.072,.068,.064,.058,.051,.045,.035,.016,.009)
        New=@(.067,.141,.139,.120,.105,.097,.088,.070,.024,.012)
        Price=@(.010,.018,.018,.018,.018,.017,.017,.017,.014,.014); LicensePrice=$commonLicensePrice
        Migration=@(.10,.105,.105,.10,.095,.09,.08,.07,.06,.05)
        LicenseBase=@(1.025,1.03,1.03,1.02,1.02,1.015,1.01,1.00,1.00,1.00)
        MaintBase=@(.99,.985,.98,.98,.98,.98,.98,.98,.98,.98)
        Delivery=@(.962,.966,.971,.977,.981,.985,.988,.990,.992,.992)
        Timing=@(1.02,1.02,1.02,1.015,1.01,1.00,.99,.99,.99,.99)
        ServiceGrowth=@(-.01,.05,.07,.07,.065,.055,.045,.035,.030,.025)
        CloudGM=@(.761,.768,.779,.791,.804,.814,.821,.826,.827,.824)
        MaintGM=@(.922,.920,.917,.913,.911,.907,.904,.901,.899,.898)
        ServiceGM=@(-.065,-.050,-.025,-.010,.005,.010,.020,.020,.015,.010)
        Sales=@(.383,.374,.365,.351,.340,.330,.322,.316,.314,.316)
        RD=@(.195,.204,.198,.192,.185,.180,.176,.173,.172,.173)
        GA=@(.093,.090,.088,.086,.085,.084,.083,.082,.081,.082)
        Sbc=@(.084,.084,.081,.079,.076,.074,.071,.070,.070,.070)
        Capex=@(.014,.014,.014,.013,.012,.011,.0105,.0105,.0105,.0105)
        DA=@(.008,.008,.0085,.009,.009,.009,.009,.009,.009,.009)
        Unbilled=.58; Deferred=@(.439,.442,.444,.444,.442,.440,.436,.433,.430,.430)
        Relief=@(8,8,6,5,3,1,0,0,0,0); Legal=$smallLegal; Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    E = @{
        Name='Switching Barriers Erode'; Probability=0.15; Target5=1450; Target10=1400; R=$null
        Existing=@(.027,-.033,-.064,-.080,-.075,-.045,-.033,-.020,-.012,-.006)
        New=@(.042,.036,.031,.026,.027,.028,.028,.027,.026,.027)
        Price=@(.000,-.015,-.025,-.025,-.020,-.015,-.010,-.005,.002,.009)
        LicensePrice=@(-.01,-.02,-.025,-.025,-.02,-.015,-.01,-.005,0,.01)
        Migration=@(.075,.070,.064,.058,.052,.046,.044,.040,.033,.030)
        LicenseBase=@(.980,.940,.900,.900,.920,.935,.950,.963,.975,.984)
        MaintBase=@(.975,.960,.943,.940,.948,.954,.960,.966,.973,.985)
        Delivery=@(.960,.964,.967,.973,.976,.978,.983,.986,.987,.987)
        Timing=@(1.00,.99,.98,.98,.98,.98,.98,.98,.98,.98)
        ServiceGrowth=@(-.075,-.080,-.080,-.060,-.045,-.02,-.01,0,.015,.02)
        CloudGM=@(.760,.754,.748,.741,.739,.741,.744,.749,.748,.746)
        MaintGM=@(.918,.910,.901,.890,.880,.878,.878,.880,.880,.879)
        ServiceGM=@(-.08,-.09,-.07,-.045,-.025,0,.005,.005,0,0)
        Sales=@(.390,.382,.370,.356,.345,.335,.326,.320,.321,.322)
        RD=@(.196,.189,.182,.174,.167,.162,.158,.156,.157,.158)
        GA=@(.099,.100,.099,.094,.091,.088,.083,.080,.081,.082)
        Sbc=@(.083,.081,.078,.074,.070,.066,.063,.062,.062,.062)
        Capex=@(.010,.010,.009,.0085,.008,.008,.008,.008,.008,.008)
        DA=@(.008,.008,.0075,.0075,.0075,.0075,.0075,.0075,.0075,.0075)
        Unbilled=.55; Deferred=@(.420,.407,.396,.385,.378,.373,.368,.365,.360,.360)
        Relief=@(5,5,4,4,3,3,2,1,0,0)
        Legal=@(49,48,13,6,0,0,0,0,0,0); Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    A = @{
        Name='Funded Legal Loss'; Probability=0.10; Target5=2150; Target10=2900; R=$excessReturn
        Existing=@(.033,.028,.027,.037,.040,.035,.030,.025,.016,.012)
        New=@(.046,.023,.025,.039,.044,.040,.036,.029,.019,.017)
        Price=@(.008,.006,.010,.012,.014,.015,.015,.015,.015,.015)
        LicensePrice=@(-.005,0,.005,.006,.008,.01,.01,.01,.01,.01)
        Migration=@(.085,.075,.075,.075,.074,.07,.065,.06,.052,.046)
        LicenseBase=@(1.005,.975,.980,.995,1.005,1.01,1.01,1.01,1.01,1.01)
        MaintBase=@(.985,.978,.978,.981,.984,.984,.984,.984,.985,.988)
        Delivery=@(.962,.963,.966,.971,.976,.979,.981,.985,.987,.989)
        Timing=@(1.007,.985,.985,.990,.995,1.00,1.00,.99,.99,.99)
        ServiceGrowth=@(-.04,-.065,-.04,-.02,0,.01,.02,.025,.025,.025)
        CloudGM=@(.765,.763,.773,.782,.793,.804,.812,.816,.811,.808)
        MaintGM=@(.920,.915,.911,.907,.904,.901,.900,.899,.899,.899)
        ServiceGM=@(-.075,-.080,-.056,-.037,-.02,-.012,0,.005,0,0)
        Sales=@(.382,.376,.369,.359,.349,.341,.336,.331,.332,.334)
        RD=@(.194,.187,.185,.182,.180,.179,.178,.177,.177,.178)
        GA=@(.095,.097,.093,.091,.089,.087,.086,.085,.085,.086)
        Sbc=@(.083,.080,.077,.074,.071,.069,.067,.066,.066,.066)
        Capex=@(.011,.010,.009,.009,.009,.009,.010,.010,.010,.010)
        DA=@(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)
        Unbilled=.60; Deferred=@(.433,.427,.422,.420,.420,.420,.422,.423,.424,.425)
        Relief=@(6,6,5,5,4,3,0,0,0,0)
        Legal=@(50,310,50,50,50,25,0,0,0,0); Financing=@(0,150,-35,-45,-70,0,0,0,0,0)
        SettlementPaid=$fundedSettlementPaid; SettlementExpense=@(0,$fundedSettlementAccrued,0,0,0,0,0,0,0,0)
    }
}

