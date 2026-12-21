$ErrorActionPreference='Stop'

# MarketScreener, Projected Income Statement, retrieved December 19, 2026.
# Independent vendor means can use different panels across lines and dates.
$q4Forecast=@{
    2026=@{Revenue=[decimal]'13.73'; Net=[decimal]'-111.9'; Ebit=[decimal]'-115'; Ebt=[decimal]'-111.9'}
    2027=@{Revenue=[decimal]'33.23'; Net=[decimal]'-107.1'; Ebit=[decimal]'-106'; Ebt=[decimal]'-107.1'}
}
$yearForecast=@{
    2027=@{Revenue=[decimal]'81.46'; Net=[decimal]'-451.5'; Ebit=[decimal]'-449'; Ebt=[decimal]'-459.3'}
    2028=@{Revenue=[decimal]'208.5'; Net=[decimal]'-365.9'; Ebit=[decimal]'-343'; Ebt=[decimal]'-375.2'}
}
$asOf=[datetime]'2026-12-19'
$shares=[decimal]'146.638568'
$qDays=[decimal]92
$schedules=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$outcomes=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$pG=[decimal]($outcomes | Where-Object ID -eq 'G').Probability

if (([decimal]12/92+[decimal]80/92) -ne 1) {throw 'December day weights did not reconcile.'}

[array]$consensus=@()
[array]$gaps=@()
[array]$below=@()
foreach ($period in 1,2) {
    $start=$asOf.AddYears($period-1)
    $end=$asOf.AddYears($period)
    $endYear=[datetime]::new($end.Year,12,31)
    $startStub=[decimal](([datetime]::new($start.Year,12,31)-$start).Days)/$qDays
    $endStub=[decimal](($endYear-$end).Days)/$qDays
    $nextYearWeight=[decimal](($end-[datetime]::new($end.Year-1,12,31)).Days)/(($endYear-[datetime]::new($end.Year-1,12,31)).Days)
    $fore=@{}
    foreach ($line in 'Revenue','Net','Ebit','Ebt') {
        $fore[$line]=$startStub*$q4Forecast[$start.Year][$line]
        if ($q4Forecast.ContainsKey($end.Year)) {
            $fore[$line]+=$yearForecast[$end.Year][$line]-$endStub*$q4Forecast[$end.Year][$line]
        } else {
            $fore[$line]+=$nextYearWeight*$yearForecast[$end.Year][$line]
        }
    }
    $consensus += [pscustomobject]@{Period=$period; Series='Consensus'; Revenue=$fore.Revenue; Net=$fore.Net; EPS=$fore.Net/$shares}
    [decimal]$weightedRevenue=0
    [decimal]$weightedNet=0
    $periodRows=$schedules | Where-Object P -eq $period
    foreach ($row in $periodRows) {
        $weight=[decimal]($outcomes | Where-Object ID -eq $row.ID).Probability
        $weightedRevenue+=$weight*[decimal]$row.Revenue
        $weightedNet+=$weight*[decimal]$row.Net
    }
    $consensus += [pscustomobject]@{Period=$period; Series='Weighted model'; Revenue=$weightedRevenue; Net='Not computable'; EPS='Not computable'}
    $consensus += [pscustomobject]@{Period=$period; Series='Unconditional contribution of A-F'; Revenue=$weightedRevenue; Net=$weightedNet; EPS=$weightedNet/$shares}
    $consensus += [pscustomobject]@{Period=$period; Series='Conditional on going concern'; Revenue=$weightedRevenue/(1-$pG); Net=$weightedNet/(1-$pG); EPS=$weightedNet/(1-$pG)/$shares}
    $below += [pscustomobject]@{Period=$period; Ebit=$fore.Ebit; Ebt=$fore.Ebt; Net=$fore.Net; BelowEbit=$fore.Net-$fore.Ebit}
    foreach ($row in $periodRows | Where-Object {$_.ID -in 'A','B'}) {
        $net=[decimal]$row.Net
        $rev=[decimal]$row.Revenue
        $gap=$fore.Net-$net
        $scale=($fore.Revenue-$rev)*$net/$rev
        $consensus += [pscustomobject]@{Period=$period; Series=$row.ID; Revenue=$rev; Net=$net; EPS=$net/$shares}
        $gaps += [pscustomobject]@{Period=$period; ID=$row.ID; Gap=$gap; Basis='Not computable'; Scale=$scale; Margin='Not computable'; Unallocated=$gap-$scale}
    }
}
$consensus | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
$consensus | Format-Table
$gaps | Format-Table
$below | Format-Table
