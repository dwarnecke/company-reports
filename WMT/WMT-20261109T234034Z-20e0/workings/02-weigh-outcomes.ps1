# Walmart (WMT) weigh-stage checks
# Valuation date and all outcome inputs are stated here so the model stage can
# alter an assumption and rerun the arithmetic. Percentages are of net sales.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

# Known decimal-arithmetic test required by the analytical policy.
$known = [decimal]1.50 + [decimal]2.25
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }
"Decimal test: 1.50 + 2.25 = {0:N2}" -f $known

$valuationDate = [datetime]'2026-11-09'
''
'Twelve-month period ends (not fiscal years)'
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    'P{0}: {1:yyyy-MM-dd}' -f $_, $periodEnd
}

# Research-stage TTM baseline, USD millions.
$ttmNetSales = [decimal]728466
$ttmOwnerCashIncludingBorrowing = [decimal]13857
$ttmNetBorrowing = [decimal]6864
$ttmOwnerCashBeforeBorrowing = $ttmOwnerCashIncludingBorrowing - $ttmNetBorrowing

''
'TTM owner-cash reference'
'Including net borrowing: {0:N0}, or {1:N3}% of net sales' -f $ttmOwnerCashIncludingBorrowing, (Pct $ttmOwnerCashIncludingBorrowing $ttmNetSales)
'Before net borrowing:    {0:N0}, or {1:N3}% of net sales' -f $ttmOwnerCashBeforeBorrowing, (Pct $ttmOwnerCashBeforeBorrowing $ttmNetSales)

# October 2026 notes. The CAD/USD rate is the October 9, 2026 rate printed in
# Walmart's October 21 U.S. prospectus supplement: C$1.4269 = US$1.00.
$usdGrossNotes = [decimal]3000
$cadGrossNotes = [decimal]5000
$cadPerUsd = [decimal]1.4269
$usdEquivalentCadGross = $cadGrossNotes / $cadPerUsd
$grossNotesUsdEquivalent = $usdGrossNotes + $usdEquivalentCadGross
$usdNetProceeds = [decimal]2983.579345
$cadNetProceeds = [decimal]4975.860825
$netProceedsUsdEquivalent = $usdNetProceeds + ($cadNetProceeds / $cadPerUsd)

''
'October 2026 note issuance, USD millions except where stated'
'Gross: US${0:N0} + C${1:N0}; C$ tranche at filing FX = US${2:N3}; total = US${3:N3}' -f $usdGrossNotes, $cadGrossNotes, $usdEquivalentCadGross, $grossNotesUsdEquivalent
'Net proceeds translated at filing FX = US${0:N3}' -f $netProceedsUsdEquivalent
'Do not treat this as an equal increase in net debt: proceeds may refinance maturing debt.'

# Unconditional subjective probabilities. They are not empirical frequencies.
$probabilities = [ordered]@{
    O1 = [decimal]0.350
    O2 = [decimal]0.240
    O3 = [decimal]0.310
    O4 = [decimal]0.095
    O5 = [decimal]0.005
}
$probabilitySum = [decimal]0
$probabilities.Values | ForEach-Object { $probabilitySum += $_ }

''
'Outcome probabilities'
$probabilities.GetEnumerator() | ForEach-Object { '{0}: {1:P3}' -f $_.Key, $_.Value }
'Sum: {0:N12}' -f $probabilitySum
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}

# Period-10 economic ranges for the four non-default operating outcomes.
# Owner cash = normalized NI attributable to common + D&A - capex
#              - working-capital investment - other reinvestment + net borrowing.
# SBC is already expensed in net income and is not added back.
$economics = @(
    [ordered]@{ ID='O1'; Name='Platform compounding'; NILow=[decimal]3.3; NIHigh=[decimal]3.9; DALow=[decimal]1.9; DAHigh=[decimal]2.2; CapexLow=[decimal]3.0; CapexHigh=[decimal]3.5; WCLow=[decimal]-0.1; WCHigh=[decimal]0.1; OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]-0.1; BorrowHigh=[decimal]0.1 },
    [ordered]@{ ID='O2'; Name='Automation payoff'; NILow=[decimal]3.0; NIHigh=[decimal]3.5; DALow=[decimal]2.0; DAHigh=[decimal]2.3; CapexLow=[decimal]2.8; CapexHigh=[decimal]3.4; WCLow=[decimal]-0.1; WCHigh=[decimal]0.1; OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]-0.1; BorrowHigh=[decimal]0.1 },
    [ordered]@{ ID='O3'; Name='Retail resilience'; NILow=[decimal]2.5; NIHigh=[decimal]3.2; DALow=[decimal]1.9; DAHigh=[decimal]2.2; CapexLow=[decimal]2.8; CapexHigh=[decimal]3.5; WCLow=[decimal]-0.1; WCHigh=[decimal]0.2; OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]-0.1; BorrowHigh=[decimal]0.2 },
    [ordered]@{ ID='O4'; Name='Price-cost squeeze'; NILow=[decimal]1.2; NIHigh=[decimal]2.0; DALow=[decimal]2.0; DAHigh=[decimal]2.3; CapexLow=[decimal]3.5; CapexHigh=[decimal]4.2; WCLow=[decimal]0.1; WCHigh=[decimal]0.4; OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]0.3; BorrowHigh=[decimal]0.8 }
)

''
'Period-10 owner-cash margins (% of net sales)'
'ID  Name                    Low       High      Low before borrowing  High before borrowing'
foreach ($e in $economics) {
    $low = $e.NILow + $e.DALow - $e.CapexHigh - $e.WCHigh - $e.OtherHigh + $e.BorrowLow
    $high = $e.NIHigh + $e.DAHigh - $e.CapexLow - $e.WCLow - $e.OtherLow + $e.BorrowHigh
    $lowPreBorrow = $low - $e.BorrowLow
    $highPreBorrow = $high - $e.BorrowHigh
    '{0,-3} {1,-22} {2,8:N2}% {3,10:N2}% {4,20:N2}% {5,21:N2}%' -f $e.ID, $e.Name, $low, $high, $lowPreBorrow, $highPreBorrow
}

''
'These are outcome envelopes, not DCF schedules or fair values.'
