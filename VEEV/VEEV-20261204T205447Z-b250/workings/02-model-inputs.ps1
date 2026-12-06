# USD millions, except rates, probabilities and millions of shares.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$r = $treasury + $erp
$g = [decimal]0.035
$shares = [decimal]167.650
$taxRate = [decimal]0.24
$operatingCashFloor = [decimal]200
$foreignCashReserve = [decimal]86
$cashSecuritiesOct = [decimal]7727.203
$debtOct = [decimal]0
$grossCurrentOperatingAssetsOct = [decimal]604.824
$tradeLiabilitiesOct = [decimal]142.402
$deferredRevenueOct = [decimal]951.929
$fixedOct = [decimal]81.637
$commissionsOct = [decimal]27.371
$goodwillOct = [decimal]492.991
$intangiblesOct = [decimal]51.270
$rouOct = [decimal]123.694
$leasesOct = [decimal]147.970
$otherAssetsOct = [decimal]54.107
$otherLiabilitiesOct = [decimal]36.043
$excludedNetDta = [decimal]246.045
$excludedIncomeTaxPayable = [decimal]1.926
$reportedEquity = [decimal]8128.872
$fiscal27Revenue = [decimal]3715.500
$nineMonthsRevenue = [decimal]2764.347
$nonGaapOpQ4 = [decimal]415
$q4Sbc = [decimal]130
$q4Amort = [decimal]4.4
$q4DA = [decimal]11
$q4Capex = [decimal]6
$q4Cfo = [decimal]1625 - [decimal]1584.235
$q4InterestAndOther = [decimal]75
$q4Days = [decimal]92
$elapsedQ4Days = [decimal]34
$reportedOperatingCapitalOct = $reportedEquity - $cashSecuritiesOct - $excludedNetDta + $excludedIncomeTaxPayable + $operatingCashFloor
$fundingShare = $debtOct / $reportedOperatingCapitalOct
$debtCoupon = $treasury

# Subscription pools: CRM seats, commercial content/accounts, commercial data usage,
# clinical operations deployments, clinical data/studies, regulatory and safety, quality.
# Splits within the two filed groups are judgment. No vendor seat counts are inferred.
$fy27Subscription = [decimal[]]@(850,294,270,570,230,360,523)
$fy28Volume = [decimal[]]@(0.080,0.115,0.160,0.172,0.215,0.145,0.195)
$fy28Yield = [decimal[]]@(0.020,0.022,0.025,0.025,0.021,0.022,0.024)
$fy27SubNine = [decimal[]]@(1047.093,1242.045)
$servicesNine = [decimal[]]@(178.822,296.387)
$services27 = [decimal]618.5
$services28ProjectGrowth = [decimal[]]@(0.110,0.145)
$services28Price = [decimal]0.024
$q4Revenue = $fiscal27Revenue - $nineMonthsRevenue
$q4HistoricalWeight = $q4Revenue / $fiscal27Revenue
$afterDateWeight = ($q4Days-$elapsedQ4Days)/$q4Days
$elapsedWeight = $elapsedQ4Days/$q4Days

# Product volume and yield phases. Each row applies from its stated year until next.
# The last phase fades total growth to 5.0%, 4.7%, 4.7% or 4.0% by the horizon.
# A volume and yield are multiplied to form product revenue growth.
# Services revenue moves with professional project counts and billing rates, with
# project count proxied by the corresponding subscription deployment growth.
$caseInputs = [ordered]@{
 A = @{
    Prob=[decimal]0.55; End=10; Fade=5; R=[decimal]0.16; Target5=[decimal]6500; Target10=[decimal]10000
    Volume=@(
      @(2, .045,.095,.155,.137,.173,.105,.179),
      @(5, .035,.075,.115,.121,.144,.085,.128),
      @(7, .027,.055,.090,.095,.108,.072,.096),
      @(9, .022,.043,.067,.070,.076,.052,.070),
      @(10,.020,.031,.038,.037,.039,.032,.039))
    Price=@(.018,.021,.023,.023,.022,.021,.022)
    ServiceVolumeFactor=@(.85,.69); ServicePrice=[decimal]0.020; AI=@(0,0,0,0,0,0,0,0,0,0)
    Costs=@(
      @(5,.099,.100,.735,.158,.096,.040,.121,.0085,.0108,-.126),
      @(7,.101,.100,.749,.160,.096,.040,.113,.0090,.0105,-.130),
      @(10,.108,.105,.760,.164,.100,.041,.111,.0100,.0102,-.132))
 }
 B = @{
    Prob=[decimal]0.20; End=10; Fade=5; R=[decimal]0.15; Target5=[decimal]5600; Target10=[decimal]8100
    Volume=@(
      @(2,-.085,.035,.117,.132,.166,.102,.174),
      @(4,-.075,.013,.085,.127,.145,.090,.150),
      @(6,-.022,.033,.068,.103,.121,.075,.094),
      @(8, .004,.035,.055,.074,.080,.058,.069),
      @(10,.004,.028,.042,.042,.045,.035,.045))
    Price=@(-.012,.010,.019,.021,.020,.020,.021)
    ServiceVolumeFactor=@(.72,.68); ServicePrice=[decimal]0.018; AI=@(0,0,0,0,0,0,0,0,0,0)
    Costs=@(
      @(5,.143,.108,.770,.175,.111,.047,.128,.0085,.0108,-.105),
      @(7,.135,.106,.758,.172,.107,.045,.120,.0090,.0105,-.111),
      @(10,.137,.108,.769,.172,.112,.046,.116,.0095,.0102,-.115))
 }
 C = @{
    Prob=[decimal]0.15; End=20; Fade=10; R=[decimal]0.18; Target5=[decimal]7700; Target10=[decimal]14200
    Volume=@(
      @(2, .052,.102,.160,.151,.187,.118,.190),
      @(5, .045,.083,.128,.133,.160,.102,.151),
      @(7, .040,.068,.109,.111,.131,.083,.116),
      @(10,.030,.058,.083,.087,.102,.067,.091),
      @(11,.026,.047,.068,.071,.083,.061,.080),
      @(14,.024,.040,.056,.061,.065,.055,.063),
      @(17,.020,.033,.044,.046,.047,.045,.047),
      @(20,.018,.026,.032,.029,.029,.027,.031))
    Price=@(.017,.021,.022,.022,.022,.021,.022)
    ServiceVolumeFactor=@(.88,.75); ServicePrice=[decimal]0.020
    AI=@(0,85,215,450,820,1110,1450,1830,2250,2750,3100,3440,3790,4140,4490,4820,5130,5410,5660,5920)
    Costs=@(
      @(5,.110,.104,.754,.184,.103,.043,.124,.0115,.0110,-.118),
      @(8,.106,.100,.748,.165,.095,.039,.113,.0130,.0114,-.117),
      @(10,.105,.099,.745,.158,.092,.038,.109,.0130,.0115,-.115),
      @(15,.111,.104,.759,.159,.094,.040,.109,.0135,.0122,-.114),
      @(20,.118,.112,.769,.164,.097,.041,.111,.0135,.0125,-.112))
 }
 D = @{
    Prob=[decimal]0.09; End=10; Fade=5; R=[decimal]0; Target5=[decimal]4600; Target10=[decimal]5000
    Volume=@(
      @(2,-.080,.024,.091,.092,.126,.087,.125),
      @(4,-.120,-.006,.050,.035,.048,.036,.071),
      @(6,-.075,-.029,.018,.023,.033,.022,.033),
      @(8,-.020,.005,.038,.033,.053,.030,.042),
      @(10,.010,.015,.045,.040,.055,.038,.051))
    Price=@(-.012,.003,.010,-.011,-.008,-.008,-.005)
    ServiceVolumeFactor=@(.70,.62); ServicePrice=[decimal]0.012; AI=@(0,0,0,0,0,0,0,0,0,0)
    Costs=@(
      @(5,.148,.142,.795,.189,.115,.046,.127,.0105,.0105,-.075),
      @(7,.160,.154,.811,.195,.120,.048,.125,.0110,.0107,-.063),
      @(10,.153,.148,.798,.180,.108,.044,.117,.0095,.0100,-.060))
 }
 E = @{ Prob=[decimal]0.01; End=5; CashAtEvent=[decimal]2500; AssetRecoveries=[decimal]600; Claims=[decimal]3300 }
}

# Opening cash-cost drivers: commercial and R&D/Q subscription delivery rates,
# service labor rate, R&D, sales and G&A percent of all revenue, SBC / revenue,
# capex / revenue, ordinary D&A / revenue, and trade NWC / revenue.
$openingCosts = [decimal[]]@(.115,.102,.724,.176,.104,.046,.140,.0070,.0104,-.103)
$aiDirectCost = [decimal]0.29
$commercialAIShare = [decimal]0.32
$commissionAssetRate = [decimal]0.0076
$fixedAnnualPurchasedAmort = [decimal]13
$legacyLeaseNet = $rouOct-$leasesOct
$openingOtherNet = $otherAssetsOct-$otherLiabilitiesOct
$earlyStateTaxBenefit = [decimal[]]@(6,5,5,5,5)
$dedicatedSalesTeamOverlay = [decimal[]]@(0,0.003,0.002,0.001)

# Pre-search ranges are evidence-bounded judgments. P10 multipliers affect the
# buildup progressively beginning in P2, then remain level.
$tests = [ordered]@{
    TerminalGrowth=@(.025,.042,'A-D','Lower long-run real demand with slow inflation pass-through / higher activity and sustained price realization')
    RDQDeployments=@(.78,1.22,'A-D','Large buyers stay on split suites and rollouts slip / broad multi-module rollout across sponsors, CROs and plants')
    SubscriptionDelivery=@(-.024,.036,'A-D','Low marginal cloud and data costs or supplier savings / persistent content, hosting and controlled-process cost')
    Engineering=@(-.032,.035,'A-D','Mature code reuse and lower support intensity / ongoing validated product breadth needs persistent engineering')
    SBC=@(-.027,.018,'A-D','Lower employee equity intensity at later scale / sustained talent cost and recurring grants')
    TerminalROIC=@(.12,.23,'A-C','Long-run incremental capital returns converge faster / switching friction and sales leverage preserve higher returns')
    CRMSeats=@(.70,1.20,'A-D','Rival selections represent large paid populations / strong retained production seats and seat expansion')
    ContentDataUsage=@(.77,1.25,'A-D','Products unbundle or data rights restrict usage / content and measurement expand across buyers')
    ServiceEffort=@(-.06,.07,'A-D','Certified partners and utilization gains / multi-system deployments remain labor-intensive')
    SellingOverhead=@(-.022,.024,'A-D','Shared account coverage and lean operations / competition and dedicated teams raise spending')
    Tax=@(.21,.27,'A-D','Recurring US credits and deductible development / lower credits or higher state and foreign burden')
    TradeNwc=@(-.07,.10,'A-D','More advance billing / shorter terms, longer collections and weaker cash float')
    GrossCapex=@(-.003,.008,'A-D','Hosted infrastructure keeps owned capital low / more software and operating assets must be owned')
    OrdinaryDA=@(-.002,.002,'A-D','Lower capital amortization / shorter economic lives and higher amortization')
    AIRevenue=@(.60,1.45,'C','Pilots fail to scale or usage monetization lags / multiyear deployed work expands')
    AIDelivery=@(.20,.43,'C','Routine work with low inference and review cost / significant manual review and expensive inference')
    CashFloor=@(125,350,'A-D','Reliable annual collections / higher seasonal liquidity requirement')
    RecentCash=@(-100,75,'A-D','Large buybacks or poorer collections / more option proceeds and stronger collections after Oct')
    InsolvencyClaims=@(3000,4700,'E','Lower enforceable claims and capital available / larger losses and legal priority claims')
}

