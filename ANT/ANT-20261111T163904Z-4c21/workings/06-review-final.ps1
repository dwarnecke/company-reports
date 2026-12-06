# Review-stage audit of the final Anthropic outcome model.
# USD millions, shares millions, and decimal rates unless stated otherwise.
# This script consumes the explicit driver register in 04-refute-recompute.ps1,
# but independently recalculates discounting, capitalization, audit tests, and JSON.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the corrected driver register and schedule builder without its report text.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Assert-DecimalClose {
 param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
 if([math]::Abs($Actual-$Expected) -gt $Tolerance){
  throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"
 }
}

[decimal]$reviewKnown=(D '7.5')/(D '2.5')
if($reviewKnown -ne (D '3')){throw 'Review decimal arithmetic test failed'}

# Final values and descriptions from the refute/compare outcome table.
$Expected=@(
 [pscustomobject]@{Id='O1';Name='Frontier Platform';P=D '.22';Value=D '82.507500';Description='Repeated frontier releases plus first-party platform adoption produce positive cumulative owner cash flow and a period-10 owner-cash margin of at least 20% before material external borrowing.'},
 [pscustomobject]@{Id='O2';Name='Enterprise Utility';P=D '.33';Value=D '38.711623';Description='The company remains solvent but follows the residual enterprise-utility path, monetizing business adoption without satisfying the frontier-platform, value-squeeze, or frontier-exit tests.'},
 [pscustomobject]@{Id='O3';Name='Value Squeeze';P=D '.23';Value=D '6.640207';Description='Frontier relevance persists, but supplier and customer pressure leaves cumulative owner cash flow nonpositive and period-10 owner-cash margin at or below 5%.'},
 [pscustomobject]@{Id='O4';Name='Frontier Exit';P=D '.14';Value=D '4.897366';Description='The company remains solvent while frontier relevance is persistently lost, causing revenue contraction and only a small late-period recovery.'},
 [pscustomobject]@{Id='O5';Name='Capital Break';P=D '.08';Value=D '0';Description='A funding, covenant, restructuring, or liquidation event occurs before an operating path resolves, and common equity receives no recovery.'}
)

# Recompute the reported TTM baseline wherever the corrections rely on it.
$ExpectedTtm=@{
 'Revenue'=D '35282'; 'Net income'=D '-120897'; 'D&A'=D '266';
 'Capex'=D '945'; 'Working-capital investment'=D '-1355';
 'Other reinvestment'=D '1958'; 'Net borrowing'=D '1312'
}
foreach($b in $Baseline){
 [decimal]$ttm=$b.FY+$b.CY-$b.PY
 Assert-DecimalClose $ttm $ExpectedTtm[$b.Line] (D '0') "TTM $($b.Line)"
}
[decimal]$reviewOwnerCash=$ExpectedTtm['Net income']+$ExpectedTtm['D&A']-$ExpectedTtm['Capex']-$ExpectedTtm['Working-capital investment']-$ExpectedTtm['Other reinvestment']+$ExpectedTtm['Net borrowing']
Assert-DecimalClose $reviewOwnerCash (D '-120867') (D '0') 'TTM owner cash'

# Independently discount each corrected schedule. This intentionally does not call PV().
$Review=@()
foreach($scenario in $Scenarios){
 $model=Build $scenario $true
 [decimal]$df=1; [decimal]$pvRows=0
 foreach($row in $model.Rows){
  $df*=((D '1')+$R)
  $pvRows+=$row.OC/$df
 }
 [decimal]$terminalValue=$model.TerminalOC/($R-$G)
 [decimal]$pvFuture=$pvRows+$terminalValue/$df
 [decimal]$equity=$pvFuture+$NonOperatingBeforeRemainingNote
 [decimal]$perShare=$equity/($BaseShares+$RolloverFixedShares)
 if($perShare -lt 0){$perShare=0}
 $expectedRow=$Expected | Where-Object Id -eq $scenario.Id
 Assert-DecimalClose $perShare $expectedRow.Value (D '.000001') "$($scenario.Id) final value"
 if($model.Rows.Count -ne 10){throw "$($scenario.Id) does not have ten forecast periods"}
 $Review += [pscustomobject]@{
  Id=$scenario.Id;PVRows=$pvRows;TerminalOC=$model.TerminalOC;
  TerminalValue=$terminalValue;DF10=$df;PVFuture=$pvFuture;
  Equity=$equity;PerShare=$perShare;Difference=$perShare-$expectedRow.Value
 }
}

# Capital-break mechanism: pre-event receipts plus zero common recovery.
[decimal]$o5df1=(D '1')+$R
[decimal]$o5df2=$o5df1*((D '1')+$R)
[decimal]$o5Pv=(D '-25920')/$o5df1+(D '-69205')/$o5df2
[decimal]$o5Unfloored=($o5Pv+$OldNonOperating)/$BaseShares
[decimal]$o5Value=if($o5Unfloored -gt 0){$o5Unfloored}else{D '0'}
Assert-DecimalClose $o5Pv (D '-81528.9') (D '.1') 'O5 pre-event PV'
Assert-DecimalClose $o5Value (D '0') (D '0') 'O5 floored value'
$Review += [pscustomobject]@{Id='O5';PVRows=$o5Pv;TerminalOC=D '0';TerminalValue=D '0';DF10=$o5df2;PVFuture=$o5Pv;Equity=$o5Pv+$OldNonOperating;PerShare=$o5Value;Difference=D '0'}

# Reproduce the staged R1 and R2 corrections and their weighted effects.
$Stages=@()
foreach($scenario in $Scenarios){
 $oldModel=Build $scenario $false; $newModel=Build $scenario $true
 [decimal]$oldDf=1;[decimal]$oldPvRows=0
 foreach($row in $oldModel.Rows){$oldDf*=((D '1')+$R);$oldPvRows+=$row.OC/$oldDf}
 [decimal]$oldPv=$oldPvRows+($oldModel.TerminalOC/($R-$G))/$oldDf
 [decimal]$oldValue=($oldPv+$OldNonOperating)/$BaseShares;if($oldValue -lt 0){$oldValue=0}
 [decimal]$newDf=1;[decimal]$newPvRows=0
 foreach($row in $newModel.Rows){$newDf*=((D '1')+$R);$newPvRows+=$row.OC/$newDf}
 [decimal]$newPv=$newPvRows+($newModel.TerminalOC/($R-$G))/$newDf
 [decimal]$r1Value=($newPv+$OldNonOperating)/$BaseShares;if($r1Value -lt 0){$r1Value=0}
 [decimal]$r2Value=($newPv+$NonOperatingBeforeRemainingNote)/($BaseShares+$RolloverFixedShares);if($r2Value -lt 0){$r2Value=0}
 $Stages += [pscustomobject]@{Id=$scenario.Id;P=$scenario.P;Original=$oldValue;AfterR1=$r1Value;Final=$r2Value;R1Effect=$r1Value-$oldValue;R2Effect=$r2Value-$r1Value}
}
$Stages += [pscustomobject]@{Id='O5';P=D '.08';Original=D '0';AfterR1=D '0';Final=D '0';R1Effect=D '0';R2Effect=D '0'}
[decimal]$weightedOriginal=0;[decimal]$weightedR1=0;[decimal]$weightedFinal=0
foreach($stage in $Stages){
 $weightedOriginal+=$stage.P*$stage.Original
 $weightedR1+=$stage.P*$stage.AfterR1
 $weightedFinal+=$stage.P*$stage.Final
}
Assert-DecimalClose $weightedFinal (D '33.139365') (D '.000001') 'Unrounded weighted value'

# Probability, IDs, change-log coverage, and final-table checks.
[decimal]$probabilitySum=($Expected | ForEach-Object P | Measure-Object -Sum).Sum
Assert-DecimalClose $probabilitySum (D '1') (D '.000000001') 'Probability sum'
if(($Expected.Id | Select-Object -Unique).Count -ne $Expected.Count){throw 'Outcome IDs are not unique'}
foreach($required in 'O1','O2','O3','O4','O5'){
 if(-not ($Expected.Id -contains $required)){throw "Missing outcome $required"}
}
$refuteDocument=Get-Content -Raw -Path (Join-Path $PSScriptRoot '..\04-refute.md')
foreach($changed in 'O1','O2','O3','O4'){
 if($refuteDocument -notmatch "\| R1 \| $changed \|"){throw "R1 change log missing $changed"}
 if($refuteDocument -notmatch "\| R2 \| $changed \|"){throw "R2 change log missing $changed"}
}
if($refuteDocument -notmatch '\| R3 \| O2 \|'){throw 'R3 change log missing O2'}

# Exhaustively test the corrected ordered partition over all truth combinations.
# The ordered rule is: capital break, frontier exit, value squeeze, frontier
# platform, then Enterprise Utility as the solvent residual.
$PartitionCounts=@{O1=0;O2=0;O3=0;O4=0;O5=0}
for($mask=0;$mask -lt 16;$mask++){
 [bool]$capitalBreak=($mask -band 1) -ne 0
 [bool]$frontierExit=($mask -band 2) -ne 0
 [bool]$valueSqueeze=($mask -band 4) -ne 0
 [bool]$frontierPlatform=($mask -band 8) -ne 0
 [string]$assigned=if($capitalBreak){'O5'}elseif($frontierExit){'O4'}elseif($valueSqueeze){'O3'}elseif($frontierPlatform){'O1'}else{'O2'}
 $PartitionCounts[$assigned]++
 if(-not $PartitionCounts.ContainsKey($assigned)){throw "Partition assigned unknown outcome $assigned"}
}
if(($PartitionCounts.Values | Measure-Object -Sum).Sum -ne 16){throw 'Partition is not exhaustive'}

# Build, serialize, parse, and validate the exact final JSON representation.
$JsonRows=@()
foreach($e in $Expected){
 [decimal]$rounded=[decimal]::Round($e.Value,2,[MidpointRounding]::AwayFromZero)
 $JsonRows += [ordered]@{id=$e.Id;name=$e.Name;description=$e.Description;probability=$e.P;fair_value=$rounded}
}
$json=$JsonRows | ConvertTo-Json -Depth 4
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne $Expected.Count){throw 'JSON outcome count mismatch'}
if(($parsed.id | Select-Object -Unique).Count -ne $parsed.Count){throw 'JSON IDs are not unique'}
[decimal]$jsonProbability=0;[decimal]$jsonWeighted=0
foreach($p in $parsed){
 if($p.probability -is [string] -or $p.fair_value -is [string]){throw "JSON numeric field serialized as text for $($p.id)"}
 $match=$Expected | Where-Object Id -eq $p.id
 if($null -eq $match){throw "JSON contains unknown ID $($p.id)"}
 if($p.name -ne $match.Name -or $p.description -ne $match.Description){throw "JSON text mismatch for $($p.id)"}
 [decimal]$jsonProbability+=[decimal]$p.probability
 [decimal]$jsonWeighted+=([decimal]$p.probability)*([decimal]$p.fair_value)
}
Assert-DecimalClose $jsonProbability (D '1') (D '.000000001') 'JSON probability sum'
Assert-DecimalClose ([decimal]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero)) (D '33.14') (D '0') 'JSON weighted value'

Write-Output "Review decimal test: 7.5 / 2.5 = $reviewKnown"
Write-Output "TTM owner cash: $reviewOwnerCash"
Write-Output 'Recomputed final DCF: ID|PV rows|Terminal OC|Terminal value at P10|DF10|PV future|Equity|Per share|Difference from table'
foreach($x in $Review){
 Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $x.Id,(F $x.PVRows 6),(F $x.TerminalOC 6),(F $x.TerminalValue 6),(F $x.DF10 12),(F $x.PVFuture 6),(F $x.Equity 6),(F $x.PerShare 6),(F $x.Difference 6))
}
Write-Output 'Staged corrections: ID|Original|After R1|Final after R2|R1 effect|R2 effect'
foreach($x in $Stages){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $x.Id,(F $x.Original 6),(F $x.AfterR1 6),(F $x.Final 6),(F $x.R1Effect 6),(F $x.R2Effect 6))}
Write-Output ("Weighted|{0}|{1}|{2}|{3}|{4}" -f (F $weightedOriginal 6),(F $weightedR1 6),(F $weightedFinal 6),(F ($weightedR1-$weightedOriginal) 6),(F ($weightedFinal-$weightedR1) 6))
Write-Output ("Checks: probability sum={0}; unrounded weighted={1}; rounded weighted={2}; JSON rounded weighted={3}; partition assignments={4}" -f (F $probabilitySum 9),(F $weightedFinal 6),(F ([decimal]::Round($weightedFinal,2,[MidpointRounding]::AwayFromZero)) 2),(F ([decimal]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero)) 2),(($PartitionCounts.GetEnumerator() | Sort-Object Name | ForEach-Object {"$($_.Name):$($_.Value)"}) -join ','))
Write-Output 'Validated JSON:'
Write-Output $json
