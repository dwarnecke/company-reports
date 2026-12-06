param([switch]$Save)
$ErrorActionPreference='Stop'

# MarketScreener projected income statement, read Dec 4 2026, USD millions.
# Q4 2028 sales is the annual total less the displayed first three quarters.
$fy2027Rev=[decimal]7152
$fy2028Rev=[decimal]7794
$fy2027NI=[decimal]'475.2'
$fy2028NI=[decimal]572
$q4Rev2026=[decimal]1787
$q4NI2026=[decimal]'123.8'
$q4Rev2027=[decimal]1939
$q4NI2027=[decimal]'135.4'
$earlyQuarterRevenue2028=[decimal]1900
$netDebt2026=[decimal]2365
$netDebt2027=[decimal]2179
$netDebt2028=[decimal]1978
$calendarDays2028=[decimal]366
$quarterDays=[decimal]92
$endStubDays=[decimal]27

# MCH Dec research snapshot, rounding inherited from source.
$mchDcfShare=[decimal]'24.84'
$mchShareCount=[decimal]335
$mchJuneNetDebt=[decimal]2146
$sepFinanceLeases=[decimal]'17.640'
$estimatedValuationNetDebt=[decimal]'2667.904'

# Independent stage final share count, held fixed across diagnostic series.
$modelShares=[decimal]'318.401512'
$periodData=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-schedules.csv')
$caseProb=@{A=[decimal]'.55';B=[decimal]'.20';C=[decimal]'.20'}
$goingConcernProbability=[decimal]'.95'

if ([decimal]27/[decimal]92*[decimal]92 -lt [decimal]'26.999999') {throw 'Decimal date bridge check failed.'}
$q4Part=$endStubDays/$quarterDays
$q4Rev2028=$fy2028Rev-[decimal]3*$earlyQuarterRevenue2028
$consensus=@{
    1=@{Revenue=$fy2027Rev+$q4Part*($q4Rev2026-$q4Rev2027); NI=$fy2027NI+$q4Part*($q4NI2026-$q4NI2027)}
    2=@{Revenue=$fy2028Rev+$q4Part*($q4Rev2027-$q4Rev2028);
        NI=$fy2028NI*([decimal]1-$endStubDays/$calendarDays2028)+$q4Part*$q4NI2027}
}
$noQuarterProxyP2=$fy2028Rev*([decimal]1-$endStubDays/$calendarDays2028)+$q4Part*$q4Rev2027
$rows=@()
$gaps=@()
foreach($p in 1,2){
    $thePeriod=$periodData | Where-Object { [int]$_.Year -eq $p }
    $a=$thePeriod | Where-Object Id -eq 'A'
    $estimate=$consensus[$p]
    $weightedRev=[decimal]0
    $weightedNI=[decimal]0
    foreach($row in $thePeriod){
        $weightedRev+=$caseProb[$row.Id]*[decimal]$row.Revenue
        $weightedNI+=$caseProb[$row.Id]*[decimal]$row.NI
    }
    $conditionalRevenue=$weightedRev/$goingConcernProbability
    $conditionalNI=$weightedNI/$goingConcernProbability
    $aRevenue=[decimal]$a.Revenue
    $aNI=[decimal]$a.NI
    $rows+=[pscustomobject]@{P=$p; Series='MarketScreener rebased';Revenue=$estimate.Revenue;NI=$estimate.NI;EPS=$estimate.NI/$modelShares}
    $rows+=[pscustomobject]@{P=$p; Series='Model A-C conditional';Revenue=$conditionalRevenue;NI=$conditionalNI;EPS=$conditionalNI/$modelShares}
    $rows+=[pscustomobject]@{P=$p; Series='Model A';Revenue=$aRevenue;NI=$aNI;EPS=$aNI/$modelShares}
    $gap=$estimate.NI-$aNI
    $scale=($estimate.Revenue-$aRevenue)*$aNI/$aRevenue
    $remaining=$gap-$scale
    if([math]::Abs($gap-$scale-$remaining) -gt [decimal]'.000001'){throw 'Gap totals do not match.'}
    $gaps+=[pscustomobject]@{P=$p;NIGap=$gap;IdentifiableShareBasis=[decimal]0;Scale=$scale;RemainingMarginOrOtherBasis=$remaining}
}
$mchEV=$mchDcfShare*$mchShareCount+$mchJuneNetDebt
$likeForLikeOpeningDebt=$estimatedValuationNetDebt-$sepFinanceLeases
$mchBridge=($mchEV-$likeForLikeOpeningDebt)/$modelShares
$bridges=[pscustomobject][ordered]@{
    MCH_ImpliedEnterpriseValue=$mchEV
    MCH_LikeForLikeDecemberNetDebt=$likeForLikeOpeningDebt
    MCH_MechanicalEquityBridge=$mchBridge
    OutsideNetDebtP1_Interpolation=$netDebt2027+($netDebt2026-$netDebt2027)*$endStubDays/[decimal]365
    OutsideNetDebtP2_Interpolation=$netDebt2028+($netDebt2027-$netDebt2028)*$endStubDays/$calendarDays2028
    OutsideRevenueP2_AnnualEndStubAlternative=$noQuarterProxyP2
}
$rows | Format-Table | Out-String -Width 160
$gaps | Format-Table | Out-String -Width 160
$bridges | Format-List | Out-String -Width 160
if($Save){
    $rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')
}
