$ErrorActionPreference = 'Stop'

$OutcomeTable = '03-refute-outcomes.json'
$RegularClose = [decimal]205.09
$MarketRate = [decimal]0.09
$SensitivityTable = '03-refute-sensitivities.csv'
$AnnualSchedule = '03-refute-annual.csv'
$Culture = [Globalization.CultureInfo]::InvariantCulture

function Format-PerShare([decimal]$Amount) {
    $format = '0'
    if ($Amount -lt [decimal]5) { $format = '0.00' }
    '\$' + $Amount.ToString($format, $Culture)
}

if ((Format-PerShare ([decimal]1.23)) -ne '\$1.23' -or
    [decimal]0.60 * [decimal]80 + [decimal]0.40 * [decimal]12.50 -ne [decimal]53) {
    throw 'Known formatting or weighted sum check failed.'
}
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot $OutcomeTable) -Raw | ConvertFrom-Json
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $SensitivityTable)
$weight = [decimal]0
$weighted = [decimal]0
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $row = $outcomes[$i]
    $s = $sensitivities[$i]
    $weight += [decimal]$row.probability
    $weighted += [decimal]$row.probability * [decimal]$row.fair_value
    @($row.name, ([decimal]$row.probability).ToString('0.00',$Culture),
        (Format-PerShare $row.fair_value), (Format-PerShare $s.Minus100), (Format-PerShare $s.Plus100),
        (Format-PerShare $s.WithoutBorrowing), (Format-PerShare $s.PreFade)) -join ' | '
}
if ($weight -ne 1 -or $outcomes.Count -ne 6) { throw 'Outcome completeness or probability check failed.' }
'Weighted: ' + (Format-PerShare $weighted) + ' (' + $weighted.ToString($Culture) + ')'
'Regular close: ' + (Format-PerShare $RegularClose)
'Market rate: ' + ($MarketRate*100).ToString('0.0',$Culture) + '%'
Import-Csv -LiteralPath (Join-Path $PSScriptRoot $AnnualSchedule) |
    Where-Object { $_.P -eq '10' } |
    ForEach-Object { $_.ID + ' year-ten revenue: ' + ([decimal]$_.Revenue).ToString('0.00',$Culture) }
