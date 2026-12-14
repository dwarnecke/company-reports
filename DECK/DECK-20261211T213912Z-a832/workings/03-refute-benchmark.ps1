$ErrorActionPreference = 'Stop'

# Birkenstock FY2026 20-F, consolidated statements, in EUR millions.
$ebit = [decimal]573.044
$pretax = [decimal]464.905
$tax = [decimal]138.384
$equity = [decimal[]]@(2464.364,2722.726)
$debt = [decimal[]]@(1619.248,1145.143)
$cash = [decimal[]]@(311.692,329.067)
# December 10 FY2026 earnings release, FY2026 highlights and adjusted-gross-profit reconciliation.
$tariffRefund = [decimal]11
$acquiredInventoryMarkup = [decimal]14.968

$averageCapital = ($equity[0]+$equity[1]+$debt[0]+$debt[1]-$cash[0]-$cash[1])/2
$afterTax = 1-$tax/$pretax
$bookReturn = $ebit*$afterTax/$averageCapital
$exRefund = ($ebit-$tariffRefund)*$afterTax/$averageCapital
$adjusted = ($ebit-$tariffRefund+$acquiredInventoryMarkup)*$afterTax/$averageCapital
'FY26 Birkenstock average book capital (EUR m) {0:F3}; book return {1:P3}; ex-refund {2:P3}; ex-refund and reversing inventory mark-up {3:P3}.' -f $averageCapital,$bookReturn,$exRefund,$adjusted
