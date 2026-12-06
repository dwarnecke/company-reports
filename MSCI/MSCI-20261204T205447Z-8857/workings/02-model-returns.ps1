$ErrorActionPreference='Stop'
# USD m. FactSet FY2026 10-K, pp. 50–55, financial statements.
$factIncome=[decimal]699.957
$factTax=[decimal]116.235
$factPretax=[decimal]649.716
$fact26Capital=[decimal]1370.022+[decimal]2001.866-[decimal]233.339-[decimal]31.993
$fact25Capital=[decimal]1368.260+[decimal]2186.413-[decimal]337.651-[decimal]17.445
# Verisk FY2025 10-K, consolidated balance sheets and statement of operations.
$veriskEbit=[decimal]1343.9
$verisk25Capital=[decimal]4737.2+[decimal]309.8-[decimal]2178.2
$verisk24Capital=[decimal]3061.1+[decimal]105.0-[decimal]291.2
$standardUsTax=[decimal]0.21
# MSCI FY2025 10-K and September 2026 10-Q, cash taxes, pretax income and index AUM.
$msciFY25Tax=[decimal]222.268
$msciYtd26Tax=[decimal]242.7
$msciYtd25Tax=[decimal]156.2
$msciFY25Ebt=[decimal]1494.256
$msciYtd26Ebt=[decimal]1234.4
$msciYtd25Ebt=[decimal]1105.4
$msciFlow=[decimal]218
$msciStartAum=[decimal]2341
$known=[decimal]0.1 + [decimal]0.2
if ($known -ne [decimal]0.3) { throw 'Known calculation failed.' }
'FactSet adjusted operating capital FY25 {0:F3} FY26 {1:F3}, FY26 book ROIC {2:P2}' -f $fact25Capital,$fact26Capital,($factIncome*(1-$factTax/$factPretax)/(($fact25Capital+$fact26Capital)/2))
'Verisk adjusted operating capital FY24 {0:F1}, FY25 {1:F1}, FY25 book ROIC using federal statutory tax {2:P2}' -f $verisk24Capital,$verisk25Capital,($veriskEbit*(1-$standardUsTax)/(($verisk24Capital+$verisk25Capital)/2))
'MSCI FY25 reported cash tax ratio {0:P2}; trailing Sept 26 cash tax ratio {1:P2}; 9M26 flows annualized on starting AUM {2:P2}' -f ($msciFY25Tax/$msciFY25Ebt),(($msciFY25Tax+$msciYtd26Tax-$msciYtd25Tax)/($msciFY25Ebt+$msciYtd26Ebt-$msciYtd25Ebt)),($msciFlow/$msciStartAum*4/3)
