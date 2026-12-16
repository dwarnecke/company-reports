$ErrorActionPreference = 'Stop'

# Units are USD thousands, except shares. Annual sources are the FY2025,
# FY2022, FY2020 and FY2017 Werner filings. Interim source is the September 2026 10-Q.
# WorkingCapitalCash is AR, other current assets, AP and other current liabilities.
$financials = [ordered]@{
    'FY25' = @(2974396,11657,-22998,-14399,286321,250364,87618,-3262,-16422,-16700,-11806,10691,0,6042,4360,181830,39053)
    'FY24' = @(3030258,66148,33570,34233,290405,413799,178912,53260,16703,-10391,23423,8856,0,6042,3820,329734,39212)
    'FY23' = @(3283499,176416,112290,112382,299509,598785,190087,73921,10266,3288,8970,11943,188,2931,3385,474366,33535)
    '9M26' = @(2693045,37904,7469,8683,231871,166453,137799,-44897,6177,15251,-9936,9014,184755,2000,2865,188718,34361)
    '9M25' = @(2236761,47468,12318,13389,212990,164554,71254,-45838,-7585,11445,4245,7695,0,6032,3060,119539,28825)
    'FY22' = @(3289978,323076,245580,241256,279923,507252,189673,3174,-18333,-3665,-6679,12486,184118,20250,0,448711,11828)
    'FY21' = @(2734372,309146,261478,259052,267700,370850,177801,-101007,-27903,14742,-24118,10807,201845,10000,0,332819,4423)
    'FY20' = @(2372178,227438,169078,169078,263286,413065,146824,-18258,-7390,-2483,37216,8903,0,5000,0,445909,4215)
    'FY19' = @(2463701,225472,166944,166944,249527,420748,136873,15081,975,-7537,-12095,8077,0,0,0,426644,6854)
    'FY18' = @(2457914,224215,168148,168148,230151,519872,170900,-33753,-9979,7559,14047,7394,0,0,0,418159,2695)
    'FY17' = @(2116737,143820,202889,202889,217639,316343,117498,-42802,19183,5831,-140,4546,0,0,0,281838,2243)
    'FY16' = @(2008991,126070,79129,79129,209728,537838,108231,-10349,4979,-5272,18291,2381,0,0,0,312397,2577)
    'FY15' = @(2093529,200456,123714,123714,193209,454097,102614,15704,9455,7256,-9362,4361,0,0,0,370392,1974)
}
$rowNames = @('Revenue','Operating income','Consolidated net income','Net income attributable to Werner','D&A','Gross capex','Disposal proceeds','AR cash flow','Other current assets cash flow','AP cash flow','Other current liabilities cash flow','Noncash equity compensation','Net cash acquisitions','Equity security investment','Equity method purchases','Operating cash flow','Gross interest')
$basicShares = [decimal]59977156
$dilutiveAwards = [decimal]328000
$repurchase2024 = [decimal]67069000
$repurchase2025 = [decimal]55553000
$bought2024 = [decimal]1787810
$bought2025 = [decimal]2113007
$leasePrincipal = [decimal]44353
$creditFacilities = [decimal]803000
$cash = [decimal]39200
$standardTaxRate = [decimal]0.25
# Balance-sheet equity including temporary equity, gross credit debt and cash, FY21–FY25.
$equity = @([decimal]1363497,[decimal]1482334,[decimal]1566946,[decimal]1493876,[decimal]1391005)
$creditDebt = @([decimal]427500,[decimal]693750,[decimal]648750,[decimal]650000,[decimal]752000)
$cashHistory = @([decimal]54196,[decimal]107240,[decimal]61723,[decimal]40752,[decimal]59922)
$reportedAdjustedEbit = @([decimal]333200,[decimal]189700,[decimal]73700,[decimal]37000)
$adjustedInterimEbit = @([decimal]60504,[decimal]25662)
$proFormaAnnualRevenue = [decimal]3592489 # FirstFleet acquisition 8-K/A, Exhibit 99.3.
$proFormaNineMonths26 = [decimal]2742817
$proFormaNineMonths25 = [decimal]2702952
$firstFleetCalendarEbit = [decimal]13096
$proFormaCombinedEbit = [decimal]23655
$firstFleetAccountingConsideration = [decimal]214755
$firstFleetAssumedFinanceLeases = [decimal]57196

if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21 -or ([decimal]120 - 90) / 120 -ne [decimal]0.25) {
    throw 'Decimal check failed.'
}
$ttm = for ($index = 0; $index -lt $rowNames.Count; $index++) {
    [decimal]$financials.FY25[$index] + [decimal]$financials['9M26'][$index] - [decimal]$financials['9M25'][$index]
}
$financials['TTM'] = @($ttm)
foreach ($period in @('TTM','FY25','FY24','FY23','FY22','FY21','FY20','FY19','FY18','FY17','FY16','FY15','9M26','9M25')) {
    $value = $financials[$period]
    $capitalInvestment = -([decimal]$value[7] + [decimal]$value[8] + [decimal]$value[9] + [decimal]$value[10])
    $netCapex = [decimal]$value[5] - [decimal]$value[6]
    $margin = [decimal]$value[1] / [decimal]$value[0] * 100
    $equityInvestment = [decimal]$value[13] + [decimal]$value[14]
    '{0}: revenue {1}; operating income {2}; net income {3}; attributable {4}; D&A {5}; gross capex {6}; sales {7}; net capex {8}; working-capital investment {9}; SBC {10}; acquisition cash {11}; equity investments {12}; CFO {13}; gross interest {14}; margin {15:N2}%' -f $period,$value[0],$value[1],$value[2],$value[3],$value[4],$value[5],$value[6],$netCapex,$capitalInvestment,$value[11],$value[12],$equityInvestment,$value[15],$value[16],$margin
}
'Proxy diluted shares: {0:N0}' -f ($basicShares + $dilutiveAwards)
'Repurchase prices FY24 {0:N2}, FY25 {1:N2}, combined {2:N2}' -f ($repurchase2024/$bought2024),($repurchase2025/$bought2025),(($repurchase2024+$repurchase2025)/($bought2024+$bought2025))
'TTM EBIT/gross interest {0:N3}; TTM EBIT plus D&A/gross interest {1:N2}; 9M26 EBIT/gross interest {2:N2}' -f ($ttm[1]/$ttm[16]),(($ttm[1]+$ttm[4])/$ttm[16]),([decimal]$financials['9M26'][1]/[decimal]$financials['9M26'][16])
'September 30 net financial debt including finance leases: {0:N0}' -f ($creditFacilities + $leasePrincipal - $cash)
'TTM company-adjusted EBIT (USD thousands, rounded): {0:N0}' -f ($reportedAdjustedEbit[3]+$adjustedInterimEbit[0]-$adjustedInterimEbit[1])
$years = @('FY22','FY23','FY24','FY25')
for ($index = 0; $index -lt $years.Count; $index++) {
    $end = $index + 1
    $priorCapital = $equity[$index] + $creditDebt[$index] - $cashHistory[$index]
    $endingCapital = $equity[$end] + $creditDebt[$end] - $cashHistory[$end]
    $averageCapital = ($priorCapital + $endingCapital) / 2
    $ebit = [decimal]$financials[$years[$index]][1]
    '{0} book ROIC proxy (reported / management-adjusted): {1:P1} / {2:P1}' -f $years[$index],($ebit*(1-$standardTaxRate)/$averageCapital),($reportedAdjustedEbit[$index]*(1-$standardTaxRate)/$averageCapital)
}
'FirstFleet proportion of nine month reported growth: {0:P1}; pro forma nine month revenue growth: {1:P1}' -f ([decimal]447700/([decimal]2693045-2236761)),($proFormaNineMonths26/$proFormaNineMonths25-1)
'Pro forma TTM revenue (USD thousands): {0:N0}' -f ($proFormaAnnualRevenue+$proFormaNineMonths26-$proFormaNineMonths25)
'FirstFleet historical EBIT margin {0:P1}; 2025 incremental pro forma after-tax EBIT yield on consideration and finance leases {1:P1}' -f ($firstFleetCalendarEbit/($proFormaAnnualRevenue-[decimal]$financials.FY25[0])),(($proFormaCombinedEbit-[decimal]$financials.FY25[1])*(1-$standardTaxRate)/($firstFleetAccountingConsideration+$firstFleetAssumedFinanceLeases))
