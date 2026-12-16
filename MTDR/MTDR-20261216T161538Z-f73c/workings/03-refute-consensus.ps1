$ErrorActionPreference='Stop'
# S&P Global Market Intelligence via Simply Wall St, annual table retrieved 2026-12-16.
$revenue=@([decimal]4349,[decimal]4821,[decimal]4776)
$earnings=@([decimal]832,[decimal]1191,[decimal]957)
$shares=[decimal]123.827774
$periodStart=[datetime]'2026-12-16'
$actualNineMonth=[decimal]526.900
$yahooQ4Revenue=[decimal]1280
$yahoo2027Revenue=[decimal]4820
$yahooQ4Eps=[decimal]2.45
$yahoo2027Eps=[decimal]9.60
$outcomes=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$diagnostics=Import-Csv (Join-Path $PSScriptRoot '03-refute-diagnostics.csv')
if (([decimal]0.1+[decimal]0.2) -ne [decimal]0.3){throw 'Decimal check failed'}
$weightedValue=[decimal]0
$probability=[decimal]0
$ordered=@()
foreach($outcome in $outcomes){
    $p=[decimal]$outcome.Probability
    $v=[decimal]$outcome.Value
    if($p -le 0 -or $p -ge 1 -or $p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)){
        throw "Disallowed probability $p"
    }
    if([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name) -or $v -lt 0){throw 'Invalid outcome'}
    $weightedValue+=$p*$v
    $probability+=$p
    $ordered+=[pscustomobject]@{name=$outcome.Name; probability=$p; fair_value=$v}
}
if([math]::Abs([decimal]($probability-1)) -gt [decimal]0.000000001){throw 'Probability total'}
$nl=[Environment]::NewLine
$json= '['+$nl+(($ordered | ForEach-Object {
    $name=ConvertTo-Json -InputObject $_.name -Compress
    '  {{"name": {0}, "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $name,$_.probability,$_.fair_value
}) -join (','+$nl))+$nl+']'
$decoded=ConvertFrom-Json -InputObject $json
if($decoded.Count -ne $ordered.Count){throw 'JSON outcome count'}
for($i=0;$i -lt $ordered.Count;$i++){
    if(($decoded[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
       $decoded[$i].name -cne $ordered[$i].name -or
       [decimal]$decoded[$i].probability -ne $ordered[$i].probability -or
       [decimal]$decoded[$i].fair_value -ne $ordered[$i].fair_value){throw 'Outcome JSON mismatch'}
}
$compare=@()
for($i=0;$i -lt 2;$i++){
    $p=$i+1
    $start=$periodStart.AddYears($i)
    $end=$periodStart.AddYears($p)
    $junction=[datetime]::new($end.Year,1,1)
    $sinceStart=([decimal]($junction-$start).Days-1)
    $afterJunction=([decimal]($end-$junction).Days+1)
    $yearStart=[datetime]::new($start.Year,1,1)
    $yearEnd=[datetime]::new($end.Year+1,1,1)
    $priorYearDays=[decimal]($junction-$yearStart).Days
    $nextYearDays=[decimal]($yearEnd-$junction).Days
    $blend1=$sinceStart/$priorYearDays; $blend2=$afterJunction/$nextYearDays
    $consRevenue=$revenue[$i]*$blend1+$revenue[$p]*$blend2
    $consNet=$earnings[$i]*$blend1+$earnings[$p]*$blend2
    $most=@($diagnostics | Where-Object {$_.Id -eq 'A' -and $_.P -eq $p})[0]
    $mostRevenue=[decimal]$most.Revenue
    $mostNet=[decimal]$most.BookNi
    $mostCash=[decimal]$most.CashNi
    $weightedRevenue=[decimal]0; $weightedNet=[decimal]0
    foreach($o in $outcomes){
        # E starts its resolution in P3. A is the interim proxy for consensus diagnostics only.
        $id=if($o.Id -eq 'E'){'A'}else{$o.Id}
        $item=@($diagnostics | Where-Object {$_.Id -eq $id -and $_.P -eq $p})[0]
        $weightedRevenue+=[decimal]$o.Probability*[decimal]$item.Revenue
        $weightedNet+=[decimal]$o.Probability*[decimal]$item.BookNi
    }
    $scale=($consRevenue-$mostRevenue)*$mostNet/$mostRevenue
    $gap=$consNet-$mostNet
    $compare+=[pscustomobject]@{P=$p; PriorDays=$sinceStart; NextDays=$afterJunction
        ConsensusRevenue=$consRevenue; ConsensusNet=$consNet; ConsensusEps=$consNet/$shares
        WeightedRevenue=$weightedRevenue; WeightedNet=$weightedNet; WeightedEps=$weightedNet/$shares
        MostRevenue=$mostRevenue; MostNet=$mostNet; MostEps=$mostNet/$shares
        TaxBasisFromCash=$mostNet-$mostCash; Gap=$gap; Scale=$scale; BasisAndMargin=$gap-$scale}
}
$compare | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
'Weighted fair value from printed outcomes {0:F2} (unrounded printed-outcome total {0:F4})' -f $weightedValue
$compare | Format-List
'Yahoo P1 seasonal cross-check: Revenue {0:F1}; native adjusted EPS {1:F2}; SWS P1 scenario with Q4 implied by GAAP YTD {2:F1}' -f (
    $yahooQ4Revenue*15/92+$yahoo2027Revenue*350/365),($yahooQ4Eps*15/92+$yahoo2027Eps*350/365),(
    ($earnings[0]-$actualNineMonth)*15/92+$earnings[1]*350/365)
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Encoding utf8
$json

