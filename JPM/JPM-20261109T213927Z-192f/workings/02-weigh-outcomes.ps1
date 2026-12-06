# JPM weigh-stage outcome checks. All amounts are USD millions unless stated.
# The figures below size outcome economics; they are not DCF schedules or fair values.

# Research-stage TTM baseline: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = [decimal]203153
    CommonNetIncome = [decimal]64527
    DA = [decimal]9896
    CapexProxy = [decimal]10306.5
    WorkingCapitalInvestmentProxy = [decimal]175139
    LongTermNetBorrowing = [decimal]40280
}
$baseline.OwnerCash = $baseline.CommonNetIncome + $baseline.DA - $baseline.CapexProxy - $baseline.WorkingCapitalInvestmentProxy + $baseline.LongTermNetBorrowing

# Subjective unconditional probabilities established from the evidence in the weigh report.
$probabilities = [ordered]@{
    O1_InvestmentFlywheel = [decimal]0.30
    O2_FranchiseCompounding = [decimal]0.47
    O3_MoatErosion = [decimal]0.12
    O4_CapitalReset = [decimal]0.10
    O5_ResolutionEvent = [decimal]0.01
}

# Twelve-month forecast periods counted from the valuation date, not fiscal year-ends.
$valuationDate = [datetime]'2026-11-09'

# Normalized owner-cash margins use the required bridge:
# common NI + D&A - capex - working-capital investment + long-term net borrowing.
# Each input below is a percentage of revenue. For a bank, reported working-capital
# cash flows are too volatile to extrapolate; the outcome inputs are explicit judgments.
$economics = @(
    [ordered]@{ID='O1';Name='Investment flywheel';CommonNIMargin=[decimal]0.310;DAMargin=[decimal]0.048;CapexMargin=[decimal]0.055;WCInvestmentMargin=[decimal]0.130;NetBorrowingMargin=[decimal]0.050},
    [ordered]@{ID='O2';Name='Franchise compounding';CommonNIMargin=[decimal]0.280;DAMargin=[decimal]0.048;CapexMargin=[decimal]0.054;WCInvestmentMargin=[decimal]0.120;NetBorrowingMargin=[decimal]0.030},
    [ordered]@{ID='O3';Name='Moat erosion';CommonNIMargin=[decimal]0.190;DAMargin=[decimal]0.048;CapexMargin=[decimal]0.052;WCInvestmentMargin=[decimal]0.090;NetBorrowingMargin=[decimal]0.010},
    [ordered]@{ID='O4S';Name='Capital reset - stress years';CommonNIMargin=[decimal]0.050;DAMargin=[decimal]0.048;CapexMargin=[decimal]0.050;WCInvestmentMargin=[decimal]0.200;NetBorrowingMargin=[decimal]0.050},
    [ordered]@{ID='O4R';Name='Capital reset - recovery years';CommonNIMargin=[decimal]0.250;DAMargin=[decimal]0.048;CapexMargin=[decimal]0.052;WCInvestmentMargin=[decimal]0.100;NetBorrowingMargin=[decimal]0.020}
)

"Baseline TTM margins"
foreach ($key in @('CommonNetIncome','DA','CapexProxy','WorkingCapitalInvestmentProxy','LongTermNetBorrowing','OwnerCash')) {
    "{0}={1:P3}" -f $key, ($baseline[$key] / $baseline.Revenue)
}

""
"Probability check"
$probabilitySum = [decimal]0
foreach ($key in $probabilities.Keys) {
    $probabilitySum += $probabilities[$key]
    "{0}={1:P2}" -f $key,$probabilities[$key]
}
"Sum={0:N9}" -f $probabilitySum
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum exactly to one." }

""
"Forecast period-end tests"
1..10 | ForEach-Object {
    "P{0}={1:yyyy-MM-dd}" -f $_,$valuationDate.AddYears($_)
}

""
"Normalized outcome owner-cash margins"
foreach ($e in $economics) {
    $ownerCashMargin = $e.CommonNIMargin + $e.DAMargin - $e.CapexMargin - $e.WCInvestmentMargin + $e.NetBorrowingMargin
    "{0}|{1}|CommonNI={2:P1}|D&A={3:P1}|Capex={4:P1}|WC={5:P1}|NetBorrowing={6:P1}|OwnerCash={7:P1}" -f $e.ID,$e.Name,$e.CommonNIMargin,$e.DAMargin,$e.CapexMargin,$e.WCInvestmentMargin,$e.NetBorrowingMargin,$ownerCashMargin
    $e.OwnerCashMargin = $ownerCashMargin
}

# A sizing check for O4 only: exactly two stress years and eight recovery years.
$o4TenYearAverage = (([decimal]2 * $economics[3].OwnerCashMargin) + ([decimal]8 * $economics[4].OwnerCashMargin)) / [decimal]10
"O4 two-stress/eight-recovery ten-year arithmetic average owner-cash margin={0:P1}" -f $o4TenYearAverage
