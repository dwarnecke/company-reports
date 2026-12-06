# Walmart weigh-stage probability and owner-cash-margin checks
# Percentages are percentages of revenue, not decimal fractions.
# Owner cash margin = net income margin + D&A - capex - working-capital
# investment - other reinvestment + net borrowing.

$knownArithmeticCheck = ([decimal]2 + [decimal]3) * [decimal]4
if ($knownArithmeticCheck -ne [decimal]20) { throw 'Decimal arithmetic check failed.' }
"DECIMAL ARITHMETIC CHECK: (2 + 3) * 4 = $knownArithmeticCheck"

$ttmRevenue = [decimal]735840
$ttmOwnerCash = [decimal]13804
$ttmNetBorrowing = [decimal]6864
$ttmOwnerCashMarginPct = [decimal]100 * $ttmOwnerCash / $ttmRevenue
$ttmPreBorrowingOwnerCashMarginPct = [decimal]100 * ($ttmOwnerCash - $ttmNetBorrowing) / $ttmRevenue
$ttmNetBorrowingPct = [decimal]100 * $ttmNetBorrowing / $ttmRevenue
"TTM mechanical owner cash margin = 100 * 13804 / 735840 = $([math]::Round([double]$ttmOwnerCashMarginPct, 3))%"
"TTM pre-borrowing owner cash margin = 100 * (13804 - 6864) / 735840 = $([math]::Round([double]$ttmPreBorrowingOwnerCashMarginPct, 3))%"
"TTM net borrowing / revenue = 100 * 6864 / 735840 = $([math]::Round([double]$ttmNetBorrowingPct, 3))%"

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform Flywheel'; Probability=[decimal]0.30
        EarlyNetIncome=[decimal]3.30; EarlyDA=[decimal]2.05; EarlyCapex=[decimal]3.85; EarlyWC=[decimal]0.00; EarlyOther=[decimal]0.05; EarlyNetBorrowing=[decimal]0.00
        MatureNetIncome=[decimal]3.70; MatureDA=[decimal]2.10; MatureCapex=[decimal]3.25; MatureWC=[decimal]0.00; MatureOther=[decimal]0.10; MatureNetBorrowing=[decimal]0.00
    },
    [pscustomobject]@{
        ID='O2'; Name='Store-Led Compounder'; Probability=[decimal]0.45
        EarlyNetIncome=[decimal]3.10; EarlyDA=[decimal]2.05; EarlyCapex=[decimal]3.80; EarlyWC=[decimal]0.00; EarlyOther=[decimal]0.05; EarlyNetBorrowing=[decimal]0.00
        MatureNetIncome=[decimal]3.20; MatureDA=[decimal]2.05; MatureCapex=[decimal]3.55; MatureWC=[decimal]0.00; MatureOther=[decimal]0.05; MatureNetBorrowing=[decimal]0.00
    },
    [pscustomobject]@{
        ID='O3'; Name='Price Defense'; Probability=[decimal]0.20
        EarlyNetIncome=[decimal]2.60; EarlyDA=[decimal]2.05; EarlyCapex=[decimal]3.90; EarlyWC=[decimal]0.05; EarlyOther=[decimal]0.05; EarlyNetBorrowing=[decimal]0.15
        MatureNetIncome=[decimal]2.55; MatureDA=[decimal]2.10; MatureCapex=[decimal]3.65; MatureWC=[decimal]0.05; MatureOther=[decimal]0.05; MatureNetBorrowing=[decimal]0.10
    },
    [pscustomobject]@{
        ID='O4'; Name='Omnichannel Retrenchment'; Probability=[decimal]0.05
        EarlyNetIncome=[decimal]1.50; EarlyDA=[decimal]2.10; EarlyCapex=[decimal]4.00; EarlyWC=[decimal]0.10; EarlyOther=[decimal]0.15; EarlyNetBorrowing=[decimal]0.40
        MatureNetIncome=[decimal]1.80; MatureDA=[decimal]2.20; MatureCapex=[decimal]3.85; MatureWC=[decimal]0.10; MatureOther=[decimal]0.10; MatureNetBorrowing=[decimal]0.40
    }
)

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

"PROBABILITY CHECK: $probabilitySum"
"OUTCOME OWNER-CASH-MARGIN MIDPOINT CHECKS"
$outcomes | ForEach-Object {
    $earlyMargin = $_.EarlyNetIncome + $_.EarlyDA - $_.EarlyCapex - $_.EarlyWC - $_.EarlyOther + $_.EarlyNetBorrowing
    $matureMargin = $_.MatureNetIncome + $_.MatureDA - $_.MatureCapex - $_.MatureWC - $_.MatureOther + $_.MatureNetBorrowing
    $maturePreBorrowing = $matureMargin - $_.MatureNetBorrowing
    [pscustomobject]@{
        ID=$_.ID
        Name=$_.Name
        Probability=$_.Probability
        EarlyOwnerCashMarginPct=$earlyMargin
        MatureOwnerCashMarginPct=$matureMargin
        MaturePreBorrowingOwnerCashMarginPct=$maturePreBorrowing
    }
} | Format-Table -AutoSize
