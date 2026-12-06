# Duolingo review-stage recomputation and final-table/JSON validation
# Units: USD millions except shares (millions), per-share values, and rates.
# The underlying DCF is recalculated from the driver inputs in the refute-stage
# independent audit; this review then corrects the small interest-allocation error.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n = 9) { [math]::Round($x, $n).ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }

# Arithmetic smoke test.
if (((D '10') / (D '4')) -ne (D '2.5')) { throw 'Decimal arithmetic smoke test failed.' }

# Common inputs, unchanged from the filed-source record and corrected model.
$treasury = D '0.0486'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '50.778260'
$totalFairValue = D '1482.597'
$safeFairValue = D '1.400'
$interestBearingPool = $totalFairValue - $safeFairValue
$excessAssets = D '1331.197'
$operatingCash = D '150.000'
$ttmInterest = D '47.664'
$taxRate = D '0.24'

if ($interestBearingPool - $excessAssets -ne $operatingCash) {
    throw 'Cash-pool bridge does not reduce exactly to operating cash.'
}

# Recompute every going-concern DCF from its drivers. The audit script imports
# neither the model-stage schedules nor their values; it rebuilds all ten periods,
# balance-sheet rolls, discounts, and terminal values.
$audit = @(& "$PSScriptRoot\04-refute-audit.ps1")
$driverValues = [ordered]@{}
foreach ($line in $audit) {
    if ($line -match '^(O[1-5]):.*independent_model=([0-9.]+); corrected=([0-9.]+);') {
        $driverValues[$Matches[1]] = [pscustomobject]@{
            BeforeR1 = D $Matches[2]
            RefuteValue = D $Matches[3]
        }
    }
}
if ($driverValues.Count -ne 5) { throw "Expected five recomputed going-concern outcomes, found $($driverValues.Count)." }

# V1: the refute-stage allocation left the $1.4m non-interest-bearing SAFE in
# the interest denominator. Use cash + money-market funds + marketable securities,
# which is the total fair-value pool less the separately classified SAFE.
$oldAfterTaxInterest = $ttmInterest * ((D '1') - $excessAssets / $totalFairValue) * ((D '1') - $taxRate)
$newAfterTaxInterest = $ttmInterest * ($operatingCash / $interestBearingPool) * ((D '1') - $taxRate)
$oldAfterTaxExcessInterest = $ttmInterest * ($excessAssets / $totalFairValue) * ((D '1') - $taxRate)
$newAfterTaxExcessInterest = $ttmInterest * ($excessAssets / $interestBearingPool) * ((D '1') - $taxRate)
$oldInterestPerShare = ($oldAfterTaxInterest / $r) / $shares
$newInterestPerShare = ($newAfterTaxInterest / $r) / $shares
$v1Effect = $newInterestPerShare - $oldInterestPerShare

$outcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Learning platform'; Probability=D '0.230'; PriorDisplay=D '168.30'; Description='Non-language subjects or credentials become material while rapid revenue growth and wider owner-cash margins turn Duolingo into a broader learning platform.' },
    [pscustomobject]@{ Id='O2'; Name='Language compounder'; Probability=D '0.390'; PriorDisplay=D '136.77'; Description='Core language subscriptions remain the economic engine, with sustained bookings and paid-subscriber compounding and expanding owner-cash margins.' },
    [pscustomobject]@{ Id='O3'; Name='Mature utility'; Probability=D '0.250'; PriorDisplay=D '85.64'; Description='Duolingo remains useful and profitable but matures into slower growth without material platform expansion or sustained impairment.' },
    [pscustomobject]@{ Id='O4'; Name='AI substitution'; Probability=D '0.075'; PriorDisplay=D '34.85'; Description='General AI tutoring and translation substitute for specialized language learning, causing a multi-year contraction before partial stabilization.' },
    [pscustomobject]@{ Id='O5'; Name='Trust fracture'; Probability=D '0.050'; PriorDisplay=D '39.89'; Description='A company-specific product, monetization, privacy, security, content-quality, or distribution failure damages trust, causing engagement and subscription declines before partial recovery.' },
    [pscustomobject]@{ Id='O6'; Name='Solvency loss'; Probability=D '0.005'; PriorDisplay=D '0.00'; Description='Bankruptcy, liquidation, coercive restructuring, a going-concern warning, or financing-driven permanent cessation leaves common equity with zero recovery.' }
)

$probabilitySum = D '0'
$weightedExact = D '0'
$weightedDisplayed = D '0'
foreach ($o in $outcomes) {
    if ($o.Id -eq 'O6') {
        $o | Add-Member -NotePropertyName ExactValue -NotePropertyValue (D '0')
    } else {
        $base = $driverValues[$o.Id].BeforeR1
        $refuteRebuilt = $base + $oldInterestPerShare
        if ([math]::Abs([decimal]($refuteRebuilt - $driverValues[$o.Id].RefuteValue)) -gt (D '0.000000002')) {
            throw "$($o.Id) refute-stage value did not reproduce."
        }
        if ([math]::Round($refuteRebuilt, 2) -ne $o.PriorDisplay) {
            throw "$($o.Id) does not match the prior outcome table."
        }
        $o | Add-Member -NotePropertyName ExactValue -NotePropertyValue ($base + $newInterestPerShare)
    }
    $o | Add-Member -NotePropertyName DisplayValue -NotePropertyValue ([math]::Round([decimal]$o.ExactValue, 2))
    $probabilitySum += $o.Probability
    $weightedExact += $o.Probability * $o.ExactValue
    $weightedDisplayed += $o.Probability * $o.DisplayValue
}
if ($probabilitySum -ne (D '1')) { throw "Probability total is $probabilitySum, not 1." }

# Recheck the applied baseline-only findings.
$ttmNoncurrentCash = (D '-4.031') + (D '4.722') - (D '-1.513')
$ttmOwnerCash = (D '145.737') + (D '16.526') - (D '40.265') - (D '-78.108') - (D '5.006')
$ttmExcessAdjustedOwnerCash = $ttmOwnerCash - $newAfterTaxExcessInterest
$bonusAfterTax = (D '11.4') * ((D '1') - $taxRate)
if ($ttmNoncurrentCash -ne (D '2.204') -or $ttmOwnerCash -ne (D '195.100') -or $bonusAfterTax -ne (D '8.664')) {
    throw 'An applied baseline-only finding failed to reproduce.'
}

# Recheck the unchanged ordered partition. First-match assignment makes the
# outcomes exclusive; O3 is the residual and therefore makes the set exhaustive.
$expectedPartition = @{
    O1='impairment_pass_period=0; platform_pass_period=6; O2_P1_5=1; O2_P6_10=1'
    O2='impairment_pass_period=0; platform_pass_period=0; O2_P1_5=1; O2_P6_10=1'
    O3='impairment_pass_period=0; platform_pass_period=0; O2_P1_5=0; O2_P6_10=0'
    O4='impairment_pass_period=3; platform_pass_period=0; O2_P1_5=0; O2_P6_10=0'
    O5='impairment_pass_period=3; platform_pass_period=0; O2_P1_5=0; O2_P6_10=0'
}
foreach ($id in $expectedPartition.Keys) {
    $matched = @($audit | Where-Object { $_ -eq "$id PARTITION: $($expectedPartition[$id])" })
    if ($matched.Count -ne 1) { throw "$id partition schedule did not reproduce." }
}

# The final JSON is validated against the displayed outcome table.
$json = @'
[
  {"id":"O1","name":"Learning platform","description":"Non-language subjects or credentials become material while rapid revenue growth and wider owner-cash margins turn Duolingo into a broader learning platform.","probability":0.23,"fair_value":168.29},
  {"id":"O2","name":"Language compounder","description":"Core language subscriptions remain the economic engine, with sustained bookings and paid-subscriber compounding and expanding owner-cash margins.","probability":0.39,"fair_value":136.76},
  {"id":"O3","name":"Mature utility","description":"Duolingo remains useful and profitable but matures into slower growth without material platform expansion or sustained impairment.","probability":0.25,"fair_value":85.64},
  {"id":"O4","name":"AI substitution","description":"General AI tutoring and translation substitute for specialized language learning, causing a multi-year contraction before partial stabilization.","probability":0.075,"fair_value":34.84},
  {"id":"O5","name":"Trust fracture","description":"A company-specific product, monetization, privacy, security, content-quality, or distribution failure damages trust, causing engagement and subscription declines before partial recovery.","probability":0.05,"fair_value":39.88},
  {"id":"O6","name":"Solvency loss","description":"Bankruptcy, liquidation, coercive restructuring, a going-concern warning, or financing-driven permanent cessation leaves common equity with zero recovery.","probability":0.005,"fair_value":0.00}
]
'@
$parsedRaw = $json | ConvertFrom-Json
$parsed = @($parsedRaw | ForEach-Object { $_ })
if ($parsed.Count -ne $outcomes.Count -or @($parsed.id | Select-Object -Unique).Count -ne $parsed.Count) {
    throw 'JSON count or unique-ID validation failed.'
}
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $j=$parsed[$i]; $o=$outcomes[$i]
    if ($j.id -ne $o.Id -or $j.name -ne $o.Name -or $j.description -ne $o.Description -or
        (D ([string]$j.probability)) -ne $o.Probability -or (D ([string]$j.fair_value)) -ne $o.DisplayValue) {
        throw "JSON/table mismatch at $($o.Id)."
    }
}

Write-Output "RATE=$(F $r 4); PROBABILITY_SUM=$(F $probabilitySum 9)"
Write-Output "OLD_INTEREST_INCOME=$(F $oldAfterTaxInterest 9); NEW_INTEREST_INCOME=$(F $newAfterTaxInterest 9)"
Write-Output "OLD_INTEREST_PER_SHARE=$(F $oldInterestPerShare 9); NEW_INTEREST_PER_SHARE=$(F $newInterestPerShare 9); V1_EFFECT=$(F $v1Effect 9)"
foreach ($o in $outcomes) {
    Write-Output "$($o.Id): prior=$(F $o.PriorDisplay 2); exact=$(F $o.ExactValue 9); final=$(F $o.DisplayValue 2)"
}
Write-Output "WEIGHTED_EXACT=$(F $weightedExact 9); WEIGHTED_FROM_DISPLAYED=$(F $weightedDisplayed 9); FINAL=$(F ([math]::Round($weightedExact,2)) 2)"
Write-Output "BASELINE_CHECKS: noncurrent_cash=$(F $ttmNoncurrentCash 3); owner_cash=$(F $ttmOwnerCash 3); excess_adjusted_owner_cash=$(F $ttmExcessAdjustedOwnerCash 3); bonus_after_tax=$(F $bonusAfterTax 3)"
Write-Output "PARTITION_CHECK=PASS; JSON_CHECK=PASS"
