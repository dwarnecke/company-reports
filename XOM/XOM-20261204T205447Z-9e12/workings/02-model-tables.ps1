param([string]$Version = 'revised')
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$rows = Import-Csv (Join-Path $here "02-model-$Version-schedules.csv")
function Format-Number($x) { ([decimal]$x).ToString('0.00',[cultureinfo]::InvariantCulture) }
function Format-Cells($row,$fields) {
    $numbers = foreach ($field in $fields) { Format-Number $row.$field }
    return ($numbers -join ' | ')
}
$cashFields = 'Revenue','EBIT','Affiliate','Interest','Tax','MinorityProfit','NetIncome','DDA','Capex','WCInvestment','Other','Borrowing','OwnerCF','PVCF'
$segmentFields = @('Up','Fuel','Chem','Spec','Corp')
$balanceFields = 'Cash','AR','Inv','OtherCurrent','AP','NWC','PPE','OtherNetOpAssets','InvestedCapital','Debt','Equity','NCI'
$md = foreach ($group in ($rows | Group-Object ID)) {
    "### $($group.Name)"
    ''
    '| Period | Sales | EBIT | Affiliates | Interest | Tax | NCI profit | Common NI | DD&A | PP&E capex | WC use | Other use | Borrowing | Owner CF | PV CF |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $group.Group) { "| $($r.P) | $(Format-Cells $r $cashFields) |" }
    ''
    '| Period | Upstream sales/EBIT | Energy sales/EBIT | Chemical sales/EBIT | Specialty sales/EBIT | Corporate sales/EBIT |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($r in $group.Group) {
        $fields = foreach ($s in $segmentFields) {
            "$(Format-Number $r.($s+'Rev')) / $(Format-Number $r.($s+'EBIT'))"
        }
        "| $($r.P) | $($fields -join ' | ') |"
    }
    ''
    '| Period | Cash | AR | Inventories | Other current | AP | Net WC | PP&E | Other net op. assets | Capital | Debt | Common book equity | NCI |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $group.Group) { "| $($r.P) | $(Format-Cells $r $balanceFields) |" }
    ''
}
$md | Set-Content -Encoding utf8 (Join-Path $here "02-model-$Version-tables.md")
$md
