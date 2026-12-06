# Rough scenario size only. All future inputs are research judgments.
# USD billions, except USD per barrel or USD thousands per metric ton.
# Oil-equivalent volumes and petroleum sales in millions daily. Products in million metric tons annually.
$commonCycleDrawdown = [decimal]0.46
$corporateExternalSales = [decimal]0.1
$daysInYearScale = [decimal]0.365
$outcomes = @(
    @{ID='A'; Probability=0.50; PreCycleSales=350; P5=@(5.35,23,5.60,130,22.7,1.11,8.1,2.55); P10=@(5.45,25,5.60,138,25.0,1.20,8.3,2.75); DeliveredLiquids=102; SubstituteEquivalent=11}
    @{ID='B'; Probability=0.15; PreCycleSales=360; P5=@(5.55,29,5.65,150,23.0,1.12,8.2,2.60); P10=@(5.85,31,5.85,165,25.5,1.20,8.6,2.80); DeliveredLiquids=111; SubstituteEquivalent=9}
    @{ID='C'; Probability=0.15; PreCycleSales=332; P5=@(4.95,19,5.25,115,22.4,1.05,7.7,2.50); P10=@(4.25,18,4.55,110,22.0,1.09,6.6,2.70); DeliveredLiquids=87; SubstituteEquivalent=22}
    @{ID='D'; Probability=0.09; PreCycleSales=344; P5=@(5.00,22,5.55,130,22.7,1.11,8.1,2.55); P10=@(4.90,23,5.55,138,25.0,1.20,8.3,2.75); DeliveredLiquids=102; SubstituteEquivalent=11}
    @{ID='E'; Probability=0.10; PreCycleSales=342; P5=@(4.95,22,5.55,130,22.7,1.11,8.1,2.55); P10=@(4.55,24,5.55,138,25.0,1.20,8.3,2.75); DeliveredLiquids=102; SubstituteEquivalent=11}
    @{ID='F'; Probability=0.01}
)
$totalProbability = [decimal]0
'ID | Period | Upstream | Energy Products | Chemical Products | Specialty Products | Corporate | Group'
foreach ($o in $outcomes) {
    $totalProbability += [decimal]$o.Probability
    if ($o.ID -eq 'F') { continue }
    foreach ($period in 'P5','P10') {
        $v = $o[$period]
        $upstream = [decimal]$v[0] * [decimal]$v[1] * $daysInYearScale
        $energy = [decimal]$v[2] * [decimal]$v[3] * $daysInYearScale
        $chemical = [decimal]$v[4] * [decimal]$v[5]
        $specialty = [decimal]$v[6] * [decimal]$v[7]
        $group = $upstream + $energy + $chemical + $specialty + $corporateExternalSales
        "$($o.ID) | $period | $([decimal]::Round($upstream,2)) | $([decimal]::Round($energy,2)) | $([decimal]::Round($chemical,2)) | $([decimal]::Round($specialty,2)) | $corporateExternalSales | $([decimal]::Round($group,2))"
    }
    $market = [decimal]$o.DeliveredLiquids + [decimal]$o.SubstituteEquivalent
    $share = [decimal]$o.P10[2] / $market * [decimal]100
    $trough = [decimal]$o.PreCycleSales * ([decimal]1 - $commonCycleDrawdown)
    "$($o.ID) | P2 trough revenue $([decimal]::Round($trough,1)) | P10 market $market | P10 share $([decimal]::Round($share,2))%"
}
if ($totalProbability -ne [decimal]1) { throw "Probabilities sum to $totalProbability." }
"Total probability: $totalProbability"

