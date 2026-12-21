[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$ids=@('A','B','C')
$invariant=[Globalization.CultureInfo]::InvariantCulture
function Num($v,[int]$places=2) { ([decimal]$v).ToString("F$places",$invariant) }
function Fields($row,[string[]]$names) { (@(foreach($n in $names) { Num $row.$n }) -join '/') }
$lines = foreach ($id in $ids) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-final-$id.csv"))
    "### $id"
    ''
    '| P | Revenue (C/P/X/O) | Total | Costs (D/R/S/G/A) | EBIT | NI | Reinvestment (D&A/Capex/WC/Other) | Net debt flow | Owner cash | PV | Balance (assets/op. liab./debt/equity) |'
    '|---:|---|---:|---|---:|---:|---|---:|---:|---:|---|'
    foreach ($row in $rows) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} |' -f $row.P,(Fields $row @('Creative','Productivity','CXO','Legacy')),(Num $row.Sales),(Fields $row @('Delivery','RD','SM','GA','SeparateAmort')),(Num $row.EBIT),(Num $row.NI),(Fields $row @('DA','Capex','WC','Other')),(Num $row.Borrowing),(Num $row.OwnerCash),(Num $row.PV),(Fields $row @('Assets','OpLiab','Debt','Equity'))
    }
    ''
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-schedules.md') -Encoding UTF8
Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-schedules.md')
foreach ($id in $ids) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-final-$id.csv"))
    [decimal]$incMargin = ([decimal]$rows[9].EBIT-[decimal]$rows[0].EBIT)/([decimal]$rows[9].Sales-[decimal]$rows[0].Sales)
    [decimal]$minCover = 100
    [decimal]$maxErr = 0
    [decimal]$maxDebt = 0
    [decimal]$minCash = 20
    foreach ($v in $rows) {
        $minCover = [math]::Min($minCover, [decimal]$v.EBIT/[decimal]$v.Interest)
        $maxErr = [math]::Max($maxErr, [math]::Abs([decimal]$v.Error))
        $maxDebt = [math]::Max($maxDebt, [decimal]$v.Debt)
        $minCash = [math]::Min($minCash, [decimal]$v.OwnerCash)
    }
    [decimal]$market= switch ($id) { 'A' {135}; 'B' {175}; 'C' {115} }
    [decimal]$share = ([decimal]$rows[9].Creative+[decimal]$rows[9].CXO)/$market
    $lowest = ($rows| Sort-Object {$_.Margin -as [decimal]} | Select-Object -First 1)
    "Case $id incremental EBIT margin $incMargin market share $share minimum coverage $minCover maximum balance error $maxErr maximum debt $maxDebt minimum OCF $minCash minimum EBIT margin $($lowest.Margin) in P$($lowest.P) and P10 Creative share $([decimal]$rows[9].Creative/[decimal]$rows[9].Sales)"
}
