$ErrorActionPreference = 'Stop'

# Rocket Lab Corporation (RKLB) research-stage baseline.
# Units are USD thousands except shares (millions), per-launch amounts (USD millions), and ratios.

# Calculation-engine check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$years = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]62237;  GrossProfit=[decimal]-1893; NetIncome=[decimal]-117320; DA=[decimal]10851; Capex=[decimal]25699;  SBC=[decimal]32557 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]210996; GrossProfit=[decimal]18990; NetIncome=[decimal]-135944; DA=[decimal]29947; Capex=[decimal]42412;  SBC=[decimal]55649 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]244592; GrossProfit=[decimal]51409; NetIncome=[decimal]-182571; DA=[decimal]29744; Capex=[decimal]54707;  SBC=[decimal]53461 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]436214; GrossProfit=[decimal]116149;NetIncome=[decimal]-190175; DA=[decimal]33655; Capex=[decimal]67093;  SBC=[decimal]56816 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]601799; GrossProfit=[decimal]207181;NetIncome=[decimal]-198209; DA=[decimal]43935; Capex=[decimal]156285; SBC=[decimal]71099 }
)

# Cash-flow-statement effects of operating current assets and liabilities.
# Positive entries supplied cash; negative entries consumed cash. The analysis defines
# working-capital investment as the negative of their sum. It excludes lease balances,
# income taxes, and noncurrent assets/liabilities.
$wcCashEffects = @{
    2021 = @([decimal]-7789, [decimal]1816, [decimal]-12072, [decimal]-10504, [decimal]-4517, [decimal]3074, [decimal]-326, [decimal]28057, [decimal]838)
    2022 = @([decimal]-9430, [decimal]-7545, [decimal]-25964, [decimal]-15059, [decimal]-2129, [decimal]-3518, [decimal]2108, [decimal]22661, [decimal]1280)
    2023 = @([decimal]1452, [decimal]-3501, [decimal]-15562, [decimal]-14586, [decimal]15585, [decimal]-3275, [decimal]5484, [decimal]30992, [decimal]-7563)
    2024 = @([decimal]-1428, [decimal]-50161, [decimal]-12398, [decimal]7591, [decimal]24800, [decimal]9086, [decimal]5304, [decimal]76865, [decimal]3249)
    2025 = @([decimal]667, [decimal]2296, [decimal]-39885, [decimal]-15460, [decimal]10220, [decimal]-1931, [decimal]1523, [decimal]-21606, [decimal]849)
    '9M25' = @([decimal]-19442, [decimal]12608, [decimal]-25567, [decimal]-17455, [decimal]-1634, [decimal]2671, [decimal]43417, [decimal]-9187, [decimal]-1358)
    '9M26' = @([decimal]-68468, [decimal]-60769, [decimal]-83731, [decimal]-20501, [decimal]6892, [decimal]-280, [decimal]11875, [decimal]144485, [decimal]9859)
}

function Get-Sum([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

$wcInvestment = @{}
foreach ($key in $wcCashEffects.Keys) {
    $wcInvestment[$key] = -1 * (Get-Sum $wcCashEffects[$key])
}

$fy25 = [ordered]@{
    Revenue=[decimal]601799
    NetIncome=[decimal]-198209
    DA=[decimal]43935
    Capex=[decimal]156285
    WCInvestment=[decimal]$wcInvestment[2025]
    SBC=[decimal]71099
}
$m9_26 = [ordered]@{
    Revenue=[decimal]702248
    NetIncome=[decimal]-173957
    DA=[decimal]57651
    Capex=[decimal]84185
    WCInvestment=[decimal]$wcInvestment['9M26']
    SBC=[decimal]66001
}
$m9_25 = [ordered]@{
    Revenue=[decimal]422147
    NetIncome=[decimal]-145287
    DA=[decimal]29191
    Capex=[decimal]106631
    WCInvestment=[decimal]$wcInvestment['9M25']
    SBC=[decimal]52894
}

$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) { $ttm[$line] = $fy25[$line] + $m9_26[$line] - $m9_25[$line] }

$segmentHistory = @(
    [pscustomobject]@{Period='2021'; Segment='Launch Services'; Revenue=[decimal]38971;  GrossProfit=[decimal]-14856},
    [pscustomobject]@{Period='2021'; Segment='Space Systems';   Revenue=[decimal]23266;  GrossProfit=[decimal]12963},
    [pscustomobject]@{Period='2022'; Segment='Launch Services'; Revenue=[decimal]60686;  GrossProfit=[decimal]-6954},
    [pscustomobject]@{Period='2022'; Segment='Space Systems';   Revenue=[decimal]150310; GrossProfit=[decimal]25944},
    [pscustomobject]@{Period='2023'; Segment='Launch Services'; Revenue=[decimal]71894;  GrossProfit=[decimal]8067},
    [pscustomobject]@{Period='2023'; Segment='Space Systems';   Revenue=[decimal]172698; GrossProfit=[decimal]43342},
    [pscustomobject]@{Period='2024'; Segment='Launch Services'; Revenue=[decimal]125376; GrossProfit=[decimal]34590},
    [pscustomobject]@{Period='2024'; Segment='Space Systems';   Revenue=[decimal]310838; GrossProfit=[decimal]81559},
    [pscustomobject]@{Period='2025'; Segment='Launch Services'; Revenue=[decimal]199042; GrossProfit=[decimal]81270},
    [pscustomobject]@{Period='2025'; Segment='Space Systems';   Revenue=[decimal]402757; GrossProfit=[decimal]125911},
    [pscustomobject]@{Period='9M25'; Segment='Launch Services'; Revenue=[decimal]123159; GrossProfit=[decimal]45195},
    [pscustomobject]@{Period='9M25'; Segment='Space Systems';   Revenue=[decimal]298988; GrossProfit=[decimal]93754},
    [pscustomobject]@{Period='9M26'; Segment='Launch Services'; Revenue=[decimal]161323; GrossProfit=[decimal]66082},
    [pscustomobject]@{Period='9M26'; Segment='Space Systems';   Revenue=[decimal]540925; GrossProfit=[decimal]185058}
)

# Liquidity and share bridge at September 30 / November 4, 2026.
$cash = [decimal]4447665
$currentMarketable = [decimal]160290
$noncurrentMarketable = [decimal]95894
$liquidAssets = $cash + $currentMarketable + $noncurrentMarketable
$liquidAssetsDec2024 = [decimal]271042 + [decimal]147948 + [decimal]60686
$liquidAssetsDec2025 = [decimal]828660 + [decimal]187917 + [decimal]82247
$minimumIridiumCashReserve = [decimal]3000000 # disclosed as "more than $3.0 billion": this is a lower bound
$minimumOperatingLiquidity = [decimal]500000 # research-stage judgment, not a sourced company minimum
$maximumFreeExcess = $liquidAssets - $minimumIridiumCashReserve - $minimumOperatingLiquidity

$coverCommon = [decimal]632.020915
$pledgedForwardShares = [decimal]7.451200
$preferredAsConverted = [decimal]40.951250
$optionsAndRSUs = [decimal]11.169834
$convertibleShares = [decimal]0.255585
$economicBasic = $coverCommon + $pledgedForwardShares + $preferredAsConverted
$fullyDilutedUpperBound = $economicBasic + $optionsAndRSUs + $convertibleShares
$iridiumStockConsiderationLow = [decimal]25.429505
$iridiumStockConsiderationHigh = [decimal]42.382509
$conditionalDilutedLow = $fullyDilutedUpperBound + $iridiumStockConsiderationLow
$conditionalDilutedHigh = $fullyDilutedUpperBound + $iridiumStockConsiderationHigh

# FY2025 FAA-licensed commercial launch counts (FAA Aerospace Forecast FY2026-2046).
# These are a count share of FAA-licensed launches, not a global revenue share.
$faaLaunches = [decimal]195
$faaCounts = [ordered]@{
    SpaceX=[decimal]161
    RocketLab=[decimal]15
    BlueOrigin=[decimal]10
    ULA=[decimal]4
    Stratolaunch=[decimal]4
    Firefly=[decimal]1
}

# One-off TTM net-income effects. Positive numbers increase reported net income;
# negative numbers reduce it. These are mechanically bridged from the filed periods.
$oneOffs = @(
    [pscustomobject]@{Line='Debt extinguishment / terminated Iridium bridge'; FY25=[decimal]-5926; M9_26=[decimal]-27259; M9_25=[decimal]0},
    [pscustomobject]@{Line='Contingent-consideration fair-value change'; FY25=[decimal]10624; M9_26=[decimal]2058; M9_25=[decimal]0},
    [pscustomobject]@{Line='Gain (loss) on asset disposals'; FY25=[decimal]-2613; M9_26=[decimal]369; M9_25=[decimal]-2356},
    [pscustomobject]@{Line='Loss on equity securities'; FY25=[decimal]0; M9_26=[decimal]-882; M9_25=[decimal]0},
    [pscustomobject]@{Line='Lower-of-cost-or-market inventory adjustment'; FY25=[decimal]0; M9_26=[decimal]-7462; M9_25=[decimal]0},
    [pscustomobject]@{Line='Acquisition inventory step-up amortization'; FY25=[decimal]0; M9_26=[decimal]-399; M9_25=[decimal]0},
    [pscustomobject]@{Line='One-time CEO RSU cancellation expense'; FY25=[decimal]0; M9_26=[decimal]-11180; M9_25=[decimal]0},
    [pscustomobject]@{Line='Iridium credit-amendment transaction costs'; FY25=[decimal]0; M9_26=[decimal]-9403; M9_25=[decimal]0}
)

Write-Output "Decimal arithmetic check: 2 + 3 = $known"
Write-Output ""
Write-Output "TTM bridge (USD thousands; TTM = FY2025 + 9M26 - 9M25)"
foreach ($line in $fy25.Keys) {
    Write-Output ("{0,-14} FY25={1,10:N0} 9M26={2,10:N0} 9M25={3,10:N0} TTM={4,10:N0}" -f $line,$fy25[$line],$m9_26[$line],$m9_25[$line],$ttm[$line])
}

Write-Output ""
Write-Output "Identified TTM one-off effects on reported net income (USD thousands; positive = income)"
foreach ($row in $oneOffs) {
    $rowTtm = $row.FY25 + $row.M9_26 - $row.M9_25
    Write-Output ("{0,-53} FY25={1,8:N0} 9M26={2,8:N0} 9M25={3,8:N0} TTM={4,8:N0}" -f $row.Line,$row.FY25,$row.M9_26,$row.M9_25,$rowTtm)
}

Write-Output ""
Write-Output "Five-year company ratios"
foreach ($row in $years) {
    $wc = [decimal]$wcInvestment[$row.Year]
    Write-Output ("{0}: gross margin={1,7:P2}; net margin={2,8:P2}; capex/revenue={3,7:P2}; D&A/revenue={4,7:P2}; WC investment/revenue={5,8:P2}; SBC/revenue={6,7:P2}; WC investment={7,9:N0}" -f `
        $row.Year, ($row.GrossProfit/$row.Revenue), ($row.NetIncome/$row.Revenue), ($row.Capex/$row.Revenue), ($row.DA/$row.Revenue), ($wc/$row.Revenue), ($row.SBC/$row.Revenue), $wc)
}

Write-Output ""
Write-Output "Segment gross margins (management does not allocate operating expenses by segment)"
foreach ($row in $segmentHistory) {
    Write-Output ("{0,-4} {1,-15}: revenue={2,8:N0}; gross profit={3,8:N0}; gross margin={4,7:P2}" -f $row.Period,$row.Segment,$row.Revenue,$row.GrossProfit,($row.GrossProfit/$row.Revenue))
}

$launchGrossPerLaunch26 = [decimal]66082 / [decimal]18 / [decimal]1000
$launchGrossPerLaunch25 = [decimal]45195 / [decimal]14 / [decimal]1000
$companyMetricLaunchContribution26 = [decimal]8.7 - [decimal]4.9
$companyMetricLaunchContribution25 = [decimal]8.2 - [decimal]5.5
Write-Output ""
Write-Output ("9M26 recognized Launch segment gross profit per launch (derived) = USD {0:N3}m; 9M25 = USD {1:N3}m" -f $launchGrossPerLaunch26,$launchGrossPerLaunch25)
Write-Output ("Company-metric spread per launch: 9M26 USD {0:N1}m ({1:P2}); 9M25 USD {2:N1}m ({3:P2})" -f $companyMetricLaunchContribution26,($companyMetricLaunchContribution26/[decimal]8.7),$companyMetricLaunchContribution25,($companyMetricLaunchContribution25/[decimal]8.2))
Write-Output ""
Write-Output ("Historical liquid assets used for operating-liquidity judgment: Dec-2024 USD {0:N0}k; Dec-2025 USD {1:N0}k" -f $liquidAssetsDec2024,$liquidAssetsDec2025)
Write-Output ("Liquid assets: USD {0:N0}k; less disclosed Iridium cash need lower bound USD {1:N0}k; less judged operating liquidity USD {2:N0}k; maximum presently free excess <= USD {3:N0}k" -f $liquidAssets,$minimumIridiumCashReserve,$minimumOperatingLiquidity,$maximumFreeExcess)
Write-Output ("Share bridge (millions): cover common {0:N6} + pledged forward {1:N6} + preferred as-converted {2:N6} = economic basic {3:N6}; + options/RSUs {4:N6} + note shares {5:N6} = conservative fully diluted upper bound {6:N6}" -f $coverCommon,$pledgedForwardShares,$preferredAsConverted,$economicBasic,$optionsAndRSUs,$convertibleShares,$fullyDilutedUpperBound)
Write-Output ("If Iridium closes, adding prospectus stock-consideration range {0:N6}-{1:N6}m gives a conditional share range of {2:N6}-{3:N6}m before assumed Iridium awards and later RKLB issuance" -f $iridiumStockConsiderationLow,$iridiumStockConsiderationHigh,$conditionalDilutedLow,$conditionalDilutedHigh)
Write-Output ""
Write-Output "FY2025 FAA-licensed commercial launch count shares (not global revenue shares)"
foreach ($provider in $faaCounts.Keys) {
    Write-Output ("{0,-13}: {1,3:N0} / {2:N0} = {3,7:P2}" -f $provider,$faaCounts[$provider],$faaLaunches,($faaCounts[$provider]/$faaLaunches))
}
