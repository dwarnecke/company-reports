$ErrorActionPreference = 'Stop'

# USD billions, nominal. Market sizes and scenario bridges are research judgments.
$startingRevenue = [decimal]38.523
$retailStart = [decimal]1800
$retailEnd = [decimal]3000
$onlineStart = [decimal]205
$onlineEnd = [decimal]550
$currentGMV = [decimal]83.600
$fy23 = [decimal]15.107
$fy25 = [decimal]28.893
$priorNineMonths = [decimal]20.134
$latestNineMonths = [decimal]29.764
$cases = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.50; GMV5=[decimal]205; Ratio5=[decimal]0.260; Fintech5=[decimal]44.7; GMV10=[decimal]330; Ratio10=[decimal]0.255; Fintech10=[decimal]71 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.25; GMV5=[decimal]226; Ratio5=[decimal]0.270; Fintech5=[decimal]54; GMV10=[decimal]370; Ratio10=[decimal]0.275; Fintech10=[decimal]93 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.15; GMV5=[decimal]158; Ratio5=[decimal]0.230; Fintech5=[decimal]32.7; GMV10=[decimal]225; Ratio10=[decimal]0.227; Fintech10=[decimal]49 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.08; GMV5=[decimal]196; Ratio5=[decimal]0.260; Fintech5=[decimal]32; GMV10=[decimal]320; Ratio10=[decimal]0.260; Fintech10=[decimal]45 }
)
$defaultProbability = [decimal]0.02

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]0
    $upper = [decimal]1
    if ($end -gt $start) { $upper = $end / $start }
    $target = $end / $start
    for ($i = 0; $i -lt 55; $i++) {
        $factor = ($lower + $upper) / [decimal]2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $compounded *= $factor }
        if ($compounded -lt $target) { $lower = $factor } else { $upper = $factor }
    }
    (($lower + $upper) / [decimal]2) - [decimal]1
}

if ([math]::Abs([decimal]((Get-AnnualGrowth 100 121 2) - [decimal]0.10)) -gt [decimal]0.00000001) { throw 'Growth check failed.' }
"Historical growth FY23 to FY25 / 9M26 YoY: {0:P1} / {1:P1}" -f (Get-AnnualGrowth $fy23 $fy25 2), ($latestNineMonths / $priorNineMonths - [decimal]1)
"Market CAGR total retail / online: {0:P1} / {1:P1}" -f (Get-AnnualGrowth $retailStart $retailEnd 10), (Get-AnnualGrowth $onlineStart $onlineEnd 10)
"Current broad / online share: {0:P1} / {1:P1}" -f ($currentGMV / $retailStart), ($currentGMV / $onlineStart)

$probability = $defaultProbability
foreach ($case in $cases) {
    $probability += $case.Probability
    $period5 = [decimal]::Round($case.GMV5 * $case.Ratio5 + $case.Fintech5, 0)
    $period10 = [decimal]::Round($case.GMV10 * $case.Ratio10 + $case.Fintech10, 0)
    "{0} | {1:N0} | {2:N0} | {3:P1} | {4:P1} | {5:P1} | {6:P1} | {7:P1}" -f $case.ID, $period5, $period10, (Get-AnnualGrowth $startingRevenue $period5 5), (Get-AnnualGrowth $startingRevenue $period10 10), (Get-AnnualGrowth $period5 $period10 5), ($case.GMV10 / $retailEnd), ($case.GMV10 / $onlineEnd)
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
"Probability sum: $probability"
