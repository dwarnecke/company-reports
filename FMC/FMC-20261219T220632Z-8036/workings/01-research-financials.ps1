$ErrorActionPreference = 'Stop'

# USD millions. FY25 10-K income and cash-flow statements, Q3 2026 10-Q
# statements, and FY22 10-K statements. Cash-flow inputs retain filing signs
# except capex and acquisitions, which are entered as positive investment.
$periods = [ordered]@{
    FY25 = @(3467.4,-1628.3,-2237.4,-2238.9,173.6,96.3,24.0,2.5,266.1,-6.2,239.6)
    FY24 = @(4246.1,506.5,341.6,341.1,176.3,67.9,23.8,4.8,278.0,736.7,235.8)
    FY23 = @(4486.8,555.6,1321.0,1321.5,184.3,133.9,25.9,16.5,328.8,-300.3,237.2)
    FY22 = @(5802.3,1144.3,741.5,736.5,169.4,142.3,24.2,198.2,314.2,660.0,151.8)
    YTD26 = @(1731.6,-1312.9,-2532.8,-2534.8,124.0,29.7,18.0,0.6,183.6,-231.3,209.7)
    YTD25 = @(2384.1,-211.7,-516.4,-518.1,130.5,70.3,17.9,2.1,198.4,-663.3,175.2)
    FY16 = @(3282.4,421.5,211.7,209.1,137.1,130.8,20.2,0,141.5)
    FY15 = @(3276.5,-50.2,498.5,489.0,115.7,108.5,15.4,1205.1,143.7)
    FY14 = @(3258.7,414.8,322.1,307.5,93.5,182.2,14.8,0,126.3)
}
# Trade receivables, vendor guarantees, customer advances, rebates, inventory, payables.
$workingCapitalCashFlows = [ordered]@{
    FY25 = @(228.4,-39.8,-1.8,-58.9,-156.3,20.1)
    FY24 = @(-348.8,15.9,-26.5,30.7,475.8,171.7)
    FY23 = @(192.4,-72.4,-199.1,16.0,-72.8,-626.0)
    FY22 = @(-443.9,-64.2,52.1,69.6,-182.3,165.3)
    YTD26 = @(193.4,5.8,-452.6,93.8,-194.3,-60.7)
    YTD25 = @(-311.6,-42.8,-453.8,342.5,-146.6,-28.2)
    FY16 = @(-6.1,55, -10,-5.3,72.5,-24.1)
    FY15 = @(140.9,11.4,60.6,11,78.3,-292.5)
    FY14 = @(-274.7,22.3,11.3,34.3,36.2,-16.2)
}
$labels = @('Revenue','Operating income','Net income','Net income attributable to FMC','D&A','Capex','SBC','Acquisitions','Expensed R&D','Continuing CFO','Net interest')

function Get-Trailing([decimal]$fullYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fullYear + $currentYtd - $priorYtd
}

if ((Get-Trailing 12 10 9) -ne [decimal]13) { throw 'TTM arithmetic check failed.' }

for ($i = 0; $i -lt $labels.Count; $i++) {
    $trailing = Get-Trailing $periods.FY25[$i] $periods.YTD26[$i] $periods.YTD25[$i]
    '{0}: {1} | {2} | {3} | {4} | {5}' -f $labels[$i], $trailing, $periods.FY25[$i], $periods.FY24[$i], $periods.FY23[$i], $periods.FY22[$i]
}

$investment = @{}
foreach ($period in $workingCapitalCashFlows.Keys) {
    $investment[$period] = [decimal]0
    foreach ($cashFlow in $workingCapitalCashFlows[$period]) {
        $investment[$period] -= [decimal]$cashFlow
    }
    "Working capital investment $period = $($investment[$period])"
}
"Working capital investment TTM = $(Get-Trailing $investment.FY25 $investment.YTD26 $investment.YTD25)"
for ($i = 0; $i -lt $periods.FY16.Count; $i++) {
    "Older cycle $($labels[$i]): $($periods.FY14[$i]) | $($periods.FY15[$i]) | $($periods.FY16[$i])"
}
