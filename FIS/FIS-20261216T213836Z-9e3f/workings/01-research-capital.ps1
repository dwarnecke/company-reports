$ErrorActionPreference = 'Stop'

# USD millions, except for per-share price. FIS 2025 10-K equity statement,
# September 2026 10-Q cover, Notes 3, 7, 10 and Part II Item 2.
$historicalRepurchases = @(
    @{ Period = 'FY2024'; Cost = [decimal]4017; Shares = [decimal]54 }
    @{ Period = 'FY2025'; Cost = [decimal]1289; Shares = [decimal]20 }
    @{ Period = 'Q3 2026'; Cost = [decimal]'21.4'; Shares = [decimal]'0.5' }
)
$buybackJulyCost = [decimal]'9.3'
$buybackAugustCost = [decimal]'12.1'
$buybackJulyAverage = [decimal]'42.23'
$buybackAugustAverage = [decimal]'42.89'
$debt = [decimal]20769
$cash = [decimal]740
$unusedRevolving = [decimal]3000
$debtMaturities = @([decimal]38, [decimal]1710, [decimal]4301, [decimal]3457)
$issuerPurchasePrice = [decimal]13500
$issuerRevenue2025 = [decimal]2509
$issuerYtdPretax = [decimal]110
$issuerYtdMonths = [decimal]9
$annualMonths = [decimal]12
$gaapInterestYtd2026 = [decimal]596
$gaapInterestQuarter = [decimal]199
$operatingIncomeYtd2026 = [decimal]1590
$operatingIncomeQuarter = [decimal]660
$issuer2025OperatingCash = [decimal]'1117.619'
$issuer2024OperatingCash = [decimal]'779.894'
$issuer2025Capex = [decimal]'211.791'
$issuer2024Capex = [decimal]'171.556'
$issuer2025DueFromParentRelease = [decimal]'219.103'
$issuer2024DueFromParentRelease = [decimal]'70.449'

if (([decimal]'1.05' * [decimal]'1.05') -ne [decimal]'1.1025') { throw 'Decimal check failed.' }
foreach ($repurchase in $historicalRepurchases) {
    '{0} approx. average dollars per share {1:N2}' -f $repurchase.Period, ($repurchase.Cost / $repurchase.Shares)
}
'Q3 inferred price from rounded monthly cost and averages {0:N2}' -f (($buybackJulyCost + $buybackAugustCost) / ($buybackJulyCost / $buybackJulyAverage + $buybackAugustCost / $buybackAugustAverage))
'Debt net of all cash {0:N0}; reported liquid resources approx. {1:N0}' -f ($debt - $cash), ($cash + $unusedRevolving)
$maturityTotal = [decimal]0
foreach ($maturity in $debtMaturities) { $maturityTotal += $maturity }
'Remaining scheduled 2026 to 2029 principal excluding paper {0:N0}' -f $maturityTotal
'Issuer deal value / FY25 revenue {0:N2}x; annualized observed nine-month accounting pretax return on price {1:P2}' -f ($issuerPurchasePrice / $issuerRevenue2025), ($issuerYtdPretax / $issuerYtdMonths * $annualMonths / $issuerPurchasePrice)
'YTD / Q3 operating income to net interest {0:N2}x / {1:N2}x' -f ($operatingIncomeYtd2026 / $gaapInterestYtd2026), ($operatingIncomeQuarter / $gaapInterestQuarter)
$sellerCash2025 = $issuer2025OperatingCash - $issuer2025Capex - $issuer2025DueFromParentRelease
$sellerCash2024 = $issuer2024OperatingCash - $issuer2024Capex - $issuer2024DueFromParentRelease
'Carve-out 2025 / 2024 cash after capex and excluding parent receivable release {0:N1} / {1:N1}' -f $sellerCash2025, $sellerCash2024
'Simple 2025 / 2024 cash yield on FIS deal price {0:P2} / {1:P2}' -f ($sellerCash2025 / $issuerPurchasePrice), ($sellerCash2024 / $issuerPurchasePrice)
