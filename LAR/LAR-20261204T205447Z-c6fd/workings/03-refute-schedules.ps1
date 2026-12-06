$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$culture=[Globalization.CultureInfo]::InvariantCulture
function Format-Fields($row,[string[]]$fields) {
    $formatted=foreach($field in $fields){ ([decimal]$row.$field).ToString('F1',$culture) }
    $formatted -join ' / '
}
$cases='A','B','C','D','F','G'
$lines=[Collections.Generic.List[string]]::new()
$lines.Add('| ID | P | Exar / PPG kt | Revenue / EBIT | Margin | Interest / Tax / NI | D&A / Capex / ΔWC | Other / Borrow | Owner / PV | PP&E / WC / Other assets / Cash | Debt / Book equity |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$caseRows=@{}
foreach($id in $cases) {
    $caseRows[$id]=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv"))
}
function Schedule-Line([string]$id,$row) {
    $margin=([decimal]$row.Margin*100).ToString('F1',$culture)+'%'
    "| $id | $($row.P) | $(Format-Fields $row @('ExarKt','PpgKt')) | $(Format-Fields $row @('Revenue','EBIT')) | $margin | $(Format-Fields $row @('Interest','Tax','NetIncome')) | $(Format-Fields $row @('DA','Capex','DeltaWC')) | $(Format-Fields $row @('OtherInvestment','Borrowing')) | $(Format-Fields $row @('Owner','Pv')) | $(Format-Fields $row @('PPandE','WC','OtherAssets','Cash')) | $(Format-Fields $row @('Debt','BookEquity')) |"
}
foreach($period in 0..1) {
    $periodRows=foreach($id in $cases) {
        [pscustomobject]@{Id=$id;Line=(Schedule-Line 'All' $caseRows[$id][$period])}
    }
    foreach($group in ($periodRows | Group-Object Line)) {
        $joinedIds=$group.Group.Id -join '/'
        $lines.Add(($group.Name -replace '^\| All \|',"| $joinedIds |"))
    }
}
foreach($id in $cases) {
    foreach($row in $caseRows[$id] | Select-Object -Skip 2) { $lines.Add((Schedule-Line $id $row)) }
}
$lines | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$lines
