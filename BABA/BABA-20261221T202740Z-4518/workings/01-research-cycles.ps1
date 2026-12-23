$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Alibaba audited FY20, FY23 and FY26 filings. Amounts in RMB millions.
$CnyPerUsd = 7.1782 / 1.0707
$Years = @(2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026)
$Revenue = @(376844, 509711, 717289, 853062, 868687, 941168, 996347, 1023670)
$Ebit = @(57084, 91430, 89678, 69638, 100351, 113350, 140905, 50150)
$NetIncome = @(80234, 140350, 143284, 47079, 65573, 71332, 125976, 102127)
$OperatingCashFlow = @(150975, 180607, 231786, 142759, 199752, 182593, 163509, 76213)
$Capex = @(35482, 32550, 41450, 53309, 34330, 32087, 85972, 126063)
$MarchRevenue = @(93498, 114314)
$MarchEbit = @(8765, 7131)
$CustomerManagementRevenue = @(304543, 315038, 290378)
$FilingComparisonRetailGrowth = @(12.5, -0.2, 7.2)
$CurrentEbit = 54074
$CurrentRevenue = 1068695

$fyMargin = for ($i=0; $i -lt $Years.Count; $i++) { $Ebit[$i] / $Revenue[$i] }
$marchPeak = $MarchEbit[0] / $MarchRevenue[0]
$marchTrough = $MarchEbit[1] / $MarchRevenue[1]
$marchAverage = ($marchPeak + $marchTrough) / 2
$fyAverage = ($fyMargin[2..6] | Measure-Object -Average).Average
$phaseAverage = ($fyMargin[6] + $fyMargin[7] + $CurrentEbit/$CurrentRevenue) / 3
$operatingLeverage = $fyMargin[2] - $fyMargin[3]
$cmrChange = $CustomerManagementRevenue[2] / $CustomerManagementRevenue[1] - 1

$history = @(
    '| Fiscal year | Revenue | EBIT | Net income | Operating cash flow | Cash capex | EBIT margin |'
    '|---|---:|---:|---:|---:|---:|---:|'
)
for ($i=0; $i -lt $Years.Count; $i++) {
    $history += '| FY{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:P2} |' -f $Years[$i],($Revenue[$i]/$CnyPerUsd/1000),($Ebit[$i]/$CnyPerUsd/1000),($NetIncome[$i]/$CnyPerUsd/1000),($OperatingCashFlow[$i]/$CnyPerUsd/1000),($Capex[$i]/$CnyPerUsd/1000),$fyMargin[$i]
}
$rows = @(
    '| Downturn | Industry sales and margins, peak to trough | Prices and volumes | Capacity use, inventories and capex | Alibaba operating margin and cycle average | Years to recover |'
    '|---|---|---|---|---|---|'
    ('| 2021 reopening peak to 2022 lockdown trough | China retail growth +{0:N1}% to {1:N1}%, April 2022 sales -11.1% YoY. No comparable industry EBIT series. | 2022 physical online goods sales +6.2% in value. Alibaba customer management fell {2:P1} from FY22 to FY23. Platform price and order units are unreported. | Lockdowns constrained delivery. Group cash capex FY21/FY22/FY23 ${3:N2}bn/${4:N2}bn/${5:N2}bn. No comparable network utilization or inventory series. | FY21 {6:P2} to FY22 {7:P2}, FY21-25 mean {8:P2}. FY22 goodwill charge and FY21 SAMR fine affect comparison. | About one year for aggregate retail. Alibaba exceeded the FY21 reported margin in FY25, three years after the trough. |' -f $FilingComparisonRetailGrowth[0],$FilingComparisonRetailGrowth[1],(-$cmrChange),($Capex[2]/$CnyPerUsd/1000),($Capex[3]/$CnyPerUsd/1000),($Capex[4]/$CnyPerUsd/1000),$fyMargin[2],$fyMargin[3],$fyAverage)
    ('| 2019 pre-COVID peak to early-2020 shutdown | China retail sales -20.5% YoY in January-February 2020 in nominal terms and -23.7% real. Full-year -3.9%. Comparable industry EBIT margins unavailable. | Orders shifted online and in-person volumes fell. Same-quarter Alibaba sales grew {0:P1} despite the operating setback. | Delivery disruptions. Group capex FY19 to FY20 ${1:N2}bn to ${2:N2}bn. Capacity and like-for-like inventory unavailable. | March quarter {3:P2} to {4:P2}, two March observations average {5:P2}. Consolidated full-year margin rose. | Aggregate sales exceeded the 2019 level in 2021. Company quarterly adjusted EBITA in March 2021 exceeded the March 2019 level. |' -f ($MarchRevenue[1]/$MarchRevenue[0]-1),($Capex[0]/$CnyPerUsd/1000),($Capex[1]/$CnyPerUsd/1000),$marchPeak,$marchTrough,$marchAverage)
    ('| FY25 to FY26 spending shock, followed by partial recovery | Platform subsidies and AI buildout coincided with a weak consumer backdrop. It is a separate capital-allocation stress reference. | Quick commerce mix shifted to more subsidized orders, and AI recurring revenue accelerated. Merchant marketing and delivery economics moved in different directions. | Group annual cash capex nearly quadrupled from FY24 to FY26 and rose again on a trailing basis. Accelerator utilization and partner inventories are unreported. | FY25 {0:P2} to FY26 {1:P2}, TTM {2:P2}, FY25/FY26/TTM observation mean {3:P2}. | Still below the FY25 margin at the cutoff. |' -f $fyMargin[6],$fyMargin[7],($CurrentEbit/$CurrentRevenue),$phaseAverage)
    ('| Next downturn (judgment) | Weaker consumption and merchant ad budgets as compute delivery catches up with bookings. Use a 2020-scale broad retail annual drop as a stress yardstick, with offline-to-online substitution. | Use the later lockdown period as the commercial guide for marketplace monetization, with sequential demand and pricing pressure in compute if utilization falls. | Trim promotions, phase delivery and cloud additions, track inventory, usable compute and commitments. Use subsegment turns and utilization when available. | Use about {0:N1} points of peak-to-trough cyclical EBIT margin pressure before recovery, based on FY21-22. Retain the FY26 investment shock as an additional capital-allocation stress, if triggered. | One year for demand to rebound and one to three for normalized operating economics, as a modeling judgment. |' -f (100*$operatingLeverage))
)
$rows + @('', 'Historical financials (USD billions)', '') + $history | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-cycles.md') -Encoding UTF8
$rows
$history
