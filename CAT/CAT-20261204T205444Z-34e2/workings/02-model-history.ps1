$capital = @(
    @{Year=2023; Equity=[decimal]19.503; Debt=[decimal]9.623; IndustrialCash=[decimal]6.251; Securities=[decimal]3.85; EBIT=[decimal]12.966; Pretax=[decimal]13.050; Tax=[decimal]2.781},
    @{Year=2024; Equity=[decimal]19.494; Debt=[decimal]8.600; IndustrialCash=[decimal]6.165; Securities=[decimal]1.98; EBIT=[decimal]13.072; Pretax=[decimal]13.373; Tax=[decimal]2.629},
    @{Year=2025; Equity=[decimal]21.318; Debt=[decimal]10.713; IndustrialCash=[decimal]9.333; Securities=[decimal]1.23; EBIT=[decimal]11.151; Pretax=[decimal]11.541; Tax=[decimal]2.768}
)
# The industrial cash retained per the modeling convention is illustrative for history.
[decimal]$reserve = 4.55
[decimal]$normalizedTax = 0.231
[decimal]$prior = 0
foreach ($y in $capital) {
    [decimal]$invested = $y.Equity+$y.Debt-($y.IndustrialCash+$y.Securities-$reserve)
    if ($prior -gt 0) {
        [pscustomobject]@{
            FiscalYear=$y.Year; AverageOperatingCapital=($prior+$invested)/2
            HistoricalROIC=$y.EBIT*(1-$normalizedTax)/(($prior+$invested)/2)
            ReportedEffectiveTax=$y.Tax/$y.Pretax
        }
    }
    $prior=$invested
}
[decimal]$cashTaxFY25 = [decimal]0.605+[decimal]0.138+[decimal]0.500+[decimal]0.264+[decimal]0.135+[decimal]0.128+[decimal]0.436
'FY2025 cash tax and interest (net) {0:F3}bn, divided by 2025 pretax income {1:P2}.' -f $cashTaxFY25,($cashTaxFY25 / $capital[2].Pretax)
[decimal]$start = 242.6
[decimal]$end = 264.3
[decimal]$low = 0.01
[decimal]$high = 0.03
for ($trial=0; $trial -lt 28; $trial++) {
    [decimal]$guess = ($low+$high)/2
    [decimal]$factor = 1
    for ($year=0; $year -lt 5; $year++) { $factor *= 1+$guess }
    if ($factor * $start -gt $end) { $high=$guess } else { $low=$guess }
}
'2014–2019 December construction-machinery industry PPI CAGR {0:P2}.' -f $guess
'ProPetro and Atlas named contract reference prices, USDm/MW: {0:F3}, {1:F3}.' -f ([decimal]1106/1500),([decimal]840/1400)


