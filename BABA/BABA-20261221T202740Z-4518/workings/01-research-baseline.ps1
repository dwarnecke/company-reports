$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Source amounts are RMB millions unless stated. Annual order: FY24, FY25, FY26.
# Interim order: six months to Sep 2025 and Sep 2026, from the FY27 interim report.
$UsdPerEur = 1.0707
$CnyPerEur = 7.1782
$HkdPerEur = 8.3840
$CnyPerUsd = $CnyPerEur / $UsdPerEur
$CnyPerHkd = $CnyPerEur / $HkdPerEur
$Annual = [ordered]@{
    'Revenue' = @(941168, 996347, 1023670)
    'Operating income' = @(113350, 140905, 50150)
    'Net income, consolidated' = @(71332, 125976, 102127)
    'Net income attributable to Alibaba' = @(80009, 130109, 103592)
    'D&A proxy, excluding licensed copyrights' = @((26640+21592-12089), (29260+6336-634), (37067+5079-1729))
    'Cash capex, including land use rights' = @(32087, 85972, 126063)
    'Working-capital investment, broad operating cash-flow basis' = @((37621-27126-2070), (50590-25873-11224), (67931-37933-9462))
    'SBC, cash and noncash' = @(18546, 15577, 14821)
    'Cash paid for businesses, net of cash acquired' = @(2204, -353, 1212)
    'Cash purchases of separately acquired intangibles' = @(842, 0, 874)
    'Purchases of equity method investments' = @(3525, 3822, 3723)
    'Purchases of equity and debt securities and others' = @(15240, 10342, 63753)
    'Cash acquisitions of additional minority interests' = @(5821, 21949, 16768)
    'Cash proceeds from deconsolidations and disposals of subsidiaries' = @(699, -5077, 11421)
    'Product development expense' = @(52256, 57151, 66533)
    'Goodwill and stand-alone intangible impairment' = @((10521+12089), (6171+634), (9515+1729))
    'Gain (loss) on deemed disposals, disposals and revaluations in non-GAAP bridge' = @(-21659, 8764, 74416)
    'Operating cash flow' = @(182593, 163509, 76213)
    'Issuer-defined free cash flow' = @(156210, 73870, -46609)
    'Interest expense' = @(7947, 9596, 9793)
    'Cash repurchases' = @(88745, 86662, 7638)
    'Cash dividends' = @(17946, 29077, 33732)
}
$Half = @{
    'Revenue' = @(495447, 540472)
    'Operating income' = @(40353, 44277)
    'Net income, consolidated' = @(62994, 74864)
    'Net income attributable to Alibaba' = @(61668, 75191)
    'D&A proxy, excluding licensed copyrights' = @((15074+1633), (25233+1321))
    'Cash capex, including land use rights' = @(70177, 118155)
    'SBC, cash and noncash' = @(6870, 6731)
    'Cash paid for businesses, net of cash acquired' = @(62, 19)
    'Purchases of equity method investments' = @(1179, 2487)
    'Purchases of equity and debt securities and others' = @(18690, 66789)
    'Cash acquisitions of additional minority interests' = @(1155, 254)
    'Cash proceeds from deconsolidations and disposals of subsidiaries' = @(11825, 38)
    'Product development expense' = @(32096, 45161)
    'Goodwill and stand-alone intangible impairment' = @(0, 4458)
    'Gain (loss) on deemed disposals, disposals and revaluations in non-GAAP bridge' = @(29320, 92432)
    'Operating cash flow' = @(30771, 38635)
    'Issuer-defined free cash flow' = @(-40655, -79142)
    'Interest expense' = @(4995, 5091)
    'Cash repurchases' = @(7638, 2598)
    'Cash dividends' = @(33621, 16648)
}
# FY26 annual segment presentation. Fields: FY26 sales, FY25 sales, FY26 adjusted EBITA.
$Segments = [ordered]@{
    'Alibaba China E-commerce Group' = @(554217, 508380, 107509)
    'Alibaba International Digital Commerce Group' = @(144170, 132300, -2051)
    'Cloud Intelligence Group' = @(158132, 118028, 14265)
    'All others' = @(254367, 338347, -35737)
    'Unallocated costs and revenue' = @(2340, 1924, -5150)
    'Intersegment eliminations' = @(-89556, -102632, -2420)
    'GAAP reconciling expenses' = @($null, $null, -(11180+5079+10007))
    'Consolidated' = @(1023670, 996347, 50150)
}
# FY27 interim recast. Fields: current, prior six-month revenue, current adjusted EBITA.
$NewSegments = [ordered]@{
    'Alibaba E-commerce Group' = @(403099, 392241, 78600)
    'AI Cloud and Compute Services' = @(109410, 73332, 14466)
    'AI Labs and Applications' = @(7773, 5822, -24364)
    'All others' = @(56517, 57747, -6644)
}
$Descriptions = @{
    'Alibaba China E-commerce Group' = 'Taobao and Tmall merchant marketing, commission, direct retail and logistics, Taobao Instant Commerce and Ele.me delivery, 1688 wholesale and Fliggy travel.'
    'Alibaba International Digital Commerce Group' = 'AliExpress, Lazada, Trendyol and Daraz retail and Alibaba.com wholesale. Merchant marketing, fees, logistics, first-party sales and wholesale memberships.'
    'Cloud Intelligence Group' = 'Metered compute, storage, networking, data and AI services sold to enterprises, public-sector organizations, developers and group entities.'
    'All others' = 'Freshippo, Cainiao, Alibaba Health, Amap, Hujing, Qwen consumer, DingTalk, Lingxi and other operations. Mostly gross retail sales and logistics.'
    'Unallocated costs and revenue' = 'Corporate functions and miscellaneous items.'
    'Intersegment eliminations' = 'Internal sales and corresponding profit adjustments.'
    'GAAP reconciling expenses' = 'Noncash SBC, amortization and impairment of intangibles, goodwill impairment and other reconciling items.'
    'Consolidated' = 'US GAAP operating income on this row.'
}
$BasicSep = 19367598362
$LegalSep = 19901959514
$LegalNov = 19916161114
$AwardsDilution = 119000000
$ConvertibleDilution = 532000000
$SharesPerAds = 8
$PlacementOrdinaryShares = 710000000
$PlacementNetHkd = 79785
$BookEquity = @(989657, 986544, 1009858, 1060886)
$SepCash = 192143
$SepShortTreasury = 168017
$SepTreasuryTotal = 487929
$SepCurrentDebt = 23250
$SepDebt = @(23250, 66241, 114577, 54298, 8843)
$BankPrincipal = @(28224, 1453, 4849, 5420, 26951, 8777)
$SeniorPrincipal = @(0, 17617, 8400, 5000, 17271, 69922)
$UnusedCommittedUsd = @(2.60, 3.33)
$SepCapexCommitment = 62091
$SepSupplierFinanceInPayables = 9962
$SepTotalEquity = 1231072
$SepAntDividend = 3286
$SepUnallocated = @(1325, 1096, -786)
$SepEliminations = @(-37652, -34791, -1307)
$SepGaapReconcilingExpense = -(5826+1321+8541)
$USDOJPayment = 325
$EUFineEur = 550
# September 2025 and 2026 balance-sheet proxy, respective interim reports F-3/F-4.
$SepWorkingAssets = @(232673, 350307)
$SepWorkingPayables = @(340769, 412610)
$SepDeferredCustomerRevenue = @(71241, 90805)

function UsdB($value) {
    if ($null -eq $value) { return 'n/d' }
    return '{0:N2}' -f ($value / $CnyPerUsd / 1000)
}

$financial = @(
    '| Line (USD billions) | TTM Sep 2026 | FY26 | FY25 | FY24 |'
    '|---|---:|---:|---:|---:|'
)
$inputRows = @(
    '| Filed or derived input (RMB millions) | FY24 | FY25 | FY26 | H1 Sep 2025 | H1 Sep 2026 |'
    '|---|---:|---:|---:|---:|---:|'
)
foreach ($line in $Annual.Keys) {
    $priorHalf, $currentHalf = $null, $null
    $trailing = $null
    if ($Half.ContainsKey($line)) {
        $priorHalf, $currentHalf = $Half[$line]
        $trailing = $Annual[$line][2] + $currentHalf - $priorHalf
    }
    $fy24, $fy25, $fy26 = $Annual[$line]
    $financial += '| {0} | {1} | {2} | {3} | {4} |' -f $line,(UsdB $trailing),(UsdB $fy26),(UsdB $fy25),(UsdB $fy24)
    $inputRows += '| {0} | {1:N0} | {2:N0} | {3:N0} | {4} | {5} |' -f $line,$fy24,$fy25,$fy26,$priorHalf,$currentHalf
}
$financial += '| Capitalized internal software or R&D, separate disclosure | n/d | n/d | n/d | n/d |'
$workingCapitalProxy = ($SepWorkingAssets[1] - $SepWorkingPayables[1] - $SepDeferredCustomerRevenue[1]) - ($SepWorkingAssets[0] - $SepWorkingPayables[0] - $SepDeferredCustomerRevenue[0])
$financial += '| Working-capital investment, TTM balance-sheet proxy | {0} | n/a | n/a | n/a |' -f (UsdB $workingCapitalProxy)
$financial | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$inputRows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financial-inputs.md') -Encoding UTF8

$segmentRows = @(
    '| Segment | What it sells and how it earns | FY26 revenue | FY25 revenue | FY26 operating income measure |'
    '|---|---|---:|---:|---:|'
)
foreach ($name in $Segments.Keys) {
    $latest, $prior, $ebita = $Segments[$name]
    $segmentRows += '| {0} | {1} | {2} | {3} | {4} |' -f $name,$Descriptions[$name],(UsdB $latest),(UsdB $prior),(UsdB $ebita)
}
$segmentRows += @('', '| Latest reporting basis, H1 Sep 2026 | H1 revenue | H1 prior revenue | H1 adjusted EBITA |','|---|---:|---:|---:|')
foreach ($name in $NewSegments.Keys) {
    $latest, $prior, $ebita = $NewSegments[$name]
    $segmentRows += '| {0} | {1} | {2} | {3} |' -f $name,(UsdB $latest),(UsdB $prior),(UsdB $ebita)
}
$newSegmentTotal = 0, 0, 0
foreach ($amounts in $NewSegments.Values) {
    for ($i = 0; $i -lt 3; $i++) { $newSegmentTotal[$i] += $amounts[$i] }
}
$newRevenue = $newSegmentTotal[0] + $SepUnallocated[0] + $SepEliminations[0]
$priorRevenue = $newSegmentTotal[1] + $SepUnallocated[1] + $SepEliminations[1]
$newOperatingIncome = $newSegmentTotal[2] + $SepUnallocated[2] + $SepEliminations[2] + $SepGaapReconcilingExpense
if ($newRevenue -ne $Half['Revenue'][1] -or $priorRevenue -ne $Half['Revenue'][0] -or $newOperatingIncome -ne $Half['Operating income'][1]) {
    throw 'Interim segment reconciliation does not match the consolidated income statement.'
}
for ($i = 0; $i -lt 3; $i++) {
    $total = 0
    foreach ($name in $Segments.Keys) {
        if ($name -ne 'Consolidated') { $total += $Segments[$name][$i] }
    }
    if ($total -ne $Segments['Consolidated'][$i]) { throw 'Annual segment reconciliation does not match consolidated results.' }
}
$segmentRows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-segments.md') -Encoding UTF8

$basicNov = $BasicSep + ($LegalNov - $LegalSep)
$trailingInterest = $Annual['Interest expense'][2] + $Half['Interest expense'][1] - $Half['Interest expense'][0]
$trailingEbit = $Annual['Operating income'][2] + $Half['Operating income'][1] - $Half['Operating income'][0]
$debtTotal = ($SepDebt | Measure-Object -Sum).Sum
$bankBonds = for ($i = 0; $i -lt $BankPrincipal.Count; $i++) { UsdB ($BankPrincipal[$i] + $SeniorPrincipal[$i]) }
$returnOnEquity = for ($i = 0; $i -lt 3; $i++) { '{0:P1}' -f ($Annual['Net income attributable to Alibaba'][$i] / (($BookEquity[$i]+$BookEquity[$i+1])/2)) }
$out = @(
    'ECB cross rates: {0:N6} CNY/USD, {1:N6} HKD/USD, {2:N4} USD/EUR' -f $CnyPerUsd,($HkdPerEur/$UsdPerEur),$UsdPerEur
    'Economic ordinary shares estimated at Nov month-end: {0:N0}' -f $basicNov
    'Basic ADS equivalents: {0:N3} million' -f ($basicNov / $SharesPerAds / 1000000)
    'ADS equivalents, awards only: {0:N3} million' -f (($basicNov+$AwardsDilution) / $SharesPerAds / 1000000)
    'ADS equivalents, gross if-converted and awards: {0:N3} million' -f (($basicNov+$AwardsDilution+$ConvertibleDilution) / $SharesPerAds / 1000000)
    'HKEX issued less GAAP outstanding at September: {0:N0}' -f ($LegalSep-$BasicSep)
    'Net share placement proceeds, translated USD bn: ' + (UsdB ($PlacementNetHkd*$CnyPerHkd))
    'Cash and short-term holdings USD bn: ' + (UsdB ($SepCash+$SepShortTreasury))
    'Cash and all unrestricted treasury holdings USD bn: ' + (UsdB $SepTreasuryTotal)
    'Debt components USD bn: ' + (($SepDebt | ForEach-Object { UsdB $_ }) -join ', ')
    'Debt total USD bn: ' + (UsdB $debtTotal)
    'Treasury holdings less debt USD bn: ' + (UsdB ($SepTreasuryTotal-$debtTotal))
    'Debt to total capital September: {0:P2}' -f ($debtTotal / ($debtTotal+$SepTotalEquity))
    'Current debt coverage by cash and short-term holdings: {0:N1}x' -f (($SepCash+$SepShortTreasury)/$SepCurrentDebt)
    'Bank plus straight-note principal by March fiscal maturity buckets USD bn: ' + ($bankBonds -join ', ')
    'Last quantified unused committed facilities USD bn: {0:N2}' -f (($UnusedCommittedUsd | Measure-Object -Sum).Sum)
    'EBIT/interest, TTM and FY26, FY25, FY24: {0:N2}x, {1:N2}x, {2:N2}x, {3:N2}x' -f ($trailingEbit/$trailingInterest),($Annual['Operating income'][2]/$Annual['Interest expense'][2]),($Annual['Operating income'][1]/$Annual['Interest expense'][1]),($Annual['Operating income'][0]/$Annual['Interest expense'][0])
    'Return on average parent book equity FY24 through FY26: ' + ($returnOnEquity -join ', ')
    'Capital contracted but not accrued USD bn: ' + (UsdB $SepCapexCommitment)
    'Supplier finance carried in payables USD bn: ' + (UsdB $SepSupplierFinanceInPayables)
    'Ant H1 dividend USD bn: ' + (UsdB $SepAntDividend)
    'EU fine translated USD bn: ' + (UsdB ($EUFineEur*$CnyPerEur))
    'Alibaba DOJ payment USD bn: {0:N2}' -f ($USDOJPayment/1000)
    'Recast H1 eliminations and unallocated revenues reconcile to consolidated. GAAP reconciling expense USD bn: ' + (UsdB $SepGaapReconcilingExpense)
)
$out | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-baseline-results.txt') -Encoding UTF8
$financial
$segmentRows
$out
