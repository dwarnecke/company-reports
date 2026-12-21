[decimal]$exWeekAdjustedEps=27.57
[decimal]$guideShares=0.365
[decimal]$runShares=0.385
[decimal]$peerMultiple=9.59
[decimal]$gaapMid=21.35
[decimal]$adjustedMid=28.10
[decimal[]]$basisItems=@(6.655,0.56,0.20,-0.665)
[decimal]$addbacks=0
foreach($item in $basisItems){ $addbacks+=$item*$guideShares }
if($addbacks -ne ($adjustedMid-$gaapMid)*$guideShares){throw 'Guide basis failed.'}
"Denominator-only peer multiple comparison $($exWeekAdjustedEps*$guideShares/$runShares*$peerMultiple)"
"FY27 guide GAAP net income $($gaapMid*$guideShares); adjusted net income $($adjustedMid*$guideShares); total basis $addbacks"
"Annual advance tax within FY27 guide $([decimal]0.20*$guideShares*(1-[decimal]0.205))"
