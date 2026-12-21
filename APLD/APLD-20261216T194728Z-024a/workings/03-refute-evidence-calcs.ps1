$ErrorActionPreference='Stop'
$culture=[System.Globalization.CultureInfo]::InvariantCulture
$referenceMW=401d
$projectedRent=19286d
$projectedRefresh=369d
$termYears=20d
$referenceBuildCost=12d
$initialRefresh=.006d
$p10Refresh=.012d
$fy29End=[datetime]'2029-05-31'
$fy29PeerTargetDebt=3.50d
$final=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final.csv')
$initial=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline.csv')
$effects=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv')
$openingFundedNetDebt=[decimal]$final[0].DebtOpen-[decimal]$final[0].CashOpen
$aRows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedule-A.csv')
$start=[datetime]$aRows[1].End
$end=[datetime]$aRows[2].End
$t=[decimal]($fy29End-$start).Days/($end-$start).Days
$firstNetDebt=[decimal]$aRows[1].Debt-[decimal]$aRows[1].Cash
$lastNetDebt=[decimal]$aRows[2].Debt-[decimal]$aRows[2].Cash
$alignDebt=$firstNetDebt+($lastNetDebt-$firstNetDebt)*$t
if (12d*.006d -ne .072d) { throw 'Known unit check failed.' }
"TeraWulf term maintenance share $($projectedRefresh/$projectedRent), average USD million per MW/year $($projectedRefresh/$termYears/$referenceMW)"
"APLD US million per MW $($referenceBuildCost*$initialRefresh) early and $($referenceBuildCost*$p10Refresh) in period 10"
"APLD initial funding net debt $openingFundedNetDebt, P2/P3 $firstNetDebt / $lastNetDebt, interpolated FY29 $alignDebt, outside scenario $fy29PeerTargetDebt"
foreach($id in 'A','B','C','D','F') {
    $rows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    $last=$rows[-1]
    "${id}: P1/2/3/4/5 original principal refinanced $((($rows | Select-Object -First 5).Refi) -join ', '); P10 property Capex $($last.HPCRecurringCapex); P10 net investment $([decimal]$last.Capex-[decimal]$last.DandA+[decimal]$last.WCInvestment+[decimal]$last.Other)"
}
foreach($entry in ($effects | Group-Object Finding)) {
    $summary=foreach($row in $entry.Group) { "$($row.Id) $(([decimal]$row.RawBefore).ToString('0.00',$culture)) / $(([decimal]$row.RawAfter).ToString('0.00',$culture))" }
    $change=0d
    foreach($row in $entry.Group) { $change+=[decimal]$row.WeightedChange }
    "$($entry.Name) raw before / after: $($summary -join ', '); weighted effect $change"
}
