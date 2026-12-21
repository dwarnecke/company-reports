param([switch]$WriteTables)
$ErrorActionPreference='Stop'

# Output checks and comparison calculations, USD billions except per-share figures.
$shares=7.446194552d
$r=.096d
$g=.0325d
$vertexStandingProfit=125.742d
$oldCases=@('A','B','C','D','E','F','G')
$stages=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-stages.csv')
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$forecast=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-forecast.csv')
$json=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$totalWeight=0d; $weighted=0d
for($i=0;$i -lt $values.Count;$i++){
    $printed=$values[$i]; $j=$json[$i]
    if($printed.Name -cne $j.name -or [decimal]$printed.Weight -ne [decimal]$j.probability -or [decimal]$printed.Display -ne [decimal]$j.fair_value){ throw "Table/JSON mismatch at $($printed.ID)" }
    $totalWeight+=[decimal]$j.probability
    $weighted+=[decimal]$j.probability*[decimal]$j.fair_value
    if($printed.ID -eq 'H'){continue}
    $cash=0d
    foreach($row in $forecast | Where-Object ID -eq $printed.ID){
        if([math]::Abs([double]$row.Assets-[double]$row.OpLiabs-[double]$row.Debt-[double]$row.Equity) -gt 1e-8){throw "Balance sheet: $($row.ID) period $($row.Period)"}
        $cash+=[decimal]$row.Owner/[decimal][math]::Pow([double](1+$r),[int]$row.Period)
    }
    $terminal=[decimal]$printed.TerminalCF/($r-$g)/[decimal][math]::Pow([double](1+$r),[int]$printed.TermYear)
    $pv=($cash+$terminal+[decimal]$printed.Excess)/$shares
    if([math]::Round($pv,2,[MidpointRounding]::AwayFromZero) -ne [decimal]$printed.Display){throw "Present value: $($printed.ID)"}
}
$finalStage=$stages[-1].Stage
foreach($s in $stages | Where-Object Stage -eq $finalStage){
    $v=$values | Where-Object ID -eq $s.ID
    if([decimal]$s.Value -ne [decimal]$v.Display -or [decimal]$s.Weight -ne [decimal]$v.Weight){throw "Final change-log mismatch: $($s.ID)"}
}
if($totalWeight -ne 1d -or [math]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne [decimal]$stages[-1].Weighted){throw 'Probability or weighted value check failed'}
'Verified {0} annual balance sheets; sum of probabilities {1:F2}; rounded outcome table recomputes from {2:F4} to {2:F2}' -f $forecast.Count,$totalWeight,$weighted
'VertexUno standing company at audit discount rate before assets/funding: {0:F2}' -f ($vertexStandingProfit/$shares/$r)

$rows=[System.Collections.Generic.List[string]]::new()
$rows.Add('| Period | A | B | C | D | E | F | G |')
$rows.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
for($period=1;$period -le 20;$period++){
    $fields=@("$period")
    foreach($id in $oldCases){
        $f=$forecast | Where-Object {$_.ID -eq $id -and [int]$_.Period -eq $period}
        if(!$f){$fields+='-';continue}
        $fields+=('{0:F1}/{1:F1}/{2:F1}/{3:F1}/{4:F1}' -f [double]$f.NI,[double]$f.Borrow,[double]$f.Owner,[double]$f.Debt,[double]$f.Equity)
    }
    $rows.Add('| '+($fields -join ' | ')+' |')
}
if($WriteTables){
    $rows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-financing.md') -Encoding UTF8
    $tests=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
    $outcomes=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
    foreach($v in $values){
        if($v.ID -ne 'H'){$tests+=('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $v.ID,[decimal]$v.Minus,[decimal]$v.Plus,[decimal]$v.Without,[decimal]$v.Held)}
        $outcomes+=('| {0} | {1} | {2:F2} | {3:F2} |' -f $v.ID,$v.Name,[decimal]$v.Weight,[decimal]$v.Display)
    }
    $log=@('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
    $stageNames=@($stages | Select-Object -ExpandProperty Stage -Unique)
    for($i=1;$i -lt $stageNames.Count;$i++){
        $before=$stages | Where-Object Stage -eq $stageNames[$i-1]
        foreach($after in $stages | Where-Object Stage -eq $stageNames[$i]){
            $prior=$before | Where-Object ID -eq $after.ID
            if(!$prior){$log+=('| F{0} | {1} | 0.00 -> {2:F2} | - -> {3:F2} |' -f $i,$after.ID,[decimal]$after.Weight,[decimal]$after.Value);continue}
            if($prior.Value -ne $after.Value -or $prior.Weight -ne $after.Weight){$log+=('| F{0} | {1} | {2:F2} -> {3:F2} | {4:F2} -> {5:F2} |' -f $i,$after.ID,[decimal]$prior.Weight,[decimal]$after.Weight,[decimal]$prior.Value,[decimal]$after.Value)}
        }
    }
    ($tests+''+$log+''+$outcomes) | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation-tables.md') -Encoding UTF8
}
$rows
