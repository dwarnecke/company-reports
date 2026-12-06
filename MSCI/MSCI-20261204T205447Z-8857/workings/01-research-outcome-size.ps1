$ErrorActionPreference = 'Stop'

# Revenue in USD billions. Managed asset exposure in USD trillions.
# ICI Q2 2026 worldwide regulated open-end funds: $95.2t times roughly 50% equity.
# Segregated/in-house equity mandates, equity pool growth, and all case sizes are judgments.
$regulatedFunds = [decimal]95.2
$equityFraction = [decimal]0.50
$otherEquityMandates = [decimal]22.4
$equityPoolGrowth = [decimal]0.054
$ltmRevenue = [decimal]3.432359
$ltmAssetFees = [decimal]0.915870
$drawdown = [decimal]0.25
$p5Residual = [decimal]0.05

# Revenue contributions: Index subscriptions and other non-AUM sales, ETF exposure and net bps,
# non-ETF asset and derivatives fees, Analytics, Sustainability, Private Assets, broad benchmarked AUM.
$caseInputs = @(
    @{ Id='A'; Probability=[decimal]0.60; P5=[decimal[]](1.65,5.28,1.80,0.52,1.05,0.52,0.45,0); P10=[decimal[]](2.40,9.12,1.70,0.75,1.43,0.70,0.69,32) }
    @{ Id='B'; Probability=[decimal]0.15; P5=[decimal[]](1.82,6.00,1.83,0.65,1.25,0.60,0.60,0); P10=[decimal[]](3.00,10.67,1.80,1.18,2.02,0.93,1.05,41) }
    @{ Id='C'; Probability=[decimal]0.15; P5=[decimal[]](1.31,3.20,1.50,0.28,0.99,0.49,0.39,0); P10=[decimal[]](1.62,4.30,1.30,0.34,1.30,0.61,0.53,17) }
    @{ Id='D'; Probability=[decimal]0.08; P5=[decimal[]](1.54,5.20,1.77,0.48,0.75,0.42,0.36,0); P10=[decimal[]](2.10,8.53,1.70,0.68,0.84,0.46,0.47,30) }
)
$defaultProbability = [decimal]0.02

function Get-Factor([decimal] $growthRate, [int] $years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) {
        $factor *= 1 + $growthRate
    }
    return $factor
}
function Get-EtfRevenue([decimal] $assets, [decimal] $basisPoints) {
    return $assets * $basisPoints / 10
}
function Get-Revenue([decimal[]] $inputs) {
    $etf = Get-EtfRevenue $inputs[1] $inputs[2]
    $index = $inputs[0] + $etf + $inputs[3]
    return @(($index + $inputs[4] + $inputs[5] + $inputs[6]), $index, $etf)
}

if ((Get-Factor ([decimal]0.10) 2) -ne 1.21 -or (Get-EtfRevenue 5 2) -ne 1) {
    throw 'Arithmetic check failed.'
}
$sum = $defaultProbability
$poolNow = $regulatedFunds * $equityFraction + $otherEquityMandates
$pool10 = $poolNow * (Get-Factor $equityPoolGrowth 10)
'Period 10 market proxy {0:F2}t, current proxy {1:F2}t' -f $pool10,$poolNow
'At current mix, a {0:P0} drawdown on all asset fees equals {1:P1} of revenue. P5 effective ETF exposure embeds a {2:P0} residual from the common downturn.' -f $drawdown,($drawdown * $ltmAssetFees / $ltmRevenue),$p5Residual
'ID | Probability | P5 total | P10 total | P5 Index | P10 Index | P5 ETF fees | P10 ETF fees | P10 market share'
foreach ($case in $caseInputs) {
    $sum += $case.Probability
    $p5 = Get-Revenue $case.P5
    $p10 = Get-Revenue $case.P10
    '{0} | {1:P0} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:P1}' -f $case.Id,$case.Probability,$p5[0],$p10[0],$p5[1],$p10[1],$p5[2],$p10[2],($case.P10[7]/$pool10)
}
if ($sum -ne 1) { throw "Probabilities sum to $sum." }
'Probabilities include the {0:P0} restructuring outcome and sum to {1:P0}.' -f $defaultProbability,$sum

