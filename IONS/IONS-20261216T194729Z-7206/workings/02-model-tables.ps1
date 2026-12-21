$ErrorActionPreference = 'Stop'
$rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules-final.csv'))
$values = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values-final.csv'))
$sensitivities = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities-final.csv'))
$tests = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-final.csv'))

function Show-Tuple($values) {
    ($values | ForEach-Object { '{0:F0}' -f [decimal]$_ }) -join '/'
}

$summary = @(
    '# IONS final model schedules and tables'
    ''
    'USD millions. Tuple order is given in the column headings. Assets, liabilities and equity are the cash-stripped pro forma operating balance sheet.'
    ''
    '## Value and terminal bridge'
    ''
    '| ID | P1-P10 PV | TV PV | Finite tax PV | Finite royalty and lease PV | T NOPAT | T NI | T investment | T new debt | T FCFE | T value | Per share | Unfloored |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($value in $values) {
        if ($value.Id -eq 'I') { continue }
        '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F1} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F2} | {12:F2} |' -f $value.Id,[decimal]$value.ExplicitPv,[decimal]$value.TerminalPv,[decimal]$value.TaxTailPv,([decimal]$value.TailPv+[decimal]$value.LeaseTailPv),[decimal]$value.TerminalNopat,[decimal]$value.TerminalNi,[decimal]$value.TerminalInvestment,[decimal]$value.TerminalBorrowing,[decimal]$value.TerminalOwner,[decimal]$value.TerminalValue,[decimal]$value.Value,[decimal]$value.Raw
    }
    ''
    '## Operating and owner cash-flow schedules'
    foreach ($value in $values) {
        if ($value.Id -eq 'I') { continue }
        ''
        '### {0}. {1}' -f $value.Id,$value.Name
        ''
        '| P | Sales | COGS/R&D/SG&A/SBC | EBIT (%) | Interest/tax/NI | D&A/capex/change in WC/licenses/net borrowing | FCFE/PV | Assets/liabilities/equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in ($rows | Where-Object Id -eq $value.Id)) {
            [decimal]$liab = [decimal]$row.OperatingLiabilities + [decimal]$row.Debt + [decimal]$row.AssignedBalance + [decimal]$row.LeaseFinanceBalance
            '| {0} | {1:F0} | {2} | {3:F0} ({4:P1}) | {5} | {6} | {7} | {8} |' -f $row.Period,[decimal]$row.Revenue,(Show-Tuple @($row.Cogs,$row.Research,$row.Selling,$row.Sbc)),[decimal]$row.Ebit,[decimal]$row.Margin,(Show-Tuple @($row.Interest,$row.Tax,$row.NetIncome)),(Show-Tuple @($row.Da,$row.Capex,$row.DeltaNwc,$row.Licenses,$row.NetBorrowing)),(Show-Tuple @($row.Owner,$row.Pv)),(Show-Tuple @($row.Assets,$liab,$row.Equity))
        }
    }
    ''
    '## Revenue schedules by franchise'
    ''
    '| P | TRYNGOLZA broad/restricted | DAWNZERA | ZANVASTRO/other owned neuro | SPINRAZA ordinary/early | WAINUA/HIBSAGO/QALSODY | Other royalties/legacy/collaborations | Commercial diranersen |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    for ($i = 1; $i -le 10; $i++) {
        $a = $rows | Where-Object { $_.Id -eq 'A' -and [int]$_.Period -eq $i }
        $b = $rows | Where-Object { $_.Id -eq 'B' -and [int]$_.Period -eq $i }
        $c = $rows | Where-Object { $_.Id -eq 'C' -and [int]$_.Period -eq $i }
        $e = $rows | Where-Object { $_.Id -eq 'E' -and [int]$_.Period -eq $i }
        '| {0} | {1} | {2:F0} | {3} | {4} | {5} | {6} | {7:F0} |' -f $i,(Show-Tuple @($a.Lipid,$b.Lipid)),[decimal]$a.Hae,(Show-Tuple @($a.Zan,$a.Rare)),(Show-Tuple @($a.Spin,$e.Spin)),(Show-Tuple @($a.Wainua,$a.Hibsago,$a.Qalsody)),(Show-Tuple @($a.Partner,$a.Legacy,$a.Collab)),[decimal]$c.Diranersen
    }
    ''
    '## Convergence and size checks'
    ''
    '| ID | P5 sales | P10 sales | P10 sales growth | P10 margin | P5 gap | P10 gap | P10 net investment | P10 debt |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($value in $values) {
        if ($value.Id -eq 'I') { continue }
        $fifth = $rows | Where-Object { $_.Id -eq $value.Id -and [int]$_.Period -eq 5 }
        $last = $rows | Where-Object { $_.Id -eq $value.Id -and [int]$_.Period -eq 10 }
        '| {0} | {1:F1} | {2:F1} | {3:P2} | {4:P2} | {5:P1} | {6:P1} | {7:F1} | {8:F1} |' -f $value.Id,[decimal]$fifth.Revenue,[decimal]$last.Revenue,[decimal]$last.Growth,[decimal]$last.Margin,[decimal]$value.P5Gap,[decimal]$value.P10Gap,[decimal]$last.NetInvestment,[decimal]$last.Debt
    }
    ''
    '## All sensitivity tests'
    ''
    '| ID | r minus 100 bp | r plus 100 bp | No new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($item in $sensitivities) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $item.Id,[decimal]$item.Minus100,[decimal]$item.Plus100,[decimal]$item.NoBorrow,[decimal]$item.Prefade
    }
    ''
    '## Evidence endpoints'
    ''
    '| Assumption | Base | Low | High | Weighted value at low | Weighted value at high |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($item in $tests) {
        '| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} |' -f $item.Assumption,$item.Base,$item.Low,$item.High,[decimal]$item.ValueAtLow,[decimal]$item.ValueAtHigh
    }
    ''
    '## Outcome table'
    ''
    '| ID | Name | Probability | Per share | Unfloored |'
    '|---|---|---:|---:|---:|'
    foreach ($value in $values) {
        '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $value.Id,$value.Name,[decimal]$value.Probability,[decimal]$value.Value,[decimal]$value.Raw
    }
)
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding UTF8
$summary
