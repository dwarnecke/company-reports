$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$capital = Import-Csv (Join-Path $PSScriptRoot '02-model-capital.csv')
$income = Import-Csv (Join-Path $PSScriptRoot '02-model-income.csv')
$segments = Import-Csv (Join-Path $PSScriptRoot '02-model-segments.csv')
$sizes = @{A=@(235,303); B=@(270,435); C=@(190,231); D=@(196,222); E=@(220,272); F=@(158,151); G=@(235,303)}
if ($capital.Count -ne 80 -or $capital.Count -ne $income.Count -or $income.Count -ne $segments.Count) { throw 'Missing annual rows' }
foreach ($i in 0..($capital.Count-1)) {
    $b = $capital[$i]; $p = $income[$i]; $s = $segments[$i]
    $diff = ([decimal]$b.OpCapital) - ([decimal]$b.Debt) - ([decimal]$b.Equity)
    if ([math]::Abs($diff) -gt [decimal]'.0000001') { throw "Balance sheet fails at $($b.Id) $($b.P)" }
    $calc = [decimal]$p.NI + [decimal]$b.DA - [decimal]$b.Capex - [decimal]$b.WC - [decimal]$b.Other + [decimal]$b.Borrow
    if ([math]::Abs($calc-[decimal]$b.OCF) -gt [decimal]'.0000001') { throw "FCFE fails at $($b.Id) $($b.P)" }
    if ($p.P -in @('5','10')) {
        $anchor = [decimal]$sizes[$p.Id][([int]$p.P / 5)-1]
        $gap = [decimal]$p.Revenue/$anchor - 1
        if ([math]::Abs($gap) -gt [decimal]'.25') { throw "Research sizing fails at $($p.Id) $($p.P)" }
        '{0} P{1}: {2:F2} vs. {3:F2} (gap {4:P2})' -f $p.Id,$p.P,([decimal]$p.Revenue),$anchor,$gap
    }
    $segmentSum = [decimal]$s.China + [decimal]$s.Quick + [decimal]$s.Commerce + [decimal]$s.Cloud + [decimal]$s.AI + [decimal]$s.Other
    if ([math]::Abs($segmentSum-[decimal]$p.Revenue) -gt [decimal]'.0000001') { throw "Revenue elimination fails at $($p.Id) $($p.P)" }
}
'PASS: 80 balanced annual rows and owner cash flows, consolidated segment totals and P5/P10 sizing.'
