$ErrorActionPreference = 'Stop'

# CoreWeave, Inc. (CRWV) weigh-stage checks.
# Units are USD millions unless stated. Percentages are percentage points.
$ValuationDate = [datetimeoffset]'2026-11-09T16:11:27-06:00'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

# Sanity test before using decimal arithmetic.
$known = ([decimal]7 / [decimal]4) + [decimal]0.25
if ($known -ne [decimal]2.00) { throw 'Decimal arithmetic sanity check failed.' }

# Research-stage TTM baseline and owner-cash bridge.
$ttmRevenue = [decimal]7590
$ttmNetIncomeCommon = [decimal]-1928
$ttmDA = [decimal]3991
$ttmCashCapex = [decimal]20566
$ttmWorkingCapitalInvestment = [decimal]-3346
$ttmOtherIdentifiedReinvestment = [decimal]842
$ttmNetBorrowing = [decimal]17137
$ttmInterestExpenseNet = [decimal]1874

$ownerCashBeforeOtherReinvestment = $ttmNetIncomeCommon + $ttmDA - $ttmCashCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing
$ownerCashAfterAllIdentifiedReinvestment = $ownerCashBeforeOtherReinvestment - $ttmOtherIdentifiedReinvestment
$ownerCashPreFinancingBeforeOtherReinvestment = $ownerCashBeforeOtherReinvestment - $ttmNetBorrowing
$ownerCashPreFinancingAfterAllIdentifiedReinvestment = $ownerCashAfterAllIdentifiedReinvestment - $ttmNetBorrowing

# Latest operating and financing observations used to calibrate the outcome judgments.
$q2ActivePowerGW = [decimal]1.5
$augustContractedPowerGW = [decimal]4.2
$contractedNotActiveGW = $augustContractedPowerGW - $q2ActivePowerGW
$nonGpuArr = [decimal]400                 # management said "exceeds" this value
$managedInferenceBookedArr = [decimal]100 # management said "more than" this value
$exitArrGuidanceMidpoint = ([decimal]18500 + [decimal]19500) / [decimal]2
$openAiMarchCommitment = [decimal]11900
$openAiSeptemberCommitment = [decimal]6500
$openAiDisclosedCommitments = $openAiMarchCommitment + $openAiSeptemberCommitment

$juneDebtPrincipal = [decimal]35551
$augustDdtlDraw = [decimal]1200
$augustRevolverDraw = [decimal]1200
$septemberConvertiblePrincipal = [decimal]4200
$proFormaDebtPrincipalBeforeUndisclosedRepayments = $juneDebtPrincipal + $augustDdtlDraw + $augustRevolverDraw + $septemberConvertiblePrincipal
$juneLeaseLiabilities = [decimal]16319
$debtPlusLeaseLiabilities = $proFormaDebtPrincipalBeforeUndisclosedRepayments + $juneLeaseLiabilities
$remaining2026PrincipalMaturities = [decimal]4413
$year2027PrincipalMaturities = [decimal]6184
$nearTermMaturities = $remaining2026PrincipalMaturities + $year2027PrincipalMaturities

# Subjective probabilities chosen from primary evidence, not market prices or outside estimates.
$probabilities = [ordered]@{
    O1_PlatformBreakout = [decimal]0.15
    O2_CapacityCompounder = [decimal]0.40
    O3_ContractHarvest = [decimal]0.23
    O4_DeliveryImpairment = [decimal]0.14
    O5_CapitalRestructuring = [decimal]0.08
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}
$noRestructuringProbability = [decimal]1 - $probabilities.O5_CapitalRestructuring
$cleanOperatingProbability = $probabilities.O1_PlatformBreakout + $probabilities.O2_CapacityCompounder + $probabilities.O3_ContractHarvest

# Judgment ranges for owner-cash margin by period group. These are sizing inputs for the
# later model, not DCF schedules. Owner cash follows the required bridge and includes net borrowing.
$ownerCashMarginRanges = @(
    [pscustomobject]@{ ID='O1'; Periods='P1-P3'; Low=[decimal]0;   High=[decimal]5  },
    [pscustomobject]@{ ID='O1'; Periods='P4-P6'; Low=[decimal]10;  High=[decimal]18 },
    [pscustomobject]@{ ID='O1'; Periods='P7-P10';Low=[decimal]15;  High=[decimal]22 },
    [pscustomobject]@{ ID='O2'; Periods='P1-P3'; Low=[decimal]-2;  High=[decimal]4  },
    [pscustomobject]@{ ID='O2'; Periods='P4-P6'; Low=[decimal]4;   High=[decimal]10 },
    [pscustomobject]@{ ID='O2'; Periods='P7-P10';Low=[decimal]8;   High=[decimal]14 },
    [pscustomobject]@{ ID='O3'; Periods='P1-P3'; Low=[decimal]0;   High=[decimal]8  },
    [pscustomobject]@{ ID='O3'; Periods='P4-P6'; Low=[decimal]-5;  High=[decimal]5  },
    [pscustomobject]@{ ID='O3'; Periods='P7-P10';Low=[decimal]-8;  High=[decimal]2  },
    [pscustomobject]@{ ID='O4'; Periods='P1-P3'; Low=[decimal]-30; High=[decimal]-10},
    [pscustomobject]@{ ID='O4'; Periods='P4-P6'; Low=[decimal]-15; High=[decimal]0  },
    [pscustomobject]@{ ID='O4'; Periods='P7-P10';Low=[decimal]-5;  High=[decimal]2  }
)

Write-Output ('Valuation date/time: {0}' -f $ValuationDate.ToString('o'))
Write-Output ('Decimal sanity test: 7 / 4 + 0.25 = {0}' -f $known)
Write-Output ''
Write-Output 'CURRENT OWNER-CASH BRIDGE (TTM, USD millions)'
Write-Output ('NI common {0} + D&A {1} - capex {2} - WC investment ({3}) + net borrowing {4} = {5}' -f $ttmNetIncomeCommon,$ttmDA,$ttmCashCapex,$ttmWorkingCapitalInvestment,$ttmNetBorrowing,$ownerCashBeforeOtherReinvestment)
Write-Output ('Less identified other reinvestment {0} = {1}; margin {2:N4}%' -f $ttmOtherIdentifiedReinvestment,$ownerCashAfterAllIdentifiedReinvestment,(Pct $ownerCashAfterAllIdentifiedReinvestment $ttmRevenue))
Write-Output ('Pre-financing owner cash before other reinvestment {0}; margin {1:N4}%' -f $ownerCashPreFinancingBeforeOtherReinvestment,(Pct $ownerCashPreFinancingBeforeOtherReinvestment $ttmRevenue))
Write-Output ('Pre-financing owner cash after all identified reinvestment {0}; margin {1:N4}%' -f $ownerCashPreFinancingAfterAllIdentifiedReinvestment,(Pct $ownerCashPreFinancingAfterAllIdentifiedReinvestment $ttmRevenue))
Write-Output ('TTM net interest/revenue: {0:N4}%' -f (Pct $ttmInterestExpenseNet $ttmRevenue))
Write-Output ''
Write-Output 'CALIBRATION CROSS-CHECKS'
Write-Output ('Contracted but not active power: {0} - {1} = {2:N1} GW' -f $augustContractedPowerGW,$q2ActivePowerGW,$contractedNotActiveGW)
Write-Output ('Non-GPU ARR floor / exit ARR guidance midpoint: {0:N4}%' -f (Pct $nonGpuArr $exitArrGuidanceMidpoint))
Write-Output ('Managed-inference booked ARR floor / exit ARR guidance midpoint: {0:N4}%' -f (Pct $managedInferenceBookedArr $exitArrGuidanceMidpoint))
Write-Output ('Two separately disclosed OpenAI commitments: {0} + {1} = {2}' -f $openAiMarchCommitment,$openAiSeptemberCommitment,$openAiDisclosedCommitments)
Write-Output ('Pro-forma debt principal before undisclosed repayments: {0}' -f $proFormaDebtPrincipalBeforeUndisclosedRepayments)
Write-Output ('Pro-forma debt principal + June lease liabilities: {0}' -f $debtPlusLeaseLiabilities)
Write-Output ('June maturity schedule, remaining 2026 + 2027: {0} + {1} = {2}' -f $remaining2026PrincipalMaturities,$year2027PrincipalMaturities,$nearTermMaturities)
Write-Output ''
Write-Output 'OUTCOME PROBABILITIES'
foreach ($key in $probabilities.Keys) { Write-Output ('{0}: {1}' -f $key,$probabilities[$key]) }
Write-Output ('Sum: {0}; within 1e-9 of 1: {1}' -f $probabilitySum,([math]::Abs([double]($probabilitySum - [decimal]1)) -le 1e-9))
Write-Output ('P(O4 | no O5): {0:N4}%' -f (Pct $probabilities.O4_DeliveryImpairment $noRestructuringProbability))
Write-Output ('Clean operating branch O1+O2+O3: {0}' -f $cleanOperatingProbability)
Write-Output ('P(O1 | clean operating): {0:N4}%' -f (Pct $probabilities.O1_PlatformBreakout $cleanOperatingProbability))
Write-Output ('P(O2 | clean operating): {0:N4}%' -f (Pct $probabilities.O2_CapacityCompounder $cleanOperatingProbability))
Write-Output ('P(O3 | clean operating): {0:N4}%' -f (Pct $probabilities.O3_ContractHarvest $cleanOperatingProbability))
Write-Output ''
Write-Output 'OWNER-CASH MARGIN JUDGMENT RANGES'
foreach ($r in $ownerCashMarginRanges) {
    Write-Output ('{0} {1}: {2}% to {3}%' -f $r.ID,$r.Periods,$r.Low,$r.High)
}
Write-Output 'O5: <=0% before the restructuring trigger; 0% thereafter to existing common absent a recovery assigned in the model stage.'
Write-Output ''
Write-Output 'PERIOD-END TEST DATES'
1..10 | ForEach-Object {
    Write-Output ('P{0}: {1:yyyy-MM-dd}' -f $_,$ValuationDate.Date.AddYears($_))
}
