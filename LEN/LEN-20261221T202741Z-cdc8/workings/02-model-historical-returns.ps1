$ErrorActionPreference = 'Stop'

# USD millions. Operating costs tie to the Research cost-only bridge.
# Use the same cash-adjusted capital proxy each year for the time series.
$minimumCash = 750.0
$normalizedTax = 0.245
$series = @(
    @{ Year=2023; Equity=26701.966; Debt=2816.482; Cash=6273.724 },
    @{ Year=2024; Equity=28021.225; Debt=2258.283; Cash=4662.643; CostOnlyEbit=4769.763; ExpensedHomeInterest=179.992; ExceptionalOperatingIncome=0; TaxProvision=1217.253; CashTaxes=790.476; ReportedPretax=5184.908 },
    @{ Year=2025; Equity=22140.609; Debt=4084.686; Cash=3441.324; CostOnlyEbit=2667.824; ExpensedHomeInterest=174.818; ExceptionalOperatingIncome=0; TaxProvision=705.563; CashTaxes=988.544; ReportedPretax=2813.863 },
    @{ Year=2026; Equity=21576.228; Debt=4271.605; Cash=1287.295; CostOnlyEbit=1140.123; ExpensedHomeInterest=231.015; ExceptionalOperatingIncome=39.2; TaxProvision=273.363; ReportedPretax=1115.469 }
)
for ($index = 0; $index -lt $series.Count; $index++) {
    $year = $series[$index]
    $year.Capital = $year.Equity + $year.Debt - [math]::Max(0,$year.Cash-$minimumCash)
    if ($index -eq 0) { continue }
    $averageCapital = ($year.Capital + $series[$index-1].Capital) / 2
    $nopat = ($year.CostOnlyEbit + $year.ExpensedHomeInterest - $year.ExceptionalOperatingIncome) * (1-$normalizedTax)
    $cashRate = if ($year.ContainsKey('CashTaxes')) { '{0:P2}' -f ($year.CashTaxes/$year.ReportedPretax) } else { 'unavailable' }
    'FY{0} normalized NOPAT {1:N1}; average cash-adjusted capital {2:N1}; ROIC {3:P2}; reported ETR {4:P2}; cash tax / pretax {5}' -f $year.Year,$nopat,$averageCapital,($nopat/$averageCapital),($year.TaxProvision/$year.ReportedPretax),$cashRate
}
