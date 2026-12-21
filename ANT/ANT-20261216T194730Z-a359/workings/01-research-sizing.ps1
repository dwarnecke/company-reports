# USD billions. Periods 5 and 10 end Dec. 16, 2031 and Dec. 16, 2036.
# Revenue and market figures are research judgments. Historic GAAP TTM is from 424B4, F-8.
$lastTwelveMonths = [decimal]35.282
$historicFY23 = [decimal]0.041
$historicFY24 = [decimal]0.386
$historicFY25 = [decimal]4.585
$market2026 = [decimal]700
$appSaaSAnchor = [decimal]600  # Menlo report, rounded lower bound
$eligibleLegacyShare = [decimal]0.50
$aiDeploymentAnchor = [decimal]176.8  # Menlo's annualized September estimate
$nonOverlapProxy = [decimal]0.55  # judgment, informed by new-budget mix
$itServicesAnchor = [decimal]1557  # Gartner October 2026 Table 1, services excluding IaaS
$eligibleITServicesShare = [decimal]0.20
$marketByPath = @{
    Shared = @(500, 250, 450, 750, 450, 800)
    Accelerated = @(550, 400, 750, 900, 850, 1750)
    Restricted = @(450, 200, 400, 650, 350, 600)
}
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.35; P5=240; P10=430; Market='Shared' }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.25; P5=125; P10=190; Market='Shared' }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.20; P5=480; P10=1050; Market='Accelerated' }
    [pscustomobject]@{ ID='S'; Probability=[decimal]0.10; P5=165; P10=270; Market='Shared' }
    [pscustomobject]@{ ID='R'; Probability=[decimal]0.06; P5=115; P10=230; Market='Restricted' }
    [pscustomobject]@{ ID='X'; Probability=[decimal]0.04; P5=$null; P10=$null; Market=$null }
)
function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]1 + $target
    for ($iteration = 0; $iteration -lt 95; $iteration++) {
        $candidate = ($lower + $upper) / [decimal]2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) {
            $compounded *= $candidate
        }
        if ($compounded -lt $target) { $lower = $candidate } else { $upper = $candidate }
    }
    return (($lower + $upper) / [decimal]2) - [decimal]1
}
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) { throw 'CAGR check failed' }
$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
}
if ($sum -ne [decimal]1) { throw "Probabilities sum to $sum" }
$marketFloor = $appSaaSAnchor * $eligibleLegacyShare + $aiDeploymentAnchor * $nonOverlapProxy +
    $itServicesAnchor * $eligibleITServicesShare
'Unrounded market proxy: {0:N2}; company revenue/market today: {1:P2}' -f $marketFloor, ($lastTwelveMonths / $market2026)
'FY24 growth: {0:P1}; FY25 growth: {1:P1}' -f (($historicFY24 / $historicFY23) - 1), (($historicFY25 / $historicFY24) - 1)
'Probability sum: {0:N2}' -f $sum
$rows = foreach ($case in $outcomes) {
    if ($null -eq $case.P5) { continue }
    $market = [decimal[]]$marketByPath[$case.Market]
    $m5 = $market[0] + $market[1] + $market[2]
    $m10 = $market[3] + $market[4] + $market[5]
    [pscustomobject][ordered]@{
        ID = $case.ID
        P5 = $case.P5
        P10 = $case.P10
        CAGR05 = '{0:P1}' -f (Get-AnnualGrowth $lastTwelveMonths $case.P5 5)
        CAGR010 = '{0:P1}' -f (Get-AnnualGrowth $lastTwelveMonths $case.P10 10)
        CAGR510 = '{0:P1}' -f (Get-AnnualGrowth $case.P5 $case.P10 5)
        Market5 = $m5
        Market10 = $m10
        Share5 = '{0:P1}' -f ([decimal]$case.P5 / $m5)
        Share10 = '{0:P1}' -f ([decimal]$case.P10 / $m10)
    }
}
$rows | Format-Table -AutoSize


