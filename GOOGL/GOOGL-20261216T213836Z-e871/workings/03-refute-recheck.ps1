$ErrorActionPreference='Stop'
$refuteRoot=$PSScriptRoot
$newYield=.049d
$frontierWeight=.05d
$escrow=1d
$positionPrice=10d
$positionLiquidityDiscount=.10d
$assetAdjustment=$escrow+$positionPrice*$positionLiquidityDiscount
$unpaidDividendDays=31d
$frontier=@{
    Name='Frontier Release Limits'; P=$frontierWeight
    End5=@(332,75,24,64,14,6,147,23,18,4,1)
    End10=@(419,128,15,105,20,8,246,30,18,4.2,.8)
    SearchExtraTrough=.035d; SearchPrice=.014d; CloudPrice=-.035d
    Search5=.229d; Search10=.199d; Tac5=.139d; Tac10=.126d; Cloud5=.432d; Cloud10=.390d
    MidCap=.255d; LateCap=.175d; Rent10=.0195d; Sbc10=.062d; Waymo5=5d; Waymo10=4d; Return=.140d
}

# Replay the original model's operating calculations with today's documented corrections.
# The earlier model and its published outputs are left available for the next stage.
$body=[IO.File]::ReadAllText((Join-Path $refuteRoot '02-model-dcf.ps1'))
$body=$body.Substring(0,$body.IndexOf('function Write-Constants'))
$setup=@'
$TreasuryRate=$newYield
$Cases.A.P-=$frontierWeight
$Cases.H=$frontier
$Recovery.Cash-=$assetAdjustment
$Recovery.Preferred+=$PreferredFace*$PreferredCoupon*$unpaidDividendDays/360d
'@
$extraCompliance=@'
    if ($ID -eq 'H') { $shared += $revenue*(Get-Faded 0d .008d .005d $Period) }
    $sbc = $revenue*
'@
$substitutions=[ordered]@{
    '$PSScriptRoot'='$refuteRoot'
    'if ($Assumption) {'=$setup+[Environment]::NewLine+'if ($Assumption) {'
    'E { -.08d } B { .16d }'='H { .15d } E { -.08d } B { .16d }'
    'E { .76d } B { .83d }'='H { .91d } E { .76d } B { .83d }'
    '$PreferredDividend*$PreferredThirdYearFraction'='$PreferredDividend/2d'
    '$GFiberNoteFace*$GFiberNoteValueFraction'='$GFiberNoteFace*$GFiberNoteValueFraction-$assetAdjustment'
    '    $sbc = $revenue*'=$extraCompliance
}
foreach($pattern in $substitutions.Keys){
    if(!$body.Contains($pattern)){throw "Replay formula missing: $pattern"}
    $body=$body.Replace($pattern,$substitutions[$pattern])
}

$replayCall=@'
[pscustomobject]@{
    Baseline=(Evaluate $Assumptions $Rate)
    Lower=(Evaluate $Assumptions ($Rate-.01d))
    Higher=(Evaluate $Assumptions ($Rate+.01d))
    WithoutDebt=(Evaluate $Assumptions $Rate $true)
    Freeze=(Evaluate $Assumptions $Rate $false $true)
}
'@
$replay=& ([scriptblock]::Create($body+[Environment]::NewLine+$replayCall))
$published=Get-Content -LiteralPath (Join-Path $refuteRoot '03-refute-valuation-tables.md')
$publishedJson=$published[-1] | ConvertFrom-Json
$checks=@('Lower','Higher','WithoutDebt','Freeze')
$sumP=0d
$sumValue=0d
foreach($outcome in $publishedJson){
    $id=@(foreach($result in $replay.Baseline.Results.Values){if($result.Name -ceq $outcome.name){$result.ID}})
    if($id.Count -ne 1){throw "Identification problem for $($outcome.name)"}
    $id=$id[0]
    $current=$replay.Baseline.Results[$id]
    $probability=[decimal]$outcome.probability
    $printedValue=[decimal]$outcome.fair_value
    if($current.Probability -ne $probability -or [decimal]::Round($current.Value,2) -ne $printedValue){throw "Replay difference for $id"}
    $caseLine=@($published | Select-String -Pattern ('^\| '+$id+' \|'))[0].Line
    $parts=$caseLine.Split('|')
    for($i=0;$i -lt 4;$i++){
        $fromAudit=[decimal]($parts[$i+6].Trim())
        if([decimal]::Round($replay.($checks[$i]).Results[$id].Value,2) -ne $fromAudit){throw "Sensitivity replay difference for $id"}
    }
    $sumP+=$probability
    $sumValue+=$printedValue*$probability
    '{0} | {1} | {2:N2} | raw {3:N6} | sensitivities agree' -f $id,$probability,$printedValue,$current.Unfloored
}
if([math]::Abs($sumP-1d) -gt .000000001d){throw 'Replay probabilities do not sum to one.'}
'Printed weighted per share {0:N6}; to the cent {0:N2}; second engine unrounded {1:N8}; p-total {2:N12}' -f $sumValue,$replay.Baseline.Weighted,$sumP

$ledgerFile=Join-Path $refuteRoot '03-refute-change-log.md'
$ledger=Select-String -LiteralPath $ledgerFile -Pattern '^\| F[1-5] \|'
$ledgerKeys=@{}
foreach($entry in $ledger){
    $columns=$entry.Line.Split('|')
    $step=[int]$columns[1].Trim().Substring(1)
    $id=$columns[2].Trim()
    $ledgerKeys["F${step}-$id"]=$true
    $stages=@($published | Select-String -Pattern ('^\| '+$id+' \|'))[-1].Line.Split('|')
    $printed=$columns[4].Trim().Split('>')
    $recordedBefore=$printed[0].TrimEnd(' ','-')
    $recordedAfter=[decimal]$printed[1].Trim()
    $rawBefore=$stages[$step+1].Trim()
    $rawAfter=[decimal]$stages[$step+2].Trim()
    if($rawBefore){
        if([decimal]$recordedBefore -ne [decimal]::Round([math]::Max(0d,[decimal]$rawBefore),2)){throw "Change log before F${step} $id differs."}
    }elseif($recordedBefore -ne 'New'){throw "Change log before F${step} $id should be New."}
    if($recordedAfter -ne [decimal]::Round([math]::Max(0d,$rawAfter),2)){throw "Change log after F${step} $id differs."}
    $probabilityText=$columns[3].Trim().Split('>')
    $probabilityBeforeText=$probabilityText[0].TrimEnd(' ','-')
    $checkAfter=$replay.Baseline.Results[$id].Probability
    $checkBefore=$checkAfter
    if($id -eq 'A' -and $step -lt 4){$checkAfter+=$frontierWeight}
    if($id -eq 'A' -and $step -le 4){$checkBefore+=$frontierWeight}
    if($id -eq 'H' -and $step -eq 4){
        if($probabilityBeforeText -ne 'New'){throw 'H initial probability must say New.'}
    }elseif([decimal]$probabilityBeforeText -ne $checkBefore){throw "Change log starting probability F${step} $id differs."}
    if([decimal]$probabilityText[1].Trim() -ne $checkAfter){throw "Change log ending probability F${step} $id differs."}
}
foreach($step in (1..5)){
    $ids='A','B','C','D','E','F','G'
    if($step -eq 4){$ids='A','H'}
    if($step -eq 5){$ids+='H'}
    foreach($id in $ids){if(!$ledgerKeys.ContainsKey("F${step}-$id")){throw "Missing change log row F${step} $id."}}
}
'All 31 change-log rows match the values and probabilities for their stages.'
