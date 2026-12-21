$ErrorActionPreference = 'Stop'
# USD millions and millions of shares. Adobe FY2025 10-K, FY2026 Q3 10-Q
# and FY2026 Q4 earnings release, Exhibit 99.1.
$annual = [ordered]@{
    FY2023 = @{ Revenue = 19409; EBIT = 6650; Pretax = 6799; Taxes = 1371; NetIncome = 5428; DAA = 872; SBC = 1718; Capex = 360; Acquisitions = 0; OtherInvesting = 53; WorkingCash = @(-159,-818,-49,146,-11,536); CFO = 7302; Buybacks = 4400; Diluted = 459 }
    FY2024 = @{ Revenue = 21505; EBIT = 6741; Pretax = 6931; Taxes = 1371; NetIncome = 5560; DAA = 857; SBC = 1833; Capex = 183; Acquisitions = 0; OtherInvesting = 108; WorkingCash = @(143,-616,44,196,68,309); CFO = 8056; Buybacks = 9500; Diluted = 450 }
    FY2025 = @{ Revenue = 23769; EBIT = 8706; Pretax = 8734; Taxes = 1604; NetIncome = 7130; DAA = 818; SBC = 1942; Capex = 179; Acquisitions = 17; OtherInvesting = 134; WorkingCash = @(-275,-90,64,180,-45,771); CFO = 10031; Buybacks = 11281; Diluted = 427 }
    FY2026 = @{ Revenue = 26642; EBIT = 9428; Pretax = 9393; Taxes = 2100; NetIncome = 7293; Diluted = 399 }
}
$yearToQ3 = @{ DAA = 582; SBC = 1582; Capex = 180; Acquisitions = 1560; OtherInvesting = 80; CFO = 7646; Buybacks = 6821; WorkingCash = @(278,-497,67,-196,3,71) }
$q4 = @{ DAA = 228; SBC = 520; Capex = 50; Acquisitions = 296; OtherInvesting = -10; CFO = 2802; Buybacks = 2024; WorkingCash = @(235,-129); Basic = 387; Diluted = 388 }
$capital = [ordered]@{
    FY2024 = @{ Cash = 7613; ShortInvestments = 273; Debt = 5628; Equity = 14105 }
    FY2025 = @{ Cash = 5431; ShortInvestments = 1164; Debt = 6210; Equity = 11623 }
    FY2026 = @{ Cash = 4726; ShortInvestments = 1221; Debt = 6092; Equity = 12161 }
}
$notes = [ordered]@{ 'Feb 2027' = 850; 'Apr 2027' = 500; 'Jan 2028' = 800; 'Apr 2029' = 750; 'Jan 2030' = 700; 'Feb 2030' = 1300; 'Apr 2034' = 750; 'Jan 2035' = 500 }
$revolver = 1500
$annualInterest = 260
$shortDebt = 1349
$priorEndingBasicShares = 413
$companyReportedNetShareReduction = 0.07
$fy24Termination = 1000
$fy24LeaseImpairment = 78
$fy25RepurchasedShares = 30.8
$fy26RepurchasedShares = 34.2
$fy26SubscriptionRevenue = 25871
$historicalTransitions = [ordered]@{
    FY2008 = @{ Revenue = 3579.889; EBIT = 1028.271 }
    FY2009 = @{ Revenue = 2945.853; EBIT = 690.513 }
    FY2010 = @{ Revenue = 3800.000; EBIT = 993.074 }
    FY2012 = @{ Revenue = 4403.677 }
    FY2013 = @{ Revenue = 4055.240 }
}

function Get-Sum($items) {
    ($items | Measure-Object -Sum).Sum
}

foreach ($field in @('DAA','SBC','Capex','Acquisitions','OtherInvesting','CFO','Buybacks')) {
    $annual.FY2026[$field] = $yearToQ3[$field] + $q4[$field]
}
$annual.FY2026.WorkingCash = $yearToQ3.WorkingCash + $q4.WorkingCash
foreach ($year in $annual.Keys) {
    $a = $annual[$year]
    [pscustomobject]@{
        Year = $year; Revenue = $a.Revenue; EBIT = $a.EBIT; NetIncome = $a.NetIncome
        DAA = $a.DAA; Capex = $a.Capex; WorkingCapitalInvestment = -(Get-Sum $a.WorkingCash)
        SBC = $a.SBC; Acquisitions = $a.Acquisitions; OtherInvesting = $a.OtherInvesting
        CFO = $a.CFO; CFO_LessCapexAndSBC = $a.CFO - $a.Capex - $a.SBC; Buybacks = $a.Buybacks
        DilutedShares = $a.Diluted; OperatingMarginPct = [math]::Round(100 * $a.EBIT / $a.Revenue, 2)
    } | Format-List | Out-String -Width 200 | Write-Output
}
$investedCapital = @{}
foreach ($year in $capital.Keys) {
    $c = $capital[$year]
    $investedCapital[$year] = $c.Equity + $c.Debt - $c.Cash - $c.ShortInvestments
}
foreach ($pair in @(@('FY2024','FY2025'), @('FY2025','FY2026'))) {
    $prior = $pair[0]
    $year = $pair[1]
    $a = $annual[$year]
    $averageCapital = ($investedCapital[$prior] + $investedCapital[$year]) / 2
    $nopat = $a.EBIT * (1 - $a.Taxes / $a.Pretax)
    '{0} invested capital = {1} USDm; average = {2} USDm; NOPAT = {3:N0} USDm; ROIC = {4:P1}' -f $year,$investedCapital[$year],$averageCapital,$nopat,($nopat / $averageCapital)
}
$liquidAssets = $capital.FY2026.Cash + $capital.FY2026.ShortInvestments
$reportedDebt = $capital.FY2026.Debt
$last = $annual.FY2026
$estEndingBasic = $priorEndingBasicShares * (1 - $companyReportedNetShareReduction)
$incrementalDilution = $q4.Diluted - $q4.Basic
'FY2026 ending basic share proxy (millions) = {0:N2}, incremental dilution = {1}, ending diluted proxy = {2:N2}' -f $estEndingBasic,$incrementalDilution,($estEndingBasic + $incrementalDilution)
'FY2026 liquid assets {0}; net book debt {1}; cash and revolver/current debt {2:N2}x; gross interest coverage {3:N2}x' -f $liquidAssets,($reportedDebt - $liquidAssets),(($liquidAssets + $revolver) / $shortDebt),($last.EBIT / $annualInterest)
'FY2026 notes at par {0}; gross reported debt to EBIT plus D&A {1:N2}x' -f (Get-Sum $notes.Values),($reportedDebt / ($last.EBIT + $last.DAA))
'FY2024 operating margin with termination fee and lease impairment added back {0:P1}' -f (($annual.FY2024.EBIT + $fy24Termination + $fy24LeaseImpairment) / $annual.FY2024.Revenue)
'FY2025 and FY2026 cash repurchases per gross share bought (timing proxy) {0:N2}, {1:N2}' -f ($annual.FY2025.Buybacks / $fy25RepurchasedShares),($last.Buybacks / $fy26RepurchasedShares)
'FY2023 to FY2026 cash repurchases (millions) {0}; diluted weighted-average reduction {1:P1}' -f (Get-Sum ($annual.Values | ForEach-Object { $_.Buybacks })),(1 - $last.Diluted / $annual.FY2023.Diluted)
'FY2009 revenue growth {0:P1}, operating margins FY2008 / FY2009 / FY2010 = {1:P1} / {2:P1} / {3:P1}' -f ($historicalTransitions.FY2009.Revenue / $historicalTransitions.FY2008.Revenue - 1),($historicalTransitions.FY2008.EBIT / $historicalTransitions.FY2008.Revenue),($historicalTransitions.FY2009.EBIT / $historicalTransitions.FY2009.Revenue),($historicalTransitions.FY2010.EBIT / $historicalTransitions.FY2010.Revenue)
'FY2013 revenue growth {0:P1}; FY2026 subscription mix {1:P1}' -f ($historicalTransitions.FY2013.Revenue / $historicalTransitions.FY2012.Revenue - 1),($fy26SubscriptionRevenue / $last.Revenue)
