$ErrorActionPreference = 'Stop'

# New Corteva USD millions, except shares in millions and dollars per share.
# Columns are FY25, FY24, FY23, 9M26, 9M25. Sources are cited in the research document.
$records = [ordered]@{
    'Net sales'                             = 7840, 7553, 8070, 5536, 5519
    'COGS'                                  = 4739, 4744, 5105, 3225, 3376
    'R&D expense'                           = 479, 486, 496, 346, 328
    'SG&A'                                  = 1390, 1287, 1299, 1014, 987
    'Intangibles amortization'              = 155, 160, 145, 117, 116
    'Restructuring and asset charges'       = 143, 218, 238, 130, 128
    'Separation costs'                      = 0, 0, 0, 1, 0
    'Gross interest expense'                = 175, 232, 231, 131, 130
    'Net income from continuing operations' = 669, -81, 9, 197, 406
    'Total net income'                      = 570, -25, -185, 102, 319
    'Net income attributable to New Corteva'= 560, -35, -195, 95, 312
    'D&A'                                   = 422, 424, 405, 314, 311
    'Capex cash outlay'                     = 245, 259, 292, 146, 155
    'Receivables cash-flow change'          = -307, -461, 499, 26, -512
    'Inventory cash-flow change'            = -43, 455, 269, -203, -252
    'Payables cash-flow change'             = 97, 42, -353, 277, 564
    'Deferred revenue cash-flow change'     = 34, -71, 78, -279, -244
    'Other assets and liabilities cash flow'= -368, -133, -316, -711, -160
    'SBC equity credit proxy'               = 33, 28, 25, 34, 23
    'Business acquisitions net of cash'     = 0, 0, 1456, 43, 0
    'Affiliate investments and loans'       = 9, 0, 32, 6, 0
    'Cash from continuing operations'       = 510, 344, 916, -1240, 97
}
$stockOutstanding = [decimal]667.323
$incrementalShares = [decimal]1.2
$proCash = [decimal]1798
$proShortDebt = [decimal]60
$proLongDebt = [decimal]944
$proParentEquity = [decimal]11881
$legacyCpSales = [decimal[]](8476, 7754, 7363, 7503)
$legacyCpEbitda = [decimal[]](1684, 1374, 1272, 1350)
$legacyCpDa = [decimal[]](384, 397, 422)

if (([decimal]120 + [decimal]95 - [decimal]100) -ne [decimal]115) { throw 'TTM arithmetic test failed' }

$workingCapital = [decimal[]]::new(5)
$operatingIncome = [decimal[]]::new(5)
$margin = [decimal[]]::new(5)
$normalizedEbit = [decimal[]]::new(5)
$coverage = [decimal[]]::new(5)
for ($i = 0; $i -lt 5; $i++) {
    $operatingIncome[$i] = [decimal]$records['Net sales'][$i] - $records['COGS'][$i] - $records['R&D expense'][$i] - $records['SG&A'][$i] - $records['Intangibles amortization'][$i] - $records['Restructuring and asset charges'][$i] - $records['Separation costs'][$i]
    $workingCapital[$i] = -([decimal]$records['Receivables cash-flow change'][$i] + $records['Inventory cash-flow change'][$i] + $records['Payables cash-flow change'][$i] + $records['Deferred revenue cash-flow change'][$i])
    $margin[$i] = [decimal]100 * $operatingIncome[$i] / $records['Net sales'][$i]
    $normalizedEbit[$i] = $operatingIncome[$i] + $records['Restructuring and asset charges'][$i] + $records['Separation costs'][$i]
    $coverage[$i] = $operatingIncome[$i] / $records['Gross interest expense'][$i]
}
$records['Operating income derived'] = $operatingIncome
$records['Core working-capital investment derived'] = $workingCapital
$records['Operating income before restructuring and separation derived'] = $normalizedEbit

'| Line | TTM 9/30/26 | FY25 | FY24 | FY23 | 9M26 | 9M25 |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($item in $records.GetEnumerator()) {
    $v = [decimal[]]$item.Value
    $ttm = $v[0] + $v[3] - $v[4]
    '| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $item.Key, $ttm, $v[0], $v[1], $v[2], $v[3], $v[4]
}

$ttmEbit = $operatingIncome[0] + $operatingIncome[3] - $operatingIncome[4]
$ttmSales = [decimal]$records['Net sales'][0] + $records['Net sales'][3] - $records['Net sales'][4]
$ttmInterest = [decimal]$records['Gross interest expense'][0] + $records['Gross interest expense'][3] - $records['Gross interest expense'][4]
$proDebt = $proShortDebt + $proLongDebt
'FY25/FY24/FY23 margins (%) = {0:N2}, {1:N2}, {2:N2}' -f $margin[0], $margin[1], $margin[2]
'FY25/FY24/FY23 GAAP-derived EBIT coverage = {0:N2}, {1:N2}, {2:N2}' -f $coverage[0], $coverage[1], $coverage[2]
'TTM EBIT margin (%) = {0:N2}; TTM gross interest coverage = {1:N2}' -f ([decimal]100 * $ttmEbit / $ttmSales), ($ttmEbit / $ttmInterest)
'Opening net cash before other claims = {0}; gross-debt / (debt + parent equity) proxy (%) = {1:N2}' -f ($proCash - $proDebt), ([decimal]100 * $proDebt / ($proDebt + $proParentEquity))
'Diluted denominator proxy (million common shares) = {0:N3}' -f ($stockOutstanding + $incrementalShares)
$legacyMargins = [decimal[]]::new($legacyCpSales.Length)
$legacyMarginTotal = [decimal]0
$legacyEbitTotal = [decimal]0
for ($i = 0; $i -lt $legacyCpSales.Length; $i++) {
    $legacyMargins[$i] = [decimal]100 * $legacyCpEbitda[$i] / $legacyCpSales[$i]
    if ($i -lt 3) {
        $legacyMarginTotal += $legacyMargins[$i]
        $legacyEbitMargin = ($legacyCpEbitda[$i] - $legacyCpDa[$i]) / $legacyCpSales[$i]
        $legacyEbitTotal += $legacyEbitMargin
        'Legacy Crop Protection operating margin proxy {0}: {1:P2}' -f (2022 + $i), $legacyEbitMargin
    }
}
'Legacy Crop Protection operating margin proxy average 2022-24: {0:P2}' -f ($legacyEbitTotal / 3)
'Legacy Crop Protection sales peak-to-trough (%) = {0:N2}' -f ([decimal]100 * ($legacyCpSales[2] / $legacyCpSales[0] - 1))
'Legacy Crop Protection EBITDA margins (%) 2022 to 2025 = {0:N2}, {1:N2}, {2:N2}, {3:N2}; 2022-24 average = {4:N2}' -f $legacyMargins[0], $legacyMargins[1], $legacyMargins[2], $legacyMargins[3], ($legacyMarginTotal / 3)
