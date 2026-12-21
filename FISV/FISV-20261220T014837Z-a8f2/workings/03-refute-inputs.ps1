# Original scenario drivers are editable in 02-model-inputs.ps1.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Q3 2026 10-Q, Note 10, principal in USD billions and par coupon.
$Notes = @(
    @(1,.234,.05150), @(1,1,.02250), @(1,.569,.01125),
    @(2,.900,.05450), @(2,.852,.02875), @(2,.700,.05375), @(2,1,.04200),
    @(3,3,.03500),
    @(4,.850,.04750), @(4,1,.02650), @(4,.569,.01625), @(4,.569,.03750),
    @(5,1,.04550), @(5,.5,.05350), @(5,.91,.04500), @(5,.696,.03000),
    @(6,.880,.03500), @(7,.900,.05600), @(7,1.300,.05625),
    @(8,.750,.05450), @(8,.569,.04250), @(8,.900,.05150),
    @(9,1,.05250), @(10,.738,.04000)
)
# Q3 2026 10-Q, Note 18. Contract amortization already included in EBIT.
$MerchantContractAmortRatio = (.440-.386)/7.502
$FinancialContractAmortRatio = (.556-.430)/6.988
$ContractBalance = 1.056
$Q4UnderlyingEbit = @(.840,.990,-.622)

# G: bank-client service/security findings, not securities disclosure litigation.
# P1/P3/P6/P10. Exposure concentrated in Financial. No moat premium.
$SecurityCase = @{ Name='Service Trust Breaks'; Weight=.05; Size=@(20.5,24.5); Right=0
    CloverLoc=@(.056,.044,.045,.024); CloverTicket=@(.029,.031,.032,.026)
    FeeYield=@(-.008,-.010,-.006,-.003); Attach=@(.015,.015,.017,.003)
    SMB=@(.002,-.005,.020,.027); Enterprise=@(.028,.020,.033,.035); Processing=@(-.029,-.025,.025,.028)
    Digital=@(.008,-.065,-.002,.033); Issuing=@(.016,-.045,.012,.032); Banking=@(.003,-.072,-.015,.030)
    CostDeltas=@(.001,.006,.003,.008); Savings=.38; CapexEnd=@(.124,.128,.055)
    CapexBoost=.008; OtherEnd=.012; WC=.001; AdvanceScale=1.00; Spread=.011; Legal=.250
    Remediation=@(.100,.240,.075,.020) }
# H: material monetization after migration. The base includes duplicate cost
# shutdown and client retention. Signed sale cash is used to repay debt.
$SaleCaseWeight = .05
$SaleCash = .450
$SalePeriod = 2

# Fiscal-year earnings and revenue estimates are comparison inputs only.
# Dec 18 QDD estimates, reconciled to GNG and SWS, and GNG Q4 bridge.
$ConsensusAdjustedSales = @(19.520,20.155,20.915)
$ConsensusAdjustedEps = @(7.28,7.95,8.94)
$ConsensusQ4Sales = 5.13
$ConsensusQ4Eps = 1.93
# Rank-independent GAAP comparison data from SWS, rounded as published.
$ConsensusGAAPIncome = @(-3.8,2.8,3.1)
$ReportedGAAPIncomeNineMonths26 = -4.745
