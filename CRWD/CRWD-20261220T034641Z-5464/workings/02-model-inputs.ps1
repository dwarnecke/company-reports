# Cash and financials are USD billions; share counts are millions.
$c = @{
    Date = [datetime]'2026-12-19'
    RiskFree = [decimal]0.0498; ERP = [decimal]0.0462
    G = 0.035; MoatR = 0.12
    TaxUS = 0.21; TaxOther = 0.03; TaxFloorCR = 0.011; TaxFloorZS = 0.016
    DomesticProfitShare = 0.72; FederalNOLCap = 0.80; StateNOLCap = 0.75
    CRNOL = 2.60; CRStateNOL = 0.4174; CRCredits = 0.227
    ZSNOL = 0.25; ZSStateNOL = 0.05
    Shares = 1063.225521; CombinedShares = 1264.31314185
    Cash = 5.366651; MinCash = 0.55; Restricted = 0.162814; ForeignReserve = 0.10
    StrategyInvestments = 0.068423; NCI = 0.040878; OptionProceeds = 0.0105894
    DreadCash = 0.0746; DreadOperatingAssets = 0.0772; Fiddler = 0.400
    PriorQuarterCashAfterCapex = 0.4744; Q4CashTimingFactor = 0.75
    QuarterDays = 92; PreDateQuarterDays = 49
    Q4Revenue = 1.6411; Q4Services = 0.082
    Fiscal27EndARR = 6.7142; Fiscal28ARRGrowth = 0.23
    ARRConversionCR = 0.97; ARRConversionZS = 0.96
    Fiscal28Services = 0.350; FY28Days = 365; FY28FirstDays = 322
    CRFace = 0.750; CRCoupon = 0.030; Refi = 0.060; CRRefiFractionP3 = (307/365)
    ZSFace = 1.725; ZSRefiFractionP2 = (157/366); ZSClosingARR = 4.700
    ZSCash = 3.891241; ZSOperatingCash = 0.350; ZSReserve = 0.030
    ZSInterestReceivable = 0.0297; ZSARRLatest = 3.882
    StandardClaim = 0.150; ClaimPeriod = 2; FailedDealCost = 0.12
    PeakFrom = 1; AISpendPerUnit = 130.0
}

# Latest filed balances before December roll-forward.
# Customer financing receivables are operating assets within OtherAssets.
$crFiled = @{
    Cash = $c.MinCash; AR = 1.064101
    OtherAssets = (0.571359 + 0.377991 - $c.Restricted)
    Commissions = 1.308377; PPE = 1.243559; Rights = 0.818744
    Goodwill = 2.232186; ROU = 0.069332
    DefRev = 5.099822; OtherLiab = (0.047091 + 0.203211 + 0.493040 + 0.254362 + 0.246624)
    Lease = 0.076969
}
$zsFiled = @{
    Cash = $c.ZSOperatingCash; AR = 0.624987
    OtherAssets = (0.162354 + 0.104006 - $c.ZSInterestReceivable)
    Commissions = 0.618554; PPE = 0.856108; Rights = 0.201751
    Goodwill = 1.217831; ROU = 0.130988
    DefRev = 2.682160; OtherLiab = (0.049160 + 0.191222 + 0.166270 + 0.075452)
    Lease = 0.153445
}
# Interim December operating changes, a disclosed Dreadnode acquisition and estimated November-December trading.
$preDateOperatingMoves = @{
    AR = 0.07; DefRev = 0.16; OtherAssets = 0.015; OtherLiab = 0.02
    Commissions = 0.035; PPE = 0.045; Rights = -0.010; Goodwill = $c.DreadOperatingAssets
}

# Years 2-10 inputs. Installed-book growth excludes realized price and new customer ARR.
# Case margin / working-capital adjustments below are incremental to the standard component curves.
$cases = @(
    @{
        Id='A'; Name='Contract Consolidation'; Probability=0.50; Close=$true; Years=20; R=$c.MoatR
        Goal5=21; Goal10=37; Gross=@(.974,.974,.974,.973,.972,.970,.970,.970,.970)
        Attach=@(.144,.133,.124,.113,.103,.092,.081,.072,.066); Price=@(.005,.005,.005,.005,.004,.004,.004,.004,.004)
        New=@(.088,.084,.081,.077,.072,.065,.058,.052,.046)
        ZSNet=@(1.106,1.093,1.084,1.076,1.069,1.060,1.050,1.042,1.036)
        ZSNew=@(.080,.076,.073,.067,.061,.056,.050,.046,.042)
        Cross=@(.09,.26,.49,.68,.78,.85,.91,.96,1.00); AI=@(0,0,0,0,0,0,0,0,0)
        FixedIntegration=@(.24,.17,.09,.03,0,0,0,0,0); Saving=@(.07,.18,.28,.33,.36,.39,.42,.45,.48)
        SalesDrag=0.000; CostDrag=0.000; CapDrag=0.000; BillDrag=0.000; SBCTerm=0.105
    },
    @{
        Id='B'; Name='Agent Security Budget'; Probability=0.15; Close=$true; Years=20; R=$c.MoatR
        Goal5=25; Goal10=48; Gross=@(.975,.975,.975,.975,.974,.973,.972,.971,.971)
        Attach=@(.144,.136,.126,.117,.106,.095,.084,.074,.066); Price=@(.006,.006,.006,.006,.005,.005,.004,.004,.004)
        New=@(.089,.085,.083,.079,.073,.066,.059,.052,.047)
        ZSNet=@(1.108,1.096,1.087,1.080,1.073,1.065,1.055,1.047,1.039)
        ZSNew=@(.082,.078,.074,.068,.063,.057,.052,.047,.043)
        Cross=@(.10,.28,.51,.72,.85,.95,1.01,1.07,1.13); AI=@(.75,3.5,9,18,25,33,41,48,55)
        FixedIntegration=@(.26,.19,.11,.05,0,0,0,0,0); Saving=@(.07,.18,.28,.33,.36,.39,.42,.45,.48)
        SalesDrag=0.002; CostDrag=0.000; CapDrag=0.004; BillDrag=0.000; SBCTerm=0.114
    },
    @{
        Id='C'; Name='Merger Abandoned'; Probability=0.15; Close=$false; Years=20; R=$c.MoatR
        Goal5=13.5; Goal10=23; Gross=@(.973,.972,.971,.970,.969,.969,.968,.968,.968)
        Attach=@(.139,.127,.116,.104,.093,.084,.075,.068,.063); Price=@(.004,.004,.004,.004,.004,.004,.004,.004,.004)
        New=@(.079,.076,.074,.071,.064,.057,.051,.046,.041)
        ZSNet=@(0,0,0,0,0,0,0,0,0); ZSNew=@(0,0,0,0,0,0,0,0,0)
        Cross=@(0,0,0,0,0,0,0,0,0); AI=@(0,0,0,0,0,0,0,0,0)
        FixedIntegration=@(0,0,0,0,0,0,0,0,0); Saving=@(0,0,0,0,0,0,0,0,0)
        SalesDrag=0.007; CostDrag=0.002; CapDrag=0.000; BillDrag=0.020; SBCTerm=0.110
    },
    @{
        Id='D'; Name='Suite Displacement'; Probability=0.15; Close=$true; Years=10; R=0
        Goal5=15; Goal10=22; Gross=@(.958,.951,.948,.947,.945,.947,.947,.949,.950)
        Attach=@(.095,.082,.071,.074,.075,.074,.074,.072,.071); Price=@(-.015,-.018,-.020,-.018,-.015,-.013,-.012,-.011,-.010)
        New=@(.074,.069,.067,.066,.064,.060,.055,.048,.039)
        ZSNet=@(1.085,1.068,1.053,1.045,1.040,1.036,1.028,1.022,1.017)
        ZSNew=@(.076,.070,.065,.064,.060,.057,.049,.040,.032)
        Cross=@(.04,.12,.19,.24,.27,.28,.29,.30,.31); AI=@(0,0,0,0,0,0,0,0,0)
        FixedIntegration=@(.25,.20,.10,.05,0,0,0,0,0); Saving=@(.04,.11,.16,.20,.22,.23,.24,.25,.26)
        SalesDrag=0.025; CostDrag=0.018; CapDrag=-0.006; BillDrag=0.120; SBCTerm=0.124
    },
    @{
        Id='E'; Name='Reliability Rupture'; Probability=0.04; Close=$true; Years=10; R=0
        Goal5=11; Goal10=17; Gross=@(.86,.81,.89,.95,.968,.971,.972,.970,.969)
        Attach=@(.075,.045,.056,.070,.083,.080,.074,.065,.055); Price=@(-.06,-.075,-.035,-.010,.003,.004,.004,.003,.003)
        New=@(.048,.030,.048,.070,.075,.062,.053,.031,.022)
        ZSNet=@(1.026,.966,.960,.985,1.025,1.037,1.033,1.023,1.010)
        ZSNew=@(.060,.042,.050,.061,.065,.059,.051,.035,.026)
        Cross=@(.025,.02,.04,.08,.12,.16,.18,.19,.20); AI=@(0,0,0,0,0,0,0,0,0)
        FixedIntegration=@(.27,.22,.12,.07,.03,0,0,0,0); Saving=@(.02,.05,.11,.15,.17,.19,.21,.22,.23)
        SalesDrag=0.018; CostDrag=0.016; CapDrag=-0.005; BillDrag=0.160; SBCTerm=0.129
    }
)

# Component ratios: keys at periods 1, 5, 10, 15 and 20. Ratios before SBC, D&A and commission amortization.
$crCost = @{
    Hosting=@(.151,.143,.132,.129,.138); Service=@(.72,.70,.68,.68,.69)
    Sales=@(.218,.189,.170,.160,.169); Research=@(.181,.163,.151,.149,.151)
    Admin=@(.059,.049,.042,.040,.043)
    Capex=@(.098,.092,.083,.080,.080); Technology=@(.031,.040,.044,.042,.042)
    Fee=@(.111,.098,.087,.082,.082); FeeDecay=@(.299,.275,.257,.253,.253)
    Dep=@(.241,.227,.211,.205,.205); Amort=@(.135,.146,.156,.158,.158)
    AR=@(.190,.190,.188,.187,.187); OtherAssets=@(.127,.126,.125,.125,.125)
    Deferred=@(.825,.831,.810,.800,.800); OtherLiab=@(.185,.181,.173,.171,.171)
    MinCash=@(.078,.076,.074,.073,.073); Lease=.012
}
$zsCost = @{
    Hosting=@(.153,.147,.138,.131,.139); Sales=@(.278,.219,.185,.171,.177)
    Research=@(.145,.144,.144,.145,.148); Admin=@(.058,.049,.045,.040,.042)
    Capex=@(.112,.105,.094,.087,.087); Technology=@(.026,.037,.047,.045,.045)
    Fee=@(.097,.090,.084,.080,.080); FeeDecay=@(.335,.310,.292,.285,.285)
    Dep=@(.224,.216,.208,.204,.204); Amort=@(.180,.165,.160,.158,.158)
    AR=@(.169,.169,.167,.165,.165); OtherAssets=@(.061,.061,.060,.060,.060)
    Deferred=@(.699,.702,.700,.696,.696); OtherLiab=@(.129,.127,.123,.122,.122)
    MinCash=@(.080,.079,.077,.076,.076); Lease=.037
}
$cashStress = @{ LiquidCash=.350; ARRecovery=.55; PPERecovery=.28; ProductIPGoodwillRecovery=.24
    OtherRecovery=.08; CustomerRefundShare=.22; OtherLiabilityRecovery=.85
    LargeClaims=1.25; UndeliveredContractClaims=.45; EstateCost=.25; Year=3; Probability=.01
}
