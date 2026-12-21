# All money figures are USD billions, except diluted shares in millions. Input
# cells are estimates unless the comments identify them as filed observations.
$ValuationDate = [datetime]'2026-12-19'
$Treasury = 0.0498D
$EquityRiskPremium = 0.0462D
$DiscountRate = [double]($Treasury + $EquityRiskPremium)
$TerminalGrowth = 0.032
$DilutedShares = 533.84772
$MoatReturn = 0.11
$TaxRate = 0.250
$TaxRelief = @(0.090,0.070,0.045,0.025,0,0,0,0,0,0)
$CashTaxTimingPremium = @(0.045,0.030,0.015,0,0,0,0,0,0,0)
$MinorityProfitRate = 0.00050
$LastPeriod = 10
$AnchorPeriods = @(1,3,6,10)
$CyclePeriod = 3
$CycleRecoveryFraction = 0.22

# September 2026 10-Q balance sheet, Notes 1, 6, 8 and 10 and MD&A cash table.
$September = [ordered]@{
    TradeReceivables=3.826; OtherCurrentAssets=3.030; ContractCosts=1.056
    AvailableCash=0.193; UnavailableCash=0.352; RestrictedCash=0.068
    MerchantAdvances=0.350; SettlementAdvances=1.004; LocalAdvanceFunding=0.641
    Payables=4.435; CurrentContractLiabilities=0.751; LongContractLiabilities=0.263
    Property=3.367; CustomerIntangibles=4.274; OtherIntangibles=5.190; Goodwill=30.953
    OtherLongAssets=2.885; DeferredTaxLiability=1.434; OtherLongLiabilities=1.218
    SettlementAssets=16.339; SettlementLiabilities=16.339; Assets=72.587; TotalLiabilities=51.503
    Debt=27.063; TotalEquity=21.084; MinorityEquity=0.024
    Affiliates=1.122; MerchantAlliances=0.705; LendingJVs=0.096; MoneyPass=0.107; OtherInvestments=0.109
}
$InvestmentRecovery = @(0.75,0.65,0.85,0.65,0.70) # Portfolio fair value proxies, book x factor.
$SubsidiaryFinancingCost = 0.16548 # Note 10 weighted local rate, later reverts by scenario.
$StubAnnualQuarterDays = 92
$StubElapsedDays = 80
$StubRemainingDays = $StubAnnualQuarterDays - $StubElapsedDays
$StubFreeCash = 0.950
$StubDebtPaydown = 0.700
$StubOperatingInvestment = 0.050
$Q4RevenueFY26 = [ordered]@{ Small=1.820; Enterprise=0.600; Processing=0.260; Digital=0.960; Issuing=0.915; Banking=0.635; Postage=0.390 }
$ReportedNineMonths26 = [ordered]@{ Small=5.082; Enterprise=1.657; Processing=0.763; Digital=2.854; Issuing=2.393; Banking=1.741; Postage=1.025 }
$ReportedNineMonths25 = [ordered]@{ Small=5.109; Enterprise=1.669; Processing=0.824; Digital=2.985; Issuing=2.492; Banking=1.825; Postage=1.005 }
$ReportedFY25 = [ordered]@{ Small=6.795; Enterprise=2.256; Processing=1.089; Digital=3.945; Issuing=3.284; Banking=2.435; Postage=1.389 }
$FY27Q4ShareOfYear = 0.265
$StartingClover = 3.500 # FY26 estimated. FY25 observed 3.3, Investor Day slide 39.
$StartingCloverGPV = 350.0 # Q3 annualized observation was 368, not a full year number.
$StartingCloverVASShare = 0.24
$StartingCloverBusinessMix = @(0.85,0.06,0.09) # SMB, Enterprise, Processing, from slide 39.
$StartingAdvanceTotalRevenue = 0.390 # Combined gross advance revenue, estimate, excludes float/POS.
$StartingMerchantAdvanceYield = 0.30
$StartingSettlementAdvanceYield = 0.29
$AdvanceFundingRatio = $September.LocalAdvanceFunding / $September.SettlementAdvances
$NormalizedLocalFundingCost = 0.120
$StartingCostM = [ordered]@{ Personnel=0.144; Direct=0.360; Other=0.077; Allocated=0.081; DA=0.052 }
$StartingCostF = [ordered]@{ Personnel=0.227; Direct=0.081; Other=0.053; Allocated=0.187; DA=0.061 }
$CoreSharedCashCost = 0.43
$CorporateDAFirst = 1.00
$CorporateDATerminalRate = 0.048
$LegacyAmortization = @(1.05,0.82,0.66,0.52,0.40,0.29,0.20,0.13,0.08,0.04)
$OperatingCostInflation = 0.025
$CashFloorGrowth = 0.032
$FixedPersonnelRetention = 0.82 # Fixed component outlay elasticity to revenue growth above inflation.
$OtherReinvestmentStart = 0.004
$MerchantDirectCycleLoss = 0.0045
$FinancialCycleCost = 0.0025
$CycleSales = @{ Clover=-0.05; SMB=-0.05; Enterprise=-0.04; Processing=-0.03; Digital=-0.015; Issuing=-0.010; Banking=-0.004; Postage=-0.008 }
$FundedAdvanceCycleShock = 0.08
$AdvanceLossCycle = 0.028
$Maturity = @(1.803,3.452,3.000,2.988,3.106,0.880,2.200,2.219,1.000,0.738)
$MaturingCoupon = @(0.025,0.042,0.035,0.036,0.041,0.035,0.056,0.050,0.053,0.040)
$OpeningCorporateRate = 0.051
$NewDebtBaseRate = 0.061
$CycleCreditSpread = 0.004
$SBCShareOfRevenue = 0.019
$CovenantGuaranteeProxy = 0.262
$WorkingCapitalRatioAdjustments = [ordered]@{ Trade=0.0; Prepaid=0.0; Contracts=0.0; Payable=0.0; Deferred=0.0 }
$StartingLongNet = $September.OtherLongLiabilities + $September.DeferredTaxLiability
$Peer = @{ EBIT=0.635033; OpeningDebt=0.0; EndingDebt=0.040; OpeningEquity=2.130832; EndingEquity=2.051949; OpeningCash=.101953; EndingCash=.012056; EffectiveTax=(.150014/.652790) }

# Each growth vector corresponds to P1, P3 before the common cyclical haircut,
# P6 and P10. Merchant and core yield paths and headroom are scenario judgments.
# CostDeltas are permanent m/f direct-cost and m/f other-cost percentage-point changes.
# FeeYield is the annual relative change to realized Clover processing yield.
# The other business growth rates cover paid volume/units and net yield together.
$Scenario = [ordered]@{
    A=@{ Name='Installed Base Stabilizes'; Weight=0.40; Size=@(24.5,30.0); Right=1
        CloverLoc=@(.065,.067,.050,.023); CloverTicket=@(.029,.034,.033,.026); FeeYield=@(-.005,0,0,-.003); Attach=@(.020,.022,.018,.003)
        SMB=@(.008,.013,.025,.027); Enterprise=@(.037,.048,.041,.036); Processing=@(-.020,.017,.030,.028)
        Digital=@(.030,.041,.039,.035); Issuing=@(.032,.043,.037,.034); Banking=@(.018,.042,.045,.033)
        CostDeltas=@(-.009,-.002,-.005,-.004); Savings=.50; CapexEnd=@(.124,.127,.055); CapexBoost=.000; OtherEnd=.012; WC=.000; AdvanceScale=1.04; Spread=.000; Legal=0.0 }
    B=@{ Name='Integrated Commerce Wins'; Weight=0.20; Size=@(28.5,40.5); Right=1
        CloverLoc=@(.096,.123,.093,.035); CloverTicket=@(.030,.040,.036,.028); FeeYield=@(.001,.009,.009,-.001); Attach=@(.048,.065,.053,.011)
        SMB=@(.019,.032,.034,.031); Enterprise=@(.057,.079,.065,.043); Processing=@(.018,.067,.057,.037)
        Digital=@(.044,.067,.062,.043); Issuing=@(.048,.067,.052,.039); Banking=@(.045,.081,.068,.047)
        CostDeltas=@(-.009,-.003,-.008,-.006); Savings=.70; CapexEnd=@(.128,.130,.052); CapexBoost=.010; OtherEnd=.015; WC=.003; AdvanceScale=1.10; Spread=-.003; Legal=0.0 }
    C=@{ Name='Merchant Channels Defect'; Weight=0.15; Size=@(20.0,22.5); Right=1
        CloverLoc=@(-.018,-.068,-.020,.011); CloverTicket=@(.025,.026,.030,.029); FeeYield=@(-.025,-.070,-.030,-.005); Attach=@(-.005,-.020,.005,.005)
        SMB=@(-.034,-.060,-.012,.023); Enterprise=@(-.013,-.040,.009,.029); Processing=@(-.075,-.083,-.011,.027)
        Digital=@(.027,.034,.033,.033); Issuing=@(.029,.035,.032,.031); Banking=@(.017,.031,.032,.032)
        CostDeltas=@(.025,.000,.011,.000); Savings=.35; CapexEnd=@(.112,.124,.053); CapexBoost=-.009; OtherEnd=.009; WC=-.004; AdvanceScale=.90; Spread=.008; Legal=0.0 }
    D=@{ Name='Core Migration Losses'; Weight=0.15; Size=@(21.5,25.0); Right=0
        CloverLoc=@(.058,.060,.043,.024); CloverTicket=@(.029,.030,.030,.025); FeeYield=@(-.009,-.008,-.007,-.004); Attach=@(.013,.017,.015,.003)
        SMB=@(.002,.008,.021,.025); Enterprise=@(.030,.042,.039,.032); Processing=@(-.027,.009,.024,.027)
        Digital=@(-.006,-.039,-.013,.026); Issuing=@(.002,-.016,.008,.029); Banking=@(-.026,-.103,-.056,.021)
        CostDeltas=@(.000,.012,.001,.016); Savings=.37; CapexEnd=@(.123,.115,.054); CapexBoost=.002; OtherEnd=.010; WC=-.003; AdvanceScale=1.00; Spread=.010; Legal=0.0 }
    E=@{ Name='Alternative Rails Win'; Weight=0.05; Size=@(22.0,25.5); Right=1
        CloverLoc=@(.057,.051,.025,.024); CloverTicket=@(.027,.028,.028,.026); FeeYield=@(-.015,-.058,-.063,-.011); Attach=@(.005,.007,.010,.005)
        SMB=@(.000,-.028,-.035,.024); Enterprise=@(.024,-.030,-.032,.031); Processing=@(-.029,-.050,-.055,.023)
        Digital=@(.033,.037,.046,.038); Issuing=@(.018,.009,-.007,.025); Banking=@(.017,.032,.037,.032)
        CostDeltas=@(.006,.003,.005,.003); Savings=.45; CapexEnd=@(.120,.125,.054); CapexBoost=.003; OtherEnd=.011; WC=-.002; AdvanceScale=.91; Spread=.005; Legal=0.0 }
    F=@{ Name='Enforcement Remediation'; Weight=0.03; Size=@(22.5,27.5); Right=1
        CloverLoc=@(.031,.003,.046,.024); CloverTicket=@(.026,.029,.031,.026); FeeYield=@(-.018,-.018,-.006,-.004); Attach=@(.005,.004,.016,.005)
        SMB=@(-.010,-.024,.022,.026); Enterprise=@(.015,-.013,.031,.034); Processing=@(-.034,-.040,.024,.029)
        Digital=@(.019,.010,.035,.034); Issuing=@(.018,.008,.033,.032); Banking=@(.000,-.031,.030,.031)
        CostDeltas=@(.003,.003,.003,.003); Savings=.36; CapexEnd=@(.123,.125,.056); CapexBoost=.004; OtherEnd=.012; WC=.001; AdvanceScale=.97; Spread=.007; Legal=.35 }
}
$Workout = @{ ID='X'; Name='Creditor Led Workout'; Weight=.02; Period=3; EBITDA=4.15; Multiple=5.60; PreDefaultDeleveraging=.70; NewMoney=.30; ProcessCost=.55; GuaranteeClaim=.20; TransferableCash=.12; SeparatelyRealizableInvestments=.40 }
