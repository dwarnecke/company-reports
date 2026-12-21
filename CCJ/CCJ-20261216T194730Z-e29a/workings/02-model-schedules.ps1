param([switch]$WriteFiles)
$ErrorActionPreference='Stop'
$annual=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$before=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values-before.csv')
$range=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-range-screen.csv')
$research=@{
 A=@(2976,3368); B=@(2140,2190); C=@(3922,4824); D=@(2976,3368); E=@(2664,2712); F=@(2976,3368)
 G=@(2976,3368); I=@(2976,3368); J=@(2976,3688); K=@(2766,3208); L=@(2898,3286)
}
$inflate=[decimal]1
function F([decimal]$x,[int]$precision=0) { $x.ToString("F$precision",[cultureinfo]::InvariantCulture) }
function Get-Group($headers,$project) {
    '| ID | '+($headers -join ' | ')+' |'
    '|---|'+(':---:|'*$headers.Count)
    foreach($key in $values.ID) {
        $seq=@($annual | Where-Object ID -eq $key)
        if($seq.Count -eq 0) { continue }
        '| '+ $key + ' | ' + (($seq | ForEach-Object -Process $project) -join ' | ')+ ' |'
    }
}
function Show-($block,$name) {
    if ($WriteFiles) { $block | Set-Content -LiteralPath (Join-Path $PSScriptRoot ('02-model-'+$name+'.md')) -Encoding utf8 }
    $block
}
$heads=1..10 | ForEach-Object { 'P'+$_ }
Show- @(Get-Group $heads { (F $_.ParentRevenue)+'/'+(F $_.WRevenue)+' · '+(F $_.PEBIT)+'/'+(F $_.WEBIT)+' · '+(F $_.NI) }) 'earnings'
Show- @(Get-Group $heads { (F $_.DA)+'/'+(F $_.Capex)+'/'+(F $_.DeltaWC)+'/'+(F $_.OtherInvestment)+' · '+(F $_.Borrow)+'/'+(F $_.OCF) }) 'owner-cash'
Show- @(Get-Group $heads { (F $_.NOA)+'/'+(F $_.Debt)+'/'+(F $_.Equity) }) 'balance'
Show- @(Get-Group $heads { (F $_.Volume 1)+'×'+(F $_.ASP 1)+'/'+(F $_.Fuel)+'/'+(F $_.OtherSales)+'/'+(F $_.WCore)+'/'+(F $_.WBuild) }) 'segment-sales'
Show- @(Get-Group $heads { (F ([decimal]$_.ParentInterest+[decimal]$_.WestInterest))+'/'+(F ([decimal]$_.ParentTax+[decimal]$_.WestTax))+'/'+(F ([decimal]$_.Inkai+[decimal]$_.GLEIncome)) }) 'earnings-bridge'
Show- @(
    '| ID | Earlier | Value | Unfloored | −100bp | +100bp | No borrow | Frozen ratios | PV flows | PV terminal | Gov. PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($v in $values) {
        $old=($before | Where-Object ID -eq $v.ID).Value
        '| '+$v.ID+' | '+((@($old,$v.Value,$v.Unfloored,$v.Minus100,$v.Plus100,$v.NoBorrow,$v.PreFade,$v.PVFlows,$v.PVTerminal,$v.Government)|ForEach-Object{F $_ 2}) -join ' | ')+' |'
    }
) 'valuation-tables'
Show- @(
    '| ID | P5 real | P10 real | P5 gap | P10 gap | Growth P10 | P10 EBIT margin parent | P10 EBIT margin WEC | NI | NOPAT | Investment | Borrow | Terminal owner cash |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $inflate5=[decimal]1
    $inflate10=[decimal]1
    for ($i=1;$i -lt 10;$i++) {
        $inflate10 *= [decimal]1.02
        if ($i -lt 5) { $inflate5 *= [decimal]1.02 }
    }
    foreach($v in $values) {
        if($v.ID -eq 'H') { continue }
        $seq=@($annual | Where-Object ID -eq $v.ID)
        $a=$seq[4]; $b=$seq[9]; $p=$seq[8]
        $real5=[decimal]$a.ParentRevenue/$inflate5
        $real10=[decimal]$b.ParentRevenue/$inflate10
        $sizes=$research[$v.ID]
        $growth=[decimal]($b.ParentRevenue)/[decimal]($p.ParentRevenue)-1
        '| '+$v.ID+' | '+((@((F $real5),(F $real10),(F (100*($real5/$sizes[0]-1)) 1),(F (100*($real10/$sizes[1]-1)) 1),(F (100*$growth) 1),(F (100*[decimal]$b.ParentMargin) 1),(F (100*[decimal]$b.WestMargin) 1),(F $v.TerminalNI),(F $v.TerminalNOPAT),(F $v.TerminalInvest),(F $v.TerminalBorrow),(F $v.TerminalOwnerCash))) -join ' | ')+' |'
    }
) 'terminal-size'
Show- @(
    '| Key | Lower | Base | Upper | Lower value | Upper value |'
    '|---|---:|---:|---:|---:|---:|'
    foreach($line in $range) {
        "| $($line.Key) | $($line.Low) | $($line.Base) | $($line.High) | $(F $line.LowValue 2) | $(F $line.HighValue 2) |"
    }
) 'range-table'

