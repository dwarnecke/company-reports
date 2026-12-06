# All cash and shares are in USD billions and billions of shares, respectively.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]0.190684646
$valuationDate = [datetime]'2026-12-04'
# July 2026 Form 10-Q. Net other liabilities include operating leases, taxes
# and deferred compensation assets and obligations. Cash/debt exclude leases.
$july = @{
    Cash = [decimal]3.607669; Debt = [decimal]10.037360; GrossDebt = [decimal]10.110449
    Equity = [decimal]31.151379; AR = [decimal]1.318747; Inventory = [decimal]0.479129
    Prepaid = [decimal]1.238791; Payables = [decimal]1.480598; Deferred = [decimal]2.715109
    PPE = [decimal]0.749598; Intangibles = [decimal]11.458656; Goodwill = [decimal]26.834774
    OtherAssets = [decimal]2.038899; OtherLiabilities = [decimal]2.341817
    TtmRevenue = [decimal]9.416465; YtdRevenue = [decimal]7.161605
}
$bridge = @{
    Fiscal26Revenue = [decimal]9.715; Fiscal26CFO = [decimal]2.800
    YtdCFO = [decimal]2.298603; Fiscal26Capex = [decimal]0.225
    YtdCapex = [decimal]0.156089; ASR = [decimal]1.000; DebtPayments = [decimal]0.011057
    Fiscal27CFO = [decimal]3.600; Fiscal27Capex = [decimal]0.500
    AcquiredAmortQ4 = [decimal]0.401849; AcquiredAmortFY27 = [decimal]1.542106
    FY27Cutoff = [datetime]'2027-10-31'
}
# Five revenue drivers are EDA software, EDA hardware, analysis, IP fees, IP royalties.
$fiscal26Products = [decimal[]](4.290, 0.700, 2.980, 1.625, 0.120)
# Driver columns are net seat volume, EDA realization, hardware shipments,
# S&A paid usage, S&A realization, IP design wins, IP realization, royalty units.
$fiscal27Drivers = '11 3.8 12.4 10 3.4 13 3.5 8'
# Percent driver entries are base levels, including the year-three chip dip.
# The common royalty/quantity and hardware price conventions are documented in the report.
$growthPaths = [ordered]@{
    P = @(
        '12 4 18 12 3 19 5 35', '2 3 -12 6 2 -7 2 -12', '15 4.5 20 13 3 19 5 35',
        '15 4.5 14 12 3 19 4 38', '12 4 11 12 3 14 4 29', '10 4 10 10 3 11 4 25',
        '8 3.7 8 8 2.8 10 3 19', '6.8 3.5 7 7 2.5 8 3 15', '5.5 3.3 6 5.5 2.4 7 3 12',
        '5.2 3.1 6 5.2 2.2 6.2 2.8 11', '4.8 3 5.7 4.8 2.2 5.5 2.6 10',
        '4.4 2.8 5.4 4.4 2.1 4.9 2.5 9', '4 2.5 5 4 2.1 4.5 2.4 8',
        '3.6 2.3 4.8 3.6 2 4 2.3 7', '3.2 2.2 4.4 3.2 2 3.5 2.2 6',
        '2.8 2.1 4.1 2.8 2 3 2 5.4', '2.4 2.1 3.8 2.4 1.9 2.5 2 4.8',
        '2.1 2 3.5 2.1 1.8 2.1 1.9 4.2', '1.9 1.9 3.2 1.8 1.7 1.8 1.8 3.8',
        '1.5 1.8 3.0 1.5 1.7 1.6 1.7 3.3'
    )
    S = @(
        '8 2.6 11 8 2.5 11 2.5 13', '1.4 2 -15 4 2 -9 2 -14',
        '7.5 2.8 15 7 2.6 11 2.5 14', '7 2.7 10 7 2.4 9 2.5 13',
        '6.5 2.6 8 7 2.3 8 2.4 12', '6 2.5 7 6.5 2.2 7.5 2.2 11',
        '5.3 2.4 6.5 5.5 2.2 6.1 2.2 9', '4.4 2.3 5.8 4.5 2.1 4.9 2.1 8',
        '2.2 2.1 4 2.2 1.9 2.6 1.9 6'
    )
    A = @(
        '8 2.6 11 1 1 11 2.5 13', '1.4 2 -15 -6 -2 -9 2 -14',
        '7.5 2.8 15 -3 -3 11 2.5 14', '7 2.7 10 -2 0 9 2.5 13',
        '6.5 2.6 8 -2 0.5 8 2.4 12', '6 2.5 7 -2 0.5 7.5 2.2 11',
        '5.3 2.4 6.5 -1 0.5 6.1 2.2 9', '4.4 2.3 5.8 -0.4 0.8 4.9 2.1 8',
        '2.2 2.1 4 0.5 1 2.6 1.9 6'
    )
    I = @(
        '7.7 2.6 10 7.7 2.5 -8 -2 3', '1 2 -15 4 2 -18 -2 -20',
        '7.2 2.7 15 6.8 2.5 0 -1 0', '7 2.6 10 7 2.4 1 0 2',
        '6.4 2.5 8 6.8 2.3 1 0 2', '5.8 2.4 7 6.2 2.2 1 0.5 2',
        '5.1 2.3 6.5 5.2 2.2 1 0.7 3', '4.3 2.2 5.8 4.2 2.1 1 1 3',
        '2.2 2 4 2.2 1.9 1 1 3'
    )
    F = @(
        '1 -1.0 4 5.5 2.1 4 1 9', '-5 -2 -19 3 1.8 -12 1 -14',
        '2 -1 10 5 2.1 6 1 10', '3 0 7 5.2 2.1 5 1 9',
        '3.2 0.3 5 5 2 5 1 8', '3.2 0.4 4.8 4.5 2 4.5 1 7',
        '3.1 0.5 4.5 4 2 4 1 6', '2.8 0.7 4 3.4 1.8 3 1.4 6',
        '2.5 0.8 4 2.4 1.7 2.8 1.4 5'
    )
    G = @(
        '2 1.8 4 5 2 -1 1.5 7', '-5 1.1 -18 1.5 1.8 -19 1 -20',
        '6 2.2 12 6 2.4 8 2 11', '6 2.4 9 6 2.2 7 2 10',
        '6 2.4 7 6.8 2.2 7 2 10', '5.5 2.3 6.5 6.2 2.1 6.5 2 9',
        '4.9 2.2 6 5.3 2.1 5.5 2 8', '4 2.1 5.3 4.3 2 4.4 1.9 7',
        '2.2 2 4 2.3 1.8 2.6 1.8 5.5'
    )
}
# Historical categories are starting anchors for dimensionless operating cost ratios.
# Cost columns below are direct delivery (incl. rent), R&D, sales, and G&A, all
# excluding SBC and physical D&A. Corporate G&A is included once in allocation.
$startCost = @('10.2 26.4 11.8 5.1', '10 20.4 16 5.6', '19.5 27 9.5 5.5')
$endCost = @{
    P = @('11.3 25 10 4.5', '12.5 20 14.1 4.5', '19 27 9 4.5')
    S = @('10.4 27 11 5', '11 21.5 16 5.5', '21 29 10.3 5.5')
    A = @('10.4 27 11 5', '14.8 24.5 19.8 7.5', '21 29 10.3 5.5')
    I = @('10.5 27 11.2 5', '11 21.5 16 5.5', '24 33 12 6.2')
    F = @('12.9 30 13.2 6.2', '11.6 22 16.7 5.6', '22.8 30 11 5.8')
    G = @('11.7 28.2 12.2 6.1', '11.6 22 16.5 6', '23 30.5 11 6.1')
}
# Yearly delivery/transition cost as % of consolidated revenue, in addition to
# the milestone-adjusted segment cost ratios. Q4 pre-valuation charges sit in CFO.
$cyclicalCost = [decimal[]](0, 0.001, 0.015, 0.006, 0.002, 0, 0, 0, 0, 0)
$displacementCost = @{
    P = [decimal[]](0, 0.007, 0.008, 0.004, 0.001)
    S = [decimal[]](0, 0, 0, 0, 0)
    A = [decimal[]](0, 0.004, 0.009, 0.009, 0.004)
    I = [decimal[]](0, 0.006, 0.012, 0.007, 0.003)
    F = [decimal[]](0, 0.005, 0.013, 0.009, 0.004)
    G = [decimal[]](0, 0.006, 0.014, 0.010, 0.004)
}
$probability = [ordered]@{ P = 0.30; S = 0.35; A = 0.05; I = 0.10; F = 0.10; G = 0.08; D = 0.02 }
$names = @{ P = 'Integrated Platform'; S = 'Durable Franchises'; A = 'Solver Substitution'; I = 'IP Insourcing'; F = 'Workflow Displacement'; G = 'Market Fragmentation'; D = 'Financial Restructuring' }
$size = @{ P = 20,33; S = 14.8,21.8; A = 13.5,18.2; I = 13.5,19; F = 11.9,15.3; G = 13,18.5 }
$years = @{ P = 20; S = 10; A = 10; I = 10; F = 10; G = 10 }
$moatReturns = @{ P = [decimal]0.15; S = [decimal]0.13; A = [decimal]0.12; I = [decimal]0.12; F = [decimal]0.11; G = [decimal]0.12 }
$endSbc = @{ P = 0.066; S = 0.070; A = 0.074; I = 0.074; F = 0.080; G = 0.076 }
$endCapex = @{ P = 0.034; S = 0.030; A = 0.028; I = 0.030; F = 0.028; G = 0.030 }
$endDa = @{ P = 0.022; S = 0.020; A = 0.019; I = 0.020; F = 0.019; G = 0.020 }
# Working capital columns are receivables, inventory, prepaids, payables,
# deferred revenue. These are normalized operating ratios exclusive of cash.
$nwcEarly = '14.3 4.6 12 15.3 27.5'
$nwcMature = @{
    P = '14.8 4.5 10 14.8 25.5'; S = '13.6 4.1 10 15 27'; A = '14.3 4.3 10.2 14.6 26'
    I = '13.5 4.2 10.1 15 27'; F = '15.2 4.3 10.7 14.1 23'; G = '15.3 4.4 10.5 14.8 24.5'
}
# FY27 to FY30 derivative from filing, remaining $5.377bn distributed by useful life.
# Array is estimated acquisition-related GAAP amortization, first Dec-to-Dec year.
$ppaSchedule = [decimal[]](1.527, 1.383, 1.380, 1.340, 0.980, 0.940, 0.920, 0.760, 0.300, 0.062)
$ppaTail = [decimal]0.045
$annualTaxCredits = [decimal[]](0.040, 0.030, 0.020, 0.012, 0.008)
$distress = @{ Year = 3; Sale = [decimal]8.50; Cash = [decimal]0.75; Debt = [decimal]9.80; Priority = [decimal]1.25 }

# Tested parameters, one at a time. Revenue scalars apply to incremental growth,
# and the platform scalar applies to the excess of P's growth over S's growth.
$assumptions = [ordered]@{
    SeatGrowth = [decimal]0.95
    CostScale = [decimal]0.00
    Platform = [decimal]1.00
    TerminalGrowth = [decimal]0.0275
    MoatReturnShift = [decimal]0.00
    RestructuringCash = [decimal]0.075
    CapexShift = [decimal]0.00
    CashTax = [decimal]0.195
    Interest = [decimal]0.061
    NwcShift = [decimal]0
    Reserve = [decimal]1.050
    Trapped = [decimal]0.150
    PpaTaxShare = [decimal]0.050
}
$initialOverrides = @{ SeatGrowth = [decimal]1.00 }
$ranges = [ordered]@{
    SeatGrowth = @([decimal]0.65, [decimal]1.25)
    CostScale = @([decimal]-0.036, [decimal]0.027)
    Platform = @([decimal]0.70, [decimal]1.22)
    TerminalGrowth = @([decimal]0.022, [decimal]0.035)
    MoatReturnShift = @([decimal]-0.030, [decimal]0.035)
    RestructuringCash = @([decimal]0.050, [decimal]0.130)
    CapexShift = @([decimal]-0.010, [decimal]0.014)
    CashTax = @([decimal]0.175, [decimal]0.230)
    Interest = @([decimal]0.052, [decimal]0.070)
    NwcShift = @([decimal]-0.040, [decimal]0.060)
    Reserve = @([decimal]0.800, [decimal]1.500)
    Trapped = @([decimal]0.000, [decimal]0.400)
    PpaTaxShare = @([decimal]0, [decimal]0.20)
}
