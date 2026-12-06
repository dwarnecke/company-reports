# CTVA weigh-stage probability check
# Inputs are judgments from the weigh-stage outcome definitions.
[decimal]$innovationCompounds = 0.30
[decimal]$scaleReplacement = 0.45
[decimal]$commercialErosion = 0.15
[decimal]$legacyOverhang = 0.08
[decimal]$distress = 0.02

# Required decimal-arithmetic sanity check using repeated multiplication.
[decimal]$sanity = 1.10
$sanity = $sanity * 1.10
if ($sanity -ne 1.21) {
    throw "Decimal sanity check failed: expected 1.21, got $sanity"
}

[decimal]$total = $innovationCompounds + $scaleReplacement + $commercialErosion + $legacyOverhang + $distress
if ($total -ne 1.00) {
    throw "Outcome probabilities must sum to 1.00; got $total"
}

"Decimal sanity check: $sanity"
"Innovation compounds: $innovationCompounds"
"Scale replacement: $scaleReplacement"
"Commercial erosion: $commercialErosion"
"Legacy overhang: $legacyOverhang"
"Distress: $distress"
"Probability sum: $total"
