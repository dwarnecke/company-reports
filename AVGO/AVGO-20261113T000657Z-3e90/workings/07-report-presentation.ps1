$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Presentation-only calculations from the recorded inputs. USD millions.
$LatestRevenue = [decimal]'63887'
$Segments = [ordered]@{
    'Semiconductor solutions' = [ordered]@{ Revenue=[decimal]'36858'; PriorRevenue=[decimal]'30096'; OperatingIncome=[decimal]'21232' }
    'Infrastructure software' = [ordered]@{ Revenue=[decimal]'27029'; PriorRevenue=[decimal]'21478'; OperatingIncome=[decimal]'20765' }
}
$Probabilities = @([decimal]'0.30',[decimal]'0.36',[decimal]'0.21',[decimal]'0.10',[decimal]'0.03')
$ExactValues = @([decimal]'393.59746709979459073347774774',[decimal]'177.67477643589729282481056834',[decimal]'183.44422719660748529455643997',[decimal]'64.582456971240874825172091254',[decimal]'0')
$Quote = [decimal]'364.36'

$KnownTest = [decimal]9 / [decimal]4
$WeightedFairValue = [decimal]0
for ($i = 0; $i -lt $Probabilities.Count; $i++) {
    $WeightedFairValue += $Probabilities[$i] * $ExactValues[$i]
}

"KNOWN TEST: 9 / 4 = $KnownTest"
foreach ($name in $Segments.Keys) {
    $x = $Segments[$name]
    $share = $x.Revenue / $LatestRevenue
    $growth = $x.Revenue / $x.PriorRevenue - [decimal]1
    $margin = $x.OperatingIncome / $x.Revenue
    "$name|share=$share|growth=$growth|margin=$margin"
}
"WEIGHTED FAIR VALUE: $WeightedFairValue"
"QUOTE MINUS WEIGHTED FAIR VALUE: $($Quote - $WeightedFairValue)"
"TOP OUTCOME MINUS QUOTE: $($ExactValues[0] - $Quote)"
