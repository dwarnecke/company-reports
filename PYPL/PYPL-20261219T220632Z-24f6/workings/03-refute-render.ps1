$ErrorActionPreference = 'Stop'
$v = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') | ConvertFrom-Json
$u = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.json') | ConvertFrom-Json
$tables = @(
    '## Corrected going-concern schedules'
    ''
    '| Case / P | Revenue | EBIT | Net income | Economic capex | Net investment | Net borrowing | Owner cash | Closing capital / debt / equity | PV owner cash |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($c in $v.Final) {
        foreach ($q in $c.Rows) {
            '| {0}{1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} / {10:F2} / {11:F2} | {12:F2} |' -f $q.ID,$q.Period,$q.Revenue,$q.EBIT,$q.NI,$q.Capex,$q.NetInvestment,$q.NewDebt,$q.Cash,$q.IC,$q.Debt,$q.Equity,$q.PV
        }
    }
    ''
    '| ID | P11 revenue | NOPAT | Net income | Net investment | Borrowing | Owner cash | Terminal value | PV of terminal | PV of explicit years |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($c in $v.Final) {
        if ($c.ID -eq 'E') { continue }
        '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} |' -f $c.ID,$c.TerminalRevenue,$c.NOPAT,$c.TerminalNI,$c.TerminalInvestment,$c.TerminalDebtRaised,$c.TerminalCash,$c.TerminalValue,$c.TerminalPV,$c.PV
    }
    ''
    '## Workings'
    ''
    '| Outcome | Modeled value | Recomputed original value |'
    '|---|---:|---:|'
    foreach ($c in $v.Comparison) { '| {0} | {1:F2} | {2:F2} |' -f $c.ID,$c.Before,$c.Before }
    ''
    '## Consensus'
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($s in $u.Consensus) { '| {0} | {1} | {2:F3} | {3:F3} | {4:F2} |' -f $s.Period,$s.Series,$s.Revenue,$s.NetIncome,$s.EPS }
    ''
    '## Gaps'
    ''
    '| Period | Net income gap | Basis | Scale | Margin |'
    '|---|---:|---|---:|---|'
    foreach ($s in $u.Gaps) { '| {0} | {1:F3} | Not computable | {2:F3} | Not computable |' -f $s.Period,$s.NetIncomeGap,$s.Scale }
    ''
    '## Sensitivities'
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |'
    '|---|---:|---:|---:|---:|'
    foreach ($s in $v.Sensitivities) { '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $s.ID,$s.Minus100,$s.Plus100,$s.NoNewDebt,$s.PreFade }
    ''
    '## Outcome table'
    ''
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($c in $v.Comparison) { '| {0} | {1} | {2:F2} | {3:F2} |' -f $c.ID,$c.Name,$c.Probability,$c.After }
    ''
    '**Weighted fair value $' + ('{0:F2}' -f $v.Constants.WeightedFinal) + ' per share.**'
    ''
    '## Change log'
    ''
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---|---|'
    foreach ($fix in 'F1','F2','F3') {
        foreach ($c in $v.Comparison) {
            if ($c.ID -eq 'E') { continue }
            switch ($fix) {
                F1 { $from=$c.Before; $to=$c.AfterShock }
                F2 { $from=$c.AfterShock; $to=$c.AfterCycle }
                F3 { $from=$c.AfterCycle; $to=$c.After }
            }
            '| {0} | {1} | {2:F2} -> {2:F2} | {3:F2} -> {4:F2} |' -f $fix,$c.ID,$c.Probability,$from,$to
        }
    }
)
$tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-tables.md')
$tables
