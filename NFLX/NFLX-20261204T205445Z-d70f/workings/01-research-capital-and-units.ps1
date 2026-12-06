$ErrorActionPreference = 'Stop'
# USD millions, except share counts (millions) and the EPS dilution increment (millions).
# Netflix FY25 Form 10-K and Q3 2026 Form 10-Q. FY23/FY24/FY25 repurchases and 9M26.
$repurchaseCash = [decimal[]](6045.347,6263.746,9127.167,10781.716)
$repurchased = [decimal[]](145.137900,98.619350,86.536215,130.822532)
$treasuryBookCost = [decimal[]](6098.010,6241.153,9154.855,10860.151)
$q3MonthShares = [decimal[]](21.803403,20.889061,21.225515)
$q3MonthPrices = [decimal[]](72.45,77.00,75.79)
$basicAtSept = [decimal]4106.325903
$q3Dilution = [decimal]60.664
$cash = [decimal]8194.275
$shortInvestments = [decimal]28.678
$grossDebtPar = [decimal]15337
$debtCarrying = [decimal]15132.394
$debtFairValue = [decimal]15158
$maturities = [ordered]@{ '2026'=[decimal]1000; '2027'=[decimal]1476; '2028'=(1600d+1900d); '2029'=(1249d+800d+1363d+900d); '2030'=(1249d+1000d); '2034'=1000d; '2036'=1000d; '2054'=800d }
$net26 = [decimal[]](16305.180,12138.506,4683.951,4556.234)
$net25 = [decimal[]](14617.882,10641.903,3939.582,3932.907)
$regions25 = [decimal[]](19957.152,14514.646,5357.521,5353.717)
$regions24 = [decimal[]](17359.369,12387.035,4839.816,4414.746)
$regions = @('UCAN','EMEA','LATAM','APAC')
$fy25Operating = [decimal]13326.603
$fy24Operating = [decimal]10417.614
$fy23Operating = [decimal]6954.003
$normalizedTaxForReturnProxy = [decimal]0.21
$cash24 = 7804.733d + 1779.006d
$cash25 = 9033.681d + 28.678d
$invested24 = 24743.567d + 1784.453d + 13798.351d - $cash24
$invested25 = 26615.488d + 998.865d + 13463.971d - $cash25
$fy25Revenue = [decimal]45183.036
$fy25Content = [decimal]17707.455
$fy25Ads = [decimal]1500
$beginMembers = [decimal]301.63
$endMembersMilestone = [decimal]325

for ($i = 0; $i -lt $repurchased.Count; $i++) {
    Write-Output ('Buyback {0}: cash per share {1:N2}, treasury book cost per share {2:N2}' -f $i,($repurchaseCash[$i]/$repurchased[$i]),($treasuryBookCost[$i]/$repurchased[$i]))
}
$q3Consideration = [decimal]0
$q3Shares = [decimal]0
for ($i = 0; $i -lt $q3MonthShares.Count; $i++) {
    $q3Consideration += $q3MonthShares[$i] * $q3MonthPrices[$i]
    $q3Shares += $q3MonthShares[$i]
}
Write-Output ('Q3 per-share repurchase price (weighted, ex tax): {0:N2}' -f ($q3Consideration/$q3Shares))
Write-Output ('Diluted point-in-time proxy, million: {0:N6}' -f ($basicAtSept + $q3Dilution))
Write-Output ('Net par debt / carrying debt / fair value debt, USDm: {0:N3} / {1:N3} / {2:N3}' -f ($grossDebtPar-$cash-$shortInvestments),($debtCarrying-$cash-$shortInvestments),($debtFairValue-$cash-$shortInvestments))
$parSum = [decimal]0
foreach ($year in $maturities.Keys) { $parSum += $maturities[$year]; Write-Output ('Maturity {0}: {1:N0}' -f $year,$maturities[$year]) }
if ($parSum -ne $grossDebtPar) { throw 'Maturities do not tie to principal' }
for ($i = 0; $i -lt $regions.Count; $i++) {
    Write-Output ('{0}: TTM {1:N3}; FY25 growth {2:P1}; 9M26 growth {3:P1}' -f $regions[$i],($regions25[$i]+$net26[$i]-$net25[$i]),(($regions25[$i]-$regions24[$i])/$regions24[$i]),(($net26[$i]-$net25[$i])/$net25[$i]))
}
$averageMembersProxy = ($beginMembers + $endMembersMilestone) / 2d
Write-Output ('FY25 endpoint midpoint members {0:N3}m; total yield ${1:N2}; ex-ad yield ${2:N2}; cash content ${3:N2}; EBIT ${4:N2}' -f $averageMembersProxy,($fy25Revenue/$averageMembersProxy),(($fy25Revenue-$fy25Ads)/$averageMembersProxy),($fy25Content/$averageMembersProxy),($fy25Operating/$averageMembersProxy))
$investedAverage = ($invested24 + $invested25) / 2d
Write-Output ('Average invested capital, USDm: {0:N3}; FY25 ROIC proxy: {1:P1}' -f $investedAverage,($fy25Operating*(1d-$normalizedTaxForReturnProxy)/$investedAverage))
Write-Output ('FY23–FY25 EBIT gain, USDm: {0:N3}; FY24–FY25 EBIT gain, USDm: {1:N3}' -f ($fy25Operating-$fy23Operating),($fy25Operating-$fy24Operating))
