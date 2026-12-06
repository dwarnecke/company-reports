$ErrorActionPreference = 'Stop'

# USD millions except share quantities (millions) and TSYS transaction count (billions).
# FIS 2025 10-K, Q3 2026 10-Q, FY24 10-K and issuer carve-out 8-K exhibits.
$openingDebt = [decimal]11290
$closingDebt = [decimal]13082
$openingEquity = [decimal]15700
$closingEquity = [decimal]13902
$openingCash = [decimal]834
$closingCash = [decimal]599
$operatingIncome = [decimal]1741
$assumedOperatingTaxRate = [decimal]0.25
$issuerPurchaseEV = [decimal]13500
$issuerTaxAdjustedCost = [decimal]12000
$issuerFCFYearOneTarget = [decimal]500
$issuerFCF2028Target = [decimal]700
$issuerStandaloneSales2025 = [decimal]2548.388
$issuerStandaloneSales2024 = [decimal]2440.165
$issuerStandaloneCosts2025 = [decimal]2362.451
$issuerStandaloneCFO2025 = [decimal]1117.619
$issuerStandaloneCapex2025 = [decimal]211.791
$issuerAnchorTxnBn = [decimal]40
$buybacksFY23 = [decimal]500
$sharesBoughtFY23 = [decimal]9
$buybacksFY24 = [decimal]4000
$sharesBoughtFY24 = [decimal]54
$buybacksFY25 = [decimal]1300
$sharesBoughtFY25 = [decimal]18
$buybacksQ326 = [decimal]21
$sharesBoughtQ326 = [decimal]0.5
$jackHenryFY21Revenue = [decimal]1758.225
$jackHenryFY26Revenue = [decimal]2544.339

if (([decimal]300 / [decimal]1200) -ne [decimal]0.25) { throw 'Ratio check failed.' }
$averageCapital = ($openingDebt + $openingEquity - $openingCash + $closingDebt + $closingEquity - $closingCash) / [decimal]2
$nopat = $operatingIncome * ([decimal]1 - $assumedOperatingTaxRate)
$issuerCarveoutFCF = $issuerStandaloneCFO2025 - $issuerStandaloneCapex2025
"FY25 average invested capital proxy (USD m): $averageCapital"
"FY25 GAAP NOPAT proxy (USD m): $nopat"
"FY25 reported GAAP operating return proxy (%): $([decimal]::Round(100 * $nopat / $averageCapital,2))"
"TSYS 2025 revenue growth (%): $([decimal]::Round(100 * ($issuerStandaloneSales2025 / $issuerStandaloneSales2024 - 1),2))"
"Jack Henry FY21 to FY26 total revenue growth (%): $([decimal]::Round(100 * ($jackHenryFY26Revenue / $jackHenryFY21Revenue - 1),2))"
"TSYS approximate blended revenue per transaction (cents): $([decimal]::Round($issuerStandaloneSales2025 / ($issuerAnchorTxnBn * 10),2))"
"TSYS approximate blended GAAP cost per transaction (cents): $([decimal]::Round($issuerStandaloneCosts2025 / ($issuerAnchorTxnBn * 10),2))"
"Carve-out operating cash less cash capex (USD m): $issuerCarveoutFCF"
"2026 cash flow target to gross acquisition EV (%): $([decimal]::Round(100 * $issuerFCFYearOneTarget / $issuerPurchaseEV,2))"
"2028 cash flow target to gross acquisition EV (%): $([decimal]::Round(100 * $issuerFCF2028Target / $issuerPurchaseEV,2))"
"2028 cash flow target to tax-adjusted acquisition EV (%): $([decimal]::Round(100 * $issuerFCF2028Target / $issuerTaxAdjustedCost,2))"
"FY23 buyback cost per share estimate (USD): $([decimal]::Round($buybacksFY23 / $sharesBoughtFY23,2))"
"FY24 buyback cost per share estimate (USD): $([decimal]::Round($buybacksFY24 / $sharesBoughtFY24,2))"
"FY25 buyback cost per share estimate (USD): $([decimal]::Round($buybacksFY25 / $sharesBoughtFY25,2))"
"Q3 2026 buyback cost per share estimate (USD): $($buybacksQ326 / $sharesBoughtQ326)"
