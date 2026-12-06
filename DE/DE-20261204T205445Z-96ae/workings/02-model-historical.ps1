$ErrorActionPreference = 'Stop'

# Deere equipment net sales, summed equipment segment EBIT, and consolidated cash PP&E
# capex from FY2016 to FY2026. Amounts in USD billions.
$history = @(
    @(2016,23.387,1.880,0.6444),@(2017,25.885,2.859,0.595),@(2018,33.351,3.684,0.896),
    @(2019,34.886,3.721,1.120),@(2020,31.272,3.559,0.820),@(2021,39.737,6.868,0.848),
    @(2022,47.917,8.349,1.134),@(2023,55.565,12.163,1.498),@(2024,44.759,8.150,1.640),
    @(2025,38.917,4.906,1.360),@(2026,41.292,5.022,1.144)
)
$filedGroupEquity = @(25.956,28.255)
$industrialDebt = @(9.170,9.315)
$industrialLiquid = @(6.557,5.333)
$dividendPayable = @(0.438,0.43679316744)
$operatingCashReserve = [decimal]3
$currentSegmentProfit = [decimal]6.151
$corporateCostProxy = [decimal]0.233
$tariffRecovery = [decimal]0.383
$tax = [decimal]0.25
$cashTax = @(@(2023,3.578,13.019),@(2024,2.518,9.206),@(2025,1.647,6.257))
$fy26FS = [decimal]5.502
$fy25and26EarningAssets = @(59.006,56.758)
$fy26FSCost = [decimal]2.650
$fy25FSDebt = [decimal]54.765
$noteTranches = @(@(0.500,0.0465),@(0.400,0.0480),@(0.500,0.05050))
$cat2025OperatingProfit = [decimal]11.151
$cat2025Tax = [decimal]0.24
$catEquity = @(19.494,21.318)
$catDebt = @(38.409,43.330)
$catCash = @(6.889,9.980)

if ([decimal]1.1 * [decimal]1.1 -ne [decimal]1.21) { throw 'Decimal self-test failed.' }
[decimal]$sales=0
[decimal]$profit=0
[decimal]$spend=0
foreach ($row in $history) {
    $sales+=[decimal]$row[1]
    $profit+=[decimal]$row[2]
    $spend+=[decimal]$row[3]
}
$c25 = [decimal]$filedGroupEquity[0]+[decimal]$industrialDebt[0]+[decimal]$dividendPayable[0]-[decimal]$industrialLiquid[0]+$operatingCashReserve
$c26 = [decimal]$filedGroupEquity[1]+[decimal]$industrialDebt[1]+[decimal]$dividendPayable[1]-[decimal]$industrialLiquid[1]+$operatingCashReserve
$averageCapital = ($c25+$c26)/2
$normalizedNopat = ($currentSegmentProfit-$corporateCostProxy-$tariffRecovery)*(1-$tax)
'FY16-26 equipment net sales {0:F3}; weighted equipment segment margin {1:P3}; capex/net sales {2:P3}' -f $sales,($profit/$sales),($spend/$sales)
'Operating capital FY25 {0:F3}, FY26 {1:F3}, average {2:F3}; normalized NOPAT {3:F4}; adjusted ROIC {4:P3}' -f $c25,$c26,$averageCapital,$normalizedNopat,($normalizedNopat/$averageCapital)
foreach ($row in $cashTax) { 'FY{0} cash tax/pretax {1:P2}' -f $row[0],([decimal]$row[1]/[decimal]$row[2]) }
'FY26 external Finance yield proxy {0:P3}; gross interest / opening Finance external funding {1:P3}' -f ($fy26FS/(([decimal]$fy25and26EarningAssets[0]+[decimal]$fy25and26EarningAssets[1])/2)),($fy26FSCost/$fy25FSDebt)
[decimal]$notePrincipal=0
[decimal]$noteCoupon=0
foreach ($tranche in $noteTranches) {
    $notePrincipal += [decimal]$tranche[0]
    $noteCoupon += [decimal]$tranche[0]*[decimal]$tranche[1]
}
'JDCC September 2026 three-tranche fixed weighted nominal coupon {0:P3}' -f ($noteCoupon/$notePrincipal)
$catCapital24 = [decimal]$catEquity[0]+[decimal]$catDebt[0]-[decimal]$catCash[0]
$catCapital25 = [decimal]$catEquity[1]+[decimal]$catDebt[1]-[decimal]$catCash[1]
$catAverage = ($catCapital24+$catCapital25)/2
'Cat FY2025 broad ROIC cross-check, with all group debt in capital: {0:P3} on average capital {1:F3}' -f ($cat2025OperatingProfit*(1-$cat2025Tax)/$catAverage),$catAverage
