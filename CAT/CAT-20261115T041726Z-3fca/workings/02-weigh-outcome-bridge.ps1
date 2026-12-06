# Caterpillar Stage 02 (Weigh): reference owner-cash bridge and outcome checks
# All dollar amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic test required by the analytical policy.
$decimalTest = [decimal]'0.1' + [decimal]'0.2'
if ($decimalTest -ne [decimal]'0.3') {
    throw "Decimal arithmetic test failed: expected 0.3, got $decimalTest"
}

# Research-stage trailing-twelve-month baseline at September 30, 2026.
$revenue = [decimal]77773
$commonNetIncome = [decimal]11831
$depreciationAndAmortization = [decimal]2424
$coreCapitalExpenditures = [decimal]2910
$workingCapitalInvestment = [decimal]1220
$grossLeasedEquipmentSpend = [decimal]1658
$combinedLeasedAssetAndPpeDisposalProceeds = [decimal]937
$netFinanceReceivableInvestment = [decimal]1613
$netBorrowing = [decimal]4022

# TTM one-off normalization. The 23% rate is Caterpillar's 2026 guidance.
$taxRate = [decimal]'0.23'
$restructuring = [decimal]603
$divestitureLossNoTaxBenefit = [decimal]139
$pensionMarkToMarketGain = [decimal]294
$ieepaTariffRefund = [decimal]520

$afterTaxRestructuring = $divestitureLossNoTaxBenefit + (($restructuring - $divestitureLossNoTaxBenefit) * (1 - $taxRate))
$afterTaxPensionGain = $pensionMarkToMarketGain * (1 - $taxRate)
$afterTaxTariffRefund = $ieepaTariffRefund * (1 - $taxRate)
$normalizedNetIncome = $commonNetIncome + $afterTaxRestructuring - $afterTaxPensionGain - $afterTaxTariffRefund

# The filing combines leased-equipment and PP&E disposal proceeds, so this is a
# mixed proxy rather than a pure leased-equipment reinvestment measure.
$mixedNetLeasedAndPpeReinvestment = $grossLeasedEquipmentSpend - $combinedLeasedAssetAndPpeDisposalProceeds
$otherIdentifiedReinvestment = $mixedNetLeasedAndPpeReinvestment + $netFinanceReceivableInvestment

$ownerCash = $normalizedNetIncome + $depreciationAndAmortization - $coreCapitalExpenditures - $workingCapitalInvestment - $otherIdentifiedReinvestment + $netBorrowing
$ownerCashMargin = $ownerCash / $revenue
$ownerCashWithoutNetBorrowing = $ownerCash - $netBorrowing
$ownerCashMarginWithoutNetBorrowing = $ownerCashWithoutNetBorrowing / $revenue

# Unconditional subjective probabilities selected from primary evidence.
$probabilities = [ordered]@{
    O1 = [decimal]'0.36' # Power-led expansion
    O2 = [decimal]'0.20' # Synchronized buildout
    O3 = [decimal]'0.25' # Machine-cycle reset
    O4 = [decimal]'0.13' # Capacity overhang
    O5 = [decimal]'0.05' # Aftermarket erosion
    O6 = [decimal]'0.01' # Funding break
}

$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) {
    $probabilitySum += $probability
}
if ($probabilitySum -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00; got $probabilitySum"
}

# Judgmental owner-cash margin boundaries for the next stage. These are not
# DCF schedules or company guidance; they size each causal path against the
# derived TTM reference above.
$outcomeMargins = @(
    [pscustomobject]@{ ID='O1'; Name='Power-led expansion'; EarlyLow=[decimal]'0.11'; EarlyHigh=[decimal]'0.14'; MatureLow=[decimal]'0.13'; MatureHigh=[decimal]'0.16' }
    [pscustomobject]@{ ID='O2'; Name='Synchronized buildout'; EarlyLow=[decimal]'0.10'; EarlyHigh=[decimal]'0.14'; MatureLow=[decimal]'0.14'; MatureHigh=[decimal]'0.17' }
    [pscustomobject]@{ ID='O3'; Name='Machine-cycle reset'; EarlyLow=[decimal]'0.06'; EarlyHigh=[decimal]'0.10'; MatureLow=[decimal]'0.10'; MatureHigh=[decimal]'0.13' }
    [pscustomobject]@{ ID='O4'; Name='Capacity overhang'; EarlyLow=[decimal]'0.01'; EarlyHigh=[decimal]'0.07'; MatureLow=[decimal]'0.08'; MatureHigh=[decimal]'0.11' }
    [pscustomobject]@{ ID='O5'; Name='Aftermarket erosion'; EarlyLow=[decimal]'0.08'; EarlyHigh=[decimal]'0.11'; MatureLow=[decimal]'0.07'; MatureHigh=[decimal]'0.10' }
    [pscustomobject]@{ ID='O6'; Name='Funding break'; EarlyLow=[decimal]'-0.08'; EarlyHigh=[decimal]'0.00'; MatureLow=[decimal]'0.04'; MatureHigh=[decimal]'0.08' }
)

"Decimal test: {0}" -f $decimalTest
"After-tax restructuring add-back: {0:N2}" -f $afterTaxRestructuring
"After-tax pension-gain subtraction: {0:N2}" -f $afterTaxPensionGain
"After-tax IEEPA-refund subtraction: {0:N2}" -f $afterTaxTariffRefund
"Normalized TTM common net income: {0:N2}" -f $normalizedNetIncome
"Mixed net leased-equipment/PP&E reinvestment proxy: {0:N2}" -f $mixedNetLeasedAndPpeReinvestment
"Other identified reinvestment: {0:N2}" -f $otherIdentifiedReinvestment
"TTM owner cash with reported net borrowing: {0:N2}" -f $ownerCash
"TTM owner-cash margin with reported net borrowing: {0:P4}" -f $ownerCashMargin
"TTM owner cash with zero net borrowing: {0:N2}" -f $ownerCashWithoutNetBorrowing
"TTM owner-cash margin with zero net borrowing: {0:P4}" -f $ownerCashMarginWithoutNetBorrowing
"Probability sum: {0:N9}" -f $probabilitySum
""
"Outcome probability and owner-cash margin boundaries:"
foreach ($row in $outcomeMargins) {
    "{0} | {1} | p={2:P0} | early={3:P0}-{4:P0} | mature={5:P0}-{6:P0}" -f $row.ID, $row.Name, $probabilities[$row.ID], $row.EarlyLow, $row.EarlyHigh, $row.MatureLow, $row.MatureHigh
}
