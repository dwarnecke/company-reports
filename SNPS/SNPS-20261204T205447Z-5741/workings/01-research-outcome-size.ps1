# USD billions, calendar-like years ending December 4 in 2031 and 2036.
# Revenue order is EDA, simulation and analysis, and Design IP.
# Market order is purchased EDA, purchased IP and comparable in-house work.
$cases = [ordered]@{
    P = @{ Probability = [decimal]0.30; Period5 = 10.1, 5.8, 4.1; Period10 = 16.0, 9.7, 7.3; Market = 35, 23, 7 }
    S = @{ Probability = [decimal]0.35; Period5 = 7.6, 4.6, 2.6; Period10 = 11.1, 6.8, 3.9; Market = 28, 16, 5 }
    A = @{ Probability = [decimal]0.05; Period5 = 7.6, 3.3, 2.6; Period10 = 11.1, 3.2, 3.9; Market = 28, 16, 5 }
    I = @{ Probability = [decimal]0.10; Period5 = 7.5, 4.5, 1.5; Period10 = 10.9, 6.5, 1.6; Market = 28, 14, 7 }
    F = @{ Probability = [decimal]0.10; Period5 = 5.6, 4.2, 2.1; Period10 = 6.8, 5.8, 2.7; Market = 22, 16, 7 }
    G = @{ Probability = [decimal]0.08; Period5 = 6.6, 4.15, 2.25; Period10 = 9.1, 6.2, 3.2; Market = 28, 16, 5 }
    D = @{ Probability = [decimal]0.02 }
}
# Revenue from the Q3 FY2026 supplement, Q4 FY25 through Q3 FY26 in USD millions.
$eda = 1135.4, 1098.8, 1162.4, 1282.5
$ansys = 667.7, 885.6, 652.4, 711.1
$ip = 407.1, 407.0, 454.2, 473.8
$other = 44.7, 17.4, 7.0, 9.3

function Get-DecimalSum($amounts) {
    $total = [decimal]0
    foreach ($amount in $amounts) { $total += [decimal]$amount }
    $total
}

if ((Get-DecimalSum @(0.1, 0.2)) -ne [decimal]0.3) { throw 'Decimal sum check failed.' }
$probabilitySum = Get-DecimalSum ($cases.Values | ForEach-Object { $_.Probability })
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
'TTM product bridge USDm: EDA {0:N1}, Ansys {1:N1}, IP {2:N1}, Other {3:N1}' -f
    (Get-DecimalSum $eda), (Get-DecimalSum $ansys), (Get-DecimalSum $ip), (Get-DecimalSum $other)
'Probabilities sum to {0:N2}.' -f $probabilitySum
'ID | Probability | Period 5 | Period 10 | Period-10 silicon design market | Share'
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    if ($id -eq 'D') {
        'D | {0:N2} | separate distress cash flows' -f $case.Probability
        continue
    }
    $period5 = Get-DecimalSum $case.Period5
    $period10 = Get-DecimalSum $case.Period10
    $market = Get-DecimalSum $case.Market
    $share = (Get-DecimalSum @($case.Period10[0], $case.Period10[2])) / $market
    '{0} | {1:N2} | {2:N1} | {3:N1} | {4:N0} | {5:P1}' -f
        $id, $case.Probability, $period5, $period10, $market, $share
}
