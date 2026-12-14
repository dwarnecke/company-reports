$ErrorActionPreference = 'Stop'
[decimal]$regularClose = 207.89
[decimal]$treasury = 0.0493
[decimal]$premium = 0.0462
[decimal]$marketRate = 0.090
[decimal]$debt = 6.092
[decimal]$investedCapital = 13.556
$outcomes = Get-Content -Raw -LiteralPath "$PSScriptRoot/03-refute-outcomes-check.json" | ConvertFrom-Json

if ([decimal]100 * [decimal]1.05 * [decimal]1.05 -ne [decimal]110.25) { throw 'Known calculation failed' }
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 5 -or $probability -ne 1 -or $weighted -ne [decimal]386.8320) { throw 'Final value does not reconcile' }

'Weighted value {0:F4}, rounded report {1:F0}, completed close {2:F2}, quoted in report {3:F0}' -f $weighted,[math]::Round($weighted,0),$regularClose,[math]::Round($regularClose,0)
'Discount rate {0:P2}, judgment market rate {1:P1}, opening debt share {2:P1}' -f ($treasury+$premium),$marketRate,($debt/$investedCapital)

$sensitivity = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-corrected-sensitivities.csv"
foreach ($row in $sensitivity) {
    '{0} {1:F0} {2:F0} {3:F0} {4:F0}' -f $row.ID,[decimal]$row.Minus,[decimal]$row.Plus,[decimal]$row.NoBorrow,[decimal]$row.Freeze
}
