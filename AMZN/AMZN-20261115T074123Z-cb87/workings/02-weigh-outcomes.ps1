# Amazon weigh-stage probability and owner-cash-margin checks
# All margin inputs are percentages of revenue. They are scenario judgments
# grounded in the primary evidence documented in the weigh-stage report.

# Known-result decimal arithmetic control.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw "Decimal arithmetic test failed." }

# Starting-point normalization: remove the TTM pre-tax investment-mark bridge
# at a 20% tax rate, close to the 2025 consolidated effective tax rate. This is
# a judgment anchor, not a reported normalized result.
$ttmRevenue = [decimal]797455
$ttmNetIncome = [decimal]134779
$ttmPreTaxInvestmentMarks = [decimal]69536
$normalizationTaxRate = [decimal]'0.20'
$ttmDA = [decimal]79353
$ttmCapex = [decimal]215192
$ttmWCInvestment = [decimal]33037
$normalizedTTMNetIncome = [decimal]($ttmNetIncome - ($ttmPreTaxInvestmentMarks * (1 - $normalizationTaxRate)))
$normalizedTTMNIMargin = [decimal](100 * $normalizedTTMNetIncome / $ttmRevenue)
$normalizedOwnerCashBeforeBorrowing = [decimal]($normalizedTTMNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment)
$normalizedOwnerCashBeforeBorrowingMargin = [decimal](100 * $normalizedOwnerCashBeforeBorrowing / $ttmRevenue)

$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='AI platform scale'; Probability=[decimal]'0.30' },
    [pscustomobject]@{ ID='O2'; Name='Capacity digestion'; Probability=[decimal]'0.35' },
    [pscustomobject]@{ ID='O3'; Name='Cloud commoditization'; Probability=[decimal]'0.15' },
    [pscustomobject]@{ ID='O4'; Name='Regulatory unbundling'; Probability=[decimal]'0.12' },
    [pscustomobject]@{ ID='O5'; Name='Counterparty rupture'; Probability=[decimal]'0.08' }
)

$probabilitySum = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum, not 1." }

# Owner cash margin = normalized net income margin + D&A margin - capex margin
# - working-capital investment margin - other identified operating reinvestment
# margin + net-borrowing margin. Purchases of separately valued financial assets
# are excluded to prevent double counting in the later valuation.
$paths = @(
    [pscustomobject]@{ ID='O1'; Year=1;  NIMargin=[decimal]'11.0'; DAMargin=[decimal]'11.0'; CapexMargin=[decimal]'28.0'; WCMargin=[decimal]'2.0'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'8.0' },
    [pscustomobject]@{ ID='O1'; Year=5;  NIMargin=[decimal]'16.0'; DAMargin=[decimal]'13.0'; CapexMargin=[decimal]'16.0'; WCMargin=[decimal]'1.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },
    [pscustomobject]@{ ID='O1'; Year=10; NIMargin=[decimal]'18.0'; DAMargin=[decimal]'10.0'; CapexMargin=[decimal]'11.0'; WCMargin=[decimal]'1.0'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },

    [pscustomobject]@{ ID='O2'; Year=1;  NIMargin=[decimal]'10.5'; DAMargin=[decimal]'11.0'; CapexMargin=[decimal]'27.0'; WCMargin=[decimal]'2.0'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'8.0' },
    [pscustomobject]@{ ID='O2'; Year=5;  NIMargin=[decimal]'12.5'; DAMargin=[decimal]'12.0'; CapexMargin=[decimal]'15.0'; WCMargin=[decimal]'1.0'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },
    [pscustomobject]@{ ID='O2'; Year=10; NIMargin=[decimal]'13.0'; DAMargin=[decimal]'9.0';  CapexMargin=[decimal]'10.0'; WCMargin=[decimal]'0.8'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },

    [pscustomobject]@{ ID='O3'; Year=1;  NIMargin=[decimal]'9.0'; DAMargin=[decimal]'11.0'; CapexMargin=[decimal]'25.0'; WCMargin=[decimal]'1.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'8.0' },
    [pscustomobject]@{ ID='O3'; Year=5;  NIMargin=[decimal]'8.0'; DAMargin=[decimal]'10.0'; CapexMargin=[decimal]'11.0'; WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },
    [pscustomobject]@{ ID='O3'; Year=10; NIMargin=[decimal]'8.5'; DAMargin=[decimal]'8.0'; CapexMargin=[decimal]'8.5'; WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },

    [pscustomobject]@{ ID='O4'; Year=1;  NIMargin=[decimal]'8.0'; DAMargin=[decimal]'10.5'; CapexMargin=[decimal]'24.0'; WCMargin=[decimal]'1.0'; OtherMargin=[decimal]'1.0'; NetBorrowingMargin=[decimal]'6.0' },
    [pscustomobject]@{ ID='O4'; Year=5;  NIMargin=[decimal]'7.0'; DAMargin=[decimal]'9.0';  CapexMargin=[decimal]'9.5';  WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },
    [pscustomobject]@{ ID='O4'; Year=10; NIMargin=[decimal]'8.0'; DAMargin=[decimal]'7.5'; CapexMargin=[decimal]'8.0';  WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' },

    [pscustomobject]@{ ID='O5'; Year=1;  NIMargin=[decimal]'2.0'; DAMargin=[decimal]'12.0'; CapexMargin=[decimal]'22.0'; WCMargin=[decimal]'0.0'; OtherMargin=[decimal]'2.0'; NetBorrowingMargin=[decimal]'8.0' },
    [pscustomobject]@{ ID='O5'; Year=5;  NIMargin=[decimal]'7.0'; DAMargin=[decimal]'11.0'; CapexMargin=[decimal]'13.0'; WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'1.0' },
    [pscustomobject]@{ ID='O5'; Year=10; NIMargin=[decimal]'9.0'; DAMargin=[decimal]'8.5'; CapexMargin=[decimal]'9.0';  WCMargin=[decimal]'0.5'; OtherMargin=[decimal]'0.5'; NetBorrowingMargin=[decimal]'0.0' }
)

"OUTCOME PROBABILITIES"
$outcomes | Format-Table -AutoSize ID,Name,Probability
"Probability sum = {0:N9}" -f $probabilitySum

""
"STARTING-POINT NORMALIZATION (USD millions except margins)"
"Normalized TTM net income anchor = {0:N1}; margin = {1:N2}%" -f $normalizedTTMNetIncome,$normalizedTTMNIMargin
"Normalized TTM owner cash before borrowing and financial-asset purchases = {0:N1}; margin = {1:N2}%" -f $normalizedOwnerCashBeforeBorrowing,$normalizedOwnerCashBeforeBorrowingMargin

""
"OWNER-CASH-MARGIN PATHS (%)"
$results = $paths | ForEach-Object {
    $beforeBorrowing = [decimal]($_.NIMargin + $_.DAMargin - $_.CapexMargin - $_.WCMargin - $_.OtherMargin)
    $afterBorrowing = [decimal]($beforeBorrowing + $_.NetBorrowingMargin)
    [pscustomobject]@{
        ID=$_.ID
        Year=$_.Year
        NIMargin=$_.NIMargin
        DAMargin=$_.DAMargin
        CapexMargin=$_.CapexMargin
        WCMargin=$_.WCMargin
        OtherMargin=$_.OtherMargin
        NetBorrowingMargin=$_.NetBorrowingMargin
        OwnerCashBeforeBorrowing=$beforeBorrowing
        PolicyOwnerCashMargin=$afterBorrowing
    }
}
$results | Format-Table -AutoSize

""
"CHECKS"
"All probabilities are unconditional and sum exactly to one using decimal arithmetic."
"Policy owner-cash margin includes net borrowing; the before-borrowing column exposes operating funding dependence."
