$ErrorActionPreference = 'Stop'

# USD billions, QXO FY25 10-K / Sep26 10-Q and July 2026 investor Q&A.
$qxoBookCapital2025 = [decimal]15.887 - [decimal]2.362 - [decimal]0.004 + [decimal]0.300 -
    [decimal]0.819 - [decimal]0.547 - [decimal]0.670 - [decimal]0.847 - [decimal]0.025
$qxoBookCapital2026 = [decimal]27.669
$qxoLtmEBIT = [decimal]-0.3612
$normalTax = [decimal]0.25
$combinedEBITDA = [decimal]2.1296
$combinedDA = [decimal]0.2109
$economicSBC = [decimal]0.180

# IBP FY25 10-K consolidated statements. Finance leases included, operating leases excluded.
$ibpCapital2024 = [decimal]0.7053 + [decimal]0.0324 + [decimal]0.8424 +
    [decimal]0.0028 + [decimal]0.0054 - [decimal]0.3276
$ibpCapital2025 = [decimal]0.7099 + [decimal]0.0366 + [decimal]0.8500 +
    [decimal]0.0027 + [decimal]0.0040 - [decimal]0.3219
$ibpEbit = [decimal]0.3864

# Bridge from QXO Q3 and estimated post-quarter cash movements.
$sepCash = [decimal]0.528
$operatingCashEBITDA = [decimal]0.325
$seasonalWCRelease = [decimal]0.160
$cashInterest = [decimal]0.113
$preferredDividends = [decimal]0.066
$cashCapex = [decimal]0.042
$cashTaxes = [decimal]0.016
$minimumOpCash = [decimal]0.300
$preDateInterestAndTaxPayable = [decimal]0.120
$cashAtValuation = $sepCash + $operatingCashEBITDA + $seasonalWCRelease -
    $cashInterest - $preferredDividends - $cashCapex - $cashTaxes

# Transaction and fiscal-period sales in USD billions.
$purchases = @(
    @{Name='GMS'; Cost=[decimal]5.5; Sales=[decimal]5.513738}
    @{Name='Progressive'; Cost=[decimal]0.8182; Sales=[decimal]0.438}
    @{Name='SPI'; Cost=[decimal]1; Sales=[decimal]0.7}
    @{Name='TopBuild full FY25 deal cohort'; Cost=[decimal]1.932229; Sales=[decimal]1.2046}
)
$qxoAvgCapital = ($qxoBookCapital2025+$qxoBookCapital2026)/2
$ibpAvgCapital = ($ibpCapital2024+$ibpCapital2025)/2
'QXO reported LTM ROIC proxy {0:P2}; full-perimeter entry proxy {1:P2}' -f
    ($qxoLtmEBIT*(1-$normalTax)/$qxoAvgCapital),
    (($combinedEBITDA-$combinedDA-$economicSBC)*(1-$normalTax)/$qxoBookCapital2026)
'IBP FY25 benchmark ROIC {0:P2}' -f ($ibpEbit*(1-$normalTax)/$ibpAvgCapital)
'Cash at valuation {0:N3}; excess {1:N3}' -f
    $cashAtValuation,($cashAtValuation-$minimumOpCash-$preDateInterestAndTaxPayable)
foreach ($purchase in $purchases) {
    '{0} price/sales {1:N2}x' -f $purchase.Name,($purchase.Cost/$purchase.Sales)
}
