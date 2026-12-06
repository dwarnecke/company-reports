# Reddit, Inc. (RDDT) weigh-stage outcome sizing
# USD millions unless stated. This is not a DCF: it only checks the starting
# owner-cash margin, outcome endpoint economics, and unconditional probability sum.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 2 + 3 = $known"

# Research-stage TTM baseline through 2026-09-30.
$ttmRevenue = [decimal]3088.880
$ttmAdvertisingRevenue = [decimal]2923.014
$reportedOwnerCash = [decimal]827.929
$ttmOtherIncomeNet = [decimal]98.388

# Cautious operating proxy: remove all pretax other income. The filing says the
# increase in other income was primarily interest; an exact after-tax interest
# amount is unavailable. The model stage should refine this normalization.
$operatingOwnerCashProxy = $reportedOwnerCash - $ttmOtherIncomeNet
$reportedOwnerCashMargin = $reportedOwnerCash / $ttmRevenue
$operatingOwnerCashMarginProxy = $operatingOwnerCashProxy / $ttmRevenue
$advertisingMix = $ttmAdvertisingRevenue / $ttmRevenue

Write-Output "`nStarting checks"
Write-Output ('Advertising mix: {0} / {1} = {2:P3}' -f $ttmAdvertisingRevenue,$ttmRevenue,$advertisingMix)
Write-Output ('Reported-input owner cash margin: {0} / {1} = {2:P3}' -f $reportedOwnerCash,$ttmRevenue,$reportedOwnerCashMargin)
Write-Output ('Operating owner-cash proxy: ({0} - {1}) / {2} = {3:P3}' -f $reportedOwnerCash,$ttmOtherIncomeNet,$ttmRevenue,$operatingOwnerCashMarginProxy)

# Outcomes are defined by causal mechanisms, not these financial differences.
# Growth rates and owner-cash margins are judgmental economic sizes for the later
# model to implement. Owner cash follows the policy bridge and never adds back SBC.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Direct Destination'; Probability=[decimal]0.34
        Years1To5Growth=[decimal]0.15; Years6To10Growth=[decimal]0.08
        Year5OwnerCashMargin=[decimal]0.27; Year10OwnerCashMargin=[decimal]0.28
        FirstThreeGrowth=$null; Years4To5Growth=$null
    },
    [pscustomobject]@{
        Id='O2'; Name='Search Symbiosis'; Probability=[decimal]0.31
        Years1To5Growth=[decimal]0.09; Years6To10Growth=[decimal]0.05
        Year5OwnerCashMargin=[decimal]0.21; Year10OwnerCashMargin=[decimal]0.22
        FirstThreeGrowth=$null; Years4To5Growth=$null
    },
    [pscustomobject]@{
        Id='O3'; Name='Data Utility'; Probability=[decimal]0.11
        Years1To5Growth=[decimal]0.17; Years6To10Growth=[decimal]0.10
        Year5OwnerCashMargin=[decimal]0.30; Year10OwnerCashMargin=[decimal]0.32
        FirstThreeGrowth=$null; Years4To5Growth=$null
    },
    [pscustomobject]@{
        Id='O4'; Name='Extracted Forum'; Probability=[decimal]0.24
        Years1To5Growth=$null; Years6To10Growth=[decimal]0.03
        Year5OwnerCashMargin=[decimal]0.07; Year10OwnerCashMargin=[decimal]0.10
        FirstThreeGrowth=[decimal]-0.04; Years4To5Growth=[decimal]0.02
    }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$differenceFromOne = [decimal]1 - $probabilitySum
$absoluteDifference = $differenceFromOne
if ($absoluteDifference -lt [decimal]0) { $absoluteDifference = -$absoluteDifference }
Write-Output "`nProbability check"
Write-Output ('Sum = {0}; difference from 1 = {1}' -f $probabilitySum,$differenceFromOne)
if ($absoluteDifference -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}

function Compound-Decimal {
    param([decimal]$StartingValue, [decimal[]]$Rates)
    $value = $StartingValue
    foreach ($rate in $Rates) { $value = $value * ([decimal]1 + $rate) }
    return $value
}

Write-Output "`nOutcome endpoint sizing (not a DCF)"
foreach ($outcome in $outcomes) {
    $ratesToYear5 = @()
    if ($null -ne $outcome.Years1To5Growth) {
        1..5 | ForEach-Object { $ratesToYear5 += [decimal]$outcome.Years1To5Growth }
    } else {
        1..3 | ForEach-Object { $ratesToYear5 += [decimal]$outcome.FirstThreeGrowth }
        1..2 | ForEach-Object { $ratesToYear5 += [decimal]$outcome.Years4To5Growth }
    }
    $year5Revenue = Compound-Decimal -StartingValue $ttmRevenue -Rates $ratesToYear5
    $ratesToYear10 = @()
    1..5 | ForEach-Object { $ratesToYear10 += [decimal]$outcome.Years6To10Growth }
    $year10Revenue = Compound-Decimal -StartingValue $year5Revenue -Rates $ratesToYear10
    $year5OwnerCash = $year5Revenue * $outcome.Year5OwnerCashMargin
    $year10OwnerCash = $year10Revenue * $outcome.Year10OwnerCashMargin
    Write-Output ('{0} {1}: p={2:P0}; Y5 revenue={3:N3}, owner cash={4:N3} ({5:P1}); Y10 revenue={6:N3}, owner cash={7:N3} ({8:P1})' -f $outcome.Id,$outcome.Name,$outcome.Probability,$year5Revenue,$year5OwnerCash,$outcome.Year5OwnerCashMargin,$year10Revenue,$year10OwnerCash,$outcome.Year10OwnerCashMargin)
}
