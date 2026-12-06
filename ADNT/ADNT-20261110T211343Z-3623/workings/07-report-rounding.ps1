$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test required before report calculations.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }

# Exact reviewed inputs.
$outcomes = @(
    [pscustomobject]@{ Name = 'Localized Renewal'; Probability = [decimal]'0.23'; Value = [decimal]'53.251876567290' },
    [pscustomobject]@{ Name = 'Incumbent Balance'; Probability = [decimal]'0.45'; Value = [decimal]'22.769947921371' },
    [pscustomobject]@{ Name = 'Footprint Erosion'; Probability = [decimal]'0.21'; Value = [decimal]'3.185565441351' },
    [pscustomobject]@{ Name = 'Strategic Combination'; Probability = [decimal]'0.08'; Value = [decimal]'22.769947921371' },
    [pscustomobject]@{ Name = 'Creditor Reset'; Probability = [decimal]'0.03'; Value = [decimal]'0' }
)

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}

# Terminal owner-cash margins, derived only from the recorded terminal schedules.
$terminalInputs = @(
    [pscustomobject]@{ Name = 'Localized Renewal'; Revenue = [decimal]'18993.3'; OwnerCash = [decimal]'380.0' },
    [pscustomobject]@{ Name = 'Incumbent Balance'; Revenue = [decimal]'17020.8'; OwnerCash = [decimal]'143.6' },
    [pscustomobject]@{ Name = 'Footprint Erosion'; Revenue = [decimal]'12374.7'; OwnerCash = [decimal]'31.1' }
)

"Known decimal test: $known"
"Probability total: $probabilityTotal"
"Weighted value: {0:F12}" -f $weightedValue
"Rounded weighted value (whole dollar): {0:F0}" -f $weightedValue
foreach ($input in $terminalInputs) {
    $margin = $input.OwnerCash / $input.Revenue
    "{0} terminal owner-cash margin: {1:P6}" -f $input.Name, $margin
}
