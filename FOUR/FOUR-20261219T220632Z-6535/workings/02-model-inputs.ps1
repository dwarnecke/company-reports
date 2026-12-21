# USD millions unless indicated. These inputs are loaded by 02-model-dcf.ps1.
$Treasury = [decimal]0.0498
$ERP = [decimal]0.0462
$Growth = [decimal]0.0325
$Tax = [decimal]0.25
$TaxLossPool = [decimal]160
$UsTaxableShare = [decimal]0.65
$AnnualNolLimit = [decimal]35
$RetainedFounderShield = [decimal]8
$InitialTRA = [decimal]227
$AnnualTRAFirst = [decimal]14
$RestrictedCommitment = [decimal]633
$MinimumCash = [decimal]300
$SeptemberCash = [decimal]1242
$SeptemberCarryingDebt = [decimal]5483
$SeptemberPrincipal = [decimal]5539
$SeptemberEuroUsd = [decimal]1266
$EuroFace = [decimal]1115
$UsdPerEur = [decimal]1.0704
$SeptemberEquityIncludingMinorities = [decimal]1580
$ParamountUpfront = [decimal]143
$ParamountEarnout = [decimal]45
$Q4CashAdjustments = [decimal]31
$Q4Residuals = [decimal]3
$StubTRA = [decimal]4
$Q4AdjustedFreeCashFlow = [decimal]160
$Q4NetRevenue = [decimal]634
$Q4Volume = [decimal]67
$Q4Tfs = [decimal]116
$Q4Subscriptions = [decimal]109
$Q4GrossYield = [decimal]168
$PreferredShares = [decimal]10.253296
$PreferredConversion = [decimal]1.1002
$BasicShares = [decimal]74.943944
$OutstandingAwards = [decimal]2.897424
$FixedCostScale = [decimal]1.025
$LateVolumeScale = [decimal]1
$NetYieldBpsShift = [decimal]-1.5
$CostOfDebtShift = [decimal]0
$ReturnShift = [decimal]0
$CapexScale = [decimal]1
$TfsScale = [decimal]1
$WorkingCapitalRate = [decimal]0.035
$CyclePaymentTrough = [decimal]0.91
$CycleTfsTrough = [decimal]0.086
$LegacyAmortScale = [decimal]1
$LossCaseEbitda = [decimal]800
$LossSaleMultiple = [decimal]4.5
$LossCaseCash = [decimal]250
$LossCaseDebt = [decimal]4500
$LossCosts = [decimal]150
$LossOtherClaims = [decimal]100
$LossYear = 6

# Gross and net yields are bps on routed volume in USD billions.
# TFS spending is USD billions; its effective commission is bps.
# P1 rows before stub blending are FY2027. P2 onward are December-19 annual periods.
# The arrays retain the P6 cycle shock and conditional P5/P10 sizing.
$Paths = [ordered]@{
    A = @{
        Name='Embedded Compounding'; Probability=0.50; Premium=0.024
        Volume=@(266, 282, 299, 317, 335, 304.85, 352, 405, 453, 475)
        GrossYield=@(168,168,167.7,167.4,167,167,165.7,164,162.5,161)
        NetYield=@(62.4,62.5,62.4,62,61.5,61.5,61,60.2,59.4,58.7)
        RefundSpend=@(30.8,33.2,36.1,39.0,42,3.612,18.1,32.5,49.5,58.44)
        RefundYield=@(162,161,160,159,157.142857,157.142857,157.5,156,155,154)
        Sites=@(416,434,454,478,500,500,521,546,571,589)
        SiteFee=@(1040,1083,1123,1151,1200,1200,1238,1264,1296,1324)
        Fixed=@(610,636,658,680,700,685,710,735,758,781)
        Integration=@(56,36,28,22,18,17,20,19,19,19)
        Variable=@(0.086,0.086,0.086,0.085,0.085,0.084,0.084,0.084,0.084,0.084)
        PaymentCost=@(0.210,0.211,0.212,0.212,0.213,0.217,0.215,0.214,0.213,0.213)
        TfsCost=@(0.20,0.20,0.20,0.20,0.20,0.26,0.24,0.22,0.21,0.20)
        EquipPerBillion=0.54; SoftwareRate=0.049; CacRate=0.033; Refi=0.064
    }
    B = @{
        Name='Global Cross-Sell'; Probability=0.20; Premium=0.038
        Volume=@(273,305,345,390,440,400.4,490,570,669,700)
        GrossYield=@(167.8,167.3,166.7,166,165,165,164,162,160,158)
        NetYield=@(62.4,62.1,61.7,61.3,60.4,60.4,59.7,58.8,57.5,56)
        RefundSpend=@(31.7,36.0,40.8,45,49.5,4.257,23.3,45,64.7,74.32)
        RefundYield=@(163,162,161,160,157.575758,157.575758,158,157,156,155)
        Sites=@(423,465,511,551,595,595,656,730,810,858)
        SiteFee=@(1052,1097,1145,1200,1277,1277,1275,1281,1321,1340)
        Fixed=@(627,680,740,798,852,837,900,955,1015,1061)
        Integration=@(72,64,55,48,42,40,38,32,28,26)
        Variable=@(0.089,0.09,0.091,0.091,0.089,0.088,0.088,0.087,0.086,0.085)
        PaymentCost=@(0.213,0.217,0.220,0.223,0.224,0.230,0.228,0.225,0.223,0.222)
        TfsCost=@(0.20,0.20,0.20,0.20,0.20,0.26,0.24,0.22,0.20,0.19)
        EquipPerBillion=0.55; SoftwareRate=0.055; CacRate=0.037; Refi=0.0625
    }
    C = @{
        Name='Portable Checkout'; Probability=0.15; Premium=0
        Volume=@(253,255,257,259,260,236.6,257,272,281,290)
        GrossYield=@(166.8,163,159,155.8,153,153,149.2,145.3,141.6,138)
        NetYield=@(60.5,57.5,54.5,51.5,49,49,47,45.8,44.5,43)
        RefundSpend=@(30.8,33.2,36.1,39.0,42,3.612,18.1,32.5,49.5,58.44)
        RefundYield=@(162,161,160,159,157.142857,157.142857,157.5,156,155,154)
        Sites=@(415,421,427,435,441,441,454,467,478,485)
        SiteFee=@(1025,1055,1089,1104,1134,1134,1145,1146,1140,1134)
        Fixed=@(615,624,626,622,611,544,552,561,570,583)
        Integration=@(54,42,32,24,20,19,18,17,16,16)
        Variable=@(0.087,0.088,0.089,0.09,0.091,0.089,0.089,0.089,0.089,0.089)
        PaymentCost=@(0.217,0.225,0.235,0.245,0.25,0.255,0.252,0.25,0.249,0.248)
        TfsCost=@(0.20,0.20,0.20,0.20,0.20,0.26,0.24,0.22,0.21,0.20)
        EquipPerBillion=0.49; SoftwareRate=0.047; CacRate=0.030; Refi=0.074
    }
    D = @{
        Name='Refund Unbundling'; Probability=0.10; Premium=0.018
        Volume=@(264,280,296,314,330,300.3,344,391,438,460)
        GrossYield=@(167.6,167.1,166.1,165.0,164,164,162.6,160.7,158.8,157)
        NetYield=@(62.2,61.8,61.4,60.8,60.2,60.2,59.5,58.8,58.1,57.4)
        RefundSpend=@(30.5,32.5,34.8,37.0,39.75,3.4185,19.5,30,40,43.5)
        RefundYield=@(154,139,117,96,83.018868,83.018868,77,68,62,60)
        Sites=@(415,433,454,475,494,494,518,540,559,569)
        SiteFee=@(1036,1076,1112,1150,1194,1194,1207,1241,1288,1318)
        Fixed=@(608,630,645,647,650,604,622,650,680,704)
        Integration=@(60,42,36,30,24,22,20,18,18,18)
        Variable=@(0.086,0.086,0.086,0.086,0.085,0.084,0.084,0.084,0.084,0.084)
        PaymentCost=@(0.211,0.212,0.214,0.214,0.214,0.219,0.217,0.215,0.214,0.214)
        TfsCost=@(0.21,0.23,0.25,0.27,0.28,0.32,0.30,0.29,0.28,0.28)
        EquipPerBillion=0.52; SoftwareRate=0.049; CacRate=0.032; Refi=0.069
    }
}

# Initial empirical ranges, with test criteria recorded before targeted searching.
$Ranges = @(
    @{ Name='NetYieldBpsShift'; Low=-7; High=6; Raise='Comparable merchant mix sustains higher net spreads after rail costs'; Lower='Large merchant pricing or platform competition demonstrably reduces net yields' }
    @{ Name='FixedCostScale'; Low=0.90; High=1.12; Raise='Peers need sustained staffing, local compliance and duplicate platforms'; Lower='Audited integration and lean staffing materially reduce absolute overhead' }
    @{ Name='LateVolumeScale'; Low=0.86; High=1.14; Raise='Cohorts show high retention plus repeatable cross-sell or multi-geography implementations'; Lower='Merchant losses or shrinking cohort volumes at comparable processors' }
    @{ Name='Growth'; Low=0.0225; High=0.04; Raise='Long-run nominal checkout spending and adoption support the upper bound'; Lower='Independent forecasts show lower real use or persistently shrinking transactional fees' }
    @{ Name='CapexScale'; Low=0.82; High=1.22; Raise='Terminal replacements, internal software and onboarding require more capital'; Lower='Asset-light peers deliver comparable physical acceptance with lower capital per dollar' }
    @{ Name='TfsScale'; Low=0.80; High=1.22; Raise='Real refund volumes, coverage or claim conversion improve'; Lower='Policy, fares or direct refund alternatives materially lower monetized volume' }
    @{ Name='Tax'; Low=0.22; High=0.29; Raise='Jurisdictional cash tax and limitation evidence near 29%'; Lower='Durable lower cash taxes or diversified favorable tax mix' }
    @{ Name='ReturnShift'; Low=-0.013; High=0.025; Raise='Comparable acquired merchant cohorts earn high incremental operating returns after investment'; Lower='Goodwill-inclusive or replacement capital returns are modest even with durable relationships' }
    @{ Name='WorkingCapitalRate'; Low=0.005; High=0.060; Raise='Refund float and factoring normalization require more gross balances'; Lower='Prompt settlement and partner payment deferral consistently release balances' }
    @{ Name='CostOfDebtShift'; Low=-0.010; High=0.012; Raise='New issue spreads show a lasting speculative-grade penalty'; Lower='Secured funding spreads compress and documented paydowns improve coverage' }
    @{ Name='PreferredConversion'; Low=0.9780; High=1.2224; Raise='Contract reaches maximum common-share issuance at settlement'; Lower='Contract reaches minimum common-share issuance at settlement' }
    @{ Name='MinimumCash'; Low=225; High=425; Raise='Restricted, operational, or local regulatory cash requires additional balances'; Lower='Sponsor-line availability lowers daily operating liquidity needs' }
    @{ Name='TaxLossPool'; Low=80; High=230; Raise='Disclosures show a higher usable net loss pool after limitations'; Lower='Expiration, jurisdiction or change-of-control limits reduce realizable usage' }
    @{ Name='CyclePaymentTrough'; Low=0.86; High=0.95; Raise='Comparable acquiring losses are closer to the aggregate industry contraction'; Lower='Similar card-present portfolios show a deeper shutdown shock' }
    @{ Name='CycleTfsTrough'; Low=0.06; High=0.16; Raise='More traffic remains in service and eligible spending proves less exposed'; Lower='International flights and concentrated eligibility fall as much as the worst corridors' }
    @{ Name='LegacyAmortScale'; Low=0.86; High=1.15; Raise='Purchased intangibles retain near-term scheduled amortization'; Lower='Acquired technology and residuals run off sooner' }
    @{ Name='ParamountEarnout'; Low=0; High=110; Raise='The added portfolio earns most contingent milestones'; Lower='Transaction growth fails to trigger incremental consideration' }
    @{ Name='LossSaleMultiple'; Low=3.5; High=6.0; Raise='Actual distressed processor assets clear at higher cash EBITDA multiples'; Lower='Interruption, customer departures or a thin buyer pool reduce realization' }
)
