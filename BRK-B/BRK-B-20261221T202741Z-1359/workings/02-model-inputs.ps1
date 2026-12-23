# Units are USD billions, except share count in billions, years, and decimal rates.
$Model = @{
    AsOf = '2026-12-21'; Treasury = .0498; TreasuryDate = '2026-12-18'; ERP = .0462; ERPDate = '2026-12-01'
    Growth = .0275; MoatReturn = .103; ClassA = 480476; ClassB = 1403805594; ExchangeRatio = 1500
    Assets = 1303.907; Liabilities = 540.279; Minority = 2.260; ConsolidatedDeferredTax = 92.322
    SettledCash = 356.946; SecuritiesPayable = 20.489; Bonds = 17.082; Listed = 335.515; ListedCost = 108.462
    EquityMethodBook = 20.650; EquityMethodFair = 22.515; InvestmentBookDTL = 51.490
    TaxOnGain = .23; AdditionalEquityMethodTax = .45
    Float = 178.5; InsuranceGross = 213.045; RetainedSurplus = 135.; MinimumCash = 25.
    Debt = 130.783; Warehouse = .083; RepurchasePayable = .652
    ProductiveAssets = 364.016; TradeAssets = 94.514; TradePayables = 45.17
    IssuanceYen = 182.3; YenPerUSD = 161.74; PostCloseOctRepurchases = 1.90
    Q4GroupCashOperations = 13.; Q4GroupCashCapex = 6.5; Q4DA = 3.65; TradeStub = .65
    ElapsedQ4 = 82./92.; Stub26 = 10./92.; Stub27 = 355./365.
    Q4RegulatedCapex = 3.75; Q4RailCapex = .95; InterestOpen = .041; InterestMature = .050
    RetainedYieldOpen = .0375; RetainedYieldMature = .034; BookTax = .23; OpeningCredits = 1.85; ClosingCredits = .95
    MinorityEarnings = .33; Corporate = -.62; CashClaimsAlreadyAccrued = @(1.161,.06,0.,0.,0.,0.,0.,0.,0.,0.)
    WashingtonNetCash = 1.30; WashingtonFullYearRevenue = .63
    MatureCapexReserve = @{BNSF=.55;PowerGrid=1.15;PCC=.40;Chemicals=.43;Industrial=.38;Aviation=.35}
    # A through G use these trough factors relative to their underlying growth paths.
    RailCycle = @(1.,1.,.852,.923,.979,1.,1.,1.,1.,1.)
    FactoryCycle = @(1.,1.,.880,.960,1.,1.,1.,1.,1.,1.)
    HousingCycle = @(1.,1.,.859,.944,.985,1.,1.,1.,1.,1.)
    ServiceCycle = @(1.,1.,.938,.975,1.,1.,1.,1.,1.,1.)
    RailMarginShock = @(0.,0.,-.025,-.013,-.004,0.,0.,0.,0.,0.)
    AutoLossShock = @(0.,0.,.036,.128,.049,.008,0.,0.,0.,0.)
    Wildfire = @(0.,1.25,2.,1.65,1.10,0.,0.,0.,0.,0.)
    EnergyExtraCapex = @(0.,.35,1.05,1.55,1.5,1.1,.8,.55,.35,.2)
    EnergyExtraRevenue = @(0.,.12,.38,.80,1.45,2.10,2.65,3.05,3.4,3.65)
    EnergyEarlyCustomerFundingFraction = .25; EnergyExtraMargin = .27; EnergyExtraDep = .032
    BSales = @(0.,3.,9.,15.,24.,31.,37.,42.,43.2,44.4)
    BSpend = @(0.,4.0,7.5,7.5,10.9,8.5,7.5,5.5,0.,0.)
    GSales = @(0.,2.,11.,13.,13.5,9.,9.15,9.35,9.59,9.85)
    GSpend = @(0.,36.,0.,0.,0.,-5.,0.,0.,0.,0.)
    # Distress recovery assumptions by economic creditor pool, for the state conditional on parent default.
    PhysicalProperty = 246.343
    RecoveryYear = 4; DistressCash = 75.; MarketRecovery = .34; PhysicalRecovery = .90; IntangibleRecovery = .40; TradeRecovery = .65
    OtherRecovery = .25; DistressClaims = 185.; DistressTaxes = 8.; WindDownCosts = 23.
    RestrictedSurvivalValue = 46.
    # Filed historical ending balance inputs, and the derived historical EBIT excluding all portfolio revenue.
    Historical = @(
        @{Year=2024;Equity=651.655; Debt=124.762; Cash=321.401; Bonds=15.364; Listed=271.588; EquityMethod=31.134; DTL=47.158; Float=171.; EBIT=39.111; Credits=2.}
        @{Year=2025;Equity=719.703; Debt=129.081; Cash=373.144; Bonds=17.816; Listed=297.778; EquityMethod=19.978; DTL=48.411; Float=176.4; EBIT=34.779; Credits=2.}
    )
}

# Q4 and FY27 are judgments from 9M actuals plus the unit/rate and seasonality bridges in the report.
# Price and volume are each nominal forecast channels. Direct and fixed cost exclude depreciation.
# For insurance, Direct is the loss ratio and Fixed is the underwriting expense ratio.
# WC is net trade inventory/receivables/loans after asset-linked facilities as a fraction of sales.
$Definitions = @(
    @{Id='GEICO';       Q4=11.73; FY27=47.10; Price=.037; Volume=.020; Direct=.782; Fixed=.142; DA=.003; Cap=.0035; WC=.00; Cycle='None'; MatureDirect=.780}
    @{Id='Primary';     Q4=4.68;  FY27=19.57; Price=.030; Volume=.015; Direct=.678; Fixed=.274; DA=.004; Cap=.004; WC=.00; Cycle='None'; MatureDirect=.675}
    @{Id='BHRG';        Q4=6.65;  FY27=26.25; Price=.024; Volume=.012; Direct=.754; Fixed=.192; DA=.002; Cap=.002; WC=.00; Cycle='None'; MatureDirect=.751}
    @{Id='BNSF';        Q4=6.55;  FY27=26.77; Price=.027; Volume=.012; Direct=.245; Fixed=.310; DA=.109; Cap=.148; WC=.07; Cycle='Rail'; MatureDirect=.243}
    @{Id='PowerGrid';   Q4=5.63;  FY27=22.95; Price=.047; Volume=.024; Direct=.239; Fixed=.388; DA=.162; Cap=.415; WC=.06; Cycle='None'; MatureDirect=.237}
    @{Id='EnergyOther'; Q4=1.75;  FY27=6.36;  Price=.029; Volume=.010; Direct=.305; Fixed=.316; DA=.121; Cap=.20;  WC=.10; Cycle='None'; MatureDirect=.305}
    @{Id='PCC';         Q4=2.86;  FY27=11.95; Price=.024; Volume=.045; Direct=.570; Fixed=.175; DA=.043; Cap=.059; WC=.23; Cycle='Factory'; MatureDirect=.556}
    @{Id='Chemicals';   Q4=3.55;  FY27=15.15; Price=.024; Volume=.023; Direct=.699; Fixed=.146; DA=.055; Cap=.061; WC=.14; Cycle='Factory'; MatureDirect=.685}
    @{Id='Industrial';  Q4=5.97;  FY27=25.95; Price=.028; Volume=.025; Direct=.620; Fixed=.182; DA=.033; Cap=.040; WC=.18; Cycle='Factory'; MatureDirect=.614}
    @{Id='Housing';     Q4=7.30;  FY27=23.25; Price=.023; Volume=.028; Direct=.730; Fixed=.106; DA=.018; Cap=.022; WC=.40; Cycle='Housing'; MatureDirect=.723}
    @{Id='Materials';   Q4=3.42;  FY27=14.36; Price=.025; Volume=.013; Direct=.690; Fixed=.152; DA=.036; Cap=.043; WC=.18; Cycle='Factory'; MatureDirect=.685}
    @{Id='Consumer';    Q4=4.13;  FY27=14.73; Price=.023; Volume=.003; Direct=.716; Fixed=.156; DA=.033; Cap=.038; WC=.18; Cycle='Factory'; MatureDirect=.715}
    @{Id='Aviation';    Q4=3.47;  FY27=14.65; Price=.032; Volume=.038; Direct=.595; Fixed=.190; DA=.086; Cap=.114; WC=.04; Cycle='Service'; MatureDirect=.593}
    @{Id='Service';     Q4=9.10;  FY27=37.05; Price=.026; Volume=.010; Direct=.770; Fixed=.145; DA=.021; Cap=.024; WC=.13; Cycle='Service'; MatureDirect=.766}
    @{Id='McLane';      Q4=12.18; FY27=50.04; Price=.024; Volume=.003; Direct=.935; Fixed=.045; DA=.007; Cap=.010; WC=.024; Cycle='Service'; MatureDirect=.934}
    @{Id='Pilot';       Q4=13.12; FY27=49.10; Price=.020; Volume=.007; Direct=.927; Fixed=.054; DA=.014; Cap=.017; WC=.020; Cycle='Service'; MatureDirect=.914}
)
$Outcomes = @(
    @{Id='A'; Name='Disciplined Compounding'; Probability=.35; P5=430.; P10=510.}
    @{Id='B'; Name='Repeat Acquisitions'; Probability=.20; P5=465.; P10=585.}
    @{Id='C'; Name='Contracted Load'; Probability=.10; P5=435.; P10=520.}
    @{Id='D'; Name='Gateway Erosion'; Probability=.10; P5=425.; P10=500.}
    @{Id='E'; Name='Wildfire Claims'; Probability=.10; P5=425.; P10=500.}
    @{Id='F'; Name='Reinsurance Displacement'; Probability=.08; P5=420.; P10=495.}
    @{Id='G'; Name='Acquisition Overreach'; Probability=.06; P5=440.; P10=515.}
    @{Id='H'; Name='Parent Restructuring'; Probability=.01; P5=0.; P10=0.}
)
