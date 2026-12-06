# USD thousands unless stated. FY22 through FY25 closing year-end common equity.
$equity = 24100500, 26580664, 27870135, 21959417
$income = 3938511, 3932533, 2078179, 1308268
$fy25InterestIncurred = [decimal]184589
$nineMonthsInterestIncurred26 = [decimal]174629
$nineMonthsInterestIncurred25 = [decimal]128203
$ttmOperatingSubtotal = [decimal]1718236
$incomeHBbeforeTax = [decimal]2082321
$fy24Issued = 259979453, 36601215
$fy24Treasury = 23814148, 4532701
$fy25Issued = 261579253, 36601215
$fy25Treasury = 45804348, 5384202
$aug26Outstanding = 207876222, 30024017
$ttmInterest = $fy25InterestIncurred + $nineMonthsInterestIncurred26 - $nineMonthsInterestIncurred25

for ($i = 0; $i -lt 3; $i++) {
    $averageEquity = ([decimal]$equity[$i] + [decimal]$equity[$i + 1]) / 2
    'FY{0} return on average common equity: {1:P2}' -f (23 + $i), ([decimal]$income[$i] / $averageEquity)
}
'TTM interest incurred: {0:N3}m' -f ($ttmInterest / 1000)
'TTM operating subtotal / HB interest incurred: {0:N2}x' -f ($ttmOperatingSubtotal / $ttmInterest)
'TTM reported HB earnings / HB interest incurred: {0:N2}x' -f ($incomeHBbeforeTax / $ttmInterest)
$shares24 = [decimal]$fy24Issued[0] + $fy24Issued[1] - $fy24Treasury[0] - $fy24Treasury[1]
$shares25 = [decimal]$fy25Issued[0] + $fy25Issued[1] - $fy25Treasury[0] - $fy25Treasury[1]
$shares26 = [decimal]$aug26Outstanding[0] + $aug26Outstanding[1]
'FY24 / FY25 / Aug26 outstanding Class A-equivalent: {0:N0} / {1:N0} / {2:N0}' -f $shares24, $shares25, $shares26
'Change since FY24: {0:P2}' -f ($shares26 / $shares24 - 1)
