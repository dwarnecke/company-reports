$ErrorActionPreference = 'Stop'
$r = [decimal]0.0946
$g = [decimal]0.02
$shares = [decimal]253.287035
$L = [decimal]3717 / 9989
$bridge = [decimal]36
$openingDebt = [decimal]3635
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$priorValues = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$checks = Import-Csv (Join-Path $PSScriptRoot '03-refute-checks.csv')
$sensitivities = Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
$markdown = [Collections.Generic.List[string]]::new()
$invariant = [Globalization.CultureInfo]::InvariantCulture
function Same([decimal]$a,[decimal]$b,[string]$label){
  if([math]::Abs($a-$b) -gt [decimal]0.000000001){throw "$label ended at $a and $b"}
}
function Fmt([decimal]$amount,[string]$format='F1'){$amount.ToString($format,$invariant)}
function JoinCells($record,[string[]]$keys){
  ($keys | ForEach-Object {Fmt ([decimal]$record.$_)}) -join ' / '
}
function Append([string]$line){$markdown.Add($line)}
Same ([decimal]1.1*[decimal]1.1) 1.21 'known discount factor'
$probabilities = $weighted = [decimal]0
$count = 0
$changeCount = 0
$jsonRows = @(foreach($v in $values){
  $p = [decimal]$v.P
  if($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0){throw "Invalid probability for $($v.ID)"}
  if($p -lt [decimal]0.10 -and $p % [decimal]0.01 -ne 0){throw "Invalid probability for $($v.ID)"}
  $probabilities += $p
  $weighted += $p * [decimal](Fmt $v.F5 'F2')
  $original = $priorValues | Where-Object ID -eq $v.ID
  Same ([decimal]$original.Value) ([decimal]$v.Original) "$($v.ID) original"
  Same ([decimal]$original.P) $p "$($v.ID) unchanged P"
  $escapedName = ConvertTo-Json -Compress -InputObject $v.Name
  '  {"name": ' + $escapedName + ', "probability": ' + (Fmt $p 'F2') + ', "fair_value": ' + (Fmt $v.F5 'F2') + '}'
})
Same $probabilities 1 'probabilities'
if(@($values.ID | Select-Object -Unique).Count -ne $values.Count){throw 'Missing outcome ID'}
$nl = [string][char]10
$json = '['+$nl+($jsonRows -join (','+$nl))+$nl+']'
$parsed = ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $values.Count){throw 'Invalid JSON length'}
for($i=0;$i -lt $parsed.Count;$i++){
  $o = $parsed[$i]
  if(($o.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $o.name -ne $values[$i].Name){throw 'Invalid JSON object'}
  Same ([decimal]$o.probability) ([decimal]$values[$i].P) "JSON probability $i"
  Same ([decimal]$o.fair_value) ([decimal](Fmt $values[$i].F5 'F2')) "JSON value $i"
}
Set-Content -Encoding Ascii (Join-Path $PSScriptRoot '03-refute-outcomes.json') $json
foreach($v in $values){
  $id=$v.ID
  if($id -in 'G','F'){continue}
  Append "#### $id $($v.Name)"
  Append ''
  Append '| P | Revenue (NA / EU / SP) | COGS / OpEx / program | EBIT / interest / tax / NI | D&A / capex / ΔWC / other / Δdebt | FCFE / PV | WC / capital / debt / equity |'
  Append '|---:|---:|---:|---:|---:|---:|---:|'
  foreach($q in ($annual | Where-Object ID -eq $id)){
    $cells = @(
      $q.Period
      ((Fmt $q.Revenue) + ' (' + (JoinCells $q @('NA','EU','SP')) + ')')
      (JoinCells $q @('COGS','Opex','Program'))
      (JoinCells $q @('EBIT','Interest','Tax','NI'))
      (JoinCells $q @('DA','Capex','DeltaWC','Other','Borrow'))
      (JoinCells $q @('FCFE','PV'))
      (JoinCells $q @('WC','Capital','Debt','Equity'))
    )
    Append ('| ' + ($cells -join ' | ') + ' |')
  }
  Append ''
}
Append '#### Terminal and acquisition bridge'
Append ''
Append '| ID | P5 revenue (vs. size) | P10 revenue (vs. size) | P10 growth / EBIT margin | P11 NOPAT / NI / net investment / FCFE | P1–10 FCFE PV / terminal PV |'
Append '|---|---:|---:|---:|---:|---:|'
foreach($v in $values){
  $id = $v.ID
  if($id -eq 'G'){
    $recover = 125+[decimal]0.78*1354+[decimal]0.48*3262+[decimal]0.62*1396+[decimal]0.08*1007+125+95
    $priority = 3743+80+1919+176+120+434+78+175+225+125
    Same (($recover-$priority)/((1+$r)*(1+$r)*(1+$r))/$shares) $v.Raw 'liquidation value'
    continue
  }
  $c = $checks | Where-Object ID -eq $id
  $rows = @($annual | Where-Object ID -eq $id)
  if($rows.Count -ne 10){throw "$id does not have 10 years"}
  $pv = [decimal]0
  $divisor = [decimal]1
  $lastDebt = $openingDebt
  foreach($q in $rows){
    Same ([decimal]$q.Revenue) ([decimal]$q.NA+[decimal]$q.EU+[decimal]$q.SP) "$id sales $($q.Period)"
    Same ([decimal]$q.EBIT) ([decimal]$q.Revenue-[decimal]$q.COGS-[decimal]$q.Opex-[decimal]$q.DA-[decimal]$q.Program) "$id EBIT $($q.Period)"
    Same ([decimal]$q.NI) ([decimal]$q.EBIT-[decimal]$q.Interest-[decimal]$q.Tax-[decimal]$q.NCI) "$id common NI $($q.Period)"
    Same ([decimal]$q.FCFE) ([decimal]$q.NI+[decimal]$q.DA-[decimal]$q.Capex-[decimal]$q.DeltaWC-[decimal]$q.Other+[decimal]$q.Borrow) "$id FCFE $($q.Period)"
    Same ([decimal]$q.Capital) ([decimal]$q.WC+[decimal]$q.Fixed+[decimal]$q.Use+[decimal]$q.Cash+[decimal]$q.Residual) "$id capital $($q.Period)"
    Same ([decimal]$q.Capital) ([decimal]$q.Debt+[decimal]$q.Pension+[decimal]$q.Equity) "$id balance $($q.Period)"
    Same ([decimal]$q.Debt) ($lastDebt+[decimal]$q.Borrow) "$id debt roll $($q.Period)"
    $lastDebt=[decimal]$q.Debt
    $divisor *= 1+$r
    Same $divisor $q.Discount "$id discount $($q.Period)"
    Same ([decimal]$q.FCFE/$divisor) $q.PV "$id PV $($q.Period)"
    $pv += [decimal]$q.FCFE/$divisor
    $count++
  }
  $terminalNopat = [decimal]$rows[-1].EBIT*(1+$g)*(1-[decimal]$rows[-1].TaxRate)
  $terminalInvestment = ($g/$r)*$terminalNopat
  $terminalCash = [decimal]$c.NI11-$terminalInvestment+$L*$terminalInvestment
  $pvTerm = $terminalCash/($r-$g)/$divisor
  Same $terminalNopat $c.NOPAT11 "$id terminal NOPAT"
  Same $terminalInvestment $c.Investment11 "$id terminal investment"
  Same $terminalCash $c.FCFE11 "$id terminal cash"
  Same $pv $c.ExplicitPV "$id explicit PV"
  Same $pvTerm $c.TerminalPV "$id terminal PV"
  $testValue=($pv+$pvTerm+$bridge)/$shares
  if($id -eq 'F'){
    $sellerEquity=([decimal]$rows[1].EBIT+[decimal]$rows[1].DA+8)*[decimal]8.5*[decimal]0.98-[decimal]$rows[1].Debt
    $sellerPV=[decimal]$rows[0].PV+[decimal]$rows[1].PV+$sellerEquity/[decimal]$rows[1].Discount
    Same $sellerPV $c.SellerPV 'F equity sale plus preclosing cash'
    $testValue=($sellerPV+$bridge)/$shares
    "Sale equity cash at P2 $(Fmt $sellerEquity), enterprise check $(Fmt (($sellerEquity+[decimal]$rows[1].Debt)/[decimal]0.98))"
  }
  Same $testValue $v.F5 "$id final value"
  if([math]::Abs([decimal]$c.Gap5) -gt [decimal]0.25 -or [math]::Abs([decimal]$c.Gap10) -gt [decimal]0.25){throw "$id size gap"}
  $cells = @($id,((Fmt $c.P5)+' ('+(Fmt (100*[decimal]$c.Gap5))+'%)'),((Fmt $c.P10)+' ('+(Fmt (100*[decimal]$c.Gap10))+'%)'),((Fmt (100*[decimal]$c.P10Growth) 'F2')+'% / '+(Fmt (100*[decimal]$c.P10Margin) 'F2')+'%'),(JoinCells $c @('NOPAT11','NI11','Investment11','FCFE11')),(JoinCells $c @('ExplicitPV','TerminalPV')))
  Append ('| ' + ($cells -join ' | ') + ' |')
}
Append ''
Append '#### Workings'
Append ''
Append '| Outcome | Modeled value | Your recomputed value |'
Append '|---|---:|---:|'
foreach($v in $values){Append "| $($v.ID) $($v.Name) | $(Fmt $v.Original 'F2') | $(Fmt $v.F5 'F2') |"}
Append ''
Append '#### Sensitivities'
Append ''
Append '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
Append '|---|---:|---:|---:|---:|'
foreach($v in ($sensitivities | Where-Object ID -ne 'G')){
  Append "| $($v.ID) | $(Fmt $v.Low 'F2') | $(Fmt $v.High 'F2') | $(Fmt $v.NoBorrow 'F2') | $(Fmt $v.Hold 'F2') |"
}
Append ''
Append '#### Outcome table'
Append ''
Append '| ID | Name | Probability | Per-share value |'
Append '|---|---|---:|---:|'
foreach($v in $values){Append "| $($v.ID) | $($v.Name) | $(Fmt $v.P 'F2') | $(Fmt $v.F5 'F2') |"}
Append ''
Append "**Weighted fair value $(Fmt $weighted 'F2') per share**"
Append ''
Append '#### Change log'
Append ''
Append '| Finding | ID | Probability before → after | Value before → after |'
Append '|---|---|---:|---:|---:|'
$versions = @('Original','F1','F2','F3','F4','F5')
for($i=1;$i -lt $versions.Count;$i++){
  $stage = $versions[$i]
  $prior = $versions[$i-1]
  foreach($v in $values){
    $before = [decimal]$v.$prior
    $after = [decimal]$v.$stage
    if($after -eq $before){continue}
    $changeCount++
    $p = Fmt $v.P 'F2'
    Append "| $stage | $($v.ID) | $p → $p | $(Fmt $before 'F2') → $(Fmt $after 'F2') |"
  }
}
Append ''
$fence = [string][char]96 * 3
Append ($fence+'json')
Append $json
Append $fence
$markdown | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-tables.md')
"Validated $count annual schedules, $changeCount changed rows, $($parsed.Count) JSON objects and weighted printed value $weighted"

