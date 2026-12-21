$ErrorActionPreference = 'Stop'

# Filing inputs are USD thousands, except actual share counts and where noted.
# Periods: FY2023, FY2024, FY2025, 9M2025, 9M2026.
# Netflix FY2025 10-K, pp. 39, 41-43; Q3 2026 10-Q, pp. 3, 5-7.
$inputs = [ordered]@{
    Revenue = @(33723297, 39000966, 45183036, 33132274, 37683871)
    EBIT = @(6954003, 10417614, 13326603, 10369940, 12608207)
    NetIncome = @(5407990, 8711631, 10981201, 8562680, 12348132)
    Interest = @(699826, 718733, 776510, 542115, 622463)
    PretaxIncome = @(6205405, 9965657, 12722552, 9954811, 14932577)
    Tax = @(797415, 1254026, 1741351, 1392131, 2584445)
    ContentAmortization = @(14197437, 15301517, 16422166, 11657930, 12764663)
    OtherDA = @(356947, 328914, 333389, 247406, 306205)
    PPECapex = @(348552, 439538, 688220, 448885, 693540)
    OtherCurrentAssetCashFlow = @(-181003, 22180, -790661, -477647, -729342)
    PayableCashFlow = @(93502, 121353, -8039, -125929, -111032)
    AccruedCashFlow = @(103565, 191899, 881218, 746329, 131620)
    DeferredRevenueCashFlow = @(178708, 77844, 254917, 203862, 3903)
    OtherNoncurrentOperatingCashFlow = @(-310920, -446351, -793655, -550473, -699372)
    StockCompensation = @(339368, 272588, 368449, 233825, 405440)
    ContentAdditions = @(12554703, 16223617, 17096617, 12039405, 14934230)
    ContentLiabilityCashFlow = @(-585602, -779135, -610838, -601043, -43070)
    AcquisitionsCashNet = @(0, 0, 17194, 0, 585744)
    WBDTerminationFeePretax = @(0, 0, 0, 0, 2800000)
    BrazilPriorPeriodExpensePretax = @(0, 0, 619000, 619000, 0)
    BrazilPriorPeriodCash = @(0, 0, 0, 0, 729000)
    CashFromOperations = @(7274301, 7361364, 10149273, 8037631, 10196296)
    CashBuybacks = @(6045347, 6263746, 9127167, 7047608, 10781716)
}

# Balance dates are Dec 2022 through Dec 2025, then Sep 2026.
# FY2022, FY2024, FY2025 10-Ks and Q3 2026 10-Q, Consolidated Balance Sheets.
$equity = @(20777401, 20588313, 24743567, 26615488, 29286253)
$shortDebt = @(0, 399844, 1784453, 998865, 2474796)
$longDebt = @(14353076, 14143417, 13798351, 13463971, 12657598)
$cash = @(5147176, 7116913, 7804733, 9033681, 8194275)
$shortInvestments = @(911276, 20973, 1779006, 28678, 28678)
$periodEndShares = @(4453467760, 4327595840, 4277571000, 4222162150, 4106325903)
$buybackShares = @(145137900, 98619350, 86536215, 130349765) # FY23-25 and 9M26.
$quarterBasicAverage = 4134463000
$quarterDilutedAverage = 4195127000
$undrawnRevolver = 3000000
$debtServiceNext12Months = 3193514
$debtParAtSeptember = 15337000
$revenue9M2024 = 28754453 # Q3 2025 10-Q, p. 3.
$earlyRevenue = @(24996056, 29697844, 31615550) # FY20-22, FY22 10-K.
$earlyEBIT = @(4585289, 6194509, 5632831)
$guidanceFY2026Revenue = 51100000 # October 2026 shareholder letter.
$guidanceFY2026Ads = 2700000
$geographyRevenue = [ordered]@{
    UCAN = @(19957152, 14617882, 16305180)
    EMEA = @(14514646, 10641903, 12138506)
    LATAM = @(5357521, 3939582, 4683951)
    APAC = @(5353717, 3932907, 4556234)
} # FY25, 9M25, 9M26 from F25 Note 2 and Q26 Note 2.
$debtMaturitiesMillions = [ordered]@{
    '2026-11' = 1000
    '2027-05' = 1476
    '2028-04' = 1600
    '2028-11' = 1900
    '2029-05' = @(1249, 800)
    '2029-11' = @(1363, 900)
    '2030-06' = @(1249, 1000)
    '2034-08' = 1000
    '2036-08' = 1000
    '2054-08' = 800
}

function Get-Trailing([array]$values) {
    return ($values[2] - $values[3] + $values[4])
}

$derived = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $derived[$line] = @((Get-Trailing $inputs[$line])) + $inputs[$line][0..2]
}

$displayRows = [ordered]@{}
foreach ($line in $derived.Keys) {
    $displayRows[$line] = $derived[$line]
}
$displayRows['WorkingCapitalInvestment'] = @(
    for ($index = 0; $index -lt 4; $index++) {
        -($derived.OtherCurrentAssetCashFlow[$index] + $derived.PayableCashFlow[$index] +
            $derived.AccruedCashFlow[$index] + $derived.DeferredRevenueCashFlow[$index] +
            $derived.OtherNoncurrentOperatingCashFlow[$index])
    }
)
$displayRows['ContentCashPaid'] = @(
    for ($index = 0; $index -lt 4; $index++) {
        $derived.ContentAdditions[$index] - $derived.ContentLiabilityCashFlow[$index]
    }
)
$displayRows['ContentNetCashReinvestment'] = @(0..3 | ForEach-Object {
    $displayRows.ContentCashPaid[$_] - $derived.ContentAmortization[$_]
})
$displayRows['CFOlessPPE'] = @(0..3 | ForEach-Object {
    $derived.CashFromOperations[$_] - $derived.PPECapex[$_]
})
$displayRows['TotalDA'] = @(0..3 | ForEach-Object {
    $derived.ContentAmortization[$_] + $derived.OtherDA[$_]
})

'Financials (USD billions)'
foreach ($line in $displayRows.Keys) {
    '{0,-33} {1,9:N3} {2,9:N3} {3,9:N3} {4,9:N3}' -f $line,
        ($displayRows[$line][0] / 1e6), ($displayRows[$line][3] / 1e6),
        ($displayRows[$line][2] / 1e6), ($displayRows[$line][1] / 1e6)
}
$operatingMargin = @(0..3 | ForEach-Object { $derived.EBIT[$_] / $derived.Revenue[$_] })
'Operating margins TTM, 2023, 2024, 2025: {0:P2}, {1:P2}, {2:P2}, {3:P2}' -f $operatingMargin
'Illustrative TTM FCF before tax effects on one-offs (USD bn): {0:N3}' -f (
    ($displayRows.CFOlessPPE[0] - $derived.WBDTerminationFeePretax[0] + $derived.BrazilPriorPeriodCash[0]) / 1e6)
'Cash and ST investments (USD bn): {0:N3}; including revolver: {1:N3}; versus filed 12-month debt service: {2:N2}x' -f (
    ($cash[4] + $shortInvestments[4]) / 1e6), (($cash[4] + $shortInvestments[4] + $undrawnRevolver) / 1e6),
    (($cash[4] + $shortInvestments[4]) / $debtServiceNext12Months)
'Net debt at par (USD bn): {0:N3}; TTM EBIT / gross interest: {1:N2}x' -f (
    ($debtParAtSeptember - $cash[4] - $shortInvestments[4]) / 1e6), ($derived.EBIT[0] / $derived.Interest[0])
'Point-in-time diluted share estimate: {0:N0}' -f ($periodEndShares[4] + $quarterDilutedAverage - $quarterBasicAverage)
'Net split-adjusted share count change from FY22: {0:P2}' -f ($periodEndShares[4] / $periodEndShares[0] - 1)
'Cash repurchases 2023 to 9M2026 (USD bn): {0:N3}; gross shares repurchased (million): {1:N3}' -f (
    ($inputs.CashBuybacks[0] + $inputs.CashBuybacks[1] + $inputs.CashBuybacks[2] + $inputs.CashBuybacks[4]) / 1e6),
    (($buybackShares | Measure-Object -Sum).Sum / 1e6)
'Book invested capital (equity plus debt less cash and short-term investments, USD bn)'
$invested = @(0..4 | ForEach-Object {
    $equity[$_] + $shortDebt[$_] + $longDebt[$_] - $cash[$_] - $shortInvestments[$_]
})
for ($index = 0; $index -lt 5; $index++) {
    '{0}: {1:N3}, period-end shares (million) {2:N3}' -f $index, ($invested[$index] / 1e6), ($periodEndShares[$index] / 1e6)
}
for ($index = 0; $index -lt 3; $index++) {
    $effectiveTax = $inputs.Tax[$index] / $inputs.PretaxIncome[$index]
    $averageCapital = ($invested[$index] + $invested[$index + 1]) / 2
    $afterTaxEBIT = $inputs.EBIT[$index] * (1 - $effectiveTax)
    'FY{0} ROIC proxy: {1:P2} (effective tax {2:P2}; NOPAT {3:N3}; avg capital {4:N3})' -f (
        (2023 + $index), ($afterTaxEBIT / $averageCapital), $effectiveTax, ($afterTaxEBIT / 1e6), ($averageCapital / 1e6))
}
$trancheTotal = 0
foreach ($maturity in $debtMaturitiesMillions.Keys) {
    $annualMaturity = ($debtMaturitiesMillions[$maturity] | Measure-Object -Sum).Sum
    $trancheTotal += $annualMaturity
    '{0} principal USD millions: {1}' -f $maturity, $annualMaturity
}
if ($trancheTotal * 1000 -ne $debtParAtSeptember) { throw 'Debt principal does not reconcile.' }
$ttm = $derived.Revenue[0]
$priorTTM = $inputs.Revenue[1] + $inputs.Revenue[3] - $revenue9M2024
'Prior TTM revenue USD bn {0:N6}; latest TTM revenue growth {1:P2}' -f ($priorTTM / 1e6), ($ttm / $priorTTM - 1)
'FY20-22 operating margins: {0:P2}, {1:P2}, {2:P2}' -f (
    ($earlyEBIT[0] / $earlyRevenue[0]), ($earlyEBIT[1] / $earlyRevenue[1]), ($earlyEBIT[2] / $earlyRevenue[2]))
'FY22 revenue growth {0:P2}; FY23 {1:P2}; FY24 {2:P2}; FY25 {3:P2}' -f (
    ($earlyRevenue[2] / $earlyRevenue[1] - 1), ($inputs.Revenue[0] / $earlyRevenue[2] - 1),
    ($inputs.Revenue[1] / $inputs.Revenue[0] - 1), ($inputs.Revenue[2] / $inputs.Revenue[1] - 1))
'FY26 guidance ad revenue share {0:P2}' -f ($guidanceFY2026Ads / $guidanceFY2026Revenue)
$regionTotal = 0
foreach ($region in $geographyRevenue.Keys) {
    $annual, $priorNineMonths, $currentNineMonths = $geographyRevenue[$region]
    $regionTTM = $annual - $priorNineMonths + $currentNineMonths
    $regionTotal += $regionTTM
    '{0} TTM revenue USD bn {1:N3}' -f $region, ($regionTTM / 1e6)
}
if ($regionTotal -ne $ttm) { throw 'Geographic revenue does not reconcile.' }
