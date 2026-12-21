$ErrorActionPreference = 'Stop'
# USD millions, except shares and ratios. See source notes in the research tables.
# Outlays are positive. Working capital inputs are signed cash-flow contributions.
$inputs = [ordered]@{
    'Gross revenue' = @(4180,3331,2565,3735,2991)
    'Network fees' = @(2199,1976,1625,1914,1620)
    'Payments-based revenue' = @(3471,2990,2386,3063,2552)
    'Tax-free shopping revenue' = @(255,0,0,358,130)
    'Subscription and other revenue' = @(454,341,179,314,309)
    'Operating income' = @(351,247,115,275,223)
    'Net income' = @(147,295,123,76,94)
    'Net income attributable to common' = @(79,230,86,28,54)
    'Total D&A' = @(432,297,215,403,298)
    'Property and equipment' = @(10,7,14,17,9)
    'Equipment to lease' = @(125,101,78,96,89)
    'Cash flow from operations' = @(634,500,346,418,410)
    'Receivables' = @(5,-75,-53,-13,-7)
    'Prepaids and other assets' = @(-5,-2,0,-2,1)
    'Payables' = @(4,25,15,-35,0)
    # Interim line subsumes additional annual classifications.
    'Accrued and other incl deferred revenue and lease timing' = @(-14,26,-6,10,-12)
    'Stock-based compensation' = @(82,65,57,66,57)
    'Acquisitions net of cash on filed cash flow' = @(2745,555,170,-42,2568)
    'Acquisition of NCI' = @(71,0,0,6,47)
    'Capitalized software' = @(99,65,44,90,68)
    'Capitalized customer acquisition' = @(61,39,34,56,41)
    'Residual commission buyouts' = @(27,16,9,4,20)
    'Standalone purchased intangibles' = @(0,0,2,0,0)
    'Acquisition restructuring and integration expense' = @(84,38.8,28.3,66,68)
    'Earnout revaluation benefit' = @(4,-4,-23,1,7)
    'Intangible impairment' = @(9,0,19,0,0)
    'Gain on sale of subsidiaries' = @(19,0,0,0,0)
    'Gain on securities' = @(0,67,12,2,0)
    'TRA remeasurement charge' = @(4,289,3,1,-2)
    'Debt extinguishment loss' = @(12,0,0,0,12)
    'GAAP income tax expense' = @(48,-296,-3,15,34)
    'Interest expense' = @(190,62,32,208,129)
    'Adjusted EBITDA' = @(970,678,459.9,828,666)
    'Common repurchase cash' = @(453,146,105,511,148)
}
$cashSep = 1242
$settlementCash = 396
$revolver = 550
$revolverTest = 0.40
$debtSep = 5539
$termLoan = 1990
$nextInterest = 306
$nextPrincipal = 653
$convertible = 633
$paramountUpfront = 143
$bamboraSettlementCash = 185
$sharesA = 74943944
$rsus = 2897424
$epsRsu = 701159
$preferred = 10253296
$conversion = @(0.9780,1.1002,1.2224)
$preferredPar = 100
$preferredYield = .06
$usdPerEur = 1.0704
$euroNotesFace = 1115
$euroNotesSepUsd = 1266
$commonCounts = @(89932367,89058159,84591174,74864056,74943944)
$capitalDebt = @(1773,2873,4589,5539)
$capitalEquity = @(868.4,1017.7,1957,1580)
$capitalCash = @(455,1211.9,964,1242)
$taxNormalized = .25

$rows = @{}
foreach ($key in $inputs.Keys) {
    $a = $inputs[$key]
    $rows[$key] = @(($a[0] + $a[3] - $a[4]), $a[0], $a[1], $a[2])
}
$rows['Gross revenue less network fees'] = @(0..3 | ForEach-Object { $rows['Gross revenue'][$_] - $rows['Network fees'][$_] })
$rows['Tangible capex'] = @(0..3 | ForEach-Object { $rows['Property and equipment'][$_] + $rows['Equipment to lease'][$_] })
$rows['Working-capital investment'] = @(0..3 | ForEach-Object {
    -($rows['Receivables'][$_] + $rows['Prepaids and other assets'][$_] + $rows['Payables'][$_] + $rows['Accrued and other incl deferred revenue and lease timing'][$_])
})
$rows['Operating cash after tangible capex and software'] = @(0..3 | ForEach-Object {
    $rows['Cash flow from operations'][$_] - $rows['Tangible capex'][$_] - $rows['Capitalized software'][$_]
})
$rows['Reported operating margin pct'] = @(0..3 | ForEach-Object { 100 * $rows['Operating income'][$_] / $rows['Gross revenue'][$_] })
$rows['Operating cash after capex and software less SBC'] = @(0..3 | ForEach-Object { $rows['Operating cash after tangible capex and software'][$_] - $rows['Stock-based compensation'][$_] })
$investedCapital = @(0..3 | ForEach-Object { $capitalDebt[$_] + $capitalEquity[$_] - $capitalCash[$_] })
$fin = foreach ($key in $rows.Keys | Sort-Object) {
    [pscustomobject]@{Line=$key;TTM=$rows[$key][0];FY25=$rows[$key][1];FY24=$rows[$key][2];FY23=$rows[$key][3]}
}
$fin | Format-Table -AutoSize
[pscustomobject]@{
    GrossLiquidity = $cashSep + $revolver
    HeadlineNetDebt = $debtSep - $cashSep
    EuroNotesSpot = $euroNotesFace * $usdPerEur
    SpotDebt = $debtSep - $euroNotesSepUsd + $euroNotesFace * $usdPerEur
    CashLessParamountAndConvertible = $cashSep - $paramountUpfront - $convertible
    CashLessParamountAndScheduledDebtInterest = $cashSep - $paramountUpfront - $nextPrincipal - $nextInterest
    SettlementCashExcluded = $settlementCash
    ReportedNetMAndAExcludingAcquiredSettlementCash = $rows['Acquisitions net of cash on filed cash flow'][0] + $bamboraSettlementCash
    RevolverThreshold = $revolver * $revolverTest
    InterestOn100bpRise = $termLoan * .01
    EBITToInterest = $rows['Operating income'][0] / $rows['Interest expense'][0]
    EBITToNextInterest = $rows['Operating income'][0] / $nextInterest
    EBITDACoverage = ($rows['Operating income'][0] + $rows['Total D&A'][0]) / $rows['Interest expense'][0]
    NetDebtToAdjustedEBITDA = ($debtSep - $cashSep) / $rows['Adjusted EBITDA'][0]
    PreferredAnnualDividendsUSDm = $preferred * $preferredPar * $preferredYield / 1e6
    DilutedCommonPrePreferred = $sharesA + $rsus
    DilutedCommonUsingEpsRsuProxy = $sharesA + $epsRsu
    CommonCountFY23ToOctober26ChangePct = 100 * ($commonCounts[4] / $commonCounts[0] - 1)
} | Format-List
foreach ($ratio in $conversion) {
    'Preferred conversion rate {0:N4}, equivalent shares {1:N0}, fully diluted common {2:N0}' -f $ratio, ($preferred * $ratio), ($sharesA + $rsus + $preferred * $ratio)
}
for ($i=0; $i -lt $investedCapital.Count; $i++) {
    $averageCapital = $investedCapital[$i]
    if ($i -gt 0) { $averageCapital = ($investedCapital[$i] + $investedCapital[$i - 1]) / 2 }
    'Capital basis {0:N1}, normalized reported EBIT return {1:P2}' -f $averageCapital, ($rows['Operating income'][3 - $i] * (1 - $taxNormalized) / $averageCapital)
}
