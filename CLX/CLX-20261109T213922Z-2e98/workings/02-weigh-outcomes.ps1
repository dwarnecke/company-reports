# CLX weigh-stage calculations
# Valuation date: 2026-11-09
# All rates are decimals. Amounts are USD millions unless stated otherwise.

$knownA = [decimal]2
$knownB = [decimal]3

$valuationDate = [datetime]'2026-11-09'

# Research-stage TTM baseline.
$ttmRevenue = [decimal]7196
$ttmNetIncomeCommon = [decimal]677
$ttmDA = [decimal]265
$ttmCapex = [decimal]209
$ttmWorkingCapitalInvestment = [decimal]-64
$ttmEarningsBeforeTax = [decimal]791 + [decimal]207 - [decimal]107
$ttmInterestExpense = [decimal]130 + [decimal]52 - [decimal]23
$debtAt20260930 = [decimal]5158
$cashAt20260930 = [decimal]184

# Subjective unconditional probabilities, chosen from the evidence before summing.
$probabilities = [ordered]@{
    HYG = [decimal]'0.23' # ProCare platform
    RES = [decimal]'0.45' # Branded resilience
    GOJ = [decimal]'0.15' # GOJO overhang
    ERO = [decimal]'0.15' # Brand erosion
    FIN = [decimal]'0.02' # Financing break
}

# Representative steady-state owner-cash margins. These are judgmental centers
# used only to size the outcomes; the model stage will build annual schedules.
# Bridge: normalized common NI + D&A - capex - WC investment - other
# reinvestment + net borrowing, all as percentages of sales.
$economics = [ordered]@{
    HYG = [ordered]@{ NI = [decimal]10.5; DA = [decimal]3.3; Capex = [decimal]3.0; WC = [decimal]0.4; Other = [decimal]0.3; NetBorrowing = [decimal]0.0 }
    RES = [ordered]@{ NI = [decimal]8.5;  DA = [decimal]3.5; Capex = [decimal]3.0; WC = [decimal]0.2; Other = [decimal]0.2; NetBorrowing = [decimal]0.0 }
    GOJ = [ordered]@{ NI = [decimal]6.0;  DA = [decimal]3.8; Capex = [decimal]3.0; WC = [decimal]0.0; Other = [decimal]0.3; NetBorrowing = [decimal]0.0 }
    ERO = [ordered]@{ NI = [decimal]4.0;  DA = [decimal]3.5; Capex = [decimal]3.0; WC = [decimal]-0.2; Other = [decimal]0.2; NetBorrowing = [decimal]0.0 }
}

Write-Output ("Known decimal test: {0} + {1} = {2}" -f $knownA, $knownB, ($knownA + $knownB))
Write-Output ""

$ttmOwnerCashPreAcquisitionFinancing = $ttmNetIncomeCommon + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment
$ttmOwnerCashMargin = $ttmOwnerCashPreAcquisitionFinancing / $ttmRevenue
Write-Output ("TTM diagnostic before acquisition reinvestment and financing: {0} + {1} - {2} - ({3}) = {4}" -f $ttmNetIncomeCommon, $ttmDA, $ttmCapex, $ttmWorkingCapitalInvestment, $ttmOwnerCashPreAcquisitionFinancing)
Write-Output ("TTM diagnostic margin: {0:P2}" -f $ttmOwnerCashMargin)
$simpleTtmEbitda = $ttmEarningsBeforeTax + $ttmInterestExpense + $ttmDA
$simpleGrossLeverage = $debtAt20260930 / $simpleTtmEbitda
$simpleNetLeverage = ($debtAt20260930 - $cashAt20260930) / $simpleTtmEbitda
$simpleInterestCoverage = $simpleTtmEbitda / $ttmInterestExpense
Write-Output ("Simple TTM EBITDA diagnostic: EBT {0} + interest {1} + D&A {2} = {3}" -f $ttmEarningsBeforeTax, $ttmInterestExpense, $ttmDA, $simpleTtmEbitda)
Write-Output ("Simple gross debt / TTM EBITDA: {0:N2}x" -f $simpleGrossLeverage)
Write-Output ("Simple net debt / TTM EBITDA: {0:N2}x" -f $simpleNetLeverage)
Write-Output ("Simple TTM EBITDA / interest: {0:N2}x" -f $simpleInterestCoverage)
Write-Output "These diagnostics are not the covenant-defined ratios, which include contractual adjustments."
Write-Output ""

$probabilitySum = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probabilitySum += $probabilities[$id]
    Write-Output ("Probability {0}: {1:P2}" -f $id, $probabilities[$id])
}
Write-Output ("Probability sum: {0} (distance from 1 = {1})" -f $probabilitySum, [math]::Abs([double]($probabilitySum - [decimal]1)))
Write-Output ""

Write-Output "Named twelve-month periods from the valuation date:"
for ($period = 1; $period -le 10; $period++) {
    $start = $valuationDate.AddYears($period - 1)
    $end = $valuationDate.AddYears($period)
    Write-Output ("P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $period, $start, $end)
}
Write-Output ""

Write-Output "Representative steady-state owner-cash bridges (% of sales):"
foreach ($id in $economics.Keys) {
    $e = $economics[$id]
    $margin = $e.NI + $e.DA - $e.Capex - $e.WC - $e.Other + $e.NetBorrowing
    Write-Output ("{0}: {1} + {2} - {3} - {4} - {5} + {6} = {7}%" -f $id, $e.NI, $e.DA, $e.Capex, $e.WC, $e.Other, $e.NetBorrowing, $margin)
}

# Illustrate the temporary effect of net debt repayment for the two solvent
# deleveraging paths. Repayment is negative net borrowing in the policy bridge.
$hygEarly = $economics.HYG.NI + $economics.HYG.DA - $economics.HYG.Capex - $economics.HYG.WC - $economics.HYG.Other + [decimal]-1.5
$resEarly = $economics.RES.NI + $economics.RES.DA - $economics.RES.Capex - $economics.RES.WC - $economics.RES.Other + [decimal]-0.7
Write-Output ""
Write-Output ("HYG P1-P3 illustration with net borrowing -1.5%: {0}% owner-cash margin" -f $hygEarly)
Write-Output ("RES P1-P4 illustration with net borrowing -0.7%: {0}% owner-cash margin" -f $resEarly)
