
$ErrorActionPreference = 'Stop'
# MarketScreener December 16 Projected Income Statement, USD bn except published EPS.
$observation = [datetime]'2026-12-16'
$shares = [decimal]'1.183914920'
$quarterLabels = @('2027Q2','2027Q3','2027Q4','2028Q1','2028Q2','2028Q3','2028Q4','2029Q1','2029Q2')
$calendar = @('2026-10-02','2027-01-01','2027-04-02','2027-07-02','2027-10-01','2027-12-31','2028-03-31','2028-06-30','2028-09-29','2028-12-29') | ForEach-Object { [datetime]$_ }
$rev = [decimal[]]@(12.486,12.324,13.331,14.477,15.135,14.892,15.743,15.974,0)
$ni = [decimal[]]@(8.722,8.617,9.114,9.245,9.646,8.907,9.227,8.363,0)
$ebit = [decimal[]]@(10.074,9.883,10.716,11.521,11.960,11.599,12.176,12.401,0)
$pretax = [decimal[]]@(9.878,9.424,10.305,10.493,10.787,9.652,9.843,9.852,0)
$eps = [decimal[]]@(7.15,7.03,7.55,7.96,8.47,7.99,8.41,9.94,0)
$annual29 = @{Revenue=[decimal]'57.568'; Income=[decimal]'37.514'; EBIT=[decimal]'44.126'; Pretax=[decimal]'44.348'; EPS=[decimal]'36.30'}
$centralRevenue = [decimal[]]@('40.867802197802197802197802198','28.152456989010989010989010988')
$centralNI = [decimal[]]@('25.031165266483516483516483517','12.35837971384154945054945055')
$weightedRevenue = [decimal[]]@('40.915728571428571428571428572','28.390145504835164835164835164')
$weightedNI = [decimal[]]@('25.058732685521978021978021978','12.344952686786074161172161172')

function Overlap([datetime]$a,[datetime]$b,[datetime]$c,[datetime]$d) {
    $first = if ($a -gt $c) { $a } else { $c }
    $last = if ($b -lt $d) { $b } else { $d }
    [math]::Max(0,($last-$first).Days)
}
if ((Overlap ([datetime]'2026-12-15') ([datetime]'2026-12-17') ([datetime]'2026-12-16') ([datetime]'2026-12-20')) -ne 1) { throw 'Known day overlap failed' }
# FY29 Q2 is absent. The unallocated FY29 annual amount is spread over its last three fiscal quarters.
$rev[8] = ($annual29.Revenue-$rev[7])/3
$ni[8] = ($annual29.Income-$ni[7])/3
$ebit[8] = ($annual29.EBIT-$ebit[7])/3
$pretax[8] = ($annual29.Pretax-$pretax[7])/3
$eps[8] = ($annual29.EPS-$eps[7])/3

$results = foreach ($period in 1,2) {
    $first = $observation.AddYears($period-1)
    $last = $observation.AddYears($period)
    $days = 0
    $revenue = [decimal]0
    $income = [decimal]0
    $publicEps = [decimal]0
    $impliedNonOp = [decimal]0
    $weightSummary = @()
    for ($i=0; $i -lt $quarterLabels.Count; $i++) {
        $included = Overlap $first $last $calendar[$i] $calendar[$i+1]
        if ($included -eq 0) { continue }
        $days += $included
        $quarterDays = ($calendar[$i+1]-$calendar[$i]).Days
        $weight = [decimal]$included/$quarterDays
        $weightSummary += "$($quarterLabels[$i])=$included/$quarterDays"
        $revenue += $rev[$i]*$weight
        $income += $ni[$i]*$weight
        $publicEps += $eps[$i]*$weight
        $impliedNonOp += ($pretax[$i]-$ebit[$i])*$weight
    }
    if ($days -ne ($last-$first).Days) { throw "Missing consensus days in period $period" }
    $j = $period-1
    $gap = $income - $centralNI[$j]
    $scale = ($revenue-$centralRevenue[$j]) * $centralNI[$j]/$centralRevenue[$j]
    [pscustomobject]@{ P=$period; Days=$days; Weights=($weightSummary -join ', '); ConsensusRevenue=$revenue;
        ConsensusIncome=$income; ConsensusRebasedEPS=$income/$shares; ConsensusNativeEPSDiagnostic=$publicEps;
        CentralRevenue=$centralRevenue[$j]; CentralIncome=$centralNI[$j]; CentralEPS=$centralNI[$j]/$shares;
        WeightedRevenue=$weightedRevenue[$j]; WeightedIncome=$weightedNI[$j]; WeightedEPS=$weightedNI[$j]/$shares;
        Gap=$gap; Scale=$scale; Unallocated=$gap-$scale; ReportedMeanNonOperatingDiagnostic=$impliedNonOp }
}
$results | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
$results | Format-List
"FY29 Q2 annual-residual proxy Revenue=$($rev[8]) NI=$($ni[8])"
$p2 = $results[1]
$priorRunRateWeight=[decimal]78/91
"FY29 Q2 Q1 run-rate alternative P2 sales=$($p2.ConsensusRevenue+($rev[7]-$rev[8])*$priorRunRateWeight) NI=$($p2.ConsensusIncome+($ni[7]-$ni[8])*$priorRunRateWeight)"
"Morningstar quoted split equivalent=$([decimal]870/8) equity on run shares=$([decimal]118.763/$shares)"
"VertexUno quoted split equivalent=$([decimal]1139.73/8) equity on run shares=$([decimal]171.290/$shares)"
"Argus quoted split equivalent=$([decimal]1600/8)"


