$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
[decimal]$shares='173.1'
[int]$decemberStubDays=27
[int]$calendar2027Days=365
[int]$calendar2028Days=366
[int]$first2027Days=338
[int]$first2028Days=339
[int]$fourthQuarterDays=92
# S&P Global Market Intelligence via Simply Wall St, data as of Dec. 4; Q3 interim statement historical actual.
[decimal]$fy26Net='6.6'
[decimal]$fy27Net='-25.6'
[decimal]$nineMonths26Actual='23.268'
[decimal]$nineMonths25Actual='-75.711'
[decimal]$fy25Actual='-75.449'
# Global Banking & Finance Review, Forecasts, site dated Nov. 20, estimates before Dec. 4.
[decimal]$fy26Eps='0.15'
[decimal]$fy27Eps='0.23'
[decimal]$fy28Eps='0.23'
[decimal]$fy28Revenue='93.3'
if ([decimal]110/[decimal]'1.10' -ne 100) { throw 'Decimal arithmetic check failed' }
'FY2025 plus nine-month FY2026 less nine-month FY2025, attributable income USDm: '+($fy25Actual+$nineMonths26Actual-$nineMonths25Actual)
$netPeriod1=($fy26Net-$nineMonths26Actual)*$decemberStubDays/$fourthQuarterDays+$fy27Net*$first2027Days/$calendar2027Days
$epsPeriods=@(
    ($fy26Eps*$decemberStubDays/$calendar2027Days+$fy27Eps*$first2027Days/$calendar2027Days)
    ($fy27Eps*$decemberStubDays/$calendar2027Days+$fy28Eps*$first2028Days/$calendar2028Days)
)
$final=Import-Csv (Join-Path $PSScriptRoot '03-refute-final.csv')
$series=@{}
foreach($v in $final) {
    if($v.ID -eq 'E') { continue }
    $series[$v.ID]=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-$($v.ID).csv"))
}
$results=for($p=0;$p -lt 2;$p++) {
    [decimal]$rev=0
    [decimal]$earn=0
    [decimal]$operatingP=0
    foreach($v in $final) {
        if($v.ID -eq 'E') { continue }
        [decimal]$prob=$v.Probability
        $operatingP+=$prob
        $rev+=$prob*[decimal]$series[$v.ID][$p].Revenue
        $earn+=$prob*[decimal]$series[$v.ID][$p].NetIncome
    }
    $likely=$series['A'][$p]
    [decimal]$parityEarnings=$epsPeriods[$p]*$shares
    [decimal]$mostLikelyNet=$likely.NetIncome
    [pscustomobject]@{
        Period=$p+1; WeightedRevenue=$rev; WeightedNet=$earn; WeightedEPS=$earn/$shares; OperatingProbability=$operatingP
        ConditionalRevenue=$rev/$operatingP; ConditionalNet=$earn/$operatingP; ConditionalEPS=$earn/$operatingP/$shares
        MostLikelyRevenue=[decimal]$likely.Revenue; MostLikelyNet=$mostLikelyNet; MostLikelyEPS=$mostLikelyNet/$shares
        ConsensusNet=$(if($p -eq 0){$netPeriod1}); ConsensusEPS=$(if($p -eq 0){$netPeriod1/$shares}); NetGap=$(if($p -eq 0){$netPeriod1-$mostLikelyNet})
        PublisherEps=$epsPeriods[$p]; PublisherEpsImpliedNet=$parityEarnings; PublisherEpsImpliedGap=$parityEarnings-$mostLikelyNet
        UnpairedFy28RevenueStub=$(if($p -eq 1){$fy28Revenue*$first2028Days/$calendar2028Days})
    }
}
$results | Format-List
$results | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
