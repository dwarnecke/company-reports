$ErrorActionPreference='Stop'
$ids=@('A','B','C','D','F')
$fields=@('Sales','EBIT','Interest','CashTax','NetIncome','Capex','DA','WCInvestment','OtherInvestment','NetBorrowing','OwnerCash','Debt')
$after=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$before=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$consensus=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$published=@{A=14.67; B=26.00; C=0.00; D=4.34; E=0.00; F=13.87}

function Fmt([double]$value,[string]$pattern='0.0'){$value.ToString($pattern,[cultureinfo]::InvariantCulture)}
$markdown=foreach($id in $ids){
    "### $id"
    ''
    '| P | Revenue | EBIT | Interest | Cash tax | Net income | Capex | D&A | Change in WC | Other investment | Net debt raised | Owner cash | Ending debt |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($row in ($after | Where-Object {$_.ID -eq $id})){
        $formatted=foreach($field in $fields){Fmt ([double]$row.$field)}
        '| '+$row.P+' | '+($formatted -join ' | ')+' |'
    }
    ''
}
$markdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual-schedules.md') -Encoding UTF8

$changedFields=foreach($new in $after){
    if([int]$new.P -le 1){continue}
    $old=$before | Where-Object {$_.ID -eq $new.ID -and $_.P -eq $new.P}
    foreach($field in $new.PSObject.Properties.Name){
        if($field -in @('ID','P')){continue}
        $delta=[double]$new.$field-[double]$old.$field
        if([math]::Abs($delta) -gt .00001){
            [pscustomobject]@{ID=$new.ID;Period=$new.P;Field=$field;Before=[double]$old.$field;After=[double]$new.$field;Delta=$delta}
        }
    }
}
$expectedLaterFields=@('Credit','CashTax','NetIncome','OwnerCash','PresentValue')
if($changedFields | Where-Object {$_.Field -notin $expectedLaterFields}){throw 'Unexpected later change outside the tax-credit roll-forward.'}
$changedFields | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-later-changes.csv') -NoTypeInformation -Encoding UTF8

$otherTables=@(
    '### Consensus'
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
)
foreach($row in $consensus){
    $otherTables+='| '+$row.Period+' | '+$row.Series+' | '+(Fmt $row.Revenue '0.00')+' | '+(Fmt $row.NetIncome '0.00')+' | '+(Fmt $row.EPS '0.00')+' |'
}
$otherTables+='','### Sensitivities','','| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|'
foreach($row in $values){
    $otherTables+='| '+$row.ID+' | '+(Fmt $row.LowRate '0.00')+' | '+(Fmt $row.HighRate '0.00')+' | '+(Fmt $row.NoBorrow '0.00')+' | '+(Fmt $row.Peak '0.00')+' |'
}
$otherTables+='','### Change log','','| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|'
foreach($row in $values){
    $prior=Fmt $published[$row.ID] '0.00'
    $current=Fmt $row.Base '0.00'
    if($prior -eq $current){continue}
    $probability=Fmt $row.Weight '0.00'
    $otherTables+='| F1 | '+$row.ID+' | '+$probability+' -> '+$probability+' | '+$prior+' -> '+$current+' |'
}
$otherTables+='','### Outcome table','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|'
$full=0.0
$displayed=[decimal]0
$priorDisplayed=[decimal]0
foreach($row in $values){
    $p=Fmt $row.Weight '0.00'
    $v=Fmt $row.Base '0.00'
    $full+=[double]$row.Weighted
    $displayed+=[decimal]$p*[decimal]$v
    $priorDisplayed+=[decimal]$p*[decimal]$published[$row.ID]
    $otherTables+='| '+$row.ID+' | '+$row.Name+' | '+$p+' | '+$v+' |'
}
$file=Join-Path $PSScriptRoot '03-refute-result-tables.md'
$otherTables | Set-Content -LiteralPath $file -Encoding UTF8
$otherTables
[pscustomobject]@{LaterChanges=$changedFields; Rows=$after.Count; AsPrinted=$displayed; Full=$full; F1PrintEffect=$displayed-$priorDisplayed} | ConvertTo-Json -Compress -Depth 4
