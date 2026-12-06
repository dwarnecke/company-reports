param([switch]$TotalOnly)
$ErrorActionPreference = 'Stop'

# SAFE RMB Central Parity Rate List, November 30, 2026, USD and HKD columns.
# Each quote is RMB per 100 units. The USD denominator is Research's unchanged conversion rate.
$usdQuote = [decimal]670.8
$hkdQuote = [decimal]85.656
# HKEX Next Day Disclosure Returns, Section II.A, trade dates October 1-November 27.
# Legal cancellation-date text can differ from the trade dates in Section II.A.
# The October 5 revised return replaces the original; September 30 HK trades are outside the window.
$openingMandateCount = 8151674
$october1USAlreadyInOpeningMandate = 80431
$closingMandateCount = 12047802
$transactions = @'
Date,Venue,Shares,Consideration,Source
2026-10-01,USD,80431,3299963.28,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1002/2026100202963.pdf
2026-10-02,HKD,25100,7954970.61,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1005/2026100501132.pdf
2026-10-02,USD,81601,3261371.65,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1005/2026100501132.pdf
2026-10-05,HKD,25200,7886690.28,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1006/2026100601065.pdf
2026-10-05,USD,67063,2699969.79,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1006/2026100601065.pdf
2026-10-06,HKD,25000,7986130,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1007/2026100701140.pdf
2026-10-06,USD,66435,2699978.19,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1007/2026100701140.pdf
2026-10-07,HKD,24600,7894590.18,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1008/2026100801421.pdf
2026-10-07,USD,80589,3299990.61,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1008/2026100801421.pdf
2026-10-08,HKD,24600,7954018.86,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1009/2026100900681.pdf
2026-10-08,USD,64826,2699996.42,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1009/2026100900681.pdf
2026-10-09,HKD,6750,2257210.13,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1011/2026101100017.pdf
2026-10-09,USD,64147,2760598.22,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1011/2026101100017.pdf
2026-10-12,HKD,23800,7986589.8,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1013/2026101300579.pdf
2026-10-12,USD,63357,2699983.9,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1013/2026101300579.pdf
2026-10-13,HKD,23300,7941800.34,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1014/2026101400829.pdf
2026-10-13,USD,76266,3299968.81,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1014/2026101400829.pdf
2026-10-14,HKD,23400,7957148.94,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1015/2026101500976.pdf
2026-10-14,USD,62876,2699958.32,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1015/2026101500976.pdf
2026-10-15,HKD,23200,7993780.4,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1016/2026101601028.pdf
2026-10-15,USD,65285,2922052.14,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1016/2026101601028.pdf
2026-10-16,HKD,23400,8289059.22,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1019/2026101900031.pdf
2026-10-16,USD,59922,2699977.46,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1019/2026101900031.pdf
2026-10-19,USD,60166,2699967.3,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1020/2026102000735.pdf
2026-10-20,HKD,22300,7839170.29,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1021/2026102100514.pdf
2026-10-20,USD,73160,3299962.28,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1021/2026102100514.pdf
2026-10-21,HKD,23500,8283310.55,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200589.pdf
2026-10-21,USD,60843,2699956.8,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1022/2026102200589.pdf
2026-10-22,HKD,24000,8238009.6,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1023/2026102301375.pdf
2026-10-22,USD,60525,2699989.99,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1023/2026102301375.pdf
2026-10-23,HKD,24000,8512660.8,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1025/2026102500131.pdf
2026-10-23,USD,67147,2999966.81,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1025/2026102500131.pdf
2026-10-26,HKD,23700,8351590.86,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1027/2026102700626.pdf
2026-10-26,USD,62554,2830987.61,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1027/2026102700626.pdf
2026-10-27,HKD,23500,8337189,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1028/2026102800760.pdf
2026-10-27,USD,59115,2677359.73,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1028/2026102800760.pdf
2026-10-28,HKD,23300,8192459.41,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1029/2026102900890.pdf
2026-10-28,USD,70961,3161298.36,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1029/2026102900890.pdf
2026-10-29,HKD,23600,8283380.52,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1030/2026103001680.pdf
2026-10-29,USD,60052,2699997.97,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1030/2026103001680.pdf
2026-10-30,HKD,22800,8305230.6,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1101/2026110100053.pdf
2026-10-30,USD,65173,2999971.85,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1101/2026110100053.pdf
2026-11-02,HKD,21950,8040379.39,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1103/2026110301636.pdf
2026-11-02,USD,57590,2699997.73,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1103/2026110301636.pdf
2026-11-03,HKD,500,187670,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1104/2026110401764.pdf
2026-11-03,USD,57245,2699954.7,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1104/2026110401764.pdf
2026-11-04,HKD,300,113540.01,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501583.pdf
2026-11-04,USD,54789,2699963.57,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501583.pdf
2026-11-05,HKD,1250,483540,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1106/2026110601160.pdf
2026-11-05,USD,66035,3299973.66,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1106/2026110601160.pdf
2026-11-06,HKD,21550,8480980.95,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1108/2026110800029.pdf
2026-11-06,USD,54219,2699992.34,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1108/2026110800029.pdf
2026-11-09,HKD,21700,8493419.06,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1110/2026111000718.pdf
2026-11-09,USD,54215,2699961.22,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1110/2026111000718.pdf
2026-11-10,HKD,21600,8515519.2,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1111/2026111100865.pdf
2026-11-10,USD,54389,2699995.05,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1111/2026111100865.pdf
2026-11-11,HKD,21800,8494470.28,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1112/2026111200761.pdf
2026-11-11,USD,54969,2699983.83,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1112/2026111200761.pdf
2026-11-12,HKD,21700,8402200.94,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1113/2026111300659.pdf
2026-11-12,USD,66886,3299954.58,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1113/2026111300659.pdf
2026-11-13,HKD,21900,8486160.21,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1115/2026111500059.pdf
2026-11-13,USD,99033,4999931.8,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1115/2026111500059.pdf
2026-11-16,HKD,35600,14180570.33,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1117/2026111701531.pdf
2026-11-16,USD,108695,5599952.94,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1117/2026111701531.pdf
2026-11-17,HKD,35250,14318699.04,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800853.pdf
2026-11-17,USD,96852,5000032.91,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1118/2026111800853.pdf
2026-11-18,HKD,35150,14230639.97,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1119/2026111900849.pdf
2026-11-18,USD,98159,4999943.93,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1119/2026111900849.pdf
2026-11-19,HKD,35250,14146049.9,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1120/2026112001133.pdf
2026-11-19,USD,111479,5599949.08,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1120/2026112001133.pdf
2026-11-20,HKD,35450,14050679.06,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1122/2026112200111.pdf
2026-11-20,USD,111509,5599941.33,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1122/2026112200111.pdf
2026-11-23,HKD,35550,14031030.39,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1124/2026112400653.pdf
2026-11-23,USD,99394,4999958.2,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1124/2026112400653.pdf
2026-11-24,HKD,35250,13991179.52,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1125/2026112500700.pdf
2026-11-24,USD,96838,4999942.75,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1125/2026112500700.pdf
2026-11-25,HKD,34900,14188979.89,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1126/2026112600837.pdf
2026-11-25,USD,96084,4999978.19,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1126/2026112600837.pdf
2026-11-26,HKD,34750,14215699.05,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1127/2026112701080.pdf
2026-11-27,HKD,34900,14182380.5,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1129/2026112900097.pdf
2026-11-27,USD,100335,5299937.4,https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1129/2026112900097.pdf
'@ | ConvertFrom-Csv

if ([decimal]100 * [decimal]85.656 / [decimal]670.8 -le [decimal]12) {
    throw 'FX scale test failed'
}
$seen = @{}
$hkd = [decimal]0
$usd = [decimal]0
$repurchased = [decimal]0
foreach ($trade in $transactions) {
    $key = $trade.Date + $trade.Venue
    if ($seen.ContainsKey($key)) { throw "Duplicate trade for $key" }
    $seen[$key] = $true
    $repurchased += [decimal]$trade.Shares
    if ($trade.Venue -eq 'HKD') { $hkd += [decimal]$trade.Consideration }
    elseif ($trade.Venue -eq 'USD') { $usd += [decimal]$trade.Consideration }
    else { throw "Unexpected currency $($trade.Venue)" }
}
$mandateDelta = $closingMandateCount-$openingMandateCount+$october1USAlreadyInOpeningMandate
if ($repurchased -ne $mandateDelta) { throw "Trade count $repurchased does not reconcile to mandate change $mandateDelta" }
$hkUsd = $hkd*$hkdQuote/$usdQuote
$result = ($usd+$hkUsd)/[decimal]1000000
if ($TotalOnly) { $result; return }
[pscustomobject]@{
    TransactionRows=$transactions.Count; TotalShares=$repurchased; TotalNYSEDollars=$usd
    TotalHKEXHKD=$hkd; EquivalentHKEXUSD=$hkUsd; CombinedUSDMillions=$result
} | Format-List

