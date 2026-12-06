$ErrorActionPreference = 'Stop'

# All financial inputs are USD millions unless stated otherwise.
# Source inputs: lululemon FY2025 Form 10-K, H1 FY2026 Form 10-Q,
# and FY2021-FY2024 Forms 10-K, as documented in the research report.

Write-Output "Arithmetic control: $([decimal]1 + [decimal]2)"

$annual = @(
    [pscustomobject]@{ FiscalYear = 2021; Revenue = [decimal]6256.617; GrossProfit = [decimal]3608.565; OperatingIncome = [decimal]1333.355; NetIncome = [decimal]975.322; DA = [decimal]224.206; Capex = [decimal]394.502; SBC = [decimal]66.4; AR = [decimal]0; Inventory = [decimal]-323.609; PrepaidCurrent = [decimal]-82.404; AP = [decimal]117.655; AccruedLiabilities = [decimal]103.878; AccruedComp = [decimal]75.273; GiftCard = [decimal]71.441; OtherLiabilities = [decimal]30.073 }
    [pscustomobject]@{ FiscalYear = 2022; Revenue = [decimal]8110.518; GrossProfit = [decimal]4492.340; OperatingIncome = [decimal]1328.408; NetIncome = [decimal]854.800; DA = [decimal]291.791; Capex = [decimal]638.657; SBC = [decimal]77.2; AR = [decimal]0; Inventory = [decimal]-510.510; PrepaidCurrent = [decimal]-113.820; AP = [decimal]-107.280; AccruedLiabilities = [decimal]65.364; AccruedComp = [decimal]47.254; GiftCard = [decimal]68.266; OtherLiabilities = [decimal]-2.925 }
    [pscustomobject]@{ FiscalYear = 2023; Revenue = [decimal]9619.278; GrossProfit = [decimal]5609.405; OperatingIncome = [decimal]2132.676; NetIncome = [decimal]1550.190; DA = [decimal]379.384; Capex = [decimal]651.865; SBC = [decimal]92.7; AR = [decimal]6.580; Inventory = [decimal]66.584; PrepaidCurrent = [decimal]40.587; AP = [decimal]177.367; AccruedLiabilities = [decimal]-71.734; AccruedComp = [decimal]70.327; GiftCard = [decimal]84.315; OtherLiabilities = [decimal]12.230 }
    [pscustomobject]@{ FiscalYear = 2024; Revenue = [decimal]10588.126; GrossProfit = [decimal]6270.811; OperatingIncome = [decimal]2505.697; NetIncome = [decimal]1814.616; DA = [decimal]446.524; Capex = [decimal]689.232; SBC = [decimal]88.6; AR = [decimal]1.626; Inventory = [decimal]-156.085; PrepaidCurrent = [decimal]-71.789; AP = [decimal]-57.044; AccruedLiabilities = [decimal]193.139; AccruedComp = [decimal]-112.110; GiftCard = [decimal]42.410; OtherLiabilities = [decimal]2.488 }
    [pscustomobject]@{ FiscalYear = 2025; Revenue = [decimal]11102.600; GrossProfit = [decimal]6284.132; OperatingIncome = [decimal]2210.615; NetIncome = [decimal]1579.183; DA = [decimal]496.228; Capex = [decimal]680.802; SBC = [decimal]61.8; AR = [decimal]-65.755; Inventory = [decimal]-188.710; PrepaidCurrent = [decimal]47.779; AP = [decimal]45.856; AccruedLiabilities = [decimal]98.421; AccruedComp = [decimal]-24.737; GiftCard = [decimal]41.253; OtherLiabilities = [decimal]20.632 }
)

foreach ($row in $annual) {
    $cashFlowContribution = $row.AR + $row.Inventory + $row.PrepaidCurrent + $row.AP + $row.AccruedLiabilities + $row.AccruedComp + $row.GiftCard + $row.OtherLiabilities
    $workingCapitalInvestment = -$cashFlowContribution
    [pscustomobject]@{
        FiscalYear = $row.FiscalYear
        Revenue = $row.Revenue
        GrossMarginPct = [math]::Round(($row.GrossProfit / $row.Revenue) * 100, 3)
        OperatingMarginPct = [math]::Round(($row.OperatingIncome / $row.Revenue) * 100, 3)
        NetMarginPct = [math]::Round(($row.NetIncome / $row.Revenue) * 100, 3)
        CapexPctRevenue = [math]::Round(($row.Capex / $row.Revenue) * 100, 3)
        DAPctRevenue = [math]::Round(($row.DA / $row.Revenue) * 100, 3)
        WCInvestment = $workingCapitalInvestment
        WCInvestmentPctRevenue = [math]::Round(($workingCapitalInvestment / $row.Revenue) * 100, 3)
        SBCPctRevenue = [math]::Round(($row.SBC / $row.Revenue) * 100, 3)
    } | Format-Table -AutoSize
}

$fy2025 = [pscustomobject]@{ Revenue = [decimal]11102.600; NetIncome = [decimal]1579.183; DA = [decimal]496.228; Capex = [decimal]680.802; WCInvestment = [decimal]25.261 }
$h1fy2026 = [pscustomobject]@{ Revenue = [decimal]4887.234; NetIncome = [decimal]524.271; DA = [decimal]277.667; Capex = [decimal]277.056; AR = [decimal]20.370; Inventory = [decimal]-14.350; PrepaidCurrent = [decimal]16.308; AP = [decimal]21.715; AccruedLiabilities = [decimal]-72.446; AccruedComp = [decimal]-63.487; GiftCard = [decimal]-37.628; OtherLiabilities = [decimal]-0.299 }
$h1fy2025 = [pscustomobject]@{ Revenue = [decimal]4895.879; NetIncome = [decimal]685.477; DA = [decimal]234.244; Capex = [decimal]330.161; AR = [decimal]-15.929; Inventory = [decimal]-237.903; PrepaidCurrent = [decimal]69.037; AP = [decimal]91.154; AccruedLiabilities = [decimal]-131.640; AccruedComp = [decimal]-61.249; GiftCard = [decimal]-59.616; OtherLiabilities = [decimal]-30.885 }

$h1fy2026CF = $h1fy2026.AR + $h1fy2026.Inventory + $h1fy2026.PrepaidCurrent + $h1fy2026.AP + $h1fy2026.AccruedLiabilities + $h1fy2026.AccruedComp + $h1fy2026.GiftCard + $h1fy2026.OtherLiabilities
$h1fy2025CF = $h1fy2025.AR + $h1fy2025.Inventory + $h1fy2025.PrepaidCurrent + $h1fy2025.AP + $h1fy2025.AccruedLiabilities + $h1fy2025.AccruedComp + $h1fy2025.GiftCard + $h1fy2025.OtherLiabilities
$h1fy2026WCInvestment = -$h1fy2026CF
$h1fy2025WCInvestment = -$h1fy2025CF

$ttm = [pscustomobject]@{
    Revenue = $fy2025.Revenue + $h1fy2026.Revenue - $h1fy2025.Revenue
    NetIncome = $fy2025.NetIncome + $h1fy2026.NetIncome - $h1fy2025.NetIncome
    DA = $fy2025.DA + $h1fy2026.DA - $h1fy2025.DA
    Capex = $fy2025.Capex + $h1fy2026.Capex - $h1fy2025.Capex
    WCInvestment = $fy2025.WCInvestment + $h1fy2026WCInvestment - $h1fy2025WCInvestment
}
$ttmOtherNonCurrentAssetInvestment = [decimal]70.351 + [decimal]40.626 - [decimal]33.330
$ttmNetBorrowing = [decimal]0
$ttmReportedOwnerCashFlowBeforeNormalization = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttmOtherNonCurrentAssetInvestment + $ttmNetBorrowing

Write-Output "H1 FY2026 working-capital cash-flow contribution: $h1fy2026CF; investment: $h1fy2026WCInvestment"
Write-Output "H1 FY2025 working-capital cash-flow contribution: $h1fy2025CF; investment: $h1fy2025WCInvestment"
Write-Output "TTM bridge (FY2025 + H1 FY2026 - H1 FY2025)"
$ttm | Format-List
Write-Output "TTM other identified reinvestment (other non-current operating assets): $ttmOtherNonCurrentAssetInvestment"
Write-Output "TTM reported owner cash flow before normalization and before separately valued excess cash: $ttmReportedOwnerCashFlowBeforeNormalization"
if ($ttm.Revenue -ne [decimal]11093.955) { throw "TTM revenue cross-check failed" }
if ($ttm.NetIncome -ne [decimal]1417.977) { throw "TTM net-income cross-check failed" }
if ($ttm.DA -ne [decimal]539.651) { throw "TTM D&A cross-check failed" }
if ($ttm.Capex -ne [decimal]627.697) { throw "TTM capex cross-check failed" }
if ($ttm.WCInvestment -ne [decimal]-221.953) { throw "TTM working-capital cross-check failed" }
Write-Output "TTM cross-checks: PASS"

$segments = @(
    [pscustomobject]@{ Segment = 'Americas'; Revenue2025 = [decimal]7847.044; Revenue2024 = [decimal]7928.156; OpIncome2025 = [decimal]2560.658; OpIncome2024 = [decimal]3015.557 }
    [pscustomobject]@{ Segment = 'China Mainland'; Revenue2025 = [decimal]1754.799; Revenue2024 = [decimal]1361.337; OpIncome2025 = [decimal]701.123; OpIncome2024 = [decimal]509.859 }
    [pscustomobject]@{ Segment = 'Rest of World'; Revenue2025 = [decimal]1500.757; Revenue2024 = [decimal]1298.633; OpIncome2025 = [decimal]345.901; OpIncome2024 = [decimal]314.946 }
    [pscustomobject]@{ Segment = 'Corporate/unallocated'; Revenue2025 = [decimal]0; Revenue2024 = [decimal]0; OpIncome2025 = [decimal]-1397.067; OpIncome2024 = [decimal]-1334.665 }
)
Write-Output "Segment margins"
$segmentRevenue2025 = [decimal]0
$segmentRevenue2024 = [decimal]0
$segmentOpIncome2025 = [decimal]0
$segmentOpIncome2024 = [decimal]0
foreach ($segment in $segments) {
    $segmentRevenue2025 += $segment.Revenue2025
    $segmentRevenue2024 += $segment.Revenue2024
    $segmentOpIncome2025 += $segment.OpIncome2025
    $segmentOpIncome2024 += $segment.OpIncome2024
    $margin2025 = if ($segment.Revenue2025 -ne 0) { [math]::Round(($segment.OpIncome2025 / $segment.Revenue2025) * 100, 2) } else { $null }
    $margin2024 = if ($segment.Revenue2024 -ne 0) { [math]::Round(($segment.OpIncome2024 / $segment.Revenue2024) * 100, 2) } else { $null }
    [pscustomobject]@{ Segment = $segment.Segment; Margin2025Pct = $margin2025; Margin2024Pct = $margin2024 } | Format-Table -AutoSize
}
if ($segmentRevenue2025 -ne [decimal]11102.600 -or $segmentRevenue2024 -ne [decimal]10588.126) { throw "Segment revenue cross-check failed" }
if ($segmentOpIncome2025 -ne [decimal]2210.615 -or $segmentOpIncome2024 -ne [decimal]2505.697) { throw "Segment operating-income cross-check failed" }
Write-Output "Segment reconciliations: PASS"

$commonAtAugust28 = [decimal]105.594064
$exchangeableAtAugust28 = [decimal]5.115961
$h1IncrementalDilution = [decimal]0.021
$dilutedShareEstimate = $commonAtAugust28 + $exchangeableAtAugust28 + $h1IncrementalDilution
Write-Output "Diluted share estimate (millions): $commonAtAugust28 + $exchangeableAtAugust28 + $h1IncrementalDilution = $dilutedShareEstimate"

$cashAtAugust2 = [decimal]1389.737
$minimumOperatingCash = [decimal]1000
$potentialExcessCash = $cashAtAugust2 - $minimumOperatingCash
$maximumDisclosedRepatriationTaxProxy = [decimal]89.1
$conservativeUsableExcessCash = $potentialExcessCash - $maximumDisclosedRepatriationTaxProxy
Write-Output "Potential excess cash before any localization/tax haircut: $cashAtAugust2 - $minimumOperatingCash = $potentialExcessCash"
Write-Output "Conservative usable excess-cash judgment: $potentialExcessCash - $maximumDisclosedRepatriationTaxProxy = $conservativeUsableExcessCash"

$channel = [pscustomobject]@{ Stores = [decimal]5049.744; Ecommerce = [decimal]4918.697; Other = [decimal]1134.159; Total = [decimal]11102.600 }
Write-Output "FY2025 channel mix: stores $([math]::Round(($channel.Stores / $channel.Total) * 100, 2))%; e-commerce $([math]::Round(($channel.Ecommerce / $channel.Total) * 100, 2))%; other $([math]::Round(($channel.Other / $channel.Total) * 100, 2))%"

$buybacks = @([decimal]812.6, [decimal]444.0, [decimal]558.7, [decimal]1637.0, [decimal]1178.0)
$buybackTotal = [decimal]0
foreach ($amount in $buybacks) { $buybackTotal += $amount }
Write-Output "FY2021-FY2025 approximate buybacks: $buybackTotal"
$buybacksThroughAugust28FY2026 = $buybackTotal + [decimal]695.105 + [decimal]118.8
$pointSharesJanuary2022 = [decimal]123.297 + [decimal]5.203
$pointSharesAugust2026 = $commonAtAugust28 + $exchangeableAtAugust28
$pointShareReductionPct = (($pointSharesJanuary2022 - $pointSharesAugust2026) / $pointSharesJanuary2022) * 100
Write-Output "FY2021-August 28 FY2026 buybacks: $buybacksThroughAugust28FY2026"
Write-Output "Point common-equivalent shares: $pointSharesJanuary2022 to $pointSharesAugust2026; reduction $([math]::Round($pointShareReductionPct, 2))%"
