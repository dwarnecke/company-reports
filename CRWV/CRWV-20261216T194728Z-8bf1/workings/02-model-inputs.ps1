# Dollar values are billions, MW values are expressed in gigawatts, and shares are billions.
$valuationDate = [datetime]'2026-12-16'
$treasuryYield = [decimal]0.0484
$equityRiskPremium = [decimal]0.0462
$growthInPerpetuity = [decimal]0.032
$moatReturn = [decimal]0.14
$shares = [decimal]0.681726612
$sepDebt = [decimal]47.505 + [decimal]0.649
$sepCashAndSecurities = [decimal]4.122 + [decimal]0.062
$sepRestrictedCash = [decimal]2.282
$sepEquity = [decimal]4.025
$minimumCash = [decimal]2.5
$netEquityReceipts = [decimal]2.9604 + [decimal]0.650
$q4ProjectDebt = [decimal]4.347
$q4OtherNetDebt = [decimal]1.50
$q4OldAssetCashDeployment = [decimal]11.8
$q4Placed = [decimal]38 - [decimal]6.8 - [decimal]9.4 - [decimal]14.5
$q4WipIncrease = [decimal]0.5
$q4CashFromCustomersNetOfOperatingSpendBeforeInterest = [decimal]5.5
$q4NetInterest = [decimal]1.10
$q4EstimatedTax = [decimal]0.025
$sepPPE = [decimal]56.778
$sepWIP = [decimal]9.339
$sepCustomerAdvances = [decimal]10.002 + [decimal]1.9
$q4AdvanceIncrease = [decimal]3.8
$sepTradeCapital = [decimal]0.9
$sepOperatingOther = [decimal]3.1
$q4Revenue = [decimal]13.150 - [decimal]8.314
$q4EndGW = [decimal]1.86
$q4Site = [decimal]0.270
$q4Engineering = [decimal]0.074
$q4Overhead = [decimal]0.050
$q4SBC = [decimal]0.038
$q4EBIT = [decimal]0.610
$q4ProjectCashReleased = [decimal]2.0
$unquotedStrategicSecurities = [decimal]0.356
$baseFederalNOL = [decimal]4.3
$federalTax = [decimal]0.21
$cashLeakage = [decimal]0.0025
$netMatureTax = [decimal]0.25
$labInterestLimit = [decimal]0.30
$realizableNolAnnualCap = [decimal]1.25
$termEconomicLife = [decimal]6
$physicalRefreshInterval = [decimal]6
$refreshCostByScenario = @{A=[decimal]28; B=[decimal]34; C=[decimal]25; D=[decimal]23; F=[decimal]28}
$projectLoanAdvance = [decimal]0.80
$baseRate = [decimal]0.079
$matureRate = [decimal]0.068
$newProjectRestrictedReserve = [decimal]0.025
$pastRpo = [decimal[]]@(4.73928,23,26.08872,25.5,25.024,13.4,10.2,4.348)
$historicalCohorts = @(
    @{ Net = [decimal]3.200; Remaining = [decimal]3.25 },
    @{ Net = [decimal]9.900; Remaining = [decimal]4.25 },
    @{ Net = [decimal]34.339; Remaining = [decimal]5.25 }
)

# Commissioned year-end GW. Contract price in billions per GW per year, before software.
# Reserve and spot enter only on available capacity after legacy allocations.
# Site cash cost is per average energized GW, and fixed site cost is in billions.
# Arrays run P1 to P10. B continues with ten more annual elements where needed.
$cases = [ordered]@{
    A = @{
        Name='Independent Capacity Supplier'; Prob=[decimal]0.35; Horizon=10; Fade=6; P5=60; P10=95
        GW='2.95 3.85 4.65 5.25 5.75 6.20 6.60 6.94 7.22 7.48'; Legacy='0.98 0.97 0.97 0.96 0.95 0.95 0.95'; BookYield='12.2 12.6 13.0 13.2 13.0 13.1 13.2 13.4 13.6 13.8'; Take='0.86 0.89 0.90 0.91 0.91 0.91 0.91 0.91 0.91 0.91'; Software='0.010 0.014 0.020 0.026 0.032 0.035 0.037 0.039 0.040 0.040'; SiteUnit='3.13 3.19 3.26 3.30 3.32 3.36 3.40 3.45 3.49 3.53'; SiteFixed='0.65 0.72 0.78 0.82 0.87 0.90 0.93 0.96 1.00 1.04'; BuildUnit='32 30 28 26 24 23 22 22 21 20'; Refresh='0.68 0.74 0.82 0.88 0.93 0.96 0.98 0.99 1 1'; Wip='10.7 10.8 10.6 10.0 9.5 9.2 8.8 8.6 8.4 8.3'; Advances='4.0 3.6 2.8 2.0 1.5 1.1 0.8 0.7 0.65 0.65'; Trade='0.104 0.100 0.096 0.090 0.085 0.080 0.075 0.071 0.068 0.065'; EngEnd=[decimal]0.064; OverEnd=[decimal]0.053; SBCEnd=[decimal]0.025; OtherEnd=[decimal]0.007
    }
    B = @{
        Name='Embedded Workflow Platform'; Prob=[decimal]0.20; Horizon=20; Fade=10; P5=90; P10=160
        GW='3.18 4.32 5.48 6.55 7.35 8.1 8.85 9.55 10.15 10.65 11.18 11.68 12.17 12.65 13.10 13.52 13.93 14.31 14.67 15.01'; Legacy='0.99 0.99 0.99 0.98 0.98 0.98 0.98'; BookYield='12.6 13.1 13.7 14.0 14.0 14.2 14.4 14.6 14.8 15.0 15.15 15.25 15.40 15.54 15.68 15.83 15.99 16.14 16.30 16.45'; Take='0.90 0.93 0.94 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95 0.95'; Software='0.015 0.028 0.043 0.060 0.080 0.092 0.104 0.115 0.125 0.135 0.139 0.143 0.147 0.151 0.155 0.158 0.161 0.164 0.167 0.170'; SiteUnit='3.15 3.21 3.25 3.28 3.30 3.33 3.36 3.40 3.44 3.48 3.53 3.58 3.63 3.68 3.73 3.79 3.85 3.91 3.97 4.03'; SiteFixed='0.68 0.78 0.90 1.02 1.16 1.28 1.40 1.51 1.63 1.75 1.84 1.93 2.02 2.10 2.17 2.24 2.30 2.36 2.42 2.48'; BuildUnit='32 30 28 26 25 24 23 22 22 21 21 20 20 20 20 19 19 19 19 19'; Refresh='0.70 0.78 0.84 0.89 0.94 0.96 0.98 1 1 1 1 1 1 1 1 1 1 1 1 1'; Wip='11.5 12.4 13.0 13.4 13.8 14.1 14.3 14.4 14.6 14.7 14.8 14.9 15.0 15.1 15.2 15.3 15.4 15.5 15.6 15.7'; Advances='5.0 4.8 4.2 3.8 3.4 3.0 2.5 2.2 2.0 1.9 1.85 1.80 1.75 1.70 1.65 1.60 1.55 1.50 1.50 1.50'; Trade='0.105 0.100 0.096 0.091 0.085 0.081 0.077 0.073 0.070 0.068 0.067 0.066 0.065 0.064 0.063 0.062 0.061 0.060 0.060 0.060'; EngEnd=[decimal]0.085; OverEnd=[decimal]0.066; SBCEnd=[decimal]0.031; OtherEnd=[decimal]0.012
    }
    C = @{
        Name='Hyperscaler Insourcing'; Prob=[decimal]0.20; Horizon=10; Fade=6; P5=37; P10=44
        GW='2.82 3.46 3.86 3.98 3.98 3.99 4.05 4.15 4.28 4.40'; Legacy='0.98 0.97 0.96 0.96 0.95 0.94 0.93'; BookYield='11.9 11.6 11.1 10.7 10.3 10.6 10.9 11.2 11.45 11.65'; Take='0.84 0.86 0.85 0.84 0.84 0.84 0.85 0.85 0.86 0.86'; Software='0.010 0.014 0.019 0.023 0.027 0.029 0.030 0.030 0.030 0.030'; SiteUnit='3.12 3.18 3.24 3.25 3.21 3.18 3.18 3.20 3.22 3.24'; SiteFixed='0.63 0.68 0.75 0.86 0.97 1.04 0.99 0.94 0.91 0.90'; BuildUnit='31 30 27 25 24 23 22 21 21 20'; Refresh='0.67 0.68 0.69 0.70 0.74 0.82 0.90 0.95 0.98 0.99'; Wip='9.9 9.6 8.7 7.5 6.4 5.7 5.2 5.0 4.8 4.8'; Advances='3.4 2.7 2.1 1.6 1.15 0.85 0.65 0.55 0.50 0.50'; Trade='0.110 0.105 0.104 0.100 0.095 0.092 0.090 0.088 0.085 0.084'; EngEnd=[decimal]0.069; OverEnd=[decimal]0.061; SBCEnd=[decimal]0.026; OtherEnd=[decimal]0.004
    }
    D = @{
        Name='Compute Demand Reset'; Prob=[decimal]0.05; Horizon=10; Fade=6; P5=28; P10=32
        GW='2.71 3.18 3.50 3.49 3.37 3.29 3.28 3.34 3.43 3.52'; Legacy='0.96 0.94 0.92 0.90 0.89 0.87 0.86'; BookYield='11.8 11.0 10.3 9.8 9.5 9.6 9.75 9.95 10.15 10.30'; Take='0.82 0.80 0.77 0.76 0.77 0.79 0.80 0.81 0.82 0.83'; Software='0.009 0.012 0.014 0.016 0.018 0.020 0.021 0.021 0.022 0.022'; SiteUnit='3.10 3.14 3.10 3.06 3.00 2.95 2.91 2.91 2.93 2.94'; SiteFixed='0.65 0.72 0.84 1.00 1.07 1.08 1.02 0.98 0.91 0.86'; BuildUnit='31 29 26 24 23 22 21 21 20 20'; Refresh='0.62 0.58 0.60 0.65 0.72 0.80 0.88 0.94 0.96 0.97'; Wip='9.6 8.8 7.5 6.2 5.0 4.3 3.9 3.7 3.6 3.6'; Advances='3.1 2.0 1.3 0.85 0.55 0.40 0.33 0.30 0.30 0.30'; Trade='0.115 0.112 0.110 0.109 0.105 0.102 0.100 0.098 0.096 0.094'; EngEnd=[decimal]0.064; OverEnd=[decimal]0.064; SBCEnd=[decimal]0.024; OtherEnd=[decimal]0.004
    }
    E = @{Name='Creditor Restructuring'; Prob=[decimal]0.15; Horizon=0}
    F = @{
        Name='Power Delivery Stall'; Prob=[decimal]0.05; Horizon=10; Fade=6; P5=43; P10=57
        GW='2.53 3.03 3.48 3.83 4.11 4.36 4.58 4.78 4.96 5.14'; Legacy='0.91 0.85 0.87 0.90 0.93 0.94 0.95'; BookYield='12.5 12.8 12.7 12.6 12.2 12.2 12.3 12.4 12.45 12.5'; Take='0.88 0.90 0.90 0.91 0.90 0.90 0.89 0.89 0.89 0.89'; Software='0.010 0.014 0.018 0.021 0.025 0.027 0.029 0.031 0.033 0.034'; SiteUnit='3.18 3.23 3.28 3.33 3.36 3.36 3.36 3.37 3.39 3.41'; SiteFixed='0.84 1.16 1.30 1.35 1.30 1.25 1.19 1.16 1.14 1.13'; BuildUnit='35 32 30 28 26 24 23 22 21 21'; Refresh='0.67 0.72 0.77 0.83 0.89 0.95 0.97 0.99 1 1'; Wip='11.8 13.0 13.0 12.1 10.7 9.5 8.6 8.1 7.8 7.6'; Advances='3.1 2.65 2.2 1.7 1.35 1.15 1.0 0.9 0.8 0.75'; Trade='0.118 0.114 0.110 0.105 0.100 0.096 0.092 0.088 0.085 0.082'; EngEnd=[decimal]0.069; OverEnd=[decimal]0.060; SBCEnd=[decimal]0.026; OtherEnd=[decimal]0.010
    }
}

# Public recovery case, consolidated collateral and obligations before legal-entity priority.
$recovery = [ordered]@{
    Unrestricted=7.0; Restricted=2.282; CollectableReceivables=3.4; GPUsAndOtherPPe=23.0
    SoftwareAndNoncore=1.4; ContractAssignmentAndGoingConcern=7.0
    CashAdminAndPriority=3.0; FundedDebtAndFinanceLeases=52.5; OtherClaims=7.5
}

# One-way tests set before searching new evidence. Each is an absolute multiplier or percentage point.
$rangeTests = [ordered]@{
    Price      = @{Low=[decimal]0.86; High=[decimal]1.12}
    SiteCost   = @{Low=[decimal]0.88; High=[decimal]1.18}
    BuildCost  = @{Low=[decimal]0.86; High=[decimal]1.22}
    Refresh    = @{Low=[decimal]0.83; High=[decimal]1.11}
    Refi       = @{Low=[decimal]0.057; High=[decimal]0.091}
    Capacity   = @{Low=[decimal]0.89; High=[decimal]1.12}
    Prepay     = @{Low=[decimal]0.58; High=[decimal]1.32}
    Legacy     = @{Low=[decimal]-0.10; High=[decimal]0.02}
    Life       = @{Low=[decimal]5; High=[decimal]7}
    Tax        = @{Low=[decimal]0.22; High=[decimal]0.29}
    Growth     = @{Low=[decimal]0.025; High=[decimal]0.04}
    MoatReturn = @{Low=[decimal]0.115; High=[decimal]0.18}
    MoatAttach = @{Low=[decimal]0.65; High=[decimal]1.24}
    Reserve    = @{Low=[decimal]-0.075; High=[decimal]0.03}
    SBC        = @{Low=[decimal]0.78; High=[decimal]1.25}
    Advance    = @{Low=[decimal]0.67; High=[decimal]0.85}
    NOL        = @{Low=[decimal]0; High=[decimal]2.5}
    OpeningCash = @{Low=[decimal]-3.4; High=[decimal]3.4}
    OtherSpend  = @{Low=[decimal]0.60; High=[decimal]1.80}
    Overheads   = @{Low=[decimal]0.82; High=[decimal]1.18}
}
