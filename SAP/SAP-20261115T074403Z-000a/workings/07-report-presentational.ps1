$ErrorActionPreference = 'Stop'

# SAP final-report presentation calculations.
# Inputs are copied from the completed analysis; no forecast input is changed.
# EUR millions except ratios and EUR per ADS-equivalent share.

$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

$groupRevenue2025 = [decimal]36800
$segments = @(
    [pscustomobject]@{Name='Applications, Technology & Support';Revenue2025=[decimal]32847;Revenue2024=[decimal]30248;Profit2025=[decimal]13345},
    [pscustomobject]@{Name='Core Services';Revenue2025=[decimal]3953;Revenue2024=[decimal]3927;Profit2025=[decimal]432}
)

'SEGMENT PRESENTATION RATIOS'
foreach ($s in $segments) {
    $share = $s.Revenue2025 / $groupRevenue2025
    $growth = $s.Revenue2025 / $s.Revenue2024 - 1
    $margin = $s.Profit2025 / $s.Revenue2025
    '{0}: share={1:P4}; growth={2:P4}; segment margin={3:P4}' -f $s.Name,$share,$growth,$margin
}

$outcomes = @(
    [pscustomobject]@{Name='Suite migration';Probability=[decimal]0.47;Value=[decimal]170.518294214},
    [pscustomobject]@{Name='Migration deferral';Probability=[decimal]0.25;Value=[decimal]100.916889558},
    [pscustomobject]@{Name='AI breakout';Probability=[decimal]0.18;Value=[decimal]250.707495935},
    [pscustomobject]@{Name='Agent disruption';Probability=[decimal]0.10;Value=[decimal]39.906018407}
)

$probabilitySum = [decimal]0
$weighted = [decimal]0
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $weighted += $o.Probability * $o.Value
}

''
'FINAL WEIGHTING'
'Probability sum={0}; weighted fair value={1:N9}; rounded whole euro={2:N0}' -f $probabilitySum,$weighted,([decimal]::Round($weighted,0,[MidpointRounding]::AwayFromZero))
if ($probabilitySum -ne [decimal]1) { throw 'Probability total failed.' }

