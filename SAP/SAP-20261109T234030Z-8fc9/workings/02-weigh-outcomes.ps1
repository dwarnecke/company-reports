# SAP weigh-stage outcome sizing and probability checks
# Valuation date: 2026-11-09
# All financial amounts are EUR millions. This is an operating-path check,
# not a DCF: it calculates no discount factors, terminal values or fair values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$test = [decimal]1 + [decimal]2 * [decimal]3
if ($test -ne [decimal]7) { throw "Decimal arithmetic test failed: $test" }

function Fmt([decimal]$value, [int]$places = 2) {
    return $value.ToString("N$places")
}

function Compound([decimal]$base, [decimal]$rate, [int]$years) {
    $factor = [decimal]1
    1..$years | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $base * $factor
}

# Research-stage TTM baseline.
$ttmRevenue = [decimal]39387
$rawOwnerCashBeforeMAndA = [decimal]9723
$cashBusinessCombinations = [decimal]1831
$rawOwnerCashAfterMAndA = [decimal]7892

# Subjective unconditional probabilities set from primary evidence.
$outcomes = @(
    [pscustomobject]@{Id='O1'; Name='AI Data Flywheel'; Probability=[decimal]0.24; EarlyLow=[decimal]0.10; EarlyHigh=[decimal]0.13; LateLow=[decimal]0.07; LateHigh=[decimal]0.10; MarginLow=[decimal]0.21; MarginHigh=[decimal]0.26},
    [pscustomobject]@{Id='O2'; Name='Suite Migration Harvest'; Probability=[decimal]0.47; EarlyLow=[decimal]0.08; EarlyHigh=[decimal]0.11; LateLow=[decimal]0.04; LateHigh=[decimal]0.07; MarginLow=[decimal]0.17; MarginHigh=[decimal]0.22},
    [pscustomobject]@{Id='O3'; Name='Costly Cloud Conversion'; Probability=[decimal]0.17; EarlyLow=[decimal]0.07; EarlyHigh=[decimal]0.11; LateLow=[decimal]0.03; LateHigh=[decimal]0.06; MarginLow=[decimal]0.10; MarginHigh=[decimal]0.16},
    [pscustomobject]@{Id='O4'; Name='Agent Interface Erosion'; Probability=[decimal]0.11; EarlyLow=[decimal]0.04; EarlyHigh=[decimal]0.08; LateLow=[decimal]-0.01; LateHigh=[decimal]0.03; MarginLow=[decimal]0.06; MarginHigh=[decimal]0.14},
    [pscustomobject]@{Id='O5'; Name='Terminal Distress'; Probability=[decimal]0.01; EarlyLow=$null; EarlyHigh=$null; LateLow=$null; LateHigh=$null; MarginLow=$null; MarginHigh=$null}
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$tolerance = [decimal]0.000000001
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $tolerance) {
    throw "Probabilities do not sum to one within tolerance: $probabilitySum"
}

$duplicateIds = $outcomes | Group-Object Id | Where-Object Count -ne 1
$duplicateNames = $outcomes | Group-Object Name | Where-Object Count -ne 1
if ($duplicateIds -or $duplicateNames) { throw 'Outcome IDs or names are not unique.' }

Write-Output "Decimal arithmetic test: $test"
Write-Output "TTM baseline revenue: $ttmRevenue"
Write-Output ("Raw owner-cash margin before cash acquisitions: {0}%" -f (Fmt ([decimal]100*$rawOwnerCashBeforeMAndA/$ttmRevenue)))
Write-Output ("Raw owner-cash margin after cash acquisitions: {0}%" -f (Fmt ([decimal]100*$rawOwnerCashAfterMAndA/$ttmRevenue)))
Write-Output ("Cash business combinations/revenue: {0}%" -f (Fmt ([decimal]100*$cashBusinessCombinations/$ttmRevenue)))
Write-Output ""
Write-Output "Probability check"
foreach ($outcome in $outcomes) {
    Write-Output ("{0} | {1} | {2}%" -f $outcome.Id,$outcome.Name,(Fmt ([decimal]100*$outcome.Probability)))
}
Write-Output ("Sum: {0} (tolerance {1})" -f $probabilitySum,$tolerance)
Write-Output ""
Write-Output "Operating-path sizing; no discounting or valuation"
Write-Output "ID | P3 revenue low-high | P10 revenue low-high | P10 owner-cash low-high"
foreach ($outcome in $outcomes | Where-Object Id -ne 'O5') {
    $p3Low = Compound $ttmRevenue $outcome.EarlyLow 3
    $p3High = Compound $ttmRevenue $outcome.EarlyHigh 3
    $p10Low = Compound $p3Low $outcome.LateLow 7
    $p10High = Compound $p3High $outcome.LateHigh 7
    $ownerCashLow = $p10Low * $outcome.MarginLow
    $ownerCashHigh = $p10High * $outcome.MarginHigh
    Write-Output ("{0} | {1}-{2} | {3}-{4} | {5}-{6}" -f
        $outcome.Id,(Fmt $p3Low),(Fmt $p3High),(Fmt $p10Low),(Fmt $p10High),(Fmt $ownerCashLow),(Fmt $ownerCashHigh))
}
Write-Output "O5 | discontinuous impairment; not mechanically compounded"
