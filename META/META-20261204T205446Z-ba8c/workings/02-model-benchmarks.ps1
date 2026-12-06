$ErrorActionPreference = 'Stop'
# USD billions. Alphabet FY2025 Form 10-K, consolidated balance sheets and income.
$equity = [decimal[]]@(325.084,415.265)
$longTermDebt = [decimal[]]@(10.883,46.547)
$liquid = [decimal[]]@(95.657,126.843)
$privateShares = [decimal[]]@(37.982,68.687)
$ebit = [decimal]129.039
$benchmarkTax = [decimal]0.21
$capital = 0..1 | ForEach-Object { $equity[$_] + $longTermDebt[$_] - $liquid[$_] - $privateShares[$_] }
$roic = $ebit * (1-$benchmarkTax) / (($capital[0]+$capital[1])/2)
'Alphabet: 2024 funded-capital proxy {0:F3}; 2025 {1:F3}; FY2025 return {2:P2}' -f $capital[0],$capital[1],$roic
