[CmdletBinding()]
param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
$published = @{
    2026 = @{ Revenue=34.525d; Income=4.440d; EPS=5.089d; Q4Revenue=8.908d; Q4Income=1.141d }
    2027 = @{ Revenue=35.911d; Income=4.612d; EPS=5.731d; Q4Revenue=9.325d; Q4Income=1.130d }
    2028 = @{ Revenue=37.551d; Income=4.630d; EPS=6.21d; NineMonthRevenue=(9.050d+9.467d+9.425d); NineMonthIncome=(1.139d+1.134d+1.152d) }
}
$stubDays = 15d
$quarterDays = 92d
$published[2028].Q4Revenue = $published[2028].Revenue - $published[2028].NineMonthRevenue
$published[2028].Q4Income = $published[2028].Income - $published[2028].NineMonthIncome
$audit = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1')
$earnings = foreach ($period in 1, 2) {
    $year = 2026 + $period
    $reported = $published[$year]
    $before = $published[$year-1]
    $revenue = $reported.Revenue + ($before.Q4Revenue - $reported.Q4Revenue) * $stubDays / $quarterDays
    $income = $reported.Income + ($before.Q4Income - $reported.Q4Income) * $stubDays / $quarterDays
    $likely = $audit.Corrected[0].Rows[$period-1]
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($path in $audit.Corrected) {
        if ($path.Id -eq 'E') { continue }
        $weightedRevenue += $path.Probability * $path.Rows[$period-1].Revenue
        $weightedIncome += $path.Probability * $path.Rows[$period-1].NI
    }
    $netGap = $income - $likely.NI
    $scale = ($revenue - $likely.Revenue) * ($likely.NI / $likely.Revenue)
    [pscustomobject][ordered]@{
        Period=$period; End=([datetime]'2026-12-16').AddYears($period).ToString('yyyy-MM-dd')
        Revenue=$revenue; NI=$income; EPS=$income/$audit.Shares; ShareCount=$audit.Shares
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedIncome; WeightedEPS=$weightedIncome/$audit.Shares
        ConditionalRevenue=$weightedRevenue/.99d; ConditionalNI=$weightedIncome/.99d; ConditionalEPS=$weightedIncome/.99d/$audit.Shares
        ARevenue=$likely.Revenue; ANI=$likely.NI; AEPS=$likely.NI/$audit.Shares; NetGap=$netGap; Scale=$scale
        Basis='Not computable'; Margin='Not computable'; BasisPlusMargin=$netGap-$scale
    }
}
if ($WriteFiles) {
    $earnings | ConvertTo-Json -Depth 4 | Set-Content (Join-Path $PSScriptRoot '03-refute-consensus.json') -Encoding utf8
}
$earnings
