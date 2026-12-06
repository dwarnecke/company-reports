$ErrorActionPreference = 'Stop'

# All dollar input arrays are in USD trillions. Sales and mix inputs are midpoint judgments.
$anchorRevenue = [decimal]0.797455
$globalRetail2028 = [decimal]28.7
$nominalRetailGrowth = [decimal]0.035
$periodsFromRetailAnchor = 8
$probabilities = [decimal[]]@(0.50, 0.20, 0.15, 0.09, 0.05, 0.01)
$outcomes = @(
    @{ Id = 'A'; Retail5 = [decimal]0.94; Aws5 = [decimal]0.45; OwnRetail10 = [decimal]0.53; SellerFees10 = [decimal]0.38; OtherRetail10 = [decimal]0.37; Aws10 = [decimal]0.72; SellerYield = [decimal]0.27; MerchantCloud = [decimal]3.0; InHouse = [decimal]1.2 },
    @{ Id = 'B'; Retail5 = [decimal]0.99; Aws5 = [decimal]0.70; OwnRetail10 = [decimal]0.57; SellerFees10 = [decimal]0.44; OtherRetail10 = [decimal]0.41; Aws10 = [decimal]1.55; SellerYield = [decimal]0.27; MerchantCloud = [decimal]4.8; InHouse = [decimal]1.7 },
    @{ Id = 'C'; Retail5 = [decimal]0.93; Aws5 = [decimal]0.30; OwnRetail10 = [decimal]0.52; SellerFees10 = [decimal]0.37; OtherRetail10 = [decimal]0.36; Aws10 = [decimal]0.43; SellerYield = [decimal]0.27; MerchantCloud = [decimal]3.0; InHouse = [decimal]1.5 },
    @{ Id = 'D'; Retail5 = [decimal]0.76; Aws5 = [decimal]0.44; OwnRetail10 = [decimal]0.43; SellerFees10 = [decimal]0.24; OtherRetail10 = [decimal]0.24; Aws10 = [decimal]0.70; SellerYield = [decimal]0.22; MerchantCloud = [decimal]3.0; InHouse = [decimal]1.2 },
    @{ Id = 'E'; Retail5 = [decimal]0.86; Aws5 = [decimal]0.43; OwnRetail10 = [decimal]0.46; SellerFees10 = [decimal]0.29; OtherRetail10 = [decimal]0.30; Aws10 = [decimal]0.68; SellerYield = [decimal]0.25; MerchantCloud = [decimal]3.0; InHouse = [decimal]1.2 }
)

if (([decimal]100 * [decimal]1.1 * [decimal]1.1) -ne [decimal]121) { throw 'Decimal check failed.' }
$probabilityTotal = [decimal]0
foreach ($probability in $probabilities) { $probabilityTotal += $probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
'Decimal check passed. Probability sum: {0:0.00}' -f $probabilityTotal
$globalRetail2036 = $globalRetail2028
for ($year = 0; $year -lt $periodsFromRetailAnchor; $year++) {
    $globalRetail2036 *= ([decimal]1 + $nominalRetailGrowth)
}
'Global online and offline retail 2036: {0:0.00}' -f $globalRetail2036
'September 2026 trailing revenue: {0:0.000000}' -f $anchorRevenue
'| ID | P5 sales | P10 sales | P10 retail sales | P10 AWS sales | P10 Amazon merchandise value | Global retail share | Cloud and in-house market | AWS share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $outcomes) {
    $retail10 = $row.OwnRetail10 + $row.SellerFees10 + $row.OtherRetail10
    $merchandise = $row.OwnRetail10 + ($row.SellerFees10 / $row.SellerYield)
    $computeMarket = $row.MerchantCloud + $row.InHouse
    $p5 = $row.Retail5 + $row.Aws5
    $p10 = $retail10 + $row.Aws10
    '| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:P1} | {7:0.00} | {8:P1} |' -f $row.Id, $p5, $p10, $retail10, $row.Aws10, $merchandise, ($merchandise / $globalRetail2036), $computeMarket, ($row.Aws10 / $computeMarket)
}
