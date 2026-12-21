$ErrorActionPreference = 'Stop'
$shares=[decimal]526
$valuation=[datetime]'2026-12-16'
$period1End=$valuation.AddYears(1)
$period2End=$valuation.AddYears(2)
# MarketScreener projected income statement, as retrieved at the valuation date, in USD millions.
$fy27=@{Revenue=[decimal]875.3;NI=[decimal]-1377;EPS=[decimal]-3.142}
$fy28=@{Revenue=[decimal]1136;NI=[decimal]-1357;EPS=[decimal]-2.928}
$q426=@{Revenue=[decimal]191.9;NI=[decimal]-348.7}
$q427=@{Revenue=[decimal]240.8;NI=[decimal]-329.5}
# Penmark Appendix A, annual model and most recent quarter estimates.
$pen26=@{Revenue=[decimal]195;NI=[decimal]-431.5}
$pen27=@{Revenue=[decimal]986.2;NI=[decimal]-1470.5}
$pen28=@{Revenue=[decimal]1156.7;NI=[decimal]-1132.7}
function Stub([datetime]$Start,[datetime]$End,[bool]$Quarter) {
    $next=[datetime]::new(($Start.Year+1),1,1)
    $endYearStart=[datetime]::new($End.Year,1,1)
    $priorStart=[datetime]::new($Start.Year,1,1)
    if ($Quarter) { $priorStart=$priorStart.AddMonths(9) }
    return [decimal[]]@((([decimal]($next.AddDays(-1)-$Start).Days)/($next-$priorStart).Days),
        (([decimal]($End-$endYearStart.AddDays(-1)).Days)/($endYearStart.AddYears(1)-$endYearStart).Days))
}
$rows=Import-Csv (Join-Path $PSScriptRoot '03-refute-recomputed-values.csv')
$weights=@((Stub $valuation $period1End $true),(Stub $period1End $period2End $true))
$parts=@(@($q426,$fy27),@($q427,$fy28))
$penWeights=@($weights[0],(Stub $period1End $period2End $false))
$penParts=@(@($pen26,$pen27),@($pen27,$pen28))
$main=$rows | Where-Object ID -eq 'C'
$consensus=@(for($i=0;$i -lt 2;$i++) {
    $p=$i+1
    $revColumn='P'+$p
    $niColumn='P'+$p+'NI'
    [decimal]$rev=$main.$revColumn; [decimal]$ni=$main.$niColumn
    [decimal]$weightedRev=0; [decimal]$weightedNI=0; [decimal]$coverage=0
    foreach ($row in $rows | Where-Object ID -ne 'E') {
        $weightedRev += [decimal]$row.P * [decimal]$row.$revColumn
        $weightedNI += [decimal]$row.P * [decimal]$row.$niColumn
        $coverage += [decimal]$row.P
    }
    $source=$parts[$i]; $weightsPair=$weights[$i]
    $consRev=$source[0].Revenue*$weightsPair[0]+$source[1].Revenue*$weightsPair[1]
    $consNI=$source[0].NI*$weightsPair[0]+$source[1].NI*$weightsPair[1]
    $pen=$penParts[$i]; $penW=$penWeights[$i]
    $penRev=$pen[0].Revenue*$penW[0]+$pen[1].Revenue*$penW[1]
    $penNI=$pen[0].NI*$penW[0]+$pen[1].NI*$penW[1]
    $scale=($consRev-$rev)*$ni/$rev
    [pscustomobject]@{Period=$p;ConsensusRevenue=$consRev;ConsensusNI=$consNI;ConsensusEPS=$consNI/$shares;
        WeightedRevenue=$weightedRev/$coverage;WeightedNI=$weightedNI/$coverage;WeightedEPS=$weightedNI/$coverage/$shares;
        Weight=$coverage;WeightedContributionRev=$weightedRev;WeightedContributionNI=$weightedNI;
        CRevenue=$rev;CNI=$ni;CEPS=$ni/$shares;NIGap=$consNI-$ni;Scale=$scale;BasisPlusMargin=$consNI-$ni-$scale;
        PenmarkRevenue=$penRev;PenmarkNI=$penNI;PenmarkEPS=$penNI/$shares}
})
$consensus | Format-List
$consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')

