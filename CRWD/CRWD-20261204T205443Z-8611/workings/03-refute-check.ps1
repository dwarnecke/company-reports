$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$caseList = 'A','B','C','D','E','F'
function Cents([decimal]$number) {
    [decimal]::Round($number,2,[MidpointRounding]::AwayFromZero)
}
$summary = foreach ($j in 0..3) {
    ,@(Import-Csv -LiteralPath (Join-Path $root "03-refute-stage-$j.csv"))
}
$model = @(Import-Csv -LiteralPath (Join-Path $root '02-model-results.csv'))
foreach($i in 0..5){
    if([math]::Abs([decimal]$summary[0][$i].Value-[decimal]$model[$i].Value) -gt [decimal]0.000000001) {throw "Original case $($caseList[$i]) mismatch"}
    if($i -lt 5) {
        [decimal]$required=[decimal]$summary[3][$i].TermNOPAT*[decimal]0.03/[decimal]$summary[3][$i].R
        if([math]::Abs([decimal]$summary[3][$i].TermInvest-$required) -gt [decimal]0.000000001){throw 'Terminal reinvestment mismatch'}
    }
}
[decimal]$prev=0
foreach($j in 0..3){
    [decimal]$now=0
    foreach($c in $summary[$j]){$now+=[decimal]$c.P*[decimal]$c.Value}
    'Stage {0} weighted={1:F9}; incremental={2:+0.000000000;-0.000000000;0.000000000}' -f $j,$now,($now-$prev)
    $prev=$now
}
$delta = foreach ($id in $caseList[0..4]) {
    $from=@(Import-Csv -LiteralPath (Join-Path $root "03-refute-audit-0-$id.csv"))
    $to=@(Import-Csv -LiteralPath (Join-Path $root "03-refute-audit-3-$id.csv"))
    for($i=0;$i -lt $from.Count;$i++){
        $b=$from[$i]
        $a=$to[$i]
        if([math]::Abs([decimal]$a.NI-[decimal]$b.NI) -lt [decimal]0.00000001){continue}
        [pscustomobject]@{ID=$id;P=$a.P;InterestBefore=$b.Interest;InterestAfter=$a.Interest;CreditBefore=$b.Credit;CreditAfter=$a.Credit;Tax=$a.Tax;NI=$a.NI;Owner=$a.Owner;LegacyPV=$a.PV}
    }
}
$delta | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $root '03-refute-changed-periods.csv')
$delta | Format-Table ID,P,@{n='OldInt';e={'{0:F4}' -f [decimal]$_.InterestBefore}},@{n='NewInt';e={'{0:F4}' -f [decimal]$_.InterestAfter}},@{n='OldCred';e={'{0:F4}' -f [decimal]$_.CreditBefore}},@{n='NewCred';e={'{0:F4}' -f [decimal]$_.CreditAfter}},@{n='Tax';e={'{0:F4}' -f [decimal]$_.Tax}},@{n='NI';e={'{0:F4}' -f [decimal]$_.NI}},@{n='Owner';e={'{0:F4}' -f [decimal]$_.Owner}},@{n='LegacyPV';e={'{0:F4}' -f [decimal]$_.LegacyPV}}
[decimal]$pSum=0;[decimal]$shownSum=0
$final = foreach ($row in $summary[3]) {
    [decimal]$pi=$row.P
    [decimal]$shown=Cents ([decimal]$row.Value)
    $pSum+=$pi
    $shownSum+=$pi*$shown
    if($pi -ge [decimal]0.10 -and ($pi / [decimal]0.05) % 1 -ne 0){throw 'Probability step mismatch'}
    if($pi -lt [decimal]0.10 -and ($pi / [decimal]0.01) % 1 -ne 0){throw 'Probability step mismatch'}
    [pscustomobject][ordered]@{name=$row.Name;probability=$pi;fair_value=$shown}
}
if([math]::Abs($pSum-1) -gt [decimal]0.000000001){throw 'Probability sum mismatch'}
$jsonLines = for($q=0;$q -lt $final.Count;$q++){
  $o=$final[$q]
  $comma=if($q -lt $final.Count-1){','}else{''}
  '  {' + '"name": ' + (ConvertTo-Json -Compress -InputObject $o.name) + ', "probability": ' + $o.probability.ToString([Globalization.CultureInfo]::InvariantCulture) + ', "fair_value": ' + $o.fair_value.ToString('F2',[Globalization.CultureInfo]::InvariantCulture) + '}' + $comma
}
$json='['+[Environment]::NewLine+($jsonLines -join [Environment]::NewLine)+[Environment]::NewLine+']'
$decoded=ConvertFrom-Json -InputObject $json
if($decoded.Count -ne 6){throw 'JSON count mismatch'}
for($j=0;$j -lt $decoded.Count;$j++){
    $d=$decoded[$j]
    if((($d.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value'){throw 'JSON shape mismatch'}
    if($d.name -cne $final[$j].name -or [decimal]$d.probability -ne $final[$j].probability -or [decimal]$d.fair_value -ne $final[$j].fair_value){throw 'JSON/table mismatch'}
}
Set-Content -LiteralPath (Join-Path $root '03-refute-outcomes.json') -Value $json -Encoding UTF8
'Weighted from displayed prices {0:F6}; to the cent {1:F2}' -f $shownSum,(Cents $shownSum)
$json


