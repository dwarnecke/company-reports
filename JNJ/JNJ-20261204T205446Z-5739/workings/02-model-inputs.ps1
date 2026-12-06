# Johnson & Johnson operating assumptions for 2026-12-04. Money USD billion.
# Product orders are also used for the Q3 2026 actual quarterly weights below.
$valuation = [datetime]'2026-12-04'
$quarterEnd = [datetime]'2026-09-27'
$fiscalEnd26 = [datetime]'2027-01-03'
$fiscalEnd27 = [datetime]'2028-01-02'
$spinDate = [datetime]'2027-07-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]2.446310266
$repatriationCost = [decimal]0.600
$baseG = [decimal]0.0275
$balance = @{
    Cash=16.910; Securities=.318; MinCash=3.276; Debt=44.651; Equity=81.529;
    AR=18.987; Inventory=15.377; Prepaid=4.759; AP=9.317; Accrual=12.255;
    Rebate=18.936; Comp=4.121; PPE=24.104; Intangible=46.652; Goodwill=48.474;
    Talc=9.000; CurrentTalc=4.500; Opioids=.900; Common=2.407310266; Dividend=1.34;
    Q3Buybacks=1.709; Q4PriorRevenue=24.564; Q4PriorCFO=7.309; Q4PriorPPE=1.837
}
$fy26Sales = [decimal]101.200
$fy26YTD = [decimal]74.771
$q4Pharma = [decimal]17.150
$q4Ortho = [decimal]2.400
$spinDebt = [decimal]4.000
$spinBooks = @{ PPE=3.300; Intangible=2.500; Goodwill=5.500; WC=.700 }
$spinCharge = @(0.65,0.25,0,0,0,0,0,0,0,0)
$baseLegal = @(3.95,1.8,1.5,1.05,.75,.55,.35,.25,.20,.15)
$severeLegal = @(2.50,4.00,4.50,4.00,3.50,2.75,2.00,1.25,.75,.50)
$initialDealExtras = @(5.50,0,0,0,0,0,0,0,0,0)
# Debt rates: opening book has existing coupons; fade into marginal refinancing.
$debtCost = @(0.025,.028,.031,.034,.037,.040,.042,.044,.046,.048)
$orthoDebtCost = [decimal]0.055
$policy = @{
    TerminalGrowth = @{ Value=.0275; Low=.020; High=.035 }
    PharmaFactoryCost = @{ Value=.296; Low=.275; High=.335 }
    NewCohortScale = @{ Value=1.00; Low=.65; High=1.25 }
    ExternalRightsRate = @{ Value=.039; Low=.017; High=.052 }
    NormalTax = @{ Value=.190; Low=.170; High=.225 }
    DarzalexRetention = @{ Value=1; Low=.60; High=1.40 }
    DeviceFieldCost = @{ Value=.314; Low=.295; High=.338 }
    CapexScale = @{ Value=1; Low=.88; High=1.16 }
    OralAndOncExpansion = @{ Value=1; Low=.68; High=1.30 }
    SevereLegalScale = @{ Value=1; Low=.63; High=1.65 }
    EPRetention = @{ Value=1; Low=.72; High=1.13 }
    FewerLaunchesRetention = @{ Value=.37; Low=.15; High=.60 }
    PayerPenalty = @{ Value=1; Low=.62; High=1.35 }
    BaseLegalScale = @{ Value=1; Low=.86; High=1.31 }
    MatureGrossDAndA = @{ Value=.057; Low=.049; High=.070 }
    WCRatio = @{ Value=.000; Low=-.025; High=.025 }
    MatureFundingCost = @{ Value=.048; Low=.041; High=.057 }
    OperatingCash = @{ Value=3.276; Low=2.6; High=5.0 }
    OrthoOperatingMargin = @{ Value=.193; Low=.155; High=.220 }
    OpeningCashBridge = @{ Value=1; Low=.35; High=1.60 }
}
# Volume first, net price second, P1 ... P10. Sequential indices from FY26 or latest period.
# Parallel product labels keep separate treatment courses, refill equivalents and procedure units.
$lines = @(
    @{ ID='Dara'; Group='Pharma'; YTD=12.410; Q3=4.239; Volume=@(.13,.11,.08,-.02,-.10,-.07,-.05,-.04,-.02,-.01); Price=@(-.013,-.016,-.05,-.11,-.08,-.06,-.05,-.04,-.035,-.03) }
    @{ ID='Stelara'; Group='Pharma'; YTD=2.112; Q3=.716; Volume=@(-.34,-.23,-.17,-.14,-.10,-.075,-.05,-.04,-.03,-.03); Price=@(-.10,-.08,-.07,-.06,-.05,-.04,-.025,-.02,-.02,-.02) }
    @{ ID='Tremfya'; Group='Pharma'; YTD=6.050; Q3=2.396; Volume=@(.25,.19,.15,.12,.08,.02,-.035,-.03,-.025,-.010); Price=@(-.035,-.035,-.035,-.035,-.09,-.10,-.07,-.04,-.025,-.02) }
    @{ ID='OtherOncology'; Group='Pharma'; YTD=9.571; Q3=3.363; Volume=@(.16,.14,.13,.12,.115,.10,.09,.08,.07,.061); Price=@(-.012,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01) }
    @{ ID='OtherImmuno'; Group='Pharma'; YTD=3.283; Q3=1.109; Volume=@(.04,.06,.06,.065,.06,.06,.055,.05,.045,.04); Price=@(-.065,-.05,-.045,-.04,-.035,-.03,-.03,-.025,-.025,-.02) }
    @{ ID='Neuro'; Group='Pharma'; YTD=6.887; Q3=2.375; Volume=@(.14,.12,.11,.105,.10,.09,.08,.07,.06,.055); Price=@(-.021,-.02,-.02,-.02,-.02,-.02,-.02,-.02,-.02,-.02) }
    @{ ID='OtherPharma'; Group='Pharma'; YTD=8.254; Q3=2.559; Volume=@(-.025,.015,.025,.03,.04,.04,.04,.04,.04,.04); Price=@(-.025,-.015,-.015,-.01,-.01,-.01,-.01,-.01,-.01,-.01) }
    @{ ID='EP'; Group='Device'; YTD=4.509; Q3=1.487; Volume=@(.10,.105,.10,.094,.083,.073,.065,.055,.05,.045); Price=@(-.023,-.023,-.022,-.022,-.020,-.020,-.019,-.018,-.016,-.015) }
    @{ ID='CV'; Group='Device'; YTD=2.579; Q3=.820; Volume=@(.14,.13,.12,.108,.10,.09,.08,.07,.06,.05); Price=@(-.018,-.018,-.018,-.017,-.016,-.016,-.015,-.015,-.013,-.013) }
    @{ ID='Surgery'; Group='Device'; YTD=7.692; Q3=2.528; Volume=@(.045,.055,.061,.065,.062,.060,.056,.054,.05,.046); Price=@(-.012,-.011,-.010,-.010,-.010,-.010,-.010,-.010,-.01,-.01) }
    @{ ID='Vision'; Group='Device'; YTD=4.277; Q3=1.461; Volume=@(.065,.06,.06,.057,.055,.052,.05,.048,.045,.04); Price=@(-.011,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01) }
    @{ ID='Ortho'; Group='Ortho'; YTD=7.146; Q3=2.345; Volume=@(.046,.045,.045,.045,.044,.042,.04,.037,.035,.035); Price=@(-.015,-.015,-.015,-.015,-.014,-.014,-.013,-.012,-.011,-.010) }
)
# Millions of patient-year equivalents × US dollars thousand per equivalent = USD billion.
$renewPatients = @(0,.025,.061,.106,.162,.218,.281,.341,.393,.438)
$renewPrice = [decimal]40.0
$expandPatients = @(0,.012,.050,.105,.181,.245,.303,.353,.396,.433)
$expandNetPrice = [decimal]48.0
$renewPriceFade = @(.00,.00,.00,.00,.00,.00,-.01,-.02,-.03,-.04)
$utilizationShock = @(1,1,1,.96,1.012,1,1,1,1,1)
$launchRamp = @(0,.08,.20,.37,.53,.67,.79,.89,.95,1)
$legacyLoss = @(0,0,.08,.34,.60,.79,.90,.95,1,1)
$cost = @{
    PharmaCOGS=@(.271,.272,.272,.277,.282,.287,.293,.297,.300,.303)
    PharmaSGA=@(.188,.187,.186,.185,.184,.182,.181,.180,.180,.180)
    PharmaRD=@(.182,.181,.182,.183,.184,.185,.185,.185,.185,.185)
    DeviceCOGS=@(.423,.421,.418,.416,.414,.412,.411,.411,.412,.412)
    DeviceSGA=@(.335,.334,.332,.328,.324,.320,.316,.314,.314,.314)
    DeviceRD=@(.093,.094,.095,.096,.097,.098,.098,.098,.098,.098)
    OrthoCOGS=@(.435,.434,.433,.432,.431,.430,.430,.430,.430,.430)
    OrthoRD=@(.075,.076,.077,.077,.078,.078,.078,.078,.078,.078)
    CoreCorporate=@(.012,.012,.0115,.011,.0105,.010,.010,.010,.010,.010)
    PharmaCapex=@(.043,.046,.048,.048,.047,.047,.047,.047,.047,.047)
    DeviceCapex=@(.081,.082,.081,.080,.079,.078,.077,.076,.076,.076)
    OrthoCapex=@(.054,.055,.055,.054,.053,.052,.051,.050,.049,.048)
    PropertyDA=@(.030,.0305,.031,.032,.0325,.033,.034,.035,.035,.035)
    IntangibleDA=@(.043,.036,.033,.032,.031,.029,.027,.025,.023,.022)
    MinCashRatio=@(.032,.032,.032,.032,.032,.032,.032,.032,.032,.032)
}
$cases = @(
    @{ ID='A'; Name='Portfolio Renewal'; P=.30; Anchor5=117; Anchor10=151; MarginPh=0; MarginDev=0 }
    @{ ID='B'; Name='Indication Expansion'; P=.20; Anchor5=130; Anchor10=173; MarginPh=.016; MarginDev=0 }
    @{ ID='C'; Name='Replacement Failure'; P=.10; Anchor5=106; Anchor10=125; MarginPh=-.031; MarginDev=0 }
    @{ ID='D'; Name='Payer Reset'; P=.10; Anchor5=110; Anchor10=133; MarginPh=-.041; MarginDev=0 }
    @{ ID='E'; Name='Workflow Displacement'; P=.10; Anchor5=113; Anchor10=140; MarginPh=0; MarginDev=-.050 }
    @{ ID='F'; Name='Talc Breakdown'; P=.09; Anchor5=115; Anchor10=146; MarginPh=-.009; MarginDev=-.009 }
    @{ ID='G'; Name='Orthopaedics Retained'; P=.05; Anchor5=128; Anchor10=164; MarginPh=0; MarginDev=0 }
    @{ ID='H'; Name='Parent Restructuring'; P=.01; ParentDistressedEV=38; DefaultExtraSenior=22 }
    @{ ID='I'; Name='Accelerated Copy Entry'; P=.05; Anchor5=109; Anchor10=138; MarginPh=-.024; MarginDev=0 }
)





