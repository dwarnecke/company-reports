# Alphabet Inc. (GOOGL) weigh-stage outcome checks.
# All operating-path inputs are percentages of revenue.
# Owner cash flow follows the required policy:
# normalized net income attributable to common + D&A - capex
# - working-capital investment - other identified reinvestment + net borrowing.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic smoke test.
$smoke = [decimal]7 / [decimal]2
if ($smoke -ne [decimal]3.5) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic smoke test: 7 / 2 = $smoke"

# FY2025 normalization anchor. This removes disclosed equity- and debt-security
# gains from pretax income and applies the reported effective tax rate. It does
# not normalize legal charges, so it is deliberately only an anchor.
$fy2025Revenue = [decimal]402836
$fy2025PretaxIncome = [decimal]158826
$fy2025EquityGain = [decimal]24080
$fy2025DebtGain = [decimal]540
$fy2025EffectiveTaxRate = [decimal]0.168
$fy2025NormalizedPretaxAnchor = $fy2025PretaxIncome - $fy2025EquityGain - $fy2025DebtGain
$fy2025NormalizedNIAnchor = $fy2025NormalizedPretaxAnchor * ([decimal]1 - $fy2025EffectiveTaxRate)
$fy2025NormalizedNIMargin = [decimal]100 * $fy2025NormalizedNIAnchor / $fy2025Revenue
Write-Output "FY2025 normalized-NI anchor (security gains removed, legal items not normalized):"
Write-Output "$fy2025NormalizedPretaxAnchor x (1 - $fy2025EffectiveTaxRate) = $fy2025NormalizedNIAnchor"
Write-Output "Normalized-NI anchor margin: $fy2025NormalizedNIMargin%"

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform Flywheel'; Probability=[decimal]0.25;
        EarlyNI=[decimal]28.0; EarlyDA=[decimal]9.0; EarlyCapex=[decimal]35.0;
        EarlyWC=[decimal]2.0; EarlyOther=[decimal]1.0; EarlyBorrowing=[decimal]4.0;
        MatureNI=[decimal]28.5; MatureDA=[decimal]9.0; MatureCapex=[decimal]15.0;
        MatureWC=[decimal]1.0; MatureOther=[decimal]0.5; MatureBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        ID='O2'; Name='Managed Migration'; Probability=[decimal]0.35;
        EarlyNI=[decimal]24.5; EarlyDA=[decimal]9.5; EarlyCapex=[decimal]38.0;
        EarlyWC=[decimal]2.0; EarlyOther=[decimal]1.0; EarlyBorrowing=[decimal]6.0;
        MatureNI=[decimal]25.0; MatureDA=[decimal]9.0; MatureCapex=[decimal]17.0;
        MatureWC=[decimal]1.0; MatureOther=[decimal]0.5; MatureBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        ID='O3'; Name='Cloud Offset'; Probability=[decimal]0.17;
        EarlyNI=[decimal]19.0; EarlyDA=[decimal]10.0; EarlyCapex=[decimal]36.0;
        EarlyWC=[decimal]2.0; EarlyOther=[decimal]1.0; EarlyBorrowing=[decimal]7.0;
        MatureNI=[decimal]21.0; MatureDA=[decimal]10.0; MatureCapex=[decimal]18.0;
        MatureWC=[decimal]1.5; MatureOther=[decimal]0.5; MatureBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        ID='O4'; Name='Search Subsidy'; Probability=[decimal]0.15;
        EarlyNI=[decimal]23.0; EarlyDA=[decimal]10.0; EarlyCapex=[decimal]42.0;
        EarlyWC=[decimal]3.0; EarlyOther=[decimal]1.0; EarlyBorrowing=[decimal]8.0;
        MatureNI=[decimal]22.0; MatureDA=[decimal]10.0; MatureCapex=[decimal]22.0;
        MatureWC=[decimal]1.0; MatureOther=[decimal]0.5; MatureBorrowing=[decimal]1.0
    },
    [pscustomobject]@{
        ID='O5'; Name='Dual Erosion'; Probability=[decimal]0.08;
        EarlyNI=[decimal]13.0; EarlyDA=[decimal]11.0; EarlyCapex=[decimal]39.0;
        EarlyWC=[decimal]3.0; EarlyOther=[decimal]2.0; EarlyBorrowing=[decimal]8.0;
        MatureNI=[decimal]16.0; MatureDA=[decimal]11.0; MatureCapex=[decimal]19.0;
        MatureWC=[decimal]1.5; MatureOther=[decimal]1.0; MatureBorrowing=[decimal]1.0
    }
)

$probabilitySum = [decimal]0
$result = foreach ($row in $outcomes) {
    $probabilitySum += $row.Probability
    $earlyPreFinance = $row.EarlyNI + $row.EarlyDA - $row.EarlyCapex - $row.EarlyWC - $row.EarlyOther
    $earlyOwnerCash = $earlyPreFinance + $row.EarlyBorrowing
    $maturePreFinance = $row.MatureNI + $row.MatureDA - $row.MatureCapex - $row.MatureWC - $row.MatureOther
    $matureOwnerCash = $maturePreFinance + $row.MatureBorrowing
    [pscustomobject]@{
        ID=$row.ID
        Name=$row.Name
        Probability=$row.Probability
        EarlyPreFinanceMargin=$earlyPreFinance
        EarlyOwnerCashMargin=$earlyOwnerCash
        MaturePreFinanceMargin=$maturePreFinance
        MatureOwnerCashMargin=$matureOwnerCash
    }
}

Write-Output "`nOutcome probability and owner-cash-margin check:"
$result | Format-Table -AutoSize
Write-Output "Probability sum: $probabilitySum"
if ([math]::Abs([double]($probabilitySum - [decimal]1.0)) -gt 1e-9) {
    throw "Probabilities do not sum to 1 within 1e-9."
}

Write-Output "`nOwner-cash bridge inputs (% of revenue):"
foreach ($row in $outcomes) {
    Write-Output ("{0} early: NI {1} + D&A {2} - capex {3} - WC {4} - other {5} + borrowing {6}" -f `
        $row.ID,$row.EarlyNI,$row.EarlyDA,$row.EarlyCapex,$row.EarlyWC,$row.EarlyOther,$row.EarlyBorrowing)
    Write-Output ("{0} mature: NI {1} + D&A {2} - capex {3} - WC {4} - other {5} + borrowing {6}" -f `
        $row.ID,$row.MatureNI,$row.MatureDA,$row.MatureCapex,$row.MatureWC,$row.MatureOther,$row.MatureBorrowing)
}
