$ErrorActionPreference = 'Stop'
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$log = Import-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv')
$fmt = [cultureinfo]::InvariantCulture
function F([decimal]$x,[int]$places=2) { $x.ToString("F$places",$fmt) }
function Cell($row,[string[]]$columns) { ($columns | ForEach-Object { F $row.$_ 1 }) -join '/' }
$report = @(
    '| ID | Original | Refute | Minus 100 bp | Plus 100 bp | No new borrowing | Held ratios | Probability |',
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $values) {
        $before = '—'
        if ($row.ID -ne 'K') { $before = F $row.Original }
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $row.ID,$before,(F $row.Final),(F $row.Minus),
            (F $row.Plus),(F $row.NoBorrow),(F $row.Held),(F $row.P)
    }
    ''
    '| Period | Revenue | EBIT margin % | Interest/tax/common NI | D&A/capex/ΔWC/other/net new debt | Common owner cash | Assets/op. liabilities/debt/equity |'
    '|---|---:|---:|---|---|---:|---|'
    foreach ($row in $annual | Where-Object { $_.ID -eq 'K' -or ($_.ID -eq 'B' -and [int]$_.Period -gt 5) }) {
        '| {0}{1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $row.ID,$row.Period,(F $row.Revenue 1),
            (F ([decimal]$row.Margin*100) 1),(Cell $row @('Interest','Tax','CommonIncome')),
            (Cell $row @('DA','Capex','WorkingCapitalChange','OtherInvestment','NetDebt')),(F $row.OwnerFlow 1),
            (Cell $row @('Assets','OperatingLiability','Debt','Equity'))
    }
    ''
    '| Finding | IDs | Probability before -> after | Value before -> after |'
    '|---|---|---|---|'
    foreach ($group in $log | Group-Object Finding) {
        $p = @($group.Group | ForEach-Object {
            if ($_.BeforeProbability -ne $_.AfterProbability) { '{0} {1} -> {2}' -f $_.ID,$_.BeforeProbability,$_.AfterProbability }
        })
        $beforeValues = @($group.Group | ForEach-Object {
            if ($_.BeforeValue -eq '') { '{0} — -> {1}' -f $_.ID,(F $_.AfterValue) }
            else { '{0} {1} -> {2}' -f $_.ID,(F $_.BeforeValue),(F $_.AfterValue) }
        })
        $displayP='Same for each ID'
        if ($p.Count -gt 0) { $displayP=$p -join ', ' }
        '| {0} | {1} | {2} | {3} |' -f $group.Name,($group.Group.ID -join ', '),$displayP,($beforeValues -join ', ')
    }
)
$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$report
$jsonLines = @(
    '['
    for ($i=0; $i -lt $values.Count; $i++) {
        $item = $values[$i]
        $separator = ''
        if ($i -lt $values.Count-1) { $separator=',' }
        '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}{3}' -f (ConvertTo-Json -InputObject $item.Name -Compress),(F $item.P),(F $item.Published),$separator
    }
    ']'
)
$jsonText = $jsonLines -join "`n"
$result = ConvertFrom-Json -InputObject $jsonText
$check = [decimal]0
$prob = [decimal]0
for ($i=0; $i -lt $values.Count; $i++) {
    $item=$values[$i]
    if (($result[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $result[$i].name -ne $item.Name -or [decimal]$result[$i].probability -ne [decimal]$item.P -or
        [decimal]$result[$i].fair_value -ne [decimal]$item.Published) { throw 'JSON or value mismatch.' }
    $prob += [decimal]$result[$i].probability
    $check += [decimal]$result[$i].probability*[decimal]$result[$i].fair_value
}
if ([Math]::Abs($prob-1) -gt [decimal]0.000000001) { throw 'JSON probabilities do not sum to one.' }
"From printed cents $check"
$jsonText
