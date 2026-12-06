# Micron Technology (MU) weigh-stage probability and owner-cash margin checks.
# Dollar inputs are USD millions. Outcome component inputs are representative
# through-cycle percentages of revenue for the later model stage, not DCF schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-answer decimal test.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw "Decimal arithmetic test failed" }
"Known test: (100 + 20 - 5) / 5 = $known"

# Research-stage FY2026 reported owner-cash bridge.
[decimal]$revenue = 133188
[decimal]$netIncome = 84969
[decimal]$da = 9503
[decimal]$netCapex = 27396
[decimal]$workingCapitalInvestment = 15375
[decimal]$otherReinvestment = 1050
[decimal]$netBorrowing = -10043
[decimal]$reportedOwnerCash = $netIncome + $da - $netCapex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
[decimal]$reportedOwnerCashMargin = [decimal]100 * $reportedOwnerCash / $revenue

"`nFY2026 reported owner-cash check:"
[pscustomobject]@{
    Revenue=$revenue
    NetIncome=$netIncome
    DA=$da
    NetCapex=$netCapex
    WorkingCapitalInvestment=$workingCapitalInvestment
    OtherReinvestment=$otherReinvestment
    NetBorrowing=$netBorrowing
    OwnerCash=$reportedOwnerCash
    OwnerCashMarginPct=[math]::Round($reportedOwnerCashMargin,2)
} | Format-List

# FY2023 trough comparison from the research-stage filing bridge; no separate
# non-marketable-equity reinvestment amount is included because none was identified.
[decimal]$fy2023Revenue = 15540
[decimal]$fy2023OwnerCash = -5833 + 7756 - 6966 - 2911 + 5955
[decimal]$fy2023OwnerCashMargin = [decimal]100 * $fy2023OwnerCash / $fy2023Revenue
"FY2023 trough owner cash before any unidentified other reinvestment: $fy2023OwnerCash ({0}% of revenue)" -f [math]::Round($fy2023OwnerCashMargin,2)

# Mutually exclusive unconditional outcomes. A major Micron-specific displacement
# is assigned to O4 first; O1-O3 are conditional on no such displacement.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Contracted scarcity'; Probability=[decimal]0.30
        NetIncomeMargin=[decimal]48; DAMargin=[decimal]8; NetCapexMargin=[decimal]18
        WCMargin=[decimal]2; OtherReinvestmentMargin=[decimal]1; NetBorrowingMargin=[decimal]0
    }
    [pscustomobject]@{
        ID='O2'; Name='Orderly normalization'; Probability=[decimal]0.45
        NetIncomeMargin=[decimal]28; DAMargin=[decimal]12; NetCapexMargin=[decimal]20
        WCMargin=[decimal]2; OtherReinvestmentMargin=[decimal]1; NetBorrowingMargin=[decimal]0
    }
    [pscustomobject]@{
        ID='O3'; Name='Contract unwind'; Probability=[decimal]0.17
        NetIncomeMargin=[decimal]-5; DAMargin=[decimal]20; NetCapexMargin=[decimal]25
        WCMargin=[decimal]-5; OtherReinvestmentMargin=[decimal]1; NetBorrowingMargin=[decimal]0
    }
    [pscustomobject]@{
        ID='O4'; Name='Micron displacement'; Probability=[decimal]0.08
        NetIncomeMargin=[decimal]5; DAMargin=[decimal]15; NetCapexMargin=[decimal]20
        WCMargin=[decimal]0; OtherReinvestmentMargin=[decimal]1; NetBorrowingMargin=[decimal]0
    }
)

[decimal]$probabilitySum = ($outcomes | Measure-Object Probability -Sum).Sum
[decimal]$tolerance = [decimal]0.000000001
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$tolerance) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

"`nOutcome probability and representative owner-cash margin checks:"
$checks = foreach ($x in $outcomes) {
    [decimal]$ownerCashMargin = $x.NetIncomeMargin + $x.DAMargin - $x.NetCapexMargin - $x.WCMargin - $x.OtherReinvestmentMargin + $x.NetBorrowingMargin
    [pscustomobject]@{
        ID=$x.ID
        Name=$x.Name
        Probability=$x.Probability
        NetIncomeMarginPct=$x.NetIncomeMargin
        DAMarginPct=$x.DAMargin
        NetCapexMarginPct=$x.NetCapexMargin
        WCInvestmentMarginPct=$x.WCMargin
        OtherReinvestmentMarginPct=$x.OtherReinvestmentMargin
        NetBorrowingMarginPct=$x.NetBorrowingMargin
        OwnerCashMarginPct=$ownerCashMargin
    }
}
$checks | Select-Object ID,Name,Probability,OwnerCashMarginPct | Format-Table -AutoSize
"`nRepresentative owner-cash component margins:"
$checks | ForEach-Object {
    "{0} {1}: NI {2}% + D&A {3}% - net capex {4}% - WC investment {5}% - other reinvestment {6}% + net borrowing {7}% = owner cash {8}%" -f `
        $_.ID,$_.Name,$_.NetIncomeMarginPct,$_.DAMarginPct,$_.NetCapexMarginPct,$_.WCInvestmentMarginPct,$_.OtherReinvestmentMarginPct,$_.NetBorrowingMarginPct,$_.OwnerCashMarginPct
}
"Probability sum: $probabilitySum"
