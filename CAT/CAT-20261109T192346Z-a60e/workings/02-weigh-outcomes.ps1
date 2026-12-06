# Caterpillar (CAT) weigh-stage calculations
# Units: USD millions except percentages and revenue indices.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    return (($numerator / $denominator) * (D '100'))
}
function Compound([decimal]$base, [decimal]$rate, [int]$periods) {
    $factor = D '1'
    1..$periods | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $base * $factor
}

# Decimal arithmetic self-test required by the analytical policy.
$selfTest = (D '100') / (D '4')
if ($selfTest -ne (D '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Research-stage trailing-twelve-month baseline.
$ttmRevenue = D '77773'
$ttmOwnerCashPreBorrowing = D '5940'
$ttmNetBorrowing = D '4022'
$ttmOwnerCashAfterBorrowing = D '9962'

$preBorrowMargin = Pct $ttmOwnerCashPreBorrowing $ttmRevenue
$netBorrowingMargin = Pct $ttmNetBorrowing $ttmRevenue
$afterBorrowMargin = Pct $ttmOwnerCashAfterBorrowing $ttmRevenue

"`nTTM owner-cash reference"
"Revenue | Owner cash before borrowing | Net borrowing | Owner cash after borrowing"
"$ttmRevenue | $ttmOwnerCashPreBorrowing | $ttmNetBorrowing | $ttmOwnerCashAfterBorrowing"
"Margin before borrowing = $('{0:N2}%' -f $preBorrowMargin)"
"Net borrowing / revenue = $('{0:N2}%' -f $netBorrowingMargin)"
"Margin after borrowing = $('{0:N2}%' -f $afterBorrowMargin)"

# Management's updated target is a 6%-9% enterprise sales CAGR from FY2024 through FY2030.
$fy2024Revenue = D '64809'
$targetLow2030 = Compound $fy2024Revenue (D '0.06') 6
$targetHigh2030 = Compound $fy2024Revenue (D '0.09') 6

"`nUpdated management target translation (not an adopted forecast)"
"FY2024 revenue = $fy2024Revenue"
"At 6% CAGR through FY2030 = $('{0:N0}' -f $targetLow2030)"
"At 9% CAGR through FY2030 = $('{0:N0}' -f $targetHigh2030)"

# Operating-path boundary calculations. These are outcome-sizing ranges, not DCF schedules.
# Periods are twelve-month periods from November 9, 2026.
$pathRanges = @(
    [pscustomobject]@{ID='O1'; Name='Power Platform'; P1to4Low=D '0.06'; P1to4High=D '0.09'; P5to10Low=D '0.04'; P5to10High=D '0.06'},
    [pscustomobject]@{ID='O2'; Name='Diversified Conversion'; P1to4Low=D '0.03'; P1to4High=D '0.06'; P5to10Low=D '0.02'; P5to10High=D '0.04'}
)

"`nRevenue range endpoints from TTM baseline"
"ID | P4 low | P4 high | P10 low | P10 high"
foreach ($path in $pathRanges) {
    $p4Low = Compound $ttmRevenue $path.P1to4Low 4
    $p4High = Compound $ttmRevenue $path.P1to4High 4
    $p10Low = Compound $p4Low $path.P5to10Low 6
    $p10High = Compound $p4High $path.P5to10High 6
    "$($path.ID) | $('{0:N0}' -f $p4Low) | $('{0:N0}' -f $p4High) | $('{0:N0}' -f $p10Low) | $('{0:N0}' -f $p10High)"
}

# Unconditional subjective outcome probabilities set from the evidence, not empirical frequencies.
$probabilities = [ordered]@{
    O1 = D '0.32'
    O2 = D '0.37'
    O3 = D '0.16'
    O4 = D '0.14'
    O5 = D '0.01'
}
$probabilitySum = ($probabilities.Values | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

"`nProbability check"
foreach ($entry in $probabilities.GetEnumerator()) {
    "$($entry.Key) | $('{0:N2}%' -f ($entry.Value * (D '100')))"
}
"Sum = $probabilitySum; tolerance test <= 1e-9 passed"

# Period-end dates for the observable partition tests.
$valuationDate = [datetime]'2026-11-09'
"`nPartition period ends"
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    "P$_ | $($periodEnd.ToString('yyyy-MM-dd'))"
}
