$ErrorActionPreference = 'Stop'
$r = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.csv')
$old = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-original-rebuild.csv')
$results = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$byPeriod = @{}
foreach ($row in $r) { $byPeriod["$($row.ID)$($row.Period)"] = $row }
function Cell($row,$fields) {
    (@(foreach ($field in $fields) { ([decimal]$row.$field).ToString('0.00') }) -join ' / ')
}
function Compose($fields,$years,$cases) {
    '| P | ' + ($cases -join ' | ') + ' |'
    '|---:|' + (('---:'*0) + (('---:' + '|' ) * $cases.Count))
    foreach ($p in $years) {
        $cells = foreach ($id in $cases) { Cell $byPeriod["$id$p"] $fields }
        '| ' + $p + ' | ' + ($cells -join ' | ') + ' |'
    }
}
$views = @(
    '## Annual operating and cash flow schedule'; ''
    'Each cell gives revenue / EBIT / net income / owner cash flow in USD billions.'; ''
    Compose @('Revenue','EBIT','NI','Owner') (1..10) @('A','B','C','D','E','G')
    ''
    Compose @('Revenue','EBIT','NI','Owner') (11..20) @('A','B')
    ''
    '## Capital bridge and balance sheet at selected periods'; ''
    '| ID | P | Capex | D&A | Working-capital investment | Other reinvestment | Net borrowing | Assets | Operating liabilities | Debt | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($case in ($results | Where-Object ID -ne 'F')) {
        foreach ($p in @(1,2,[int]$case.Years)) {
            $row = $byPeriod["$($case.ID)$p"]
            '| ' + $case.ID + ' | ' + $p + ' | ' + ((Cell $row @('Capex','DA','ChangeWC','Other','NetBorrow','Assets','Liab','Debt','Equity')).Replace(' / ',' | ')) + ' |'
        }
    }
)
$views | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$views
$p1 = $byPeriod['B1']
$p2 = $byPeriod['B2']
$previous = $old | Where-Object {$_.ID -eq 'B' -and $_.Period -eq 1}
$initialMarginalEBIT = ([decimal]$p1.EBIT-[decimal]$previous.EBIT)/([decimal]$p1.Revenue-[decimal]$previous.Revenue)
"Starting added dollar earns $initialMarginalEBIT EBIT."
$p1 | Select-Object DC,CPU,GPU,Systems,Client,Gaming,Embedded,CashCOGS,Research,SalesAdmin,SBC,DA,Margin,AR,Inv,AP,NWC | Format-List
foreach ($id in @('A','B','C','D','E','G')) {
    $case = $results | Where-Object ID -eq $id
    $first = $byPeriod["${id}5"]
    $last = $byPeriod["$id$($case.Years)"]
    $pre = $byPeriod["$id$($case.Pre)"]
    "Case $id last margin $(([decimal]$last.Margin).ToString('P2')), pre $(([decimal]$pre.Margin).ToString('P2')), incremental EBIT P5–end $((([decimal]$last.EBIT-[decimal]$first.EBIT)/([decimal]$last.Revenue-[decimal]$first.Revenue)).ToString('P2'))"
}

