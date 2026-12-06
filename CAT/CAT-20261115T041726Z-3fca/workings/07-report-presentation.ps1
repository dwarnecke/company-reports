# Caterpillar final report presentation checks
# Inputs are copied from the completed analysis; no forecast is changed here.
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value,[Globalization.CultureInfo]::InvariantCulture) }

"Decimal sanity: {0}" -f ((D '.1') + (D '.2'))

$outcomes = @(
    [pscustomobject]@{Name='Power-led expansion'; P=D '.36'; Value=D '484.32'},
    [pscustomobject]@{Name='Synchronized buildout'; P=D '.20'; Value=D '578.95'},
    [pscustomobject]@{Name='Machine-cycle reset'; P=D '.25'; Value=D '391.93'},
    [pscustomobject]@{Name='Capacity overhang'; P=D '.13'; Value=D '218.44'},
    [pscustomobject]@{Name='Aftermarket erosion'; P=D '.05'; Value=D '279.51'},
    [pscustomobject]@{Name='Funding break'; P=D '.01'; Value=D '0.00'}
)
[decimal]$probability = 0
[decimal]$weightedRounded = 0
foreach ($o in $outcomes) {
    $probability += $o.P
    $weightedRounded += $o.P * $o.Value
    "{0}: {1:P0} x {2:C2} = {3:C6}" -f $o.Name,$o.P,$o.Value,($o.P*$o.Value)
}
"Probability: {0:N9}; weighted from table values: {1:C6}; rounded report value: {2:C0}" -f `
    $probability,$weightedRounded,[math]::Round($weightedRounded,0,[MidpointRounding]::AwayFromZero)

[decimal]$totalRevenue = 67589
$segments = @(
    [pscustomobject]@{Name='Construction Industries'; Revenue=D '25060'; Prior=D '25455'; Profit=D '4675'},
    [pscustomobject]@{Name='Resource Industries'; Revenue=D '12474'; Prior=D '12471'; Profit=D '1988'},
    [pscustomobject]@{Name='Power & Energy'; Revenue=D '32201'; Prior=D '28854'; Profit=D '6418'},
    [pscustomobject]@{Name='Financial Products'; Revenue=D '4220'; Prior=D '4053'; Profit=D '966'}
)
""
"Segment | revenue share | revenue growth | operating margin"
foreach ($s in $segments) {
    "{0} | {1:P1} | {2:P1} | {3:P1}" -f `
        $s.Name,($s.Revenue/$totalRevenue),(($s.Revenue/$s.Prior)-1),($s.Profit/$s.Revenue)
}
[decimal]$unallocated = -8-2888
"All Other plus corporate items and eliminations: {0}" -f $unallocated

[decimal]$quote = D '600.20'
[decimal]$topOutcome = D '578.95'
"Quote rounded: {0:C0}; top outcome rounded: {1:C0}; quote less top outcome: {2:C0}" -f `
    [math]::Round($quote,0,[MidpointRounding]::AwayFromZero), `
    [math]::Round($topOutcome,0,[MidpointRounding]::AwayFromZero), `
    [math]::Round(($quote-$topOutcome),0,[MidpointRounding]::AwayFromZero)
