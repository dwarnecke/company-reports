param([switch]$Write)

$ErrorActionPreference = 'Stop'
# MarketScreener, Projected Income Statement and Items per share, retrieved 2026-12-15.
# Amounts in USD billions. The quarter and year figures are separately collected means.
$fy2026 = @{ Revenue = 41.815D; NetIncome = 1.860D; EPS = 36.59D }
$fy2027 = @{ Revenue = 53.729D; NetIncome = 2.617D; EPS = 51.63D }
$fy2028 = @{ Revenue = 66.405D; NetIncome = 3.629D; EPS = 72.21D }
$q42026 = @{ Revenue = 11.964D; NetIncome = .5046D }
$q42027 = @{ Revenue = 15.667D; NetIncome = .881D }
$sharesBn = .050696914D
$day = [datetime]'2026-12-15'
$quarterEnd = [datetime]'2026-12-31'
$quarterBase = [datetime]'2026-09-30'
$stub = [decimal]($quarterEnd - $day).Days / [decimal]($quarterEnd - $quarterBase).Days
if ($stub * 92D -ne 16D) { throw 'December calendar check failed' }
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-summary.csv')
$output = @()
$gaps = @()
foreach ($period in 1,2) {
    if ($period -eq 1) {
        $consensusRevenue = $fy2027.Revenue + $stub * ($q42026.Revenue - $q42027.Revenue)
        $consensusIncome = $fy2027.NetIncome + $stub * ($q42026.NetIncome - $q42027.NetIncome)
    } else {
        # FY2028 Q4 is unavailable. Carry forward the observable FY2027 Q4 share of each annual total.
        $q42028Revenue = $fy2028.Revenue * $q42027.Revenue / $fy2027.Revenue
        $q42028Income = $fy2028.NetIncome * $q42027.NetIncome / $fy2027.NetIncome
        $consensusRevenue = $fy2028.Revenue + $stub * ($q42027.Revenue - $q42028Revenue)
        $consensusIncome = $fy2028.NetIncome + $stub * ($q42027.NetIncome - $q42028Income)
    }
    $revenueColumn = 'P' + $period
    $incomeColumn = 'NI' + $period
    $revenueWeighted = 0D
    $incomeWeighted = 0D
    $mass = 0D
    foreach ($outcome in $model) {
        $mass += [decimal]$outcome.P
        $revenueWeighted += [decimal]$outcome.P * [decimal]$outcome.$revenueColumn
        $incomeWeighted += [decimal]$outcome.P * [decimal]$outcome.$incomeColumn
    }
    $a = $model | Where-Object ID -eq A
    $aRevenue = [decimal]$a.$revenueColumn
    $aIncome = [decimal]$a.$incomeColumn
    $gap = $consensusIncome - $aIncome
    $scale = ($consensusRevenue - $aRevenue) * $aIncome / $aRevenue
    $residual = $gap - $scale
    if ($scale + $residual -ne $gap) { throw 'Consensus bridge fails to add up' }
    $output += [pscustomobject]@{ Period = $period; Series = 'Consensus'; Revenue = $consensusRevenue; NetIncome = $consensusIncome; EPS = $consensusIncome / $sharesBn }
    $output += [pscustomobject]@{ Period = $period; Series = 'Probability-weighted conditional on a going concern'; Revenue = $revenueWeighted / $mass; NetIncome = $incomeWeighted / $mass; EPS = $incomeWeighted / ($mass * $sharesBn) }
    $output += [pscustomobject]@{ Period = $period; Series = 'Marketplace Lead'; Revenue = $aRevenue; NetIncome = $aIncome; EPS = $aIncome / $sharesBn }
    $gaps += [pscustomobject]@{ Period = $period; IncomeGap = $gap; Scale = $scale; BasisPlusMargin = $residual; WeightedRevenueContribution = $revenueWeighted; WeightedIncomeContribution = $incomeWeighted }
}
$output | Format-Table -AutoSize
$gaps | Format-List
"Q4 2028 estimated revenue and net income USD bn: $q42028Revenue, $q42028Income"
if ($Write) {
    $output | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
}
