$ErrorActionPreference = 'Stop'
# USD millions. Historical funded debt includes the secured building mortgage.
$series = @(
    @{ Label='FY2023'; EBIT=-353.730d; CashTax=48.334d; Pretax=-333.965d; TaxExpense=32.321d; Debt=562.285d+625.380d+44.332d+8.859d; Equity=386.686d },
    @{ Label='FY2024'; EBIT=-475.081d; CashTax=-5.620d; Pretax=-460.068d; TaxExpense=-6.171d; Debt=565.026d+628.535d+8.714d; Equity=588.351d },
    @{ Label='FY2025'; EBIT=-381.684d; CashTax=-.639d; Pretax=-379.601d; TaxExpense=1.786d; Debt=431.948d+567.830d+751.495d+8.539d; Equity=489.089d },
    @{ Label='Sep. 2026 TTM'; EBIT=-564.875d; CashTax=-.639d+3.794d+.661d; Pretax=0d; TaxExpense=0d; Debt=1332.663d; Equity=393.640d }
)
if (20d/(40d+60d) -ne .2d) { throw 'ROIC arithmetic check failed.' }
foreach ($year in $series) {
    $capital = $year.Debt + $year.Equity
    '{0} invested funding capital {1:N3}, ROIC {2:P2}, cash tax {3:N3}' -f $year.Label,$capital,($year.EBIT/$capital),$year.CashTax
    if ($year.Pretax -ne 0d) { '{0} effective accrual tax rate {1:P2}' -f $year.Label,($year.TaxExpense/$year.Pretax) }
    if ($year.Label -eq 'FY2025') { 'FY2025 less Ono normalized ROIC {0:P2}' -f (($year.EBIT - 280d) / $capital) }
}
$dawnMacPerMl = 70390.9500d
$syringeMl = .8d
'Dawnzera reference price per dose, annual q8w and q4w: {0:N2} / {1:N2} / {2:N2}' -f ($dawnMacPerMl*$syringeMl),($dawnMacPerMl*$syringeMl*6.5d),($dawnMacPerMl*$syringeMl*13d)
