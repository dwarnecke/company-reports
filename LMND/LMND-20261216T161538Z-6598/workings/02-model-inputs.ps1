# Amounts are USD millions. Each vector follows property, pet, auto, Europe, other.
$valuationDate = [datetime]'2026-12-16'
$treasury10 = 0.0484d
$equityRiskPremium = 0.0462d
$discountRate = $treasury10 + $equityRiskPremium
$shares = 89.725558d
$filing = @{
    Cash = 385.2d; Investments = 793.7d; RestrictedCash = 16d; RestrictedInvestments = 53.2d; RegulatedLiquidity = 869.2d
    PremiumReceivable = 561.2d; Recoverable = 121.2d; Prepaid = 118.7d; DAC = 18.4d; OtherAssets = 42d
    PPE = 21.8d; Intangibles = 8.1d; Goodwill = 19d; Claims = 321.2d; UEP = 748.2d; FundsHeld = 125.8d
    DeferredCommission = 30.2d; CededPayable = 35d; AdminLiabilities = 125.5d; Debt = 231.6d; Equity = 471.8d
    CarrierSurplus = 388.7d; ParentMinimum = 140d; TaxNol = 321d; Revenue9M = 888.5d; GEP9M = 1002.7d
    FY24Debt = 83.4d; FY25Debt = 158.1d; FY24Equity = 593.4d; FY25Equity = 533.6d; FY25Op = -143.6d
}
$quarter4 = @{
    GEP = 381d; Revenue = 344d; AdjEbitda = 7d; GrossLossRatio = 0.63d; LAE = 0.052d; CedingCommission = 0.25d
    Interest = 8.5d; InvestmentIncome = 10.6d; Fees = 14.4d; SBC = 24d; DA = 2.6d; Capex = 5.4d; Tax = 0.9d
    GrowthDraw = 45d; GrowthRepayment = 26d; CarrierCapitalChange = 20d; FloatChange = 25d; AdminFundingChange = 3d
}
$startingIfp = @(588d,648d,282d,88d,29.5d)
$initialPrice = @(236d,854d,2081d,196d,1193d)
$placed = @(.015d,.008d,0d,.25d,.85d)
$uepRate = @(.51d,.50d,.41d,.50d,.40d)
$acquisitionCost = @(145d,260d,560d,160d,195d)
$churn = @(.19d,.18d,.22d,.22d,.20d)
$initialLoss = @(.46d,.66d,.55d,.74d,.58d)
$baselinePrice = @(.076d,.063d,.036d,.045d,.04d)
$steadyPrice = @(.031d,.031d,.031d,.031d,.031d)
$p1Remainder = 15d / 365d
$q4Elapsed = 77d / 92d
$newDebtLimits = @(150d,250d)
$distress = @{ Year = 3; CarrierRealizations = 930d; PolicyholderAndRunoffClaims = 960d; ParentRealizations = 165d; OtherSeniorParentClaims = 15d }
$autoMileage = 10405d
$autoFixedShare = .40d
$autoAssistedDiscount = .50d
$initialAssistedMilesShare = .01d

# Screening inputs and ranges are one at a time. The initial values are preserved here.
$assumptions = [ordered]@{
    Loss = @{ Base = 0d; Low = -.025d; High = .035d; Scope = 'A B C E'; Note = 'additive mature attritional loss ratio on gross earned premium' }
    Catastrophe = @{ Base = .030d; Low = .020d; High = .045d; Scope = 'A B C E'; Note = 'mature gross catastrophe load before the capacity shock' }
    Lapse = @{ Base = 0d; Low = -.015d; High = .025d; Scope = 'A B C E'; Note = 'change in annual mature exposure lapse rates' }
    AssistedDiscount = @{ Base = $autoAssistedDiscount; Low = .30d; High = .60d; Scope = 'A B C E'; Note = 'assisted-mile discount applied to variable auto premium only' }
    InitialNonautoPrice = @{ Base = 0d; Low = -.012d; High = .009d; Scope = 'A B C E'; Note = 'change in initial nonauto price growth tapering to zero in period 10' }
    Acquisition = @{ Base = 1d; Low = .85d; High = 1.25d; Scope = 'A B C E'; Note = 'multiplier on per-product cost per gross add' }
    AutoScale = @{ Base = 1d; Low = .82d; High = 1.18d; Scope = 'A B'; Note = 'multiplier on auto net exposure growth through period 10' }
    Yield = @{ Base = .037d; Low = .031d; High = .045d; Scope = 'A B C E'; Note = 'recurring yield on operating insurance and liquidity assets' }
    Cession = @{ Base = 0d; Low = -.055d; High = .075d; Scope = 'A B C E'; Note = 'change to mature quota share percentage' }
    Capital = @{ Base = 0d; Low = -.060d; High = .100d; Scope = 'A B C E'; Note = 'change to insurance funding required per retained written premium' }
    PetGrowth = @{ Base = 1d; Low = .75d; High = 1.30d; Scope = 'A B C E'; Note = 'multiplier on pet exposure growth through period 10' }
    LAE = @{ Base = .049d; Low = .040d; High = .069d; Scope = 'A B C E'; Note = 'ultimate blended claims handling expense on gross earned premium' }
    StockComp = @{ Base = .020d; Low = .013d; High = .035d; Scope = 'A B C E'; Note = 'mature equity compensation expense to gross earned premium' }
    OperatingExpense = @{ Base = .090d; Low = .075d; High = .115d; Scope = 'A B C E'; Note = 'mature gross other underwriting expense before ceding reimbursements' }
    Overhead = @{ Base = 1d; Low = .80d; High = 1.25d; Scope = 'A B C E'; Note = 'multiplier on mature cash technology and administrative overhead' }
    Capex = @{ Base = .010d; Low = .007d; High = .015d; Scope = 'A B C E'; Note = 'mature cash capital spending to gross earned premium' }
    Growth = @{ Base = .031d; Low = .024d; High = .040d; Scope = 'A B C E'; Note = 'nominal perpetual growth rate' }
    Taxes = @{ Base = .245d; Low = .220d; High = .275d; Scope = 'A B C E'; Note = 'mature effective cash tax rate' }
    DebtRate = @{ Base = .085d; Low = .067d; High = .108d; Scope = 'A B C E'; Note = 'mature borrowing rate, before scenario spread' }
    MinimumCash = @{ Base = 140d; Low = 105d; High = 190d; Scope = 'A B C E'; Note = 'parent minimum operating liquidity' }
    NOL = @{ Base = 321d; Low = 200d; High = 395d; Scope = 'A B C E'; Note = 'opening federal NOL amount expected to be usable' }
    Recovery = @{ Base = 0d; Low = 0d; High = 35d; Scope = 'D'; Note = 'common cash recovery at period 3' }
}
$revisions = @{ AutoScale = .97d; Loss = .009d; Acquisition = 1.04d }

# P1 to P10 calendar drivers. Longer runs fade exposure growth to zero and price growth to g.
$cases = [ordered]@{
    A = @{ Name = 'Broadline Challenger'; Prob = .50d; Years = 20; Freeze = 7; Cede = .16d; Capital = .30d; Spread = 0d; Mix = .08d; LossShift = @(0d,0d,0d,0d,0d); Marketing = 1d; SBC = 0d
        Volume = @(
            ,@(.08d,.08d,.07d,.06d,.05d,.05d,.04d,.04d,.035d,.03d)
            ,@(.20d,.13d,.10d,.08d,.07d,.05d,.04d,.04d,.03d,.03d)
            ,@(.40d,.32d,.27d,.23d,.20d,.17d,.15d,.12d,.10d,.08d)
            ,@(.31d,.26d,.23d,.20d,.17d,.14d,.12d,.10d,.08d,.07d)
            ,@(.18d,.15d,.12d,.10d,.08d,.07d,.06d,.05d,.04d,.03d)) }
    B = @{ Name = 'Auto Distribution Breakout'; Prob = .20d; Years = 20; Freeze = 10; Cede = .15d; Capital = .32d; Spread = 0d; Mix = .22d; LossShift = @(-.008d,0d,-.027d,0d,0d); Marketing = .89d; SBC = .002d
        Volume = @(
            ,@(.12d,.11d,.10d,.09d,.08d,.07d,.06d,.05d,.05d,.04d)
            ,@(.23d,.15d,.11d,.09d,.07d,.05d,.04d,.04d,.03d,.03d)
            ,@(.62d,.55d,.50d,.47d,.43d,.37d,.32d,.27d,.22d,.16d)
            ,@(.32d,.28d,.23d,.19d,.16d,.14d,.12d,.10d,.08d,.07d)
            ,@(.19d,.16d,.12d,.10d,.08d,.07d,.06d,.05d,.04d,.03d)) }
    C = @{ Name = 'Capacity Retreat'; Prob = .20d; Years = 10; Freeze = 6; Cede = .275d; Capital = .37d; Spread = .012d; Mix = .055d; LossShift = @(-.020d,.008d,.007d,.01d,0d); Marketing = .80d; SBC = .004d
        Volume = @(
            ,@(.045d,-.20d,-.27d,-.12d,-.015d,.05d,.045d,.03d,.014d,.008d)
            ,@(.18d,.01d,0d,.06d,.07d,.10d,.075d,.05d,.020d,.012d)
            ,@(.29d,.02d,0d,.02d,.07d,.15d,.115d,.065d,.029d,.011d)
            ,@(.28d,.12d,.12d,.12d,.14d,.15d,.11d,.065d,.04d,.016d)
            ,@(.17d,.14d,.12d,.10d,.08d,.06d,.045d,.03d,.02d,.015d)) }
    D = @{ Name = 'Capital Failure'; Prob = .05d; Years = 0 }
    E = @{ Name = 'Liability Migration'; Prob = .05d; Years = 10; Freeze = 7; Cede = .19d; Capital = .31d; Spread = .004d; Mix = .49d; LossShift = @(.006d,0d,-.025d,0d,0d); Marketing = .99d; SBC = .002d
        Volume = @(
            ,@(.08d,.04d,-.015d,.01d,.02d,.10d,.085d,.060d,.025d,.013d)
            ,@(.22d,.06d,.025d,.055d,.065d,.15d,.12d,.080d,.031d,.017d)
            ,@(.40d,.15d,-.05d,-.02d,-.02d,-.06d,-.11d,-.13d,-.085d,-.03d)
            ,@(.30d,.26d,.22d,.19d,.16d,.13d,.10d,.072d,.042d,.02d)
            ,@(.18d,.15d,.12d,.10d,.08d,.065d,.05d,.035d,.025d,.015d)) }
}
