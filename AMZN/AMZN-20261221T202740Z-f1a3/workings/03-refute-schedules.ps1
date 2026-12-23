$ErrorActionPreference='Stop'
$previous=Import-Csv (Join-Path $PSScriptRoot '03-refute-annual-Prior.csv')
$final=Import-Csv (Join-Path $PSScriptRoot '03-refute-annual-Final.csv')
$terminal=Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal-Final.csv')
$locale=[Globalization.CultureInfo]::GetCultureInfo('en-US')
function N($n){([double]$n).ToString('N2',$locale)}
function S($row,$attributes){
    (($attributes|ForEach-Object{ N $row.$_ }) -join ' / ')
}
$t=@('## A–I corrected opening periods','','| ID | P1 revenue / EBIT / net income to common | P1 net investment / debt draw / owner CF | P2 revenue / EBIT / owner CF |','|---|---:|---:|---:|')
foreach($id in 'A','B','C','D','E','F','G','H','I'){
    $rows=@($final|Where-Object ID -eq $id)
    $one=$rows[0]
    $two=$rows[1]
    $old=$previous|Where-Object {$_.ID -eq $id -and $_.T -eq '1'}
    if([double]$one.Revenue -le [double]$old.Revenue){throw 'The guidance bridge did not update.'}
    $t+="| $id | $(S $one @('Revenue','EBIT','CommonNI')) | $(S $one @('NetInvestment','Borrowing','OwnerCF')) | $(S $two @('Revenue','EBIT','OwnerCF')) |"
}
$t+=@('','## K operating forecast','','| P | NA / International / AWS | EBIT / interest / cash tax / NI | Capex / D&A / WC / other | Net investment / borrow / owner CF | IC / debt / operating equity |','|---|---:|---:|---:|---:|---:|')
foreach($row in ($final|Where-Object ID -eq K)){
    $t+="| $($row.T) | $(S $row @('NA','Intl','AWS')) | $(S $row @('EBIT','Interest','CashTax','NormalizedNI')) | $(S $row @('Capex','DA','WCUse','OtherReinvest')) | $(S $row @('NetInvestment','Borrowing','OwnerCF')) | $(S $row @('IC','Debt','OpEquity')) |"
}
$t+=@('','## Revised equity bridges','','| ID | PV of explicit owner CF | PV terminal | Excess assets | Value per share |','|---|---:|---:|---:|---:|')
foreach($r in $terminal){$t+="| $($r.ID) | $(N $r.PVPeriods) | $(N $r.PVTerminal) | $(N $r.Excess) | $(N $r.Value) |"}
$t|Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding utf8
$t
