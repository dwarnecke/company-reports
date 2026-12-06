$ErrorActionPreference='Stop'
# MarketScreener, December 4, income statement annual and quarterly.
# Source sales includes affiliate/other income. USD billions, Q4 2026, Q4 2027, FY2027, FY2028.
$estimates=@{
    Q426=@{Revenue=[decimal]123.401; Income=[decimal]16.363; Days=[decimal]92}
    Q427=@{Revenue=[decimal]104.672; Income=[decimal]12.740; Days=[decimal]92}
    FY27=@{Revenue=[decimal]436.930; Income=[decimal]51.547; Days=[decimal]365}
    FY28=@{Revenue=[decimal]408.481; Income=[decimal]43.886; Days=[decimal]366}
}
$share=[decimal]4.10145
$commonFraction=([decimal]323.905+[decimal]308.193-[decimal]243.866)/
    ([decimal]332.238+[decimal]314.319-[decimal]249.930)
$dates=27
$probs=@{A=[decimal]0.50;B=[decimal]0.15;C=[decimal]0.15;D=[decimal]0.09;E=[decimal]0.10}
$schedule=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$financingCapexRatio=[decimal]1.212/[decimal]27.625
$export=@(foreach($period in 1,2){
    $matching=@($schedule | Where-Object { [int]$_.P-eq $period })
    $a=$matching | Where-Object ID -eq A

    $cons=@{}
    foreach($key in 'Revenue','Income'){
        if($period-eq 1){
            $cons[$key]=$estimates.FY27[$key]+$dates*($estimates.Q426[$key]-$estimates.Q427[$key])/$estimates.Q426.Days
        }else{
            $cons[$key]=$estimates.FY28[$key]*(1-$dates/$estimates.FY28.Days)+$dates*$estimates.Q427[$key]/$estimates.Q427.Days
        }
    }
    $probRev=[decimal]0; $probNI=[decimal]0
    foreach($case in $matching){
        $probRev+=$probs[$case.ID]*[decimal]$case.Revenue
        $probNI+=$probs[$case.ID]*[decimal]$case.NetIncome
    }
    $adjRev=$cons.Revenue*$commonFraction
    $gap=$cons.Income-[decimal]$a.NetIncome
    $scale=($adjRev-[decimal]$a.Revenue)*([decimal]$a.NetIncome/[decimal]$a.Revenue)
    $capitalized=[decimal]$a.Capex*$financingCapexRatio/(1-$financingCapexRatio)
    $basis=$capitalized
    if([decimal]$a.Tax-gt 0){$basis*=[decimal]0.77}
    $residual=$gap-$scale-$basis
    [pscustomobject][ordered]@{
        P=$period; ConsensusTotal=$cons.Revenue; ConsensusOperatingProxy=$adjRev; ConsensusNI=$cons.Income;
        ConsensusEPS=$cons.Income/$share; WeightedRevenue=$probRev; WeightedNI=$probNI; WeightedEPS=$probNI/$share
        MostLikelyRevenue=[decimal]$a.Revenue; MostLikelyNI=[decimal]$a.NetIncome; MostLikelyEPS=[decimal]$a.NetIncome/$share
        NIGap=$gap; BasisCapitalizedFinance=$basis; Scale=$scale; MarginResidual=$residual
    }
})
$export | Format-List
$export | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-consensus.csv')


