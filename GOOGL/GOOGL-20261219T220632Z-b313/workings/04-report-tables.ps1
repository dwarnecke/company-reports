$ErrorActionPreference = 'Stop'

$marketReturn = 0.090d
$close = 282.49d
$consolidatedRevenue = 402.836d
$segments = @(
    @{Name='Google Services'; Revenue=342.721d; Prior=304.930d; Income=139.404d}
    @{Name='Google Cloud'; Revenue=58.705d; Prior=43.229d; Income=13.910d}
    @{Name='Other Bets'; Revenue=1.537d; Prior=1.648d; Income=-7.515d}
)
$scenarioNames = @('Search Adapts','Assistant Bypass','Distribution Opens','TPU Platform','Compute Commoditizes','Commerce Interface','Waymo Scales','Funding Break')
$probabilities = @(0.30d,0.20d,0.10d,0.15d,0.10d,0.10d,0.04d,0.01d)
$values = @(148.78d,56.59d,91.83d,166.24d,140.24d,177.38d,152.00d,0d)
$sales10 = @(1179.76697d,855.34693d,974.98092d,1462.27452d,1037.38543d,1303.21068d,1271.56697d)
$tests = @{
    'Search Adapts' = @(179.36d,127.17d,131.07d,120.81d)
    'Assistant Bypass' = @(62.88d,51.77d,44.76d,36.23d)
    'Distribution Opens' = @(104.69d,82.01d,76.22d,68.43d)
    'TPU Platform' = @(205.48d,138.93d,141.52d,169.21d)
    'Compute Commoditizes' = @(166.96d,121.28d,124.90d,117.73d)
    'Commerce Interface' = @(214.81d,150.90d,157.34d,149.14d)
    'Waymo Scales' = @(184.03d,129.42d,132.71d,120.54d)
    'Funding Break' = @(0d,0d,0d,0d)
}

function Format-Price([decimal]$value) {
    $precision = if([math]::Abs($value) -lt 5d){2}else{0}
    '\$' + [math]::Round($value,$precision,[MidpointRounding]::AwayFromZero).ToString("N$precision")
}

$probability=0d; $fairValue=0d
for($i=0;$i -lt $scenarioNames.Count;$i++) {
    $probability+=$probabilities[$i]
    $fairValue+=$probabilities[$i]*$values[$i]
}
if($probability -ne 1d -or $fairValue -ne 127.913d){throw 'Final outcome check failed'}
'Weighted value {0}; closing quote {1}; market return {2:P1}' -f (Format-Price $fairValue),(Format-Price $close),$marketReturn
foreach($segment in $segments){
    '| {0} | {1:P1} | {2:P1} | {3:N2} | {4:P1} |' -f $segment.Name,($segment.Revenue/$consolidatedRevenue),($segment.Revenue/$segment.Prior-1d),$segment.Income,($segment.Income/$segment.Revenue)
}
for($i=0;$i -lt $scenarioNames.Count;$i++) {
    $yearTen=if($i -lt $sales10.Count){$sales10[$i].ToString('N2')}else{'—'}
    '| {0} | {1:P0} | {2} | {3} |' -f $scenarioNames[$i],$probabilities[$i],(Format-Price $values[$i]),$yearTen
}
foreach($name in $scenarioNames) {
    if($tests[$name].Count -ne 4){throw "Sensitivity results missing for $name"}
    '| {0} | {1} |' -f $name,(($tests[$name] | ForEach-Object {Format-Price $_}) -join ' | ')
}
