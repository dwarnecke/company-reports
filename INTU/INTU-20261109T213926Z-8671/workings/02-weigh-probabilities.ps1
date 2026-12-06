$ErrorActionPreference = 'Stop'

# Intuit weigh-stage reproducibility checks.
# Valuation date and baseline are from 01-research.md and Intuit's FY2026 Form 10-K.
# Percent inputs below are scenario-sizing judgments for the later model stage, not company guidance.

$valuationDate = [datetime]'2026-11-09'
$revenueFY26 = [decimal]21448
$netIncomeFY26 = [decimal]4566
$daFY26 = [decimal]846
$capexFY26 = [decimal]221
$wcInvestmentFY26 = [decimal]4
$loanBookReinvestmentFY26 = [decimal]292
$netBorrowingFY26 = [decimal]1692

$probabilities = @(
    [pscustomobject]@{ ID='A'; Name='Agentic expansion'; Probability=[decimal]0.170 },
    [pscustomobject]@{ ID='C'; Name='Platform compounding'; Probability=[decimal]0.480 },
    [pscustomobject]@{ ID='M'; Name='Franchise maturity'; Probability=[decimal]0.270 },
    [pscustomobject]@{ ID='E'; Name='Open-stack erosion'; Probability=[decimal]0.075 },
    [pscustomobject]@{ ID='D'; Name='Funding failure'; Probability=[decimal]0.005 }
)

# Central owner-cash-margin sizing uses the required bridge:
# net-income margin + D&A margin - capex margin - WC investment margin
# - other reinvestment margin + net-borrowing margin.
# SBC remains in net income and is never added back.
$economics = @(
    [pscustomobject]@{ ID='A'; NetIncome=[decimal]25.0; DA=[decimal]3.0; Capex=[decimal]1.2; WC=[decimal]1.0; OtherReinvestment=[decimal]3.0; NetBorrowing=[decimal]0.0; Range='21%-27%' },
    [pscustomobject]@{ ID='C'; NetIncome=[decimal]23.5; DA=[decimal]3.2; Capex=[decimal]1.2; WC=[decimal]0.7; OtherReinvestment=[decimal]2.2; NetBorrowing=[decimal]0.0; Range='19%-25%' },
    [pscustomobject]@{ ID='M'; NetIncome=[decimal]20.0; DA=[decimal]3.5; Capex=[decimal]1.0; WC=[decimal]0.2; OtherReinvestment=[decimal]1.0; NetBorrowing=[decimal]0.0; Range='17%-23%' },
    [pscustomobject]@{ ID='E'; NetIncome=[decimal]8.0; DA=[decimal]4.0; Capex=[decimal]1.5; WC=[decimal]-0.5; OtherReinvestment=[decimal]2.0; NetBorrowing=[decimal]0.0; Range='4%-14%' },
    [pscustomobject]@{ ID='D'; NetIncome=[decimal]-10.0; DA=[decimal]5.0; Capex=[decimal]0.5; WC=[decimal]-2.0; OtherReinvestment=[decimal]3.0; NetBorrowing=[decimal]-5.0; Range='negative before restructuring; recovery uncertain' }
)

"Known decimal test: (2 + 3) * 4 / 2 = $((([decimal]2 + [decimal]3) * [decimal]4) / [decimal]2)"
""
"Forecast periods are twelve-month periods from the valuation date, not fiscal years:"
1..10 | ForEach-Object {
    $start = $valuationDate.AddYears($_ - 1)
    $end = $valuationDate.AddYears($_).AddDays(-1)
    "P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $_,$start,$end
}

""
$probabilityTotal = ($probabilities | Measure-Object Probability -Sum).Sum
"Probability check:"
$probabilities | ForEach-Object { "{0} {1,-20} {2:P3}" -f $_.ID,$_.Name,$_.Probability }
"Total = {0:N9}" -f $probabilityTotal
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to 1 within 1e-9."
}

""
$fy26OwnerCashBeforeNetBorrowing = $netIncomeFY26 + $daFY26 - $capexFY26 - $wcInvestmentFY26 - $loanBookReinvestmentFY26
$fy26Margin = $fy26OwnerCashBeforeNetBorrowing / $revenueFY26 * [decimal]100
$fy26ReportedOwnerCash = $fy26OwnerCashBeforeNetBorrowing + $netBorrowingFY26
$fy26ReportedMargin = $fy26ReportedOwnerCash / $revenueFY26 * [decimal]100
"FY2026 owner-cash baseline:"
"Before net borrowing = {0} + {1} - {2} - {3} - {4} = {5}; margin = {6:N2}%" -f $netIncomeFY26,$daFY26,$capexFY26,$wcInvestmentFY26,$loanBookReinvestmentFY26,$fy26OwnerCashBeforeNetBorrowing,$fy26Margin
"Including reported net borrowing = {0} + {1} = {2}; margin = {3:N2}% (not a steady-state operating margin)" -f $fy26OwnerCashBeforeNetBorrowing,$netBorrowingFY26,$fy26ReportedOwnerCash,$fy26ReportedMargin

""
"Central outcome owner-cash-margin checks (percentage points):"
"ID  NI + D&A - capex - WC - other reinvestment + net borrowing = owner-cash margin; range"
foreach ($e in $economics) {
    $ownerCashMargin = $e.NetIncome + $e.DA - $e.Capex - $e.WC - $e.OtherReinvestment + $e.NetBorrowing
    "{0} {1,5:N1} + {2,3:N1} - {3,5:N1} - {4,4:N1} - {5,6:N1} + {6,5:N1} = {7,6:N1}%; {8}" -f $e.ID,$e.NetIncome,$e.DA,$e.Capex,$e.WC,$e.OtherReinvestment,$e.NetBorrowing,$ownerCashMargin,$e.Range
}
