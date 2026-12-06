# Veeva Systems (VEEV) weigh-stage calculations
# USD billions except per-share data (none used here). All arithmetic is decimal.
# This script checks the normalized owner-cash anchor, outcome milestone economics,
# compound growth paths, and exact probability sum. It does not calculate a DCF.

$ErrorActionPreference = 'Stop'

# Required small known-value check.
$test = [decimal]1.2 + [decimal]2.3
if ($test -ne [decimal]3.5) { throw 'Decimal arithmetic test failed' }
"Decimal test: 1.2 + 2.3 = $test"

# Research-stage TTM bridge, converted from USD millions to billions.
$ttmRevenue = [decimal]3.458098
$ttmOwnerCashReported = [decimal]1.078247
$ttmOtherIncome = [decimal]0.292524
$normalizationTaxRate = [decimal]0.233 # judgment: H1 FY2027 effective rate rounded
$ttmWorkingCapitalRelease = [decimal]0.051620

# Surplus-asset income is removed because excess investments will be separately
# valued. The temporary TTM working-capital release is also neutralized.
$afterTaxOtherIncome = $ttmOtherIncome * ([decimal]1 - $normalizationTaxRate)
$ownerCashExSurplusIncome = $ttmOwnerCashReported - $afterTaxOtherIncome
$normalizedOwnerCash = $ownerCashExSurplusIncome - $ttmWorkingCapitalRelease

"`nOwner-cash anchor:"
"Reported TTM owner cash: {0:N6}" -f $ttmOwnerCashReported
"After-tax TTM other income removed: {0:N6}" -f $afterTaxOtherIncome
"Owner cash ex-surplus income: {0:N6} ({1:N2}% margin)" -f `
    $ownerCashExSurplusIncome, ($ownerCashExSurplusIncome / $ttmRevenue * 100)
"Working-capital release neutralized: {0:N6}" -f $ttmWorkingCapitalRelease
"Normalized operating owner cash: {0:N6} ({1:N2}% margin)" -f `
    $normalizedOwnerCash, ($normalizedOwnerCash / $ttmRevenue * 100)

# FY2027 management revenue guidance midpoint is the common near-term anchor.
$fy27Revenue = ([decimal]3.682 + [decimal]3.687) / [decimal]2

$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Agentic platform'; Probability=[decimal]0.25; FY31Revenue=[decimal]6.8; FY31Margin=[decimal]0.29; FY36Revenue=[decimal]10.5; FY36Margin=[decimal]0.31},
    [pscustomobject]@{ID='O2'; Name='Core compounding'; Probability=[decimal]0.50; FY31Revenue=[decimal]5.8; FY31Margin=[decimal]0.26; FY36Revenue=[decimal]8.2; FY36Margin=[decimal]0.28},
    [pscustomobject]@{ID='O3'; Name='CRM displacement'; Probability=[decimal]0.20; FY31Revenue=[decimal]4.6; FY31Margin=[decimal]0.20; FY36Revenue=[decimal]5.9; FY36Margin=[decimal]0.22},
    [pscustomobject]@{ID='O4'; Name='Trust fracture'; Probability=[decimal]0.05; FY31Revenue=[decimal]3.3; FY31Margin=[decimal]0.15; FY36Revenue=[decimal]4.0; FY36Margin=[decimal]0.18}
)

# Decimal root solver avoids using [math]::Pow. Finds the annual rate whose
# repeated decimal compounding reproduces end/start over the stated years.
function Get-DecimalCagr {
    param([decimal]$Start, [decimal]$End, [int]$Years)
    [decimal]$low = -0.50
    [decimal]$high = 1.00
    1..120 | ForEach-Object {
        [decimal]$mid = ($low + $high) / [decimal]2
        [decimal]$factor = [decimal]1
        1..$Years | ForEach-Object { $factor *= ([decimal]1 + $mid) }
        if (($Start * $factor) -lt $End) { $low = $mid } else { $high = $mid }
    }
    return ($low + $high) / [decimal]2
}

"`nOutcome milestone checks:"
"ID Name Probability FY31Revenue FY27-FY31CAGR FY31OCF FY31Margin FY36Revenue FY31-FY36CAGR FY36OCF FY36Margin"
foreach ($o in $outcomes) {
    $cagr1 = Get-DecimalCagr -Start $fy27Revenue -End $o.FY31Revenue -Years 4
    $cagr2 = Get-DecimalCagr -Start $o.FY31Revenue -End $o.FY36Revenue -Years 5
    $fy31OwnerCash = $o.FY31Revenue * $o.FY31Margin
    $fy36OwnerCash = $o.FY36Revenue * $o.FY36Margin
    "{0} {1,-18} {2:N2} {3:N3} {4:N2}% {5:N3} {6:N2}% {7:N3} {8:N2}% {9:N3} {10:N2}%" -f `
        $o.ID,$o.Name,$o.Probability,$o.FY31Revenue,($cagr1*100),$fy31OwnerCash,($o.FY31Margin*100), `
        $o.FY36Revenue,($cagr2*100),$fy36OwnerCash,($o.FY36Margin*100)
}

$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw "Probability sum failed: $probabilitySum"
}
"`nProbability sum: {0:N10}" -f $probabilitySum
