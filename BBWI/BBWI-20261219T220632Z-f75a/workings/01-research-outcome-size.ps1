# USD billions. LTM sales and foreign sales from 2025 Form 10-K and Q3 2026 Form 10-Q.
$salesLTM = [decimal]7.193
$foreignLTM = [decimal]0.733
$fy19Sales = [decimal]5.405
$fy21Sales = [decimal]7.882
$fy23Sales = [decimal]7.429
$fy25Sales = [decimal]7.291
$marketNow = [decimal]30
$marketGrowth = [decimal]0.04
$industryComponents2025 = @([decimal]9.1, [decimal]7.5, [decimal]6.84, [decimal]3.2677)
# Judgment inputs include the effects of an intervening industry downturn.
$outcomes = @(
    @{ ID='A'; Probability=[decimal]0.30; Year5=[decimal]8.7; Year10=[decimal]11.2; USShareOfCompany=[decimal]0.85 },
    @{ ID='B'; Probability=[decimal]0.45; Year5=[decimal]7.0; Year10=[decimal]8.0; USShareOfCompany=[decimal]0.89 },
    @{ ID='C'; Probability=[decimal]0.20; Year5=[decimal]5.6; Year10=[decimal]5.4; USShareOfCompany=[decimal]0.88 },
    @{ ID='D'; Probability=[decimal]0.05 }
)
function Get-CompoundFactor([decimal]$annualFactor,[int]$years) {
    $totalFactor = [decimal]1
    for ($year=0; $year -lt $years; $year++) { $totalFactor *= $annualFactor }
    return $totalFactor
}
function Get-AnnualGrowthPct([decimal]$beginning,[decimal]$ending,[int]$years) {
    $low = [decimal]0
    $high = [decimal]2
    $target = $ending / $beginning
    for ($step=0; $step -lt 70; $step++) {
        $mid = ($low + $high) / 2
        if ((Get-CompoundFactor $mid $years) -lt $target) { $low = $mid } else { $high = $mid }
    }
    return [decimal]::Round(100 * (($low + $high) / 2 - 1), 2)
}
if ((Get-AnnualGrowthPct 100 121 2) -ne 10) { throw 'Annual growth calibration failed.' }
$probability = [decimal]0
foreach ($outcome in $outcomes) { $probability += $outcome.Probability }
if ($probability -ne 1) { throw 'Probabilities do not sum to 1.' }
$market10 = $marketNow * (Get-CompoundFactor (1 + $marketGrowth) 10)
$marketShareNow = 100 * ($salesLTM - $foreignLTM) / $marketNow
$observedCoverage = [decimal]0
foreach ($component in $industryComponents2025) { $observedCoverage += $component }
Write-Output "Market estimates, 2025 component subtotal: $observedCoverage bn. Current sizing: $marketNow bn. Year 10: $([decimal]::Round($market10,2)) bn. Current BBWI U.S. revenue-equivalent share: $([decimal]::Round($marketShareNow,1))%."
Write-Output "Reported fiscal sales CAGR FY19 to FY25: $(Get-AnnualGrowthPct $fy19Sales $fy25Sales 6)%. FY21 to FY25: $(Get-AnnualGrowthPct $fy21Sales $fy25Sales 4)%. FY23 to FY25: $(Get-AnnualGrowthPct $fy23Sales $fy25Sales 2)%."
Write-Output "Peer CAGR, Ulta FY15 to FY25: $(Get-AnnualGrowthPct 3.9241 12.3929 10)%. ELF FY21 to FY26: $(Get-AnnualGrowthPct 0.3181 1.636472 5)%."
$outcomeRows = foreach ($outcome in $outcomes) {
    if ($outcome.ContainsKey('Year5')) {
        [pscustomobject]@{
            ID=$outcome.ID; Probability=$outcome.Probability; P5=$outcome.Year5; P10=$outcome.Year10
            CAGR5=(Get-AnnualGrowthPct $salesLTM $outcome.Year5 5)
            CAGR10=(Get-AnnualGrowthPct $salesLTM $outcome.Year10 10)
            CAGR5to10=(Get-AnnualGrowthPct $outcome.Year5 $outcome.Year10 5)
            P10USNetSales=($outcome.Year10 * $outcome.USShareOfCompany)
            P10MarketSharePct=[decimal]::Round(100 * $outcome.Year10 * $outcome.USShareOfCompany / $market10, 1)
        }
    }
}
$outcomeRows | Format-Table -AutoSize
