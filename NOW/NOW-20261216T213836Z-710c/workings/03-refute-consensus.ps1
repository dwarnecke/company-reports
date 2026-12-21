$ErrorActionPreference = 'Stop'
# MarketScreener Income Statement, annual and quarterly tables, December 16, 2026.
# Units USD billions. 2028 Q4 is the annual estimate less published Q1-Q3 means.
$fy27Revenue = [decimal]19.251
$fy28Revenue = [decimal]22.756
$fy27Net = [decimal]2.197
$fy28Net = [decimal]3.274
$q4Revenue = [decimal[]]@(4.371, 5.135, 6.271)
$q4Net = [decimal[]]@(.4273, .6359, 1.0303)
$q1to3Revenue28 = [decimal[]]@(5.266, 5.508, 5.711)
$q1to3Net28 = [decimal[]]@(.6889, .6973, .8575)
$shares = [decimal]1.045986
$weights = @{A=[decimal]0.45;B=[decimal]0.25;C=[decimal]0.15;D=[decimal]0.09;E=[decimal]0.05;F=[decimal]0.01}
$decemberFraction = [decimal]15/92
if (($fy28Revenue-$q1to3Revenue28[0]-$q1to3Revenue28[1]-$q1to3Revenue28[2]) -ne $q4Revenue[2]) { throw 'Sales residual does not match.' }
if (($fy28Net-$q1to3Net28[0]-$q1to3Net28[1]-$q1to3Net28[2]) -ne $q4Net[2]) { throw 'Earnings residual does not match.' }
if (([decimal]100+([decimal]10-[decimal]20)*([decimal]1/10)) -ne [decimal]99){throw 'Date bridge check failed.'}
$sourceFiscalRevenue = @($fy27Revenue,$fy28Revenue)
$sourceFiscalNet = @($fy27Net,$fy28Net)
$before = @{A=[decimal]153.87;B=[decimal]244.24;C=[decimal]45.80;D=[decimal]198.80;E=[decimal]118.30;F=[decimal]0.00}
$model=@{}
$mixedRevenue=[decimal[]]@(0,0)
$mixedNI=[decimal[]]@(0,0)
foreach($id in 'A','B','C','D','E'){
    $rows=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-rebuilt-$id.csv"))
    $horizon=if($id -eq 'C'){10}else{20}
    if($rows.Count -ne $horizon){throw "Schedule $id has wrong number of periods."}
    foreach($row in $rows){ if([math]::Abs([decimal]$row.Error) -gt [decimal]0.00000001){throw "Schedule $id balance fails."} }
    $model[$id]=$rows
    for($i=0;$i -lt 2;$i++){
        $mixedRevenue[$i]+=$weights[$id]*[decimal]$rows[$i].Revenue
        $mixedNI[$i]+=$weights[$id]*[decimal]$rows[$i].NI
    }
}
for($i=0;$i -lt 2;$i++){
    $rebasedSales=$sourceFiscalRevenue[$i]+($q4Revenue[$i]-$q4Revenue[$i+1])*$decemberFraction
    $rebasedNI=$sourceFiscalNet[$i]+($q4Net[$i]-$q4Net[$i+1])*$decemberFraction
    $mostLikely=$model.A[$i]
    $revA=[decimal]$mostLikely.Revenue
    $niA=[decimal]$mostLikely.NI
    $gap=$rebasedNI-$niA
    $scale=($rebasedSales-$revA)*($niA/$revA)
    'P{0} consensus {1:F8} {2:F8} {3:F8} | weighted {4:F8} {5:F8} {6:F8} | A {7:F8} {8:F8} {9:F8} | gap {10:F8} scale {11:F8} residual {12:F8}' -f ($i+1),$rebasedSales,$rebasedNI,($rebasedNI/$shares),$mixedRevenue[$i],$mixedNI[$i],($mixedNI[$i]/$shares),$revA,$niA,($niA/$shares),$gap,$scale,($gap-$scale)
}
# Numerator-only outside comparisons. They deliberately do not change valuation inputs.
'CMBI $166.671bn / our shares = {0:F4}; Sikuli $104 x 1.04bn / our shares = {1:F4}; MCH $97.12 x 1.044bn / our shares = {2:F4}' -f ([decimal]166.671/$shares),([decimal]104*[decimal]1.04/$shares),([decimal]97.12*[decimal]1.044/$shares)
$jsonText=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-preview.json')
$outcomes=ConvertFrom-Json -InputObject (Get-Content -LiteralPath '03-refute-outcomes-preview.json' -Raw)
$ids='A','B','C','D','E','F'
$names='Workflow Expansion','Agent Orchestration Standard','Suite Displacement','Security Platform Consolidation','Procurement Restrictions','Liquidity Restructuring'
if($outcomes.Count -ne $ids.Count){throw 'JSON array length fails.'}
$sum=[decimal]0; $priorSum=[decimal]0; $sumP=[decimal]0
for($i=0;$i -lt $ids.Count;$i++){
    $row=$outcomes[$i]; $id=$ids[$i]; $p=[decimal]$row.probability; $v=[decimal]$row.fair_value
    if(($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $names[$i] -or $p -ne $weights[$id]){throw "JSON schema, name or probability fails for $id."}
    if(($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) -or $p % [decimal]0.01 -ne 0){throw "Probability steps fail for $id."}
    if($v -ne [decimal]::Round($v,2)){throw "Value precision fails for $id."}
    $sum+=$p*$v; $priorSum+=$p*$before[$id]; $sumP+=$p
    if($v -ne $before[$id]) { 'F1 {0} P {1:F2} -> {1:F2} Value {2:F2} -> {3:F2}' -f $id,$p,$before[$id],$v }
}
if([math]::Abs($sumP-1) -gt [decimal]0.000000001){throw 'Probability sum fails.'}
'Printed prior {0:F6} | Printed corrected {1:F6} | Change {2:F6} | total probability {3:F9}' -f $priorSum,$sum,($sum-$priorSum),$sumP
$jsonText
