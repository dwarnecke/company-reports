# Stage 5 diagnostics for SNDK: date-rebased consensus and Morningstar bridge.
# USD millions except per-share amounts. Decimal arithmetic only.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------
[decimal]$runShares = 1208.0
[decimal]$runExcessAssets = 5495.0
[decimal]$morningstarRate = 0.107
[decimal]$morningstarCash = 4762.0
[decimal]$morningstarProjectedSharesPostSplit = 141.0 * 8.0

# Tenet consensus as of 2026-11-23, sourced there from Intrinio and FMP.
# Revenue and net income are rebased independently; EPS is then put on the
# run's constant share count instead of retaining consensus buyback assumptions.
[decimal[]]$consensusRevenue = 49800.0,61300.0,62600.0 # FY27, FY28, FY29
[decimal[]]$consensusNetIncome = 34200.0,41200.0,38600.0 # FY27, FY28, FY29

# Calendar weights. Sandisk's FY27-FY29 are modeled as 52-week, 364-day years.
[decimal]$fiscalDays = 364.0
[decimal[]]$p1Days = 220.0,145.0 # FY27, FY28; 2026-11-25 through 2027-11-24
[decimal[]]$p2Days = 219.0,147.0 # FY28, FY29; 2027-11-25 through 2028-11-24

# Model P1/P2 revenue and normalized NI, copied from the audited Stage 3 schedules.
$modelFirstTwo = [ordered]@{
    O1 = [ordered]@{ Probability=[decimal]0.15; Revenue=[decimal[]](53300.0,60206.0); NI=[decimal[]](35400.5,37474.6) }
    O6 = [ordered]@{ Probability=[decimal]0.15; Revenue=[decimal[]](53300.0,60206.0); NI=[decimal[]](35400.5,37474.6) }
    O2 = [ordered]@{ Probability=[decimal]0.45; Revenue=[decimal[]](43700.0,36930.0); NI=[decimal[]](27638.8,14269.8) }
    O3 = [ordered]@{ Probability=[decimal]0.15; Revenue=[decimal[]](31400.0,21420.0); NI=[decimal[]](16145.9,-3213.0) }
    O4 = [ordered]@{ Probability=[decimal]0.08; Revenue=[decimal[]](39600.0,32640.0); NI=[decimal[]](22568.2,3290.1) }
    O5 = [ordered]@{ Probability=[decimal]0.02; Revenue=[decimal[]](0.0,0.0); NI=[decimal[]](0.0,0.0) }
}

function D([string]$s) { return [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function Rebase-TwoYears([decimal]$first,[decimal]$second,[decimal[]]$days) {
    return ($first * $days[0] / $fiscalDays) + ($second * $days[1] / $fiscalDays)
}

# Required known check before the substantive calculations.
[decimal]$known = (D '100') / (D '1.10')
if ([math]::Abs($known - (D '90.90909090909090909090909091')) -gt (D '0.000000000000000000000001')) {
    throw 'Known decimal check failed.'
}

[decimal[]]$consRev = @(
    (Rebase-TwoYears $consensusRevenue[0] $consensusRevenue[1] $p1Days),
    (Rebase-TwoYears $consensusRevenue[1] $consensusRevenue[2] $p2Days)
)
[decimal[]]$consNI = @(
    (Rebase-TwoYears $consensusNetIncome[0] $consensusNetIncome[1] $p1Days),
    (Rebase-TwoYears $consensusNetIncome[1] $consensusNetIncome[2] $p2Days)
)
[decimal[]]$consEPS = @(($consNI[0] / $runShares),($consNI[1] / $runShares))

[decimal[]]$weightedRevenue = 0.0,0.0
[decimal[]]$weightedNI = 0.0,0.0
foreach ($row in $modelFirstTwo.Values) {
    for ($i=0; $i -lt 2; $i++) {
        $weightedRevenue[$i] += $row.Probability * $row.Revenue[$i]
        $weightedNI[$i] += $row.Probability * $row.NI[$i]
    }
}

Write-Output ("CHECK 100/1.10={0:N12}" -f $known)
for ($i=0; $i -lt 2; $i++) {
    [decimal]$o2Margin = $modelFirstTwo.O2.NI[$i] / $modelFirstTwo.O2.Revenue[$i]
    [decimal]$gap = $consNI[$i] - $modelFirstTwo.O2.NI[$i]
    [decimal]$scale = ($consRev[$i] - $modelFirstTwo.O2.Revenue[$i]) * $o2Margin
    [decimal]$unallocated = $gap - $scale
    Write-Output ("P{0} CONS revenue={1:N6} EPS={2:N6} NI_at_1208={3:N6}" -f ($i+1),$consRev[$i],$consEPS[$i],$consNI[$i])
    Write-Output ("P{0} WEIGHTED revenue={1:N6} NI={2:N6} EPS={3:N6}" -f ($i+1),$weightedRevenue[$i],$weightedNI[$i],($weightedNI[$i]/$runShares))
    Write-Output ("P{0} O2 revenue={1:N6} NI={2:N6} EPS={3:N6} margin={4:P6}" -f ($i+1),$modelFirstTwo.O2.Revenue[$i],$modelFirstTwo.O2.NI[$i],($modelFirstTwo.O2.NI[$i]/$runShares),$o2Margin)
    Write-Output ("P{0} GAP={1:N6} SCALE={2:N6} BASIS_PLUS_MARGIN={3:N6}" -f ($i+1),$gap,$scale,$unallocated)
}

# Reuse the independently verified Stage 4 engine. Capturing its output suppresses
# its report while leaving its decimal functions, cases, and inputs in this scope.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-CorrectedWeightedValue([decimal]$rate,[bool]$forceAllNoMoat) {
    [decimal]$total = 0
    $o1Case = $Cases[0]
    $total += (D '0.15') * (Value-Case $o1Case $rate $false $forceAllNoMoat).PerShare
    $total += (D '0.15') * (Value-Case $o1Case $rate $false $true).PerShare
    foreach ($case in $Cases | Where-Object { $_.ID -ne 'O1' }) {
        $total += $case.Probability * (Value-Case $case $rate $false $false).PerShare
    }
    return $total
}

# Sequential bridge toward Morningstar's disclosed conventions. The company's
# operating forecasts and Morningstar's Stage II/III cash flows are not replaced.
$shares = $runShares
$excessAssets = $runExcessAssets
[decimal]$bridgeStart = Get-CorrectedWeightedValue $r $false
[decimal]$bridgeRate = Get-CorrectedWeightedValue $morningstarRate $false
[decimal]$bridgeNoMoat = Get-CorrectedWeightedValue $morningstarRate $true
$excessAssets = $morningstarCash
[decimal]$bridgeCash = Get-CorrectedWeightedValue $morningstarRate $true
$shares = $morningstarProjectedSharesPostSplit
[decimal]$bridgeShares = Get-CorrectedWeightedValue $morningstarRate $true

Write-Output ("BRIDGE start={0:N6}" -f $bridgeStart)
Write-Output ("BRIDGE WACC_10.7={0:N6} effect={1:N6}" -f $bridgeRate,($bridgeRate-$bridgeStart))
Write-Output ("BRIDGE all_no_moat={0:N6} effect={1:N6}" -f $bridgeNoMoat,($bridgeNoMoat-$bridgeRate))
Write-Output ("BRIDGE cash_4762={0:N6} effect={1:N6}" -f $bridgeCash,($bridgeCash-$bridgeNoMoat))
Write-Output ("BRIDGE shares_1128={0:N6} effect={1:N6}" -f $bridgeShares,($bridgeShares-$bridgeCash))
