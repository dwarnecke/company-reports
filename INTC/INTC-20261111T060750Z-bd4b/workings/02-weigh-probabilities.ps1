$ErrorActionPreference = 'Stop'

# Intel weigh-stage probability and period checks.
# USD inputs are millions. Probabilities and margins are decimals.
function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$value) { return [decimal]::Round($value * (D '100'), 2) }

# Decimal arithmetic smoke test.
if (((D '0.25') * (D '4')) -ne (D '1')) { throw 'Decimal arithmetic smoke test failed' }

$valuationDate = [datetime]'2026-11-11'
$probabilities = [ordered]@{
    O1_FoundryPlatform = D '0.32'
    O2_ProductLedIDM = D '0.34'
    O3_StrategicSeparation = D '0.15'
    O4_IntegratedErosion = D '0.16'
    O5_FinancialRestructuring = D '0.03'
}

$probabilityTotal = D '0'
foreach ($p in $probabilities.Values) { $probabilityTotal += $p }
$probabilityDifference = $probabilityTotal - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) {
    throw "Probabilities do not sum to one: $probabilityTotal"
}

Write-Output 'UNCONDITIONAL OUTCOME PROBABILITIES'
foreach ($id in $probabilities.Keys) {
    Write-Output ("{0}: {1}%" -f $id, (Pct $probabilities[$id]))
}
Write-Output ("Total: {0}" -f $probabilityTotal)

$noRestructuring = (D '1') - $probabilities.O5_FinancialRestructuring
$noRestructuringOrSeparation = $noRestructuring - $probabilities.O3_StrategicSeparation
Write-Output ''
Write-Output 'CONDITIONAL BRANCH CHECKS'
Write-Output ("Strategic separation conditional on no financial restructuring: {0}%" -f (Pct ($probabilities.O3_StrategicSeparation / $noRestructuring)))
Write-Output ("Among retained integrated-control paths: O1 {0}%, O2 {1}%, O4 {2}%" -f (Pct ($probabilities.O1_FoundryPlatform / $noRestructuringOrSeparation)), (Pct ($probabilities.O2_ProductLedIDM / $noRestructuringOrSeparation)), (Pct ($probabilities.O4_IntegratedErosion / $noRestructuringOrSeparation)))

Write-Output ''
Write-Output 'TWELVE-MONTH PERIOD ENDPOINTS'
1..10 | ForEach-Object {
    $end = $valuationDate.AddYears($_).AddDays(-1)
    Write-Output ("P{0}: {1}" -f $_, $end.ToString('yyyy-MM-dd'))
}

# Research-stage TTM owner-cash-flow margin check. This is unnormalized.
$ttmRevenue = D '59892'
$ttmOwnerCashFlow = D '-12896'
$ttmOwnerCashMargin = $ttmOwnerCashFlow / $ttmRevenue
Write-Output ''
Write-Output 'RESEARCH BASELINE CHECK'
Write-Output ("TTM owner cash flow {0} / revenue {1} = {2}%" -f $ttmOwnerCashFlow, $ttmRevenue, (Pct $ttmOwnerCashMargin))

# Outcome economics are research judgments for the later model, not valuations.
# Mature P8-P10 owner-cash margins use the policy bridge and assume no net borrowing.
$economics = @(
    [pscustomobject]@{ ID='O1'; Low=D '0.08'; Mid=D '0.10'; High=D '0.12'; Financing='Existing liquidity early; no mature net borrowing' },
    [pscustomobject]@{ ID='O2'; Low=D '0.05'; Mid=D '0.07'; High=D '0.09'; Financing='Existing liquidity during retrenchment; later debt repayment' },
    [pscustomobject]@{ ID='O3'; Low=D '0.08'; Mid=D '0.10'; High=D '0.12'; Financing='Partner capital/proceeds and transferred manufacturing obligations' },
    [pscustomobject]@{ ID='O4'; Low=D '-0.05'; Mid=D '-0.02'; High=D '0.01'; Financing='Asset sales, debt and repeated equity while available' }
)
Write-Output ''
Write-Output 'P8-P10 OWNER-CASH-MARGIN JUDGMENT RANGES'
foreach ($e in $economics) {
    if ($e.Low -gt $e.Mid -or $e.Mid -gt $e.High) { throw "Invalid margin range for $($e.ID)" }
    Write-Output ("{0}: {1}% to {2}% (mid {3}%); {4}" -f $e.ID, (Pct $e.Low), (Pct $e.High), (Pct $e.Mid), $e.Financing)
}
