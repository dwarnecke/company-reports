# Capital uses book debt and equity less excess liquid assets.
# 2023 and 2024 are from the FY24 recast balance sheets in USD billions.
$reserve = [decimal]1.2
$cash23 = [decimal]1.585605
$cash24 = [decimal]4.050401
$cash25 = [decimal]2.960959
$cash26 = [decimal]3.607669
$equity23 = [decimal]6.153258
$equity24 = [decimal]8.993206
$equity25 = [decimal]28.327015
$equity26 = [decimal]31.151379
$debt23 = [decimal]0.018078
$debt24 = [decimal]0.015601
$debt25 = [decimal]13.484515
$debt26 = [decimal]10.037360
$fy24Gaap = [decimal]1.355711
$fy24Ppa = [decimal]0.124234
$fy24Deal = [decimal]0.138733
$ttmGaap = [decimal]0.802356
$ttmPpa = [decimal]1.615482
$ttmDeal = [decimal]0.098166
$ttmRestructure = [decimal]0.236340
$tax = [decimal]0.195
if (([decimal]3 + [decimal]5) / 2 -ne 4) { throw 'Average test failed.' }
$ic23 = $equity23 + $debt23 - $cash23 + $reserve
$ic24 = $equity24 + $debt24 - $cash24 + $reserve
$ic25 = $equity25 + $debt25 - $cash25 + $reserve
$ic26 = $equity26 + $debt26 - $cash26 + $reserve
$fyRoic = ($fy24Gaap + $fy24Ppa + $fy24Deal) * (1 - $tax) / (($ic23 + $ic24) / 2)
$ttmRoic = ($ttmGaap + $ttmPpa + $ttmDeal + $ttmRestructure) * (1 - $tax) / (($ic25 + $ic26) / 2)
'Capital FY23 {0:F6}; FY24 {1:F6}; FY25 {2:F6}; July FY26 {3:F6}' -f $ic23, $ic24, $ic25, $ic26
'Normalized FY24 ROIC {0:P2}; trailing post-closing proxy {1:P2}' -f $fyRoic, $ttmRoic
