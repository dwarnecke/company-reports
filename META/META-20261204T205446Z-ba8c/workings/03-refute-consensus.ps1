$ErrorActionPreference = 'Stop'
# MarketScreener, Projected Income Statement, December 4, 2026. Amounts in USD bn.
$fiscal27 = @{Revenue=[decimal]313.291; Income=[decimal]88.176}
$fiscal28 = @{Revenue=[decimal]374.415; Income=[decimal]102.884}
$quarter4 = @{
    '2026' = @{Revenue=[decimal]75.180; Income=[decimal]21.637}
    '2027' = @{Revenue=[decimal]91.532; Income=[decimal]26.359}
    '2028' = @{
        Revenue = $fiscal28.Revenue - ([decimal]82.553 + [decimal]88.957 + [decimal]94.121)
        Income = $fiscal28.Income - ([decimal]24.245 + [decimal]23.173 + [decimal]25.236)
    }
}
$date = [datetime]'2026-12-04'
$quarterFraction = [decimal]([datetime]'2026-12-31'-$date).Days / 92
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-value-F5.csv')
$shares = [decimal]$outcomes[0].Shares
$schedule = @{}
foreach ($result in $outcomes) {
    if ($result.ID -eq 'F') {continue}
    $schedule[$result.ID] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($result.ID).csv"))
}
$series = @(
    @{Old=$quarter4['2026']; New=$quarter4['2027']; Year=$fiscal27}
    @{Old=$quarter4['2027']; New=$quarter4['2028']; Year=$fiscal28}
)
$rows = for ($k=0; $k -lt $series.Count; $k++) {
    $period = $series[$k]
    $sales = $period.Year.Revenue + $quarterFraction*($period.Old.Revenue-$period.New.Revenue)
    $gross = $period.Year.Income + $quarterFraction*($period.Old.Income-$period.New.Income)
    $a = $schedule.A[$k]
    $preferred = [decimal]$a.Preferred
    $common = $gross-$preferred
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($result in $outcomes) {
        if ($result.ID -eq 'F') {continue}
        $record = $schedule[$result.ID][$k]
        $weightedRevenue += [decimal]$result.P*[decimal]$record.Revenue
        $weightedIncome += [decimal]$result.P*[decimal]$record.NI
    }
    $gap = $common-[decimal]$a.NI
    $scale = ($sales-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    [pscustomobject]@{
        Period=$k+1; Revenue=$sales; GrossIncome=$gross; Preferred=$preferred; CommonIncome=$common; EPS=$common/$shares
        WeightedRevenue=$weightedRevenue; WeightedIncome=$weightedIncome; WeightedEPS=$weightedIncome/$shares
        ARevenue=[decimal]$a.Revenue; AIncome=[decimal]$a.NI; AEPS=[decimal]$a.NI/$shares
        CommonGap=$gap; Scale=$scale; Unresolved=$gap-$scale
    }
}
$rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
foreach ($row in $rows) {
    'P{0} consensus {1:F2} | {2:F2} | {3:F2}; gross {4:F3}, preferred {5:F3}' -f $row.Period,$row.Revenue,$row.CommonIncome,$row.EPS,$row.GrossIncome,$row.Preferred
    'P{0} weighted {1:F2} | {2:F2} | {3:F2}' -f $row.Period,$row.WeightedRevenue,$row.WeightedIncome,$row.WeightedEPS
    'P{0} A {1:F2} | {2:F2} | {3:F2}' -f $row.Period,$row.ARevenue,$row.AIncome,$row.AEPS
    'P{0} common gap {1:F2}; scale {2:F2}; unresolved basis and margin {3:F2}' -f $row.Period,$row.CommonGap,$row.Scale,$row.Unresolved
}
