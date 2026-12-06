$marketClosingsPeriod10 = [decimal]5000000
$normalMarketPeakClosings = [decimal]5600000
$normalHomePricePriorPeak = [decimal]420000
$volumeShock = [decimal]0.41
$priceShock = [decimal]0.21
# Principal proceeds per home are a blended proxy including small attached fees in A and B.
$sizes = @(
    @{ Id='A'; Principal5=30000; Principal10=65000; Fee5=0; Fee10=0; Price5=330000; Price10=460000; NetFee5=0; NetFee10=0; Core='Principal' }
    @{ Id='B'; Principal5=11000; Principal10=20000; Fee5=0; Fee10=0; Price5=330000; Price10=460000; NetFee5=0; NetFee10=0; Core='Principal' }
    @{ Id='C'; Principal5=0; Principal10=0; Fee5=15000; Fee10=35000; Price5=0; Price10=0; NetFee5=4000; NetFee10=5000; Core='Fee' }
    @{ Id='D'; Principal5=100; Principal10=150; Fee5=20000; Fee10=45000; Price5=330000; Price10=460000; NetFee5=4500; NetFee10=5000; Core='Fee' }
)
$probabilities = [decimal]0.15, [decimal]0.30, [decimal]0.35, [decimal]0.10, [decimal]0.10

$probabilityTotal = [decimal]0
foreach ($probability in $probabilities) { $probabilityTotal += $probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to exactly one.' }
foreach ($size in $sizes) {
    $revenue5 = [decimal]$size.Principal5 * $size.Price5 + [decimal]$size.Fee5 * $size.NetFee5
    $revenue10 = [decimal]$size.Principal10 * $size.Price10 + [decimal]$size.Fee10 * $size.NetFee10
    $coreClosings = if ($size.Core -eq 'Principal') { $size.Principal10 } else { $size.Fee10 }
    $share = [decimal]100 * [decimal]$coreClosings / $marketClosingsPeriod10
    '{0}: P5 ${1:N0} million, P10 ${2:N0} million, P10 core share {3:N2}%' -f $size.Id, ($revenue5 / [decimal]1000000), ($revenue10 / [decimal]1000000), $share
}
'Illustrative P5 housing trough: {0:N0} national sales and ${1:N0} price' -f ($normalMarketPeakClosings * ([decimal]1 - $volumeShock)), ($normalHomePricePriorPeak * ([decimal]1 - $priceShock))
'Probability total: {0:N2}' -f $probabilityTotal
