# OPEN research-stage baseline calculations
# Dollar inputs are USD millions except per-home figures and share prices.

$fy = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]8021; GrossProfit = [decimal]730; OperatingIncome = [decimal]-568; NetIncome = [decimal]-662; DA = [decimal]47; Capex = [decimal]33; WCInvestment = [decimal]5711; SBC = [decimal]536; HomesSold = [decimal]21725; ContributionProfit = [decimal]525; EndingInventory = [decimal]6096 },
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]15567; GrossProfit = [decimal]667; OperatingIncome = [decimal]-931; NetIncome = [decimal]-1353; DA = [decimal]83; Capex = [decimal]37; WCInvestment = [decimal]-964; SBC = [decimal]171; HomesSold = [decimal]39183; ContributionProfit = [decimal]525; EndingInventory = [decimal]4460 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]6946; GrossProfit = [decimal]487; OperatingIncome = [decimal]-386; NetIncome = [decimal]-275; DA = [decimal]65; Capex = [decimal]37; WCInvestment = [decimal]-2567; SBC = [decimal]126; HomesSold = [decimal]18567; ContributionProfit = [decimal]-258; EndingInventory = [decimal]1775 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]5153; GrossProfit = [decimal]433; OperatingIncome = [decimal]-320; NetIncome = [decimal]-392; DA = [decimal]48; Capex = [decimal]25; WCInvestment = [decimal]423; SBC = [decimal]114; HomesSold = [decimal]12748; ContributionProfit = [decimal]242; EndingInventory = [decimal]2159 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]4371; GrossProfit = [decimal]350; OperatingIncome = [decimal]-287; NetIncome = [decimal]-1300; DA = [decimal]44; Capex = [decimal]12; WCInvestment = [decimal]-1156; SBC = [decimal]159; HomesSold = [decimal]11790; ContributionProfit = [decimal]150; EndingInventory = [decimal]925 }
)

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round(($Numerator / $Denominator) * [decimal]100, 2)
}

Write-Output "Known decimal test: 2 + 3 = $([decimal]2 + [decimal]3)"
Write-Output "FIVE-YEAR RATIOS"
foreach ($row in $fy) {
    $contributionMargin = if ($null -eq $row.ContributionProfit) { "n/a" } else { "$(Pct $row.ContributionProfit $row.Revenue)%" }
    Write-Output ("{0}: gross {1}%; operating {2}%; net {3}%; D&A/revenue {4}%; capex/revenue {5}%; WC investment/revenue {6}%; SBC/revenue {7}%; contribution margin {8}" -f `
        $row.Year, (Pct $row.GrossProfit $row.Revenue), (Pct $row.OperatingIncome $row.Revenue), (Pct $row.NetIncome $row.Revenue), `
        (Pct $row.DA $row.Revenue), (Pct $row.Capex $row.Revenue), (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue), $contributionMargin)
}

$annual = [ordered]@{ Revenue = [decimal]4371; NetIncome = [decimal]-1300; DA = [decimal]44; Capex = [decimal]12; WCInvestment = [decimal]-1156; SBC = [decimal]159 }
$currentYTD = [ordered]@{ Revenue = [decimal]2625; NetIncome = [decimal]-553; DA = [decimal]24; Capex = [decimal]13; WCInvestment = [decimal]1696; SBC = [decimal]347 }
$priorYTD = [ordered]@{ Revenue = [decimal]3635; NetIncome = [decimal]-204; DA = [decimal]33; Capex = [decimal]9; WCInvestment = [decimal]-1046; SBC = [decimal]54 }

Write-Output "TTM BRIDGE: FY2025 + 9M2026 - 9M2025"
foreach ($line in $annual.Keys) {
    $ttm = $annual[$line] + $currentYTD[$line] - $priorYTD[$line]
    Write-Output ("{0}: {1} + {2} - ({3}) = {4}" -f $line, $annual[$line], $currentYTD[$line], $priorYTD[$line], $ttm)
}

$ttmRevenue = $annual.Revenue + $currentYTD.Revenue - $priorYTD.Revenue
$ttmSBC = $annual.SBC + $currentYTD.SBC - $priorYTD.SBC
Write-Output ("TTM SBC/revenue: {0}%" -f (Pct $ttmSBC $ttmRevenue))

Write-Output "WORKING-CAPITAL SIGN CHECK"
$fy2025WCSource = [decimal]2 + [decimal]1172 - [decimal]9 - [decimal]7 - [decimal]2
$ytd2026WCSource = [decimal]-10 - [decimal]1703 + [decimal]38 - [decimal]26 + [decimal]5
$ytd2025WCSource = [decimal]-3 + [decimal]1054 - [decimal]15 + [decimal]4 + [decimal]6
Write-Output "FY2025 cash-flow source: 2 + 1172 - 9 - 7 - 2 = $fy2025WCSource; investment = $(-$fy2025WCSource)"
Write-Output "9M2026 cash-flow source: -10 - 1703 + 38 - 26 + 5 = $ytd2026WCSource; investment = $(-$ytd2026WCSource)"
Write-Output "9M2025 cash-flow source: -3 + 1054 - 15 + 4 + 6 = $ytd2025WCSource; investment = $(-$ytd2025WCSource)"

Write-Output "ONE-OFF TTM BRIDGE"
$ttmDebtExtinguishmentLoss = [decimal]924 + [decimal]1 - [decimal]-9
$ttmRestructuring = [decimal]10 + [decimal]3 - [decimal]10
$ttmCeoMakeWhole = [decimal]5 + [decimal]9 - [decimal]0
$ttmInventoryValuationAdjustments = [decimal]57 + [decimal]76 - [decimal]48
$ttmMarketConditionSBC = [decimal]103 + [decimal]301 - [decimal]14
Write-Output "Debt-extinguishment loss: 924 + 1 - (-9 gain) = $ttmDebtExtinguishmentLoss"
Write-Output "Restructuring: 10 + 3 - 10 = $ttmRestructuring"
Write-Output "CEO make-whole: 5 + 9 - 0 = $ttmCeoMakeWhole"
Write-Output "Inventory valuation adjustments (recurring operating charge): 57 + 76 - 48 = $ttmInventoryValuationAdjustments"
Write-Output "Market-condition SBC inside total SBC: 103 + 301 - 14 = $ttmMarketConditionSBC (not an owner-cash add-back)"

Write-Output "UNIT ECONOMICS"
$q3Revenue = [decimal]1022
$q3Contribution = [decimal]34
$q3HomesSold = [decimal]2728
$q3Inventory = [decimal]2568
Write-Output ("Q3 2026 revenue/home: `$ {0:N0}" -f (($q3Revenue * [decimal]1000000) / $q3HomesSold))
Write-Output ("Q3 2026 contribution/home: `$ {0:N0}" -f (($q3Contribution * [decimal]1000000) / $q3HomesSold))
Write-Output ("Q3 2026 inventory/book home: `$ {0:N0}" -f (($q3Inventory * [decimal]1000000) / [decimal]7596))
$q3PropertyFinance = [decimal]34
Write-Output "Q3 2026 contribution less property-financing expense: $q3Contribution - $q3PropertyFinance = $($q3Contribution - $q3PropertyFinance)"

foreach ($year in 2023, 2024, 2025) {
    $row = $fy | Where-Object { $_.Year -eq $year }
    $prior = $fy | Where-Object { $_.Year -eq ($year - 1) }
    $averageInventory = ($row.EndingInventory + $prior.EndingInventory) / [decimal]2
    Write-Output ("{0}: revenue/home `$ {1:N0}; contribution/home `$ {2:N0}; contribution/average inventory {3}%" -f `
        $year, (($row.Revenue * [decimal]1000000) / $row.HomesSold), (($row.ContributionProfit * [decimal]1000000) / $row.HomesSold), (Pct $row.ContributionProfit $averageInventory))
}

Write-Output "BALANCE SHEET AND SHARE BASIS"
$cash = [decimal]910
$minimumOperatingCash = [decimal]600
$restrictedCash = [decimal]98
$mainstayInvestment = [decimal]48
$excessCash = $cash - $minimumOperatingCash
$assetBackedCarrying = [decimal]2364
$convertibleCarrying = [decimal]698
$totalDebtCarrying = $assetBackedCarrying + $convertibleCarrying
$inventory = [decimal]2568
Write-Output "Unrestricted cash $cash less minimum operating cash judgment $minimumOperatingCash = excess cash $excessCash; restricted cash $restrictedCash excluded"
Write-Output "Mainstay equity-method investment separately identified: $mainstayInvestment"
Write-Output "Debt carrying amount: $assetBackedCarrying + $convertibleCarrying = $totalDebtCarrying"
Write-Output ("Asset-backed debt/inventory: {0}%" -f (Pct $assetBackedCarrying $inventory))

$coverShares = [decimal]930.238919
$ordinaryRSUs = [decimal]27.591
$options = [decimal]2.823
$espp = [decimal]1.124
$postQuarterDirectorRSUs = [decimal]0.057834
$conservativeDilutedShares = $coverShares + $ordinaryRSUs + $options + $espp + $postQuarterDirectorRSUs
Write-Output "Conservative diluted shares (millions): $coverShares + $ordinaryRSUs + $options + $espp + $postQuarterDirectorRSUs = $conservativeDilutedShares"
Write-Output "This basis excludes market-condition RSUs until hurdles are met, excludes warrants until exercise, and excludes convertible-note shares because debt is counted separately. It may modestly double-count RSUs that vested between September 30 and October 29."

Write-Output "GUIDANCE DERIVATION"
$q4_2025Revenue = [decimal]736
$q4_2026GrowthFloor = [decimal]0.40
$q4_2026RevenueFloor = $q4_2025Revenue * ([decimal]1 + $q4_2026GrowthFloor)
Write-Output "Q4 2026 revenue floor from at least 40% growth: $q4_2025Revenue * 1.40 = $q4_2026RevenueFloor"
