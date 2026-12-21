# Money is USD billions. Ratios in the scenario knots are percentages unless noted.
$inputs = @{
    ValueDate = [datetime]'2026-12-19'
    Treasury = [decimal]0.0498
    ERP = [decimal]0.0462
    TerminalGrowth = 0.035
    DilutedShares = 0.838
    TaxRate = 0.25
    MinimumCash = 1.000
    UnremittedReserve = 0.300
    Opening = @{
        Assets=49.110; TotalLiabilities=20.445; Liquid=9.135; NotePrincipal=1.100; NoteFair=1.930; Hedge=0.169
        TaxAsset=2.728; TaxLiability=0.219; DiscreteTaxReceivable=0.073
        Contingent=0.144; Patent=0.153; Trade=2.045; CustomerFinance=1.397; Commissions=1.161
        OtherWorkingAssets=1.399; FixedAssets=0.887; LeaseAsset=0.688; AcquiredIntangible=6.869; Goodwill=22.559
        DeferredRevenue=14.589; OtherWorkingLiabilities=2.628; LeaseLiability=0.782
    }
    # The fiscal inputs exclude the pending acquisition and are in the order Network, Cortex, Idira, Other.
    FY27 = @(9.800,2.640,1.470,0.635)
    FY27Q1 = @(2.282,0.647,0.353,0.163)
    FY27Q2 = @(2.360,0.650,0.370,0.160)
    HardwareStartShare = 0.145
    CycleYears = @(2,8,14)
    CycleContraction = 0.053
    NormalizedHardwareCycle = 0.9912
    FixedDepreciation = 0.30
    MidyearDepreciation = 0.15
    PurchaseGross = 4.500
    PurchaseReferencePrice = 337.16
    PurchaseCash = 0.150
    PurchasePrepaid = 0.350
    PurchaseIntangible = 1.200
    PurchaseGoodwill = 2.800
    AcquiredAmortization = @(0.758,1.009,0.928,0.902,0.676,0.660,0.635,0.560,0.432,0.309)
    NewAmortization = @(0.12,0.20,0.20,0.20,0.20,0.20,0.08)
    PrepaidRelease = @(0.05,0.10,0.10,0.07,0.03)
    TaxCredit = @(0.065,0.10,0.10,0.09,0.07,0.06)
    Historic = @{
        PANWEquity=@(1.7484,5.1697,7.8244,27.492); PANWDebt=@(1.9915,.9639,0,1.774)
        PANWLiquid=@(5.4379,6.7520,8.4588,7.906); PANWFY26EBIT=.695
        CiscoEquity=@(46.843,50.285); CiscoDebt=@(28.093,29.533); CiscoLiquid=@(16.110,15.918); CiscoFY26EBIT=15.368
    }
    # Asset recovery uses current balances as a reference after modeled attrition, then deducts priority claims.
    Failure = @{ Year=3; Cash=1.00; TradeRecovery=.45; FinanceRecovery=.62; AssetRecovery=.30; IPBid=1.90; Secured=.60; CloudClaims=2.60; CustomerRefunds=1.30; LeaseClaims=.50; Litigation=1.40; TaxAndEmployee=.95; Admin=.35 }
}

# Growth knots start at year 2. Cost and working capital knots start at year 1.
# FY28 early quarter growth follows the separately documented fiscal bridge.
$scenarios = [ordered]@{
    A = @{
        Name='Platform Adoption'; Probability=.45; Horizon=20; Research=@(27,51); FY28Early=@(.14,.29,.25,.07); AppliedFirst=.16; DebtRate=.0575; MoatSpread=.024
        Volume=@{ Hardware=@(4,4,3,2.5,2.5); Network=@(14,11,8.5,5.4,3.9); Cortex=@(25,19.5,13.5,7,4.3); Idira=@(24,19,13,7,4.3); Other=@(7,7,6,4.7,4); Applied=@(110,39,18,8,4.3) }
        Price=@{ Hardware=@(1.5,1.5,1.5,1.5,1.5); Network=@(1,1,1,1,1); Cortex=@(0,0,.3,.5,.5); Idira=@(1,1,1,1,.7); Other=@(1,1,1,1,1); Applied=@(-4,-3,-2,-1,0) }
        Gross=@{ Hardware=@(65,68,68,69,67); Network=@(82,83,84,84,83); Cortex=@(68,72,76,77,75); Idira=@(89,89,89,88,87); Other=@(30,31,31,32,31); Applied=@(34,49,56,59,58) }
        Op=@{ Research=@(16.9,15.8,15,14.7,15.2); Selling=@(25.3,23,21.1,20.2,20.5); Admin=@(4.9,4.3,4,3.8,4); SBC=@(16.1,12,10.4,9.5,9.6); Capex=@(4.8,4.1,3.5,3.4,3.4) }
        WC=@{ Trade=@(18,19,19,19,19); Finance=@(9.4,8.5,7.7,7.4,7.1); Commissions=@(8.7,8.2,8.1,8,8); OtherAssets=@(11,10.5,9.8,9,9); Deferred=@(103,100,94,88,85); OtherLiabilities=@(18,17,16,15.7,15.5) }
        Strategic=@(0,1.7,3.2,5.5,6.8); Special=@(.09,.08,.04); AppliedRunoff=$false
    }
    B = @{
        Name='AI Control Layer'; Probability=.20; Horizon=20; Research=@(34,76); FY28Early=@(.19,.38,.32,.08); AppliedFirst=.23; DebtRate=.0575; MoatSpread=.024
        Volume=@{ Hardware=@(6,5,3.5,2.8,2.5); Network=@(19,14.5,11.5,7.5,4); Cortex=@(32,24,17.5,10.5,4.6); Idira=@(31,24.5,17.5,10,4.6); Other=@(9,9,8,5,4); Applied=@(145,48,26,12,4.7) }
        Price=@{ Hardware=@(2,2,1.5,1.5,1.5); Network=@(1,1.5,1,1,1); Cortex=@(.5,.7,.5,.5,.5); Idira=@(1,1,1,1,.7); Other=@(1,1,1,1,1); Applied=@(-8,-6,-4,-2,0) }
        Gross=@{ Hardware=@(65,68,69,69,67); Network=@(82,83,84,85,84); Cortex=@(68,74,77,79,77); Idira=@(89,89,89,89,87); Other=@(30,31,32,32,31); Applied=@(33,49,58,64,62) }
        Op=@{ Research=@(17.2,17,16,15,15.6); Selling=@(25.2,22.9,20.5,19.0,19.7); Admin=@(4.8,4.2,3.8,3.6,3.9); SBC=@(16.4,12.8,10.4,8.8,9.0); Capex=@(5.4,5.6,4.8,4.5,4.6) }
        WC=@{ Trade=@(18.5,19,20,20,20); Finance=@(9.4,8.1,7.5,7.2,7); Commissions=@(8.7,8,7.7,7.4,7.4); OtherAssets=@(11.5,11.5,11,10.5,10.5); Deferred=@(103,101,94,90,87); OtherLiabilities=@(18,18,17,16.5,16.2) }
        Strategic=@(0,2.1,3.9,5.7,6.7); Special=@(.11,.11,.06); AppliedRunoff=$false
    }
    C = @{
        Name='Native Bundle Displacement'; Probability=.20; Horizon=10; Research=@(19,27); FY28Early=@(.09,.20,.18,.04); AppliedFirst=.12; DebtRate=.0625; MoatSpread=0
        Volume=@{ Hardware=@(3,2,1,1,1); Network=@(9.5,7,5.2,5,5); Cortex=@(17,12,8.1,8,8); Idira=@(18,12,8,8,8); Other=@(5,5,4,4,4); Applied=@(50,12,5,5,5) }
        Price=@{ Hardware=@(1,1,1,1,1); Network=@(-2,-2,-.8,-.8,-.8); Cortex=@(-4,-3,-2.6,-2.6,-2.6); Idira=@(-3,-2,-1.8,-1.8,-1.8); Other=@(0,0,0,0,0); Applied=@(-8,-6,-2,-2,-2) }
        Gross=@{ Hardware=@(64,63,64,64,64); Network=@(81,77,76,76,76); Cortex=@(67,67,67,67,67); Idira=@(88,85,83,83,83); Other=@(29,26,26,26,26); Applied=@(30,38,45,45,45) }
        Op=@{ Research=@(17,16,15.4,15.4,15.4); Selling=@(25.5,24,24.3,24.3,24.3); Admin=@(5,4.7,4.8,4.8,4.8); SBC=@(16.2,11.8,10.9,10.9,10.9); Capex=@(4.4,3.5,3.5,3.5,3.5) }
        WC=@{ Trade=@(19,22,22,22,22); Finance=@(10,10,9,9,9); Commissions=@(8.9,8.8,8.4,8.4,8.4); OtherAssets=@(12,11,10,10,10); Deferred=@(102,91,81,81,81); OtherLiabilities=@(18,16,15,15,15) }
        Strategic=@(0,1.1,5.4,5.4,5.4); Special=@(.11,.15,.16,.06); AppliedRunoff=$false
    }
    D = @{
        Name='Integration Retrenchment'; Probability=.09; Horizon=20; Research=@(21,35); FY28Early=@(.10,.16,.15,.04); AppliedFirst=.10; DebtRate=.065; MoatSpread=.024
        Volume=@{ Hardware=@(4,3,2,2,2); Network=@(9,8,7.6,5.3,3.8); Cortex=@(15,14,14,7.3,4.1); Idira=@(15,14,14,7.3,4.3); Other=@(3,4,5,4.6,3.9); Applied=@(20,-40,0,0,0) }
        Price=@{ Hardware=@(1.5,1.5,1.5,1.5,1.5); Network=@(.5,.5,1,1,1); Cortex=@(-2,-1,0,.3,.5); Idira=@(-1,-.5,.7,.7,.7); Other=@(.5,.5,.5,.5,.5); Applied=@(-10,-12,0,0,0) }
        Gross=@{ Hardware=@(64,65,67,67,65); Network=@(81,81,82,83,82); Cortex=@(65,68,72,75,73); Idira=@(88,86,88,89,88); Other=@(28,27,29,30,29); Applied=@(26,30,30,30,30) }
        Op=@{ Research=@(17.4,16.4,15.7,15.6,16.4); Selling=@(25.8,24.8,22.8,22,23.0); Admin=@(5.2,5.1,4.6,4.1,4.4); SBC=@(16.6,12.8,11,9.8,10.2); Capex=@(4.4,3.3,3.4,3.4,3.4) }
        WC=@{ Trade=@(19,21,20,19.7,19.5); Finance=@(10,9.5,8.4,7.6,7.4); Commissions=@(8.9,8.7,8.3,8.1,8); OtherAssets=@(11.5,11,10,9.5,9); Deferred=@(101,91,88,85,83); OtherLiabilities=@(18,17.4,16.5,15.5,15.4) }
        Strategic=@(0,1,2.6,4.7,5.7); Special=@(.18,.35,.28,.13,.04); AppliedRunoff=$true
    }
    E = @{
        Name='Trust Break'; Probability=.05; Horizon=20; Research=@(16,24); FY28Early=@(.13,.25,.21,.06); AppliedFirst=.14; DebtRate=.0725; MoatSpread=0
        Volume=@{ Hardware=@(-10,3,2,2,2); Network=@(-11,8.5,7,5,4); Cortex=@(-9,16,12.2,7,4.2); Idira=@(-5,15,11.8,7,4.4); Other=@(-5,5,6,5,4); Applied=@(10,15,12,7,4.5) }
        Price=@{ Hardware=@(-2,1,1.5,1.5,1.5); Network=@(-4,-.5,.5,.5,.5); Cortex=@(-5,-1,0,0,.4); Idira=@(-4,-.8,0,.4,.5); Other=@(-2,0,.5,.5,.5); Applied=@(-12,-5,-2,-1,0) }
        Gross=@{ Hardware=@(65,61,65,66,65); Network=@(82,77,79,80,79); Cortex=@(68,65,68,72,71); Idira=@(89,85,86,87,86); Other=@(30,25,28,29,28); Applied=@(32,35,43,48,49) }
        Op=@{ Research=@(17,17.6,16,15.4,15.6); Selling=@(25.4,26.6,25.2,23,23.3); Admin=@(4.9,5.7,5.1,4.5,4.6); SBC=@(16.2,13.6,11.4,10.1,10.4); Capex=@(4.6,4.3,3.8,3.6,3.6) }
        WC=@{ Trade=@(18.5,22,21,20.4,20); Finance=@(9.7,11,10,9.3,8.4); Commissions=@(8.8,9,8.6,8.3,8.3); OtherAssets=@(11,12,11,10,10); Deferred=@(102,90,83,83,82); OtherLiabilities=@(18,17.5,16.3,15.6,15.5) }
        Strategic=@(0,.45,2.7,4.7,5.65); Special=@(.09,.84,.37,.11,.04); AppliedRunoff=$false
    }
}
