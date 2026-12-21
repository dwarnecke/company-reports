$ErrorActionPreference = 'Stop'

$shares=1487.1
$excess=4478.412
$prior=@{ A=[decimal]25.81; B=[decimal]32.89; C=[decimal]14.82; D=[decimal]18.90; E=[decimal]0.00 }
$researchSize=@{ A=@(46000,58000); B=@(50000,74000); C=@(39000,43000); D=@(42000,49000) }
$legalP2=300
$dUnrestrictedChina=6300
$dRestrictedChina=1600
$outcomes=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$json=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$schedule=@{}
$path=Join-Path $PSScriptRoot '03-refute-numerical-tables.md'

function Price($value) { ([decimal]$value).ToString('F2',[cultureinfo]::InvariantCulture) }
function Display($value) { ([double]$value).ToString('N0',[cultureinfo]::InvariantCulture) }
function Round-Value($value) { [math]::Round([decimal]$value,2,[MidpointRounding]::AwayFromZero) }
function Sum($items) { ($items | Measure-Object -Sum).Sum }

$lines=[System.Collections.Generic.List[string]]::new()
$lines.Add('# Refute numerical tables'); $lines.Add('')
$lines.Add('| Outcome | Modeled value | Your recomputed value |'); $lines.Add('|---|---:|---:|')
$sumBefore=[decimal]0; $afterF1=[decimal]0; $afterF2=[decimal]0; $afterF3=[decimal]0; $sumProbability=[decimal]0
for($i=0; $i -lt $outcomes.Count; $i++) {
    $o=$outcomes[$i]; $key=$o.ID; $old=[decimal]$o.PriorProbability; $now=[decimal]$o.Probability
    if((Price $o.Original) -ne (Price $prior[$key])) { throw "$key failed the prior-value check" }
    if([decimal]$json[$i].probability -ne $now -or $json[$i].name -ne $o.Name -or (Price $json[$i].fair_value) -ne (Price $o.Final)) { throw "$key table and JSON differ" }
    $sumBefore+=$old*$prior[$key]; $afterF1+=$old*(Round-Value $o.F1); $afterF2+=$old*(Round-Value $o.Final)
    $afterF3+=$now*(Round-Value $o.Final); $sumProbability+=$now
    if($key -ne 'E') {
        $schedule[$key]=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$key-rerun.csv")
        $explicit=Sum ($schedule[$key] | ForEach-Object { [double]$_.PV })
        $pvShare=($explicit+[double]$o.TerminalPV+$excess)/$shares
        if((Price $pvShare) -ne (Price $o.Final)) { throw "$key schedule PV differs from table" }
    }
    $lines.Add("| $key | $(Price $prior[$key]) | $(Price $o.Original) |")
}
if($sumProbability -ne 1.0) { throw 'The final probabilities fail to sum to one' }
$lines.Add(''); $lines.Add('Case triplets show revenue / net income to common / owner cash flow.'); $lines.Add('')
$lines.Add('| Period | A | B | C | D |'); $lines.Add('|---|---:|---:|---:|---:|')
for($i=0; $i -lt 10; $i++) {
    $cells=foreach($key in @('A','B','C','D')) {
        $r=$schedule[$key][$i]
        "$(Display $r.Sales) / $(Display $r.NI) / $(Display $r.OCF)"
    }
    $lines.Add("| $($i+1) | $($cells -join ' | ') |")
}
$lines.Add(''); $lines.Add('| ID | P10 margin | P11 NOPAT | P11 NI | P11 net investment | P11 owner cash | PV periods 1-10 | Terminal PV |');
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
foreach($o in $outcomes | Where-Object ID -ne 'E') {
    $m=([double]$o.Margin10).ToString('P2',[cultureinfo]::InvariantCulture)
    $lines.Add("| $($o.ID) | $m | $(Display $o.NOPAT11) | $(Display $o.NI11) | $(Display $o.Invest11) | $(Display $o.OCF11) | $(Display $o.Explicit) | $(Display $o.TerminalPV) |")
}
$lines.Add(''); $lines.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |');
$lines.Add('|---|---:|---:|---:|---:|')
foreach($o in $outcomes) {
    $lines.Add("| $($o.ID) | $(Price $o.Lower) | $(Price $o.Higher) | $(Price $o.NoNew) | $(Price $o.Peak) |")
}
$lines.Add(''); $lines.Add('| Finding | ID | Probability before -> after | Value before -> after |'); $lines.Add('|---|---|---|---|')
foreach($o in $outcomes | Where-Object ID -ne 'E') { $lines.Add("| F1 | $($o.ID) | $(Price $o.PriorProbability) -> $(Price $o.PriorProbability) | $(Price $o.Original) -> $(Price $o.F1) |") }
foreach($o in $outcomes | Where-Object ID -in @('C','D')) { $lines.Add("| F2 | $($o.ID) | $(Price $o.PriorProbability) -> $(Price $o.PriorProbability) | $(Price $o.F1) -> $(Price $o.Final) |") }
foreach($o in $outcomes | Where-Object ID -in @('A','D')) { $lines.Add("| F3 | $($o.ID) | $(Price $o.PriorProbability) -> $(Price $o.Probability) | $(Price $o.Final) -> $(Price $o.Final) |") }
$lines.Add(''); $lines.Add("Weighted fair value **`$$(Price $afterF3)** using printed amounts (unrounded $afterF3)."); $lines.Add('')
$lines.Add('| ID | Name | Probability | Per-share value |'); $lines.Add('|---|---|---:|---:|')
foreach($o in $outcomes) { $lines.Add("| $($o.ID) | $($o.Name) | $(Price $o.Probability) | $(Price $o.Final) |") }
$lines.Add(''); $lines.Add('```json'); $lines.Add((Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')).Trim()); $lines.Add('```')
Set-Content -LiteralPath $path -Encoding UTF8 -Value $lines

foreach($o in $outcomes | Where-Object ID -ne 'E') {
    $id=$o.ID
    $p2=$schedule[$id][1]; $p5=$schedule[$id][4]
    [pscustomobject]@{
        ID=$id; P2EarningsBeforeLegal=[double]$p2.NI+$legalP2; P2Transition=$p2.Exit; P2Interest=$p2.Interest
        P5ScreenPremium=[double]$o.Check5/$researchSize[$id][0]-1; P10ScreenPremium=[double]$o.Check10/$researchSize[$id][1]-1
        P5OperatingMargin=[double]$p5.Margin; P5EPS=[double]$p5.NI/$shares
    }
}
$d=$outcomes | Where-Object ID -eq 'D'
"D screen replacing unrestricted China with conditional China gives $(Display ([double]$d.Check10-$dUnrestrictedChina+$dRestrictedChina))"
"Printed-value recalculation gives prior $sumBefore, F1 $afterF1, F2 $afterF2, final $afterF3"
