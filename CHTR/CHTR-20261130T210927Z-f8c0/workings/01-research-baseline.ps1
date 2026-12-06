$ErrorActionPreference = 'Stop'

# USD millions. Annual Charter Form 10-K, F-5 and F-7; quarterly Charter Form 10-Q, pp. 2 and 5.
# Each row contains FY2025, FY2024, FY2023, nine months 2026, nine months 2025.
$reported = [ordered]@{
    'Revenue' = @(54774, 55085, 54607, 42045, 41173)
    'Operating income' = @(12908, 13118, 12559, 2745, 9647)
    'Consolidated net income' = @(5766, 5853, 5261, 188, 4220)
    'Net income attributable to Charter' = @(4987, 5083, 4557, 58, 3655)
    'D&A' = @(8711, 8673, 8696, 7029, 6517)
    'Stock compensation expense' = @(673, 651, 692, 518, 530)
    'Reported capex' = @(11659, 11269, 11115, 8753, 8324)
    'Change in accrued capex' = @(586, 1096, 172, -488, 239)
    'Operating cash flow' = @(16077, 14430, 14433, 12256, 12316)
    'Accounts receivable cash change' = @(-416, -129, -44, -216, -334)
    'Prepaid and other assets cash change' = @(-517, -609, -572, -284, -355)
    'Payables and other liabilities cash change' = @(280, -310, 169, 706, 446)
    'Cox business purchase, net cash' = @(0, 0, 0, 4158, 0)
    'Other investing, net outflow' = @(547, 481, 184, 312, 497)
    'Franchise impairment' = @(0, 0, 0, 6326, 0)
    'Other operating expenses, net' = @(416, 127, -53, 411, 323)
    'Operating transition expenses' = @(19, 0, 0, 165, 4)
}

# Charter 3Q26 Trending Schedule, pp. 4, 6 and 8. LTM uses Q4 2025 and Q1-Q3 2026.
$proForma = [ordered]@{
    'Revenue' = @(16744, 16669, 16546, 16505)
    'Adjusted EBITDA' = @(6989, 7021, 6702, 6587)
    'Operating transition expenses' = @(15, 24, 65, 76)
    'D&A' = @(3027, 2989, 2975, 3044)
    'Stock compensation expense' = @(143, 203, 138, 177)
    'Reported capex' = @(3854, 3318, 3371, 3235)
    'Subsidized rural line capex' = @(612, 426, 390, 292)
    'Upgrade/rebuild capex' = @(627, 706, 685, 757)
}
$proFormaPriorQuarter = [ordered]@{ Revenue = 16764; 'Adjusted EBITDA' = 6862 }
$proFormaLatestQuarter = [ordered]@{ Revenue = 16505; 'Adjusted EBITDA' = 6587 }

# Charter 3Q26 Trending Schedule, pp. 1, 4 and 7.
[decimal]$passings = 70706
[decimal]$internetCustomers = 34314
[decimal]$quarterResidentialRevenue = 12230
[decimal]$quarterProgrammingCost = 2346
[decimal]$quarterResidentialVideoRevenue = 3609
[decimal]$quarterStartVideoCustomers = 13878
[decimal]$quarterEndVideoCustomers = 13801
[decimal]$quarterInternetRevenue = 7097
[decimal]$quarterStartResidentialInternet = 32517
[decimal]$quarterEndResidentialInternet = 32289
[decimal]$quarterMobileServiceRevenue = 1158
[decimal]$quarterStartResidentialMobile = 12503
[decimal]$quarterEndResidentialMobile = 12992
[decimal]$ruralPassings = 1628
[decimal]$ruralRelationships = 622

# Charter FY2023 Form 10-K, F-5 and F-7. Cash-flow inputs retain their filed signs.
$older = [ordered]@{
    'FY2022' = @(54022, 11962, 5849, 5055, 8903, 470, 9376, 553, 14925, -342, -202, 148, 291)
    'FY2021' = @(51682, 10526, 5320, 4654, 9345, 430, 7635, 80, 16239, -35, -167, 362, 199)
}

[decimal]$factor = 1
for ($period = 1; $period -le 2; $period++) {
    $factor *= [decimal]1.10
}
[decimal]$knownPresentValue = [decimal]121 / $factor
if ($knownPresentValue -ne [decimal]100) { throw 'Decimal check failed.' }
Write-Output "Decimal check (121 discounted twice at 10%): $knownPresentValue"

$derived = [ordered]@{
    'Working capital investment' = [decimal[]]::new(5)
    'Cash capex' = [decimal[]]::new(5)
    'Company definition of FCF' = [decimal[]]::new(5)
    'Operating income before franchise impairment' = [decimal[]]::new(5)
    'Adjusted EBITDA' = [decimal[]]::new(5)
}
for ($i = 0; $i -lt 5; $i++) {
    $derived['Working capital investment'][$i] = -([decimal]$reported['Accounts receivable cash change'][$i] + $reported['Prepaid and other assets cash change'][$i] + $reported['Payables and other liabilities cash change'][$i])
    $derived['Cash capex'][$i] = [decimal]$reported['Reported capex'][$i] - $reported['Change in accrued capex'][$i]
    $derived['Company definition of FCF'][$i] = [decimal]$reported['Operating cash flow'][$i] - $derived['Cash capex'][$i]
    $derived['Operating income before franchise impairment'][$i] = [decimal]$reported['Operating income'][$i] + $reported['Franchise impairment'][$i]
    $derived['Adjusted EBITDA'][$i] = $derived['Operating income before franchise impairment'][$i] + $reported['D&A'][$i] + $reported['Stock compensation expense'][$i] + $reported['Other operating expenses, net'][$i]
}

$actualRows = foreach ($ledger in @($reported, $derived)) {
    foreach ($line in $ledger.Keys) {
        $values = $ledger[$line]
        [pscustomobject]@{
            Line = $line
            LTM = [decimal]$values[0] + $values[3] - $values[4]
            FY2025 = $values[0]
            FY2024 = $values[1]
            FY2023 = $values[2]
            YTD2026 = $values[3]
            YTD2025 = $values[4]
        }
    }
}
if ($derived['Company definition of FCF'][0] -ne 5004 -or $derived['Company definition of FCF'][3] -ne 3015) {
    throw 'Reconciliation to Charter free cash flow failed.'
}
$actualRows | Format-Table -AutoSize

$olderRows = foreach ($year in $older.Keys) {
    $values = $older[$year]
    [decimal]$cashCapex = [decimal]$values[6] - $values[7]
    [pscustomobject]@{
        Year = $year
        Revenue = $values[0]
        OperatingIncome = $values[1]
        ConsolidatedNet = $values[2]
        ParentNet = $values[3]
        DA = $values[4]
        SBC = $values[5]
        Capex = $values[6]
        CashCapex = $cashCapex
        WCInvestment = -([decimal]$values[9] + $values[10] + $values[11])
        OperatingCashFlow = $values[8]
        FCF = [decimal]$values[8] - $cashCapex
        OtherInvesting = $values[12]
    }
}
$olderRows | Format-List

$proFormaRows = foreach ($line in $proForma.Keys) {
    [decimal]$trailing = 0
    foreach ($quarter in $proForma[$line]) { $trailing += [decimal]$quarter }
    [pscustomobject]@{ Line = $line; ProFormaLTM = $trailing }
}
$proFormaRows | Format-Table -AutoSize
$trailingEbitda = ($proFormaRows | Where-Object Line -eq 'Adjusted EBITDA').ProFormaLTM
$trailingTransition = ($proFormaRows | Where-Object Line -eq 'Operating transition expenses').ProFormaLTM
Write-Output "Pro forma LTM adjusted EBITDA excluding transition: $($trailingEbitda + $trailingTransition)"
foreach ($line in $proFormaLatestQuarter.Keys) {
    [decimal]$change = 100 * ([decimal]$proFormaLatestQuarter[$line] / $proFormaPriorQuarter[$line] - 1)
    Write-Output ('Pro forma Q3 {0} YoY: {1:N2}%' -f $line, $change)
}
Write-Output ('Internet customers / all passings: {0:N2}%' -f (100 * $internetCustomers / $passings))
Write-Output ('Rural initiative customer relationships / passings: {0:N2}%' -f (100 * $ruralRelationships / $ruralPassings))
[decimal]$averageVideoCustomers = ($quarterStartVideoCustomers + $quarterEndVideoCustomers) / 2
[decimal]$averageResidentialInternet = ($quarterStartResidentialInternet + $quarterEndResidentialInternet) / 2
[decimal]$averageResidentialMobile = ($quarterStartResidentialMobile + $quarterEndResidentialMobile) / 2
Write-Output ('Monthly residential Internet revenue / average subscriber, proxy: ${0:N2}' -f (1000 * $quarterInternetRevenue / (3 * $averageResidentialInternet)))
Write-Output ('Monthly residential mobile service revenue / average line, proxy: ${0:N2}' -f (1000 * $quarterMobileServiceRevenue / (3 * $averageResidentialMobile)))
Write-Output ('Programming / residential video revenue: {0:N2}%' -f (100 * $quarterProgrammingCost / $quarterResidentialVideoRevenue))
Write-Output ('Monthly programming cost / average total video customer, proxy: ${0:N2}' -f (1000 * $quarterProgrammingCost / (3 * $averageVideoCustomers)))
Write-Output ('Quarterly residential revenue / all ending passings, monthly proxy: ${0:N2}' -f (1000 * $quarterResidentialRevenue / (3 * $passings)))
