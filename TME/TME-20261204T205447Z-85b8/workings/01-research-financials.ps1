$ErrorActionPreference = 'Stop'
[decimal]$CnyPerDollar = 6.6710
$Rows = @(
    # Name, FY2023, FY2024, FY2025, 9M2025, 9M2026. RMB millions.
    @{ Name='Revenue'; Values=@(27752,28401,32902,24261,25769) }
    @{ Name='Music'; Values=@(17325,21742,26726,19627,21801) }
    @{ Name='Social'; Values=@(10427,6659,6176,4634,3968) }
    @{ Name='Membership'; Values=@(12096,15227,17660,13282,14345) }
    @{ Name='Marketing and consumption'; Values=@(5229,6515,9066,6345,7456) }
    @{ Name='Operating profit'; Values=@(6059,8710,13364,10524,8402) }
    @{ Name='Core operating profit'; Values=@(4777,7349,9678,7063,7280) }
    @{ Name='Net income'; Values=@(5220,7109,11353,9067,6909) }
    @{ Name='Net income attributable'; Values=@(4920,6644,11056,8853,6716) }
    @{ Name='D&A'; Values=@(1004,978,1375,1025,1273) }
    @{ Name='SBC expense'; Values=@(670,596,669,519,552) }
    @{ Name='Finance costs'; Values=@(141,94,129,69,148) }
    @{ Name='Cash from operations'; Values=@(7337,10275,10231,7840,10396) }
    @{ Name='Cash PP&E, TTM proxy using H1 delta'; Values=@(165,319,305,131,193) }
    @{ Name='Cash intangibles, TTM proxy using H1 delta'; Values=@(456,713,883,427,239) }
    @{ Name='Combined cash capital purchases, TTM proxy using H1 delta'; Values=@(1164,1032,1188,558,432) }
    @{ Name='Cash land use rights, TTM proxy using H1 delta'; Values=@(543,0,0,0,0) }
    @{ Name='Net acquisition cash, TTM proxy using H1 delta'; Values=@(9,34,1056,1053,7415) }
    @{ Name='Minority and financial investment purchases, TTM proxy using H1 delta'; Values=@(25,256,3124,3052,299) }
)
$WorkingCapitalEffects = @(
    @{ Year=2023; CashEffects=@(-204,7,85,52,846) }
    @{ Year=2024; CashEffects=@(-539,-15,72,1845,193) }
    @{ Year=2025; CashEffects=@(-355,-17,-416,-783,538) }
)
[decimal]$GrossLiquidity = 51492
[decimal]$Cash = 22633
[decimal]$Debt = 21767
[decimal]$CoreEbit = 9895
[decimal]$FinanceCost = 208
$WorkingCapitalSeptember25 = @(57,3682,3843,-6619,-3269,-3408)
$WorkingCapitalSeptember26 = @(96,3659,4132,-7098,-4232,-4844)
[decimal]$September25Capital = 85433 + 3534 - 36080 - 30940 - 1856 - 355
[decimal]$September26Capital = 80581 + 21767 - 51492 - 18608 - 2759 - 1074
[decimal]$December24Capital = 69726 + 5726 - 37582 - 14498 - 4669 - 355
[decimal]$December25Capital = 83050 + 3497 - 38043 - 26231 - 1659 - 386
[decimal]$NormalizedAfterTaxFactor = 0.80
$Buybacks = @(
    @{ Period='FY2023 named program'; Dollars=175; Ads=25.272973 }
    @{ Period='FY2024 named program'; Dollars=261; Ads=25.497797 }
    @{ Period='FY2025 named program'; Dollars=64; Ads=5.943751 }
    @{ Period='H1 2026'; Dollars=400; Ads=43.479650 }
    @{ Period='Q3 2026'; Dollars=300; Ads=34.7 }
)
[decimal]$December25FyAverageOrdinary = 3067255442
[decimal]$September25NineMonthAverageOrdinary = 3063014206
[decimal]$PriorFiscalDays = 365
[decimal]$PriorNineMonthDays = 273
[decimal]$December25IssuedOrdinary = 3147809000
[decimal]$December25TrustShares = 48550176
[decimal]$June26IssuedOrdinary = 3301604303
[decimal]$June26TrustShares = 42074118
[decimal]$H126RepurchasedAds = 43479650
[decimal]$Q326RepurchasedAds = 34700000
[decimal]$Q326DilutedOrdinary = 3159867702
[decimal]$Q326BasicOrdinary = 3138478643
[decimal]$OrdinarySharesPerAds = 2

function In-Dollars([decimal]$Amount) { [decimal]::Round($Amount / $CnyPerDollar, 3) }
if ((In-Dollars 13.342) -ne 2) { throw 'Decimal conversion check failed.' }
foreach ($row in $Rows) {
    $old, $prior, $latest, $oldYtd, $newYtd = $row.Values
    [decimal]$ttm = [decimal]$latest + [decimal]$newYtd - [decimal]$oldYtd
    '{0} | RMBm {1} / {2} / {3} / {4} | USDm {5} / {6} / {7} / {8}' -f $row.Name,$ttm,$latest,$prior,$old,(In-Dollars $ttm),(In-Dollars $latest),(In-Dollars $prior),(In-Dollars $old)
}
foreach ($period in $WorkingCapitalEffects) {
    [decimal]$investment = 0
    foreach ($effect in $period.CashEffects) { $investment -= [decimal]$effect }
    'Working capital {0}: RMBm {1}; USDm {2}' -f $period.Year,$investment,(In-Dollars $investment)
}
'Gross liquidity, cash, debt, net liquidity USDm: {0}, {1}, {2}, {3}' -f (In-Dollars $GrossLiquidity),(In-Dollars $Cash),(In-Dollars $Debt),(In-Dollars ($GrossLiquidity - $Debt))
'Core EBIT / finance cost: {0:N2}x' -f ($CoreEbit / $FinanceCost)
[decimal]$balanceChange = 0
for ($index = 0; $index -lt $WorkingCapitalSeptember25.Count; $index++) {
    $balanceChange += [decimal]$WorkingCapitalSeptember26[$index] - [decimal]$WorkingCapitalSeptember25[$index]
}
'TTM working capital balance proxy: RMBm {0}; USDm {1}' -f $balanceChange,(In-Dollars $balanceChange)
'FY2025 / TTM core ROIC proxies: {0:P1} / {1:P1}' -f (9678 * $NormalizedAfterTaxFactor / (($December24Capital + $December25Capital) / 2)),($CoreEbit * $NormalizedAfterTaxFactor / (($September25Capital + $September26Capital) / 2))
foreach ($buyback in $Buybacks) {
    '{0}: USD {1:N2} per ADS' -f $buyback.Period,([decimal]$buyback.Dollars / [decimal]$buyback.Ads)
}
$priorQ4Average = ($December25FyAverageOrdinary * $PriorFiscalDays - $September25NineMonthAverageOrdinary * $PriorNineMonthDays) / ($PriorFiscalDays - $PriorNineMonthDays)
$openingTreasuryProxy = $December25IssuedOrdinary - $December25TrustShares - $priorQ4Average
$recentBasicProxy = $June26IssuedOrdinary - $June26TrustShares - $openingTreasuryProxy - $OrdinarySharesPerAds * ($H126RepurchasedAds + $Q326RepurchasedAds)
$netDilutionProxy = $Q326DilutedOrdinary - $Q326BasicOrdinary
'Opening treasury proxy in ordinary shares: {0:N0}' -f $openingTreasuryProxy
'Recent diluted ADS equivalents proxy: {0:N0}' -f (($recentBasicProxy + $netDilutionProxy) / $OrdinarySharesPerAds)
'Q3 diluted ADS equivalents weighted average: {0:N0}' -f ($Q326DilutedOrdinary / $OrdinarySharesPerAds)
