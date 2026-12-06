$ErrorActionPreference = 'Stop'

# Stage 2 outcome inputs. Dollars are billions. These are operating-path
# judgments for the end of forecast year 10, not valuation results.
$outcomes = @(
    [ordered]@{ Id='O1'; Name='Integrated flywheel'; Probability=[decimal]0.28; SpaceRevenue=[decimal]15; ConnectivityRevenue=[decimal]150; SiRevenue=[decimal]400; NetIncomeMargin=[decimal]0.22; DandAMargin=[decimal]0.12; CapexMargin=[decimal]0.15; WcInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00; NetBorrowingMargin=[decimal]0.00 },
    [ordered]@{ Id='O2'; Name='Compute pivot'; Probability=[decimal]0.17; SpaceRevenue=[decimal]8; ConnectivityRevenue=[decimal]80; SiRevenue=[decimal]300; NetIncomeMargin=[decimal]0.18; DandAMargin=[decimal]0.11; CapexMargin=[decimal]0.14; WcInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00; NetBorrowingMargin=[decimal]0.00 },
    [ordered]@{ Id='O3'; Name='Connectivity anchor'; Probability=[decimal]0.30; SpaceRevenue=[decimal]12; ConnectivityRevenue=[decimal]120; SiRevenue=[decimal]35; NetIncomeMargin=[decimal]0.16; DandAMargin=[decimal]0.09; CapexMargin=[decimal]0.09; WcInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.00; NetBorrowingMargin=[decimal]0.00 },
    [ordered]@{ Id='O4'; Name='Capital overbuild'; Probability=[decimal]0.20; SpaceRevenue=[decimal]8; ConnectivityRevenue=[decimal]70; SiRevenue=[decimal]100; NetIncomeMargin=[decimal]0.02; DandAMargin=[decimal]0.15; CapexMargin=[decimal]0.18; WcInvestmentMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.01; NetBorrowingMargin=[decimal]0.00 },
    [ordered]@{ Id='O5'; Name='Balance-sheet break'; Probability=[decimal]0.05; SpaceRevenue=[decimal]0; ConnectivityRevenue=[decimal]0; SiRevenue=[decimal]0; NetIncomeMargin=[decimal]0; DandAMargin=[decimal]0; CapexMargin=[decimal]0; WcInvestmentMargin=[decimal]0; OtherReinvestmentMargin=[decimal]0; NetBorrowingMargin=[decimal]0 }
)

# Pre-restructuring trigger-year economics for O5.
$o5TriggerRevenue = [decimal]100
$o5NetIncomeMargin = [decimal]-0.08
$o5DandAMargin = [decimal]0.15
$o5CapexMargin = [decimal]0.25
$o5WcInvestmentMargin = [decimal]0.02
$o5OtherReinvestmentMargin = [decimal]0.00
$o5NetBorrowingMargin = [decimal]0.00

# Near-term funding cross-checks from the research baseline and Q3 guidance.
$nineMonthCapex2026 = [decimal]48.069
$q4CapexLow = [decimal]35
$q4CapexHigh = [decimal]40
$excessLiquidAssets = [decimal]65.152
$septemberCommitments = [decimal]37.840
$apolloLeasePrincipal = [decimal]40

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
}

Write-Output "Probability sum: $probabilitySum"
if ($probabilitySum -ne [decimal]1) {
    throw "Outcome probabilities do not sum exactly to 1."
}

$fullYearCapexLow = $nineMonthCapex2026 + $q4CapexLow
$fullYearCapexHigh = $nineMonthCapex2026 + $q4CapexHigh
$q4CapexShareOfExcessLow = $q4CapexLow / $excessLiquidAssets
$q4CapexShareOfExcessHigh = $q4CapexHigh / $excessLiquidAssets
$identifiedCommitmentsAndApollo = $septemberCommitments + $apolloLeasePrincipal
Write-Output ("2026 capex implied by guidance: {0} to {1}" -f $fullYearCapexLow, $fullYearCapexHigh)
Write-Output ("Q4 capex / research-stage excess liquid assets: {0:P2} to {1:P2}" -f $q4CapexShareOfExcessLow, $q4CapexShareOfExcessHigh)
Write-Output ("September unconditional commitments + contemplated Apollo lease principal: {0} (timing differs; not a current liability total)" -f $identifiedCommitmentsAndApollo)

Write-Output ""
Write-Output "Year-10 outcome economics (billions)"
foreach ($outcome in $outcomes | Where-Object { $_.Id -ne 'O5' }) {
    $revenue = $outcome.SpaceRevenue + $outcome.ConnectivityRevenue + $outcome.SiRevenue
    $ownerCashMargin = $outcome.NetIncomeMargin + $outcome.DandAMargin - $outcome.CapexMargin - $outcome.WcInvestmentMargin - $outcome.OtherReinvestmentMargin + $outcome.NetBorrowingMargin
    $ownerCashFlow = $revenue * $ownerCashMargin
    Write-Output ("{0} {1}: revenue {2} (Space {3}, Connectivity {4}, SI {5}); owner-cash margin {6:P2}; owner cash flow {7}" -f $outcome.Id, $outcome.Name, $revenue, $outcome.SpaceRevenue, $outcome.ConnectivityRevenue, $outcome.SiRevenue, $ownerCashMargin, $ownerCashFlow)
}

$o5OwnerCashMargin = $o5NetIncomeMargin + $o5DandAMargin - $o5CapexMargin - $o5WcInvestmentMargin - $o5OtherReinvestmentMargin + $o5NetBorrowingMargin
$o5OwnerCashFlow = $o5TriggerRevenue * $o5OwnerCashMargin
Write-Output ("O5 Balance-sheet break trigger year: revenue {0}; owner-cash margin {1:P2}; owner cash flow {2}; followed by restructuring rather than a going-concern year-10 endpoint" -f $o5TriggerRevenue, $o5OwnerCashMargin, $o5OwnerCashFlow)
