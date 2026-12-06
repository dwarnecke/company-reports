# NFLX report-stage rounding and presentation checks.
# Monetary baseline inputs are USD billions; per-share inputs are USD.

$outcomes = @(
    [pscustomobject]@{ Name = 'Core Compounds'; Probability = [decimal]'0.45'; FairValue = [decimal]'73.47' }
    [pscustomobject]@{ Name = 'Ad Flywheel'; Probability = [decimal]'0.15'; FairValue = [decimal]'94.22' }
    [pscustomobject]@{ Name = 'Attention Ceiling'; Probability = [decimal]'0.25'; FairValue = [decimal]'46.70' }
    [pscustomobject]@{ Name = 'Moat Erosion'; Probability = [decimal]'0.10'; FairValue = [decimal]'27.96' }
    [pscustomobject]@{ Name = 'Funding Break'; Probability = [decimal]'0.05'; FairValue = [decimal]'0.00' }
)

$latestRegularClose = [decimal]'59.41'
$latestRegularCloseDate = '2026-11-25'
$fy2025Revenue = [decimal]'45.183036'
$fy2024Revenue = [decimal]'39.000966'
$fy2025OperatingIncome = [decimal]'13.326603'

$knownCheck = [decimal]100 / [decimal]4
if ($knownCheck -ne [decimal]25) { throw 'Known decimal check failed.' }

$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

$segmentGrowth = ($fy2025Revenue / $fy2024Revenue) - [decimal]1
$segmentMargin = $fy2025OperatingIncome / $fy2025Revenue
$quoteGap = $weightedFairValue - $latestRegularClose
$quoteGapPercent = ($weightedFairValue / $latestRegularClose) - [decimal]1

Write-Output "Known decimal check: $knownCheck"
Write-Output "Probability sum: $probabilitySum"
Write-Output "Weighted fair value from final table: $weightedFairValue"
Write-Output "Report-rounded weighted fair value: $([decimal]::Round($weightedFairValue, 0, [MidpointRounding]::AwayFromZero))"
Write-Output "Latest regular close ($latestRegularCloseDate): $latestRegularClose"
Write-Output "Report-rounded close: $([decimal]::Round($latestRegularClose, 0, [MidpointRounding]::AwayFromZero))"
Write-Output "Fair-value less close: $quoteGap"
Write-Output "Fair-value premium to close: $quoteGapPercent"
Write-Output "FY2025 segment revenue growth: $segmentGrowth"
Write-Output "FY2025 segment operating margin: $segmentMargin"
