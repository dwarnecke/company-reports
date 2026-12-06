# PHM model-stage common equity hurdle
# Percentage inputs are the newest published observations available on 2026-11-15.
# Treasury: Daily Treasury Par Yield Curve Rates, 2026-11-13, nominal 10-year = 5.15%.
# Damodaran: Implied ERP on 2026-11-01, trailing 12 month with adjusted payout = 4.41%.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reproducibility check required by the analytical policy.
[decimal]$test = [decimal]10 / [decimal]4
if ($test -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }

[decimal]$treasury10YearPercent = [decimal]5.15
[decimal]$impliedErpPercent = [decimal]4.41
[decimal]$treasury10YearDecimal = $treasury10YearPercent / [decimal]100
[decimal]$impliedErpDecimal = $impliedErpPercent / [decimal]100
[decimal]$equityHurdle = $treasury10YearDecimal + $impliedErpDecimal

Write-Output "Decimal test: 10 / 4 = $test (PASS)"
Write-Output ("Treasury 10-year: {0:P4}" -f $treasury10YearDecimal)
Write-Output ("Implied ERP: {0:P4}" -f $impliedErpDecimal)
Write-Output ("r = {0} + {1} = {2:P4}" -f $treasury10YearDecimal,$impliedErpDecimal,$equityHurdle)
