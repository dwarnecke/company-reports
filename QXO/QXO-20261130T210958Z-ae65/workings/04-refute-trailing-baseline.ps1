$ErrorActionPreference = 'Stop'

# USD millions. QXO FY2025 10-K and September 2025 and 2026 10-Qs.
$fiscal2025 = [decimal[]]@(6842.2,1572.7,-245.2,-279.4,-388.3,108.4,314.7,144.5,78.2,10556.5,261.4,59.6,83.7,44.9,131.7,49.7,647.8)
$ytdSeptember2026 = [decimal[]]@(9871,2592,-292,-405,-555,188,545,147,111,10933,-145,33,111,64,17,0,830)
$ytdSeptember2025 = [decimal[]]@(4648.1,1042.8,-175.7,-189.2,-267.7,67.0,197.8,116.3,49.8,10556.5,74.8,42.5,79.8,35.0,131.7,45.7,497.5)
$roundedComparators2025 = [decimal[]]@(4648,1043,-176,-189,-267,67,198,116,50,10557,75,43,80,35,131,46,497)
$tradeFiscal2025 = [decimal[]]@(159.8,287.8,-186.8,19.9,-326.4)
$tradeYTD2026 = [decimal[]]@(-503,-317,-151,-29,473)
$tradeYTD2025 = [decimal[]]@(-229.4,161.9,-256.7,12.9,176.7)
$reportedRoundedTrade2025 = [decimal[]]@(-229,162,-257,13,177)
$otherChangesFY2025 = [decimal[]]@(-11,-67.7)
$otherChangesYTD2026 = [decimal[]]@(17,-91)
$otherChangesYTD2025 = [decimal[]]@(-77.9,-56.5)
$reportedRoundedOther2025 = [decimal[]]@(-78,-57)
$matchedSalesFY2025 = [decimal]17283.7
$reportedMatchedSalesYTD2025 = [decimal]10358
$beaconPreCloseSales2025 = [decimal]2694.6
$matchedSalesYTD2026 = [decimal]13433
$beaconOperatingIncome2024 = [decimal]665.4
$beaconCapitalInputs2023 = [decimal[]]@(1823.5,80,2192.3,10,26.2,100.3,-84)
$beaconCapitalInputs2024 = [decimal[]]@(1992.5,148.1,2481.2,12.8,38.9,134.9,-74.3)
$comparisonTax = [decimal]0.26

function Total([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

$factor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne 100) { throw 'Known discount calculation failed.' }

$names = @('Net sales','Gross profit','Operating income','Net income','Net income to common','Depreciation','Amortization','SBC','Capex',
    'Acquisitions','Operating cash flow','Restructuring','Transactions','Transformation','Inventory fair value','Debt extinguishment','Adjusted EBITDA')
$result = @{}
$records = for ($i=0; $i -lt $names.Count; $i++) {
    $ttm = $fiscal2025[$i] + $ytdSeptember2026[$i] - $ytdSeptember2025[$i]
    $prior = $fiscal2025[$i] + $ytdSeptember2026[$i] - $roundedComparators2025[$i]
    $result[$names[$i]] = $ttm
    [pscustomobject]@{
        Line=$names[$i]; FY2025=$fiscal2025[$i]; YTD26=$ytdSeptember2026[$i]; YTD25=$ytdSeptember2025[$i]
        TTM=$ttm; PriorTTM=$prior
    }
}
$records | Format-Table -AutoSize
$trade = -(Total $tradeFiscal2025) - (Total $tradeYTD2026) + (Total $tradeYTD2025)
$tradePrior = -(Total $tradeFiscal2025) - (Total $tradeYTD2026) + (Total $reportedRoundedTrade2025)
$withOther = $trade - (Total $otherChangesFY2025) - (Total $otherChangesYTD2026) + (Total $otherChangesYTD2025)
$withOtherPrior = $tradePrior - (Total $otherChangesFY2025) - (Total $otherChangesYTD2026) + (Total $reportedRoundedOther2025)
$matchedPriorYTD = $reportedMatchedSalesYTD2025 + $beaconPreCloseSales2025
$adjustedOperatingIncome = $result['Operating income'] + $result['Restructuring'] + $result['Transactions'] +
    $result['Transformation'] + $result['Inventory fair value']
$beaconROIC = $beaconOperatingIncome2024 * (1-$comparisonTax) /
    (((Total $beaconCapitalInputs2023) + (Total $beaconCapitalInputs2024)) / 2)
[pscustomobject]@{
    TTMDA=$result.Depreciation+$result.Amortization; TTMTradeWC=$trade; TTMTradeWCPrior=$tradePrior
    TTMAllOperatingBalance=$withOther; TTMAllOperatingBalancePrior=$withOtherPrior
    TTMCFOAfterCapex=$result['Operating cash flow']-$result.Capex; TTMIncomeAfterFourAdjustments=$adjustedOperatingIncome
    MatchedScopeYTDGrowth=$matchedSalesYTD2026/$matchedPriorYTD-1
    MatchedScopeTTMSales=$matchedSalesFY2025+$matchedSalesYTD2026-$matchedPriorYTD
    BeaconCapital2023=(Total $beaconCapitalInputs2023); BeaconCapital2024=(Total $beaconCapitalInputs2024); BeaconROIC=$beaconROIC
} | Format-List
