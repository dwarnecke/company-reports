$ErrorActionPreference = 'Stop'

$oldOutcome = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$newOutcome = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$researchSize = @{ A=@(3626,4658); B=@(2948,3685); C=@(2307,2738); D=@(3498,5335) }
$checks = @{ Revenue='Revenue'; EBIT='EBIT'; Interest='Interest'; Tax='Tax'; NI='NetIncome'; DA='Da'; Capex='Capex'; WC='WC'; DeltaWC='DeltaWC'; Other='OtherReinvest'; NetBorrow='NetBorrow'; Owner='Owner'; PV='PV'; IC='InvestedCapital'; Debt='Debt'; Equity='Equity' }
$deltaRows = foreach ($v in $newOutcome) {
    $id = $v.Id
    $prior = $oldOutcome | Where-Object Id -eq $id
    if ([math]::Abs([decimal]$prior.Value-[decimal]$v.Recomputed) -gt [decimal]0.00000001) { throw "Value not reproduced for $id" }
    if ($id -eq 'E') { continue }
    $base = Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $analog = Import-Csv (Join-Path $PSScriptRoot "03-refute-recomputed-$id.csv")
    $corrected = Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    if ($base.Count -ne $analog.Count -or $base.Count -ne $corrected.Count) { throw "Mismatched period count $id" }
    $pv = [decimal]0
    foreach ($row in $corrected) {
        $i = [int]$row.P-1
        $previous = $analog[$i]
        foreach ($map in $checks.GetEnumerator()) {
            if ([math]::Abs([decimal]$base[$i].($map.Value)-[decimal]$previous.($map.Key)) -gt [decimal]0.00000001) { throw "Independent rebuild disagrees for $id P$($row.P) $($map.Key)" }
        }
        $earning = [decimal]$row.Revenue-[decimal]$row.ScoresCost-[decimal]$row.SoftwareCost-[decimal]$row.Corporate-[decimal]$row.SBC
        $cash = [decimal]$row.NI+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.DeltaWC-[decimal]$row.Other+[decimal]$row.NetBorrow
        $capital = [decimal]$row.WC+[decimal]$row.PPE+[decimal]$row.Commissions+[decimal]$row.Lease+[decimal]$row.FixedOther
        $funding = [decimal]$row.Debt+[decimal]$row.Equity
        if ([math]::Abs($earning-[decimal]$row.EBIT) -gt [decimal]0.00000001 -or [math]::Abs($cash-[decimal]$row.Owner) -gt [decimal]0.00000001 -or [math]::Abs($capital-$funding) -gt [decimal]0.00000001) { throw "Corrected reconciliation fails for $id P$($row.P)" }
        $pv += [decimal]$row.PV
        if ([math]::Abs([decimal]$row.Owner-[decimal]$previous.Owner) -gt [decimal]0.00000001) { $row }
    }
    $expectedInvestment = [decimal]0.0325/[decimal]$v.R*[decimal]$v.TermNOPAT
    if ([math]::Abs($expectedInvestment-[decimal]$v.TermInvestment) -gt [decimal]0.00000001 -or [math]::Abs($pv-[decimal]$v.ExplicitPV) -gt [decimal]0.00000001) { throw "Terminal or PV error for $id" }
    if ([math]::Abs([decimal]$corrected[4].Revenue/[decimal]$researchSize[$id][0]-1) -gt [decimal]0.25 -or [math]::Abs([decimal]$corrected[9].Revenue/[decimal]$researchSize[$id][1]-1) -gt [decimal]0.25) { throw "Research size gap $id" }
    if ([math]::Abs([decimal]$corrected[-1].Growth-[decimal]0.0325) -gt [decimal]0.02) { throw "Fade growth band failure $id" }
}
$deltaRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-changed-rows.csv') -NoTypeInformation
$newOutcome | Select-Object Id,Probability,
    @{n='Recomputed';e={'{0:N2}' -f [decimal]$_.Recomputed}},@{n='F1';e={'{0:N2}' -f [decimal]$_.InterestOnly}},@{n='Final';e={'{0:N2}' -f [decimal]$_.Value}},
    @{n='Minus100';e={'{0:N2}' -f [decimal]$_.Minus100}},@{n='Plus100';e={'{0:N2}' -f [decimal]$_.Plus100}},@{n='NoBorrow';e={'{0:N2}' -f [decimal]$_.NoBorrow}},@{n='Freeze';e={'{0:N2}' -f [decimal]$_.Freeze}} | Format-Table -AutoSize
'Changed rows (ID, period, interest, tax, net income, net borrowing, owner cash flow, PV, debt, equity):'
foreach ($row in $deltaRows) {
    '{0}|{1}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|{9:F2}' -f $row.Id,$row.P,[decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.NI,[decimal]$row.NetBorrow,[decimal]$row.Owner,[decimal]$row.PV,[decimal]$row.Debt,[decimal]$row.Equity
}
