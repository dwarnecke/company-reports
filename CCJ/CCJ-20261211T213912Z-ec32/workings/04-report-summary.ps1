$ErrorActionPreference = 'Stop'

$operatingReturn = 0.0963d
$debtShare = 0.13978362d
$matureCoupon = 0.055d
$parentTax = 0.269d
$outcomes = @(
    @{Name='Contracted Fuel'; Probability=0.35d; PerShare=14.03d},
    @{Name='Funded Fleet'; Probability=0.25d; PerShare=17.90d},
    @{Name='Laser Commercialization'; Probability=0.08d; PerShare=14.97d},
    @{Name='Supply Rebalance'; Probability=0.20d; PerShare=7.88d},
    @{Name='Reload Erosion'; Probability=0.05d; PerShare=11.53d},
    @{Name='Mine Impairment'; Probability=0.05d; PerShare=6.75d},
    @{Name='Parent Restructuring'; Probability=0.02d; PerShare=0.00d}
)
$segments = @(
    @{Name='Uranium'; Sales=2873.950d; PriorSales=2676.620d; EBIT=795.407d},
    @{Name='Fuel Services'; Sales=562.421d; PriorSales=459.152d; EBIT=179.095d},
    @{Name='Westinghouse'; Sales=3457.633d; PriorSales=2892.467d; EBIT=384.326d}
)
$fx=1.4371d

if (100d*0.9d*0.9d -ne 81d) { throw 'Decimal arithmetic check failed.' }
$afterTaxCoupon = $matureCoupon*(1d-$parentTax)
$leveredReturn = ($operatingReturn-$debtShare*$afterTaxCoupon)/(1d-$debtShare)
$marketRate = [math]::Round($leveredReturn*200d)/200d
'Market rate {0:P1}, company-based equity return estimate {1:P4}, before quote.' -f $marketRate,$leveredReturn
$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.PerShare*$outcome.Probability
}
if ($probability -ne 1d) { throw 'Probability check failed.' }
'Weighted value {0:F4} from the seven final outcome values.' -f $weighted
$segmentSales = 0d
foreach ($segment in $segments) { $segmentSales += $segment.Sales }
foreach ($segment in $segments) {
    '{0} | {1:P1} revenue share | {2:P1} growth | {3:N1} USDm EBIT | {4:P1} margin' -f $segment.Name,($segment.Sales/$segmentSales),($segment.Sales/$segment.PriorSales-1d),($segment.EBIT/$fx),($segment.EBIT/$segment.Sales)
}
