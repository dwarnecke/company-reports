$ErrorActionPreference='Stop'
$baseline=Get-Content .\02-model-valuation-tables.txt
$replicated=Get-Content .\03-refute-original-check.txt
$afterReturn=Get-Content .\03-refute-before-filed-amortization.txt
$corrected=Get-Content .\03-refute-corrected-check.txt
$names=[ordered]@{A='Incumbent Renewals';B='Private Fleet Conversions';C='Anchor Fleet Losses';D='Platform Capture';E='Creditor Restructuring'}
$logBefore=@{A=[decimal]18.66;B=[decimal]38.18;C=[decimal]7.52;D=[decimal]7.05;E=[decimal]0.00}
$logMid=@{A=[decimal]18.66;B=[decimal]37.19;C=[decimal]7.52;D=[decimal]7.05;E=[decimal]0.00}
$logAfter=@{A=[decimal]18.68;B=[decimal]37.21;C=[decimal]7.56;D=[decimal]7.09;E=[decimal]0.00}
$culture=[System.Globalization.CultureInfo]::InvariantCulture
[decimal]$probTotal=0
[decimal]$weighted=0
[decimal]$oldWeighted=0
$table=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$jsonLines=@()
function Find-Row($data,$id){
    $line=$data | Where-Object { $_ -like "SUMMARY|$id|*" }
    return ,($line.Split('|'))
}
foreach($id in $names.Keys){
    $before=Find-Row $baseline $id
    $replica=Find-Row $replicated $id
    $mid=Find-Row $afterReturn $id
    $after=Find-Row $corrected $id
    if([decimal]$before[3] -ne [decimal]::Round([decimal]$replica[3],4)){throw "Failed reproduction $id"}
    [decimal]$prob=$after[2]
    [decimal]$value=[decimal]::Round([decimal]$after[3],2)
    if([decimal]::Round([decimal]$before[3],2) -ne $logBefore[$id] -or [decimal]::Round([decimal]$mid[3],2) -ne $logMid[$id] -or $value -ne $logAfter[$id]){
        throw "Change log mismatch $id"
    }
    if($prob -ne [decimal]$before[2]){throw "Unlogged probability $id"}
    if($prob -lt 0 -or $prob -gt 1 -or ($prob -ge [decimal]0.10 -and $prob %[decimal]0.05 -ne 0) -or $prob %[decimal]0.01 -ne 0){throw "Invalid probability increment $id"}
    $probTotal+=$prob
    $weighted+=$prob*$value
    $oldWeighted+=$prob*$logBefore[$id]
    $quotedName=ConvertTo-Json -InputObject $names[$id] -Compress
    $probText=$prob.ToString('0.00',$culture)
    $valueText=$value.ToString('0.00',$culture)
    $table+='| {0} | {1} | {2} | {3}{4} |' -f $id,$names[$id],$probText,[char]36,$valueText
    $jsonLines+='  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $quotedName,$probText,$valueText
}
if([math]::Abs($probTotal-1) -gt [decimal]0.000000001){throw 'Final probability check'}
if([decimal]::Round($weighted,2) -ne [decimal]19.35){throw 'Final weighted value check'}
$newline=[Environment]::NewLine
$json='['+$newline+($jsonLines -join (','+$newline))+$newline+']'
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $names.Count){throw 'Final JSON record count'}
$i=0
foreach($row in $parsed){
    $id=@($names.Keys)[$i]
    $after=Find-Row $corrected $id
    if(($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $names[$id] -or [decimal]$row.fair_value -ne $logAfter[$id] -or [decimal]$row.probability -ne [decimal]$after[2]){
        throw "Final JSON record $id mismatch"
    }
    $i++
}
$table
'Weighted from printed rows {0:F4} -> {1:F4}. Change to cents {2:F2}.' -f $oldWeighted,$weighted,([decimal]::Round($weighted,2)-[decimal]::Round($oldWeighted,2))
$json

