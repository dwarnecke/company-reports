# Units: USD billions except shares (millions), rates (decimals) and values/share.
# S = sourced, J = judgment. Dollar inputs retain the disclosed precision.
$valuationDate = [datetime]'2026-12-19'
$treasuryYield = 0.0498d # S: Treasury, Dec 18 daily nominal par yield
$equityPremium = 0.0462d # S: Damodaran, Dec 1, TTM adjusted payout
$discount = $treasuryYield + $equityPremium
$terminalGrowth = 0.0375 # J: below Fed 2% long-run PCE plus 2.2% real GDP
$shares = 78.178413 # D: Q26 cover outstanding + Note 13 diluted equivalents
$excess = 0.0 # J: no unrestricted incremental cash beyond operating cushion
$opening = @{
    SepAssets = 19.870620; SepLiabilities = 14.058302; SepEquity = 5.812318
    SepDebtCarrying = 7.802917; SepDebtPrincipal = 7.8360; OpeningDebt = 8.2534
    FinancingObligation = 0.107301; FinancingCoupon = 0.064
    Cash = 1.059019; Segregated = 1.694088; Restricted = 0.149970
    ClientReceivables = 1.119673; BrokerReceivables = 0.110715; OtherReceivables = 1.323879
    Investments = 0.155287; OtherAssets = 2.424558; ClientPayables = 2.256906
    BrokerPayables = 0.217055; CommissionPayables = 0.403041
    AccountsPayable = 0.782312; OtherLiabilities = 2.596071
    PPE = 1.681641; Goodwill = 2.699747; Intang = 3.472226; AdvisorLoans = 3.979817
    Dividend = 0.0236; ParentCash = 0.044960; NonregulatedCash = 0.028323
    OperatingCashMinimum = 0.200
    CorporateAUA = 1.181; IndependentAUA = 0.3541; BrokerageAUA = 0.9845
}
$history = @(
    @{ Year = 2022; Debt = 2.843560; Equity = 2.167552 },
    @{ Year = 2023; Debt = 3.862665; Equity = 2.078979; Ebit = 1.631579; Adj = 0.0881; Tax = 0.262 },
    @{ Year = 2024; Debt = 5.622123; Equity = 2.930602; Ebit = 1.671073; Adj = 0.1095; Tax = 0.240 },
    @{ Year = 2025; Debt = 7.407433; Equity = 5.344485; Ebit = 1.552913; Adj = 0.7320; Tax = 0.249 },
    @{ Year = 'TTM'; Debt = 7.836; Equity = 5.812318; Ebit = 2.296016; Adj = 0.2722; Tax = 0.2601 }
)
# Q4 2026 whole-quarter as-if outlook, then time prorated for the 2026 stub.
# Cost amounts are anchored to the Q3 income bridge and Q4 guidance.
$q4 = @{
    Advisory = 2.89; Sales = 0.760; Trails = 0.510; ICA = 0.367; DCA = 0.142
    Sponsor = 0.400; IndependentFee = 0.035; Service = 0.179; Transactions = 0.082
    NetInterestOther = 0.060; PayoutRate = 0.884; Clearing = 0.052; Core = 0.565
    Promo = 0.088; SBC = 0.024; Reg = 0.008; Integration = 0.100; LoanAmort = 0.160
    PPEDep = 0.130; IntangAmort = 0.071413; Capex = 0.210; LoanCash = 0.260; Mna = 0.060
}
# Net credit disclosed at December 2025, FY26 usage is undisclosed. J take $4m.
$taxCredit = 0.004
$taxRate1 = 0.250
$taxRateLong = 0.255
# Q3 2026 investor deck, p. 20. Aggregated face amounts and coupons, S.
$icaMaturities = @(
    @{Year=2026; Amount=0.5; Yield=0.0405}, @{Year=2027; Amount=3.2; Yield=0.0425},
    @{Year=2028; Amount=6.8; Yield=0.0410}, @{Year=2029; Amount=3.9; Yield=0.0375},
    @{Year=2030; Amount=4.4; Yield=0.0380}, @{Year=2031; Amount=2.4; Yield=0.0425},
    @{Year=2032; Amount=1.7; Yield=0.0360}, @{Year=2033; Amount=1.0; Yield=0.0355}
)
$legacyAmort = @(0.281914,0.280217,0.273858,0.271381,0.265,0.255,0.240,0.225,0.205,0.185)
# Published DCA fee steps, archived issuer fee schedule. Q3 account count is
# inferred from $131.642m of quarterly DCA revenue at the $18/month tier.
$dcaFees = @(@{Min=0.0; Fee=0.0},@{Min=0.0150; Fee=10.0},@{Min=0.0175; Fee=11.25},
    @{Min=0.0200; Fee=12.50},@{Min=0.0225; Fee=13.50},@{Min=0.0250; Fee=14.50},
    @{Min=0.0275; Fee=15.50},@{Min=0.0300; Fee=16.50},@{Min=0.0325; Fee=17.25},
    @{Min=0.0350; Fee=18.00},@{Min=0.0375; Fee=18.75},@{Min=0.0400; Fee=19.50},
    @{Min=0.0425; Fee=20.25},@{Min=0.0450; Fee=21.00},@{Min=0.0475; Fee=21.75})
$dcaAccounts0 = 131.642 / (3 * 18.0) * 1.03 # millions; 3% post-Q3 blend J
# AUA drivers, percentages of opening AUA. J. Market shock in P2, then recovery.
$market = @(0.050,-0.217,0.190,0.130,0.085,0.065,0.059,0.051,0.044,0.040)
$policy = @(0.0455,0.0270,0.0290,0.0330,0.0350,0.0360,0.0350,0.0340,0.0340,0.0340)
$conversion = @(0.024,0.016,0.024,0.024,0.022,0.019,0.016,0.013,0.011,0.009)
$salesActivity = @(1.00,0.85,1.02,1.03,1.01,1.00,1.00,1.00,1.00,1.00)
$cashSorting = @(1.00,1.20,1.06,1.00,0.99,0.99,0.98,0.98,0.98,0.98)
$ordinaryCapex = @(0.036,0.034,0.033,0.032,0.031,0.0305,0.0300,0.0295,0.0295,0.0295)
$debtRates = @(0.0555,0.0558,0.0565,0.0565,0.0560,0.0555,0.0550,0.0550,0.0550,0.0550)
$debtSchedule = @(0.900,2.270,1.9334,1.250,0.400,0,0,0.500,1.000,0)
$scenarios = @(
    @{
        Id='A1'; Name='Platform Compounding'; Prob=0.50d; Size5=29; Size10=41; R=0.125
        Flow=@(0.040,0.037,0.048,0.049,0.044,0.033,0.028,0.024,0.018,0.013)
        Acquired=@(0.005,0.002,0.005,0.006,0.006,0.005,0.005,0.005,0.004,0.004)
        Promo=0.0150; AdvStart=0.00952; AdvEnd=0.00902; PayoutStart=0.883; PayoutMid=0.874; PayoutEnd=0.892
        BaseIcaShare=0.0155; Reprice=0.; DcaMult=1.; CoreElastic=0.42; CoreProductivity=0.007
        CorpFlow=0.76; MnaPrice=0.0040; PracticeSpend=0.044; LoanPremium=0.; CapexPremium=0.
        Integration=@(0.210,0.105,0.061,0.049,0.041,0.042,0.044,0.045,0.045,0.046)
        Spread=0.; PeakRegUse=0.22; SalesEnd=0.00271; TrailsEnd=0.00184; RetentionDrain=0.
    },
    @{
        Id='A2'; Name='Succession Expansion'; Prob=0.20d; Size5=34; Size10=56; R=0.145
        Flow=@(0.053,0.051,0.061,0.067,0.060,0.053,0.048,0.034,0.014,0.007)
        Acquired=@(0.015,0.010,0.022,0.026,0.023,0.021,0.019,0.015,0.008,0.004)
        Promo=0.0165; AdvStart=0.00955; AdvEnd=0.00918; PayoutStart=0.880; PayoutMid=0.864; PayoutEnd=0.879
        BaseIcaShare=0.0155; Reprice=0.; DcaMult=1.; CoreElastic=0.48; CoreProductivity=0.006
        CorpFlow=0.80; MnaPrice=0.0052; PracticeSpend=0.120; LoanPremium=0.00110; CapexPremium=0.0017
        Integration=@(0.250,0.162,0.156,0.167,0.163,0.149,0.140,0.130,0.115,0.095)
        Spread=0.0015; PeakRegUse=0.25; SalesEnd=0.00278; TrailsEnd=0.00187; RetentionDrain=0.
    },
    @{
        Id='A3'; Name='Portability Break'; Prob=0.15d; Size5=24; Size10=31; R=0
        Flow=@(0.019,0.004,0.009,0.004,-0.004,-0.006,-0.003,-0.001,0.003,0.006)
        Acquired=@(0.003,0.001,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002)
        Promo=0.0150; AdvStart=0.00940; AdvEnd=0.00828; PayoutStart=0.892; PayoutMid=0.896; PayoutEnd=0.911
        BaseIcaShare=0.0150; Reprice=0.; DcaMult=0.97; CoreElastic=0.33; CoreProductivity=0.014
        CorpFlow=0.64; MnaPrice=0.0040; PracticeSpend=0.026; LoanPremium=0.00050; CapexPremium=-0.0008
        Integration=@(0.215,0.122,0.075,0.051,0.041,0.036,0.036,0.036,0.036,0.036)
        Spread=0.004; PeakRegUse=0.26; SalesEnd=0.00259; TrailsEnd=0.00172; RetentionDrain=0.
    },
    @{
        Id='A4'; Name='Sweep Repricing'; Prob=0.10d; Size5=28; Size10=39; R=0.125
        Flow=@(0.040,0.037,0.048,0.049,0.044,0.033,0.028,0.024,0.018,0.013)
        Acquired=@(0.005,0.002,0.005,0.006,0.006,0.005,0.005,0.005,0.004,0.004)
        Promo=0.0150; AdvStart=0.00952; AdvEnd=0.00903; PayoutStart=0.883; PayoutMid=0.874; PayoutEnd=0.892
        BaseIcaShare=0.0155; Reprice=0.012; DcaMult=0.82; CoreElastic=0.42; CoreProductivity=0.007
        CorpFlow=0.76; MnaPrice=0.0040; PracticeSpend=0.044; LoanPremium=0.; CapexPremium=0.0006
        Integration=@(0.210,0.105,0.061,0.049,0.041,0.042,0.044,0.045,0.045,0.046)
        Spread=0.002; PeakRegUse=0.24; SalesEnd=0.00271; TrailsEnd=0.00184; RetentionDrain=0.
    },
    @{
        Id='A5'; Name='Integration Fracture'; Prob=0.04d; Size5=26; Size10=37; R=0
        Flow=@(0.005,0.020,0.032,0.034,0.033,0.029,0.024,0.021,0.016,0.012)
        Acquired=@(0.000,0.000,0.000,0.002,0.004,0.004,0.004,0.004,0.004,0.003)
        Promo=0.0155; AdvStart=0.00946; AdvEnd=0.00898; PayoutStart=0.890; PayoutMid=0.878; PayoutEnd=0.893
        BaseIcaShare=0.0152; Reprice=0.; DcaMult=0.98; CoreElastic=0.38; CoreProductivity=0.009
        CorpFlow=0.72; MnaPrice=0.0040; PracticeSpend=0.030; LoanPremium=-0.0004; CapexPremium=0.0002
        Integration=@(0.435,0.270,0.110,0.058,0.043,0.042,0.042,0.042,0.043,0.044)
        Spread=0.003; PeakRegUse=0.30; SalesEnd=0.00269; TrailsEnd=0.00180; RetentionDrain=0.110
    }
)
$distress = @{ Id='A6'; Name='Forced Restructuring'; Prob=0.01d; Period=3; Transferred=0.40; Price=0.0030
    LoanRecovery=0.23; PpeRecovery=0.25; NetOperatingRecovery=0.15; AdminAndClaims=0.65 }


