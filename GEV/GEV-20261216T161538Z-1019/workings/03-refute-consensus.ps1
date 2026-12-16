$ErrorActionPreference='Stop'

# MarketScreener NYSE listing, annual and quarterly projected income statements,
# collected December 16, 2026. Figures in billions except EPS in dollars.
$annualRevenue=[decimal[]]@(47.101,53.718,61.909)
$annualIncome=[decimal[]]@(8.586,6.994,9.583)
$annualEPS=[decimal[]]@(31.80,26.25,35.73)
$quarterRevenue=[decimal[]]@(14.031,15.797,(61.909d-13.332d-14.944d-16.403d))
$quarterIncome=[decimal[]]@(1.849,2.366,(9.583d-1.909d-2.274d-2.443d))
$baseOutstanding=[decimal]264.677066
$knownNetReduction=[decimal]0.02
$dilutiveEquivalents=[decimal]3.0
$shares=$baseOutstanding*(1-$knownNetReduction)+$dilutiveEquivalents
$forecast=Import-Csv "$PSScriptRoot/03-refute-periods.csv"
$values=Import-Csv "$PSScriptRoot/03-refute-values.csv"

$consensus=@()
$gaps=@()
for ($p=1;$p -le 2;$p++) {
    $calendarYear=2025+$p
    $cutoff=[datetime]::new($calendarYear,12,16)
    $endOfYear=[datetime]::new($calendarYear,12,31)
    $nextCutoff=$cutoff.AddYears(1)
    $nextEnd=$endOfYear.AddYears(1)
    $firstStub=[decimal]($endOfYear-$cutoff).Days/($endOfYear-[datetime]::new($calendarYear,9,30)).Days
    $lastStub=[decimal]($nextEnd-$nextCutoff).Days/($nextEnd-[datetime]::new($calendarYear+1,9,30)).Days
    $outsideSales=$annualRevenue[$p]+$firstStub*$quarterRevenue[$p-1]-$lastStub*$quarterRevenue[$p]
    $outsideIncome=$annualIncome[$p]+$firstStub*$quarterIncome[$p-1]-$lastStub*$quarterIncome[$p]
    $mostLikely=$forecast | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $p }
    $modelSales=[decimal]0
    $modelIncome=[decimal]0
    foreach ($scenario in $values) {
        # Distress first occurs in P6 and has no earnings forecast.
        # Impute A for the short-run diagnostic only.
        $selected=$mostLikely
        if ($scenario.ID -ne 'G') { $selected=$forecast | Where-Object { $_.ID -eq $scenario.ID -and [int]$_.P -eq $p } }
        $modelSales+=[decimal]$scenario.Probability*[decimal]$selected.Sales
        $modelIncome+=[decimal]$scenario.Probability*[decimal]$selected.CommonNI
    }
    $stats=@(@('MarketScreener consensus',$outsideSales,$outsideIncome),@('Weighted model',$modelSales,$modelIncome),@('A - Utility Buildout',[decimal]$mostLikely.Sales,[decimal]$mostLikely.CommonNI))
    foreach ($stat in $stats) {
        $consensus+=[pscustomobject]@{Period=$p; Series=$stat[0]; Revenue=$stat[1]; Income=$stat[2]; EPS=$stat[2]*1000/$shares}
    }
    $netGap=$outsideIncome-[decimal]$mostLikely.CommonNI
    $scale=($outsideSales-[decimal]$mostLikely.Sales)*[decimal]$mostLikely.CommonNI/[decimal]$mostLikely.Sales
    $gaps+=[pscustomobject]@{Period=$p; Gap=$netGap; Scale=$scale; Unallocated=$netGap-$scale; ConsensusMargin=$outsideIncome/$outsideSales; ModelMargin=[decimal]$mostLikely.CommonNI/[decimal]$mostLikely.Sales}
}

foreach ($row in $consensus) {
    '| {0} | {1} | {2:F3} | {3:F3} | {4:F2} |' -f $row.Period,$row.Series,$row.Revenue,$row.Income,$row.EPS
}
foreach ($row in $gaps) {
    'P{0} gap {1:F6}; scale {2:F6}; unallocated {3:F6}; consensus margin {4:P2}; base-case margin {5:P2}' -f $row.Period,$row.Gap,$row.Scale,$row.Unallocated,$row.ConsensusMargin,$row.ModelMargin
}
foreach ($i in 0..2) {
    'FY{0} implied shares {1:F2}M' -f (2026+$i),($annualIncome[$i]*1000/$annualEPS[$i])
}
