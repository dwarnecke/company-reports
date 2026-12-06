$ErrorActionPreference = 'Stop'

# USD millions except reviewed per-share values.
$outcomes = @(
    @{Name='Standard Holds'; Probability=0.50d; Value=663.63d},
    @{Name='Lender Substitution'; Probability=0.40d; Value=350.67d},
    @{Name='Bureau Squeeze'; Probability=0.08d; Value=166.43d},
    @{Name='Financial Restructuring'; Probability=0.02d; Value=0d}
)
$theCompanyRevenue = 2534.873d
$segments = @(
    @{Name='Scores'; Revenue=1652.222d; Prior=1168.575d; Income=1489.862d},
    @{Name='Software'; Revenue=882.651d; Prior=822.294d; Income=249.621d}
)
$unallocated = 261.039d+185.457d+27.293d
$debtIncludingFinanceLeases = 5287.977d
$openingOperatingCapital = 1387.472d
# Market return judgment fixed before the quote. Financing is from Standard Holds.
$ordinaryRefinancingCost = 0.0735d
$equityClaimSpread = 0.0300d
$rateIncrement = 0.005d
# FinancialContent official regular-session close, November 30, 2026.
$regularSessionClose = 707.19d

$test = 121d
for ($i=0; $i -lt 2; $i++) { $test /= 1.1d }
if ($test -ne 100d) { throw 'Known decimal calculation failed.' }
$probability = 0d
$weighted = 0d
$rangeLow = $outcomes[0].Value
$rangeHigh = $rangeLow
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability*$outcome.Value
    $rangeLow = [Math]::Min($rangeLow,$outcome.Value)
    $rangeHigh = [Math]::Max($rangeHigh,$outcome.Value)
}
if ($probability -ne 1d -or [decimal]::Round($weighted,2) -ne 485.40d) {
    throw 'The reviewed table does not reconcile.'
}
$companyRate = $ordinaryRefinancingCost+$equityClaimSpread
$marketRate = [decimal]::Round($companyRate/$rateIncrement,0,[MidpointRounding]::AwayFromZero)*$rateIncrement
[pscustomobject]@{
    Probabilities=$probability; Weighted=$weighted; RangeLow=$rangeLow; RangeHigh=$rangeHigh;
    MarketRate=$marketRate; DebtShare=$debtIncludingFinanceLeases/$openingOperatingCapital;
    UnallocatedIncome=-$unallocated; Close=$regularSessionClose; CloseAboveRange=($regularSessionClose -gt $rangeHigh)
} | Format-List
foreach ($segment in $segments) {
    [pscustomobject]@{Segment=$segment.Name; Share=100d*$segment.Revenue/$theCompanyRevenue;
        Growth=100d*($segment.Revenue/$segment.Prior-1d); OperatingIncome=$segment.Income;
        Margin=100d*$segment.Income/$segment.Revenue}
}
