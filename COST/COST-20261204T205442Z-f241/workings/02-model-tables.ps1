$ErrorActionPreference = 'Stop'
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$balances = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-balance.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')

function Format-Number($value, [string]$format = '0.00') {
    return ([decimal]$value).ToString($format,[Globalization.CultureInfo]::InvariantCulture)
}

$lines = foreach ($id in @('A','B','C')) {
    "### $id"
    ''
    '| P | US / Canada / Other Intl | Revenue | Fees | EBIT | Margin | NI | D&A | Capex | WC inv. | Other inv. | Borrow | Owner CF | PV |'
    '|--:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $annual.Where({ $_.ID -eq $id })) {
        $geography = ($segments.Where({ $_.ID -eq $id -and $_.Period -eq $r.Period }) |
            ForEach-Object { Format-Number $_.Revenue '0.0' }) -join ' / '
        $results = @($r.Revenue,$r.Fees,$r.EBIT,(Format-Number $r.Margin '0.00%'),$r.NI,$r.DA,
            $r.Capex,$r.WorkingInvestment,$r.OtherInvestment,$r.Borrow,$r.Owner,$r.PV)
        $cells = foreach ($entry in $results) {
            if ($entry.ToString().EndsWith('%')) { $entry } else { Format-Number $entry }
        }
        '| ' + $r.Period + ' | ' + $geography + ' | ' + ($cells -join ' | ') + ' |'
    }
    ''
    '| P | Operating current assets | Operating current liabilities | PP&E | Other net operating capital | Debt | Model equity |'
    '|--:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $balances.Where({ $_.ID -eq $id })) {
        $ca = [decimal]$r.Cash+[decimal]$r.Card+[decimal]$r.AR+[decimal]$r.Inventory+[decimal]$r.OtherCA
        $cl = [decimal]$r.AP+[decimal]$r.Payroll+[decimal]$r.Rewards+[decimal]$r.Deferred+[decimal]$r.OtherCL
        $cells = @($ca,$cl,$r.PPE,$r.OtherNetCapital,$r.Debt,$r.Equity) | ForEach-Object { Format-Number $_ }
        '| ' + $r.Period + ' | ' + ($cells -join ' | ') + ' |'
    }
    ''
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$lines
$terminal | Format-List
