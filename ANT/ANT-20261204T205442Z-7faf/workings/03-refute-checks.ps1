$ErrorActionPreference='Stop'
$rows0=Import-Csv '03-refute-original-None-annual.csv'
$rows1=Import-Csv '03-refute-corrected-None-annual.csv'
$seed=Import-Csv '02-model-annual.csv'
$base=Import-Csv '03-refute-original-None-values.csv'
$correct=Import-Csv '03-refute-corrected-None-values.csv'
$sbc=Import-Csv '03-refute-sbc-only-None-values.csv'
$old=Import-Csv '02-model-values.csv'
$allTerm=Import-Csv '03-refute-corrected-None-terminal.csv'
$ids=@('A','B','C','D','E','F')
$probability=[decimal]0
$weighted=[decimal]0
$changeSbc=[decimal]0
$changeCash=[decimal]0
function Round-Cent([decimal]$a) { [math]::Round($a,2,[MidpointRounding]::AwayFromZero) }
function Rend([decimal]$a,[int]$digits=2) { $a.ToString("F$digits",[Globalization.CultureInfo]::InvariantCulture) }
$line=@('# Correction schedules, USD billions','','| Case | P | SBC charge | Cash tax | Federal NOL | Net income to common | Owner CF | PV of owner CF |','|---|---:|---:|---:|---:|---:|---:|---:|')
for ($i=0;$i -lt $rows1.Count;$i++) {
    $a=$rows0[$i]; $b=$rows1[$i]; $c=$seed[$i]
    if ($a.ID -ne $b.ID -or $a.P -ne $b.P -or $a.ID -ne $c.ID -or $a.P -ne $c.P) { throw 'Row identity mismatch' }
    foreach ($map in @(@('Revenue','Revenue'),@('EBIT','EBIT'),@('DA','DA'),@('Tax','Taxes'),@('SBC','SBC'),@('Capex','Capex'),@('DWC','DWC'),@('Borrow','Borrowing'),@('Interest','Interest'),@('Assets','OpAssets'),@('Liabilities','OpLiabilities'),@('Debt','Debt'),@('Equity','Equity'),@('OwnerCF','OwnerCF'),@('PV','PV'))) {
        if ([math]::Abs([decimal]$a.($map[0])-[decimal]$c.($map[1])) -gt [decimal]0.00000001) { throw "Reproduction mismatch $($a.ID) P$($a.P) $($map[0])" }
    }
    if ([math]::Abs([decimal]$b.Assets - [decimal]$b.Liabilities - [decimal]$b.Debt - [decimal]$b.Equity) -gt [decimal]0.00000001) { throw 'Corrected balance sheet mismatch' }
    if ([math]::Abs([decimal]$a.SBC-[decimal]$b.SBC) -gt [decimal]0.000001 -or
        [math]::Abs([decimal]$a.Tax-[decimal]$b.Tax) -gt [decimal]0.000001) {
        $line += ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $b.ID,$b.P,(Rend $b.SBC),(Rend $b.Tax),(Rend $b.NOL),(Rend $b.NetIncome),(Rend $b.OwnerCF),(Rend $b.PV))
    }
}
$line += ''
$line += 'Changed closing NOL by case and period (periods omitted where unchanged)'
foreach ($id in $ids) {
    $nolFields = for ($i=0; $i -lt $rows1.Count; $i++) {
        if ($rows1[$i].ID -eq $id -and [math]::Abs([decimal]$rows1[$i].NOL - [decimal]$rows0[$i].NOL) -gt [decimal]0.000001) {
            'P{0} {1}' -f $rows1[$i].P,(Rend $rows1[$i].NOL)
        }
    }
    if ($nolFields.Count -gt 0) { $line += ('- {0} {1}' -f $id,($nolFields -join ', ')) }
}
$line += ''
$line += '| Case | PV of P1–10 | NOPAT at P11 | Terminal investment | Terminal owner CF | PV of terminal | PV remaining tax shields |'
$line += '|---|---:|---:|---:|---:|---:|---:|'
foreach($t in $allTerm) {
    if ([math]::Abs([decimal]$t.Reinvestment-([decimal]$t.NOPAT*[decimal]0.035/[decimal]$t.R)) -gt [decimal]0.00000001) { throw 'Terminal reinvestment mismatch' }
    $line += ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $t.ID,(Rend $t.ExplicitPV),(Rend $t.NOPAT),(Rend $t.Reinvestment),(Rend $t.TerminalOwnerCF),(Rend $t.TermPV),(Rend $t.FiniteTaxShieldPV))
}
$line | Set-Content '03-refute-changed-schedules.md' -Encoding UTF8
$line
foreach ($id in $ids) {
    $reported = $old | Where-Object ID -EQ $id
    $a=$base | Where-Object ID -EQ $id
    $b=$sbc | Where-Object ID -EQ $id
    $c=$correct | Where-Object ID -EQ $id
    if ([math]::Abs([decimal]$a.Value-[decimal]$reported.Value) -gt [decimal]0.00000001) { throw "Baseline valuation mismatch $id" }
    if ($c.Name -ne $a.Name -or $c.Probability -ne $a.Probability) {throw 'Unexpected case identity change'}
    $p=[decimal]$c.Probability
    if ($p -le 0 -or ($p % [decimal]0.01) -ne 0 -or ($p -ge [decimal]0.10 -and ($p % [decimal]0.05) -ne 0)) { throw 'Probability step mismatch' }
    $probability+=$p
    $weighted+=$p*(Round-Cent $c.Value)
    $changeSbc += $p*([decimal]$b.Value-[decimal]$a.Value)
    $changeCash += $p*([decimal]$c.Value-[decimal]$b.Value)
}
if ([math]::Abs($probability-1) -gt [decimal]0.000000001) { throw 'Probability sum mismatch' }
"F1 effect: $changeSbc; F2 effect: $changeCash; Printed weighted result: $(Rend $weighted)"
$records = foreach($c in $correct) {
    '  {"name": "'+$c.Name+'", "probability": '+(Rend $c.Probability)+', "fair_value": '+(Rend (Round-Cent $c.Value))+'}'
}
$br=[Environment]::NewLine
$json = '[' + $br + ($records -join (','+$br)) + $br + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $correct.Count) { throw 'JSON count mismatch' }
for($i=0;$i -lt $parsed.Count;$i++) {
    if ((@($parsed[$i].PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $correct[$i].Name -or
        [decimal]$parsed[$i].probability -ne [decimal]$correct[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne (Round-Cent $correct[$i].Value)) { throw 'JSON field mismatch' }
}
[IO.File]::WriteAllText((Join-Path (Get-Location) '03-refute-outcomes.json'),$json,[Text.UTF8Encoding]::new($false))
$json
foreach($p in @(1,2)) {
    $wrev=[decimal]0; $wni=[decimal]0
    foreach($q in $rows1 | Where-Object P -EQ $p) {
        $w= [decimal]($correct | Where-Object ID -EQ $q.ID).Probability
        $wrev += [decimal]$q.Revenue*$w
        $wni += [decimal]$q.NetIncome*$w
        if ($q.ID -in @('A','B')) {
            "$($q.ID) P$p rev $(Rend $q.Revenue) NI $(Rend $q.NetIncome) EPS $(Rend ([decimal]$q.NetIncome/[decimal]18.345206565) 4)"
        }
    }
    "Conditional A-E P$p rev $(Rend ($wrev/[decimal]0.95)) NI $(Rend ($wni/[decimal]0.95)) EPS $(Rend ($wni/[decimal]0.95/[decimal]18.345206565) 4)"
}
foreach($q in $rows1 | Where-Object P -EQ '4') { "$($q.ID) cumulative through P4 gross compute/capex/other $(Rend $q.GrossCapacityCashToDate)" }
foreach($q in $rows1 | Where-Object P -EQ '10') { "$($q.ID) min illustrative cash $(Rend $q.CashAtLowest)" }

