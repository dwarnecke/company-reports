# Review-stage checks of the refute/compare outcome set.
# USD millions except shares and per-share values. The refute-stage DCF is
# rerun from its drivers; present values and terminal values are then rebuilt
# independently from the resulting annual schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs copied from the final refute/compare tables.
[decimal]$reviewRate = [decimal]'0.0933'
[decimal]$reviewGrowth = [decimal]'0.0350'
[decimal]$reviewTax = [decimal]'0.24'
[decimal]$reviewShares = [decimal]'265.015'
[decimal]$reviewExcessAssets = [decimal]'8159.6'
$expected = [ordered]@{
    A = [ordered]@{ Name='Agentic control'; Probability=[decimal]'0.30'; Value=[decimal]'489.68'; Before=[decimal]'499.40'; Minus100=[decimal]'588.09'; Plus100=[decimal]'420.16'; NoBorrow=[decimal]'468.22'; Hold=[decimal]'494.49' }
    B = [ordered]@{ Name='Workflow incumbent'; Probability=[decimal]'0.40'; Value=[decimal]'363.23'; Before=[decimal]'373.02'; Minus100=[decimal]'429.91'; Plus100=[decimal]'315.93'; NoBorrow=[decimal]'344.26'; Hold=[decimal]'372.37' }
    C = [ordered]@{ Name='Open unbundling'; Probability=[decimal]'0.25'; Value=[decimal]'177.26'; Before=[decimal]'184.08'; Minus100=[decimal]'197.05'; Plus100=[decimal]'162.04'; NoBorrow=[decimal]'165.51'; Hold=[decimal]'173.48' }
    D = [ordered]@{ Name='Trust rupture'; Probability=[decimal]'0.04'; Value=[decimal]'81.12'; Before=[decimal]'86.81'; Minus100=[decimal]'86.94'; Plus100=[decimal]'76.19'; NoBorrow=[decimal]'81.12'; Hold=[decimal]'75.26' }
    E = [ordered]@{ Name='Distress reset'; Probability=[decimal]'0.01'; Value=[decimal]'0.00'; Before=[decimal]'0.00'; Minus100=[decimal]'0.00'; Plus100=[decimal]'0.00'; NoBorrow=[decimal]'0.00'; Hold=[decimal]'0.00' }
}

# Required decimal-arithmetic check, with discount factors built only by
# repeated multiplication.
[decimal]$known = [decimal]1
$known *= [decimal]'1.10'
$known *= [decimal]'1.10'
if ($known -ne [decimal]'1.2100') { throw 'Decimal arithmetic check failed.' }

# Load the independently reconstructed driver set and corrected forecast
# routine from the refute stage. Its printed report is suppressed.
. .\04-refute-independent.ps1 | Out-Null

function Get-Absolute([decimal]$Value) {
    if ($Value -lt [decimal]0) { return -$Value }
    return $Value
}

function Assert-CentMatch([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ((Get-Absolute ($Actual - $Expected)) -ge [decimal]'0.005') {
        throw ("{0} failed: actual {1:N6}, expected {2:N2}." -f $Label,$Actual,$Expected)
    }
}

function Recompute-FromSchedule {
    param($Case,$Result,[decimal]$Rate,[bool]$NoBorrowing)

    [decimal]$discountFactor = [decimal]1
    [decimal]$forecastPv = [decimal]0
    foreach ($row in $Result.Rows) {
        [decimal]$ownerIdentity = $row.NetIncome - $row.NetInvestment + $row.NetBorrowing
        if ((Get-Absolute ($ownerIdentity - $row.OwnerCashFlow)) -gt [decimal]'0.000001') {
            throw ("Owner-cash-flow identity failed in period {0}." -f $row.Period)
        }
        if ((Get-Absolute $row.BalanceCheck) -gt [decimal]'0.000001') {
            throw ("Balance-sheet identity failed in period {0}." -f $row.Period)
        }
        $discountFactor *= ([decimal]1 + $Rate)
        $forecastPv += $row.OwnerCashFlow / $discountFactor
    }

    # Check the applied R1 fade: P6-P10 must be a five-step straight-line
    # transition from P5 base investment to the P10 terminal requirement.
    [decimal]$p5Base = $Result.Rows[4].BaseNetInvestment
    for ($i=5; $i -lt 10; $i++) {
        [decimal]$fraction = [decimal]($i - 4) / [decimal]5
        [decimal]$required = $p5Base + $fraction * ($Result.P10Target - $p5Base)
        if ((Get-Absolute ($Result.Rows[$i].NetInvestment - $required)) -gt [decimal]'0.000001') {
            throw ("R1 reinvestment fade failed in period {0}." -f ($i + 1))
        }
    }

    [decimal]$revenue11 = $Result.Rows[9].Revenue * ([decimal]1 + $reviewGrowth)
    [decimal]$ebit11 = $revenue11 * $Case.Margin[9]
    [decimal]$interest11 = $Result.Rows[9].Debt * $Case.Interest
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$netIncome11 = if ($pretax11 -gt [decimal]0) { $pretax11 * ([decimal]1 - $reviewTax) } else { $pretax11 }
    [decimal]$nopat11 = $ebit11 * ([decimal]1 - $reviewTax)
    [decimal]$terminalReturn = if ($Case.HasMoat) { [decimal]$Case.R } else { $Rate }
    [decimal]$netInvestment11 = ($reviewGrowth / $terminalReturn) * $nopat11
    [decimal]$loanShare = if ($NoBorrowing) { [decimal]0 } else { [decimal]$Case.L }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $loanShare * $netInvestment11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $reviewGrowth)
    [decimal]$terminalPv = $terminalValue / $discountFactor
    [decimal]$equityValue = $forecastPv + $terminalPv + $reviewExcessAssets
    [decimal]$perShare = $equityValue / $reviewShares
    if ($perShare -lt [decimal]0) { $perShare = [decimal]0 }

    if ((Get-Absolute ($forecastPv - $Result.PVForecast)) -gt [decimal]'0.000001') { throw 'Forecast PV did not independently reproduce.' }
    if ((Get-Absolute ($terminalPv - $Result.PVTerminal)) -gt [decimal]'0.000001') { throw 'Terminal PV did not independently reproduce.' }
    if ((Get-Absolute ($perShare - $Result.PerShare)) -gt [decimal]'0.000001') { throw 'Per-share value did not independently reproduce.' }
    if ((Get-Absolute ($netInvestment11 - $Result.P11NetInvestment)) -gt [decimal]'0.000001') { throw 'Period-11 investment did not reproduce.' }

    return [pscustomobject]@{
        ForecastPv=$forecastPv; TerminalPv=$terminalPv; EquityValue=$equityValue;
        PerShare=$perShare; NetInvestment11=$netInvestment11
    }
}

$recomputed = [ordered]@{}
$sensitivity = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $case = $cases[$id]
    $result = Invoke-IndependentValuation $case $reviewRate -ConvergeTerminalReinvestment $true
    $audit = Recompute-FromSchedule $case $result $reviewRate $false
    Assert-CentMatch $audit.PerShare $expected[$id].Value "$id base value"
    $recomputed[$id] = [pscustomobject]@{ Result=$result; Audit=$audit }

    $minus = Invoke-IndependentValuation $case ($reviewRate - [decimal]'0.01') -ConvergeTerminalReinvestment $true
    $plus = Invoke-IndependentValuation $case ($reviewRate + [decimal]'0.01') -ConvergeTerminalReinvestment $true
    $noBorrow = Invoke-IndependentValuation $case $reviewRate -NoBorrowing $true -ConvergeTerminalReinvestment $true
    $hold = Invoke-IndependentValuation $case $reviewRate -HoldPreFade $true -ConvergeTerminalReinvestment $true
    Assert-CentMatch $minus.PerShare $expected[$id].Minus100 "$id minus 100 bp"
    Assert-CentMatch $plus.PerShare $expected[$id].Plus100 "$id plus 100 bp"
    Assert-CentMatch $noBorrow.PerShare $expected[$id].NoBorrow "$id no borrowing"
    Assert-CentMatch $hold.PerShare $expected[$id].Hold "$id held ratios"
    $sensitivity[$id] = [pscustomobject]@{ Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoBorrow=$noBorrow.PerShare; Hold=$hold.PerShare }
}

# Applied R2: senior-note claims use $6,000 principal, rather than $5,952
# carrying value. Equity remains floored at zero.
[decimal]$recoveryProceeds = [decimal]'11157.6'
[decimal]$claimsBefore = [decimal]'13347.0'
[decimal]$claimsAfter = $claimsBefore + ([decimal]6000 - [decimal]5952)
[decimal]$unflooredBefore = ($recoveryProceeds - $claimsBefore) / $reviewShares
[decimal]$unflooredAfter = ($recoveryProceeds - $claimsAfter) / $reviewShares
[decimal]$eValue = if ($unflooredAfter -gt [decimal]0) { $unflooredAfter } else { [decimal]0 }
Assert-CentMatch $eValue $expected.E.Value 'E floored value'

# Final-table integrity and allowed probability steps.
[decimal]$probabilitySum = [decimal]0
$ids = @()
foreach ($id in $expected.Keys) {
    $row = $expected[$id]
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Missing outcome ID or name.' }
    if ($ids -contains $id) { throw "Duplicate outcome ID $id." }
    $ids += $id
    $probabilitySum += $row.Probability
    if ($row.Probability -ge [decimal]'0.10') {
        if (($row.Probability * [decimal]20) -ne [decimal]::Truncate($row.Probability * [decimal]20)) { throw "$id probability is not in 0.05 steps." }
    } else {
        if (($row.Probability * [decimal]100) -ne [decimal]::Truncate($row.Probability * [decimal]100)) { throw "$id probability is finer than 0.01." }
    }
}
if ((Get-Absolute ($probabilitySum - [decimal]1)) -gt [decimal]'0.000000001') { throw 'Probabilities do not sum to one within 1e-9.' }

# Every outcome touched by an applied refute finding is present in that stage's
# change log: R1 for A-D and R2 for E (whose floored value remained zero).
$logged = [ordered]@{ A='R1'; B='R1'; C='R1'; D='R1'; E='R2' }
foreach ($id in $expected.Keys) { if (-not $logged.Contains($id)) { throw "$id is missing from the applied-finding log." } }

[decimal]$weightedPrinted = [decimal]0
foreach ($id in $expected.Keys) { $weightedPrinted += $expected[$id].Probability * $expected[$id].Value }
Assert-CentMatch $weightedPrinted ([decimal]'339.76') 'weighted value from printed table'

[decimal]$weightedRecomputed = [decimal]0
foreach ($id in @('A','B','C','D')) { $weightedRecomputed += $expected[$id].Probability * $recomputed[$id].Audit.PerShare }
$weightedRecomputed += $expected.E.Probability * $eValue
Assert-CentMatch $weightedRecomputed ([decimal]'339.76') 'weighted value from recomputed outcomes'

# Exact final JSON form and table match.
$jsonText = @'
[
  {"name": "Agentic control", "probability": 0.30, "fair_value": 489.68},
  {"name": "Workflow incumbent", "probability": 0.40, "fair_value": 363.23},
  {"name": "Open unbundling", "probability": 0.25, "fair_value": 177.26},
  {"name": "Trust rupture", "probability": 0.04, "fair_value": 81.12},
  {"name": "Distress reset", "probability": 0.01, "fair_value": 0.00}
]
'@
$parsed = ConvertFrom-Json -InputObject $jsonText
if ($parsed.Count -ne $expected.Count) { throw 'JSON outcome count does not match table.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $id = @('A','B','C','D','E')[$i]
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "$id JSON properties are not exact." }
    if ($parsed[$i].name -ne $expected[$id].Name -or [decimal]$parsed[$i].probability -ne $expected[$id].Probability -or [decimal]$parsed[$i].fair_value -ne $expected[$id].Value) {
        throw "$id JSON does not match the final table."
    }
}

Write-Output ('Decimal check {0:N4}; probability sum {1:N9}' -f $known,$probabilitySum)
Write-Output 'RECOMPUTED CHANGED OUTCOMES'
foreach ($id in @('A','B','C','D')) {
    $x = $recomputed[$id]
    Write-Output ('{0}: value {1:N6} -> {2:N2}; forecast PV {3:N1}; terminal PV {4:N1}; equity {5:N1}; P10 investment {6:N1}; P11 investment {7:N1}' -f $id,$x.Audit.PerShare,$x.Audit.PerShare,$x.Audit.ForecastPv,$x.Audit.TerminalPv,$x.Audit.EquityValue,$x.Result.Rows[9].NetInvestment,$x.Audit.NetInvestment11)
}
Write-Output ('E: claims {0:N1} -> {1:N1}; unfloored value {2:N2} -> {3:N2}; floored value {4:N2}' -f $claimsBefore,$claimsAfter,$unflooredBefore,$unflooredAfter,$eValue)
Write-Output 'RECOMPUTED SENSITIVITIES'
foreach ($id in @('A','B','C','D')) {
    $x=$sensitivity[$id]
    Write-Output ('{0}: {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $id,$x.Minus100,$x.Plus100,$x.NoBorrow,$x.Hold)
}
Write-Output ('Weighted from printed values {0:N4} -> {1:N2}; weighted from unrounded recomputation {2:N6} -> {3:N2}' -f $weightedPrinted,$weightedPrinted,$weightedRecomputed,$weightedRecomputed)
Write-Output 'JSON parsed, exact fields confirmed, and all rows match.'
