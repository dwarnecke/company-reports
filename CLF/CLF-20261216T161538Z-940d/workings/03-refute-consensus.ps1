$ErrorActionPreference='Stop'

# MarketScreener December 16 retrieval, Annual Results and Quarterly Results.
# Net earnings are the published net income field, independent of the vendor's EPS estimate series.
$fy27=@{Sales=[decimal]23773; NI=[decimal]1494; EPS=[decimal]2.56}
$fy28=@{Sales=[decimal]22959; NI=[decimal]614.5; EPS=[decimal]1.63}
$q426=@{Sales=[decimal]5663; NI=[decimal]262; EPS=[decimal]0.46}
$q427=@{Sales=[decimal]5603; NI=[decimal]182; EPS=[decimal]0.36}
$shares=[decimal]572.584966
$quarterPart=[decimal]15/92
$part28=[decimal]351/366
$periods=@(
    @{P=1; Sales=$fy27.Sales+$quarterPart*($q426.Sales-$q427.Sales); NI=$fy27.NI+$quarterPart*($q426.NI-$q427.NI); QuotedEPS=$fy27.EPS+$quarterPart*($q426.EPS-$q427.EPS)},
    @{P=2; Sales=$fy28.Sales*$part28+$q427.Sales*$quarterPart; NI=$fy28.NI*$part28+$q427.NI*$quarterPart; QuotedEPS=$fy28.EPS*$part28+$q427.EPS*$quarterPart}
)
$rows=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$outcomes=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$consensus=foreach($period in $periods){
    $modelSales=[decimal]0
    $modelNI=[decimal]0
    $primary=$rows | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period.P }
    foreach($outcome in $outcomes){
        $view=$rows | Where-Object { $_.ID -eq $outcome.ID -and [int]$_.P -eq $period.P }
        # For the separate unconditional diagnostic only, E follows A prior to the modeled P3 event.
        if($outcome.ID -eq 'E'){$view=$primary}
        $modelSales += [decimal]$outcome.P*[decimal]$view.Revenue
        $modelNI += [decimal]$outcome.P*[decimal]$view.NetIncome
    }
    $aSales=[decimal]$primary.Revenue
    $aNI=[decimal]$primary.NetIncome
    $gap=$period.NI-$aNI
    $scale=($period.Sales-$aSales)*$aNI/$aSales
    [pscustomobject]@{
        Period=$period.P; ConsensusSales=$period.Sales; ConsensusNI=$period.NI; ConsensusEPS=$period.NI/$shares; QuotedEPS=$period.QuotedEPS
        ASales=$aSales; ANI=$aNI; AEPS=$aNI/$shares; WeightedSales=$modelSales; WeightedNI=$modelNI; WeightedEPS=$modelNI/$shares
        ConditionalSales=($modelSales-[decimal]0.05*$aSales)/[decimal]0.95
        ConditionalNI=($modelNI-[decimal]0.05*$aNI)/[decimal]0.95
        TotalGap=$gap; Scale=$scale; UnresolvedBasisAndMargin=$gap-$scale
    }
}
$consensus | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$consensus | ConvertTo-Csv -NoTypeInformation

$printed=foreach($outcome in $outcomes){
    [pscustomobject][ordered]@{
        name=$outcome.Name
        probability=[decimal]$outcome.P
        fair_value=[decimal]::Round([decimal]$outcome.Value,2,[MidpointRounding]::AwayFromZero)
    }
}
$total=[decimal]0
$mass=[decimal]0
foreach($item in $printed){
    if($item.probability -ge [decimal]0.10 -and ($item.probability % [decimal]0.05) -ne 0) { throw 'Probability step invalid' }
    if(($item.probability % [decimal]0.01) -ne 0) { throw 'Probability precision invalid' }
    $total+=$item.probability*$item.fair_value
    $mass+=$item.probability
}
if([math]::Abs($mass-1) -gt [decimal]0.000000001){throw 'Outcome probabilities do not sum to one'}
$jsonLines=foreach($item in $printed){
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $item.name -Compress),
        $item.probability.ToString('F2',[cultureinfo]::InvariantCulture),$item.fair_value.ToString('F2',[cultureinfo]::InvariantCulture)
}
$json="[`r`n"+($jsonLines -join ",`r`n")+"`r`n]"
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $printed.Count){throw 'Wrong JSON array size'}
for($index=0;$index -lt $printed.Count;$index++){
    if(($parsed[$index].psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$index].name -ne $printed[$index].name -or [decimal]$parsed[$index].probability -ne $printed[$index].probability -or
        [decimal]$parsed[$index].fair_value -ne $printed[$index].fair_value){throw "Wrong JSON row $index"}
}
$json | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-outcomes.json')
"Printed weighted value $total, rounded half up $([decimal]::Round($total,2,[MidpointRounding]::AwayFromZero))"
$json
