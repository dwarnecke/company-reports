$ErrorActionPreference = 'Stop'

$table = @(
    @{Name='Data Center'; Latest=16635; Prior=12579; Income=3603}
    @{Name='Client and Gaming'; Latest=14550; Prior=9649; Income=2855}
    @{Name='Embedded'; Latest=3454; Prior=3557; Income=1243}
)
$annualSales = [decimal]34639
$divisor = [decimal]1000
$scenarios = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Raw | ConvertFrom-Json

$discount = [decimal]1
foreach ($period in 1..2) { $discount *= [decimal]'1.10' }
if ([decimal]121 / $discount -ne 100) { throw 'Decimal arithmetic check failed.' }

[decimal]$weighted = 0
[decimal]$probabilities = 0
foreach ($outcome in $scenarios) {
    [decimal]$probability = $outcome.probability
    [decimal]$price = $outcome.fair_value
    $weighted += $probability * $price
    $probabilities += $probability
}
if ($probabilities -ne 1 -or $weighted -ne [decimal]'119.84720') { throw 'The final valuation table does not reconcile.' }
'Weighted fair value rounded to whole dollars: {0}' -f [Math]::Round($weighted,0,[MidpointRounding]::AwayFromZero)
foreach ($row in $table) {
    [decimal]$share = $row.Latest/$annualSales
    [decimal]$growth = [decimal]$row.Latest/[decimal]$row.Prior-1
    [decimal]$margin = [decimal]$row.Income/[decimal]$row.Latest
    '{0}: revenue share {1:P1}, growth {2:P1}, operating income in billions {3:N2}, operating margin {4:P1}' -f $row.Name,$share,$growth,($row.Income/$divisor),$margin
}
'Total issued face principal in USD billions: {0}' -f [Math]::Round(([decimal]7125/$divisor),2,[MidpointRounding]::AwayFromZero)
