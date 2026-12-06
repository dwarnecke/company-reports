$ErrorActionPreference='Stop'
$oldSchedule=Import-Csv -LiteralPath './02-model-schedules.csv'
$base=Import-Csv -LiteralPath './03-refute-0-schedules.csv'
$final=Import-Csv -LiteralPath './03-refute-4-schedules.csv'
$stages=Import-Csv -LiteralPath './03-refute-values.csv'
$linked=[ordered]@{Revenue='Rev'; BloodRevenue='BloodSales'; NewRevenue='NewSales'; EBIT='EBIT'; Interest='Interest'; Tax='Tax'; NormNI='NormalNI'; AllNI='NI'; DA='DA'; Capex='Capex'; TradeWC='TradeWC'; DeltaWC='DWC'; Other='Other'; DebtChange='NetBorrow'; Owner='OwnerCash'; Assets='OpAssets'; Liabs='OpLiabs'; Debt='Debt'; OpEquity='OpEquity'}
if ($base.Count -ne 70 -or $oldSchedule.Count -ne 70 -or $final.Count -ne 70) { throw 'Schedule count mismatch.' }
$maxGap=0d
foreach ($index in 0..69) {
    $a=$base[$index]
    $b=$oldSchedule[$index]
    if ($a.ID -ne $b.ID -or $a.Period -ne $b.Period) { throw 'Schedule order mismatch.' }
    foreach ($metric in $linked.Keys) {
        $delta=[math]::Abs([decimal]$a.$metric-[decimal]$b.($linked[$metric]))
        $maxGap=[math]::Max($maxGap,$delta)
    }
}
if ($maxGap -gt .0000001d) { throw 'Baseline replay diverged.' }
'Max independent difference across original annual line items: {0:G}' -f $maxGap
'| ID | Period | Cash tax before → after | Net income before → after | Owner cash before → after |'
foreach ($index in 0..69) {
    $a=$base[$index]
    $b=$final[$index]
    if ([math]::Abs([decimal]$a.Tax-[decimal]$b.Tax) -lt .0000001d) { continue }
    '| {0} | {1} | {2:F3} → {3:F3} | {4:F3} → {5:F3} | {6:F3} → {7:F3} |' -f $a.ID,$a.Period,[decimal]$a.Tax,[decimal]$b.Tax,[decimal]$a.AllNI,[decimal]$b.AllNI,[decimal]$a.Owner,[decimal]$b.Owner
}
$finalWeights=@{}
foreach ($x in $stages | Where-Object { $_.Stage -eq '4' -and $_.ID -ne 'Weighted' }) { $finalWeights[$x.ID]=[decimal]$x.P }
foreach ($period in 1,2) {
    $income=0d
    $rev=0d
    $prob=0d
    foreach ($row in $final | Where-Object { $_.Period -eq $period }) {
        $w=$finalWeights[$row.ID]
        $income+=$w*[decimal]$row.AllNI
        $rev+=$w*[decimal]$row.Revenue
        $prob+=$w
    }
    'P{0} model weighted subtotal: economic revenue {1:F6}, net income {2:F6}, EPS {3:F6}, coverage {4:F2}' -f $period,$rev,$income,($income/98.982191d),$prob
    'P{0} conditional going concern mean: revenue {1:F6}, NI {2:F6}, EPS {3:F6}' -f $period,($rev/$prob),($income/$prob),($income/$prob/98.982191d)
    $d=$final | Where-Object { $_.Period -eq $period -and $_.ID -eq 'D' }
    'P{0} D: economic revenue {1:F6}, NI {2:F6}, EPS {3:F6}' -f $period,[decimal]$d.Revenue,[decimal]$d.AllNI,([decimal]$d.AllNI/98.982191d)
}
'| ID | Terminal NOPAT | Terminal investment | Recurring terminal owner cash | PV of finite tax benefit | Incremental EBIT / revenue P5–P10 |'
foreach ($a in $stages | Where-Object { $_.Stage -eq '4' -and $_.ID -notin @('Weighted','F') }) {
    $ratio=([decimal]$a.EBIT10-[decimal]$a.EBIT5)/([decimal]$a.Rev10-[decimal]$a.Rev5)
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:P1} |' -f $a.ID,[decimal]$a.NOPAT,[decimal]$a.TI,[decimal]$a.TerminalCF,[decimal]$a.TerminalTaxPV,$ratio
}
