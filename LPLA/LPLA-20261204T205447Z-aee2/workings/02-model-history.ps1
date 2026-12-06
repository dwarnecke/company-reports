Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions. Equity and book carrying debt include acquisitions.
# Excess Corporate Cash is the amount above the $200m disclosed target for this historical benchmark.
# Sources: LPL FY24 and FY25 Form 10-K and September 2025 and 2026 Forms 10-Q.
$minimumHistoricalCash = [decimal]200
$points = @{
    '2023' = @{ Debt=3734.111; Equity=2078.979; CorporateCash=183.7 }
    '2024' = @{ Debt=5494.724; Equity=2930.602; CorporateCash=479.438 }
    '2025' = @{ Debt=7258.694; Equity=5344.485; CorporateCash=469.715 }
    'Q325' = @{ Debt=7521.468; Equity=5042.938; CorporateCash=568.4 }
    'Q326' = @{ Debt=7802.917; Equity=5812.318; CorporateCash=562.759 }
}
$periods = @(
    @{ Name='2024'; Start='2023'; End='2024'; EBIT=1667.073; TaxRate=0.24; Pretax=1392.892; CashTax=320.259; Discrete=0 }
    @{ Name='2025'; Start='2024'; End='2025'; EBIT=1552.913; TaxRate=0.249; Pretax=1149.507; CashTax=328.560; Discrete=732 }
    @{ Name='TTM'; Start='Q325'; End='Q326'; EBIT=2296.016; TaxRate=0.26; Pretax=1882.775; CashTax=356.091; Discrete=0 }
)

function Get-InvestedCapital ($point) {
    $excess = [Math]::Max([decimal]0, [decimal]$point.CorporateCash - $minimumHistoricalCash)
    return [decimal]$point.Debt + [decimal]$point.Equity - $excess
}

if ((Get-InvestedCapital @{ Debt=5; Equity=7; CorporateCash=202 }) -ne [decimal]10) {
    throw 'Invested capital test failed.'
}
foreach ($period in $periods) {
    $capital = ((Get-InvestedCapital $points[$period.Start]) + (Get-InvestedCapital $points[$period.End])) / 2
    $roic = [decimal]$period.EBIT * (1 - [decimal]$period.TaxRate) / $capital
    $normalized = ([decimal]$period.EBIT + [decimal]$period.Discrete) * (1 - [decimal]$period.TaxRate) / $capital
    $cashTaxRate = [decimal]$period.CashTax / [decimal]$period.Pretax
    Write-Output ('{0}: capital {1:N2}, ROIC {2:P2}, with specified adjustment {3:P2}, cash tax rate {4:P2}' -f $period.Name,$capital,$roic,$normalized,$cashTaxRate)
}
