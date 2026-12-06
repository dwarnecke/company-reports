$ErrorActionPreference = 'Stop'

# USD millions, fiscal years ending January 31. Entries are FY26, FY25, FY24.
# Interim entries are nine months ended October 31, 2026 and 2025.
# Source: Salesforce FY26 Form 10-K, Item 8, and October 2026 Form 10-Q, Part I Item 1.
$reported = [ordered]@{
    'Revenue'                         = @(41525, 37895, 34857, 34108, 30324)
    'Subscription and support'        = @(39388, 35679, 32537, 32513, 28713)
    'Operating income'                = @(8331, 7205, 5011, 7335, 6462)
    'Net income'                      = @(7457, 6197, 4136, 7667, 5514)
    'D&A'                             = @(3631, 3477, 3959, 2876, 2511)
    'Cash capex'                      = @(594, 658, 736, 484, 453)
    'SBC'                             = @(3509, 3183, 2787, 2753, 2426)
    'Receivables cash change'         = @(-2160, -490, -659, 8067, 6472)
    'Prepaids and other cash change'   = @(819, -1495, -843, 664, -117)
    'Payables and other cash change'   = @(1014, 1089, -478, -1041, -1224)
    'Unearned revenue cash change'     = @(2924, 1584, 1623, -7542, -5747)
    'Operating lease liability change'= @(-567, -548, -621, -425, -415)
    'Capitalized commissions'         = @(2811, 2121, 1872, 1579, 1319)
    'Commission amortization'         = @(2197, 2095, 1925, 1766, 1637)
    'Acquisition cash net of cash acquired' = @(9268, 2734, 82, 6223, 1032)
    'Research and development'        = @(5993, 5493, 4906, 5018, 4374)
    'Acquired intangible amortization'= @(1687, 1651, 1869, 1545, 1161)
    'Strategic gains (losses)'         = @(1017, -121, -277, 3653, 206)
    'Restructuring'                   = @(586, 461, 988, 245, 300)
    'Operating cash flow'             = @(14996, 13092, 10234, 9604, 9532)
    'Financing obligation principal'  = @(584, 603, 629, 434, 438)
    'Stock buybacks cash'             = @(12596, 7829, 7620, 27334, 8659)
    'Strategic investments purchased' = @(1958, 539, 496, 1948, 1446)
    'Strategic investments sold'      = @(184, 126, 108, 771, 112)
}

# 10-Q Note 8 and cash balances, FY26 10-K balance sheets, earnings exhibit.
$cash = [decimal]6624
$securities = [decimal]702
$debtPrincipal = [decimal]39500
$debtCarryingValue = [decimal]39295
$revolver = [decimal]5000
$quarterOperatingIncome = [decimal]2657
$quarterInterest = [decimal]467
$nineMonthInterest = [decimal]1257
$pointBasic = [decimal]796
$guidedQ4Basic = [decimal]797
$guidedQ4Diluted = [decimal]807
$listenCash = [decimal]1900
$brazeEquityCash = [decimal]6000
$crestaCash = [decimal]2700

$wcLines = @('Receivables cash change', 'Prepaids and other cash change', 'Payables and other cash change', 'Unearned revenue cash change')
$derived = [ordered]@{}
foreach ($name in @('Working capital investment', 'Cash flow less capex', 'Cash flow less capex and SBC', 'Commission investment net of amortization')) {
    $derived[$name] = @()
}
for ($col = 0; $col -lt 5; $col++) {
    $workingCapital = [decimal]0
    foreach ($line in $wcLines) { $workingCapital -= [decimal]$reported[$line][$col] }
    $cashAfterCapex = [decimal]$reported['Operating cash flow'][$col] - [decimal]$reported['Cash capex'][$col]
    $derived['Working capital investment'] += $workingCapital
    $derived['Cash flow less capex'] += $cashAfterCapex
    $derived['Cash flow less capex and SBC'] += $cashAfterCapex - [decimal]$reported['SBC'][$col]
    $derived['Commission investment net of amortization'] += [decimal]$reported['Capitalized commissions'][$col] - [decimal]$reported['Commission amortization'][$col]
}
$history = foreach ($entries in @($reported, $derived)) {
    foreach ($entry in $entries.GetEnumerator()) {
        $a = $entry.Value
        [pscustomobject]@{ Line=$entry.Key; TTM=[decimal]$a[0]+[decimal]$a[3]-[decimal]$a[4]; FY26=$a[0]; FY25=$a[1]; FY24=$a[2]; '9MFY27'=$a[3]; '9MFY26'=$a[4] }
    }
}
$history | Format-Table -AutoSize
[pscustomobject]@{
    'Cash and securities' = $cash + $securities
    'Cash, securities and revolver' = $cash + $securities + $revolver
    'Net principal debt' = $debtPrincipal - $cash - $securities
    'Net carrying debt' = $debtCarryingValue - $cash - $securities
    'Quarter GAAP EBIT coverage' = $quarterOperatingIncome / $quarterInterest
    'Nine-month GAAP EBIT coverage' = [decimal]$reported['Operating income'][3] / $nineMonthInterest
    'Quarter annualized gross interest' = $quarterInterest * [decimal]4
    'Latest point diluted estimate, shares million' = $pointBasic + $guidedQ4Diluted - $guidedQ4Basic
    'Cash for disclosed deals from October 31, gross' = $listenCash + $brazeEquityCash + $crestaCash
    'Q3 growth excluding Informatica contribution' = ([decimal]11630-[decimal]470)/[decimal]10259-[decimal]1
    'FY26 subscription gross margin' = ([decimal]39388-[decimal]6796)/[decimal]39388
    'FY26 service gross margin' = ([decimal]2137-[decimal]2474)/[decimal]2137
    'FY26 revenue miss versus original target' = [decimal]41525/[decimal]50000-[decimal]1
} | Format-List

# Supplemental cross-checks. Source disclosures identified in the report.
[pscustomobject]@{
    'FY26 GAAP margin'=[decimal]8331/[decimal]41525
    'TTM GAAP margin'=[decimal]9204/[decimal]45309
    'Q3 Data Platform and Other growth ex Informatica subscription revenue'=([decimal]3695-[decimal]454)/[decimal]2948-[decimal]1
    'Illustrative Sales Enterprise annual list price per seat'=[decimal]195*[decimal]12
    'Illustrative annual list price for 100 seats'=[decimal]195*[decimal]12*[decimal]100
    'Use of 100k credits at $500'=[decimal]500/[decimal]100000
    '25 billion ASR coupon per share retired'=[decimal]1340.25/[decimal]133
    'Informatica gross cash less acquired cash'=[decimal]9538-[decimal]1405
    'Informatica net cash / standalone FY24 sales'=([decimal]9538-[decimal]1405)/[decimal]1640
    'Oracle FY11 to FY21 revenue multiple'=[decimal]40479/[decimal]35622
    'Siebel 2001 to 2003 revenue change'=[decimal]1354.2/[decimal]2084.6-[decimal]1
    'Adobe FY15 to FY25 revenue multiple'=[decimal]23769/[decimal]4796
    'FY26 to November 27 basic share count change'=[decimal]796/[decimal]929-[decimal]1
} | Format-List
