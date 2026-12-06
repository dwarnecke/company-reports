$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$bridge = Import-Csv (Join-Path $PSScriptRoot '02-model-period-one.csv')
function Format-Row($row, [string[]]$fields) {
    $cells = foreach ($field in $fields) {
        $pattern = '0.0'
        if ($field -in @('Margin','EndGrowth','ENDGM','Reinvested')) { $pattern='0.0%' }
        if ($field -in @('Value','Minus100','Plus100','NoBorrow','Freeze')) { $pattern='0.00' }
        ([decimal]$row.$field).ToString($pattern,[cultureinfo]::InvariantCulture)
    }
    $cells -join ' | '
}
$combined = @('Revenue','Margin','NetIncome','DA','Capex','WCInvestment','OtherInvestment','Borrowing','OwnerCF','NetAssets','BookDebt','BookEquity')
$balance = @('PPE','Intangibles','CapacityAssets','WC','OperatingCash','OtherNetOperating','NetAssets','BookDebt','BookEquity')
$mix = @('PhoneUnits','PhoneASP','PhoneRevenue','MacRevenue','iPadRevenue','WearHomeRevenue','Services','Americas','Europe','GreaterChina','Japan','RestAPAC')
$term = @('TermRevenue','TermEBIT','TermInterest','TermNOPAT','TermNet','TermInvestment','TermBorrow','TermFlow','Terminal','PVForecast','PVTerminal','Value')
$markdown = @(
    '## Period 1 bridge'
    '| Quarter | Days | Quarter sales | Included sales | Included gross profit |'
    '|---|---|---:|---:|---:|'
    foreach($line in $bridge) {
        "| $($line.Leg) | $($line.Days)/$($line.FullDays) | $(Format-Row $line @('QuarterRevenue','IncludedRevenue','IncludedGrossProfit')) |"
    }
    foreach($scenario in $values) {
        ''
        "### $($scenario.ID) — $($scenario.Name)"
        ''
        '| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach($line in ($rows | Where-Object ID -EQ $scenario.ID)) { "| $($line.Period) | $(Format-Row $line $combined) |" }
    }
    ''
    '## Product and geographic sales'
    '| ID | P | iPhone m | iPhone ASP | iPhone | Mac | iPad | Wear/Home | Services | Americas | Europe | China | Japan | Rest APAC |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($line in ($rows | Where-Object { $_.Period -in @(5,10) -or ($_.Period -eq 1 -and $_.ID -eq 'A') })) {
        "| $($line.ID) | $($line.Period) | $(Format-Row $line $mix) |"
    }
    ''
    '## Detailed operating balance sheet'
    '| ID | P | PP&E | Intangibles | Capacity | Core WC | Op cash | Other net operating | Net assets | Debt | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($line in ($rows | Where-Object { $_.Period -in @(5,10) -or ($_.Period -eq 1 -and $_.ID -eq 'A') })) {
        "| $($line.ID) | $($line.Period) | $(Format-Row $line $balance) |"
    }
    ''
    '## Terminal and valuation'
    '| ID | Sales | EBIT | Interest | NOPAT | NI | Net inv. | Borrow | Owner CF | TV | PV years 1–10 | PV TV | $/share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($scenario in $values) { "| $($scenario.ID) | $(Format-Row $scenario $term) |" }
)
Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $markdown -Encoding utf8
$markdown
