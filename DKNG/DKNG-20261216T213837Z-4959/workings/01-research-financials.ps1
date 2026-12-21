$ErrorActionPreference = 'Stop'

# Filing inputs in US$ thousands, in order FY2025, FY2024, FY2023, 9M2026, 9M2025.
$rows = [ordered]@{
    'Revenue'                          = @(6054525, 4767699, 3665393, 4418374, 4065332)
    'Operating income (loss)'          = @(-15817, -608999, -789225, -555456, -167577)
    'Net income (loss)'                = @(3710, -507285, -802142, -515260, -132716)
    'Depreciation and amortization'    = @(275488, 270854, 201920, 229383, 201486)
    'Stock-based compensation'        = @(339311, 381367, 398463, 233794, 236020)
    'Property and equipment capex'     = @(15352, 10176, 20902, 55431, 11396)
    'Capitalized internal software'    = @(131154, 95698, 80378, 113460, 93432)
    'Cash market access and licenses'  = @(7956, 14983, 12105, 2068, 4343)
    'Cash acquisitions, net'           = @(16381, 441487, 0, 0, 0)
    'Cash flow from operations'        = @(662855, 417767, -1751, 63026, 342382)
    'Adjusted EBITDA'                  = @(619987, 181307, -151035, -34449, 276785)
    'Cash interest paid'               = @(27881, 0, 0, 29602, 18630)
}
$receivables = @(-57695, -10116, 3558, 13797, -17673)
$prepaids = @(-16423, -26266, 2451, -18092, -25097)
$payables = @(132182, -18200, 103593, 127675, 54988)
$basicShares = [decimal]'498.291090'
$awards = [decimal]'47.087'
$cash = [decimal]'1100.921'
$notePrincipal = [decimal]945
$termOne = [decimal]591
$termTwo = [decimal]700
$termOneRate = [decimal]'0.0554'
$termTwoRate = [decimal]'0.0567'
$buybacks = @(@(48.067d, 1.142d), @(571.528d, 15.969d), @(154.218d, 5.542d), @(773.813d, 22.653d))
$shares2024 = [decimal]'489.071'
$shares2025 = [decimal]'495.053'
$q3SportsHandle = [decimal]'38.15'
$q3SportsGgr = [decimal]'3.58'
$fySportsbookHandle = [decimal]'53.553697'
$fySportsbookRevenue = [decimal]'3.827091'
$fyGamingTax = [decimal]'2110.590'
$fyMonthlyUniquePayers = [decimal]'4.0'

function Get-Trailing($values) {
    [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}

if ((Get-Trailing @(100, 0, 0, 40, 30)) -ne 110 -or ([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') {
    throw 'Checks failed.'
}

$rows['Core working-capital investment'] = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$receivables[$i] + [decimal]$prepaids[$i] + [decimal]$payables[$i])
}
$rows['Cash capex including software and market access'] = for ($i = 0; $i -lt 5; $i++) {
    $rows['Property and equipment capex'][$i] + $rows['Capitalized internal software'][$i] + $rows['Cash market access and licenses'][$i]
}
$rows['CFO less cash capex before acquisitions'] = for ($i = 0; $i -lt 5; $i++) {
    $rows['Cash flow from operations'][$i] - $rows['Cash capex including software and market access'][$i]
}

'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($row in $rows.GetEnumerator()) {
    $v = $row.Value
    $millions = @((Get-Trailing $v), $v[0], $v[1], $v[2]) | ForEach-Object { ([decimal]$_ / 1000).ToString('N3') }
    "| $($row.Key) | $($millions -join ' | ') |"
}

$debt = $notePrincipal + $termOne + $termTwo
$interestRunRate = $termOne * $termOneRate + $termTwo * $termTwoRate
$ebit = (Get-Trailing $rows['Operating income (loss)']) / 1000
$adjustedEbitda = (Get-Trailing $rows['Adjusted EBITDA']) / 1000
$sbc = (Get-Trailing $rows['Stock-based compensation']) / 1000
''
'Gross principal {0:N3}m, less corporate cash {1:N3}m' -f $debt, ($debt - $cash)
'Annual term interest {0:N3}m; EBIT coverage {1:N2}x; adjusted EBITDA coverage {2:N2}x; after SBC {3:N2}x' -f $interestRunRate, ($ebit / $interestRunRate), ($adjustedEbitda / $interestRunRate), (($adjustedEbitda - $sbc) / $interestRunRate)
'Gross award-inclusive Class A shares {0:N3}m' -f ($basicShares + $awards)
'Buyback prices per share (2024, 2025, 9M26, cumulative) {0}' -f (($buybacks | ForEach-Object { ([decimal]$_[0] / [decimal]$_[1]).ToString('N2') }) -join ', ')
'Class A share growth FY24 to FY25 {0:P2}; FY25 to November 2026 {1:P2}' -f (($shares2025 / $shares2024) - 1), (($basicShares / $shares2025) - 1)
'FY25 sportsbook net dollars per $100 settled {0:N2}; US commercial industry Q3 2026 gross dollars per $100 {1:N2}' -f (100 * $fySportsbookRevenue / $fySportsbookHandle), (100 * $q3SportsGgr / $q3SportsHandle)
'FY25 reported gaming taxes to revenue {0:P1}; reported adjusted EBITDA less SBC per payer-month ${1:N2}' -f ($fyGamingTax / ($rows['Revenue'][0] / 1000d)), (($rows['Adjusted EBITDA'][0] - $rows['Stock-based compensation'][0]) / (1000d * 12 * $fyMonthlyUniquePayers))
'FY25 after-SBC adjusted EBITDA coverage at Sep 2026 rates {0:N2}x' -f ((($rows['Adjusted EBITDA'][0] - $rows['Stock-based compensation'][0]) / 1000d) / $interestRunRate)
