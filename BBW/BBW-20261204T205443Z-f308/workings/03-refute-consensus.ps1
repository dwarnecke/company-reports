$ErrorActionPreference = 'Stop'

# December 3 Simply Wall St fiscal year-end panel, in USD millions.
$decemberPanel = @{
    Jan2027 = @{ Revenue = 474.5d; NetIncome = 34.3d; PublishedEPS = 2.78d }
    Jan2028 = @{ Revenue = 515.0d; NetIncome = 42.8d; PublishedEPS = 3.56d }
}
# BrokeStockBroker November 24 analyst table, an older diagnostic for P2 only.
$novemberPanel = @{
    Jan2028 = @{ Revenue = 531d; NetIncome = 52d; PublishedEPS = 3.95d }
    Jan2029 = @{ Revenue = 641d; NetIncome = 62d; PublishedEPS = 4.77d }
}
$actual39Weeks = @{ Revenue = 353.104d; NetIncome = 29.832d }
$priorFullYearNetIncome = 52.203d
$prior39WeekNetIncome = 35.808d
$lateQ4Fraction = 0.65d
$followingQ4RevenueFraction = 0.28d
$shares = 12.166096d
$ids = @('A', 'B', 'C')
$values = Import-Csv -LiteralPath 03-refute-revised-values.csv

$p1Revenue = $decemberPanel.Jan2028.Revenue + $lateQ4Fraction * (
    $decemberPanel.Jan2027.Revenue - $actual39Weeks.Revenue -
    $followingQ4RevenueFraction * $decemberPanel.Jan2028.Revenue)
$followingQ4IncomeFraction = ($priorFullYearNetIncome - $prior39WeekNetIncome) / $priorFullYearNetIncome
$p1Income = $decemberPanel.Jan2028.NetIncome + $lateQ4Fraction * (
    $decemberPanel.Jan2027.NetIncome - $actual39Weeks.NetIncome -
    $followingQ4IncomeFraction * $decemberPanel.Jan2028.NetIncome)
$p2OlderRevenue = $novemberPanel.Jan2029.Revenue + $lateQ4Fraction * $followingQ4RevenueFraction * (
    $novemberPanel.Jan2028.Revenue - $novemberPanel.Jan2029.Revenue)
$p2OlderIncome = $novemberPanel.Jan2029.NetIncome + $lateQ4Fraction * $followingQ4IncomeFraction * (
    $novemberPanel.Jan2028.NetIncome - $novemberPanel.Jan2029.NetIncome)
$model = @{}
foreach ($id in $ids) {
    $model[$id] = @(Import-Csv -LiteralPath "03-refute-revised-$id.csv")
}

foreach ($period in 1, 2) {
    $a = $model.A[$period - 1]
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($outcome in $values) {
        # D uses C's early operations only for the consensus diagnostic.
        $path = $outcome.ID
        if ($path -eq 'D') { $path = 'C' }
        $row = $model[$path][$period - 1]
        $weightedRevenue += [decimal]$outcome.Probability * [decimal]$row.Revenue
        $weightedIncome += [decimal]$outcome.Probability * [decimal]$row.NetIncome
    }
    'P{0} Most likely {1:F4} / {2:F4} / {3:F4}; weighted {4:F4} / {5:F4} / {6:F4}' -f (
        $period, [decimal]$a.Revenue, [decimal]$a.NetIncome, ([decimal]$a.NetIncome / $shares),
        $weightedRevenue, $weightedIncome, ($weightedIncome / $shares))
}
$a1 = $model.A[0]
$netGap = $p1Income - [decimal]$a1.NetIncome
$scale = ($p1Revenue - [decimal]$a1.Revenue) * [decimal]$a1.NetIncome / [decimal]$a1.Revenue
$a2 = $model.A[1]
$olderNetGap = $p2OlderIncome - [decimal]$a2.NetIncome
$olderScale = ($p2OlderRevenue - [decimal]$a2.Revenue) * [decimal]$a2.NetIncome / [decimal]$a2.Revenue

'P1 rebased panel {0:F4} / {1:F4} / {2:F4}' -f ($p1Revenue, $p1Income, ($p1Income / $shares))
'P1 panel less A: income {0:F4}, scale {1:F4}, residual {2:F4}; unidentified basis included in residual' -f (
    $netGap, $scale, ($netGap - $scale))
'P2 contemporaneous panel unavailable. Rebased November 24 panel {0:F4} / {1:F4} / {2:F4}' -f (
    $p2OlderRevenue, $p2OlderIncome, ($p2OlderIncome / $shares))
'P2 November panel less A: income {0:F4}, scale {1:F4}, residual {2:F4}; unidentified basis included in residual' -f (
    $olderNetGap, $olderScale, ($olderNetGap - $olderScale))
'January 2028 earnings seasonality proxy {0:P4}' -f $followingQ4IncomeFraction
