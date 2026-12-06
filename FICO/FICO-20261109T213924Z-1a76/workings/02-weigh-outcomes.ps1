$ErrorActionPreference = 'Stop'

# FICO weigh-stage calculations. Monetary inputs are USD millions.
# Sources: Fair Isaac FY2026 Form 10-K and Q4 FY2026 investor presentation.

$valuationDate = [datetimeoffset]'2026-11-09T15:58:46-06:00'

$revenue = [decimal]2534.873
$netIncome = [decimal]834.967
$da = [decimal]16.718
$capex = [decimal]37.690
$workingCapitalInvestment = [decimal]-51.216
$netBorrowing = [decimal]2210.000
$faceDebt = [decimal]5285.000
$interestExpense = [decimal]223.314

$scoresRevenue = [decimal]1652.222
$scoresOperatingIncome = [decimal]1489.862
$softwareRevenue = [decimal]882.651
$softwareOperatingIncome = [decimal]249.621
$platformArr = [decimal]452.600
$totalSoftwareArr = [decimal]850.900
$q4ScoresRevenue = [decimal]413.800
$q4TotalRevenue = [decimal]657.000
$q4MortgageShareOfScores = [decimal]0.58

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

Write-Output "Arithmetic control: 2 + 3 = $([decimal]2 + [decimal]3) (expected 5)"
Write-Output ''
Write-Output 'Forecast periods (twelve months from valuation date):'
foreach ($period in 1..10) {
    $start = $valuationDate.AddYears($period - 1)
    $end = $valuationDate.AddYears($period).AddDays(-1)
    Write-Output ('P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}' -f $period,$start,$end)
}

$ownerCashBeforeBorrowing = $netIncome + $da - $capex - $workingCapitalInvestment
$ownerCashAfterBorrowing = $ownerCashBeforeBorrowing + $netBorrowing
Write-Output ''
Write-Output 'Baseline financing and owner-cash bridge:'
Write-Output ('Owner cash before net borrowing: {0:N3}; margin: {1:N2}%' -f $ownerCashBeforeBorrowing,(Pct $ownerCashBeforeBorrowing $revenue))
Write-Output ('Owner cash after net borrowing: {0:N3}; margin: {1:N2}%' -f $ownerCashAfterBorrowing,(Pct $ownerCashAfterBorrowing $revenue))
Write-Output ('Face debt / pre-borrowing owner cash: {0:N2}x' -f ($faceDebt / $ownerCashBeforeBorrowing))
Write-Output ('Interest / pre-borrowing owner cash: {0:N2}%' -f (Pct $interestExpense $ownerCashBeforeBorrowing))

$scoresMargin = $scoresOperatingIncome / $scoresRevenue
$softwareMargin = $softwareOperatingIncome / $softwareRevenue
$tenPctScoresRevenue = [decimal]0.10 * $scoresRevenue
$tenPctScoresProfit = $tenPctScoresRevenue * $scoresMargin
$softwareRevenueNeededAtCurrentMargin = $tenPctScoresProfit / $softwareMargin
$softwareRevenueNeededAtFortyMargin = $tenPctScoresProfit / [decimal]0.40
$q4MortgageRevenue = $q4ScoresRevenue * $q4MortgageShareOfScores

Write-Output ''
Write-Output 'Mechanism sizing:'
Write-Output ('Q4 mortgage origination Scores revenue proxy: {0:N3}, or {1:N2}% of Q4 consolidated revenue' -f $q4MortgageRevenue,(Pct $q4MortgageRevenue $q4TotalRevenue))
Write-Output ('A 10% Scores revenue loss at the FY2026 segment margin removes revenue {0:N3} and operating profit {1:N3}' -f $tenPctScoresRevenue,$tenPctScoresProfit)
Write-Output ('Software revenue needed to replace that profit: {0:N3} at FY2026 Software margin; {1:N3} at a 40% margin' -f $softwareRevenueNeededAtCurrentMargin,$softwareRevenueNeededAtFortyMargin)
Write-Output ('Platform ARR / FY2026 revenue: {0:N2}%; total Software ARR / FY2026 revenue: {1:N2}%' -f (Pct $platformArr $revenue),(Pct $totalSoftwareArr $revenue))

$probabilities = [ordered]@{
    O1 = [decimal]0.18
    O2 = [decimal]0.44
    O3 = [decimal]0.18
    O4 = [decimal]0.17
    O5 = [decimal]0.03
}
$probabilitySum = [decimal]0
foreach ($value in $probabilities.Values) { $probabilitySum += $value }
Write-Output ''
Write-Output 'Unconditional probabilities:'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ('{0}: {1:N2}%' -f $entry.Key,([decimal]100 * $entry.Value))
}
Write-Output ('Sum: {0:N12} (difference from 1: {1:N12})' -f $probabilitySum,($probabilitySum - [decimal]1))

$economics = @(
    [pscustomobject]@{ ID='O1'; Name='Dual expansion'; LowMargin=[decimal]0.34; HighMargin=[decimal]0.40; Financing='P1 debt paydown; later buybacks from internally generated cash' }
    [pscustomobject]@{ ID='O2'; Name='Contracted durability'; LowMargin=[decimal]0.28; HighMargin=[decimal]0.35; Financing='Refinancing available; gradual debt reduction; no recurring net borrowing assumption' }
    [pscustomobject]@{ ID='O3'; Name='Software pivot'; LowMargin=[decimal]0.24; HighMargin=[decimal]0.32; Financing='Buybacks suspended while owner cash reduces debt; ordinary refinancing' }
    [pscustomobject]@{ ID='O4'; Name='Operating erosion'; LowMargin=[decimal]0.10; HighMargin=[decimal]0.24; Financing='Buybacks suspended; debt amortization consumes cash; higher-cost refinancing remains available' }
    [pscustomobject]@{ ID='O5'; Name='Financing distress'; LowMargin=[decimal]-0.10; HighMargin=[decimal]0.10; Financing='Refinancing or covenant relief unavailable; restructuring/default controls value path' }
)
Write-Output ''
Write-Output 'Outcome owner-cash margins before net borrowing (sizing ranges, not DCF forecasts):'
foreach ($row in $economics) {
    Write-Output ('{0} {1}: {2:N0}% to {3:N0}%; {4}' -f $row.ID,$row.Name,([decimal]100*$row.LowMargin),([decimal]100*$row.HighMargin),$row.Financing)
}

