$ErrorActionPreference = 'Stop'

# USD millions. Each mix is Tryngolza, Dawnzera, obudanersen, remaining GAAP revenue,
# and (where applicable) separately identified diranersen receipts.
$ttmRevenue = [decimal]960.092
$fy2023Revenue = [decimal]787.647
$fy2024Revenue = [decimal]705.138
$fy2025Revenue = [decimal]943.711
$q3TryngolzaRevenue = [decimal]9.3
$q3DawnzeraRevenue = [decimal]36.8
$usLipidMarketNow = [decimal]3000000
$usLipidMarketP10 = [decimal]3200000
$usHaeMarketNow = [decimal]7000
$usHaeMarketP10 = [decimal]7500
$usAngelmanMarketNow = [decimal]22000
$usAngelmanMarketP10 = [decimal]23000
$usEarlyAlzheimerMarketNow = [decimal]6400000
$usEarlyAlzheimerMarketP10 = [decimal]8000000
$alzheimerNetPriceP10 = [decimal]20000
$lipidCurrentNetPriceLow = [decimal]20000
$lipidCurrentNetPriceHigh = [decimal]30000
$haeCurrentNetPrice = [decimal]250000
$haeNetPriceP10 = [decimal]200000
$angelmanNetPriceP10 = [decimal]250000
$outcomes = @(
    @{ Id = 'A'; Probability = 0.25d; P5 = @(1350, 340, 0, 460); P10 = @(1850, 430, 0, 470); LipidUS = 1450; LipidPrice = 25000; HaeUS = 360; AngelmanUS = 0 },
    @{ Id = 'B'; Probability = 0.35d; P5 = @(550, 320, 0, 480); P10 = @(720, 410, 0, 420); LipidUS = 600; LipidPrice = 25000; HaeUS = 340; AngelmanUS = 0 },
    @{ Id = 'C'; Probability = 0.15d; P5 = @(200, 320, 0, 510); P10 = @(180, 410, 0, 470); LipidUS = 150; LipidPrice = 20000; HaeUS = 340; AngelmanUS = 0 },
    @{ Id = 'D'; Probability = 0.10d; P5 = @(420, 330, 600, 500); P10 = @(530, 410, 1350, 360); LipidUS = 450; LipidPrice = 25000; HaeUS = 340; AngelmanUS = 1125 },
    @{ Id = 'E'; Probability = 0.05d; P5 = @(490, 320, 0, 340); P10 = @(680, 410, 0, 290); LipidUS = 580; LipidPrice = 25000; HaeUS = 340; AngelmanUS = 0 },
    @{ Id = 'F'; Probability = 0.05d; P5 = $null; P10 = $null },
    @{ Id = 'G'; Probability = 0.05d; P5 = @(550, 320, 0, 480, 0); P10 = @(720, 410, 0, 440, 600); LipidUS = 600; LipidPrice = 25000; HaeUS = 340; AngelmanUS = 0; AlzheimerUSPartnerSales = 3000 }
)

function Get-DecimalSum([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $ratio = $End / $Start
    $low = [decimal]0
    $high = [decimal]2 + $ratio
    for ($iteration = 0; $iteration -lt 75; $iteration++) {
        $middle = ($low + $high) / 2
        $compound = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $compound *= $middle }
        if ($compound -gt $ratio) { $high = $middle } else { $low = $middle }
    }
    return ($high + $low) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 10) -ne [decimal]0.10) {
    throw 'Compound growth arithmetic check failed.'
}
$totalProbability = Get-DecimalSum @($outcomes | ForEach-Object { $_.Probability })
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }

'Historical FY2023 to FY2025 CAGR: {0:P2}' -f (Get-AnnualGrowth $fy2023Revenue $fy2025Revenue 2)
'Historical FY2023 to FY2024 change: {0:P2}' -f ($fy2024Revenue / $fy2023Revenue - 1)
'Historical FY2024 to FY2025 change: {0:P2}' -f ($fy2025Revenue / $fy2024Revenue - 1)
$annualizedTryngolza = $q3TryngolzaRevenue * 4 * 1000000
$annualizedDawnzera = $q3DawnzeraRevenue * 4 * 1000000
'Current Tryngolza all-indication proxy, patient years and share: {0:N0} to {1:N0}; {2:P3} to {3:P3}' -f ($annualizedTryngolza / $lipidCurrentNetPriceHigh), ($annualizedTryngolza / $lipidCurrentNetPriceLow), ($annualizedTryngolza / $lipidCurrentNetPriceHigh / $usLipidMarketNow), ($annualizedTryngolza / $lipidCurrentNetPriceLow / $usLipidMarketNow)
'Current Dawnzera all-indication proxy, patient years and share: {0:N0}; {1:P2}' -f ($annualizedDawnzera / $haeCurrentNetPrice), ($annualizedDawnzera / $haeCurrentNetPrice / $usHaeMarketNow)
'Current approved Ionis Angelman patients and share of {0:N0}: 0; 0%' -f $usAngelmanMarketNow
'Current approved diranersen patients and share of {0:N0}: 0; 0%' -f $usEarlyAlzheimerMarketNow
'Probability sum: {0:P0}' -f $totalProbability
'| ID | Period 5 USD m | Period 10 USD m | TTM to P5 CAGR | TTM to P10 CAGR | P5 to P10 CAGR | U.S. lipid patients and share, P10 | U.S. HAE patients and share, P10 | U.S. Angelman patients and share, P10 |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) { continue }
    $period5 = Get-DecimalSum $outcome.P5
    $period10 = Get-DecimalSum $outcome.P10
    $lipidPatients = [decimal]$outcome.LipidUS * 1000000 / [decimal]$outcome.LipidPrice
    $haePatients = [decimal]$outcome.HaeUS * 1000000 / $haeNetPriceP10
    $angelmanPatients = [decimal]$outcome.AngelmanUS * 1000000 / $angelmanNetPriceP10
    '| {0} | {1:N0} | {2:N0} | {3:P1} | {4:P1} | {5:P1} | {6:N0} / {7:P2} | {8:N0} / {9:P1} | {10:N0} / {11:P1} |' -f $outcome.Id, $period5, $period10, (Get-AnnualGrowth $ttmRevenue $period5 5), (Get-AnnualGrowth $ttmRevenue $period10 10), (Get-AnnualGrowth $period5 $period10 5), $lipidPatients, ($lipidPatients / $usLipidMarketP10), $haePatients, ($haePatients / $usHaeMarketP10), $angelmanPatients, ($angelmanPatients / $usAngelmanMarketP10)
}
$alzheimerPatients = [decimal]($outcomes | Where-Object { $_.Id -eq 'G' }).AlzheimerUSPartnerSales * 1000000 / $alzheimerNetPriceP10
'G: U.S. diranersen patient years and share: {0:N0}; {1:P2}' -f $alzheimerPatients, ($alzheimerPatients / $usEarlyAlzheimerMarketP10)
