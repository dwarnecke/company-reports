$ErrorActionPreference = 'Stop'

# Reviewed outcome table, USD per HONA share.
$reviewed = @(
    @{Name='Gradual Recovery'; Probability=0.60d; FairValue=165.15d}
    @{Name='Fleet Upgrade Adoption'; Probability=0.20d; FairValue=193.87d}
    @{Name='Aftermarket Access Widens'; Probability=0.15d; FairValue=95.18d}
    @{Name='Forced Recapitalization'; Probability=0.05d; FairValue=0.00d}
)
# FY2025 and FY2024 filed segment results, USD millions.
[decimal]$totalRevenue = 17404
$segments = @(
    @{Name='Electronic Solutions'; Sales=6816d; PriorSales=6025d; Profit=1988d}
    @{Name='Engines & Power Systems'; Sales=5411d; PriorSales=4731d; Profit=691d}
    @{Name='Control Systems'; Sales=5177d; PriorSales=4689d; Profit=1523d}
)
[decimal]$grossDebt = 16005
[decimal]$investedCapital = 9533
# The real desired return is a judgment. Inflation is the Federal Reserve's longer-run median.
[decimal]$realRequiredReturn = 0.065
[decimal]$longRunInflation = 0.02
[decimal]$halfPoint = 0.005
# November 30, 2026 completed Nasdaq regular-session close, Google Finance and Investing.com.
[decimal]$regularClose = 164.74
[decimal]$treasuryYield = 0.0493
[decimal]$equityRiskPremium = 0.0441

[decimal]$divisor = 1
for ($period = 1; $period -le 2; $period++) { $divisor *= 1.10d }
if (121d / $divisor -ne 100d) { throw 'Decimal sanity check failed.' }
'Decimal check: 121 discounted two years at 10% equals 100.'

[decimal]$weight = 0
[decimal]$weightedFairValue = 0
foreach ($item in $reviewed) {
    $weight += $item.Probability
    $weightedFairValue += $item.Probability * $item.FairValue
    '{0} | {1:F2} | {2:F2} | report value {3:F0}' -f $item.Name,$item.Probability,$item.FairValue,([decimal]::Round($item.FairValue,0,[MidpointRounding]::AwayFromZero))
}
if ($weight -ne 1d) { throw 'Outcome weights must add to one.' }
'Weighted fair value {0:F5}, report value {1:F0}; completed close {2:F2}, report close {3:F0}.' -f $weightedFairValue,([decimal]::Round($weightedFairValue,0,[MidpointRounding]::AwayFromZero)),$regularClose,([decimal]::Round($regularClose,0,[MidpointRounding]::AwayFromZero))
foreach ($segment in $segments) {
    '{0} | revenue share={1:P6} | growth={2:P6} | segment margin={3:P6}' -f $segment.Name,($segment.Sales/$totalRevenue),($segment.Sales/$segment.PriorSales-1d),($segment.Profit/$segment.Sales)
}
[decimal]$nominalRequiredReturn = (1d + $realRequiredReturn) * (1d + $longRunInflation) - 1d
[decimal]$marketRate = [decimal]::Round($nominalRequiredReturn / $halfPoint, 0, [MidpointRounding]::AwayFromZero) * $halfPoint
'Debt share: {0:P1}; discount rate: {1:P2}; market rate before rounding {2:P2}, after rounding {3:P1}.' -f ($grossDebt/$investedCapital),($treasuryYield+$equityRiskPremium),$nominalRequiredReturn,$marketRate
