$ErrorActionPreference = 'Stop'

# Current inputs from the Q3 2026 release and EIA December 2026 STEO Table 3a.
# The base is FY25 + 9M26 - 9M25, net of both derivative revenue lines.
$baseRevenueBillions = [decimal]4.315113
$historyStart = [decimal]2.817621
$historyEnd = [decimal]3.656514
$currentCompanyOilThousand = [decimal]132.019
$currentOilMarketMillion = [decimal]102.45
$days = [decimal]365

# Scenario judgments. Oil is thousands of b/d, gas is MMcf/d, both prices
# are in USD per unit, and other consolidated external sales are USD billions.
$scenarios = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.50; P5=@(155,700,63,2.80,0.40); P10=@(150,760,66,3.05,0.48); P10Market=103 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.20; P5=@(185,850,63,2.80,0.55); P10=@(225,1120,66,3.05,0.75); P10Market=103 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.15; P5=@(121,620,63,2.80,0.34); P10=@(82,540,66,3.05,0.32); P10Market=103 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.10; P5=@(130,730,53,2.80,0.40); P10=@(100,780,47,3.05,0.43); P10Market=96 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.05; P5=$null; P10=$null; P10Market=$null }
)

function Get-Revenue($period) {
    $oil = [decimal]$period[0] * [decimal]$period[2]
    $gas = [decimal]$period[1] * [decimal]$period[3]
    ($oil + $gas) * $days / 1000000 + [decimal]$period[4]
}
function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $low = [decimal]0
    $high = [decimal]3
    $target = $end / $start
    for ($i=0; $i -lt 80; $i++) {
        $middle = ($low + $high) / 2
        $growth = [decimal]1
        for ($period=0; $period -lt $years; $period++) { $growth *= $middle }
        if ($growth -lt $target) { $low = $middle } else { $high = $middle }
    }
    ($low + $high) / 2 - 1
}

if ([decimal]::Round((Get-Cagr 100 121 2),8) -ne [decimal]0.1) { throw 'CAGR check failed.' }
$totalProbability = [decimal]0
foreach ($scenario in $scenarios) { $totalProbability += $scenario.Probability }
if ($totalProbability -ne 1) { throw 'Probabilities must sum to one.' }
'Current annualized oil share {0:P4}' -f ($currentCompanyOilThousand / ($currentOilMarketMillion * 1000))
'FY23-FY25 external sales CAGR {0:P2}' -f (Get-Cagr $historyStart $historyEnd 2)
foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.P5) {
        '{0} probability {1:F2}, equity restructuring branch' -f $scenario.ID,$scenario.Probability
        continue
    }
    $p5 = Get-Revenue $scenario.P5
    $p10 = Get-Revenue $scenario.P10
    $share = [decimal]$scenario.P10[0] / ([decimal]$scenario.P10Market * 1000)
    '{0} p={1:F2}, revenue $bn {2:F3}/{3:F3}, TTM-to-P5/P10 and P5-to-P10 CAGR {4:P2}/{5:P2}/{6:P2}, P10 oil share {7:P4}' -f $scenario.ID,$scenario.Probability,$p5,$p10,(Get-Cagr $baseRevenueBillions $p5 5),(Get-Cagr $baseRevenueBillions $p10 10),(Get-Cagr $p5 $p10 5),$share
}
