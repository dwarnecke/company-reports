
$ErrorActionPreference = 'Stop'
# Inputs come from the final outcome table, Focused Integration year ten, and the verified regular-session close.
$probabilities = [decimal[]]@(0.30,0.50,0.15,0.05)
$valuations = [decimal[]]@(7.70,7.54,2.31,0.00)
$focusedCash = [decimal]1.010
$focusedCommonCapital = [decimal]17.056
$focusedOrganicGrowth = [decimal]0.035
$verifiedClose = [decimal]12.25
if ([Math]::Round([decimal]100 / ([decimal]1.1 * [decimal]1.1),4) -ne [decimal]82.6446) { throw 'Decimal control failed' }
$weighted = [decimal]0
$totalProbability = [decimal]0
for ($i=0; $i -lt $probabilities.Count; $i++) {
    $weighted += $probabilities[$i]*$valuations[$i]
    $totalProbability += $probabilities[$i]
}
if ($totalProbability -ne 1) { throw 'Probability sum failed' }
$marketRate = [Math]::Round(($focusedCash/$focusedCommonCapital + $focusedOrganicGrowth)*200,0,[MidpointRounding]::AwayFromZero)/200
if ($marketRate -ne [decimal]0.095) { throw 'Market-rate check failed' }
"Weighted before report rounding: $weighted"
"Weighted whole-dollar presentation: $([Math]::Round($weighted,0,[MidpointRounding]::AwayFromZero))"
"Market rate: $marketRate"
"Regular session close before report rounding: $verifiedClose"

