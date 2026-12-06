$ErrorActionPreference = 'Stop'
$shares = [decimal]71.7
$probability = @{A=[decimal]0.65; B=[decimal]0.15; C=[decimal]0.10; D=[decimal]0.08; E=[decimal]0.02}
# MarketScreener, MSCI Projected Income Statement annual and quarterly tables, retrieved 2026-12-04.
$annual = @{Sales27=[decimal]3844; Income27=[decimal]1525; Sales28=[decimal]4180; Income28=[decimal]1703}
$q4 = @{Sales26=[decimal]913.6; Income26=[decimal]352.6; Sales27=[decimal]989.1; Income27=[decimal]392.6}
$q4.Sales28 = $annual.Sales28 - ([decimal]1012+1030+1055)
$q4.Income28 = $annual.Income28 - ([decimal]403.6+422+432.8)
$stub = [decimal]27/92
if (([decimal]100*[decimal]27/90) -ne 30) { throw 'Decimal stub check failed' }
$sequences = @(
    @{Label='1'; Sales=$annual.Sales27+$stub*($q4.Sales26-$q4.Sales27); Income=$annual.Income27+$stub*($q4.Income26-$q4.Income27)};
    @{Label='2'; Sales=$annual.Sales28+$stub*($q4.Sales27-$q4.Sales28); Income=$annual.Income28+$stub*($q4.Income27-$q4.Income28)}
)

$schedules = @{}
foreach($id in 'A','B','C','D') {
    $schedules[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv"))
}
$covered = 1-$probability.E
foreach($t in 0,1) {
    $street = $sequences[$t]
    $baseSales = [decimal]$schedules.A[$t].Revenue
    $baseIncome = [decimal]$schedules.A[$t].NI
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach($id in 'A','B','C','D') {
        $weightedSales += $probability[$id]*[decimal]$schedules[$id][$t].Revenue
        $weightedIncome += $probability[$id]*[decimal]$schedules[$id][$t].NI
    }
    $gap = $street.Income-$baseIncome
    $scale = ($street.Sales-$baseSales)*$baseIncome/$baseSales
    $residual = $gap-$scale
    '| {0} | Consensus, rebased | {1:N2} | {2:N2} | {3:N2} |' -f $street.Label,$street.Sales,$street.Income,($street.Income/$shares)
    '| {0} | Probability-weighted going concerns | {1:N2} | {2:N2} | {3:N2} |' -f $street.Label,($weightedSales/$covered),($weightedIncome/$covered),($weightedIncome/$covered/$shares)
    '| {0} | Benchmark Compounding | {1:N2} | {2:N2} | {3:N2} |' -f $street.Label,$baseSales,$baseIncome,($baseIncome/$shares)
    'P{0} contribution from A-D: {1:N2} revenue, {2:N2} earnings, {3:N2} EPS; consensus less A NI {4:N2}; scale {5:N2}; basis and margin residual {6:N2}' -f $street.Label,$weightedSales,$weightedIncome,($weightedIncome/$shares),$gap,$scale,$residual
}

foreach($id in 'A','B','C','D') {
    '{0} schedule' -f $id
    $p1 = $schedules[$id][0]
    $p3 = $schedules[$id][2]
    $p10 = $schedules[$id][9]
    'P1 expense {0:F2}; P1-P10 incremental EBIT margin {1:P2}; P9-P10 growth {2:P2}; trough P3 margin {3:P2}' -f ([decimal]$p1.Revenue-[decimal]$p1.Ebit),(([decimal]$p10.Ebit-[decimal]$p1.Ebit)/([decimal]$p10.Revenue-[decimal]$p1.Revenue)),([decimal]$p10.Revenue/[decimal]$schedules[$id][8].Revenue-1),[decimal]$p3.Margin
    foreach($x in $schedules[$id]) {
        "| $id | $($x.P) | "+((@('Index','Analytics','Sustainability','Private','Revenue','Ebit','NI','DA','Capex','WCInv','Deal','NetBorrow','Owner','Assets','OpLiabilities','Debt','Equity')| ForEach-Object { '{0:N1}' -f [decimal]$x.$_ }) -join ' | ')+' |'
    }
}


