$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
$fx=[decimal]1.0704/[decimal]1.5461
$shares=[decimal]435.572041
# MarketScreener 2026-12-16 snapshot, CAD millions, quarterly and annual projected income statement.
$quarter2026Sales=[decimal]1113
$quarter2026Net=[decimal]240.5
$year2027Sales=[decimal]3992
$year2027Net=[decimal]1126
$quarter2027Sales=[decimal]1234
$year2028Sales=[decimal]4486
$year2028Net=[decimal]1370
$annual2026Sales=[decimal]3430
$annual2026Net=[decimal]504.2
$nineMonthSales=[decimal]2278.201
$nineMonthNet=[decimal]198.686
$reportedEps=@([decimal]1.037,[decimal]2.615,[decimal]3.557)
$win1=[decimal]350/365
$win2=[decimal]351/366
$qwin=[decimal]15/92
$fywin=[decimal]15/365
$results=Import-Csv -LiteralPath '03-refute-values.csv'
$annual=Import-Csv -LiteralPath '03-refute-annual.csv'
$modeled=Import-Csv -LiteralPath '02-model-annual.csv'
$prob=@{}; foreach($x in $results){$prob[$x.ID]=[decimal]$x.Probability}
$rebased=@{
1 = @((($quarter2026Sales*$qwin+$year2027Sales*$win1)*$fx),(($quarter2026Net*$qwin+$year2027Net*$win1)*$fx))
2 = @((($quarter2027Sales*$qwin+$year2028Sales*$win2)*$fx),(($year2027Net*$fywin+$year2028Net*$win2)*$fx))
}
function F([decimal]$v,[int]$d=2){$v.ToString("F$d",[cultureinfo]::InvariantCulture)}
$consensus=foreach($p in 1,2){
    $a=$annual|Where-Object {$_.ID -eq 'A' -and [int]$_.P -eq $p}
    $part=$rebased[$p]
    $weightedRev=[decimal]0;$weightedNI=[decimal]0
    foreach($x in ($annual|Where-Object {[int]$_.P -eq $p})){
       $weightedRev+=$prob[$x.ID]*[decimal]$x.Pr
       $weightedNI+=$prob[$x.ID]*[decimal]$x.NI
    }
    $difference=[decimal]$part[1]-[decimal]$a.NI
    $scale=([decimal]$part[0]-[decimal]$a.Pr)*[decimal]$a.NI/[decimal]$a.Pr
    $rest=$difference-$scale
    [pscustomobject]@{
        Period=$p; ConsensusRevenue=$part[0]; ConsensusNI=$part[1]; ConsensusEPS=$part[1]/$shares
        WeightedRevenue=$weightedRev;WeightedNI=$weightedNI;WeightedEPS=$weightedNI/$shares
        ARevenue=[decimal]$a.Pr;ANI=[decimal]$a.NI;AEPS=[decimal]$a.NI/$shares;Gap=$difference;Scale=$scale;Unassigned=$rest
    }
}
$consensus|Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath '03-refute-consensus.csv'
$diagnostics=@(
 "| Period | Series | Revenue | Net income | EPS |"
 "|---|---|---:|---:|---:|"
 foreach($row in $consensus){
  "| P$($row.Period) | Rebased consensus | $(F $row.ConsensusRevenue) | $(F $row.ConsensusNI) | $(F $row.ConsensusEPS 4) |"
  "| P$($row.Period) | Corrected probability-weighted | $(F $row.WeightedRevenue) | $(F $row.WeightedNI) | $(F $row.WeightedEPS 4) |"
  "| P$($row.Period) | Corrected A | $(F $row.ARevenue) | $(F $row.ANI) | $(F $row.AEPS 4) |"
 }
 ''
 '| Period | Net income gap | Basis | Scale | Margin |'
 '|---|---:|---|---:|---|'
 foreach($row in $consensus){
  "| P$($row.Period) | $(F $row.Gap) | Unavailable | $(F $row.Scale) | Unavailable separately ($((F $row.Unassigned)) unallocated basis and margin) |"
 }
 "Annual-consistent Q4 P1 option revenue $(F ((($annual2026Sales-$nineMonthSales)*$qwin+$year2027Sales*$win1)*$fx)), net $(F ((($annual2026Net-$nineMonthNet)*$qwin+$year2027Net*$win1)*$fx))"
 "Peralta translation-only $(F ([decimal]28.99*$fx*[decimal]435.533/$shares))"
 "MarketScreener translated target $(F ([decimal]163.47*$fx))"
)
$diagnostics|Set-Content -Encoding utf8 -LiteralPath '03-refute-consensus.md'
$diagnostics
$grids=@(
   '| ID | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |'
   '|---|---|---|---|---|---|---|---|---|---|'
   foreach($v in $results|Where-Object ID -ne 'H'){
      $rowCells=foreach($p in 2..10){
         $a=$annual|Where-Object {$_.ID -eq $v.ID -and [int]$_.P -eq $p}
         $b=$modeled|Where-Object {$_.ID -eq $v.ID -and [int]$_.P -eq $p}
         $beforeCost=[decimal]$b.InkPounds*[decimal]0.95*([decimal]0.6*[decimal]$b.Term+[decimal]0.4*[decimal]$b.ASP)
         (F ([decimal]$a.InkCost-$beforeCost) 1)+' / '+(F $a.NI 0)+' / '+(F $a.OCF 0)
      }
      '| '+$v.ID+' | '+($rowCells -join ' | ')+' |'
   }
)
$grids|Set-Content -Encoding utf8 -LiteralPath '03-refute-changed-schedules.md'
$grids
$outcomeTable=@(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach($x in $results){"| $($x.ID) | $($x.Name) | $(F $x.Probability) | $(F $x.Final) |"}
)
$outcomeTable|Set-Content -Encoding utf8 -LiteralPath '03-refute-outcome-table.md'
$changeLog=@(
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---|---|'
    foreach($link in @(@('F1','Old','F1'),@('F2','F1','F2'),@('F3','F2','Final'))){
        foreach($x in $results){
            if([decimal]$x.($link[1]) -eq [decimal]$x.($link[2])){continue}
            "| $($link[0]) | $($x.ID) | $(F $x.Probability) -> $(F $x.Probability) | $(F $x.($link[1])) -> $(F $x.($link[2])) |"
        }
    }
)
$changeLog|Set-Content -Encoding utf8 -LiteralPath '03-refute-change-log.md'
$changeLog
$entries=foreach($x in $results){
    $serializedName=ConvertTo-Json -InputObject $x.Name -Compress
    '  {"name": '+$serializedName+', "probability": '+(F $x.Probability)+', "fair_value": '+(F $x.Final)+'}'
}
$json="[`n"+($entries -join ",`n")+"`n]"
$json|Set-Content -Encoding utf8 -LiteralPath '03-refute-outcomes.json'
$verify=ConvertFrom-Json -InputObject $json
if($verify.Count -ne $results.Count){throw 'JSON count mismatch'}
$s=[decimal]0;$v=[decimal]0
for($i=0;$i -lt $verify.Count;$i++){
    $line=$verify[$i]
    if(($line.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $line.name -ne $results[$i].Name -or (F $line.fair_value) -ne (F $results[$i].Final) -or (F $line.probability) -ne (F $results[$i].Probability)){throw 'JSON value or shape mismatch'}
    $p=[decimal]$line.probability
    if(($p*100)%1 -ne 0 -or ($p -ge [decimal]0.10 -and ($p*100)%5 -ne 0)){throw 'Probability increments invalid'}
    $s+=$p
    $v+=$p*[decimal]$line.fair_value
}
if([math]::Abs($s-1) -gt [decimal]0.000000001 -or (F $v) -ne '20.84'){throw 'Printed weighted value or probability sum mismatch'}
"Final weighted $(F $v 6), exactly $(F $v) to cent. Sum $(F $s 9)."



