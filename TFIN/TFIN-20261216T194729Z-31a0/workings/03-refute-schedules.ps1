[CmdletBinding()]
param([switch]$Save)
$ErrorActionPreference='Stop'
$audit=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checks.json') -Raw | ConvertFrom-Json
$oldStages=@($audit.Reproduced,$audit.AfterGate,$audit.AfterTax)
$newStages=@($audit.AfterGate,$audit.AfterTax,$audit.Corrected)
$lines=[System.Collections.Generic.List[string]]::new()
function Money([decimal]$amount) { $amount.ToString('0.00',[cultureinfo]::InvariantCulture) }

$lines.Add('| P | Acquired amort. | D&A | Net intangibles | A tax / common NI / owner CF | B tax / common NI / owner CF | C tax / common NI / owner CF |')
$lines.Add('|---:|---:|---:|---:|---:|---:|---:|')
for($p=0;$p -lt 10;$p++){
    $a=$audit.Corrected[0].Rows[$p]
    $b=$audit.Corrected[1].Rows[$p]
    $c=$audit.Corrected[2].Rows[$p]
    $ret=@(('| '+($p+1)),(Money $a.AcquiredAmort),(Money $a.DA),(Money $a.Intang))
    foreach($item in @($a,$b,$c)){
       $ret+=@((Money $item.Tax),(Money $item.Net),(Money $item.Owner)) -join ' / '
    }
    $lines.Add(($ret -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| P | A assets / debt / common | B assets / debt / common | C assets / debt / common |')
$lines.Add('|---:|---:|---:|---:|')
for($p=0;$p -lt 10;$p++){
    $ret=@('| '+($p+1))
    foreach($item in $audit.Corrected[0..2]){
        $row=$item.Rows[$p]
        $ret+=@((Money $row.Assets),(Money $row.Debt),(Money $row.Common)) -join ' / '
    }
    $lines.Add(($ret -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| Finding | ID | Probability before -> after | Value before -> after | Exact value change |')
$lines.Add('|---|---|---:|---:|---:|')
for($f=0;$f -lt 3;$f++){
    for($i=0;$i -lt 3;$i++){
        $old=$oldStages[$f][$i]
        $new=$newStages[$f][$i]
        if($old.Value -ne $new.Value){
            $difference=([decimal]$new.Value-[decimal]$old.Value).ToString('0.000000',[cultureinfo]::InvariantCulture)
            $lines.Add("| F$($f+1) | $($new.ID) | $(Money $old.Probability) -> $(Money $new.Probability) | $(Money $old.Value) -> $(Money $new.Value) | $difference |")
        }
    }
}
$lines.Add('')
$lines.Add('| ID | P1 revenue / margin | P5 revenue / margin | P10 revenue / margin | P10 growth |')
$lines.Add('|---|---:|---:|---:|---:|')
foreach($path in $audit.Corrected[0..2]){
    $ret=@('| '+$path.ID)
    foreach($i in 0,4,9){
        $row=$path.Rows[$i]
        $ret+=(Money $row.Revenue)+' / '+(Money (100d*$row.Op/$row.Revenue))+'%'
    }
    $ret+=(Money (100d*($path.Rows[9].Revenue/$path.Rows[8].Revenue-1d)))+'%'
    $lines.Add(($ret -join ' | ')+' |')
}
if($Save){$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding utf8}
$lines
