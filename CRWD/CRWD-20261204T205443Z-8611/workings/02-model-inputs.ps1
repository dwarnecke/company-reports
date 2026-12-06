# Amounts are USD billions and shares are billions. Rates are decimals.
$C = @{
    Treasury = [decimal]0.0508
    ERP = [decimal]0.0462
    Shares = [decimal]1.056955521
    LegacyOwnership = [decimal]0.841
    FiledCash = [decimal]5.366651
    CRStrategic = [decimal]0.068423
    NCI = [decimal]0.040878
    CRDebt = [decimal]0.750
    CRBookDebt = [decimal]0.746588
    CREquity = [decimal]5.953016
    StartMinCash = [decimal]0.450
    ReservedForeignCash = [decimal]0.100
    DreadCash = [decimal]0.0746
    DreadAwards = [decimal]0.0026
    PreDateOrdinaryCash = [decimal]0.036
    FiddlerCash = [decimal]0.400
    ZLiquid = [decimal]3.891241
    ZStartMinCash = [decimal]0.300
    ZReservedCash = [decimal]0.075
    ZDebt = [decimal]1.725
    ZSwapNotional = [decimal]0.750
    ZSwapRate = [decimal]0.050
    TaxFloorOnSales = [decimal]0.008
    USShare = [decimal]0.65
    StatFederal = [decimal]0.21
    NOLLimit = [decimal]0.80
    CreditAnnualLimit = [decimal]0.025
    LegacyCoupon = [decimal]0.030
    Q4Rev = [decimal]1.6411
    Q4Services = [decimal]0.0811
    FY27EndARR = [decimal]6.7142
    FY28NetAdds = @(.32,.39,.48,.56)
    FY28Services = @(.085,.090,.095,.100)
    RevenueARRFactor = [decimal]0.970
    ServiceGrowthLong = [decimal]0.040
    ServiceCost = [decimal]0.82
    QuarterRemainder = ([decimal]58 / 92)
    QuarterOpening = ([decimal]34 / 92)
    TargetStub = ([decimal]34 / 365)
    FalconARRLatest = [decimal]6.260640
    ServiceHourlyRate = [decimal]0.000000250
    TargetArrAtQuarter = [decimal]3.882
    TargetYearEndFY27ARR = [decimal]4.45
    TargetNextQAdds = @(.15,.12)
    TargetFiscal27Rev = [decimal]3.98
    CRPrecloseSpendFraction = ([decimal]331 / 365)
    CloseDateText = '2027-10-31'
}
$Inputs = @{
    G=[decimal]0.030
    LegacyAdds=[decimal]1.00
    LegacyRetention=[decimal]0
    SalesEfficiency=[decimal]0.010
    MatureSBC=[decimal]0.095
    IntegrationAttach=[decimal]1
    TargetAdds=[decimal]1
    GmDelta=[decimal]0
    RDDelta=[decimal]0
    CapexDelta=[decimal]0
    WCDeferredDelta=[decimal]0
    BoltOnDelta=[decimal]0
    MoatReturn=[decimal]0.145
    TaxRate=[decimal]0.24
    NOL=[decimal]1.50
    Credits=[decimal]0.10
    ClosingOwnership=[decimal]0.841
    RefiRate=[decimal]0.063
    LegacyCashAtClose=[decimal]0
    FiddlerCash=[decimal]0.40
    Litigation=[decimal]0.18
    ZInteroperabilitySavings=[decimal]1
}
$Ranges = [ordered]@{
    G=@(.022,.038); LegacyAdds=@(.78,1.20); LegacyRetention=@(-.025,.018)
    SalesEfficiency=@(-.025,.035); MatureSBC=@(.045,.125)
    IntegrationAttach=@(.45,1.45); TargetAdds=@(.75,1.20)
    GmDelta=@(-.026,.018); RDDelta=@(-.018,.024)
    CapexDelta=@(-.025,.020); WCDeferredDelta=@(-.12,.07)
    BoltOnDelta=@(-.009,.013); MoatReturn=@(.115,.18)
    TaxRate=@(.215,.275); NOL=@(.40,2.60); Credits=@(0,.20)
    ClosingOwnership=@(.8335,.853); RefiRate=@(.055,.080)
    LegacyCashAtClose=@(-.15,.20); FiddlerCash=@(.20,.40)
    Litigation=@(.05,.65); ZInteroperabilitySavings=@(.35,1.30)
}
# CR and Z: net retained ARR and new logo ARR as shares of starting ARR in periods 2 through 10.
# Costs: subscription cash delivery / ZS cash delivery / cash sales / cash R&D / cash G&A / SBC / D&A / capex / recurring bolt-ons.
# Cash delivery excludes D&A and SBC, which are modeled separately. Cash labels refer to equity compensation exclusion, not commission cash timing.
$Initial = @(.145,.149,.285,.184,.058,.203,.065,.104,.012)
$CostsFadeStart = @{
 A=@(.149,.155,.243,.180,.049,.112,.057,.085,.017)
 B=@(.160,.168,.259,.185,.054,.122,.058,.094,.016)
 C=@(.198,.180,.281,.187,.066,.133,.068,.100,.009)
 D=@(.152,.000,.245,.181,.049,.119,.056,.088,.017)
 E=@(.202,.000,.260,.190,.062,.139,.066,.096,.010)
}
$CostsEnd = @{
 A=@(.144,.146,.222,.159,.045,.080,.056,.081,.019)
 B=@(.156,.161,.233,.167,.048,.080,.055,.090,.017)
 C=@(.196,.176,.263,.177,.059,.100,.063,.094,.011)
 D=@(.150,.000,.227,.164,.047,.080,.055,.083,.018)
 E=@(.198,.000,.239,.169,.052,.093,.061,.090,.011)
}
$Cases = @(
 @{Id='A'; Name='Integrated Platform'; Probability=[decimal]0.45; Years=20; Fade=8; Buy=$true; Moat=$true
   CRN=@(1.115,1.115,1.110,1.105,1.092,1.080,1.073,1.067,1.060); CRA=@(.10,.09,.075,.06,.055,.05,.042,.038,.035)
   ZN=@(1.115,1.100,1.090,1.080,1.075,1.068,1.060,1.055,1.050); ZA=@(.095,.086,.075,.066,.058,.052,.046,.041,.037)
   Joint=@(0,.50,1.15,1.90,2.80,3.65,4.55,5.45,6.25,6.95); Integration=@(.18,.33,.22,.09)
   PriceYield=.970; ZYield=.97; WC=.82; InitialDistress=0}
 @{Id='B'; Name='Federated Platforms'; Probability=[decimal]0.25; Years=20; Fade=8; Buy=$true; Moat=$true
   CRN=@(1.110,1.105,1.095,1.085,1.075,1.066,1.058,1.052,1.048); CRA=@(.093,.082,.073,.061,.053,.047,.042,.038,.034)
   ZN=@(1.100,1.090,1.077,1.067,1.058,1.052,1.048,1.044,1.042); ZA=@(.075,.071,.066,.058,.054,.049,.044,.038,.035)
   Joint=@(0,.13,.23,.38,.55,.64,.73,.82,.89,.97); Integration=@(.14,.24,.13,.05)
   PriceYield=.966; ZYield=.96; WC=.77; InitialDistress=0}
 @{Id='C'; Name='Postmerger Displacement'; Probability=[decimal]0.05; Years=10; Fade=5; Buy=$true; Moat=$false
   CRN=@(1.040,1.000,.983,.987,.990,1.000,1.002,1.004,1.005); CRA=@(.085,.067,.057,.049,.044,.037,.034,.032,.030)
   ZN=@(1.075,1.045,1.037,1.033,1.030,1.028,1.024,1.022,1.020); ZA=@(.062,.053,.050,.048,.045,.041,.035,.031,.024)
   Joint=@(0,.06,.10,.10,.10,.09,.08,.07,.06,.05); Integration=@(.26,.45,.31,.16,.06)
   PriceYield=.932; ZYield=.95; WC=.66; InitialDistress=1}
 @{Id='D'; Name='Independent Expansion'; Probability=[decimal]0.20; Years=20; Fade=8; Buy=$false; Moat=$true
   CRN=@(1.111,1.099,1.093,1.080,1.066,1.060,1.054,1.050,1.048); CRA=@(.093,.080,.066,.058,.052,.046,.041,.036,.032)
   Joint=@(); Integration=@(); PriceYield=.965; WC=.81; InitialDistress=0}
 @{Id='E'; Name='Standalone Displacement'; Probability=[decimal]0.04; Years=10; Fade=5; Buy=$false; Moat=$false
   CRN=@(1.050,1.010,.980,.981,.986,.990,.995,1.000,1.004); CRA=@(.078,.062,.050,.044,.041,.038,.034,.032,.031)
   Joint=@(); Integration=@(); PriceYield=.932; WC=.65; InitialDistress=1}
 @{Id='F'; Name='Financial Restructuring'; Probability=[decimal]0.01; Years=0}
)
# Latest balance-sheet reclassification, including fixed operational security deposits in other operating assets.
$Open = @{
  OpCash = .450; AR = 1.064101; Commissions = 1.308377
  OtherOp = [decimal]0
}
$Open.OtherOp = [decimal]0.571359 + [decimal]0.377991 + [decimal]0.069332 + $C.ReservedForeignCash
$Open.Unearned = [decimal]3.651063 + [decimal]1.448759
$Open.OtherOL = [decimal]0.047091 + [decimal]0.203211 + [decimal]0.493040 + [decimal]0.076969 + [decimal]0.254362 + [decimal]0.246624
$Open.PPE = [decimal]1.243559
$Open.Intang = [decimal]0.818744
$Open.Goodwill = [decimal]2.232186
# Zscaler working capital at acquisition uses the same classified accounts at the closing run-rate.
$ZOpen = @{
  OpCash=[decimal]0.300; AR=[decimal]0.624987; Commissions=[decimal]0.618554
  OtherOp=([decimal]0.162354 + [decimal]0.104006 + [decimal]0.130988 + $C.ZReservedCash)
  Unearned=[decimal]2.682160; OtherOL=([decimal]0.049160 + [decimal]0.191222 + [decimal]0.166270 + [decimal]0.153445 + [decimal]0.075452)
  PPE=[decimal]0.856108; Intang=[decimal]0.201751; Goodwill=[decimal]1.217831
}
$History = @(
 @{ Year='FY24'; EBIT=[decimal]-0.019141; Revenue=[decimal]3.055555; Cash=[decimal]3.474660; Strategic=[decimal]0.056244; Equity=[decimal]2.337089; Debt=[decimal]0.750 }
 @{ Year='FY25'; EBIT=[decimal]-0.116400; Revenue=[decimal]3.953624; Cash=[decimal]4.323295; Strategic=[decimal]0.072544; Equity=[decimal]3.318917; Debt=[decimal]0.750 }
 @{ Year='FY26'; EBIT=[decimal]-0.293292; Revenue=[decimal]4.812005; Cash=[decimal]5.230125; Strategic=[decimal]0.076832; Equity=[decimal]4.472605; Debt=[decimal]0.750 }
)





