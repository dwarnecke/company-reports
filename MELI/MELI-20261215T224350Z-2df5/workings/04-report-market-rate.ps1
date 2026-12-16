$ErrorActionPreference = 'Stop'

$issuerDollarNoteCoupon = .0585D
$equitySpread = .045D
$roundingStep = .005D
$calculationCheck = 121D / (1.10D * 1.10D)
if ($calculationCheck -ne 100D) { throw 'Decimal calculation check failed' }

$marketRate = [math]::Round(($issuerDollarNoteCoupon + $equitySpread) / $roundingStep, 0, [MidpointRounding]::AwayFromZero) * $roundingStep
'Market rate: {0:P1}. Issuer note coupon: {1:P2}. Equity spread judgment: {2:P1}.' -f $marketRate, $issuerDollarNoteCoupon, $equitySpread
'The spread reflects common equity financing ongoing fulfillment and loan investment before residual cash distributions, and bearing ordinary dollar cash-flow volatility.'
