$ErrorActionPreference = 'Stop'
$values = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$annual = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$terminal = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv'))
$consensus = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv'))
$shares = [decimal]107.942576
$json = @'
[
  {"name": "Global Premium", "probability": 0.35, "fair_value": 171.88},
  {"name": "Core Franchise", "probability": 0.40, "fair_value": 110.05},
  {"name": "Premium Erosion", "probability": 0.20, "fair_value": 61.54},
  {"name": "China Exclusion", "probability": 0.04, "fair_value": 86.98},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$decoded = $json | ConvertFrom-Json
if ($values.Count -ne 5 -or $decoded.Count -ne 5 -or $annual.Count -ne 40 -or $terminal.Count -ne 4) { throw 'Record count mismatch' }
[decimal]$p = 0
[decimal]$weighted = 0
for ($j=0; $j -lt $values.Count; $j++) {
    $v = $values[$j]
    $row = $decoded[$j]
    if ($row.Name -cne $v.Name -or [decimal]$row.probability -ne [decimal]$v.Probability -or [decimal]$row.fair_value -ne [decimal]$v.Value -or (@($row.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value') { throw "JSON mismatch for $($v.ID)" }
    $p += [decimal]$v.Probability
    $weighted += [decimal]$v.Probability*[decimal]$v.Value
}
if ([math]::Abs($p-1) -gt [decimal]0.000000001 -or [decimal]::Round($weighted,2) -ne [decimal]119.97) { throw 'Final arithmetic failed' }
$tables = @(
    '| ID | Normalized NI | Book NI | D&A | Capex | WC investment | Other reinvestment | Exit cash | Owner CF | PV of owner CF |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in ($annual | Where-Object Period -EQ 1)) {
        '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} |' -f $row.ID,[decimal]$row.IncomeNorm,[decimal]$row.IncomeCommon,[decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WC,[decimal]$row.OtherSpend,[decimal]$row.ExitCash,[decimal]$row.Owner,[decimal]$row.PV
    }
    ''
    '| ID | Explicit cash PV | Terminal PV | Excess assets | Total equity PV | USD/share |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($row in $terminal) {
        $equity = [decimal]$row.ExplicitPV+[decimal]$row.TerminalPV+[decimal]$row.Excess
        if ([decimal]::Round($equity/$shares,2) -ne [decimal]::Round([decimal]$row.Value,2)) { throw "Equity bridge: $($row.ID)" }
        '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N2} |' -f $row.ID,[decimal]$row.ExplicitPV,[decimal]$row.TerminalPV,[decimal]$row.Excess,$equity,[decimal]$row.Value
    }
    ''
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($row in $values) {
        '| {0} | {1} | {2:F2} | {3:N2} |' -f $row.ID,$row.Name,[decimal]$row.Probability,[decimal]$row.Value
    }
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $values) {
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $row.ID,[decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.Held
    }
    ''
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---:|---:|'
    foreach ($row in $values) {
        if ($row.F1 -ne $row.Before) {
            '| F1 | {0} | {1:F2} -> {1:F2} | {2:N2} -> {3:N2} |' -f $row.ID,[decimal]$row.Probability,[decimal]$row.Before,[decimal]$row.F1
        }
    }
    foreach ($row in $values) {
        if ($row.F2 -ne $row.F1) {
            '| F2 | {0} | {1:F2} -> {1:F2} | {2:N2} -> {3:N2} |' -f $row.ID,[decimal]$row.Probability,[decimal]$row.F1,[decimal]$row.F2
        }
    }
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($row in $consensus) {
        '| P{0} | Consensus | {1:N2} | {2:N2} | {3:N2} |' -f $row.Period,[decimal]$row.ConsRevenue,[decimal]$row.ConsNetIncome,[decimal]$row.ConsEPS
        '| P{0} | Weighted model given going concern | {1:N2} | {2:N2} | {3:N2} |' -f $row.Period,[decimal]$row.CondWeightedRevenue,[decimal]$row.CondWeightedNetIncome,[decimal]$row.CondWeightedEps
        '| P{0} | B, Core Franchise | {1:N2} | {2:N2} | {3:N2} |' -f $row.Period,[decimal]$row.CoreRevenue,[decimal]$row.CoreNetIncome,[decimal]$row.CoreEPS
    }
)
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$tables
'Validated {0} outcomes and the JSON. Probabilities {1:F2}. Exact printed-table weighted value {2}, rounded {3:N2}.' -f $values.Count,$p,$weighted,$weighted
foreach ($v in $values[0..3]) {
    $path = @($annual | Where-Object ID -EQ $v.ID)
    $min = @($path | Sort-Object { [decimal]$_.Owner })[0]
    $last = $path[-1]
    $end = $terminal | Where-Object ID -EQ $v.ID
    '{0}: min owner cash {1:N3}; P10 capex {2:P2}, terminal capex {3:P2}, P10 regional sales {4:N1} / {5:N1} / {6:N1}' -f $v.ID,[decimal]$min.Owner,([decimal]$last.Capex/[decimal]$last.Sales),([decimal]$end.TerminalCapex/[decimal]$end.TerminalRevenue),[decimal]$last.Americas,[decimal]$last.China,[decimal]$last.ROW
}
