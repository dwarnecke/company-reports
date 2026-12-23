# Model conventions. Monetary inputs are USD millions, seat and account inputs are millions.
$valuationDate = [datetime]'2026-12-21'
$quarterStart = [datetime]'2026-09-30'
$fiscalEnd = [datetime]'2026-12-31'
$treasuryYield = 0.0498
$equityPremium = 0.0462
$g = 0.03
$commonShares = 74.562363 + 9.754538 + 3.085
$preferredShares = 0.7429
$preferredFace = 200.0
$preferredEventProbability = 0.20
$preferredEventPeriod = 10
$pointShock = 0.01

# RingCentral Q3 2026 10-Q statements/Notes 3-6, October guidance, August 2023 indenture.
$september = @{
    Cash=110.118; Restricted=8.400; GrossDebt=1016.890; BookDebt=1010.575; Preferred=199.449; CommonEquity=-12.385
    AR=377.654; Prepaids=84.707; OtherAssets=9.738; HedgeAsset=3.421; PPESoftware=193.337
    LeaseAsset=39.765; LeaseLiability=42.820; Commissions=366.055; Acquired=44.021; Goodwill=102.749
    DTA=546.912; AP=27.525; Accrued=306.667; ShortLease=20.480; DeferredRevenue=296.068; OtherLiability=24.817
    Earnout=0.444
}
$minimumCash = 65.0
$q4 = @{
    NineMonthsRevenue=1977.253; NineMonthsSubscription=1909.759; NineMonthsOCF=550.369; NineMonthsCapex=72.767
    FYRevenueMid=2653.5; FYSubscriptionMid=2566.0; FYFCFMid=625.0; FYCapexMid=102.5
    EBITRatio=0.14; SBC=66.054; NormalDA=23.0; AcquiredDA=15.268
    LoanPayment=20.0; NoteRedemption=25.0; NoteCallPremium=0.0425; Q4ScheduledPrincipal=12.224
    DividendPerShare=0.125; UnverifiedCashBuyback=0.0; FreshCommissions=32.0; CommissionAmort=39.0; CashTax=4.0
}
$operatingOtherCash = 0.0     # No separate verified realizable securities in the opening bridge.
$rdAmounts = @(252.579,316.993,329.323,335.851,362.256)
$rdRemainingFractions = @(0.925,0.75,0.55,0.35,0.15)
$septemberTTMSales = 2621.286
$existingPpeAmort = @(0.38,0.30,0.20,0.09,0.03)
$newPpeAmort = @(0.125,0.25,0.25,0.25,0.125)
$existingCommissionAmort = @(0.36,0.28,0.20,0.12,0.04)
$freshCommissionAmort = @(0.10,0.20,0.20,0.20,0.20,0.10)
$existingAcquiredAmort = @(12.294,10.794,3.956,1.709,0,0,0,0,0,0)
$sbcAllocation = @(0.08,0.27,0.34,0.31) # COGS, R&D, S&M, G&A
$ppeDaAllocation = @(0.65,0.20,0,0.15)
$acquiredAllocation = @(0.38,0,0.62,0)
$campaignLossYear = 2
$securityCharges = @(8.0,24.0,14.0,6.0)
$partnerWriteDown = 45.0

# Current contractual anchor and forward normalized borrowing costs.
$sofr30Day = 0.0400392
$loanSpread = 0.01875
$fixedNoteCoupon = 0.085
$fixedNoteAtOpen = 75.0
$swapPrincipal = 285.0
$swapFixedBase = 0.0379
$swapEnd = [datetime]'2028-02-14'
$creditMaturityYear = 4
$creditLeverageMaximum = 4.0
$creditCoverageMinimum = 3.5
$longRate = @{ C=0.0625; A=0.061; B=0.0775; P=0.070; S=0.0675; T=0.070 }
$normalRatePeriod2 = 0.061

# Cash tax tracking. The opening pools are conservative scenario-independent judgments.
$openFederalNol = 1250.0
$openStateNol = 850.0
$openFederalCredit = 55.0
$federalRate = 0.21
$domesticShare = 0.90
$stateRate = 0.04
$foreignRate = 0.25
$federalNolLimit = 0.80
$stateNolLimit = 0.50
$stateNolAnnualExpiry = 35.0
$creditAnnualExpiry = 4.0
$minimumCashTaxShare = 0.005
$legacyResearchDeductions = @(50,45,40,36,30,24,0,0,0,0)
$stateResearchConformity = 0.70
$normalTaxRate = 0.25

# Product mix estimates for the FY26 guide bridge. Product data below statutory segment are estimates.
$native26 = 145.0
$resold26 = 174.0
$incrementalAI26 = 45.0
$coreDirectShare26 = 0.76
$unitPrices26 = @(23.0,17.50,55.0,82.0,90.0)
$pathAnchorYears = @(1,2,5,8,9,10)
# End-of-model-period average billable equivalents. Order is P1, P2, P5, P8, P9, P10.
# Core direct, partner, native agent, resold agent and paid-AI-equivalent lines are independent drivers.
# Other is physical-device/services revenue, with a declining attachment in stressed cases.
$paths = [ordered]@{
    C=@{ Name='Cloud Migration'; Probability=0.40; Research5=3400; Research10=4400
        Direct=@(6.33,6.60,7.20,8.07,8.37,8.60); Partner=@(2.63,2.75,3.03,3.24,3.34,3.42)
        Native=@(0.276,0.350,0.525,0.730,0.800,0.855); Resold=@(0.178,0.175,0.170,0.164,0.166,0.168)
        AI=@(0.062,0.081,0.130,0.217,0.260,0.280); Other=@(89,90,91,96,97,98)
        Price=@(0.005,0.004,0.010,0.004,0.005); LatePrice=@(0.005,0.004,0.010,0.004,0.005)
        Cost=@(0.151,0.183,0.230,0.490,0.360,0.960); CostEnd=@(0.151,0.178,0.226,0.485,0.294,0.940)
        Spend=@(0.096,0.333,0.064,0.082); SpendEnd=@(0.095,0.307,0.057,0.054)
        Capex=@(0.040,0.042); Commissions=@(0.045,0.042); WcShift=0.0
    }
    A=@{ Name='Workflow Expansion'; Probability=0.25; Research5=4100; Research10=6000
        Direct=@(6.42,6.90,7.60,8.70,9.15,9.42); Partner=@(2.71,2.88,3.24,3.67,3.88,3.96)
        Native=@(0.300,0.405,0.740,1.150,1.340,1.450); Resold=@(0.181,0.182,0.173,0.155,0.158,0.160)
        AI=@(0.075,0.130,0.295,0.570,0.705,0.750); Other=@(90,92,100,105,108,110)
        Price=@(0.008,0.006,0.014,0.003,0.005); LatePrice=@(0.007,0.005,0.010,0.003,0.004)
        Cost=@(0.151,0.183,0.233,0.490,0.375,0.960); CostEnd=@(0.143,0.169,0.206,0.480,0.265,0.940)
        Spend=@(0.104,0.334,0.064,0.082); SpendEnd=@(0.105,0.274,0.051,0.045)
        Capex=@(0.044,0.050); Commissions=@(0.050,0.046); WcShift=-0.006
    }
    B=@{ Name='Suite Consolidation'; Probability=0.15; Research5=2500; Research10=2250
        Direct=@(6.19,6.09,5.84,5.52,5.38,5.37); Partner=@(2.56,2.48,2.33,2.06,2.04,2.04)
        Native=@(0.266,0.310,0.444,0.485,0.506,0.530); Resold=@(0.175,0.164,0.142,0.110,0.110,0.110)
        AI=@(0.056,0.068,0.091,0.119,0.135,0.147); Other=@(86,83,72,62,60,60)
        Price=@(-0.014,-0.012,-0.005,-0.005,-0.005); LatePrice=@(0.009,0.009,0.010,0.005,0.006)
        Cost=@(0.162,0.194,0.238,0.515,0.370,0.985); CostEnd=@(0.177,0.212,0.245,0.530,0.340,0.975)
        Spend=@(0.098,0.351,0.066,0.082); SpendEnd=@(0.097,0.317,0.068,0.060)
        Capex=@(0.039,0.034); Commissions=@(0.043,0.039); WcShift=0.020
    }
    P=@{ Name='Partner Displacement'; Probability=0.06; Research5=2800; Research10=3450
        Direct=@(6.27,6.31,7.08,7.91,8.24,8.45); Partner=@(2.55,2.02,1.18,1.09,1.12,1.14)
        Native=@(0.270,0.310,0.450,0.575,0.630,0.675); Resold=@(0.174,0.153,0.130,0.115,0.116,0.117)
        AI=@(0.057,0.072,0.122,0.172,0.190,0.207); Other=@(86,80,78,82,85,87)
        Price=@(0.004,0.001,0.008,0.002,0.004); LatePrice=@(0.005,0.004,0.009,0.003,0.004)
        Cost=@(0.154,0.202,0.232,0.510,0.362,0.985); CostEnd=@(0.154,0.198,0.234,0.511,0.310,0.965)
        Spend=@(0.095,0.343,0.066,0.082); SpendEnd=@(0.098,0.320,0.062,0.057)
        Capex=@(0.039,0.039); Commissions=@(0.052,0.047); WcShift=0.013
    }
    S=@{ Name='Seat Substitution'; Probability=0.05; Research5=3150; Research10=3700
        Direct=@(6.30,6.54,7.04,7.80,8.04,8.24); Partner=@(2.63,2.72,2.91,3.14,3.23,3.30)
        Native=@(0.273,0.314,0.348,0.384,0.412,0.440); Resold=@(0.171,0.156,0.122,0.091,0.090,0.089)
        AI=@(0.061,0.079,0.135,0.189,0.205,0.221); Other=@(86,84,80,80,81,83)
        Price=@(0.005,0.003,-0.004,-0.003,-0.016); LatePrice=@(0.005,0.003,0.003,0.000,0.003)
        Cost=@(0.152,0.184,0.238,0.508,0.402,0.975); CostEnd=@(0.154,0.183,0.245,0.530,0.385,0.960)
        Spend=@(0.103,0.335,0.065,0.082); SpendEnd=@(0.105,0.313,0.060,0.057)
        Capex=@(0.042,0.045); Commissions=@(0.045,0.043); WcShift=0.008
    }
    T=@{ Name='Trust Impairment'; Probability=0.05; Research5=2850; Research10=3500
        Direct=@(6.19,5.89,6.20,7.03,7.31,7.53); Partner=@(2.56,2.40,2.55,2.86,2.98,3.05)
        Native=@(0.255,0.275,0.391,0.529,0.572,0.603); Resold=@(0.173,0.160,0.147,0.137,0.138,0.140)
        AI=@(0.052,0.065,0.111,0.160,0.183,0.201); Other=@(84,76,75,78,80,81)
        Price=@(0.000,-0.002,0.005,0.001,0.000); LatePrice=@(0.006,0.004,0.010,0.004,0.005)
        Cost=@(0.159,0.190,0.240,0.509,0.375,0.980); CostEnd=@(0.158,0.188,0.235,0.507,0.325,0.961)
        Spend=@(0.102,0.343,0.071,0.082); SpendEnd=@(0.101,0.318,0.065,0.059)
        Capex=@(0.043,0.042); Commissions=@(0.047,0.044); WcShift=0.014
    }
}

$default = @{
    Name='Debt Restructuring'; Probability=0.04; EventPeriod=4; SaleEBITDA=145.0; Multiple=5.5
    CashReleased=35.0; Secured=860.0; Unsecured=75.0; OtherPriority=55.0; Costs=40.0
}
