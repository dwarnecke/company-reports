[CmdletBinding()]
param()

$ErrorActionPreference='Stop'
$culture=[System.Globalization.CultureInfo]::InvariantCulture
function Show-Amounts([decimal[]]$amounts) {
    return (($amounts | ForEach-Object { $_.ToString('F3',$culture) }) -join ' / ')
}

$table = @(
    '# Corrected Deere schedules'
    ''
    'USD billions, values displayed to three decimals. Segment stubs show changed P1 revenues.'
    ''
    '| ID | P | Financial Services revenue | Group revenue / EBIT / income | D&A / capex | WC / other / borrowing | Owner cash | Loan book / captive funding | Net operating assets / industrial debt / operating equity |'
    '|---|---:|---:|---|---|---|---:|---|---|'
)
foreach ($scenario in @('A','B','C')) {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-audit-$scenario.csv")
    if ($rows.Count -ne 10) { throw "$scenario must have ten forecast rows." }
    foreach ($row in $rows) {
        $table += '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $scenario,$row.Year,
            (Show-Amounts @($row.Finance)),(Show-Amounts @($row.Revenue,$row.Ebit,$row.Income)),
            (Show-Amounts @($row.TotalDA,$row.TotalCapex)),(Show-Amounts @($row.WorkingCapitalInvestment,$row.OtherInvestment,$row.NetBorrowing)),
            (Show-Amounts @($row.OwnerCash)),(Show-Amounts @($row.Portfolio,$row.CaptiveFunding)),(Show-Amounts @($row.NetOperatingAssets,$row.Debt,$row.Equity))
    }
    $first=$rows[0]
    'Case {0} first period equipment revenues {1}; Finance profit {2}; P9 group growth {3:P2}; P10 growth {4:P2} and margin {5:P2}.' -f $scenario,(Show-Amounts @($first.Ppa,$first.Sat,$first.Cf)),(Show-Amounts @($first.FinanceProfit)),[decimal]$rows[8].Growth,[decimal]$rows[9].Growth,[decimal]$rows[9].Margin
}
$table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$table
