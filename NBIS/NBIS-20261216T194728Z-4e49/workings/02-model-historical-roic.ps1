$ErrorActionPreference = 'Stop'

# USD billions. FY2025 20-F, F-7 to F-9, Notes 3–5 and 10.
# Latest IC from 02-model-opening.csv, sourced from the September 2026 Q3 6-K.
$equity = [decimal[]](3.2537, 4.5940)
$bookDebt = [decimal[]](0.0061, 4.1277)
$continuingCash = [decimal[]](2.4347, 3.6781)
$operatingCash = [decimal[]](0.25, 0.50)
$financialInvestments = [decimal[]](0.0971, 0.8477)
$termDeposits = [decimal[]](0, 0.075)
$netDTA = [decimal[]](0.0077, 0.0118)
$discontinuedNetAssets = [decimal[]](0.0140, 0)
$subsidiarySafe = [decimal[]](0, 0.1027)
$fy25Ebit = [decimal]-0.6117
$trailingEbit = [decimal]-0.5035

if ([decimal]1.03 * [decimal]1.03 -ne [decimal]1.0609) { throw 'Decimal check failed.' }
$invested = foreach ($index in 0,1) {
    $equity[$index] + $bookDebt[$index] + $subsidiarySafe[$index] - ($continuingCash[$index] - $operatingCash[$index]) - $financialInvestments[$index] - $termDeposits[$index] - $netDTA[$index] - $discontinuedNetAssets[$index]
}
$latest = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv')
[decimal]$lastIC = $latest.ICSept
'FY24 and FY25 IC: {0:N4} and {1:N4} bn' -f $invested[0],$invested[1]
'FY25 ROIC on average IC: {0:P2}' -f ($fy25Ebit / (($invested[0] + $invested[1]) / 2))
'TTM operating loss / average December 2025 and September 2026 IC: {0:P2}' -f ($trailingEbit / (($invested[1] + $lastIC) / 2))
