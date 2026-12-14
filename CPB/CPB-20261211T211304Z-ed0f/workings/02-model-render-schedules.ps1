Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# Render the verified schedule results exported by 02-model-dcf.ps1.
function F([decimal]$value) { '{0:N0}' -f $value }
function Read-Amount($row,[string]$field) { [decimal]$row.$field }
function Group-Amounts($row,[string[]]$fields) {
    ($fields | ForEach-Object { F (Read-Amount $row $_) }) -join ' / '
}
$allRows=@()
$headings=@{
    A=@{ P5=10600; P10=12000 }
    B=@{ P5=11500; P10=14000 }
    C=@{ P5=8900; P10=8600 }
}

foreach ($id in @('A','B','C')) {
    $rows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-{0}-schedule.csv' -f $id))
    $allRows+=@($rows | Select-Object *,@{Name='Scenario';Expression={$id}})
    "### $id"
    ''
    '| P | M / S sales | M / S COGS | M / S other costs | Corp / program | EBIT | Margin | Interest / cash tax / minority | Common NI |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $margin='{0:P2}' -f (Read-Amount $row 'Margin')
        "| $($row.P) | $(Group-Amounts $row @('Meals','Snacks')) | $(Group-Amounts $row @('MealCOGS','SnackCOGS')) | $(Group-Amounts $row @('MealOpEx','SnackOpEx')) | $(Group-Amounts $row @('Corporate','Program')) | $(F (Read-Amount $row 'EBIT')) | $margin | $(Group-Amounts $row @('Interest','Tax','Minority')) | $(F (Read-Amount $row 'CommonNI')) |"
    }
    ''
    '| P | D&A / capex / WC investment | Routes / buyout | Net investment | Net borrowing | Owner cash | PV |'
    '|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        "| $($row.P) | $(Group-Amounts $row @('DA','Capex','WCI')) | $(Group-Amounts $row @('Routes','Redemption')) | $(Group-Amounts $row @('Investment')) | $(Group-Amounts $row @('Borrowing')) | $(Group-Amounts $row @('OwnerCF')) | $(Group-Amounts $row @('PV')) |"
    }
    ''
    $left=$rows[4]
    $right=$rows[9]
    $gap5='{0:P2}' -f ((Read-Amount $left 'Sales') / [decimal]$headings[$id].P5 - 1)
    $gap10='{0:P2}' -f ((Read-Amount $right 'Sales') / [decimal]$headings[$id].P10 - 1)
    $capRatio='{0:P2}' -f ((Read-Amount $right 'Capex') / (Read-Amount $right 'Sales'))
    $daRatio='{0:P2}' -f ((Read-Amount $right 'DA') / (Read-Amount $right 'Sales'))
    $wcRatio='{0:P2}' -f ((Read-Amount $right 'WC') / (Read-Amount $right 'Sales'))
    $grow='{0:P2}' -f (Read-Amount $right 'Growth')
    "Size gaps $gap5 and $gap10. Terminal-adjacent ratios capex $capRatio, DA $daRatio, WC $wcRatio. Last growth $grow."
    ''
}
'### Balance sheets'
''
'| ID/P | Net WC | Plant | Intangibles | Net other operating | Invested capital | Debt | Equity / minority |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $allRows) {
    "| $($row.Scenario)$($row.P) | $(Group-Amounts $row @('WC')) | $(Group-Amounts $row @('Plant')) | $(Group-Amounts $row @('Intangibles')) | $(Group-Amounts $row @('OtherOperating')) | $(Group-Amounts $row @('Capital')) | $(Group-Amounts $row @('Debt')) | $(Group-Amounts $row @('Equity','NCI')) |"
}

