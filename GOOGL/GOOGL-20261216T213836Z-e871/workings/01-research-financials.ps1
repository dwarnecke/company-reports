$ErrorActionPreference = 'Stop'

# Alphabet 2025 10-K, Items 7 and 8, and September 2026 10-Q, Part I Items 1 and 2.
# Financial inputs are in USD millions and share inputs are in millions of shares.
# Order is FY23, FY24, FY25, nine months 2025, nine months 2026.
$financialInputs = [ordered]@{
    'Revenue' = @(307394,350018,402836,289007,357269)
    'Operating income' = @(84293,112390,129039,93105,121042)
    'Net income' = @(73795,100118,132170,97715,201239)
    'PP&E depreciation' = @(11946,15311,21136,15096,21955)
    'Cash capex' = @(32251,52535,91447,63596,131953)
    'SBC cash-flow addback' = @(22460,22785,24953,17882,23338)
    'Acquisitions and purchased intangibles' = @(495,2931,1592,1425,34103)
    'Cash from operations' = @(101746,125299,164713,112311,127149)
    'R&D expense' = @(45427,49326,61087,42515,55891)
    'Operating working-capital investment' = @(
        (7833+2143-664-3937-482-525),
        (5891+1397-359+1161-1059-1043),
        (8779+4542-907-12939-899-2420),
        (3582+1154+2906+771-6299-1317),
        (10821+10959+17757-1925+860-3340)
    )
    'Search and other ads' = @(175033,198084,224532,161459,187020)
    'YouTube ads' = @(31510,36147,40367,28984,32145)
    'Network ads' = @(31312,30359,29792,21964,21729)
    'Other Services' = @(34688,40340,48030,34452,39585)
    'Cloud revenue' = @(33088,43229,58705,41041,75505)
    'Other Bets revenue' = @(1527,1648,1537,1167,1165)
    'Hedging' = @(236,211,-127,-60,120)
    'Interest expense' = @(308,268,736,438,2778)
    'Capitalized interest' = @(181,194,447,301,1000)
}
$basicByClass = @(5888,827,5579)
$recentAwardDilution = [decimal]112
$preferredDepositaryShares = [decimal]385
$preferredPerDepositaryShare = [decimal]0.05
$preferredConversionBounds = @([decimal]2.2520,[decimal]2.8160,[decimal]2.2740,[decimal]2.8420)
$buybackOutlays = @(62184,62047,45398)
$buybackShares = @(528,379,240)
$cashAndMarketable = [decimal]265098
$marketableEquities = [decimal]90384
$restrictedSpaceX = [decimal]75200
$debtCurrent = [decimal]1016
$debtLongTerm = [decimal]125102
$cashCapexFY24 = [decimal]52535
# November 5 and 24 Forms 8-K, September 10-Q Note 6, ECB December 16 reference rates.
$newEuroFace = [decimal]6000
$newCanadianFace = [decimal]6000
$waymoFace = [decimal]5000
$reportedDebtFace = [decimal]127485
$dollarsPerEuro = [decimal]1.0704
$canadianDollarsPerEuro = [decimal]1.5461

function Get-Ttm($values) {
    [decimal]$values[2] + [decimal]$values[4] - [decimal]$values[3]
}

if ((Get-Ttm @(0,0,100,60,80)) -ne 120) { throw 'TTM check failed.' }

$rows = foreach ($key in $financialInputs.Keys) {
    $values = $financialInputs[$key]
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $key, ((Get-Ttm $values) / 1000), ([decimal]$values[2] / 1000), ([decimal]$values[1] / 1000), ([decimal]$values[0] / 1000)
}
'| Line (USD billions) | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
$rows
$basicShares = [decimal]($basicByClass | Measure-Object -Sum).Sum
$eachPreferredClass = $preferredDepositaryShares * $preferredPerDepositaryShare / 2
$minConversion = $eachPreferredClass * ($preferredConversionBounds[0] + $preferredConversionBounds[2])
$maxConversion = $eachPreferredClass * ($preferredConversionBounds[1] + $preferredConversionBounds[3])
$midConversion = ($minConversion + $maxConversion) / 2
'Basic shares {0:N3}m, awards {1:N3}m, mandatory preferred {2:N3}m to {3:N3}m, midpoint diluted {4:N3}m' -f $basicShares,$recentAwardDilution,$minConversion,$maxConversion,($basicShares+$recentAwardDilution+$midConversion)
'Interest coverage on reported interest {0:N1}x, including capitalized interest {1:N1}x' -f ((Get-Ttm $financialInputs['Operating income']) / (Get-Ttm $financialInputs['Interest expense'])), ((Get-Ttm $financialInputs['Operating income']) / ((Get-Ttm $financialInputs['Interest expense'])+(Get-Ttm $financialInputs['Capitalized interest'])))
for ($yearIndex = 0; $yearIndex -lt $buybackShares.Count; $yearIndex++) {
    'FY{0} buyback price ${1:N2}' -f (2023 + $yearIndex), ([decimal]$buybackOutlays[$yearIndex] / $buybackShares[$yearIndex])
}
'Cash and readily valued debt securities ${0:N3}bn; cash and marketables excluding restricted SpaceX ${1:N3}bn; net of carrying debt and excluding all marketable equities ${2:N3}bn' -f (($cashAndMarketable-$marketableEquities)/1000),(($cashAndMarketable-$restrictedSpaceX)/1000),(($cashAndMarketable-$marketableEquities-$debtCurrent-$debtLongTerm)/1000)
'TTM cash from operations less capex ${0:N3}bn; FY2024 ${1:N3}bn; FY2025 ${2:N3}bn' -f (((Get-Ttm $financialInputs['Cash from operations'])-(Get-Ttm $financialInputs['Cash capex']))/1000),(([decimal]$financialInputs['Cash from operations'][1]-$cashCapexFY24)/1000),(([decimal]$financialInputs['Cash from operations'][2]-[decimal]$financialInputs['Cash capex'][2])/1000)
$newEuroDollars = $newEuroFace*$dollarsPerEuro
$newCanadianDollars = $newCanadianFace*$dollarsPerEuro/$canadianDollarsPerEuro
'New EUR face translated ${0:N3}bn; new CAD face translated ${1:N3}bn; gross face debt bridge including Waymo ${2:N3}bn' -f ($newEuroDollars/1000),($newCanadianDollars/1000),(($reportedDebtFace+$newEuroDollars+$newCanadianDollars+$waymoFace)/1000)
