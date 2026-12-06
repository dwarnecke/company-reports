param([Parameter(Mandatory)][decimal]$CouponBn, [switch]$Write)
$ErrorActionPreference='Stop'
$old=Import-Csv -LiteralPath '03-refute-independent-values.csv'
$new=Import-Csv -LiteralPath '03-refute-corrected-values.csv'
$oldRows=Import-Csv -LiteralPath '03-refute-independent-schedules.csv'
$newRows=Import-Csv -LiteralPath '03-refute-corrected-schedules.csv'
$shares=[decimal]14.592305
$tol=[decimal]0.000000001
$totalP=[decimal]0; $fromPrinted=[decimal]0; $unrounded=[decimal]0
$priorUnrounded=[decimal]0; $effect=-$CouponBn/$shares
$jsonLines=[System.Collections.Generic.List[string]]::new()
function Round-Cent([decimal]$x){[decimal]::Round($x,2,[MidpointRounding]::AwayFromZero)}
function Verify([decimal]$a,[decimal]$b,[string]$label){if([math]::Abs($a-$b)-gt $tol){throw $label}}
function Money([decimal]$x){(Round-Cent $x).ToString('0.00',[cultureinfo]::InvariantCulture)}
if($old.Count -ne 7 -or $new.Count -ne 7){throw 'Outcome count'}
if($oldRows.Count -ne 70 -or $newRows.Count -ne 70){throw 'Schedule length'}
for($i=0;$i -lt 70;$i++){
    $original=$oldRows[$i]; $corrected=$newRows[$i]
    if($original.ID -ne $corrected.ID -or $original.Period -ne $corrected.Period){throw 'Order of schedules'}
    foreach($metric in @('Sales','EBIT','Interest','Tax','NI','DA','Capex','WCInvestment','OtherInvestment','Borrowing','OwnerCF','OperatingAssets','Debt','Equity')){
        Verify ([decimal]$original.$metric) ([decimal]$corrected.$metric) "$($corrected.ID) operating schedule $metric"
    }
    Verify ([decimal]$corrected.OperatingAssets) ([decimal]$corrected.Debt+[decimal]$corrected.Equity) 'Operating balance sheet'
}
for($i=0;$i -lt $new.Count;$i++){
    $a=$old[$i]; $b=$new[$i]
    if($a.ID -ne $b.ID -or $a.Name -ne $b.Name -or !$b.ID -or !$b.Name){throw 'Outcome identity'}
    $prob=[decimal]$b.Probability
    Verify $prob ([decimal]$a.Probability) 'Unchanged probability'
    $step=[decimal]0.05
    if($prob -lt [decimal]0.10){$step=[decimal]0.01}
    if($prob % $step -ne 0){throw 'Probability step'}
    foreach($metric in @('Value','Minus100','Plus100','NoDebt','Freeze')){
        Verify ([decimal]$b.$metric) ([decimal]$a.$metric+$effect) "$($b.ID) $metric cash bridge"
    }
    $cents=[decimal]$b.Printed
    Verify $cents (Round-Cent ([decimal]$b.Value)) 'Printed outcome value'
    $fromPrinted+=$prob*$cents; $totalP+=$prob; $unrounded+=$prob*[decimal]$b.Value
    $priorUnrounded+=$prob*[decimal]$a.Value
    $name=ConvertTo-Json $b.Name -Compress
    $p=$prob.ToString('0.00',[cultureinfo]::InvariantCulture)
    $jsonLines.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$p,(Money $cents)))
    "$($b.ID) $(Money ([decimal]$a.Value)) -> $(Money $cents) | $(Money ([decimal]$b.Minus100)) | $(Money ([decimal]$b.Plus100)) | $(Money ([decimal]$b.NoDebt)) | $(Money ([decimal]$b.Freeze)) | explicit PV=$(Money ([decimal]$b.PVExplicit)) | terminal PV=$(Money ([decimal]$b.PVTerminal))"
}
Verify $totalP 1 'Probability total'
Verify ($unrounded-$priorUnrounded) $effect 'Weighted correction'
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne $new.Count){throw 'JSON length'}
for($i=0;$i -lt $parsed.Count;$i++){
    $item=$parsed[$i]; $b=$new[$i]
    if(($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -ne $b.Name){throw 'JSON fields'}
    Verify ([decimal]$item.probability) ([decimal]$b.Probability) 'JSON probability'
    Verify ([decimal]$item.fair_value) ([decimal]$b.Printed) 'JSON fair value'
}
"Weight $totalP | raw weighted prior=$priorUnrounded corrected=$unrounded | correction $effect | from cents=$fromPrinted shows $(Money $fromPrinted)"
$json
if($Write){$json|Set-Content -LiteralPath '03-refute-validated-outcomes.json' -Encoding utf8}
