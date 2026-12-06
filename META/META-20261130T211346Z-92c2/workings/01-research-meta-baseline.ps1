$ErrorActionPreference = 'Stop'

# USD millions and millions of shares unless otherwise labeled.
# Forms 10-K 2025 and 2022 and Form 10-Q Q3 2026, statements and segment notes.
$metrics = @('Revenue','EBIT','PretaxIncome','NetIncome','RAndD','DA','SbcCashFlow','SbcExpense',
    'CFO','PPE','LeasePrincipal','AcquisitionsAndIntangibles','PrivateEquityPurchases',
    'HeldForSalePayments','VentureDistributions','PpeSaleProceeds')
$financials = [ordered]@{
    FY2025 = @(200966,83276,85932,60458,57372,18616,20427,20427,115800,69691,2524,4231,18330,2432,2554,0)
    FY2024 = @(164501,69380,70663,62360,43873,15498,16690,16690,91328,37256,1969,270,11,0,0,0)
    FY2023 = @(134902,46751,47428,39098,38483,11178,14027,14027,71113,27045,1058,629,1,0,0,0)
    M9_2026 = @(181712,54635,53509,52481,59409,19509,21053,20939,96873,83055,2769,584,2544,1612,1037,0)
    M9_2025 = @(141073,58531,60578,37690,40237,13205,14537,14537,79586,48308,1770,815,18260,1797,0,0)
    FY2022 = @(116609,28944,28819,23200,35338,8686,11992,11992,50475,31431,850,1312,5,0,0,245)
    FY2021 = @(117929,46753,47284,39370,24655,7967,9164,9164,57683,18690,677,851,47,0,0,123)
}
# Cash-flow signs: receivables, prepaids/other current assets, payables,
# accrued/other current liabilities, partners payable, other assets, other liabilities.
$workingCapital = @{
    FY2025 = @(-1815,-89,-14,1077,0,-481,437)
    FY2024 = @(-1485,-698,373,323,0,-270,2805)
    FY2023 = @(-2399,559,51,5081,0,-80,624)
    M9_2026 = @(-3272,-4166,1242,7602,0,-4973,2910)
    M9_2025 = @(660,-348,-637,-2883,0,-209,868)
    FY2022 = @(231,162,210,4210,90,-106,886)
    FY2021 = @(-3110,-1750,1436,3544,-12,-349,941)
}
$segmentMetrics = @('Advertising','FoAOtherRevenue','FoARevenue','FoAEBIT','RLRevenue','RLEBIT')
$segmentInputs = [ordered]@{
    FY2025 = @(196175,2584,198759,102469,2207,-19193)
    FY2024 = @(160633,1722,162355,87109,2146,-17729)
    FY2023 = @(131948,1058,133006,62871,1896,-16120)
    M9_2026 = @(177449,2987,180436,67410,1276,-12775)
    M9_2025 = @(138037,1784,139821,71702,1252,-13171)
}
$fy2025Arpp = [decimal]57.03
$q3Revenue = [decimal]64601
$q3Ebit = [decimal]12988
$q3FoARevenue = [decimal]64158
$q3FoAEbit = [decimal]17117
$q3DapMillions = [decimal]3640
$q3RLRevenue = [decimal]443
$q3RLLoss = [decimal]4129
$taxCharge = [decimal]15930
$taxBenefit = [decimal]8030
$q3AgCharge = [decimal]9890
$nineMonthAgCharge = [decimal]11890
$severance = [decimal]1180
$lifeChange = [decimal]2920
$restructuring2023 = [decimal]3450

# September balance sheet and October/November Forms 8-K.
$usdPerEur = [decimal]1.0894  # ECB USD per EUR on 2026-11-30.
$cashItems = @(11222,71227)
$debtCarryingItems = @(2747,80922)
$operatingLeaseItems = @(2522,28651)
$legalAccrualItems = @(11577,8304)
$existingNotes = [ordered]@{'2026'=0;'2027'=2750;'2028'=1500;'2029'=1000;'2030'=5000;'2031 onward'=73750}
$novemberUsdNotes = [ordered]@{'2031'=3250;'2033'=3250;'2036'=4000;'2046'=1750;'2056'=2750}
$novemberEurNotes = [ordered]@{'2031'=1750;'2033'=1250;'2035'=1000;'2038'=1750;'2044'=1750;'2065'=1500}
$classAOct16 = [decimal]2214.472367
$classBOct16 = [decimal]341.768886
$q3BasicShares = [decimal]2552
$q3DilutedShares = [decimal]2573
$preferredDepositShares = [decimal]250
$preferredOptionDepositShares = [decimal]37.5
$preferredInterest = [decimal]0.05
$preferredFacePerShare = [decimal]1000
$preferredDividendRate = [decimal]0.065
$preferredMinConversion = [decimal]1.3620
$preferredMaxConversion = [decimal]1.6000
$forwardShares = [decimal]40
$forwardOptionShares = [decimal]6
$initialForwardPrice = [decimal]622.91875


# Additional sourced disclosures. USD millions except foreign amounts and rates.
$extraCashTax = [ordered]@{FY2025=7578; FY2024=10554; FY2023=6607; M9_2026=2926; M9_2025=6293}
$fy2026CapexGuidanceLow = [decimal]135000
$fy2026CapexGuidanceHigh = [decimal]145000
$newMexicoPenalty = [decimal]25000
$newMexicoInterestRate = [decimal]0.15
$spanishDamagesEur = [decimal]542
$euDmaFineEur = [decimal]200

function Get-DecimalSum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

$discountFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $discountFactor *= [decimal]1.10 }
$knownPresentValue = [decimal]::Round([decimal]100 / $discountFactor, 4)
if ($knownPresentValue -ne [decimal]82.6446) { throw 'Decimal arithmetic check failed.' }
"Decimal check = $knownPresentValue"

$results = [ordered]@{}
foreach ($period in $financials.Keys) {
    $values = [ordered]@{}
    for ($i = 0; $i -lt $metrics.Count; $i++) { $values[$metrics[$i]] = [decimal]$financials[$period][$i] }
    $values['CurrentWCInvestment'] = -(Get-DecimalSum ($workingCapital[$period][0..4]))
    $values['AllOperatingAssetLiabilityInvestment'] = -(Get-DecimalSum $workingCapital[$period])
    $values['IssuerCashCapex'] = $values.PPE + $values.LeasePrincipal - $values.PpeSaleProceeds
    $values['IssuerFCF'] = $values.CFO - $values.IssuerCashCapex
    $values['Tax'] = $values.PretaxIncome - $values.NetIncome
    $results[$period] = $values
}
$ttm = [ordered]@{}
foreach ($metric in $results.FY2025.Keys) {
    $ttm[$metric] = $results.FY2025[$metric] + $results.M9_2026[$metric] - $results.M9_2025[$metric]
}
$results['TTM2026'] = $ttm
foreach ($period in $results.Keys) {
    ""
    "$period (USD millions)"
    foreach ($metric in $results[$period].Keys) { "  {0} = {1:N3}" -f $metric, $results[$period][$metric] }
    "  EBIT margin % = {0:N3}" -f (100 * $results[$period].EBIT / $results[$period].Revenue)
}

$segments = [ordered]@{}
foreach ($period in $segmentInputs.Keys) {
    $values = [ordered]@{}
    for ($i = 0; $i -lt $segmentMetrics.Count; $i++) { $values[$segmentMetrics[$i]] = [decimal]$segmentInputs[$period][$i] }
    $segments[$period] = $values
}
$ttmSegments = [ordered]@{}
foreach ($metric in $segmentMetrics) {
    $ttmSegments[$metric] = $segments.FY2025[$metric] + $segments.M9_2026[$metric] - $segments.M9_2025[$metric]
}
$segments['TTM2026'] = $ttmSegments
foreach ($period in $segments.Keys) {
    $values = $segments[$period]
    if ($values.FoARevenue + $values.RLRevenue -ne $results[$period].Revenue -or
        $values.FoAEBIT + $values.RLEBIT -ne $results[$period].EBIT -or
        $values.Advertising + $values.FoAOtherRevenue -ne $values.FoARevenue) {
        throw "Segment reconciliation failed for $period."
    }
    ""
    "$period segments (USD millions)"
    foreach ($metric in $values.Keys) { "  {0} = {1:N3}" -f $metric, $values[$metric] }
    "  Ad share of group revenue % = {0:N3}" -f (100 * $values.Advertising / $results[$period].Revenue)
    "  FoA margin % = {0:N3}" -f (100 * $values.FoAEBIT / $values.FoARevenue)
}

$annualMargin = $segments.FY2025.FoAEBIT / $segments.FY2025.FoARevenue
"FY2025 estimated FoA EBIT / allocated costs per active person = {0:N2} / {1:N2}" -f ($fy2025Arpp * $annualMargin), ($fy2025Arpp * (1 - $annualMargin))
"Q3 2026 FoA EBIT / allocated costs per September active person = {0:N2} / {1:N2}" -f ($q3FoAEbit / $q3DapMillions), (($q3FoARevenue - $q3FoAEbit) / $q3DapMillions)
"Q3 group / FoA EBIT margin % ex identified settlement charge = {0:N2} / {1:N2}" -f (100 * ($q3Ebit + $q3AgCharge) / $q3Revenue), (100 * ($q3FoAEbit + $q3AgCharge) / $q3FoARevenue)
"Q3 Reality Labs operating costs = {0:N3}" -f ($q3RLRevenue + $q3RLLoss)
"FY2025 net income / tax rate % ex law-change charge = {0:N3} / {1:N2}" -f ($results.FY2025.NetIncome + $taxCharge), (100 * ($results.FY2025.Tax - $taxCharge) / $results.FY2025.PretaxIncome)
"TTM net income / tax rate % ex Q1 tax benefit = {0:N3} / {1:N2}" -f ($ttm.NetIncome - $taxBenefit), (100 * ($ttm.Tax + $taxBenefit) / $ttm.PretaxIncome)
"FY2025 EBIT at prior estimated useful life = {0:N3}" -f ($results.FY2025.EBIT - $lifeChange)
"FY2023 EBIT ex restructuring = {0:N3}" -f ($results.FY2023.EBIT + $restructuring2023)
"TTM EBIT ex identified settlement charge / also ex May severance = {0:N3} / {1:N3}" -f ($ttm.EBIT + $nineMonthAgCharge), ($ttm.EBIT + $nineMonthAgCharge + $severance)

"Cash and marketable securities = {0:N3}" -f (Get-DecimalSum $cashItems)
"Notes carrying amount = {0:N3}" -f (Get-DecimalSum $debtCarryingItems)
"Operating lease liabilities = {0:N3}" -f (Get-DecimalSum $operatingLeaseItems)
"Legal accruals = {0:N3}" -f (Get-DecimalSum $legalAccrualItems)
"Post-offering face debt = {0:N3}" -f ((Get-DecimalSum $existingNotes.Values) + (Get-DecimalSum $novemberUsdNotes.Values) + (Get-DecimalSum $novemberEurNotes.Values) * $usdPerEur)
foreach ($year in $novemberEurNotes.Keys) {
    "EUR notes due {0} = EUR {1:N3} / USD {2:N3}" -f $year, $novemberEurNotes[$year], ($novemberEurNotes[$year] * $usdPerEur)
}
"October 16 basic shares in millions = {0:N6}" -f ($classAOct16 + $classBOct16)
"Diluted share proxy in millions = {0:N6}" -f ($classAOct16 + $classBOct16 + $q3DilutedShares - $q3BasicShares)
"Initial forward exercise proceeds, base / full option = {0:N3} / {1:N3}" -f ($forwardShares * $initialForwardPrice), (($forwardShares + $forwardOptionShares) * $initialForwardPrice)
foreach ($depositShares in @($preferredDepositShares, ($preferredDepositShares + $preferredOptionDepositShares))) {
    $preferredShares = $depositShares * $preferredInterest
    $preference = $preferredShares * $preferredFacePerShare
    "Preferred {0:N1}m receipts, face / annual dividend / conversion range = {1:N3} / {2:N3} / {3:N3} to {4:N3}m shares" -f $depositShares, $preference, ($preference * $preferredDividendRate), ($preferredShares * $preferredMinConversion), ($preferredShares * $preferredMaxConversion)
}


"TTM cash income taxes = {0:N3}" -f ([decimal]$extraCashTax.FY2025 + [decimal]$extraCashTax.M9_2026 - [decimal]$extraCashTax.M9_2025)
"FY2026 guidance implied Q4 issuer capex = {0:N3} to {1:N3}" -f ($fy2026CapexGuidanceLow - $results.M9_2026.IssuerCashCapex), ($fy2026CapexGuidanceHigh - $results.M9_2026.IssuerCashCapex)
"New Mexico annual interest at full judgment face, before litigation changes = {0:N3}" -f ($newMexicoPenalty * $newMexicoInterestRate)
"Spanish civil damages and EU DMA fine at ECB USD rate = {0:N3} / {1:N3}" -f ($spanishDamagesEur * $usdPerEur), ($euDmaFineEur * $usdPerEur)

