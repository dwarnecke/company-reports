$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$book = @($data.March25, $data.March26, $data.September)
$periods = @('March 2025', 'March 2026', 'September 2026')
$ebit = @(140905,50150,54074)
$taxPretax = @(155455,129387,122878)
$taxExpense = @(35445,30045,49924)
$cashTax = @(33409,34013,26021)
$ic = for ($i=0;$i -lt $book.Count;$i++) {
    $b = $book[$i]
    ([decimal]$b.TotalEquity+$b.Mezzanine+$b.Debt-$b.Cash-$b.Short-$b.Investments-$b.Associates) / $fx / 1000 + [decimal]$policy.MinCash
}
for ($i=0;$i -lt $book.Count;$i++) {
    $nopat = [decimal]$ebit[$i] / $fx / 1000 * (1-[decimal]$policy.Tax)
    '{0} | IC {1:F2} | EBIT {2:F2} | NOPAT {3:F2} | end-IC ROIC {4:P2} | filed effective tax {5:P1} | cash/current tax {6:F2}' -f $periods[$i],$ic[$i],([decimal]$ebit[$i]/$fx/1000),$nopat,($nopat/$ic[$i]),([decimal]$taxExpense[$i]/$taxPretax[$i]),([decimal]$cashTax[$i]/$fx/1000)
}
'FY26 average opening/closing IC ROIC: {0:P2}' -f ([decimal]$ebit[1]/$fx/1000*(1-[decimal]$policy.Tax) / (($ic[1]+$ic[0])/2))
