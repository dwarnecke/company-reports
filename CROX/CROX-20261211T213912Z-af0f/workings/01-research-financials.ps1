# Inputs in USD millions except share counts, which are in millions of CROX common shares.
# Crocs FY2025 10-K pp. F-4, F-8, Item 7, Notes 9 and 10; Q3 2026 10-Q pp. 1, 6 and Notes 7, 8, 11; December 9 8-K Item 1.01.
$annual = [ordered]@{
    '2025' = @('4040.647','149.515','-81.198','79.282','51.231','36.701','710.431','88.287','738.115','0','107.717')
    '2024' = @('4102.108','1021.911','950.071','69.840','69.347','33.053','992.486','109.264','24.082','0','92.101')
    '2023' = @('3962.347','1036.783','792.566','54.304','115.625','29.072','930.444','161.351','9.287','0.046','120.865')
}
$nineMonths26 = @('3143.508','778.449','559.198','60.875','53.615','36.496','561.189','59.427','3.301','0','61.725')
$nineMonths25 = @('3083.007','3.118','-186.363','58.337','45.120','28.512','457.901','67.000','738.115','0','89.632')
$workingCapitalCash = [ordered]@{
    '2025' = @('-6.169','-13.842','-22.317','0.709','0.524')
    '2024' = @('42.587','22.055','-13.892','3.951','9.971')
    '2023' = @('-13.317','86.350','-31.839','37.197','46.695')
    '9M26' = @('-76.691','-45.873','-30.585','-22.650')
    '9M25' = @('-65.052','-40.165','-17.372','-68.459')
}
$labels = @('Revenue','EBIT','Net income','D&A','Cash capex','SBC','Operating cash flow','Interest expense','P&L impairment','Other investing outflow','Operating lease ROU additions')
$tariffRefund = [decimal]64.071
$quarterDiluted = [decimal]47.954
$quarterBasic = [decimal]47.413
$octoberBasic = [decimal]45.725039
$septDebt = [decimal]1313
$septCash = [decimal]163.457
$usLine = [decimal]1500
$usDraw = [decimal]113
$letters = [decimal]0.6
$asiaLine = [decimal]15
$acquisitionPrice = [decimal]2300
$hey2025Ebit = [decimal](-668.855)
$hey2024Ebit = [decimal]137.401
$hey2025BrandImpairment = [decimal]737
$unit25 = @([decimal]128.938,[decimal]22.457)
$asp25 = @([decimal]25.40,[decimal]31.67)
$grossMargin25 = @([decimal]0.613,[decimal]0.448)
$buybacks = @(@('2024','551.2','4.3'),@('2025','577.2','6.5'),@('9M26','500.6','4.373'))

$test = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($test, 2) -ne [decimal]82.64) { throw 'Decimal check failed' }
$ttm = @()
for ($i = 0; $i -lt $nineMonths26.Count; $i++) {
    $ttm += [decimal]$annual['2025'][$i] + [decimal]$nineMonths26[$i] - [decimal]$nineMonths25[$i]
}
'Line | TTM | FY25 | FY24 | FY23'
for ($i = 0; $i -lt $labels.Count; $i++) {
    '{0} | {1} | {2} | {3} | {4}' -f $labels[$i], $ttm[$i], $annual['2025'][$i], $annual['2024'][$i], $annual['2023'][$i]
}
$investment = @{}
foreach ($period in $workingCapitalCash.Keys) {
    $investment[$period] = [decimal]0
    foreach ($cashItem in $workingCapitalCash[$period]) {
        $investment[$period] -= [decimal]$cashItem
    }
}
$ttmWorkingCapital = $investment['2025'] + $investment['9M26'] - $investment['9M25']
'Working-capital investment | {0} | {1} | {2} | {3}' -f $ttmWorkingCapital,$investment['2025'],$investment['2024'],$investment['2023']
$normalizedEbit = $ttm[1] - $tariffRefund + $ttm[8]
'TTM EBIT normalized for P&L impairment and tariff refund: {0:N3}; margin {1:P2}; interest coverage {2:N2}x reported, {3:N2}x normalized' -f $normalizedEbit,($normalizedEbit / $ttm[0]),($ttm[1] / $ttm[7]),($normalizedEbit / $ttm[7])
'Estimated common shares diluted: {0:N6}; net face debt at September: {1:N1}; updated pro forma unused lines: {2:N1}' -f ($octoberBasic + $quarterDiluted - $quarterBasic),($septDebt - $septCash),($usLine - $usDraw - $letters + $asiaLine)
'HEYDUDE FY25 pre-brand-impairment EBIT: {0:N3}; FY25 / FY24 simple pretax yield on consideration: {1:P2} / {2:P2}' -f ($hey2025Ebit + $hey2025BrandImpairment),(($hey2025Ebit + $hey2025BrandImpairment) / $acquisitionPrice),($hey2024Ebit / $acquisitionPrice)
for ($i = 0; $i -lt $unit25.Count; $i++) {
    '2025 segment {0} ASP {1:N2}, blended COGS/pair proxy {2:N2}, gross profit/pair proxy {3:N2}' -f $i,$asp25[$i],($asp25[$i] * (1 - $grossMargin25[$i])),($asp25[$i] * $grossMargin25[$i])
}
foreach ($buyback in $buybacks) {
    '{0} estimated buyback price {1:N2}' -f $buyback[0],([decimal]$buyback[1] / [decimal]$buyback[2])
}
