# SNDK Stage 02 (Weigh): probability, period, and owner-cash-margin checks
# Valuation date and all inputs are stated here so a later stage can revise and rerun them.

[decimal]$arithmeticCheck = [decimal]1 + [decimal]2
Write-Output ("Arithmetic check: 1 + 2 = {0} ({1})" -f $arithmeticCheck, $(if ($arithmeticCheck -eq 3) { 'PASS' } else { 'FAIL' }))

$valuationDate = [datetime]'2026-11-11'

# Research-stage trailing-twelve-month inputs, USD millions.
[decimal]$ttmRevenue = 28971
[decimal]$ttmNetIncome = 19422
[decimal]$ttmDA = 156
[decimal]$ttmCapex = 181
[decimal]$ttmWorkingCapitalInvestment = 1385
[decimal]$ttmOtherReinvestment = 433
[decimal]$ttmNetBorrowing = -1400

# One-quarter-forward revenue check using Q2 FY2027 guidance midpoint.
[decimal]$fy2026Revenue = 20248
[decimal]$q1fy2026Revenue = 2308
[decimal]$q3fy2026Revenue = 5950
[decimal]$q4fy2026Revenue = 8965
[decimal]$q2fy2027GuidanceLow = 12200
[decimal]$q2fy2027GuidanceHigh = 12600

# Latest disclosed NBM metrics, USD billions (Investor Day / Q1 FY2027 filing).
[decimal]$nbmFloorTCV = 93.9
[decimal]$nbmTotalGuarantees = 16.5
[decimal]$nbmRPO = 88.9
[decimal]$nbmRPOWithinTwelveMonthsPercent = 20

# Subjective unconditional probabilities. These are judgments from primary evidence,
# not empirical frequencies and not outputs of valuation or market prices.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Formal Restructuring'; Probability=[decimal]'0.01' },
    [pscustomobject]@{ ID='O2'; Name='Supply Fracture';       Probability=[decimal]'0.04' },
    [pscustomobject]@{ ID='O3'; Name='HBF Platform';          Probability=[decimal]'0.14' },
    [pscustomobject]@{ ID='O4'; Name='Competitive Displacement'; Probability=[decimal]'0.09' },
    [pscustomobject]@{ ID='O5'; Name='Contract Reset';        Probability=[decimal]'0.22' },
    [pscustomobject]@{ ID='O6'; Name='Contracted Incumbent';  Probability=[decimal]'0.50' }
)

# Mature/adverse-phase owner-cash-margin ranges, percentages of revenue.
# Policy bridge: normalized net income attributable to common + D&A - capex
# - working-capital investment - other identified reinvestment + net borrowing.
# Min uses the least favorable combination; max uses the most favorable combination.
# These are outcome-sizing judgments, not company guidance.
$economics = @(
    [pscustomobject]@{ ID='O1'; Phase='event year before liquidation'; NI_Min=-60; NI_Max=-10; DA_Min=1; DA_Max=4; Capex_Min=0; Capex_Max=5; WC_Min=-10; WC_Max=5; Other_Min=0; Other_Max=5; Borrow_Min=0; Borrow_Max=0 },
    [pscustomobject]@{ ID='O2'; Phase='P9-P10 supply break, incl. borrowing'; NI_Min=-25; NI_Max=0; DA_Min=2; DA_Max=4; Capex_Min=5; Capex_Max=12; WC_Min=-5; WC_Max=0; Other_Min=1; Other_Max=5; Borrow_Min=0; Borrow_Max=10 },
    [pscustomobject]@{ ID='O3'; Phase='P6-P10 commercial HBF'; NI_Min=38; NI_Max=55; DA_Min=1; DA_Max=2; Capex_Min=6; Capex_Max=10; WC_Min=2; WC_Max=5; Other_Min=2; Other_Max=5; Borrow_Min=0; Borrow_Max=0 },
    [pscustomobject]@{ ID='O4'; Phase='P6-P10 displaced portfolio'; NI_Min=0; NI_Max=12; DA_Min=2; DA_Max=4; Capex_Min=3; Capex_Max=6; WC_Min=-1; WC_Max=1; Other_Min=0.5; Other_Max=2; Borrow_Min=0; Borrow_Max=0 },
    [pscustomobject]@{ ID='O5'; Phase='P4-P10 normalized mid-cycle'; NI_Min=8; NI_Max=22; DA_Min=2; DA_Max=4; Capex_Min=4; Capex_Max=8; WC_Min=0; WC_Max=3; Other_Min=1; Other_Max=3; Borrow_Min=0; Borrow_Max=0 },
    [pscustomobject]@{ ID='O6'; Phase='P7-P10 renewed incumbent'; NI_Min=32; NI_Max=45; DA_Min=1; DA_Max=2; Capex_Min=4; Capex_Max=7; WC_Min=1; WC_Max=3; Other_Min=1; Other_Max=3; Borrow_Min=0; Borrow_Max=0 }
)

Write-Output ""
Write-Output "Twelve-month periods from valuation date"
$periodRows = foreach ($period in 1..10) {
    $start = $valuationDate.AddYears($period - 1)
    $endExclusive = $valuationDate.AddYears($period)
    [pscustomobject]@{
        Period = "P$period"
        Start = $start.ToString('yyyy-MM-dd')
        End = $endExclusive.AddDays(-1).ToString('yyyy-MM-dd')
    }
}
$periodRows | Format-Table -AutoSize

Write-Output ""
Write-Output "Probability check"
[decimal]$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
[decimal]$probabilityError = $probabilitySum - [decimal]1
if ($probabilityError -lt 0) { $probabilityError = -$probabilityError }
$outcomes | Format-Table ID, Name, Probability -AutoSize
Write-Output ("Sum={0}; absolute error={1}; tolerance 1e-9: {2}" -f $probabilitySum, $probabilityError, $(if ($probabilityError -le [decimal]'0.000000001') { 'PASS' } else { 'FAIL' }))

Write-Output ""
Write-Output "TTM unnormalized owner-cash bridge (USD millions)"
[decimal]$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
[decimal]$ttmOwnerCashMargin = $ttmOwnerCash / $ttmRevenue
[pscustomobject]@{
    Revenue = $ttmRevenue
    NetIncome = $ttmNetIncome
    PlusDA = $ttmDA
    LessCapex = $ttmCapex
    LessWorkingCapitalInvestment = $ttmWorkingCapitalInvestment
    LessOtherReinvestment = $ttmOtherReinvestment
    PlusNetBorrowing = $ttmNetBorrowing
    OwnerCash = $ttmOwnerCash
    OwnerCashMargin = ('{0:P2}' -f $ttmOwnerCashMargin)
} | Format-List
Write-Output "Warning: this is unnormalized; it includes the Nanya mark-to-market gain, abnormal tax-payable working-capital funding, and debt repayment."

Write-Output ""
Write-Output "One-quarter-forward revenue check (USD millions)"
[decimal]$q2fy2026Revenue = $fy2026Revenue - $q1fy2026Revenue - $q3fy2026Revenue - $q4fy2026Revenue
[decimal]$q2fy2027GuidanceMidpoint = ($q2fy2027GuidanceLow + $q2fy2027GuidanceHigh) / [decimal]2
[decimal]$forwardTTMRevenue = $ttmRevenue - $q2fy2026Revenue + $q2fy2027GuidanceMidpoint
[decimal]$forwardTTMGrowth = ($forwardTTMRevenue / $ttmRevenue) - [decimal]1
[pscustomobject]@{
    Q2FY2026_Derived = $q2fy2026Revenue
    Q2FY2027_GuidanceMidpoint = $q2fy2027GuidanceMidpoint
    ForwardTTM_Revenue = $forwardTTMRevenue
    GrowthVsCurrentTTM = ('{0:P2}' -f $forwardTTMGrowth)
} | Format-List

Write-Output ""
Write-Output "NBM coverage checks (USD billions)"
[decimal]$guaranteeToFloorTCV = $nbmTotalGuarantees / $nbmFloorTCV
[decimal]$rpoExpectedWithinTwelveMonths = $nbmRPO * ($nbmRPOWithinTwelveMonthsPercent / [decimal]100)
[pscustomobject]@{
    FloorTCV = $nbmFloorTCV
    TotalGuarantees = $nbmTotalGuarantees
    GuaranteeToFloorTCV = ('{0:P2}' -f $guaranteeToFloorTCV)
    RPO = $nbmRPO
    RPOExpectedWithinTwelveMonths = $rpoExpectedWithinTwelveMonths
} | Format-List

Write-Output ""
Write-Output "Outcome owner-cash-margin ranges"
$economicsOutput = foreach ($row in $economics) {
    [decimal]$minimum = [decimal]$row.NI_Min + [decimal]$row.DA_Min - [decimal]$row.Capex_Max - [decimal]$row.WC_Max - [decimal]$row.Other_Max + [decimal]$row.Borrow_Min
    [decimal]$maximum = [decimal]$row.NI_Max + [decimal]$row.DA_Max - [decimal]$row.Capex_Min - [decimal]$row.WC_Min - [decimal]$row.Other_Min + [decimal]$row.Borrow_Max
    [pscustomobject]@{
        ID = $row.ID
        Phase = $row.Phase
        FormulaMin = "{0}+{1}-{2}-{3}-{4}+{5}" -f $row.NI_Min,$row.DA_Min,$row.Capex_Max,$row.WC_Max,$row.Other_Max,$row.Borrow_Min
        OwnerCashMarginMin = ('{0:N1}%' -f $minimum)
        FormulaMax = "{0}+{1}-{2}-({3})-{4}+{5}" -f $row.NI_Max,$row.DA_Max,$row.Capex_Min,$row.WC_Min,$row.Other_Min,$row.Borrow_Max
        OwnerCashMarginMax = ('{0:N1}%' -f $maximum)
    }
}
$economicsOutput | Format-Table -AutoSize -Wrap

# O2 pre-financing maximum removes the 10 percentage points of assumed net borrowing.
$o2 = $economics | Where-Object ID -eq 'O2'
[decimal]$o2PreFinancingMaximum = [decimal]$o2.NI_Max + [decimal]$o2.DA_Max - [decimal]$o2.Capex_Min - [decimal]$o2.WC_Min - [decimal]$o2.Other_Min
Write-Output ("O2 pre-financing maximum owner-cash margin = {0:N1}%" -f $o2PreFinancingMaximum)
