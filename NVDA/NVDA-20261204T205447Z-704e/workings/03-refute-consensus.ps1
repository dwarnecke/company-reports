$ErrorActionPreference='Stop'

# MarketScreener annual and quarterly projected income statements, December 4, 2026 snapshot, USD B.
$consensusInputs=[ordered]@{
    Revenue=@([decimal]130.826, [decimal]147.877, [decimal]169.005, [decimal]193.036, [decimal]215.805, [decimal]217.309, [decimal]224.942, [decimal]924.106)
    NetIncome=@([decimal]68.895, [decimal]79.231, [decimal]91.300, [decimal]104.630, [decimal]118.522, [decimal]117.671, [decimal]121.728, [decimal]492.960)
}
$dilutedShares=[decimal]24.186
$caseProbability=@{A=[decimal]0.40; B=[decimal]0.30; C=[decimal]0.15; D=[decimal]0.10; E=[decimal]0.04}
$goingConcernWeight=[decimal]0.99
$year1FromFY27Q4=[decimal]58/[decimal]98
$year1FromFY28Q4=[decimal]34/[decimal]91
$year2FromFY28Q4=1-$year1FromFY28Q4
$year2FromFY29H2=[decimal]127/[decimal]182
if ([decimal]60*[decimal]3/[decimal]12 -ne [decimal]15) { throw 'Known calendar allocation failed.' }
if ([decimal]98*$year1FromFY27Q4 + [decimal]273 + [decimal]91*$year1FromFY28Q4 -ne [decimal]365) { throw 'Period one dates.' }
if ([decimal]91*$year2FromFY28Q4 + [decimal]182 + [decimal]182*$year2FromFY29H2 -ne [decimal]366) { throw 'Period two dates.' }

$consensus=@{}
foreach ($metric in $consensusInputs.Keys) {
    $q=$consensusInputs[$metric]
    $consensus[$metric]=@(
        ($q[0]*$year1FromFY27Q4+$q[1]+$q[2]+$q[3]+$q[4]*$year1FromFY28Q4),
        ($q[4]*$year2FromFY28Q4+$q[5]+$q[6]+($q[7]-$q[5]-$q[6])*$year2FromFY29H2)
    )
}

$auditRows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
function Period-Metrics {
    param([int]$Period,[string]$Series,[decimal]$Revenue,[decimal]$NI)
    "{0} | {1} | {2:F2} | {3:F2} | {4:F2}" -f $Period,$Series,$Revenue,$NI,($NI/$dilutedShares)
}
foreach ($period in 1..2) {
    $sumRevenue=[decimal]0; $sumNI=[decimal]0; $baseRevenue=[decimal]0; $baseNI=[decimal]0
    foreach ($case in $auditRows) {
        if ([int]$case.P -ne $period) { continue }
        $sumRevenue+=[decimal]$case.Sales*$caseProbability[$case.Case]
        $sumNI+=[decimal]$case.NetIncome*$caseProbability[$case.Case]
        if ($case.Case -eq 'A') { $baseRevenue=[decimal]$case.Sales; $baseNI=[decimal]$case.NetIncome }
    }
    $externalRevenue=$consensus.Revenue[$period-1]
    $externalNI=$consensus.NetIncome[$period-1]
    Period-Metrics $period 'Rebased consensus' $externalRevenue $externalNI
    Period-Metrics $period 'Going-concern weighted contribution' $sumRevenue $sumNI
    Period-Metrics $period 'Conditional going-concern weighted average' ($sumRevenue/$goingConcernWeight) ($sumNI/$goingConcernWeight)
    Period-Metrics $period 'Platform Standard' $baseRevenue $baseNI
    $gap=$externalNI-$baseNI
    $scale=($externalRevenue-$baseRevenue)*$baseNI/$baseRevenue
    "{0} | net income gap {1:F2} | revenue gap {2:F2} | scale {3:F2} | basis plus margin {4:F2}" -f $period,$gap,($externalRevenue-$baseRevenue),$scale,($gap-$scale)
}
