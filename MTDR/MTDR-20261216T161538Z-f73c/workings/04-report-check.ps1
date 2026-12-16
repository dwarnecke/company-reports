$ErrorActionPreference='Stop'
$latestOutcomePath=Join-Path $PSScriptRoot '03-refute-outcomes-check.json'
$latestSegmentRevenue=@([decimal]3366.2,[decimal]715.2)
$priorSegmentRevenue=@([decimal]3177.8,[decimal]639.6)
$operatingIncome=@([decimal]1064.9,[decimal]278.3)
$regularClose=[decimal]41.91
$session=[datetime]'2026-12-15'
$expectedMarketRate=[decimal]0.105
if(([decimal]0.1+[decimal]0.2) -ne [decimal]0.3){throw 'Decimal arithmetic check failed'}
$final=Get-Content -LiteralPath $latestOutcomePath -Raw | ConvertFrom-Json
$weighted=[decimal]0
$sum=[decimal]0
foreach($outcome in $final){
    $weighted += [decimal]$outcome.probability*[decimal]$outcome.fair_value
    $sum += [decimal]$outcome.probability
}
if($sum -ne 1 -or $weighted -ne [decimal]27.464){throw 'Outcome check failed'}
'Full precision weighted value {0:F4}, displayed {1:F0}' -f $weighted,[decimal]::Round($weighted,0,[MidpointRounding]::AwayFromZero)
'Close {0:F2} USD on {1:yyyy-MM-dd}, displayed {2:F0}, market rate {3:P1}' -f $regularClose,$session,[decimal]::Round($regularClose,0,[MidpointRounding]::AwayFromZero),$expectedMarketRate
$totalPreElimination=$latestSegmentRevenue[0]+$latestSegmentRevenue[1]
for($i=0;$i -lt 2;$i++){
    'Segment {0} share {1:P1}, growth {2:P1}, margin {3:P1}' -f ($i+1),($latestSegmentRevenue[$i]/$totalPreElimination),($latestSegmentRevenue[$i]/$priorSegmentRevenue[$i]-1),($operatingIncome[$i]/$latestSegmentRevenue[$i])
}

