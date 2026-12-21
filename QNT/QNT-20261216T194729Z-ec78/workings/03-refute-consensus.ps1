$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$asOf = [datetime]'2026-12-16'
$shareMillions = [decimal]271.713028
# MarketScreener, projected income statement, retrieved December 16, 2026.
$annual = @{
    2027=@([decimal]66.89,[decimal](-704.5))
    2028=@([decimal]275.7,[decimal](-613.1))
}
$q4 = @{
    2026=@([decimal]10.58,[decimal](-201.7))
    2027=@([decimal]22.87,[decimal](-172.1))
}
$q4[2028] = @(
    ($annual[2028][0]-[decimal]33.12-[decimal]46.95-[decimal]73),
    ($annual[2028][1]+[decimal]174.8+[decimal]172.1+[decimal]161.8)
)
$goingConcern = [ordered]@{ A=[decimal]0.20; B=[decimal]0.25; C=[decimal]0.30; D=[decimal]0.20 }
$survival = [decimal]0.95
$model = @{}
foreach ($id in $goingConcern.Keys) {
    $model[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv"))
}
function DecemberSlice([int]$year) {
    $calendarClose=[datetime]::new($year,12,31)
    $q3Close=[datetime]::new($year,9,30)
    $anniversary=[datetime]::new($year,$asOf.Month,$asOf.Day)
    [decimal]($calendarClose-$anniversary).Days/($calendarClose-$q3Close).Days
}
if ([Math]::Abs([decimal]((DecemberSlice 2026)*92-15)) -gt [decimal]0.00000001) {
    throw 'Calendar stub check failed'
}
$results = foreach ($period in 1..2) {
    $next=$asOf.Year+$period
    $prior=$next-1
    $stubKept=DecemberSlice $prior
    $stubRemoved=DecemberSlice $next
    $sales=$annual[$next][0]+$stubKept*$q4[$prior][0]-$stubRemoved*$q4[$next][0]
    $net=$annual[$next][1]+$stubKept*$q4[$prior][1]-$stubRemoved*$q4[$next][1]
    $weightedSales=[decimal]0
    $weightedNet=[decimal]0
    foreach ($id in $goingConcern.Keys) {
        $weightedSales+=$goingConcern[$id]*[decimal]$model[$id][$period-1].Revenue
        $weightedNet+=$goingConcern[$id]*[decimal]$model[$id][$period-1].NI
    }
    $cSales=[decimal]$model.C[$period-1].Revenue
    $cNet=[decimal]$model.C[$period-1].NI
    $gap=$net-$cNet
    $scale=($sales-$cSales)*($cNet/$cSales)
    $residual=$gap-$scale
    if ([Math]::Abs([decimal]($gap-$scale-$residual)) -gt [decimal]0.00000001) {
        throw "Net income bridge failed in period $period"
    }
    [pscustomobject]@{
        Period=$period; End=$asOf.AddYears($period).ToString('yyyy-MM-dd')
        ConsensusRevenue=$sales; ConsensusNetIncome=$net; ConsensusEPS=$net/$shareMillions
        ConditionalRevenue=$weightedSales/$survival
        ConditionalNetIncome=$weightedNet/$survival
        ConditionalEPS=$weightedNet/$survival/$shareMillions
        MostLikelyRevenue=$cSales; MostLikelyNetIncome=$cNet; MostLikelyEPS=$cNet/$shareMillions
        Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$residual
    }
}
"Implied Q4 2028 revenue=$($q4[2028][0]), net income=$($q4[2028][1])"
$results | Format-List
$results | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
