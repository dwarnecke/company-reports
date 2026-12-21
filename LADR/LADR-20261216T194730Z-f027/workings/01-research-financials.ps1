$ErrorActionPreference = 'Stop'

# USD thousands. Income statements, cash flow statements and Note 4 of Ladder's
# 2025 10-K and September 2026 10-Q. Interest and costs both include property debt.
# The 2020 and 2022 10-Ks present securities gains outside fee and other income.
$income = @{
    FY2019 = @(330235,106366,24403,0,54758,204353,2600,158287,139647,137001,122645,38511)
    FY2020 = @(239849,100248,12654,0,-1571,227474,18275,153302,-19247,-9458,-14445,39079)
    FY2021 = @(176099,101564,11190,0,8398,182949,-8713,125791,57821,56893,56522,37801)
    FY2022 = @(293520,108269,15020,0,-2511,195602,3711,175065,170214,165305,142217,32673)
    FY2023 = @(407284,96950,8931,-247,-523,245097,25096,159469,104745,100501,101125,29914)
    FY2024 = @(358625,98681,18700,-753,30,221537,13933,160477,110895,107447,108255,32327)
    FY2025 = @(266894,99308,14995,4561,4716,174917,-157,148343,67188,63695,64182,31995)
    YTD2025 = @(198829,74214,11952,3674,4700,129180,-154,113393,51670,47834,48293,23617)
    YTD2026 = @(232871,88854,-557,-6337,-110,164225,107,135832,86814,83049,83057,26309)
}
$cash = @{
    FY2019 = @(21777,7592,5556,1502,-13192,1452049,1639101,1645640,491880,12086,855618,56337,12123,946178,183207,637,144530)
    FY2020 = @(42728,6103,4895,-8778,-33363,353662,891705,440612,146158,7611,932158,0,67104,212845,111943,3035,118888)
    FY2021 = @(15300,4873,649,5758,-5015,2309888,1103614,247022,164494,6589,438594,0,190870,220359,79739,9007,100553)
    FY2022 = @(31584,6949,-11294,4425,36959,1234765,909766,96173,184838,4960,5780,0,310527,61318,106710,7916,107011)
    FY2023 = @(18577,4374,706,9081,24647,68415,738464,143953,232124,4116,17838,0,13391,0,180604,2481,116419)
    FY2024 = @(18829,6497,11297,-608,-20264,195232,1626554,898042,276641,3357,32190,13125,102285,0,133921,6532,117710)
    FY2025 = @(20329,8342,-2955,-3131,-13290,1294976,710985,1949687,534025,1870,411824,25961,13079,63360,87019,11750,117413)
    YTD2025 = @(17260,1986,-1549,-1594,-35064,888703,604058,1480218,364848,1501,316730,0,13079,63360,41656,10475,88586)
    YTD2026 = @(21525,2811,-4468,-3474,-19175,1234639,419422,979348,230616,1046,664086,10030,166309,25202,42314,29652,87900)
}
$segments = @(
    @{Name='Loans'; Revenue25=@(152303,8860,4716); Revenue24=@(247432,19003,2700); Interest25=14653; Provision25=-157; Costs25=1478; Pretax25=151206}
    @{Name='Securities'; Revenue25=@(99689,6069,-4561); Revenue24=@(43069,-655,753); Interest25=11621; Provision25=0; Costs25=178; Pretax25=93959}
    @{Name='Real estate'; Revenue25=@(264,99308,66); Revenue24=@(352,98681,52); Interest25=25490; Provision25=0; Costs25=72518; Pretax25=4064}
    @{Name='Corporate and other'; Revenue25=@(14638,0); Revenue24=@(67772,300,-2670); Interest25=123153; Provision25=0; Costs25=74169; Pretax25=-182041}
)
$cashPropertyAcquisitions = @{FY2019=20235; FY2020=7440; FY2021=20452; FY2022=0; FY2023=0; FY2024=0; FY2025=0; TTM=0}

[decimal]$controlFactor = 1
for ($year = 0; $year -lt 2; $year++) { $controlFactor *= [decimal]'1.10' }
if ([decimal]121 / $controlFactor -ne [decimal]100) { throw 'Decimal control failed.' }
'Decimal control 121 / 1.10 / 1.10 = 100'

function Get-Trailing($values) {
    for ($index = 0; $index -lt $values.FY2025.Count; $index++) {
        [decimal]$values.FY2025[$index] + $values.YTD2026[$index] - $values.YTD2025[$index]
    }
}

function Convert-ToMillions([decimal]$value) { $value / [decimal]1000 }

$income.TTM = @(Get-Trailing $income)
$cash.TTM = @(Get-Trailing $cash)
$periods = @('TTM','FY2025','FY2024','FY2023','FY2022','FY2021','FY2020','FY2019')
$financials = foreach ($period in $periods) {
    $interest, $rent, $fee, $securities, $conduit, $funding, $provision, $cost, $pretax, $net, $common, $depreciation = [decimal[]]$income[$period]
    $revenue = $interest + $rent + $fee - $securities + $conduit
    $operating = $revenue - $funding - $provision - $cost
    [pscustomobject]@{
        Period=$period; Revenue=Convert-ToMillions $revenue; 'Interest income'=Convert-ToMillions $interest
        'Property revenue'=Convert-ToMillions $rent; 'Fee ex securities'=Convert-ToMillions ($fee - $securities)
        'Held-for-sale gain'=Convert-ToMillions $conduit; 'All interest expense'=Convert-ToMillions $funding
        'Credit provision'=Convert-ToMillions $provision; 'Operating income'=Convert-ToMillions $operating
        'Operating margin %'=[decimal]100 * $operating / $revenue; Pretax=Convert-ToMillions $pretax
        'Net income'=Convert-ToMillions $net; 'Common net'=Convert-ToMillions $common; 'D&A'=Convert-ToMillions $depreciation
        'Interest coverage'=($operating + $funding) / $funding; 'GAAP proxy coverage'=($pretax + $funding) / $funding
    }
}
$financials | Format-Table -Property Period,Revenue,'Interest income','Property revenue','Fee ex securities','Held-for-sale gain','All interest expense','Credit provision' -AutoSize
$financials | Format-Table -Property Period,'Operating income','Operating margin %',Pretax,'Net income','Common net','D&A','Interest coverage','GAAP proxy coverage' -AutoSize

foreach ($cycle in @(@{Name='Pandemic'; Years=@('FY2019','FY2020')}, @{Name='Rate reset'; Years=@('FY2021','FY2022','FY2023')})) {
    [decimal]$sumOfMargins = 0
    foreach ($period in $cycle.Years) {
        $row = $financials | Where-Object Period -EQ $period
        $sumOfMargins += $row.'Operating margin %'
    }
    '{0} mean operating margin through trough: {1:N2}%' -f $cycle.Name, ($sumOfMargins / $cycle.Years.Count)
}

$reinvestment = foreach ($period in $periods) {
    if (!$cash.ContainsKey($period)) { continue }
    $sbc, $capex, $interestAccrual, $otherAssets, $otherLiabilities, $loans, $loanRepays, $securities, $securityRepays, $basis, $securitySales, $jv, $propertySales, $conduit, $cfo, $buybacks, $dividends = [decimal[]]$cash[$period]
    [pscustomobject]@{
        Period=$period; SBC=Convert-ToMillions $sbc; Capex=Convert-ToMillions $capex
        'Working capital investment'=Convert-ToMillions (-($interestAccrual + $otherAssets + $otherLiabilities))
        'HFI funded'=Convert-ToMillions $loans; 'HFI principal cash back'=Convert-ToMillions $loanRepays
        'Net HFI deployment'=Convert-ToMillions ($loans - $loanRepays); 'HFS funded'=Convert-ToMillions $conduit
        'Securities bought'=Convert-ToMillions $securities; 'Securities principal and sales'=Convert-ToMillions ($securityRepays + $basis + $securitySales)
        'Net securities deployment'=Convert-ToMillions ($securities - $securityRepays - $basis - $securitySales)
        'JV funded'=Convert-ToMillions $jv; 'Property sale proceeds'=Convert-ToMillions $propertySales
        'Cash property acquisitions'=Convert-ToMillions $cashPropertyAcquisitions[$period]
        CFO=Convert-ToMillions $cfo; Buybacks=Convert-ToMillions $buybacks; Dividends=Convert-ToMillions $dividends
    }
}
$reinvestment | Format-Table -Property Period,SBC,Capex,'Working capital investment','HFI funded','HFI principal cash back','Net HFI deployment','HFS funded' -AutoSize
$reinvestment | Format-Table -Property Period,'Securities bought','Securities principal and sales','Net securities deployment','JV funded','Property sale proceeds','Cash property acquisitions',CFO,Buybacks,Dividends -AutoSize

$segments | ForEach-Object {
    $revenue25 = [decimal]0
    $revenue24 = [decimal]0
    foreach ($amount in $_.Revenue25) { $revenue25 += [decimal]$amount }
    foreach ($amount in $_.Revenue24) { $revenue24 += [decimal]$amount }
    $operating25 = $revenue25 - $_.Interest25 - $_.Provision25 - $_.Costs25
    [pscustomobject]@{Segment=$_.Name; Revenue2025=Convert-ToMillions $revenue25; Revenue2024=Convert-ToMillions $revenue24; Operating2025=Convert-ToMillions $operating25; Pretax2025=Convert-ToMillions $_.Pretax25}
} | Format-Table -AutoSize
