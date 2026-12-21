$ErrorActionPreference = 'Stop'

# Dollar inputs in millions. FIS 2010 and 2021 Forms 10-K, consolidated
# statements of earnings and cash flows. Signs in changes are cash-flow signs.
$years = @(2008, 2009, 2010, 2019, 2020, 2021)
$history = [ordered]@{
    'Revenue' = @(3359.5, 3711.1, 5269.5, 10333, 12552, 13877)
    'Operating income' = @(336.4, 285.6, 801.1, 969, 552, 1055)
    'Net income, consolidated' = @(219.5, 108.5, 357.9, 303, 164, 424)
    'D&A' = @(439.4, 434.0, 619.5, 2444, 3714, 4015)
    'Property and equipment additions' = @(76.7, 52.5, 132.8, 200, 263, 320)
    'Software additions' = @(178.7, 160.0, 181.2, 628, 866, 931)
    'SBC' = @(60.7, 71.0, 58.7, 402, 283, 383)
    'Net cash acquisition spending' = @(19.9, -435.9, 403.2, 6632, 469, 767)
}
$workingCapitalChanges = @(
    @(-39.1, 92.7, -21.3, -161, -75, -552),
    @(8.1, 5.3, -61.8, -165, 862, 653),
    @(-12.7, 30.7, 8.6, -112, -278, -526),
    @(-62.1, -58.7, -56.9, -379, -473, -453),
    @(9.6, 50.3, -25.3, 40, 58, 23),
    @(-143.5, -106.6, 80.0, -74, 217, 391)
)
$legacyDiscontinuedCapex = [decimal]'25.4'
$tsys2008 = [decimal]'1711.534'
$tsys2009 = [decimal]'1677.483'
$issuer2019 = [decimal]'1780.057'
$issuer2020 = [decimal]'1746.570'

if (([decimal]'1.05' * [decimal]'1.05') -ne [decimal]'1.1025') { throw 'Decimal check failed.' }
$history['Cash capex'] = for ($i = 0; $i -lt $years.Count; $i++) {
    [decimal]$history['Property and equipment additions'][$i] + [decimal]$history['Software additions'][$i]
}
$history['Broad working-capital investment'] = for ($i = 0; $i -lt $years.Count; $i++) {
    $change = [decimal]0
    foreach ($line in $workingCapitalChanges) { $change -= [decimal]$line[$i] }
    $change
}
$operatingMargins = for ($i = 0; $i -lt $years.Count; $i++) {
    [decimal]$history['Operating income'][$i] / [decimal]$history['Revenue'][$i]
}
'| Line | {0} |' -f ($years -join ' | ')
foreach ($item in $history.GetEnumerator()) {
    $formatted = $item.Value | ForEach-Object { '{0:N1}' -f $_ }
    '| {0} | {1} |' -f $item.Key, ($formatted -join ' | ')
}
'Operating margins by year: {0}' -f (($operatingMargins | ForEach-Object { '{0:P2}' -f $_ }) -join ', ')
for ($i = 0; $i -lt $years.Count; $i += 3) {
    $mean = ($operatingMargins[$i] + $operatingMargins[$i + 1] + $operatingMargins[$i + 2]) / [decimal]3
    '{0} through {1} mean operating margin: {2:P2}' -f $years[$i], $years[$i + 2], $mean
}
'Continuing-oriented 2008 cash capex: {0:N1}' -f ($history['Cash capex'][0] - $legacyDiscontinuedCapex)
'TSYS 2009 change: {0:P2}; comparable GPN Issuer 2020 change: {1:P2}' -f ($tsys2009 / $tsys2008 - 1), ($issuer2020 / $issuer2019 - 1)
