$ChinaYuanPerUsd = [decimal]'6.7050'
$ChinaYuanPerHongKongDollar = [decimal]'0.85596'
$TestInput = [decimal]'13.4100'
$TestExpected = [decimal]'2.00'

if (($TestInput / $ChinaYuanPerUsd) -ne $TestExpected) {
    throw 'Exchange rate calculation failed'
}
'Known calculation: CNY 13.4100 / 6.7050 = USD 2.00'
"USD per CNY: $([decimal]1 / $ChinaYuanPerUsd)"
"USD per HKD via the same fixing: $($ChinaYuanPerHongKongDollar / $ChinaYuanPerUsd)"
