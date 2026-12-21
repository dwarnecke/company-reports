$ErrorActionPreference = 'Stop'
$idList = 'A','B','C','D','E'
$columns = [ordered]@{
    Revenue='Revenue'; Subscription='Subscription'; Services='Service'; Growth='Growth'; ACV='ACV'; EBIT='EBIT'; Margin='Margin'
    Interest='Interest'; BookTax='BookTax'; NI='NetIncome'; SBC='SBC'; DA='DA'; Capex='Capex'
    WorkingInvestment='WCInvestment'; OtherInvestment='OtherInvestment'; NetInvestment='NetInvestment'
    Borrow='Borrowing'; Owner='Owner'; IC='IC'; Debt='Debt'; Equity='Equity'
}
$total=0
foreach ($id in $idList) {
    $new=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-rebuilt-$id.csv"))
    $old=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
    if ($new.Count -ne $old.Count) {throw "Horizon changed for $id."}
    $maxDifference=[decimal]0
    for ($index=0; $index -lt $new.Count; $index++) {
        $before=$old[$index]; $after=$new[$index]
        if ([int]$after.P -ne [int]$before.P) {throw "Period differs for $id."}
        foreach ($name in $columns.Keys) {
            $difference=[math]::Abs([decimal]$after.$name-[decimal]$before.($columns[$name]))
            $maxDifference=[math]::Max($maxDifference,$difference)
            if ($difference -gt [decimal]0.00000001) {throw "Schedule error $id P$($after.P) $name differs by $difference."}
        }
        if ([math]::Abs([decimal]$after.IC-[decimal]$after.Debt-[decimal]$after.Equity) -gt [decimal]0.00000001) {throw "Balance error $id P$($after.P)."}
    }
    $total+=$new.Count
    '{0} | {1} annual schedules | {2} compared fields | max difference {3:F12}' -f $id,$new.Count,$columns.Count,$maxDifference
}
if ($total -ne 90) { throw "Expected 90 forecasts, got $total." }
'All 90 annual schedules tie.'
