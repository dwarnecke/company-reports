param([switch]$Json)
$ErrorActionPreference='Stop'

# MarketScreener COST Projected Income Statement, snapshot retrieved 2026-11-30.
# USD billions. Each vector: total revenue, net income, EBIT, EBT, positive interest expense.
$yearly=@{
    2027=@(329.898d,10.145d,12.972d,13.505d,0.1444d)
    2028=@(355.490d,11.178d,14.312d,14.901d,0.1383d)
    2029=@(380.312d,12.273d,15.731d,16.364d,0.1279d)
}
$quarter1=@{
    2027=@(74.519d,2.189d,2.773d,2.903d,0.03463d)
    2028=@(79.699d,2.360d,3.021d,3.138d,0.03137d)
}
$quarter2=@{
    2027=@(76.633d,2.285d,2.926d,3.050d,0.03414d)
    2028=@(82.255d,2.484d,3.205d,3.320d,0.03123d)
}
$panelEps=@(22.84d,25.15d,27.68d)
$quarterDays=84d
$fiscalStarts=@{2027=[datetime]'2026-08-31';2028=[datetime]'2027-08-30';2029=[datetime]'2028-09-04'}
$baseDate=[datetime]'2026-11-30'
$tax=0.26d
$shares=444.364d
$historicalInterestIncome=0.601d # FY26 10-K, Item 7, Interest Income and Other, Net.
$historicalNonopOther=0.110d

if(84d/12d -ne 7d -or 1.5d*1000d/500d -ne 3d){throw 'Known proration or EPS check failed.'}
$audit=& (Join-Path $PSScriptRoot '04-refute-recompute.ps1') -CapitalPayableCashBasis -Json | ConvertFrom-Json
if([decimal]$audit.Shares -ne $shares){throw 'Model diluted shares differ.'}
$modal=$audit.Results | Where-Object ID -eq 'W1'
$consensusRows=@()
$gaps=@()
$fiscalStats=@(for($y=2027;$y -le 2029;$y++){
    [pscustomobject]@{FiscalYear=$y;Revenue=$yearly[$y][0];NetIncome=$yearly[$y][1];PublishedEPS=$panelEps[$y-2027]
        ImpliedShares=$yearly[$y][1]*1000d/$panelEps[$y-2027]}
})

function Nov-Stub([int]$y,[datetime]$calendarEnd){
    $q1end=$fiscalStarts[$y].AddDays([int]$quarterDays-1)
    $postQ1=($calendarEnd-$q1end).Days
    if($postQ1 -lt 0 -or $postQ1 -gt $quarterDays){throw 'Calendar stub outside Q2.'}
    if($quarter1.ContainsKey($y)){
        for($j=0;$j -lt 5;$j++){ $quarter1[$y][$j]+$quarter2[$y][$j]*$postQ1/$quarterDays }
    } else {
        # FY28 has 53 weeks and FY29 has 52. Apply per-week full-year change to FY28 Q1/Q2.
        for($j=0;$j -lt 5;$j++){
            $weekAdjustedFactor=($yearly[$y][$j]/$yearly[$y-1][$j])*53d/52d
            ($quarter1[$y-1][$j]+$quarter2[$y-1][$j]*$postQ1/$quarterDays)*$weekAdjustedFactor
        }
    }
}
for($period=1;$period -le 2;$period++){
    $y=2026+$period
    $start=$baseDate.AddYears($period-1)
    $end=$start.AddYears(1)
    $outgoing=@(Nov-Stub $y $start)
    $incoming=@(Nov-Stub ($y+1) $end)
    $panel=@(for($k=0;$k -lt 5;$k++){$yearly[$y][$k]-$outgoing[$k]+$incoming[$k]})
    $w1=$modal.After.Rows[$period-1]
    $weightedRevenue=0d
    $weightedNet=0d
    $weight=0d
    foreach($scenario in $audit.Results){
        $row=$scenario.After.Rows[$period-1]
        $p=[decimal]$scenario.P
        $weight+=$p
        $weightedRevenue+=$p*[decimal]$row.Rev
        $weightedNet+=$p*[decimal]$row.NI
    }
    if($weight -ne 0.99d){throw 'Going-concern probability sum changed.'}
    $consensusRows+=@(
        [pscustomobject]@{Period=$period;Series='Consensus, calendar and share rebased';Revenue=$panel[0];NI=$panel[1];EPS=$panel[1]*1000d/$shares}
        [pscustomobject]@{Period=$period;Series='Weighted model, conditional on going concern';Revenue=$weightedRevenue/$weight;NI=$weightedNet/$weight;EPS=$weightedNet/$weight*1000d/$shares}
        [pscustomobject]@{Period=$period;Series='W1 Warehouse Compounding';Revenue=[decimal]$w1.Rev;NI=[decimal]$w1.NI;EPS=[decimal]$w1.NI*1000d/$shares}
    )
    $netMargin=[decimal]$w1.NI/[decimal]$w1.Rev
    $gap=$panel[1]-[decimal]$w1.NI
    $otherNonOperating=$panel[3]-$panel[2]+$panel[4]
    $otherBasis=$otherNonOperating*(1d-$tax)
    $interestBasis=([decimal]$w1.Interest-$panel[4])*(1d-$tax)
    $taxBasis=$panel[1]-$panel[3]*(1d-$tax)
    $basis=$otherBasis+$interestBasis+$taxBasis
    $scale=($panel[0]-[decimal]$w1.Rev)*$netMargin
    $margin=$gap-$basis-$scale
    $opMargin=$panel[2]/$panel[0]
    $w1OpMargin=[decimal]$w1.Ebit/[decimal]$w1.Rev
    if([Math]::Abs($gap-$basis-$scale-$margin) -gt 0.0000000001d){throw 'Gap does not reconcile.'}
    $gaps+=[pscustomobject]@{Period=$period;Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin
        OtherInferredPreTax=$otherNonOperating; OtherAfterTax=$otherBasis; InterestBasis=$interestBasis; TaxBasis=$taxBasis
        ConsensusEBT=$panel[3];ConsensusEBIT=$panel[2];ConsensusInterestCost=$panel[4];W1InterestCost=[decimal]$w1.Interest
        ImpliedCashAndTaxDifference=$panel[3]-$panel[1];ImpliedTaxRatio=1d-$panel[1]/$panel[3]
        ConsensusOpMargin=$opMargin;W1OpMargin=$w1OpMargin
        OldStubDays=($start-$fiscalStarts[$y].AddDays(83)).Days;NewStubDays=($end-$fiscalStarts[$y+1].AddDays(83)).Days
        OldStubRevenue=$outgoing[0];OldStubNet=$outgoing[1];NewStubRevenue=$incoming[0];NewStubNet=$incoming[1]}
}
$result=[pscustomobject]@{Fiscal=$fiscalStats;Consensus=$consensusRows;Gaps=$gaps;FY26InterestAndOther=$historicalInterestIncome+$historicalNonopOther}
if($Json){$result | ConvertTo-Json -Depth 6 -Compress}
else{
    $fiscalStats | Format-Table -AutoSize
    $consensusRows | Format-Table -AutoSize
    $gaps | Format-List
}
