# ExxonMobil Holdings Corporation (XOM) weigh-stage calculations
# Valuation date: 2026-11-09
# Units: percentages of revenue unless stated otherwise.
# Purpose: reproduce baseline owner-cash margins, outcome economics, probability sum,
# and the logical exhaustiveness/exclusivity of the ordered partition.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-OwnerCashMargin(
    [decimal]$NetIncome,
    [decimal]$DA,
    [decimal]$Capex,
    [decimal]$WorkingCapitalInvestment,
    [decimal]$OtherReinvestment,
    [decimal]$NetBorrowing
) {
    return $NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing
}

# Required decimal arithmetic test.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal check: 10 / 4 = $known"

# Research-stage TTM baseline, USD millions.
$ttmRevenue = [decimal]388232
$ttmNetIncome = [decimal]40622
$ttmDA = [decimal]29978
$ttmCapex = [decimal]27625
$ttmWCInvestment = [decimal]4369
$ttmOtherReinvestment = [decimal]214
$ttmNetBorrowing = [decimal]-6560
$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$ttmOwnerCashBeforeNetBorrowing = $ttmOwnerCash - $ttmNetBorrowing

Write-Output "`nTTM owner-cash baseline (USD millions)"
Write-Output "Owner cash including net debt repayment = $ttmOwnerCash"
Write-Output "Owner cash before net borrowing/repayment = $ttmOwnerCashBeforeNetBorrowing"
Write-Output ("Margin including net debt repayment = {0:N4}%" -f (($ttmOwnerCash / $ttmRevenue) * 100))
Write-Output ("Margin before net borrowing/repayment = {0:N4}%" -f (($ttmOwnerCashBeforeNetBorrowing / $ttmRevenue) * 100))

# Management's December 2025 normalized 2030 plan cross-check, USD billions.
# This is not adopted as the forecast and is not an owner-cash calculation because the
# company metric excludes working capital/other. It bounds what a full-plan outcome means.
$plan2024NormalizedEarnings = [decimal]24
$plan2024NormalizedCFO = [decimal]47
$plan2030EarningsGrowth = [decimal]25
$plan2030CFOGrowth = [decimal]35
$plan2030CapexLow = [decimal]28
$plan2030CapexHigh = [decimal]32
$plan2030NormalizedEarnings = $plan2024NormalizedEarnings + $plan2030EarningsGrowth
$plan2030NormalizedCFO = $plan2024NormalizedCFO + $plan2030CFOGrowth
$plan2030CapexMid = ($plan2030CapexLow + $plan2030CapexHigh) / [decimal]2
$plan2030CfoLessCapexMid = $plan2030NormalizedCFO - $plan2030CapexMid
Write-Output "`nManagement-plan cross-check (USD billions; non-GAAP, not adopted)"
Write-Output "2030 normalized earnings = $plan2024NormalizedEarnings + $plan2030EarningsGrowth = $plan2030NormalizedEarnings"
Write-Output "2030 normalized CFO excluding WC/other = $plan2024NormalizedCFO + $plan2030CFOGrowth = $plan2030NormalizedCFO"
Write-Output "2030 capex midpoint = ($plan2030CapexLow + $plan2030CapexHigh) / 2 = $plan2030CapexMid"
Write-Output "2030 CFO less capex midpoint, before WC/other and net borrowing = $plan2030CfoLessCapexMid"

# Central through-cycle economics chosen for each outcome. These are judgments, not
# company guidance. P1-3, P4-6 and P7-10 are consecutive twelve-month periods from
# 2026-11-09. Impairments are not normalized by adding them to net income because they
# are already included in D&A. Buybacks and dividends are distributions, not bridge inputs.
$economics = @(
    [pscustomobject]@{ID='O1'; Name='Integrated conversion'; Period='P1-3'; NI=[decimal]10.0; DA=[decimal]7.2; Capex=[decimal]7.4; WC=[decimal]0.5; Other=[decimal]0.2; Borrow=[decimal]0.0}
    [pscustomobject]@{ID='O1'; Name='Integrated conversion'; Period='P4-6'; NI=[decimal]11.5; DA=[decimal]7.0; Capex=[decimal]7.0; WC=[decimal]0.4; Other=[decimal]0.2; Borrow=[decimal]0.0}
    [pscustomobject]@{ID='O1'; Name='Integrated conversion'; Period='P7-10'; NI=[decimal]12.0; DA=[decimal]6.5; Capex=[decimal]6.0; WC=[decimal]0.4; Other=[decimal]0.2; Borrow=[decimal]0.0}

    [pscustomobject]@{ID='O2'; Name='Core asset growth'; Period='P1-3'; NI=[decimal]9.5; DA=[decimal]7.2; Capex=[decimal]7.6; WC=[decimal]0.6; Other=[decimal]0.2; Borrow=[decimal]0.0}
    [pscustomobject]@{ID='O2'; Name='Core asset growth'; Period='P4-6'; NI=[decimal]10.0; DA=[decimal]7.0; Capex=[decimal]7.0; WC=[decimal]0.4; Other=[decimal]0.2; Borrow=[decimal]0.0}
    [pscustomobject]@{ID='O2'; Name='Core asset growth'; Period='P7-10'; NI=[decimal]9.5; DA=[decimal]6.5; Capex=[decimal]6.5; WC=[decimal]0.3; Other=[decimal]0.2; Borrow=[decimal]0.0}

    [pscustomobject]@{ID='O3'; Name='Execution dilution'; Period='P1-3'; NI=[decimal]8.0; DA=[decimal]7.5; Capex=[decimal]8.5; WC=[decimal]0.6; Other=[decimal]0.3; Borrow=[decimal]0.5}
    [pscustomobject]@{ID='O3'; Name='Execution dilution'; Period='P4-6'; NI=[decimal]7.5; DA=[decimal]7.5; Capex=[decimal]8.0; WC=[decimal]0.4; Other=[decimal]0.3; Borrow=[decimal]0.0}
    [pscustomobject]@{ID='O3'; Name='Execution dilution'; Period='P7-10'; NI=[decimal]7.0; DA=[decimal]7.0; Capex=[decimal]7.0; WC=[decimal]0.2; Other=[decimal]0.3; Borrow=[decimal]0.0}

    [pscustomobject]@{ID='O4'; Name='Transition displacement'; Period='P1-3'; NI=[decimal]6.5; DA=[decimal]7.8; Capex=[decimal]8.5; WC=[decimal]0.3; Other=[decimal]0.4; Borrow=[decimal]1.0}
    [pscustomobject]@{ID='O4'; Name='Transition displacement'; Period='P4-6'; NI=[decimal]4.5; DA=[decimal]8.5; Capex=[decimal]9.5; WC=[decimal]-0.2; Other=[decimal]1.0; Borrow=[decimal]1.0}
    [pscustomobject]@{ID='O4'; Name='Transition displacement'; Period='P7-10'; NI=[decimal]3.0; DA=[decimal]8.0; Capex=[decimal]8.0; WC=[decimal]-0.5; Other=[decimal]1.5; Borrow=[decimal]0.5}

    [pscustomobject]@{ID='O5'; Name='Sovereign rupture'; Period='P1-3'; NI=[decimal]6.0; DA=[decimal]8.0; Capex=[decimal]8.5; WC=[decimal]-0.2; Other=[decimal]0.5; Borrow=[decimal]0.5}
    [pscustomobject]@{ID='O5'; Name='Sovereign rupture'; Period='P4-6'; NI=[decimal]7.0; DA=[decimal]7.5; Capex=[decimal]8.0; WC=[decimal]0.0; Other=[decimal]0.4; Borrow=[decimal]0.5}
    [pscustomobject]@{ID='O5'; Name='Sovereign rupture'; Period='P7-10'; NI=[decimal]8.0; DA=[decimal]7.0; Capex=[decimal]7.5; WC=[decimal]0.1; Other=[decimal]0.3; Borrow=[decimal]0.0}

    # O6 shows the pre-filing/pre-restructuring bridge. After common equity is cancelled,
    # per-common owner cash is zero and the model stage must value the recovery waterfall.
    [pscustomobject]@{ID='O6'; Name='Solvency break'; Period='Pre-trigger'; NI=[decimal]-8.0; DA=[decimal]10.0; Capex=[decimal]7.0; WC=[decimal]-1.0; Other=[decimal]1.0; Borrow=[decimal]2.0}
)

Write-Output "`nOutcome owner-cash central margins"
foreach ($row in $economics) {
    $margin = Get-OwnerCashMargin $row.NI $row.DA $row.Capex $row.WC $row.Other $row.Borrow
    Write-Output ("{0} {1} {2}: NI={3:N1}% + D&A={4:N1}% - capex={5:N1}% - WC={6:N1}% - other reinvestment={7:N1}% + net borrowing={8:N1}% = owner cash {9:N1}%" -f $row.ID,$row.Name,$row.Period,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.Borrow,$margin)
}

# Unconditional subjective probabilities, set directly rather than rescaled.
$probabilities = @(
    [pscustomobject]@{ID='O1'; Probability=[decimal]0.24}
    [pscustomobject]@{ID='O2'; Probability=[decimal]0.43}
    [pscustomobject]@{ID='O3'; Probability=[decimal]0.23}
    [pscustomobject]@{ID='O4'; Probability=[decimal]0.065}
    [pscustomobject]@{ID='O5'; Probability=[decimal]0.030}
    [pscustomobject]@{ID='O6'; Probability=[decimal]0.005}
)
$probabilitySum = [decimal]0
foreach ($row in $probabilities) { $probabilitySum += $row.Probability }
Write-Output "`nProbability check"
foreach ($row in $probabilities) { Write-Output ("{0}: {1:P1}" -f $row.ID,$row.Probability) }
Write-Output "Exact probability sum = $probabilitySum"
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) { throw 'Probabilities do not sum to one within 1e-9.' }
$operatingResidual = [decimal]1 - [decimal]0.005 - [decimal]0.030 - [decimal]0.065
$corePass = [decimal]0.24 + [decimal]0.43
$coreFailConditional = [decimal]0.23 / $operatingResidual
$corePassConditional = $corePass / $operatingResidual
$conversionPassConditionalOnCore = [decimal]0.24 / $corePass
$conversionFailConditionalOnCore = [decimal]0.43 / $corePass
Write-Output ("Residual after O6/O5/O4 gates = {0:P4}" -f $operatingResidual)
Write-Output ("Within residual: core test fail={0:P4}; pass={1:P4}" -f $coreFailConditional,$corePassConditional)
Write-Output ("Conditional on core pass: conversion pass={0:P4}; fail={1:P4}" -f $conversionPassConditionalOnCore,$conversionFailConditionalOnCore)

# Ordered final partition. Boolean flags mean:
# S = solvency trigger; R = material sovereign/resource-rights rupture;
# D = structural transition displacement; A = core-asset delivery test passed;
# C = integrated Product Solutions/new-business conversion test passed.
function Get-Outcome([bool]$S,[bool]$R,[bool]$D,[bool]$A,[bool]$C) {
    if ($S) { return 'O6' }
    if ($R) { return 'O5' }
    if ($D) { return 'O4' }
    if (-not $A) { return 'O3' }
    if ($C) { return 'O1' }
    return 'O2'
}

$counts = @{'O1'=0;'O2'=0;'O3'=0;'O4'=0;'O5'=0;'O6'=0}
$combinationCount = 0
foreach ($S in @($false,$true)) {
    foreach ($R in @($false,$true)) {
        foreach ($D in @($false,$true)) {
            foreach ($A in @($false,$true)) {
                foreach ($C in @($false,$true)) {
                    $combinationCount++
                    $outcome = Get-Outcome $S $R $D $A $C
                    if (-not $counts.ContainsKey($outcome)) { throw "Unassigned combination: S=$S R=$R D=$D A=$A C=$C" }
                    $counts[$outcome]++
                }
            }
        }
    }
}

Write-Output "`nPartition truth-table check"
Write-Output "Boolean combinations tested = $combinationCount"
foreach ($id in @('O1','O2','O3','O4','O5','O6')) { Write-Output "$id assigned combinations = $($counts[$id])" }
if (($counts.Values | Measure-Object -Sum).Sum -ne 32) { throw 'Partition is not exhaustive.' }
if (@($counts.Values | Where-Object { $_ -eq 0 }).Count -gt 0) { throw 'At least one outcome is unreachable.' }
Write-Output 'Every combination is assigned once by the ordered rule; pairwise overlap after ordering is zero.'

Write-Output "`nTwelve-month period ends"
$valuationDate = [datetime]'2026-11-09'
for ($period = 1; $period -le 10; $period++) {
    $endDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
    Write-Output "P$period end = $endDate"
}

Write-Output "`nAll calculations completed."
