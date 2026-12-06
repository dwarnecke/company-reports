$ErrorActionPreference = 'Stop'

# Amounts in USD millions or millions of shares. Ordering is FY26, FY25,
# FY24, Q1 FY27, Q1 FY26. Sources are PANW FY26 10-K and Q1 FY27 10-Q.
$flows = [ordered]@{
    Revenue                 = [decimal[]]@(11480, 9221, 8027, 3445, 2474)
    ProductRevenue          = [decimal[]]@(2280, 1802, 1603, 595, 434)
    SubscriptionRevenue     = [decimal[]]@(9200, 7419, 6424, 2850, 2040)
    ProductCost             = [decimal[]]@(568, 413, 348, 206, 89)
    SubscriptionCost        = [decimal[]]@(2835, 2038, 1711, 897, 549)
    OperatingIncome         = [decimal[]]@(695, 1243, 684, 96, 309)
    PretaxIncome            = [decimal[]]@(536, 1596, 988, 25, 412)
    TaxProvision            = [decimal[]]@(229, 462, -1590, -457, 78)
    NetIncome               = [decimal[]]@(307, 1134, 2578, 482, 334)
    DepreciationAmort       = [decimal[]]@(855, 343, 284, 347, 89)
    IntangiblesAmort        = [decimal[]]@(640, 166, 121, 283, 40)
    Capex                   = [decimal[]]@(440, 247, 157, 87, 84)
    SBCExpense              = [decimal[]]@(1815, 1300, 1079, 606, 370)
    SBCOperatingCashAddback = [decimal[]]@(1774, 1295, 1076, 596, 370)
    ResearchExpense         = [decimal[]]@(2552, 1984, 1810, 798, 528)
    CashAcquisitions        = [decimal[]]@(4663, 1054, 611, 624, 2)
    ContingentCashPayments  = [decimal[]]@(191, 0, 0, 64, 121)
    OperatingCashFlow       = [decimal[]]@(4553, 3716, 3258, 1929, 1771)
    RepurchaseCash          = [decimal[]]@(1000, 0, 567, 0, 0)
    FairValueNotesLoss      = [decimal[]]@(562, 0, 0, 141, 0)
    DeferredCommissionAmort = [decimal[]]@(590, 481, 446, 185, 126)
}

# Signed cash effects, net of acquisitions, with the same period ordering.
$workingCapital = [ordered]@{
    TradeReceivables     = [decimal[]]@(-335, -345, -155, 1586, 1622)
    FinancingReceivables = [decimal[]]@(181, 191, -866, 139, 125)
    DeferredContractCost = [decimal[]]@(-795, -555, -490, -135, -82)
    PrepaidsOtherAssets  = [decimal[]]@(-139, 88, -134, -470, -33)
    Payables             = [decimal[]]@(43, 107, -15, 16, -2)
    AccruedCompensation  = [decimal[]]@(327, 51, 4, -455, -210)
    AccruedOther         = [decimal[]]@(95, 147, 385, -39, -53)
    DeferredRevenue      = [decimal[]]@(1202, 1239, 2180, -173, -522)
}

# Deal allocations in 10-K Note 8 and 10-Q Note 7, in deal order shown.
$intangiblesFy26 = [decimal[]]@(565, 6279, 35, 15) # Chronosphere, CyberArk, Koi, Portkey
$intangiblesFy25 = [decimal[]]@(476, 70) # IBM QRadar, Protect AI
$intangiblesFy24 = [decimal[]]@(45, 132) # Dig, Talon
$intangiblesQ127 = [decimal[]]@(104, 31) # Embrace, Console
$considerationFy26 = [decimal[]]@(2951, 21061, 231, 117)
$considerationQ127 = [decimal[]]@(292, 393)
$softwareNet = [decimal[]]@(266, '167.3', '129.2', '132.1') # FY26 to FY23
$softwareAmort = [decimal[]]@(104, '82.7', '77.2') # FY26 to FY24

# October balance sheet, quarterly EPS note, Form 8-K and Q4 deck.
$cashBalances = [decimal[]]@(2594, 461, 6080)
$notesBook = [decimal]1930
$notesPrincipal = [decimal]1097
$hedgeFairValue = [decimal]169
$balanceSheetShares = [decimal[]]@(819, 815, 668, 650)
$latestBasicShares = [decimal]821
$recentQuarterEmployeeDilution = [decimal]17
$recentQuarterNoteDilution = [decimal]2
$dealPrice = [decimal]4500
$dealReferenceSharePrice = [decimal]'337.16'
$annualPlatformRevenueFy26 = [decimal[]]@(8354, 1920, 614, 592)
$annualPlatformRevenueFy25 = [decimal[]]@(7131, 1539, 0, 551)
$segmentRevenueQ127 = [decimal[]]@(2282, 647, 353, 163)
$segmentCostQ127 = [decimal[]]@(464, 210, 35, 394)
$segmentRevenueQ126 = [decimal[]]@(1904, 422, 0, 148)
$segmentCostQ126 = [decimal[]]@(344, 120, 0, 174)
$acquiredRevenueFy26 = [decimal]930
$acquiredOperatingLossFy26 = [decimal]797
$organicRevenueFy26 = [decimal]10548
$proFormaCombinedRevenue = [decimal[]]@(12312, 10486)
$discreteTaxBenefitQ127 = [decimal]369
$discreteTaxBenefitFy24 = [decimal]1700 # Filing gives approximate $1.7 billion.
$rAndDCreditQ127 = [decimal]71
$issuerAdjustedFreeCashFlow = [decimal[]]@(4414, 3507, 0, 1937, 1713) # FY24 unused
$historicalInterestExpense = [decimal[]]@(3, 8) # FY25 and FY24, 10-K Note 18
$cyberArkPurchasePrice = [decimal]21061
$cyberArkStandaloneRevenue = [decimal]1361
$chronospherePurchasePrice = [decimal]2951
$chronosphereDisclosedArrFloor = [decimal]160

function Get-DecimalSum([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-Trailing([decimal[]]$Values) {
    return $Values[0] + $Values[3] - $Values[4]
}

function Write-Flow([string]$Name, [decimal[]]$Values) {
    Write-Output ('{0,-35} {1,10:N1} {2,10:N1} {3,10:N1} {4,10:N1} {5,10:N1} {6,10:N1}' -f `
        $Name, (Get-Trailing $Values), $Values[0], $Values[1], $Values[2], $Values[3], $Values[4])
}

$knownDiscountFactor = [decimal]1 * [decimal]'1.10'
if (([decimal]110 / $knownDiscountFactor) -ne [decimal]100 -or
    (Get-Trailing ([decimal[]]@(100, 0, 0, 15, 10))) -ne [decimal]105) {
    throw 'Known decimal arithmetic check failed.'
}
Write-Output 'Decimal checks passed: 110 / 1.10 = 100 and 100 + 15 - 10 = 105.'
Write-Output '                                       TTM       FY26       FY25       FY24     Q1FY27     Q1FY26'
foreach ($item in $flows.GetEnumerator()) { Write-Flow $item.Key $item.Value }
foreach ($item in $workingCapital.GetEnumerator()) { Write-Flow $item.Key $item.Value }

$workingCapitalInvestment = [decimal[]]@(0, 0, 0, 0, 0)
$freeCashFlow = [decimal[]]@(0, 0, 0, 0, 0)
$freeCashFlowAfterEquityExpense = [decimal[]]@(0, 0, 0, 0, 0)
$grossProfit = [decimal[]]@(0, 0, 0, 0, 0)
for ($period = 0; $period -lt 5; $period++) {
    foreach ($effect in $workingCapital.Values) { $workingCapitalInvestment[$period] -= $effect[$period] }
    $freeCashFlow[$period] = $flows.OperatingCashFlow[$period] - $flows.Capex[$period]
    $freeCashFlowAfterEquityExpense[$period] = $freeCashFlow[$period] - $flows.SBCExpense[$period]
    $grossProfit[$period] = $flows.Revenue[$period] - $flows.ProductCost[$period] - $flows.SubscriptionCost[$period]
}
Write-Flow 'Working capital investment' $workingCapitalInvestment
Write-Flow 'Gross profit' $grossProfit
Write-Flow 'Operating cash flow less capex' $freeCashFlow
Write-Flow 'Operating cash flow less capex/SBC' $freeCashFlowAfterEquityExpense

for ($period = 0; $period -lt 5; $period++) {
    $productMargin = 1 - $flows.ProductCost[$period] / $flows.ProductRevenue[$period]
    $subscriptionMargin = 1 - $flows.SubscriptionCost[$period] / $flows.SubscriptionRevenue[$period]
    $operatingMargin = $flows.OperatingIncome[$period] / $flows.Revenue[$period]
    Write-Output ('Period {0} product/subscription/operating margins: {1:P2}, {2:P2}, {3:P2}' -f `
        $period, $productMargin, $subscriptionMargin, $operatingMargin)
}
for ($segment = 0; $segment -lt 4; $segment++) {
    $currentRevenue = $segmentRevenueQ127[$segment]
    $priorRevenue = $segmentRevenueQ126[$segment]
    $currentGrossProfit = $currentRevenue - $segmentCostQ127[$segment]
    $priorGrossProfit = $priorRevenue - $segmentCostQ126[$segment]
    Write-Output ('Segment {0} quarterly gross profit, current/prior: {1}, {2}' -f `
        $segment, $currentGrossProfit, $priorGrossProfit)
    if ($priorRevenue -ne 0) {
        Write-Output ('Segment {0} quarterly revenue growth: {1:P2}' -f $segment, ($currentRevenue / $priorRevenue - 1))
    }
}
for ($period = 0; $period -lt 3; $period++) {
    $softwareInvestmentProxy = $softwareNet[$period] - $softwareNet[$period + 1] + $softwareAmort[$period]
    Write-Output ('FY{0} internal-use software roll-forward proxy: {1:N1}' -f (26 - $period), $softwareInvestmentProxy)
}

Write-Output "Annual platform revenue sums FY26/FY25: $(Get-DecimalSum $annualPlatformRevenueFy26) / $(Get-DecimalSum $annualPlatformRevenueFy25)"
Write-Output "Disclosed deal-related intangibles FY26/FY25/FY24/Q1FY27: $(Get-DecimalSum $intangiblesFy26) / $(Get-DecimalSum $intangiblesFy25) / $(Get-DecimalSum $intangiblesFy24) / $(Get-DecimalSum $intangiblesQ127)"
Write-Output ('TTM named-deal intangible allocations: {0}' -f ((Get-DecimalSum $intangiblesFy26) + (Get-DecimalSum $intangiblesQ127)))
Write-Output "Disclosed deal consideration FY26/Q1FY27: $(Get-DecimalSum $considerationFy26) / $(Get-DecimalSum $considerationQ127)"
Write-Output ('Reported FY26 growth: {0:P2}' -f ($flows.Revenue[0] / $flows.Revenue[1] - 1))
Write-Output ('FY26 growth based on proxy organic revenue: {0:P2}' -f ($organicRevenueFy26 / $flows.Revenue[1] - 1))
Write-Output ('FY26 comparable pro forma growth: {0:P2}' -f ($proFormaCombinedRevenue[0] / $proFormaCombinedRevenue[1] - 1))
Write-Output ('FY26 excluding disclosed combined contribution: revenue {0}, EBIT {1}, margin {2:P2}' -f `
    ($flows.Revenue[0] - $acquiredRevenueFy26), ($flows.OperatingIncome[0] + $acquiredOperatingLossFy26), `
    (($flows.OperatingIncome[0] + $acquiredOperatingLossFy26) / ($flows.Revenue[0] - $acquiredRevenueFy26)))
Write-Output ('TTM operating margin: {0:P2}' -f ((Get-Trailing $flows.OperatingIncome) / (Get-Trailing $flows.Revenue)))
Write-Output ('TTM CFO less capex margin: {0:P2}' -f ((Get-Trailing $freeCashFlow) / (Get-Trailing $flows.Revenue)))
Write-Output ('TTM SBC expense as percent of sales: {0:P2}' -f ((Get-Trailing $flows.SBCExpense) / (Get-Trailing $flows.Revenue)))
Write-Output ('TTM CFO less capex/SBC margin: {0:P2}' -f ((Get-Trailing $freeCashFlowAfterEquityExpense) / (Get-Trailing $flows.Revenue)))
Write-Output ('TTM issuer adjusted free cash flow: {0}' -f (Get-Trailing $issuerAdjustedFreeCashFlow))
Write-Output ('TTM CFO less capex and acquisition cash outlays: {0}' -f `
    ((Get-Trailing $freeCashFlow) - (Get-Trailing $flows.CashAcquisitions) - (Get-Trailing $flows.ContingentCashPayments)))
Write-Output ('TTM pretax income excluding note/cap mark: {0}' -f ((Get-Trailing $flows.PretaxIncome) + (Get-Trailing $flows.FairValueNotesLoss)))
Write-Output ('TTM EBIT before acquired intangible amortization: {0}' -f ((Get-Trailing $flows.OperatingIncome) + (Get-Trailing $flows.IntangiblesAmort)))
Write-Output "Net income less discrete tax items only Q1FY27/FY24: $($flows.NetIncome[3] - $discreteTaxBenefitQ127) / $($flows.NetIncome[2] - $discreteTaxBenefitFy24)"
Write-Output "Q1FY27 EBIT before Israel R&D credit: $($flows.OperatingIncome[3] - $rAndDCreditQ127)"
Write-Output "Cash plus investments: $(Get-DecimalSum $cashBalances)"
Write-Output "Cash plus investments less face / fair value / fair value net of cap: $((Get-DecimalSum $cashBalances) - $notesPrincipal) / $((Get-DecimalSum $cashBalances) - $notesBook) / $((Get-DecimalSum $cashBalances) - $notesBook + $hedgeFairValue)"
Write-Output ('Reported EBIT / interest expense for FY25 and FY24: {0:N1}x / {1:N1}x' -f `
    ($flows.OperatingIncome[1] / $historicalInterestExpense[0]), `
    ($flows.OperatingIncome[2] / $historicalInterestExpense[1]))
Write-Output ('FY26 fiscal year-end share count growth: {0:P2}' -f ($balanceSheetShares[1] / $balanceSheetShares[2] - 1))
Write-Output "Point-in-time share proxies, employee-only and EPS-style: $($latestBasicShares + $recentQuarterEmployeeDilution) / $($latestBasicShares + $recentQuarterEmployeeDilution + $recentQuarterNoteDilution)"
Write-Output ('Unadjusted conditional Applied Compute issuance: {0:N3} million' -f ($dealPrice / $dealReferenceSharePrice))
Write-Output ('CyberArk consideration / CY25 sales and Chronosphere consideration / disclosed ARR floor: {0:N2}x / {1:N2}x' -f `
    ($cyberArkPurchasePrice / $cyberArkStandaloneRevenue), ($chronospherePurchasePrice / $chronosphereDisclosedArrFloor))
