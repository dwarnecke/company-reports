$ErrorActionPreference = 'Stop'

# USD billions. The filing-based starting amounts are from the financials script.
$ttmTotal = [decimal]471.098
$ttmAdvertising = [decimal]323.178
$marketToday = [decimal]1314
$marketPeriod10 = [decimal]2650
$fy2023 = [decimal]307.394
$fy2025 = [decimal]402.836
$fy2021 = [decimal]257.637

# Revenue inputs are advertising, non-advertising Services, Cloud, and Other Bets.
$scenarios = @(
    @{ Id='A'; Probability=[decimal]0.45; Period5=@(455,90,230,5); Period10=@(615,145,385,5) },
    @{ Id='B'; Probability=[decimal]0.20; Period5=@(265,70,175,5); Period10=@(295,100,265,5) },
    @{ Id='C'; Probability=[decimal]0.10; Period5=@(360,85,200,5); Period10=@(460,125,300,5) },
    @{ Id='D'; Probability=[decimal]0.15; Period5=@(520,110,255,5); Period10=@(830,180,435,5) },
    @{ Id='E'; Probability=[decimal]0.04; Period5=@(425,85,120,5); Period10=@(560,120,160,5) },
    @{ Id='F'; Probability=[decimal]0.05; Period5=@(455,90,230,15); Period10=@(615,145,385,70) },
    @{ Id='G'; Probability=[decimal]0.01 }
)

function Get-CompoundFactor([decimal]$factor, [int]$years) {
    $product = [decimal]1
    for ($year = 1; $year -le $years; $year++) { $product *= $factor }
    $product
}

function Get-Cagr([decimal]$startingValue, [decimal]$endingValue, [int]$years) {
    $target = $endingValue / $startingValue
    $lower = [decimal]0
    $upper = [decimal]2
    for ($iteration = 0; $iteration -lt 45; $iteration++) {
        $guess = ($lower + $upper) / 2
        if ((Get-CompoundFactor $guess $years) -lt $target) { $lower = $guess }
        else { $upper = $guess }
    }
    ($lower + $upper) / 2 - 1
}

function Get-RevenueTotal($amounts) {
    $total = [decimal]0
    foreach ($amount in $amounts) { $total += [decimal]$amount }
    $total
}

if ([decimal]::Round((Get-Cagr 100 121 2),8) -ne [decimal]0.1) { throw 'CAGR check failed.' }
$probabilitySum = Get-RevenueTotal ($scenarios | ForEach-Object { $_.Probability })
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to 1.' }

'Advertising share today: {0:P1}; advertising market P10 CAGR: {1:P1}' -f ($ttmAdvertising/$marketToday),(Get-Cagr $marketToday $marketPeriod10 10)
'Historical FY23 to FY25 CAGR: {0:P1}; FY21 to FY25 CAGR: {1:P1}' -f (Get-Cagr $fy2023 $fy2025 2),(Get-Cagr $fy2021 $fy2025 4)
'| ID | P5 revenue | P10 revenue | CAGR to P5 | CAGR to P10 | CAGR P5 to P10 | P10 ads share |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($scenario in $scenarios | Where-Object { $_.ContainsKey('Period5') }) {
    $period5 = Get-RevenueTotal $scenario.Period5
    $period10 = Get-RevenueTotal $scenario.Period10
    '| {0} | {1:N0} | {2:N0} | {3:P1} | {4:P1} | {5:P1} | {6:P1} |' -f $scenario.Id,$period5,$period10,(Get-Cagr $ttmTotal $period5 5),(Get-Cagr $ttmTotal $period10 10),(Get-Cagr $period5 $period10 5),([decimal]$scenario.Period10[0]/$marketPeriod10)
}
