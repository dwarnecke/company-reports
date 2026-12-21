$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$records = Import-Csv (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv')
$expectedEarly = [ordered]@{ A=@(142,167); B=@(180,235); C=@(112,120); D=@(122,113); E=@(102,103); F=@(76,90) }
$actualThirdQuarter = 24.397
$discreteThirdQuarter = 0.900
$previousAnnualSales = 91.50
$fy25 = @(16.813,7.841)
$trailing = @(30.645,10.984,0.850,18.776)
$provision = .215
$startGrowth = .025
$rate = .096
$lenderShare = .562470174

$lines = @(
    ('Q3 run rate including discrete sales {0:F3}; excluding them {1:F3}.' -f (4*$actualThirdQuarter),(4*($actualThirdQuarter-$discreteThirdQuarter))),
    ('FY25 and TTM CFO after cash PP&E {0:F3}/{1:F3}; TTM after software, cash IPR&D and net business combinations {2:F3}.' -f ($fy25[0]-$fy25[1]),($trailing[0]-$trailing[1]),($trailing[0]-$trailing[1]-$trailing[2]-$trailing[3])),
    '', '| ID | P1 sales growth vs FY26 guide | P5 revenue and gap | P10 revenue and gap | P10 growth | P10 operating margin | Terminal NI | Terminal investment / borrowing | Terminal owner CF | Terminal value |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($case in $cases) {
    if ($case.ID -eq 'G') { continue }
    $a = $records | Where-Object ID -eq $case.ID
    $sales1 = [double]$a[0].Revenue
    $sales5 = [double]$a[4].Revenue
    $sales10 = [double]$a[9].Revenue
    $nopat = [double]$a[9].EBIT * (1+$startGrowth) * (1-$provision)
    $terminalNi = $nopat - [double]$a[9].CloseInterest * (1-$provision)
    $investment = $nopat*$startGrowth/$rate
    $borrowing = $investment*$lenderShare
    $cashflow = $terminalNi-$investment+$borrowing
    $lines += '| {0} | {1:P2} | {2:F2} / {3:P2} | {4:F2} / {5:P2} | {6:P2} | {7:P2} | {8:F2} | {9:F2} / {10:F2} | {11:F2} | {12:F2} |' -f $case.ID,($sales1/$previousAnnualSales-1),$sales5,($sales5/$expectedEarly[$case.ID][0]-1),$sales10,($sales10/$expectedEarly[$case.ID][1]-1),($sales10/[double]$a[8].Revenue-1),[double]$a[9].Margin,$terminalNi,$investment,$borrowing,$cashflow,($cashflow/($rate-$startGrowth))
}
$lines += '', '| Outcome | Modeled value | Independent original-basis rebuild | Recomputed after confirmed corrections |', '|---|---:|---:|---:|'
foreach ($case in $cases) {
    $lines += '| {0} {1} | {2:F2} | {3:F2} | {4:F2} |' -f $case.ID,$case.Name,[decimal]$case.Original,[decimal]$case.Rebuild,[decimal]$case.Final
}
$lines += '', '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|'
foreach ($case in $cases) {
    $lines += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $case.ID,[decimal]$case.Low,[decimal]$case.High,[decimal]$case.NoBorrow,[decimal]$case.Peak
}
$lines += '', '| Finding | ID | Probability before to after | Value before to after |', '|---|---|---:|---:|'
foreach ($change in @(@('F1','Original','F1'), @('F2','F1','Final'))) {
    foreach ($case in $cases) {
        $old = [decimal]$case.($change[1])
        $new = [decimal]$case.($change[2])
        if ($old -eq $new) { continue }
        $lines += '| {0} | {1} | {2:F2} to {2:F2} | {3:F2} to {4:F2} |' -f $change[0],$case.ID,[decimal]$case.Probability,$old,$new
    }
}
$lines | Set-Content (Join-Path $PSScriptRoot '03-refute-audit-tables.md') -Encoding UTF8
$lines
