$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Show-Number($Value, [string]$Format = 'F2') {
    if ([string]::IsNullOrEmpty($Value)) { return '-' }
    $number = [decimal]::Parse([string]$Value, $culture)
    if ($number -eq 0) { return '0' }
    return $number.ToString($Format, $culture)
}
function Show-Columns($Record, [string[]]$Fields) {
    (($Fields | ForEach-Object { Show-Number $Record.$_ }) -join ' / ')
}

$valuation = Import-Csv (Join-Path $PSScriptRoot '02-model-valuations.csv')
$sections = foreach ($key in 'A','B','C','D','F') {
    $forecast = Import-Csv (Join-Path $PSScriptRoot "02-model-$key.csv")
    "### $key"
    ''
    '| P | Dedicated / merchant / managed / partner | Avride / TripleTen | Sales | EBIT % | SBC / int. / tax | NI | D&A / capex | Change WC / other | Borrow | Owner CF | Fixed / WC / debt / equity |'
    '|---:|---|---|---:|---:|---|---:|---|---|---:|---:|---|'
    foreach ($row in $forecast) {
        $groups = @(
            $row.Period,
            (Show-Columns $row @('Dedicated','Merchant','Managed','Partner')),
            (Show-Columns $row @('Avride','TripleTen')),
            (Show-Number $row.Revenue), (Show-Number $row.Margin 'P1'),
            (Show-Columns $row @('SBC','Interest','Tax')),
            (Show-Number $row.NetIncome),
            (Show-Columns $row @('DandA','Capex')),
            (Show-Columns $row @('DeltaWC','Other')),
            (Show-Number $row.Borrow), (Show-Number $row.OwnerCF),
            (Show-Columns $row @('Fixed','Working','Debt','Equity'))
        )
        '| ' + ($groups -join ' | ') + ' |'
    }
    ''
}
$sections | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

$summary = @(
    '| ID | Revenue | EBIT | NOPAT | Interest | NI | D&A | Capex | Change WC | Other | Net investment | Net borrow | Owner CF | TV | PV TV | PV years | Raw $/share |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $valuation) {
        $fields = @('TerminalRevenue','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalNI','TerminalDA','TerminalCapex','TerminalDeltaWC','TerminalOther','TerminalNetInvestment','TerminalBorrow','TerminalOwnerCF','TerminalValue','PVTerminal','PVYears','Raw')
        '| ' + $row.ID + ' | ' + (($fields | ForEach-Object { Show-Number $row.$_ }) -join ' | ') + ' |'
    }
)
$summary | Set-Content (Join-Path $PSScriptRoot '02-model-terminal.md') -Encoding UTF8
$summary
