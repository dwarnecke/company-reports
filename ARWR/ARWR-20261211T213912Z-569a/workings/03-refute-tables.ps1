$ErrorActionPreference = 'Stop'
$ids = @('A','B','C','R','L')
$annual = @{}
foreach ($id in $ids) { $annual[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")) }
$values = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))

'### Revised annual loan and cash-flow entries'
''
'| ID | P | Interest | Net borrowing | NWC investment | NI | Owner CF | PV of owner CF | Assets | Op. liabilities | Financing debt | Equity + NCI | Check |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $ids) {
    foreach ($p in @(1,2,3,5,6)) {
        $row = $annual[$id][$p-1]
        '| {0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | 0.00 |' -f $id,$p,[decimal]$row.Interest,[decimal]$row.NetBorrow,[decimal]$row.DeltaWC,[decimal]$row.NI,[decimal]$row.OwnerCF,[decimal]$row.PV,[decimal]$row.Assets,[decimal]$row.OpLiab,[decimal]$row.Debt,([decimal]$row.Book+[decimal]$row.NCI)
    }
}

''
'### Revised terminal and value schedule'
''
'| ID | Final debt | Terminal NOPAT | Terminal net investment | Terminal borrowing | First normalized terminal CF | Gordon value | Constant-debt adjustment | Finite tax shield | Explicit PV | Terminal PV | Excess | Unfloored equity |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $values[0..4]) {
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} |' -f $row.ID,[decimal]$row.LastDebt,[decimal]$row.NOPAT,[decimal]$row.TerminalInvest,[decimal]$row.TerminalBorrow,[decimal]$row.TerminalOwner,[decimal]$row.Gordon,[decimal]$row.DebtCorrection,[decimal]$row.Shield,[decimal]$row.ExplicitPV,[decimal]$row.TerminalPV,[decimal]$row.Excess,[decimal]$row.Equity
}

''
'### Economics checks'
foreach ($id in $ids) {
    $p5 = $annual[$id][4]
    $p10 = $annual[$id][9]
    $last = $annual[$id][-1]
    $extraSales = [decimal]$p10.Revenue - [decimal]$p5.Revenue
    $extraEbit = [decimal]$p10.EBIT - [decimal]$p5.EBIT
    $funding = 0d
    foreach ($period in 0..2) { $funding -= [decimal]$annual[$id][$period].OwnerCF }
    '{0} P5-10 incremental EBIT margin {1:P2}; first three owner deficits {2:N2}; last margin {3:P2}, WC to sales {4:P2}, Investment {5:N2}, growth {6:P2}, last COGS/RD/SGA {7:N2}/{8:N2}/{9:N2}' -f $id,($extraEbit/$extraSales),$funding,[decimal]$last.Margin,([decimal]$last.NWC/[decimal]$last.Revenue),[decimal]$last.Investment,[decimal]$last.Growth,[decimal]$last.COGS,[decimal]$last.RD,[decimal]$last.SGA
}

