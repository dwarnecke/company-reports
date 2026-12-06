# All financial inputs are in USD thousands. Data order is FY25, FY24, FY23, 9M26, 9M25.
$inputs = [ordered]@{
    'Reported revenue'                      = [decimal[]](3510,37314,371206,24308,2646)
    'Operating income'                      = [decimal[]](-664571,-466566,-222538,-377562,-509807)
    'Net income'                            = [decimal[]](-581599,-366252,-153610,-325522,-450986)
    'Internal R&D expense'                  = [decimal[]](284806,310236,387332,207614,201280)
    'Acquired in-process R&D expense'       = [decimal[]](96253,0,0,14148,96253)
    'G&A expense'                           = [decimal[]](73542,72977,76162,52603,55143)
    'Net collaboration expense'             = [decimal[]](213480,120667,130250,127505,159777)
    'D&A'                                   = [decimal[]](19479,19259,19837,12837,13818)
    'Cash PP&E capex'                        = [decimal[]](914,1901,9470,1566,397)
    'SBC'                                   = [decimal[]](72499,86567,81028,51601,54423)
    'Cash purchased in-process R&D'          = [decimal[]](25000,0,2500,1648,25000)
    'Cash strategic equity purchases gross' = [decimal[]](9700,23183,0,22843,9700)
    'Operating cash flow'                   = [decimal[]](-345014,-142774,-260375,-282079,-252461)
}
$ar       = [decimal[]](25000,175000,-200000,0,25000)
$prepaids = [decimal[]](3337,5285,23219,-5267,-515)
$ap       = [decimal[]](44894,-27283,-20247,2294,40473)
$deferred = [decimal[]](-397,-1949,5794,-13225,-2550)
$cashAndMarketable = [decimal]2276.569
$vertexFullYear2025 = [decimal]115.8
$vertexInfusionLowerBound2025 = [decimal]60
$bluebirdRevenue2024 = [decimal]83.8
$bluebirdCostOfSales2024 = [decimal]89.4
$bluebirdInfusions2024 = [decimal]37
$vertexNineMonths2026 = [decimal]218.5
$vertexNineMonths2025 = [decimal]61.5
$casgevyEconomicShare = [decimal]0.40
$commonSharesYearEnd2024 = [decimal]85741981
$commonSharesYearEnd2025 = [decimal]95894341
$leaseCurrent = [decimal]18.680
$leaseLongTerm = [decimal]174.213
$notePrincipal = [decimal]600
$annualCoupon = [decimal]0.017308
$noteSharesPerThousand = [decimal]13.0617
$commonShares = [decimal]97000813
$restricted = [decimal]1976199
$espp = [decimal]5179
$options = [decimal]6647199
$optionStrike = [decimal]56.07

# Exact test for the trailing-period bridge, including a decimal.
if (([decimal]1.25 + [decimal]2.50 - [decimal]0.75) -ne [decimal]3) {
    throw 'Trailing period calculation failed.'
}
$inputs['Working-capital investment'] = [decimal[]]@(for ($i=0; $i -lt $ar.Count; $i++) {
    -($ar[$i] + $prepaids[$i] + $ap[$i] + $deferred[$i])
})
'| Line (USD millions) | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($entry in $inputs.GetEnumerator()) {
    $v = $entry.Value
    $ttm = $v[0] + $v[3] - $v[4]
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} |' -f $entry.Key,($ttm/1000),($v[0]/1000),($v[1]/1000),($v[2]/1000)
}
$ttmOp = $inputs['Operating income'][0] + $inputs['Operating income'][3] - $inputs['Operating income'][4]
''
'Net cash at face (USD m): {0:F3}' -f ($cashAndMarketable - $notePrincipal)
'Annual cash coupon (USD m): {0:F3}' -f ($notePrincipal * $annualCoupon)
'Annualized coverage at TTM EBIT: {0:F2}' -f ($ttmOp / 1000 / ($notePrincipal * $annualCoupon))
'Initial note conversion shares: {0:F0}' -f ($notePrincipal * 1000 * $noteSharesPerThousand)
'Basic-plus-restricted-and-ESPP share count: {0:F0}' -f ($commonShares + $restricted + $espp)
'Gross employee diluted share count: {0:F0}' -f ($commonShares + $restricted + $espp + $options)
'Gross employee diluted with initial note conversion: {0:F0}' -f ($commonShares + $restricted + $espp + $options + $notePrincipal * 1000 * $noteSharesPerThousand)
'Gross option exercise proceeds if all exercised (USD m): {0:F3}' -f ($options * $optionStrike / 1000000)

$vertexTtm = $vertexFullYear2025 + $vertexNineMonths2026 - $vertexNineMonths2025
'Vertex CASGEVY TTM sales (USD m): {0:F1}' -f $vertexTtm
'Attributed CASGEVY TTM sales (USD m): {0:F2}' -f ($vertexTtm * $casgevyEconomicShare)
'FY25 basic share growth: {0:P1}' -f ($commonSharesYearEnd2025 / $commonSharesYearEnd2024 - 1)
'Operating lease liabilities (USD m): {0:F3}' -f ($leaseCurrent + $leaseLongTerm)
'FY25 CASGEVY net sales per infusion upper bound (USD m): {0:F2}' -f ($vertexFullYear2025 / $vertexInfusionLowerBound2025)
'Bluebird FY24 period sales per infusion (USD m): {0:F2}' -f ($bluebirdRevenue2024 / $bluebirdInfusions2024)
'Bluebird FY24 period cost of sales per infusion (USD m): {0:F2}' -f ($bluebirdCostOfSales2024 / $bluebirdInfusions2024)
