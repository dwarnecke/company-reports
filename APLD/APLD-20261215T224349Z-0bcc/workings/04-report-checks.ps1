$ErrorActionPreference = 'Stop'

# The terminal outcome table gives dollars per share. Segment inputs use USD millions.
[decimal[]]$probabilities = @(0.25,0.40,0.15,0.15,0.05)
[decimal[]]$values = @(6.52,0,0,0,0)
[decimal]$consolidatedRevenue = 611.311
$segments = @(
    [pscustomobject]@{Name='Data Center Hosting'; Current=[decimal]154.403; Prior=[decimal]144.193; OperatingIncome=[decimal]48.337}
    [pscustomobject]@{Name='HPC Hosting'; Current=[decimal]385.304; Prior=[decimal]0; OperatingIncome=[decimal]39.127}
)
[decimal]$quote=10.37
[decimal]$marketRate=0.115

if (([decimal]121 / ([decimal]1.10*[decimal]1.10)) -ne 100) { throw 'Known-value test failed.' }
[decimal]$sum=0
[decimal]$fair=0
for($i=0;$i -lt $values.Count;$i++) {
    $sum+=$probabilities[$i]
    $fair+=$probabilities[$i]*$values[$i]
}
if($sum -ne 1 -or $fair -ne 1.63) { throw 'Outcome table failed its check.' }
'Weighted fair value {0:F2}; sum of probabilities {1:F2}' -f $fair,$sum
'Market rate {0:P1}; regular-session quote {1:F2}; report quote {2:F0}' -f $marketRate,$quote,$quote
'| Segment | Revenue share | Growth | Operating income, USD millions | Margin |'
'|---|---:|---:|---:|---:|'
foreach($segment in $segments) {
    $growth='First year with revenue'
    if($segment.Prior -gt 0) { $growth=($segment.Current/$segment.Prior-1).ToString('P1') }
    '| {0} | {1:P1} | {2} | {3:F1} | {4:P1} |' -f $segment.Name,($segment.Current/$consolidatedRevenue),$growth,$segment.OperatingIncome,($segment.OperatingIncome/$segment.Current)
}
