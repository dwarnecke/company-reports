$ErrorActionPreference = 'Stop'
$prior = Import-Csv (Join-Path $PSScriptRoot '02-model-final-values.csv')
$original = Import-Csv (Join-Path $PSScriptRoot '03-refute-original-values.csv')
$final = Import-Csv (Join-Path $PSScriptRoot '03-refute-recomputed-values.csv')
$priorSchedule = Import-Csv (Join-Path $PSScriptRoot '02-model-final-schedules.csv')
$originalSchedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-original-schedules.csv')
$priorSens = Import-Csv (Join-Path $PSScriptRoot '02-model-final-sensitivities.csv')
$independentSens = Import-Csv (Join-Path $PSScriptRoot '03-refute-original-sensitivities.csv')
$finalSchedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-recomputed-schedules.csv')
function Equal-Number([decimal]$Left,[decimal]$Right,[string]$Label) {
    if ([math]::Abs($Left-$Right) -gt [decimal]0.0000001) { throw "$Label differs: $Left / $Right." }
}
function Weighted($Table,[switch]$RoundValues) {
    [decimal]$total=0
    foreach ($item in $Table) {
        $v = [decimal]$item.Value
        if ($RoundValues) { $v = [math]::Round($v,2,[MidpointRounding]::AwayFromZero) }
        $total += [decimal]$item.P*$v
    }
    return $total
}
if ($priorSchedule.Count -ne $originalSchedule.Count -or $finalSchedule.Count -ne 60) { throw 'Wrong count.' }
$names=[ordered]@{A='Trapped Ion Scale';B='Open Supplier Market';C='Research Plateau';D='Rival Stack Wins';E='Forced Restructuring'}
$size=[ordered]@{A=@(2500,7500);B=@(1750,3600);C=@(1100,1550);D=@(850,1200)}
$map=[ordered]@{Revenue='Revenue'; Growth='Growth'; Foundry='Foundry'; RD='RD'; SGA='SGA'; SBC='SBC'; DA='DA'; EBIT='EBIT'; Margin='Margin'; Interest='Interest'; Taxes='Tax'; Minority='NCI'; NI='NI'; Capex='Capex'; WCInvestment='WCI'; OtherInvestment='Other'; NetBorrow='NetDebt'; OCF='OCF'; Assets='Assets'; Liabilities='OpLiabilities'; Debt='Debt'; Equity='CommonBook'}
$senMap=[ordered]@{Minus100bp='Minus';Plus100bp='Plus';NoBorrowing='NoBorrow';PreFade='Frozen'}
for ($i=0; $i -lt $priorSchedule.Count; $i++) {
    $a=$priorSchedule[$i]; $b=$originalSchedule[$i]
    if ($a.ID -ne $b.ID -or $a.P -ne $b.P) { throw 'Mismatched schedule key.' }
    foreach ($m in $map.GetEnumerator()) { Equal-Number $a.($m.Key) $b.($m.Value) "$($b.ID)/$($b.P) $($m.Key)" }
    $c=$finalSchedule[$i]
    if ($c.ID -in "A","B") {
        Equal-Number $b.OCF $c.OCF 'Owner cash flow in branches without an SBC change'
    }
    Equal-Number $c.OCF ([decimal]$c.NI+[decimal]$c.DA-[decimal]$c.Capex-[decimal]$c.WCI-[decimal]$c.Other+[decimal]$c.NetDebt) 'Owner cash-flow identity'
    Equal-Number $c.Assets ([decimal]$c.OpLiabilities+[decimal]$c.Debt+[decimal]$c.CommonBook+[decimal]34.066) 'Operating balance'
}
[decimal]$pooledProbability = 0
$finalObjects = @(for ($i=0;$i -lt $final.Count;$i++) {
    $b=$original[$i]; $a=$prior[$i]; $c=$final[$i]; $id=$a.ID
    Equal-Number $a.Value $b.Value "$id value"
    Equal-Number $a.Unfloored $b.Raw "$id raw value"
    foreach ($m in $senMap.GetEnumerator()) { Equal-Number $priorSens[$i].($m.Key) $independentSens[$i].($m.Value) "$id $($m.Key)" }
    $p = [decimal]$c.P
    if ($p -ge 0.1 -and $p % [decimal]0.05 -ne 0) { throw 'Probability step failed.' }
    if ($p -lt 0.1 -and $p % [decimal]0.01 -ne 0) { throw 'Probability precision failed.' }
    $pooledProbability += $p
    if ($id -ne 'E') {
        Equal-Number $c.TermInvest (([decimal]0.03/[decimal]0.0946)*[decimal]$c.NOPAT) "$id reinvestment"
        if ([math]::Abs([decimal]$c.P5 / [decimal]$size[$id][0]-1) -gt 0.25 -or
            [math]::Abs([decimal]$c.P10 / [decimal]$size[$id][1]-1) -gt 0.25) { throw "Revenue target deviation $id" }
    }
    [pscustomobject][ordered]@{name=$names[$id];probability=$p;fair_value=[math]::Round([decimal]$c.Value,2,[MidpointRounding]::AwayFromZero)}
})
if ($pooledProbability -ne 1) { throw 'Probabilities do not sum exactly to one.' }
$json=ConvertTo-Json -InputObject $finalObjects -Depth 2
$decoded=$json | ConvertFrom-Json
[decimal]$jsonTotal=0
for ($i=0;$i -lt $decoded.Count;$i++) {
    $o=$decoded[$i]
    if (($o.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON key error.' }
    if ($o.name -ne $names[$final[$i].ID]) { throw 'JSON name error' }
    $jsonTotal += [decimal]$o.probability * [decimal]$o.fair_value
}
Equal-Number $jsonTotal (Weighted $final -RoundValues) 'JSON weighted value'
'Prior raw {0:F8}, prior printed components {1:F8}' -f (Weighted $prior),(Weighted $prior -RoundValues)
'Final raw {0:F8}, final printed components {1:F8}, signed input effect {2:+0.000000;-0.000000}' -f (Weighted $final),(Weighted $final -RoundValues),((Weighted $final)-(Weighted $prior))
'Verified {0} operating years, all values, cash-flow balances, sensitivities, size targets and JSON.' -f $finalSchedule.Count
$json




