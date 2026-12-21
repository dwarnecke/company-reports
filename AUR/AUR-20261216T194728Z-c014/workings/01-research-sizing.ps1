$ErrorActionPreference = 'Stop'
$trailingRevenueUSDm = [decimal]7
$fy2025RevenueUSDm = [decimal]3
$nineMonths2026RevenueUSDm = [decimal]6
$nineMonths2025RevenueUSDm = [decimal]2
$todayFreightPricePerMileProxy = [decimal]2
$baseFreightSpendUSDbn = [decimal]936.4
$baseFreightSpendYear = 2025
$nominalSpendGrowth = [decimal]0.03
$baseCombinationMilesBn = [decimal]192.520
$baseCombinationMilesYear = 2024
$combinationMilesGrowth = [decimal]0.013
$valuationYear = 2026
$cycleMultipliers = [ordered]@{ IndustryVolume=0.85; ForHireLinehaulYield=0.8694 }
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.30; Trucks5=20000; Miles5=230000; Yield5=[decimal]0.82; Trucks10=65000; Miles10=235000; Yield10=[decimal]0.80 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.35; Trucks5=10000; Miles5=210000; Yield5=[decimal]0.69; Trucks10=32000; Miles10=205000; Yield10=[decimal]0.61 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.20; Trucks5=5000; Miles5=195000; Yield5=[decimal]0.83; Trucks10=12000; Miles10=195000; Yield10=[decimal]0.82 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.15; Trucks5=0; Miles5=0; Yield5=[decimal]0; Trucks10=0; Miles10=0; Yield10=[decimal]0 }
)

function Get-Power([decimal]$factor,[int]$years) {
    $result = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $result *= $factor }
    return $result
}

function Get-AnnualGrowth([decimal]$start,[decimal]$end,[int]$years) {
    $ratio = $end / $start
    $low = [decimal]0
    $high = [decimal]1
    while ((Get-Power $high $years) -lt $ratio) { $high *= 2 }
    for ($step = 0; $step -lt 100; $step++) {
        $middle = ($low + $high) / 2
        if ((Get-Power $middle $years) -lt $ratio) { $low = $middle } else { $high = $middle }
    }
    return ($low + $high) / 2 - 1
}

if ((Get-Power 1.1 2) -ne [decimal]1.21 -or [decimal]::Round((Get-AnnualGrowth 100 121 2),8) -ne [decimal]0.1) {
    throw 'Known compound growth check failed.'
}

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

$todaySpend = $baseFreightSpendUSDbn * (Get-Power (1 + $nominalSpendGrowth) ($valuationYear - $baseFreightSpendYear))
$period10Spend = $baseFreightSpendUSDbn * (Get-Power (1 + $nominalSpendGrowth) ($valuationYear + 10 - $baseFreightSpendYear))
$todayMiles = $baseCombinationMilesBn * (Get-Power (1 + $combinationMilesGrowth) ($valuationYear - $baseCombinationMilesYear))
$period10Miles = $baseCombinationMilesBn * (Get-Power (1 + $combinationMilesGrowth) ($valuationYear + 10 - $baseCombinationMilesYear))
$todayCompanyMilesBn = $trailingRevenueUSDm / $todayFreightPricePerMileProxy / 1000

[pscustomobject]@{
    HistoricalTTMVersusFY2025Percent = ($trailingRevenueUSDm / $fy2025RevenueUSDm - 1) * 100
    HistoricalNineMonthYearOnYearPercent = ($nineMonths2026RevenueUSDm / $nineMonths2025RevenueUSDm - 1) * 100
    TodayBroadFreightSpendUSDbn = $todaySpend
    Period10BroadFreightSpendUSDbn = $period10Spend
    TodayCombinationMilesBn = $todayMiles
    Period10CombinationMilesBn = $period10Miles
    TodayAuroraMilesBnProxy = $todayCompanyMilesBn
    TodayAuroraMilesSharePercent = $todayCompanyMilesBn / $todayMiles * 100
    TodayAuroraRevenueToFreightSpendPercent = $trailingRevenueUSDm / 1000 / $todaySpend * 100
    CycleTaaSRevenueFactorAtTrough = [decimal]$cycleMultipliers.IndustryVolume * [decimal]$cycleMultipliers.ForHireLinehaulYield
    CycleDaaSRevenueFactorAtTroughIfFixedFee = $cycleMultipliers.IndustryVolume
    TotalOutcomeProbability = $probabilitySum
} | Format-List

$sizeRows = foreach ($outcome in $outcomes | Where-Object { $_.ID -ne 'D' }) {
    $miles5 = [decimal]$outcome.Trucks5 * [decimal]$outcome.Miles5
    $miles10 = [decimal]$outcome.Trucks10 * [decimal]$outcome.Miles10
    $revenue5 = $miles5 * $outcome.Yield5 / 1000000
    $revenue10 = $miles10 * $outcome.Yield10 / 1000000
    [pscustomobject]@{
        ID = $outcome.ID
        Revenue5USDm = $revenue5
        Revenue10USDm = $revenue10
        CAGRto5Pct = [decimal]::Round((Get-AnnualGrowth $trailingRevenueUSDm $revenue5 5) * 100, 2)
        CAGRto10Pct = [decimal]::Round((Get-AnnualGrowth $trailingRevenueUSDm $revenue10 10) * 100, 2)
        CAGR5to10Pct = [decimal]::Round((Get-AnnualGrowth $revenue5 $revenue10 5) * 100, 2)
        Period10PaidMilesBn = $miles10 / 1000000000
        Period10MilesSharePct = [decimal]::Round($miles10 / 1000000000 / $period10Miles * 100, 3)
        Period10RevenueToFreightSpendPct = [decimal]::Round($revenue10 / 1000 / $period10Spend * 100, 3)
    }
}
$sizeRows | Format-Table -AutoSize
