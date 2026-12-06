$ErrorActionPreference = 'Stop'

# USD billions, rounded normalized TTM segment run rates.
$baseRevenue = [decimal[]](80, 90, 27, 1)
$commonDownturnDecline = [decimal]0.058
$marketHouseholds2023 = [decimal]133.6
$marketAnnualHouseholdGrowth = [decimal]0.006
$marketYears = 13
$depositMarketStart = [decimal]19.134026802 + [decimal]1.91
$moneyFundsStart = [decimal]7.8933
$cashMarketGrowth = [decimal]0.035
$outcomes = @(
    @{ Id='A'; P=[decimal]0.60; Rates=[decimal[]](0.045,0.045,0.060,0.020); HouseholdUnits=28; Deposits=[decimal]3.4 },
    @{ Id='B'; P=[decimal]0.20; Rates=[decimal[]](0.070,0.060,0.080,0.020); HouseholdUnits=34; Deposits=[decimal]4.2 },
    @{ Id='C'; P=[decimal]0.15; Rates=[decimal[]](0.010,0.035,0.050,0.020); HouseholdUnits=20; Deposits=[decimal]2.6 },
    @{ Id='D'; P=[decimal]0.04; Rates=[decimal[]](0.030,0.005,0.040,0.000); HouseholdUnits=26; Deposits=[decimal]3.0 },
    @{ Id='E'; P=[decimal]0.01 }
)
# Bank pre-tax operating margins. Each of the three series begins at the last healthy baseline
# and ends at the selected recovery or, for the rate shock, 2024.
$cycles = @(
    @{ Name='GFC 2007-10'; Revenue=[decimal[]](71.372,67.252,100.434,102.694); Income=[decimal[]](22.805,2.773,16.067,24.859); TroughIndex=1 },
    @{ Name='Pandemic 2019-21'; Revenue=[decimal[]](115.720,119.951,121.649); Income=[decimal[]](44.866,35.815,59.562); TroughIndex=1 },
    @{ Name='Rate shock 2021-24'; Revenue=[decimal[]](121.649,128.695,158.104,177.556); Income=[decimal[]](59.562,46.166,61.612,75.081); TroughIndex=1 }
)
$industryRevenue = @(
    @{ Name='Fed commercial banks 2007-09'; Start=[decimal]525.136; Trough=[decimal]547.727; Recovery=[decimal]603.852 },
    @{ Name='FDIC insured banks 2007-08'; Start=[decimal]585.812; Trough=[decimal]565.239; Recovery=$null },
    @{ Name='FDIC insured banks 2019-20'; Start=[decimal]811.043; Trough=[decimal]806.887; Recovery=$null }
)

$market = $marketHouseholds2023
for ($year=1; $year -le $marketYears; $year++) { $market = $market*(1+$marketAnnualHouseholdGrowth) }
$depositMarket = $depositMarketStart
$moneyFunds = $moneyFundsStart
for ($year=1; $year -le 10; $year++) {
    $depositMarket *= (1 + $cashMarketGrowth)
    $moneyFunds *= (1 + $cashMarketGrowth)
}
'P10 depository and money market funds (USD trillions): {0:F2}, {1:F2}' -f $depositMarket,$moneyFunds
$probabilitySum = [decimal]0
'ID | Probability | P4 | P5 trough | P10 | P10 households (millions) | P10 household share'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.P
    if ($outcome.Id -eq 'E') {
        '{0} | {1:F2} | N/A | N/A | N/A | N/A | N/A' -f $outcome.Id,$outcome.P
        continue
    }
    $componentRevenue = $baseRevenue.Clone()
    $period4Revenue = [decimal]0
    $period10Revenue = [decimal]0
    for ($i=0; $i -lt $componentRevenue.Length; $i++) {
        for ($year=1; $year -le 10; $year++) {
            $componentRevenue[$i] *= (1+$outcome.Rates[$i])
            if ($year -eq 4) { $period4Revenue += $componentRevenue[$i] }
        }
        $period10Revenue += $componentRevenue[$i]
    }
    $period5Revenue = $period4Revenue*(1-$commonDownturnDecline)
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5} | {6:P2}' -f $outcome.Id,$outcome.P,$period4Revenue,$period5Revenue,$period10Revenue,$outcome.HouseholdUnits,([decimal]$outcome.HouseholdUnits/$market)
    'Period 10 components (USD billions): ' + (($componentRevenue | ForEach-Object { '{0:F2}' -f $_ }) -join ', ')
    'P10 domestic deposits: {0:F1}T, depository share {1:P2}' -f $outcome.Deposits,($outcome.Deposits/$depositMarket)
}
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to 1' }
'Probability sum: {0:F2}. Period 10 market: {1:F2} million households.' -f $probabilitySum,$market
foreach ($cycle in $cycles) {
    $marginSum = [decimal]0
    for ($i=0; $i -lt $cycle.Revenue.Length; $i++) {
        $marginSum += $cycle.Income[$i]/$cycle.Revenue[$i]
    }
    $index = $cycle.TroughIndex
    '{0}: Starting {1:P2}; trough {2:P2}; average {3:P2}' -f $cycle.Name,($cycle.Income[0]/$cycle.Revenue[0]),($cycle.Income[$index]/$cycle.Revenue[$index]),($marginSum/$cycle.Revenue.Length)
}
foreach ($cycle in $industryRevenue) {
    '{0}: Revenue change {1:P2}' -f $cycle.Name,($cycle.Trough/$cycle.Start-1)
}

