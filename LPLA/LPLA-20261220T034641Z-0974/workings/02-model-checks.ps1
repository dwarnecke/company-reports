$ErrorActionPreference = 'Stop'

$market10 = 45 * [math]::Pow(1.055,10)
$baseAua = 2.5196
$terminalGrowth = 0.0375
$q4Revenue = 5.425
$q4Fraction = 12/92
$fy27Fraction = 353/365
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$sales = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$terminals = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$shares = 78.178413

foreach ($group in ($annual | Group-Object Id)) {
    if ($group.Count -ne 10) { throw "Expected ten years for $($group.Name)." }
    $rows = $group.Group
    $five = $sales | Where-Object Id -eq $group.Name
    if ([math]::Abs([double]$five.P5Gap) -gt 0.25 -or [math]::Abs([double]$five.P10Gap) -gt 0.25) {
        throw "Revenue size outside band for $($group.Name)."
    }
    $maxError = 0.0
    $grossLeverage = 0.0
    $minCoverage = [double]::PositiveInfinity
    $cashCostDebt = 0.0
    foreach ($row in $rows) {
        $maxError = [math]::Max($maxError,[math]::Abs([double]$row.InvestedCapital - [double]$row.Debt - [double]$row.Equity))
        $ebitda = [double]$row.Ebit + [double]$row.DandA
        $grossLeverage = [math]::Max($grossLeverage,[double]$row.Debt/$ebitda)
        $minCoverage = [math]::Min($minCoverage,$ebitda/[double]$row.Interest)
        $cashCostDebt += [double]$row.NetBorrow
    }
    if ($maxError -gt 1e-8) { throw "Capital does not balance for $($group.Name)." }
    if ([math]::Abs([double]$rows[-1].Growth - $terminalGrowth) -gt 0.02) { throw "Growth fade failed for $($group.Name)." }
    $p1 = [double]$rows[0].Revenue
    $p2 = [double]$rows[1].Revenue
    $fy27 = ($p1 - $q4Revenue*$q4Fraction) / $fy27Fraction
    $mark = [double]$rows[1].AUA/[double]$rows[0].AUA - 1
    $tv = $terminals | Where-Object Id -eq $group.Name
    $tvShare = [double]$tv.PVTerminal/([double]$tv.PVTerminal + [double]$tv.PVYears)
    '{0} FY27 annual-equivalent {1:F3}; AUA shock {2:P2}; sales shock {3:P2}; ending proxy share {4:P2}; TV share {5:P2}; max EBITDA debt {6:F2}x; min EBITDA cover {7:F2}x; total new net borrowing {8:F2}; cap balance error {9:E2}' -f $group.Name,$fy27,$mark,($p2/$p1-1),([double]$rows[-1].AUA/$market10),$tvShare,$grossLeverage,$minCoverage,$cashCostDebt,$maxError
}
$pWeighted = 0.0
$pWithoutMoat = 0.0
$tvWeighted = 0.0
foreach ($s in $sales) {
    $weight = [double]$s.Probability
    $pWeighted += $weight*[double]$s.Value
    $pWithoutMoat += $weight*[double]$s.CompetitiveR
    $terminal = $terminals | Where-Object Id -eq $s.Id
    if ($null -ne $terminal) { $tvWeighted += $weight * [double]$terminal.PVTerminal * 1000 / $shares }
}
'Weighted value {0:F4}; weighted competitive R value {1:F4}; weighted terminal share {2:P2}; current share proxy {3:P2}' -f $pWeighted,$pWithoutMoat,($tvWeighted/$pWeighted),($baseAua/45)
