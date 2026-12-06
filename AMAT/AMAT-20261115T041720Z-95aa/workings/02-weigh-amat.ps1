$ErrorActionPreference = 'Stop'

# Applied Materials (AMAT) weigh-stage calculations.
# Percent inputs are percentages of revenue, not decimal fractions.

function OwnerCashMargin(
    [decimal]$NetIncomeMargin,
    [decimal]$DAMargin,
    [decimal]$CapexMargin,
    [decimal]$WorkingCapitalInvestmentMargin,
    [decimal]$OtherReinvestmentMargin,
    [decimal]$NetBorrowingMargin
) {
    return $NetIncomeMargin + $DAMargin - $CapexMargin -
        $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin +
        $NetBorrowingMargin
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }

# Required known-value decimal check.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic check failed' }
Write-Output "Decimal check: 10 / 4 = $known"

# Research-stage FY2026 reported baseline.
$revenue2021 = [decimal]23063
$revenue2026 = [decimal]34446
$ownerCash2026 = [decimal]5799
$reportedOwnerCashMargin = [decimal]100 * $ownerCash2026 / $revenue2026

# Five-year CAGR by repeated decimal multiplication check. [math]::Pow is used
# only to solve the displayed annual rate; the resulting rate is then rebuilt
# by repeated decimal multiplication to confirm the ending revenue.
$cagrDouble = [math]::Pow([double]($revenue2026 / $revenue2021), [double](1/5)) - 1
$cagr = [decimal]$cagrDouble
$factor = [decimal]1
1..5 | ForEach-Object { $factor = $factor * ([decimal]1 + $cagr) }
$rebuiltRevenue = $revenue2021 * $factor

Write-Output "`nBaseline cross-checks:"
Write-Output ("FY2026 reported owner-cash margin = 5799 / 34446 = {0}%" -f (F2 $reportedOwnerCashMargin))
Write-Output ("FY2021-FY2026 revenue CAGR = {0}%; rebuilt FY2026 revenue = {1}" -f (F2 ([decimal]100*$cagr)),(F2 $rebuiltRevenue))

# Unconditional subjective probabilities. These are judgments from primary
# evidence; the script verifies they sum to exactly one in decimal arithmetic.
$outcomes = @(
    [pscustomobject]@{ ID='W1'; Name='Co-innovation leadership'; Probability=[decimal]'0.28' },
    [pscustomobject]@{ ID='W2'; Name='Durable incumbency'; Probability=[decimal]'0.47' },
    [pscustomobject]@{ ID='W3'; Name='China localization'; Probability=[decimal]'0.16' },
    [pscustomobject]@{ ID='W4'; Name='Global displacement'; Probability=[decimal]'0.07' },
    [pscustomobject]@{ ID='W5'; Name='Compliance exclusion'; Probability=[decimal]'0.02' }
)

[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    Write-Output ("{0} {1}: {2}%" -f $outcome.ID,$outcome.Name,(F2 ([decimal]100*$outcome.Probability)))
}
Write-Output ("Probability total = {0}" -f $probabilityTotal)
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 0.000000001) {
    throw 'Outcome probabilities do not sum to one within 1e-9'
}

# Owner-cash margin bridge centers. Net income is already after interest, tax,
# minority claims, and SBC expense. SBC is not added back. Net borrowing is zero
# in every operating path; financing differences are handled by distributions
# and use of existing cash rather than by manufacturing artificial cash flow.
$bridges = @(
    [pscustomobject]@{ ID='W1'; Phase='capacity build'; NI=[decimal]33.0; DA=[decimal]1.5; Capex=[decimal]8.0; WC=[decimal]1.5; Other=[decimal]0.3; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W1'; Phase='mature'; NI=[decimal]33.0; DA=[decimal]1.5; Capex=[decimal]4.5; WC=[decimal]1.2; Other=[decimal]0.3; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W2'; Phase='capacity build'; NI=[decimal]27.5; DA=[decimal]1.5; Capex=[decimal]6.0; WC=[decimal]1.5; Other=[decimal]0.3; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W2'; Phase='mature'; NI=[decimal]27.5; DA=[decimal]1.5; Capex=[decimal]4.0; WC=[decimal]1.0; Other=[decimal]0.3; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W3'; Phase='transition'; NI=[decimal]20.0; DA=[decimal]1.5; Capex=[decimal]4.5; WC=[decimal]0.0; Other=[decimal]1.0; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W3'; Phase='mature'; NI=[decimal]22.0; DA=[decimal]1.5; Capex=[decimal]4.0; WC=[decimal]0.8; Other=[decimal]0.3; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W4'; Phase='transition'; NI=[decimal]16.0; DA=[decimal]1.5; Capex=[decimal]6.0; WC=[decimal]-0.5; Other=[decimal]1.0; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W4'; Phase='mature'; NI=[decimal]19.0; DA=[decimal]1.5; Capex=[decimal]4.5; WC=[decimal]0.5; Other=[decimal]0.5; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W5'; Phase='denial-order transition'; NI=[decimal]8.0; DA=[decimal]1.5; Capex=[decimal]4.0; WC=[decimal]-1.0; Other=[decimal]2.0; Debt=[decimal]0 },
    [pscustomobject]@{ ID='W5'; Phase='restricted recovery'; NI=[decimal]15.0; DA=[decimal]1.5; Capex=[decimal]4.0; WC=[decimal]0.5; Other=[decimal]1.0; Debt=[decimal]0 }
)

Write-Output "`nOwner-cash margin bridge centers (% of revenue):"
foreach ($b in $bridges) {
    $ocm = OwnerCashMargin $b.NI $b.DA $b.Capex $b.WC $b.Other $b.Debt
    Write-Output ("{0} {1}: {2} + {3} - {4} - {5} - {6} + {7} = {8}%" -f $b.ID,$b.Phase,$b.NI,$b.DA,$b.Capex,$b.WC,$b.Other,$b.Debt,(F2 $ocm))
}
