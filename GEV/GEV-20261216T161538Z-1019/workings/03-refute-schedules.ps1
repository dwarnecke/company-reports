$ErrorActionPreference='Stop'
$periods=Import-Csv "$PSScriptRoot/03-refute-periods.csv"
$values=Import-Csv "$PSScriptRoot/03-refute-values.csv"
$cases=@('A','B','C','D','E','F')

'Period | A | B | C | D | E | F'
for ($p=1;$p -le 10;$p++) {
    $cells=foreach ($id in $cases) {
        $row=$periods | Where-Object { $_.ID -eq $id -and [int]$_.P -eq $p }
        '{0:F2} / {1:F2} / {2:F2} / {3:F2} / {4:F2}' -f [decimal]$row.WCI,[decimal]$row.Borrow,[decimal]$row.Interest,[decimal]$row.CommonNI,[decimal]$row.OwnerCF
    }
    '| {0} | {1} |' -f $p,($cells -join ' | ')
}

foreach ($id in $cases) {
    $entry=$values | Where-Object ID -eq $id
    $end=$periods | Where-Object { $_.ID -eq $id -and $_.P -eq '10' }
    '| {0} | {1:F2} / {2:F2} / {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f $id,[decimal]$end.Assets,[decimal]$end.Debt,[decimal]$end.Equity,[decimal]$entry.P11NI,[decimal]$entry.P11NOPAT,[decimal]$entry.TerminalInvestment,[decimal]$entry.TerminalBorrow,[decimal]$entry.TerminalCF,[decimal]$entry.ExplicitPV,[decimal]$entry.TerminalPV
}

foreach ($entry in $values) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $entry.ID,[decimal]$entry.Minus100,[decimal]$entry.Plus100,[decimal]$entry.NoBorrow,[decimal]$entry.Frozen
}
$a=$periods | Where-Object ID -eq 'A'
$top=$a[0]
$cashProxy=[decimal]$top.CommonNI+[decimal]$top.DA+[decimal]$top.MinorityProfit+[decimal]$top.BlendedSBC-[decimal]$top.Capex-[decimal]$top.WCI+([decimal]$top.Cash-[decimal]6.9)
'P1 adjusted-cash diagnostic {0:F4}; EBITDA proxy {1:F4}; P1 gross advance {2:F4}; P1 working capital investment {3:F4}; P1 debt {4:F4}' -f $cashProxy,([decimal]$top.EBIT+[decimal]$top.DA),[decimal]$top.Advance,[decimal]$top.WCI,[decimal]$top.Debt
'A P10 growth {0:P2}; P10 margin {1:P2}; P5 incremental margin {2:P2}' -f [decimal]$a[9].Growth,[decimal]$a[9].Margin,(([decimal]$a[4].EBIT-[decimal]$top.EBIT)/([decimal]$a[4].Sales-[decimal]$top.Sales))
