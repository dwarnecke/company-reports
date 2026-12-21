$ErrorActionPreference = 'Stop'

# Klarna FY25 20-F and Q3 2026 interim report Notes 9, 14, 15 and 18.
$ordinaryEnd2024 = [decimal]365296572
$ordinaryEnd2025 = [decimal]377507910
$ordinarySep2026 = [decimal]380350154
$parentRsus = [decimal]3695727
$parentWarrantsAndOptions = [decimal]30663423
$classCOptions = [decimal]27808823
$legacyRsuOrdinaryEquivalent = [decimal]1994972
$subsidiaryWarrantOrdinaryEquivalent = [decimal]24452652
$warehouseLimitUsdMillions = [decimal]1600
$warehouseDrawUsdMillions = [decimal]569
$cashUsdMillions = [decimal]3536
$debtSecuritiesUsdMillions = [decimal]2796
$balanceSheetBorrowings = [decimal]1728
$derivativeLiabilitiesInBorrowings = [decimal]73
$parentNetIncome = [decimal[]]@(-119, -294, 3)
$parentEquityPeriodEnd = [decimal[]]@(2363, 2507, 2086, 2192)
$priorSeptemberParentEquity = [decimal]2449
$operatingIncome = [decimal[]]@(-21, -230)
$fundingCosts = [decimal[]]@(734, 667)
$cashInterest = [decimal[]]@(335, 425)

$parentRsuDiluted = $ordinarySep2026 + $parentRsus
$includingConditionalLegacyRsus = $parentRsuDiluted + $legacyRsuOrdinaryEquivalent
$classCOrdinaryEquivalent = $classCOptions / [decimal]2
$grossParentOrdinaryEquivalent = $parentRsuDiluted + $parentWarrantsAndOptions + $classCOrdinaryEquivalent
$grossAllOrdinaryEquivalent = $grossParentOrdinaryEquivalent + $legacyRsuOrdinaryEquivalent + $subsidiaryWarrantOrdinaryEquivalent
"Parent RSU-adjusted shares: $parentRsuDiluted"
"Including legacy RSUs on exchange: $includingConditionalLegacyRsus"
"Gross all awards, parent ordinary equivalents: $grossParentOrdinaryEquivalent"
"Gross all awards, including subsidiary ordinary equivalents: $grossAllOrdinaryEquivalent"
"Warehouse headline headroom, conditional: $($warehouseLimitUsdMillions - $warehouseDrawUsdMillions)"
"Cash and securities: $($cashUsdMillions + $debtSecuritiesUsdMillions)"
"Borrowings excluding derivatives: $($balanceSheetBorrowings - $derivativeLiabilitiesInBorrowings)"
"Ordinary shares FY25 change: $($ordinaryEnd2025 / $ordinaryEnd2024 - [decimal]1)"
"Ordinary shares 9M26 change: $($ordinarySep2026 / $ordinaryEnd2025 - [decimal]1)"
for ($i = 0; $i -lt $fundingCosts.Count; $i++) {
    "TTM, FY25 index $i | Accrual funding-cost coverage: $(($operatingIncome[$i] + $fundingCosts[$i]) / $fundingCosts[$i]) | cash-interest proxy: $(($operatingIncome[$i] + $cashInterest[$i]) / $cashInterest[$i])"
}
"TTM parent ROE: $($parentNetIncome[0] / (($parentEquityPeriodEnd[0] + $priorSeptemberParentEquity) / [decimal]2))"
"FY25 parent ROE: $($parentNetIncome[1] / (($parentEquityPeriodEnd[1] + $parentEquityPeriodEnd[2]) / [decimal]2))"
"FY24 parent ROE: $($parentNetIncome[2] / (($parentEquityPeriodEnd[2] + $parentEquityPeriodEnd[3]) / [decimal]2))"
