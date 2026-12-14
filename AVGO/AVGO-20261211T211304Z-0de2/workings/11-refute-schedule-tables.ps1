$ErrorActionPreference = 'Stop'
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '09-refute-dcf-schedules.csv')
$outcomes = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '09-refute-dcf-valuations.csv')
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Fixed([decimal]$Value, [string]$Format) {
    $Value.ToString($Format,$culture)
}

$output = @(
    '| ID | Periods | EBIT margin (%) | Cash tax ($bn) | Common net income ($bn) | Owner cash flow ($bn) |'
    '|---|---|---|---|---|---|'
    foreach ($outcome in $outcomes | Where-Object ID -ne 'G') {
        for ($first = 1; $first -le [int]$outcome.Last; $first += 10) {
            $last = $first + 9
            $rows = $annual | Where-Object { $_.ID -eq $outcome.ID -and [int]$_.Period -ge $first -and [int]$_.Period -le $last }
            $margin = ($rows | ForEach-Object { Fixed ([decimal]$_.Margin * 100) 'F2' }) -join ', '
            $tax = ($rows | ForEach-Object { Fixed ([decimal]$_.Tax) 'F1' }) -join ', '
            $income = ($rows | ForEach-Object { Fixed ([decimal]$_.NetIncome) 'F1' }) -join ', '
            $owner = ($rows | ForEach-Object { Fixed ([decimal]$_.OwnerCF) 'F1' }) -join ', '
            "| $($outcome.ID) | $first-$last | $margin | $tax | $income | $owner |"
        }
    }
    ''
    '| ID | Terminal revenue | EBIT | Common NI | NOPAT | Net investment | Net borrowing | Owner cash flow | Terminal value | PV of explicit flows | PV of terminal |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($outcome in $outcomes | Where-Object ID -ne 'G') {
        $cells = foreach ($field in 'TerminalRevenue','TerminalEBIT','TerminalNI','NOPAT','TerminalInvestment','TerminalBorrow','TerminalCF','TV','PV','PVTV') {
            Fixed ([decimal]$outcome.$field) 'F2'
        }
        "| $($outcome.ID) | $($cells -join ' | ') |"
    }
)
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '11-refute-revised-schedules.md') -Encoding utf8
$output
