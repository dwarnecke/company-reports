$ErrorActionPreference = 'Stop'

# USD millions. Annual: FY2025 10-K statements of income and cash flows.
# Interim: Q3 2026 10-Q equivalent nine-month statements, rounded to $0.1m.
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
$annual = [ordered]@{
    'Revenue'                = [decimal[]](3134.459, 2856.128, 2528.920, 2609.8, 2311.9)
    'Operating income'       = [decimal[]](1713.567, 1528.518, 1384.609, 1446.5, 1249.9)
    'Net income'             = [decimal[]](1202.305, 1109.128, 1148.592, 1099.0, 917.6)
    'Intangible amortization'= [decimal[]](169.480, 164.037, 114.429, 130.9, 128.6)
    'PP&E D&A'               = [decimal[]](23.405, 16.978, 21.009, 18.6, 15.9)
    'Physical capex'         = [decimal[]](39.319, 33.762, 22.757, 27.2, 26.9)
    'Capitalized software'   = [decimal[]](90.542, 81.356, 68.094, 96.7, 66.7)
    'SBC expense'            = [decimal[]](111.343, 95.204, 71.653, 100.6, 85.8)
    'Expensed R&D'           = [decimal[]](177.596, 158.653, 132.121, 143.2, 136.5)
    'Cash acquisitions'      = [decimal[]](0, 27.467, 727.342, 174.7, 0)
    'Deferred deal payments' = [decimal[]](12.145, 2.006, 0, 10.9, 12.1)
    'Gross interest expense' = [decimal[]](209.889, 185.500, 186.679, 214.9, 146.3)
    'Operating cash flow'    = [decimal[]](1588.446, 1501.627, 1236.029, 1113.7, 1087.3)
}
$wcCash = [ordered]@{
    'Receivables'          = [decimal[]](-164.236, 10.226, -149.529, 126.8, 79.3)
    'Prepaids'             = [decimal[]](-7.591, -9.622, 1.564, -12.1, -1.0)
    'Payables'             = [decimal[]](0.559, 4.963, -6.044, -9.5, 1.1)
    'Accrued compensation' = [decimal[]](20.612, 6.445, 23.218, -23.5, -28.5)
    'Other accruals'       = [decimal[]](61.599, 9.589, 3.536, -14.0, 27.3)
    'Deferred revenue'     = [decimal[]](96.426, 46.060, 171.968, -200.4, -162.3)
}
$sharesOct13 = [decimal]71.5
$incrementalDilution = [decimal]0.2
$debt = [decimal]6760
$cash = [decimal]261
$restricted = [decimal]3.6
$commitment = [decimal]1600
$drawn = [decimal]810
$leverage = [decimal]2.90
$maximumLeverage = [decimal]4.25

function Get-Ttm([decimal[]] $values) {
    return $values[0] + $values[3] - $values[4]
}
function Add-ByPeriod([decimal[]] $first, [decimal[]] $second) {
    for ($index = 0; $index -lt $periods.Count; $index++) {
        $first[$index] + $second[$index]
    }
}

if ((Get-Ttm @(100, 0, 0, 75, 60)) -ne 115 -or (([decimal]1.10) * ([decimal]1.10)) -ne [decimal]1.21) {
    throw 'Arithmetic check failed.'
}

$wc = [decimal[]]::new($periods.Count)
foreach ($row in $wcCash.Values) {
    for ($index = 0; $index -lt $periods.Count; $index++) {
        $wc[$index] -= $row[$index]
    }
}
$annual['Operating WC investment'] = $wc
$annual['D&A'] = Add-ByPeriod $annual['Intangible amortization'] $annual['PP&E D&A']
$annual['Total capex'] = Add-ByPeriod $annual['Capitalized software'] $annual['Physical capex']
$fcf = [decimal[]]::new($periods.Count)
for ($index = 0; $index -lt $periods.Count; $index++) {
    $fcf[$index] = $annual['Operating cash flow'][$index] - $annual['Total capex'][$index]
}
$annual['CFO less capex'] = $fcf
'Line | LTM Sep-26 | FY25 | FY24 | FY23 | 9M26 | 9M25'
foreach ($entry in $annual.GetEnumerator()) {
    $ordered = @((Get-Ttm $entry.Value)) + @($entry.Value)
    '{0} | {1}' -f $entry.Key, (($ordered | ForEach-Object { '{0:F3}' -f $_ }) -join ' | ')
}

$ebit = Get-Ttm $annual['Operating income']
$da = Get-Ttm $annual['D&A']
$interest = Get-Ttm $annual['Gross interest expense']
'EBIT/interest {0:F2}x, EBITDA/interest {1:F2}x, unrestricted cash {2:F1}, unused revolver {3:F1}, unrestricted net debt {4:F1}, shares proxy {5:F1}m' -f ($ebit / $interest), (($ebit + $da) / $interest), ($cash - $restricted), ($commitment - $drawn), ($debt - $cash + $restricted), ($sharesOct13 + $incrementalDilution)
'Fixed debt, covenant EBITDA decline to leverage ceiling {0:P1}' -f (1 - $leverage / $maximumLeverage)
