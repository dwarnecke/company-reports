Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, originally reported presentation for older periods.
$years = 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022
$revenue = 556.536, 651.790, 844.396, 1216.542, 1439.653, 2296.314, 3974, 7069, 10537
$operatingIncome = 120.471, 139.196, 181.056, 56.273, -69.482, -153.161, 128, 441, 1034
$netIncome = 72.653, 105.789, 136.366, 13.780, -36.585, -171.999, -1, 83, 482
$depreciation = 16.947, 23.209, 29.022, 40.921, 45.792, 73.320, 105, 204, 403
$plant = 34.426, 39.150, 68.527, 55.156, 93.136, 136.798, 247, 573, 454
$plantAdvances = 0, 23.380, 8.412, 19.695, 4.426, 0, 0, 0, 0
$purchasedIntangibles = 0.857, 1.746, 0.431, 0.033, 0.192, 0.072, 0, 36, 1
$acquisitionCash = 40.814, 45.009, 7.284, 8.568, 4.195, 0, 7, 51, 0
$sbc = 0.118, 0.279, 0.056, 0, 0, 0.395, 1, 1, 1
$cashRetention = 11.852, 10.213, 22.983, 35.719, 27.525, 51.662, 130, 89, 84
$loanCashInvestment = 0, 0, 6.599, 72.244, 57.232, 173.848, 345, 1348, 1701
$accountsReceivableUse = 36.120, 36.476, 15.428, 21.817, 27.105, 0.507, -12, 26, 71
$cardReceivablesUse = 45.521, 109.139, 180.592, 257.563, -42.655, 29.315, 522, 1063, 1084
$prepaidsUse = 0.157, 3.907, 9.133, -8.670, 23.342, 17.956, -16, 13, -3
$inventoryUse = 0, 0.237, 0.787, 1.549, 3.015, 4.148, 107, 142, -114
$otherAssetsUse = 5.982, 2.340, 24.425, 54.780, 17.617, 49.390, 114, 175, 90
$payablesSource = 68.780, 63.668, 47.980, 150.215, 90.123, 143.495, 584, 380, 449
$otherLiabilitiesSource = 1.675, 1.765, -0.045, 7.680, 28.202, 45.452, -35, -79, -82
[decimal]$brlPerDollar = 5.6807
[decimal]$niq2022BRL = 258.5
[decimal]$niq2023BRL = 254.4
[decimal]$oldNiq2021BRL = 258.5
[decimal]$oldNiq2022BRL = 262.7
[decimal]$recentNiqBrazilDecline = -0.022
[decimal]$brazilDecember2022CPI = 0.0579

$margins = foreach ($index in 0..($years.Count - 1)) {
    [decimal]$operatingIncome[$index] / [decimal]$revenue[$index]
}
foreach ($index in 0..($years.Count - 1)) {
    $capex = [decimal]$plant[$index] + [decimal]$plantAdvances[$index] + [decimal]$purchasedIntangibles[$index]
    $workingCapital = [decimal]$accountsReceivableUse[$index] + [decimal]$cardReceivablesUse[$index] +
        [decimal]$prepaidsUse[$index] + [decimal]$inventoryUse[$index] + [decimal]$otherAssetsUse[$index] -
        [decimal]$payablesSource[$index] - [decimal]$otherLiabilitiesSource[$index]
    '{0}: revenue {1:N1}, operating income {2:N1}, net income {3:N1}, D&A {4:N1}, capex {5:N1}, WC use {6:N1}, SBC {7:N3}, retention {8:N1}, acquisitions {9:N1}, standalone intangibles within capex {10:N1}, loan deployment {11:N1}, operating margin {12:P1}' -f $years[$index], $revenue[$index], $operatingIncome[$index], $netIncome[$index], $depreciation[$index], $capex, $workingCapital, $sbc[$index], $cashRetention[$index], $acquisitionCash[$index], $purchasedIntangibles[$index], $loanCashInvestment[$index], $margins[$index]
}
'MELI 2014-2016 avg margin {0:P1}; 2021-22 avg margin {1:P1}; 2023-24 avg margin {2:P1}' -f (($margins[0] + $margins[1] + $margins[2]) / 3), (($margins[7] + $margins[8]) / 2), (([decimal]2207/15107 + [decimal]2631/20777) / 2)
'Brazil repeatable USD conversions, billions, newer 2022/23 {0:F1}/{1:F1}; older 2021/22 {2:F1}/{3:F1}' -f ($niq2022BRL / $brlPerDollar), ($niq2023BRL / $brlPerDollar), ($oldNiq2021BRL / $brlPerDollar), ($oldNiq2022BRL / $brlPerDollar)
'2022 nominal published later {0:P1}, compared with December/December CPI {1:P1}, illustrative deflated change {2:P1}' -f $recentNiqBrazilDecline, $brazilDecember2022CPI, ((1 + $recentNiqBrazilDecline) / (1 + $brazilDecember2022CPI) - 1)
