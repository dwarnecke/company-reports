# USD millions except share counts and percentages.
# Sources: Zoetis FY2025 and FY2022 Forms 10-K, September 2025 and 2026
# Forms 10-Q, and May 7, 2026 Supplemental Financial Information.
$ErrorActionPreference = 'Stop'

$annualRevenue = [decimal[]]@(9467, 9256, 8544, 8080, 7776, 6675)
$annualCOGS = [decimal[]]@(2666, 2719, 2561, 2454, 2303, 2057)
$annualSGA = [decimal[]]@(2378, 2318, 2151, 2009, 2001, 1726)
$annualRD = [decimal[]]@(698, 686, 614, 539, 508, 463)
$annualIntangibleAmort = [decimal[]]@(128, 141, 149, 150, 161, 160)
$annualRestructuring = [decimal[]]@(51, 53, 53, 11, 43, 25)
$annualDandA = [decimal[]]@(487, 497, 491, 465, 448, 441)
$annualSBC = [decimal[]]@(83, 74, 60, 62, 58, 59)
$annualCapex = [decimal[]]@(621, 655, 732, 586, 477, 453)
$annualCFO = [decimal[]]@(2904, 2953, 2353, 1912, 2213, 2126)
$annualAcquisitions = [decimal[]]@(24, 8, 155, 312, 14, 113)
$annualNetIncome = [decimal[]]@(2673, 2486, 2344, 2114, 2037, 1638)
# Cash-flow statement signed changes. Exclude taxes in both WC definitions.
$annualReceivables = [decimal[]]@(-236, -61, -102, -137, -155, 74)
$annualInventory = [decimal[]]@(-199, -40, -361, -486, -366, -346)
$annualPayables = [decimal[]]@(46, 31, 13, -29, -17, 147)
$annualOtherAssets = [decimal[]]@(-165, 52, -95, 35, -7, -68)
$annualOtherLiabilities = [decimal[]]@(85, 114, 67, -180, 227, 91)
$recast2025 = @{ Revenue = [decimal]9353; NetIncome = [decimal]2583; Pretax = [decimal]3245; CFO = [decimal]2900 }
$recast2024 = @{ Revenue = [decimal]9268; NetIncome = [decimal]2514; Pretax = [decimal]3164 }
$recastQ42025 = @{ Revenue = [decimal]2259; NetIncome = [decimal]534; Pretax = [decimal]674; Tax = [decimal]140 }
$annual2025Interest = [decimal]222
$annual2025OtherDeductions = [decimal]-36
$nineMonth2025Original = @{
    RD = [decimal]499; Interest = [decimal]165; OtherDeductions = [decimal]-27
    DandA = [decimal]366; SBC = [decimal]61; Capex = [decimal]460; Acquisitions = [decimal]10
    Receivables = [decimal]-184; Inventory = [decimal]-212; Payables = [decimal]-30
    OtherAssets = [decimal]-175; OtherLiabilities = [decimal]-3
}
$nineMonth2025Recast = @{
    Revenue = [decimal]7094; NetIncome = [decimal]2049; Pretax = [decimal]2571; CFO = [decimal]2056
    COGS = [decimal]1979; SGA = [decimal]1770; RD = [decimal]503
    IntangibleAmort = [decimal]97; Restructuring = [decimal]34
    DandA = [decimal]365; SBC = [decimal]61; Capex = [decimal]462; Acquisitions = [decimal]10
    Receivables = [decimal]-190; Inventory = [decimal]-182; Payables = [decimal]16
    OtherAssets = [decimal]-208; OtherLiabilities = [decimal]1
}
$nineMonth2026 = @{
    Revenue = [decimal]7121; NetIncome = [decimal]1883; Pretax = [decimal]2353; CFO = [decimal]1880
    COGS = [decimal]2012; SGA = [decimal]1762; RD = [decimal]527; IntangibleAmort = [decimal]93
    Restructuring = [decimal]142; Interest = [decimal]185; OtherDeductions = [decimal]47; Tax = [decimal]470
    DandA = [decimal]357; SBC = [decimal]78; Capex = [decimal]334; Acquisitions = [decimal]155
    Receivables = [decimal]-291; Inventory = [decimal]-143; Payables = [decimal]-28
    OtherAssets = [decimal]-174; OtherLiabilities = [decimal]-23
}
$octoberOutstanding = [decimal]406316147
$quarterDiluted = [decimal]'411.6'
$quarterBasic = [decimal]'411.6'
$nineMonthDiluted = [decimal]'417.3'
$nineMonthBasic = [decimal]'417.1'
$currentDebt = [decimal]750
$noncurrentDebt = [decimal]8299
$cash = [decimal]1333
$restrictedCash = [decimal]2
$shortTermInvestments = [decimal]200
$notesPrincipal = [decimal[]]@(750, 500, 850, 2000, 750, 750, 1000, 1150, 500, 400, 500)
$cloudGross2025 = [decimal]186
$cloudGross2024 = [decimal]71

$knownFactor = [decimal]1
foreach ($period in 1..2) {
    $knownFactor *= [decimal]'1.10'
}
if ($knownFactor -ne [decimal]'1.21' -or [decimal]121 / $knownFactor -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$annual = for ($index = 0; $index -lt $annualRevenue.Count; $index++) {
    $operatingIncome = $annualRevenue[$index] - $annualCOGS[$index] -
        $annualSGA[$index] - $annualRD[$index] - $annualIntangibleAmort[$index] -
        $annualRestructuring[$index]
    $tradeWC = -($annualReceivables[$index] + $annualInventory[$index] + $annualPayables[$index])
    [pscustomobject]@{
        Year = 2025 - $index
        Revenue = $annualRevenue[$index]
        OpIncome = $operatingIncome
        NetIncome = $annualNetIncome[$index]
        RD = $annualRD[$index]
        DandA = $annualDandA[$index]
        SBC = $annualSBC[$index]
        Capex = $annualCapex[$index]
        TradeWC = $tradeWC
        BroadWC = $tradeWC - $annualOtherAssets[$index] - $annualOtherLiabilities[$index]
        CFO = $annualCFO[$index]
        CFOlessCapex = $annualCFO[$index] - $annualCapex[$index]
        Acquisitions = $annualAcquisitions[$index]
    }
}
$annual | Format-Table Year, Revenue, OpIncome, NetIncome, RD, DandA, SBC -AutoSize
$annual | Format-Table Year, Capex, TradeWC, BroadWC, CFO, CFOlessCapex, Acquisitions -AutoSize

$tradeWC2026 = -($nineMonth2026.Receivables + $nineMonth2026.Inventory + $nineMonth2026.Payables)
$tradeWC2025Original = -($nineMonth2025Original.Receivables + $nineMonth2025Original.Inventory +
    $nineMonth2025Original.Payables)
$tradeWC2025Recast = -($nineMonth2025Recast.Receivables + $nineMonth2025Recast.Inventory +
    $nineMonth2025Recast.Payables)
$broadWC2026 = $tradeWC2026 - $nineMonth2026.OtherAssets - $nineMonth2026.OtherLiabilities
$broadWC2025Original = $tradeWC2025Original - $nineMonth2025Original.OtherAssets -
    $nineMonth2025Original.OtherLiabilities
$broadWC2025Recast = $tradeWC2025Recast - $nineMonth2025Recast.OtherAssets -
    $nineMonth2025Recast.OtherLiabilities
$op26 = $nineMonth2026.Revenue - $nineMonth2026.COGS - $nineMonth2026.SGA -
    $nineMonth2026.RD - $nineMonth2026.IntangibleAmort - $nineMonth2026.Restructuring
$op25 = $nineMonth2025Recast.Revenue - $nineMonth2025Recast.COGS - $nineMonth2025Recast.SGA -
    $nineMonth2025Recast.RD - $nineMonth2025Recast.IntangibleAmort - $nineMonth2025Recast.Restructuring
$q4InterestProxy = $annual2025Interest - $nineMonth2025Original.Interest
$q4OtherDeductionsProxy = $annual2025OtherDeductions - $nineMonth2025Original.OtherDeductions
$ttmRevenue = $nineMonth2026.Revenue + $recastQ42025.Revenue
$ttmOperatingIncomeProxy = $op26 + $recastQ42025.Pretax + $q4InterestProxy + $q4OtherDeductionsProxy
$ttmCFO = $nineMonth2026.CFO + $recast2025.CFO - $nineMonth2025Recast.CFO
$ttmCapexProxy = $nineMonth2026.Capex + $annualCapex[0] - $nineMonth2025Original.Capex
$ttmPretax = $nineMonth2026.Pretax + $recastQ42025.Pretax

if ($ttmRevenue -ne $recast2025.Revenue + $nineMonth2026.Revenue - $nineMonth2025Recast.Revenue -or
    $nineMonth2026.NetIncome + $recastQ42025.NetIncome -ne
    $recast2025.NetIncome + $nineMonth2026.NetIncome - $nineMonth2025Recast.NetIncome) {
    throw 'Recast trailing bridge does not reconcile.'
}

[pscustomobject]@{
    Recast2025Revenue = $recast2025.Revenue
    Recast2025NetIncome = $recast2025.NetIncome
    Recast2025Pretax = $recast2025.Pretax
    Recast2024Revenue = $recast2024.Revenue
    Recast2024NetIncome = $recast2024.NetIncome
    Recast2024Pretax = $recast2024.Pretax
    TTMRevenue = $ttmRevenue
    TTMNetIncome = $nineMonth2026.NetIncome + $recastQ42025.NetIncome
    TTMPretax = $ttmPretax
    TTMEffectiveTaxRatePct = [decimal]100 * ($nineMonth2026.Tax + $recastQ42025.Tax) / $ttmPretax
    TTMOperatingIncomeProxy = $ttmOperatingIncomeProxy
    TTMOperatingMarginProxyPct = [decimal]100 * $ttmOperatingIncomeProxy / $ttmRevenue
    NineMonth2026OperatingIncome = $op26
    NineMonth2025RecastOperatingIncome = $op25
    Q42025InterestProxy = $q4InterestProxy
    Q42025OtherDeductionsProxy = $q4OtherDeductionsProxy
    TTMRDProxy = $nineMonth2026.RD + $annualRD[0] - $nineMonth2025Original.RD
    TTMDandAProxy = $nineMonth2026.DandA + $annualDandA[0] - $nineMonth2025Original.DandA
    TTMSBCProxy = $nineMonth2026.SBC + $annualSBC[0] - $nineMonth2025Original.SBC
    TTMCapexProxy = $ttmCapexProxy
    TTMTradeWCProxy = $tradeWC2026 + $annual[0].TradeWC - $tradeWC2025Original
    TTMBroadWCProxy = $broadWC2026 + $annual[0].BroadWC - $broadWC2025Original
    TTMOperatingCashFlow = $ttmCFO
    TTMCFOlessCapexProxy = $ttmCFO - $ttmCapexProxy
    TTMAcquisitionsProxy = $nineMonth2026.Acquisitions + $annualAcquisitions[0] - $nineMonth2025Original.Acquisitions
    NineMonth2026TradeWC = $tradeWC2026
    NineMonth2025RecastTradeWC = $tradeWC2025Recast
    NineMonth2026BroadWC = $broadWC2026
    NineMonth2025RecastBroadWC = $broadWC2025Recast
    CloudImplementationAssetGrossChange2025 = $cloudGross2025 - $cloudGross2024
} | Format-List

$faceDebt = [decimal]0
foreach ($principal in $notesPrincipal) {
    $faceDebt += $principal
}
[pscustomobject]@{
    NotesFace = $faceDebt
    DebtCarryingAmount = $currentDebt + $noncurrentDebt
    CashAndShortTermInvestments = $cash + $shortTermInvestments
    NetCarryingDebtExcludingRestrictedCash = $currentDebt + $noncurrentDebt -
        ($cash - $restrictedCash) - $shortTermInvestments
    NetFaceDebtExcludingRestrictedCash = $faceDebt - ($cash - $restrictedCash) - $shortTermInvestments
    October30OutstandingMillions = $octoberOutstanding / [decimal]1000000
    PointInTimeDilutedProxyMillions = $octoberOutstanding / [decimal]1000000 +
        ($quarterDiluted - $quarterBasic)
    NineMonthDilutionSensitivityMillions = $octoberOutstanding / [decimal]1000000 +
        ($nineMonthDiluted - $nineMonthBasic)
} | Format-List
