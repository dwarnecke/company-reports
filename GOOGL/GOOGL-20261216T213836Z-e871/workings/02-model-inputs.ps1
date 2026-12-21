# USD billions except rates, share count in billions, and day counts.
$TreasuryRate = [decimal]0.0484
$ERP = [decimal]0.0462
$ValuationDate = [datetime]'2026-12-16'
$Shares = [decimal]12.455
$Assumptions = [ordered]@{
    Growth = [decimal]0.035
    SearchScale = [decimal]1
    SearchCostShift = [decimal]0
    CloudScale = [decimal]1
    CloudCostShift = [decimal]0.010
    BuildScale = [decimal]1.03
    TerminalReturnShift = [decimal]0
    TaxShift = [decimal]0
    HardwareLife = [decimal]6
    PrivateHaircut = [decimal]0.20
    CycleDecline = [decimal]0.135
    WaymoScale = [decimal]1
    WcShift = [decimal]0
    VideoCostShift = [decimal]0
    SbcShift = [decimal]0
    InterestShift = [decimal]0
}
# Search, YouTube ads, Network, subscriptions, platforms, devices, recurring
# cloud use, enterprise applications, TPU systems, Waymo, remaining Other Bets.
$Products = @('Search','YouTubeAds','Network','Subscriptions','Platforms','Devices','CloudUse','CloudApps','TPU','Waymo','Other')
$AdProducts = @('Search','YouTubeAds','Network')
$CloudProducts = @('CloudUse','CloudApps','TPU')
$Q426 = [decimal[]]@(75,13,7.7,11.5,3.2,1.6,33,4.8,5.2,0.30,0.20)
$FY27 = [decimal[]]@(282,50,29,48,14,5,110,16,24,1.2,0.45)
$Q427 = [decimal[]]@(82,15,8,14,4,1.7,36,5,8,0.40,0.13)
$StubWeight = [decimal]15 / 92
$ElapsedQ4 = 1 - $StubWeight
$FY26GuidedCapex = [decimal]200
$ActualCapex9M26 = [decimal]131.953
$FY27CashCapex = [decimal]275
$Q427CashCapex = [decimal]76
$P1CapitalizedInterestExcluded = [decimal]2
$P1NewFinanceLeaseAssets = [decimal]4
$EstimatedQ426OperatingCash = [decimal]55
$EstimatedQ426DA = [decimal]10
$EstimatedQ4FinanceLeaseAssetsThroughDate = [decimal]2.5
$Q4FinanceLeasePrincipalThroughDate = [decimal]0.6
$Q4CommonDistributionsThroughDate = [decimal]2.705
$Q4PreferredDistributionsThroughDate = [decimal]0.301
$NewDebtIssuanceCost = [decimal]0.15
$WaymoDebt = [decimal]5
$NovemberEurFace = [decimal]6
$NovemberCadFace = [decimal]6
$UsdPerEur = [decimal]1.0704
$CadPerEur = [decimal]1.5461
$MinCash = [decimal]35
$IncrementalCashRate = [decimal]0.04
$Published = @{
    Equity=677.549d; Debt=126.118d; FinanceLeases=3.705d; CashSecurities=265.098d;
    RestrictedSpaceX=75.2d; PrivateSecurities=135.230d; PPENet=372.827d;
    CapitalPayables=21.398d; Receivables=72.784d; Inventory=13.308d; CurrentOther=23.475d;
    FiberHeldForSale=7.1d; AccountsPayable=21.975d; AccruedComp=17.729d; AccruedShare=11.051d;
    DeferredRevenue=9.429d; OtherCurrentLiabilities=74.317d; Fines=13.807d;
    CurrentOpLease=3.693d; CurrentDebt=1.016d; CurrentFinLease=1.053d;
    UnsettledTrades=3.886d; CurrentTax=1.703d; TaxReserve=12.219d; NCI=6.9d;
    OpLeaseAsset=20.273d; OpLeaseDebt=20.508d; OperatingInProcess=145.270d
}
$FinancialAssetDTL = [decimal]22
$SpaceXHaircut = [decimal]0.10
$GFiberCash = [decimal]1.5
$GFiberNoteFace = [decimal]2
$GFiberNoteValueFraction = [decimal]0.90
$PrivateIncrementalNciF = [decimal]0.10
$OpeningAccrualBuildup = [decimal]8
$PreferredFace = [decimal]19.25
$PreferredCoupon = [decimal]0.0625
$PreferredThirdYearFraction = [decimal]150 / 365
$OpeningLegacyDA = [decimal[]]@(32,41,43,39,33,29,25,22,19,16)
$NewFastAssetShare = [decimal]0.52
$NewSlowLife = [decimal]20
$AcquisitionRatio = [decimal]0.004
$Tax = [decimal[]]@(.165,.175,.185,.19,.195,.20,.205,.205,.205,.205)
$FundingRates = [decimal[]]@(.047,.048,.049,.050,.050,.051,.051,.051,.051,.051)
$P1Cost = @{SearchTac=.145d; NetworkTac=.66d; Search=.25d; YouTubeAds=.53d;
    Network=.14d; Subscriptions=.54d; Platforms=.24d; Devices=.87d;
    CloudUse=.405d; CloudApps=.51d; TPU=.76d; Waymo=.80d; Other=.88d;
    Shared=.070d; SBC=.072d; Rent=.016d; WaymoFixed=5.5d}

# Terminal product growth checks apply to P9 to P10. P11 uses Growth for every line.
$LastGrowth = [decimal[]]@(.043,.052,-.030,.049,.042,.028,.051,.040,.032,.050,.025)
# Dollar revenue brackets calibrate implied usage at the stated unit yields.
$Cases = [ordered]@{
    A=@{Name='Integrated Discovery'; P=.45d; End5=@(354,77,24,68,15,7,185,25,20,4,1); End10=@(466,134,15,115,21,9,331,32,22,4.2,.8);
        SearchExtraTrough=0d; SearchPrice=.030d; CloudPrice=-.035d; Search5=.255d; Search10=.237d; Tac5=.137d; Tac10=.130d; Cloud5=.383d; Cloud10=.370d;
        MidCap=.284d; LateCap=.194d; Rent10=.026d; Sbc10=.061d; Waymo5=5d; Waymo10=4d; Return=.145d}
    B=@{Name='Assistant Displacement'; P=.20d; End5=@(170,76,19,52,12,6,140,20,15,4,1); End10=@(145,135,15,78,15,7,221,27,17,4.2,.8);
        SearchExtraTrough=.06d; SearchPrice=.005d; CloudPrice=-.041d; Search5=.360d; Search10=.300d; Tac5=.120d; Tac10=.108d; Cloud5=.417d; Cloud10=.401d;
        MidCap=.300d; LateCap=.193d; Rent10=.031d; Sbc10=.068d; Waymo5=4.5d; Waymo10=3.5d; Return=0d}
    C=@{Name='Mandated Competition'; P=.10d; End5=@(268,73,19,64,14,7,161,23,16,4,1); End10=@(318,128,14,100,17,8,254,28,18,4.2,.8);
        SearchExtraTrough=.035d; SearchPrice=.017d; CloudPrice=-.038d; Search5=.292d; Search10=.268d; Tac5=.133d; Tac10=.124d; Cloud5=.401d; Cloud10=.390d;
        MidCap=.285d; LateCap=.194d; Rent10=.029d; Sbc10=.064d; Waymo5=4.5d; Waymo10=3.5d; Return=.125d}
    D=@{Name='Commerce Gateway'; P=.15d; End5=@(412,88,20,84,18,8,205,26,24,4,1); End10=@(650,165,15,144,25,11,376,34,25,4.2,.8);
        SearchExtraTrough=0d; SearchPrice=.045d; CloudPrice=-.033d; Search5=.248d; Search10=.224d; Tac5=.136d; Tac10=.128d; Cloud5=.376d; Cloud10=.360d;
        MidCap=.290d; LateCap=.196d; Rent10=.026d; Sbc10=.060d; Waymo5=5d; Waymo10=4d; Return=.155d}
    E=@{Name='Compute Retrenchment'; P=.04d; End5=@(330,74,21,65,13,7,98,17,5,4,1); End10=@(420,124,16,96,16,8,132,22,6,4.2,.8);
        SearchExtraTrough=0d; SearchPrice=.023d; CloudPrice=-.061d; Search5=.271d; Search10=.252d; Tac5=.138d; Tac10=.131d; Cloud5=.547d; Cloud10=.455d;
        MidCap=.217d; LateCap=.148d; Rent10=.029d; Sbc10=.064d; Waymo5=4d; Waymo10=3.5d; Return=.140d}
    F=@{Name='Robotaxi Networks'; P=.05d; End5=@(354,77,24,68,15,7,185,25,20,14,1); End10=@(466,134,15,115,21,9,331,32,22,69.2,.8);
        SearchExtraTrough=0d; SearchPrice=.030d; CloudPrice=-.035d; Search5=.255d; Search10=.237d; Tac5=.137d; Tac10=.130d; Cloud5=.383d; Cloud10=.370d;
        MidCap=.284d; LateCap=.196d; Rent10=.026d; Sbc10=.061d; Waymo5=5d; Waymo10=4.5d; Return=.140d}
}

# Recovery at P2, before preferred conversion. Receipts are remaining net cash,
# marked asset sale proceeds and a sale of viable operations, after trading losses.
$Recovery = @{Probability=.01d; Period=2; Cash=28d; InvestmentSales=102d; OperatingSales=103d;
    SeniorDebt=145d; RescueFunding=35d; NetContractClaims=68d; TaxesAndCosts=18d; Preferred=19.25d}

# One-at-a-time endpoints. Only keys present in Assumptions can be overridden.
$Ranges = [ordered]@{
    Growth=@(.0275d,.0425d); SearchScale=@(.84d,1.16d); SearchCostShift=@(-.045d,.055d);
    CloudScale=@(.78d,1.22d); CloudCostShift=@(-.05d,.07d); BuildScale=@(.85d,1.20d);
    TerminalReturnShift=@(-.030d,.045d); TaxShift=@(-.02d,.026d); HardwareLife=@(4.5d,7d);
    PrivateHaircut=@(.05d,.40d); CycleDecline=@(.135d,.20d); WaymoScale=@(.70d,1.32d);
    WcShift=@(-.024d,.036d); VideoCostShift=@(-.04d,.06d); SbcShift=@(-.012d,.012d);
    InterestShift=@(-.006d,.010d)
}
