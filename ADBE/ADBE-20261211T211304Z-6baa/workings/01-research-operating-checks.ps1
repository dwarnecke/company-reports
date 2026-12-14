# Capital and operating checks

$ErrorActionPreference = 'Stop'
# Adobe annual income and balance-sheet sources as in 01-research-financials.ps1.
$rd2023 = [decimal]3473
$rd2024 = [decimal]3944
$rd2025 = [decimal]4294
$rd2026 = [decimal]4829
$bookCapital2025 = [decimal]11238
$bookCapital2026 = [decimal]12306
$normalizedOperatingIncome2026 = [decimal]9681
$incomeTax2026 = [decimal]2100
$pretaxIncome2026 = [decimal]9393
$revenue2026 = [decimal]26642
$subscriptionRevenue2026 = [decimal]25871
$subscriptionCost2026 = [decimal]2440
$subscriptionRevenue2025 = [decimal]22904
$subscriptionCost2025 = [decimal]2027
$capex2026 = [decimal]230
$cashFlow2026 = [decimal]10448
$cashFlow2025 = [decimal]10031
$capex2025 = [decimal]179
$cashRepurchases2026 = [decimal]8845
$cashRepurchases2025 = [decimal]11281
$guidanceLow2027 = [decimal]27900
$guidanceHigh2027 = [decimal]28100
$extraWeek = [decimal]520
$censusPeak2008 = [decimal]36884
$censusTrough2009 = [decimal]34159
$adobePreDownturnRevenue = [decimal]'3579.889'
$adobeDownturnRevenue = [decimal]'2945.853'
$adobePreDownturnEBIT = [decimal]'1028.271'
$adobeDownturnEBIT = [decimal]'690.513'
$aiRevenueThreshold2026 = [decimal]450

$three = [decimal]3
$two = [decimal]2
$rdAsset2025 = $rd2025 + $two * $rd2024 / $three + $rd2023 / $three
$rdAsset2026 = $rd2026 + $two * $rd2025 / $three + $rd2024 / $three
$rdAmortization2026 = ($rd2023 + $rd2024 + $rd2025) / $three
$researchAdjustedEBIT = $normalizedOperatingIncome2026 + $rd2026 - $rdAmortization2026
$researchAdjustedCapital = ($bookCapital2025 + $rdAsset2025 + $bookCapital2026 + $rdAsset2026) / $two
$taxRate = $incomeTax2026 / $pretaxIncome2026
'R&D sensitivity: assets {0:F1}/{1:F1}, amortization {2:F1}, adjusted EBIT {3:F1}, average capital {4:F1}, pretax rate {5:P2}, adjusted return {6:P2}' -f $rdAsset2025, $rdAsset2026, $rdAmortization2026, $researchAdjustedEBIT, $researchAdjustedCapital, $taxRate, ($researchAdjustedEBIT * (1 - $taxRate) / $researchAdjustedCapital)
'Subscription mix {0:P2}; cost per $100 FY25/FY26 {1:F2}/{2:F2}; PPE % {3:P2}' -f ($subscriptionRevenue2026 / $revenue2026), (100 * $subscriptionCost2025 / $subscriptionRevenue2025), (100 * $subscriptionCost2026 / $subscriptionRevenue2026), ($capex2026 / $revenue2026)
'Operating cash less PPE FY25/FY26: {0}/{1} before SBC; repurchases / that cash FY25/FY26 {2:P2}/{3:P2}' -f ($cashFlow2025 - $capex2025), ($cashFlow2026 - $capex2026), ($cashRepurchases2025 / ($cashFlow2025 - $capex2025)), ($cashRepurchases2026 / ($cashFlow2026 - $capex2026))
'Guide midpoint normalized YoY {0:P2}; minimum AI-first mix {1:P2}' -f ((($guidanceLow2027 + $guidanceHigh2027) / $two - $extraWeek) / $revenue2026 - 1), ($aiRevenueThreshold2026 / $revenue2026)
'2008-09 broad industry peak to trough {0:P2}; historical Adobe FY08 to FY09 revenue {1:P2}; Adobe operating margins {2:P2} to {3:P2}' -f ($censusTrough2009 / $censusPeak2008 - 1), ($adobeDownturnRevenue / $adobePreDownturnRevenue - 1), ($adobePreDownturnEBIT / $adobePreDownturnRevenue), ($adobeDownturnEBIT / $adobeDownturnRevenue)
