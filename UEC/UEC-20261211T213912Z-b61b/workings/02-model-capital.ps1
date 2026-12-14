$ErrorActionPreference = 'Stop'
# July fiscal closing figures, consolidated. USD millions.
$minCash = [decimal]25
$bookEquity = @(778.113,983.900,1375.085)
$cash = @(87.533,148.930,495.460)
$listed = @(75.264,28.470,50.220)
$urc = @(34.978,34.657,77.387)
$ebit = @(-56.402,-73.321,-133.147)
$debt = [decimal]0
if (([decimal]25 + [decimal]75) / [decimal]20 -ne [decimal]5) { throw 'Known division check failed.' }
$capital = for ($i = 0; $i -lt 3; $i++) {
    [decimal]$bookEquity[$i] + $debt - ([decimal]$cash[$i] - $minCash) - [decimal]$listed[$i] - [decimal]$urc[$i]
}
for ($i = 1; $i -lt 3; $i++) {
    $average = ($capital[$i-1] + $capital[$i]) / 2
    'FY{0}: invested capital open {1:N3}, close {2:N3}, average {3:N3}, EBIT {4:N3}, cash-tax-normalized ROIC {5:P2}' -f (2024+$i),$capital[$i-1],$capital[$i],$average,$ebit[$i],([decimal]$ebit[$i]/$average)
}
$latest = [decimal]1321.205 - ([decimal]434.672 - $minCash) - [decimal]36.808 - [decimal]76.973
'Oct. 31 invested capital {0:N3}; debt percentage {1:P6}' -f $latest, ($debt/$latest)
