$ErrorActionPreference = 'Stop'

# Inputs copied from the final review and the report records.
[decimal]$Quote = 453.46
[decimal]$WeightedFairValue = 232.4915
[decimal]$HighOutcomeValue = 442.08

$Outcomes = @(
    [ordered]@{ Name = 'Platform standard'; Probability = [decimal]0.25; Value = [decimal]442.08; Minus100 = [decimal]549.32; Plus100 = [decimal]368.78; NoBorrow = [decimal]431.28; Held = [decimal]372.09 },
    [ordered]@{ Name = 'Merchant challenger'; Probability = [decimal]0.50; Value = [decimal]217.75; Minus100 = [decimal]261.58; Plus100 = [decimal]186.61; NoBorrow = [decimal]210.98; Held = [decimal]202.93 },
    [ordered]@{ Name = 'Capacity overreach'; Probability = [decimal]0.15; Value = [decimal]68.19; Minus100 = [decimal]80.92; Plus100 = [decimal]58.95; NoBorrow = [decimal]66.24; Held = [decimal]34.35 },
    [ordered]@{ Name = 'Architecture erosion'; Probability = [decimal]0.08; Value = [decimal]35.85; Minus100 = [decimal]39.29; Plus100 = [decimal]33.08; NoBorrow = [decimal]35.59; Held = [decimal]32.69 },
    [ordered]@{ Name = 'Financial restructuring'; Probability = [decimal]0.02; Value = [decimal]0.00 }
)

$Segments = @(
    [ordered]@{ Name = 'Data Center'; Revenue = [decimal]16635; PriorRevenue = [decimal]12579; OperatingIncome = [decimal]3603 },
    [ordered]@{ Name = 'Client and Gaming'; Revenue = [decimal]14550; PriorRevenue = [decimal]9649; OperatingIncome = [decimal]2855 },
    [ordered]@{ Name = 'Embedded'; Revenue = [decimal]3454; PriorRevenue = [decimal]3557; OperatingIncome = [decimal]1243 }
)
[decimal]$TotalRevenue = 34639

# Small known calculation before report calculations.
[decimal]$known = [decimal]0.20 + [decimal]0.30
if ($known -ne [decimal]0.50) { throw 'Known decimal check failed.' }
"Known decimal check: 0.20 + 0.30 = $known"

[decimal]$probabilitySum = 0
[decimal]$weightedCheck = 0
foreach ($outcome in $Outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedCheck += $outcome.Probability * $outcome.Value
    "{0}: rounded value {1:N0}" -f $outcome.Name, ([decimal]::Round($outcome.Value, 0, [MidpointRounding]::AwayFromZero))
}
"Probability sum: {0:N2}" -f $probabilitySum
"Weighted value from printed outcome values: {0:N4}; report rounded: {1:N0}" -f $weightedCheck, ([decimal]::Round($weightedCheck, 0, [MidpointRounding]::AwayFromZero))
"Quote less high outcome: {0:N2}; quote premium to weighted value: {1:P2}" -f ($Quote - $HighOutcomeValue), (($Quote / $WeightedFairValue) - 1)

foreach ($segment in $Segments) {
    [decimal]$share = $segment.Revenue / $TotalRevenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - 1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    "{0}: revenue share {1:P2}; growth {2:P2}; margin {3:P2}" -f $segment.Name, $share, $growth, $margin
}

foreach ($column in @('Minus100','Plus100','NoBorrow','Held')) {
    [decimal]$weightedSensitivity = 0
    foreach ($outcome in $Outcomes | Where-Object { $_.Contains($column) }) {
        $weightedSensitivity += $outcome.Probability * $outcome[$column]
    }
    "Weighted {0}: {1:N4}; report rounded {2:N0}" -f $column, $weightedSensitivity, ([decimal]::Round($weightedSensitivity, 0, [MidpointRounding]::AwayFromZero))
}
