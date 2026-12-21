$ErrorActionPreference = 'Stop'
# Gross revenue and common earnings in USD millions; sources in Refute report.
$calendarYears = @{
    2026=@{Revenue=5030.0;CommonNI=106.7;Q4Revenue=1295.0;Q4CommonNI=29.91}
    2027=@{Revenue=5485.0;CommonNI=164.7;Q4Revenue=1433.0;Q4CommonNI=55.74}
    2028=@{Revenue=6027.0;CommonNI=206.1;Q1toQ3Revenue=@(1347,1528,1577);Q1toQ3CommonNI=@(14.8,43.63,71.47)}
}
$stubFraction=12/92
$dilutedShares=89.122044
# The default outcome shares A's comparable pre-stress operating period.
$defaultPreStressCase='A'
$emeth=@{EquityAtExit=13598.3;ExitDate=[datetime]'2030-12-31';PublishedTarget=127.37;ExitShares=78.47;Rate=.08}
$mch=@{PublishedCommonValue=22.07;Shares=96.0}
$cutoff=[datetime]'2026-12-19'
$costOfEquity=.0960

# Exact asset notice: vendor aggregate quarter consensus and annual consensus
# can represent different panels. Use annual totals with the observed Q4 stubs.
$calendarYears[2028]['Q4Revenue']=$calendarYears[2028].Revenue-($calendarYears[2028].Q1toQ3Revenue | Measure-Object -Sum).Sum
$calendarYears[2028]['Q4CommonNI']=$calendarYears[2028].CommonNI-($calendarYears[2028].Q1toQ3CommonNI | Measure-Object -Sum).Sum
$forecast=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-schedules.csv')
$outcomes=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$records=foreach ($period in 1..2) {
    $year=2026+$period
    $annual=$calendarYears[$year]
    $preceding=$calendarYears[$year-1]
    $rev=$annual.Revenue+$stubFraction*($preceding.Q4Revenue-$annual.Q4Revenue)
    $earnings=$annual.CommonNI+$stubFraction*($preceding.Q4CommonNI-$annual.Q4CommonNI)
    [pscustomobject]@{Period=$period;Series='Consensus rebased';Revenue=$rev;NetIncome=$earnings;EPS=$earnings/$dilutedShares}
    $caseRows=@($forecast | Where-Object { [int]$_.Period -eq $period })
    $weightRev=0.0
    $weightNI=0.0
    foreach ($outcome in $outcomes) {
        $lookup=$outcome.ID
        if ($lookup -eq 'F') {$lookup=$defaultPreStressCase}
        $case=$caseRows | Where-Object ID -eq $lookup
        $weightRev+=[double]$outcome.Probability*[double]$case.Gross
        $weightNI+=[double]$outcome.Probability*[double]$case.NI
    }
    [pscustomobject]@{Period=$period;Series='Weighted operating model';Revenue=$weightRev;NetIncome=$weightNI;EPS=$weightNI/$dilutedShares}
    $a=$caseRows | Where-Object ID -eq 'A'
    [pscustomobject]@{Period=$period;Series='A Selective Conversion';Revenue=[double]$a.Gross;NetIncome=[double]$a.NI;EPS=[double]$a.NI/$dilutedShares}
}
$records | Format-Table -AutoSize
$records | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$tenor=($emeth.ExitDate-$cutoff).TotalDays/365.25
[pscustomobject]@{
    EmethYearsFromCutoff=$tenor
    EmethSameExitEquityAtRefuteShareCountAndRate=$emeth.EquityAtExit/$dilutedShares/[Math]::Pow(1+$costOfEquity,$tenor)
    MCHSameEquityAtRefuteShareCount=$mch.PublishedCommonValue*$mch.Shares/$dilutedShares
} | Format-List
