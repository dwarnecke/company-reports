# NVIDIA Stage 02 (Weigh): probability and owner-cash-margin checks
# Valuation date: 2026-11-09
# All monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known arithmetic test required by the analytical policy.
$known = ([decimal]10 + [decimal]5) / [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
Write-Output "Known calculation: (10 + 5) / 3 = $known [PASS]"

# Research-stage TTM inputs.
[decimal]$revenue = 302970
[decimal]$netIncome = 192880
[decimal]$equityGainsPreTax = 30552
[decimal]$dAndA = 3687
[decimal]$cashCapex = 7474
[decimal]$workingCapitalInvestment = 40745
[decimal]$otherReinvestment = 15944
[decimal]$netBorrowing = 24896

# NVIDIA did not disclose the item-specific tax on equity gains. The 16%-18%
# range is the company's FY2027 tax-rate guidance and is used only as a labeled
# judgment range to remove the gains from the operating cash-flow anchor.
[decimal]$taxLow = 0.16
[decimal]$taxHigh = 0.18

function Get-NormalizedOwnerCash([decimal]$taxRate, [decimal]$borrowing) {
    $afterTaxEquityGain = $equityGainsPreTax * ([decimal]1 - $taxRate)
    $normalizedNetIncome = $netIncome - $afterTaxEquityGain
    $ownerCash = $normalizedNetIncome + $dAndA - $cashCapex - $workingCapitalInvestment - $otherReinvestment + $borrowing
    [pscustomobject]@{
        TaxRate = $taxRate
        AfterTaxEquityGainRemoved = $afterTaxEquityGain
        NormalizedNetIncome = $normalizedNetIncome
        NetBorrowing = $borrowing
        OwnerCash = $ownerCash
        OwnerCashMargin = $ownerCash / $revenue
    }
}

$reportedBridge = $netIncome + $dAndA - $cashCapex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
$reportedBridgeMargin = $reportedBridge / $revenue
$withDebtLowTax = Get-NormalizedOwnerCash -taxRate $taxLow -borrowing $netBorrowing
$withDebtHighTax = Get-NormalizedOwnerCash -taxRate $taxHigh -borrowing $netBorrowing
$debtNeutralLowTax = Get-NormalizedOwnerCash -taxRate $taxLow -borrowing 0
$debtNeutralHighTax = Get-NormalizedOwnerCash -taxRate $taxHigh -borrowing 0

Write-Output ''
Write-Output 'TTM owner-cash anchor'
Write-Output ("Unnormalized bridge: {0:N0}; margin {1:P2}" -f $reportedBridge, $reportedBridgeMargin)
Write-Output ("Normalized, including TTM net borrowing, tax 16%-18%: {0:N0} to {1:N0}; margin {2:P2} to {3:P2}" -f $withDebtLowTax.OwnerCash, $withDebtHighTax.OwnerCash, $withDebtLowTax.OwnerCashMargin, $withDebtHighTax.OwnerCashMargin)
Write-Output ("Normalized, debt-neutral, tax 16%-18%: {0:N0} to {1:N0}; margin {2:P2} to {3:P2}" -f $debtNeutralLowTax.OwnerCash, $debtNeutralHighTax.OwnerCash, $debtNeutralLowTax.OwnerCashMargin, $debtNeutralHighTax.OwnerCashMargin)

# Unconditional subjective judgments selected directly from the primary-evidence
# assessment. They are not empirical frequencies and are not rescaled.
$outcomes = @(
    [pscustomobject]@{ Id = 'O1'; Name = 'Platform compounds'; Probability = [decimal]0.320 }
    [pscustomobject]@{ Id = 'O2'; Name = 'Contested standard'; Probability = [decimal]0.410 }
    [pscustomobject]@{ Id = 'O3'; Name = 'Open-stack displacement'; Probability = [decimal]0.160 }
    [pscustomobject]@{ Id = 'O4'; Name = 'Financed overbuild'; Probability = [decimal]0.105 }
    [pscustomobject]@{ Id = 'O5'; Name = 'Solvency break'; Probability = [decimal]0.005 }
)

[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilityTotal"
}

Write-Output ''
Write-Output 'Outcome probabilities'
$outcomes | ForEach-Object {
    Write-Output ("{0} | {1} | {2:P3}" -f $_.Id, $_.Name, $_.Probability)
}
Write-Output ("Total: {0:N12} [PASS within 1e-9]" -f $probabilityTotal)

# Named twelve-month periods, counted from the day after the valuation date.
$periodStart = [datetime]'2026-11-10'
Write-Output ''
Write-Output 'Partition periods'
for ($period = 1; $period -le 10; $period++) {
    $start = $periodStart.AddYears($period - 1)
    $end = $periodStart.AddYears($period).AddDays(-1)
    Write-Output ("P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $period, $start, $end)
}

# Fixed starting-revenue materiality amounts used in the observable partition.
[decimal]$fivePercentRevenue = $revenue * [decimal]0.05
[decimal]$tenPercentRevenue = $revenue * [decimal]0.10
Write-Output ''
Write-Output 'Starting-revenue materiality anchors'
Write-Output ("5% of TTM revenue: {0:N1}" -f $fivePercentRevenue)
Write-Output ("10% of TTM revenue: {0:N1}" -f $tenPercentRevenue)

Write-Output ''
Write-Output 'All probability, period, materiality, and owner-cash calculations [PASS]'
