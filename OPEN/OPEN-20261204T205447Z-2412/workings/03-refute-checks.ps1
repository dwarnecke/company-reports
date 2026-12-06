[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$researchSizes = @{
    A=@([decimal]9900,[decimal]29900)
    B=@([decimal]3630,[decimal]9200)
    C=@([decimal]60,[decimal]175)
    D=@([decimal]123,[decimal]294)
}
$reportedRaw = @{
    A=[decimal]0.686934; B=[decimal]-1.688202; C=[decimal]-0.285792
    D=[decimal]-0.558585; E=[decimal]-0.191781
}
$asOf = [datetime]'2026-12-04'
$q3Resales = [decimal]2728
$q4Resales = [decimal]2800
$q4BaseRevenue = [decimal]736
$q4RevenueGrowthFloor = [decimal]0.40
$periodDays = [decimal]92

$results = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1')
$old = $results | Where-Object Case -eq 'Independent baseline'
$coupons = $results | Where-Object Case -eq 'Correct coupons'
$final = $results | Where-Object Case -eq 'Correct R'
$changed = foreach ($candidate in $final.Outcomes) {
    $id = $candidate.Id
    $before = $old.Outcomes | Where-Object Id -eq $id
    $afterCoupons = $coupons.Outcomes | Where-Object Id -eq $id
    if ([Math]::Abs($before.Raw-$reportedRaw[$id]) -gt [decimal]0.000001) { throw "Failed to reproduce $id" }
    [pscustomobject]@{
        ID=$id; P=$candidate.Prob; Before=$before.Value; AfterCoupons=$afterCoupons.Value; After=$candidate.Value
        RawBefore=$before.Raw; RawAfter=$candidate.Raw
    }
    if ($id -eq 'E') { continue }
    foreach ($row in $candidate.Rows) {
        if ($row.Date -ne $asOf.AddYears($row.P).ToString('yyyy-MM-dd')) { throw "Timing discrepancy $id" }
        $priorRow = $before.Rows[$row.P-1]
        $delta = $row.OwnerCf-$priorRow.OwnerCf
        if ($row.P -le 4 -and $delta -eq 0) { throw "Unrecognized coupon effect $id" }
        if ($row.P -gt 4 -and [Math]::Abs($delta) -gt [decimal]0.00000001) { throw "Unrecognized late change $id" }
    }
}
$changed | Format-Table -AutoSize | Out-Host
"F1 weighted effect $($coupons.Weighted-$old.Weighted). F2 weighted effect $($final.Weighted-$coupons.Weighted)."
"Q4 guide floor $($q4BaseRevenue*(1+$q4RevenueGrowthFloor))m and P1 December stub homes $($q4Resales*(31-$asOf.Day)/$periodDays) before rounding."
foreach ($candidate in $final.Outcomes | Where-Object Id -ne 'E') {
    $id = $candidate.Id
    $rows = $candidate.Rows
    $worst = [decimal]0
    $ownerShortfall = [decimal]0
    foreach ($row in $rows) {
        $worst = [Math]::Max($worst,[Math]::Abs($row.Assets-$row.Liabilities-$row.Equity))
        $ownerShortfall -= [Math]::Min([decimal]0,$row.OwnerCf)
    }
    [pscustomobject]@{
        ID=$id; P1HomeIncrease=$rows[0].Resales/($q3Resales*4)-1
        P5AnchorGap=$rows[4].Revenue/$researchSizes[$id][0]-1
        P10AnchorGap=$rows[9].Revenue/$researchSizes[$id][1]-1
        P5Margin=$rows[4].Ebit/$rows[4].Revenue; P8Margin=$rows[7].Ebit/$rows[7].Revenue
        P10Margin=$rows[9].Ebit/$rows[9].Revenue; P10RevenueGrowth=$rows[9].Revenue/$rows[8].Revenue-1
        P8ToP10IncrementalMargin=($rows[9].Ebit-$rows[7].Ebit)/($rows[9].Revenue-$rows[7].Revenue)
        GrossOwnerShortfall=$ownerShortfall; MaximumBalanceResidual=$worst
        TerminalReinvestmentPct=$candidate.TermInvestment/$candidate.Nopat
        UndiscountedTerminal=$candidate.TermOwner/($final.Rate-[decimal]0.03)
    } | Format-List | Out-Host
}
