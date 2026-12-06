$ErrorActionPreference = 'Stop'

# Duolingo research-stage baseline. Dollar inputs are USD thousands unless noted.
# Sources: Duolingo FY2025 10-K, FY2023 10-K, FY2021 10-K, and Q3 FY2026 10-Q.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

$known = [decimal]100 + [decimal]50 - [decimal]25
if ($known -ne [decimal]125) { throw 'Known arithmetic test failed.' }
Write-Output "Known arithmetic test: 100 + 50 - 25 = $known"

$fy2025 = [ordered]@{
    Revenue = [decimal]1037589
    GrossProfit = [decimal]749457
    OperatingIncome = [decimal]135570
    NetIncome = [decimal]414065
    DA = [decimal]14391
    CapitalizedSoftwareAndIntangibles = [decimal]9303
    PurchasesPPE = [decimal]18096
    SBC = [decimal]137437
    DeferredRevenueCashFlow = [decimal]123321
    AccountsReceivableCashFlow = [decimal]-33904
    DeferredCostsCashFlow = [decimal]-22501
    PrepaidsCashFlow = [decimal]-15791
    AccountsPayableCashFlow = [decimal]1617
    AccruedExpensesCashFlow = [decimal]255
    Acquisitions = [decimal]33100
}

$ytd2026 = [ordered]@{
    Revenue = [decimal]899428
    GrossProfit = [decimal]654968
    OperatingIncome = [decimal]102668
    NetIncome = [decimal]103783
    DA = [decimal]12718
    CapitalizedSoftwareAndIntangibles = [decimal]8718
    PurchasesPPE = [decimal]18001
    SBC = [decimal]120334
    DeferredRevenueCashFlow = [decimal]17362
    AccountsReceivableCashFlow = [decimal]20771
    DeferredCostsCashFlow = [decimal]-3525
    PrepaidsCashFlow = [decimal]449
    AccountsPayableCashFlow = [decimal]5653
    AccruedExpensesCashFlow = [decimal]21330
    Acquisitions = [decimal]5006
}

$ytd2025 = [ordered]@{
    Revenue = [decimal]754721
    GrossProfit = [decimal]543588
    OperatingIncome = [decimal]92116
    NetIncome = [decimal]372111
    DA = [decimal]10583
    CapitalizedSoftwareAndIntangibles = [decimal]6484
    PurchasesPPE = [decimal]7369
    SBC = [decimal]101175
    DeferredRevenueCashFlow = [decimal]68844
    AccountsReceivableCashFlow = [decimal]4434
    DeferredCostsCashFlow = [decimal]-14408
    PrepaidsCashFlow = [decimal]-11734
    AccountsPayableCashFlow = [decimal]-2813
    AccruedExpensesCashFlow = [decimal]-5190
    Acquisitions = [decimal]33100
}

function CurrentWorkingCapitalCashFlow($Period) {
    return $Period.DeferredRevenueCashFlow +
        $Period.AccountsReceivableCashFlow +
        $Period.DeferredCostsCashFlow +
        $Period.PrepaidsCashFlow +
        $Period.AccountsPayableCashFlow +
        $Period.AccruedExpensesCashFlow
}

function Capex($Period) {
    return $Period.CapitalizedSoftwareAndIntangibles + $Period.PurchasesPPE
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue', 'GrossProfit', 'OperatingIncome', 'NetIncome', 'DA', 'SBC', 'Acquisitions')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}
$fy2025Capex = Capex $fy2025
$ytd2026Capex = Capex $ytd2026
$ytd2025Capex = Capex $ytd2025
$ttmCapex = $fy2025Capex + $ytd2026Capex - $ytd2025Capex

$fy2025WcSource = CurrentWorkingCapitalCashFlow $fy2025
$ytd2026WcSource = CurrentWorkingCapitalCashFlow $ytd2026
$ytd2025WcSource = CurrentWorkingCapitalCashFlow $ytd2025
$ttmWcSource = $fy2025WcSource + $ytd2026WcSource - $ytd2025WcSource
$ttmWorkingCapitalInvestment = -$ttmWcSource

# Owner cash flow follows the policy bridge and does not add back SBC.
# Acquisitions are treated as other identified reinvestment; net borrowing is zero.
$ttmNetBorrowing = [decimal]0
$ttmInterestIncome = [decimal]45231 + [decimal]36068 - [decimal]33635
$ttmOwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttmCapex -
    $ttmWorkingCapitalInvestment - $ttm.Acquisitions + $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM bridge (FY2025 + 9M2026 - 9M2025), USD thousands:'
foreach ($line in @('Revenue', 'NetIncome', 'DA')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm[$line])
}
Write-Output ("Capex: {0} + {1} - {2} = {3}" -f $fy2025Capex, $ytd2026Capex, $ytd2025Capex, $ttmCapex)
Write-Output ("Working-capital cash source: {0} + {1} - {2} = {3}" -f $fy2025WcSource, $ytd2026WcSource, $ytd2025WcSource, $ttmWcSource)
Write-Output ("Working-capital investment (source is negative investment): {0}" -f $ttmWorkingCapitalInvestment)
Write-Output ("SBC: {0} + {1} - {2} = {3}" -f $fy2025.SBC, $ytd2026.SBC, $ytd2025.SBC, $ttm.SBC)
Write-Output ("Other identified reinvestment (acquisitions): {0} + {1} - {2} = {3}" -f $fy2025.Acquisitions, $ytd2026.Acquisitions, $ytd2025.Acquisitions, $ttm.Acquisitions)
Write-Output ("Owner cash flow: NI {0} + D&A {1} - capex {2} - WC investment ({3}) - acquisitions {4} + net borrowing {5} = {6}" -f $ttm.NetIncome, $ttm.DA, $ttmCapex, $ttmWorkingCapitalInvestment, $ttm.Acquisitions, $ttmNetBorrowing, $ttmOwnerCashFlow)
Write-Output ("TTM interest income embedded in net income: 45,231 + 36,068 - 33,635 = {0}; remove its after-tax amount if excess assets are valued separately" -f $ttmInterestIncome)

Write-Output ''
Write-Output 'TTM ratios:'
Write-Output ("Gross margin: {0:N2}%" -f (Pct $ttm.GrossProfit $ttm.Revenue))
Write-Output ("Operating margin: {0:N2}%" -f (Pct $ttm.OperatingIncome $ttm.Revenue))
Write-Output ("Net margin: {0:N2}%" -f (Pct $ttm.NetIncome $ttm.Revenue))
Write-Output ("D&A / revenue: {0:N2}%" -f (Pct $ttm.DA $ttm.Revenue))
Write-Output ("Capex / revenue: {0:N2}%" -f (Pct $ttmCapex $ttm.Revenue))
Write-Output ("Working-capital investment / revenue: {0:N2}%" -f (Pct $ttmWorkingCapitalInvestment $ttm.Revenue))
Write-Output ("SBC / revenue: {0:N2}%" -f (Pct $ttm.SBC $ttm.Revenue))
Write-Output ("Owner cash flow / revenue: {0:N2}%" -f (Pct $ttmOwnerCashFlow $ttm.Revenue))

$ttmRevenueMix = [ordered]@{
    Subscription = [decimal]873442 + [decimal]778928 - [decimal]631156
    Advertising = [decimal]79725 + [decimal]62486 - [decimal]59504
    DET = [decimal]42006 + [decimal]31280 - [decimal]31723
    IAP = [decimal]40479 + [decimal]23328 - [decimal]30928
    Other = [decimal]1937 + [decimal]3406 - [decimal]1410
}
$ttmRevenueMixTotal = [decimal]0
Write-Output ''
Write-Output 'TTM revenue mix (USD thousands):'
foreach ($entry in $ttmRevenueMix.GetEnumerator()) {
    $ttmRevenueMixTotal += $entry.Value
    Write-Output ("{0}: {1}; {2:N2}% of TTM revenue" -f $entry.Key, $entry.Value, (Pct $entry.Value $ttm.Revenue))
}
Write-Output ("Revenue-mix check: {0} = TTM revenue {1}" -f $ttmRevenueMixTotal, $ttm.Revenue)

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]250772; GrossProfit=[decimal]181586; OperatingIncome=[decimal]-60007; NetIncome=[decimal]-60135; DA=[decimal]2726; Capex=[decimal]6206; WcSource=[decimal]25410; SBC=[decimal]40804 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]369495; GrossProfit=[decimal]270064; OperatingIncome=[decimal]-65195; NetIncome=[decimal]-59574; DA=[decimal]4870; Capex=[decimal]10124; WcSource=[decimal]35546; SBC=[decimal]73820 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]531109; GrossProfit=[decimal]389004; OperatingIncome=[decimal]-13259; NetIncome=[decimal]16067; DA=[decimal]7095; Capex=[decimal]13684; WcSource=[decimal]35162; SBC=[decimal]95221 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]748024; GrossProfit=[decimal]544379; OperatingIncome=[decimal]62595; NetIncome=[decimal]88574; DA=[decimal]10854; Capex=[decimal]21140; WcSource=[decimal]70758; SBC=[decimal]110477 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]1037589; GrossProfit=[decimal]749457; OperatingIncome=[decimal]135570; NetIncome=[decimal]414065; DA=[decimal]14391; Capex=[decimal]27399; WcSource=[decimal]52997; SBC=[decimal]137437 }
)

Write-Output ''
Write-Output 'Five-year history and ratios (USD thousands; WC investment is negative when WC supplies cash):'
foreach ($row in $history) {
    $wcInvestment = -$row.WcSource
    Write-Output ("{0}: revenue {1}; gross {2:N2}%; operating {3:N2}%; net {4:N2}%; D&A {5:N2}%; capex {6:N2}%; WC investment {7:N2}%; SBC {8:N2}%" -f
        $row.Year,
        $row.Revenue,
        (Pct $row.GrossProfit $row.Revenue),
        (Pct $row.OperatingIncome $row.Revenue),
        (Pct $row.NetIncome $row.Revenue),
        (Pct $row.DA $row.Revenue),
        (Pct $row.Capex $row.Revenue),
        (Pct $wcInvestment $row.Revenue),
        (Pct $row.SBC $row.Revenue))
}

# Unit-economics approximations. Paid subscriber figures are millions.
$paid2024Start = [decimal]6.6
$paid2024End = [decimal]9.5
$paid2025End = [decimal]12.2
$avgPaid2024 = ($paid2024Start + $paid2024End) / [decimal]2
$avgPaid2025 = ($paid2024End + $paid2025End) / [decimal]2
$subRevenue2024Millions = [decimal]607.531
$subRevenue2025Millions = [decimal]873.442
$subBookings2024Millions = [decimal]730.737
$subBookings2025Millions = [decimal]996.300

Write-Output ''
Write-Output 'Approximate subscription unit economics (linear year-end midpoint; USD per average paid account):'
Write-Output ("2024 average paid accounts: {0:N3}m; subscription revenue/account: USD {1:N2}; subscription bookings/account: USD {2:N2}" -f $avgPaid2024, ($subRevenue2024Millions / $avgPaid2024), ($subBookings2024Millions / $avgPaid2024))
Write-Output ("2025 average paid accounts: {0:N3}m; subscription revenue/account: USD {1:N2}; subscription bookings/account: USD {2:N2}" -f $avgPaid2025, ($subRevenue2025Millions / $avgPaid2025), ($subBookings2025Millions / $avgPaid2025))

# September 30, 2026 operating working capital and liquid excess assets.
$ar = [decimal]142056
$deferredCosts = [decimal]106188
$prepaids = [decimal]29582
$deferredRevenue = [decimal]513567
$accountsPayable = [decimal]13740
$accruedLiabilities = [decimal]70536
$operatingWorkingCapital = $ar + $deferredCosts + $prepaids - $deferredRevenue - $accountsPayable - $accruedLiabilities

$cashAndMarketableCarrying = [decimal]1482621
$allFinancialAssetsFairValue = [decimal]1482597
$minimumOperatingLiquidity = [decimal]250000
$safeInvestment = [decimal]1400
$restrictedCashExcluded = [decimal]2735
$q3Revenue = [decimal]309007
$q3OperatingIncome = [decimal]24196
$q3SBC = [decimal]47477
$q3DA = [decimal]4280
$q3CashLikeOperatingCosts = $q3Revenue - $q3OperatingIncome - $q3SBC - $q3DA
$cashAndMarketableFairValue = $allFinancialAssetsFairValue - $safeInvestment
$excessLiquid = $cashAndMarketableFairValue - $minimumOperatingLiquidity
$excessAssetsIncludingSafe = $excessLiquid + $safeInvestment

Write-Output ''
Write-Output 'September 30, 2026 balance-sheet derivations (USD thousands):'
Write-Output ("Operating working capital: AR {0} + deferred costs {1} + prepaids {2} - deferred revenue {3} - AP {4} - accrued liabilities {5} = {6}" -f $ar, $deferredCosts, $prepaids, $deferredRevenue, $accountsPayable, $accruedLiabilities, $operatingWorkingCapital)
Write-Output ("Q3 cash-like operating-cost reference: revenue {0} - operating income {1} - SBC {2} - D&A {3} = {4}" -f $q3Revenue, $q3OperatingIncome, $q3SBC, $q3DA, $q3CashLikeOperatingCosts)
Write-Output ("Cash and marketable securities at carrying amount: {0}; at fair value excluding SAFE: {1} - {2} = {3}" -f $cashAndMarketableCarrying, $allFinancialAssetsFairValue, $safeInvestment, $cashAndMarketableFairValue)
Write-Output ("Excess liquid assets at fair value: {0} - judged operating minimum {1} = {2}" -f $cashAndMarketableFairValue, $minimumOperatingLiquidity, $excessLiquid)
Write-Output ("Excess assets including SAFE at carrying value: {0} + {1} = {2}; restricted cash excluded: {3}" -f $excessLiquid, $safeInvestment, $excessAssetsIncludingSafe, $restrictedCashExcluded)

# TTM unusual-item rollforwards, where comparable filing disclosure exists.
$ttmAcquisitionCosts = [decimal]4847 + [decimal]257 - [decimal]4794
$ttmEarnoutExpense = [decimal]818 + [decimal]1059 - [decimal]465
$ttmImpairment = [decimal]0 + [decimal]2134 - [decimal]0
$estimatedResidualTaxBenefit = [decimal]256700 - [decimal]222700
$ttmProposedSettlementCharges = [decimal]5500
$ttmPerformanceBonusAccrual = [decimal]11400
$ttmFounderAwardExpenseReversal = [decimal]-8200

Write-Output ''
Write-Output 'TTM unusual-item rollforwards (USD thousands):'
Write-Output ("Acquisition transaction/integration expense: 4,847 + 257 - 4,794 = {0}" -f $ttmAcquisitionCosts)
Write-Output ("Earnout expense: 818 + 1,059 - 465 = {0}" -f $ttmEarnoutExpense)
Write-Output ("Impairment expense: 0 + 2,134 - 0 = {0}" -f $ttmImpairment)
Write-Output ("Estimated residual one-time tax benefit: 256,700 - 222,700 = {0} (rounded disclosure; estimate only)" -f $estimatedResidualTaxBenefit)
Write-Output ("Proposed legal-settlement charges disclosed in 9M2026 G&A: {0}" -f $ttmProposedSettlementCharges)
Write-Output ("Company-wide Q4-DAU performance-bonus accrual recognized in Q3 2026: {0}" -f $ttmPerformanceBonusAccrual)
Write-Output ("Founder Award modification expense reversal (income benefit): {0}" -f $ttmFounderAwardExpenseReversal)

# Latest management share-count bridge, millions of shares.
$basicSharesSep2026 = [decimal]47.1
$founderAwardEffect = [decimal]0.6
$optionsEffect = [decimal]0.4
$rsuEffect = [decimal]2.6
$roundedComponentsTotal = $basicSharesSep2026 + $founderAwardEffect + $optionsEffect + $rsuEffect
$reportedDilutedShares = [decimal]50.8
Write-Output ''
Write-Output ("Management fully diluted share bridge at September 30, 2026 (millions): rounded components {0} + {1} + {2} + {3} = {4}; management-reported total using unrounded inputs = {5}" -f $basicSharesSep2026, $founderAwardEffect, $optionsEffect, $rsuEffect, $roundedComponentsTotal, $reportedDilutedShares)
