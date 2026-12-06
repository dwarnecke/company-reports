$ErrorActionPreference = 'Stop'
function Format-Items($row, [string[]]$columns, [string]$numberFormat='0.0') {
    $values = foreach ($col in $columns) {
        ([decimal]$row.$col).ToString($numberFormat, [cultureinfo]::InvariantCulture)
    }
    $values -join ' / '
}

$markdown = foreach ($id in 'A','B','C','D') {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    "### $id annual schedule"
    ''
    '| P | UHC / Health / Insight / Rx / eliminated | Revenue | EBIT / margin % | Interest / tax / NCI | Common net | D&A / capex / WC / other / borrow | Owner cash | PV |'
    '|---:|---|---:|---|---|---:|---|---:|---:|'
    foreach ($row in $rows) {
        $segments = Format-Items $row @('UHC','Health','Insight','Rx','Eliminations')
        $results = ('{0:0.0} / {1:0.0}' -f [decimal]$row.Operating,(100*[decimal]$row.Margin))
        $below = Format-Items $row @('Interest','Tax','Minority')
        $bridge = Format-Items $row @('DA','Capex','WC','Other','Borrow')
        '| {0} | {1} | {2:0.0} | {3} | {4} | {5:0.0} | {6} | {7:0.0} | {8:0.0} |' -f
            $row.P,$segments,[decimal]$row.Revenue,$results,$below,[decimal]$row.NetCommon,$bridge,[decimal]$row.OwnerCash,[decimal]$row.PV
    }
    ''
    '| P | Operating assets net of operating liabilities: PPE / intangibles / WC / other | Invested capital | Financing debt / common equity |'
    '|---:|---|---:|---|'
    foreach ($row in $rows) {
        $assets = Format-Items $row @('PPE','Intang','NWC','OtherCapital')
        $claims = Format-Items $row @('Debt','Common')
        '| {0} | {1} | {2:0.0} | {3} |' -f $row.P,$assets,[decimal]$row.Invested,$claims
    }
    ''
}
$markdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$markdown
