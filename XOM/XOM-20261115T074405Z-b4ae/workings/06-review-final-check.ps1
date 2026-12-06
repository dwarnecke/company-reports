$ErrorActionPreference = 'Stop'

# XOM review-stage final check. USD millions except per-share amounts.
# Re-run the Refute-stage driver model, then independently value the resulting
# owner-cash rows and validate the final table, change-log coverage, and JSON.
. .\04-refute-recompute.ps1 | Out-Null

function AbsD([decimal]$x) { if($x -lt 0){-$x}else{$x} }
function Round2([decimal]$x) { [math]::Round($x,2,[MidpointRounding]::AwayFromZero) }

# Decimal arithmetic control.
$known=[decimal]100/([decimal]1+[decimal]0.10)
if((AbsD ($known-[decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000001') { throw 'Decimal control failed' }

# Freshly run all corrected schedules from the stated drivers.
$reviewModels=@()
foreach($d in $defs) { $reviewModels += Run-Dcf $d $true ($d.Id -eq 'O2') }

# Independently discount the owner-cash rows and terminal owner cash. This does
# not use the model function's PVForecast, PVTerminal, or PerShare outputs.
function Independent-Value($m,$d) {
    $df=[decimal]1
    $pv=[decimal]0
    foreach($row in $m.Rows) {
        $bridge=$row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow
        if((AbsD ($bridge-$row.Owner)) -gt [decimal]'0.000000000001') { throw "$($m.Id) owner bridge failed" }
        $df *= ([decimal]1+$r)
        $pv += $bridge/$df
    }
    $terminalBridge=$m.TerminalNI+$m.TerminalDA-$m.TerminalCapex-$m.TerminalWC-$m.TerminalOther+$m.TerminalBorrow
    if((AbsD ($terminalBridge-$m.TerminalOwner)) -gt [decimal]'0.000000000001') { throw "$($m.Id) terminal bridge failed" }
    $pvTerminal=($terminalBridge/($r-$d.G))/$df
    $equity=$pv+$pvTerminal+$excess
    if($equity -lt 0) { $equity=[decimal]0 }
    [pscustomobject]@{ PVForecast=$pv; PVTerminal=$pvTerminal; PerShare=$equity/$shares }
}

$independent=[ordered]@{}
$probabilitySum=[decimal]0
$weightedExact=[decimal]0
$weightedRoundedRows=[decimal]0
$maxValueDifference=[decimal]0
$maxBalanceError=[decimal]0
for($i=0;$i -lt $reviewModels.Count;$i++) {
    $m=$reviewModels[$i]
    $d=$defs[$i]
    $v=Independent-Value $m $d
    $independent[$m.Id]=$v
    $diff=AbsD ($v.PerShare-$m.PerShare)
    if($diff -gt $maxValueDifference){$maxValueDifference=$diff}
    foreach($row in $m.Rows) {
        $balanceError=AbsD ($row.IC-($row.PPE+$row.NWC+$row.OtherNet))
        if($balanceError -gt $maxBalanceError){$maxBalanceError=$balanceError}
    }
    $p=$probabilities[$m.Id]
    $probabilitySum += $p
    $weightedExact += $p*$v.PerShare
    $weightedRoundedRows += $p*(Round2 $v.PerShare)
}
if((AbsD ($probabilitySum-[decimal]1)) -gt [decimal]'0.000000001') { throw 'Probability sum failed' }
if($maxValueDifference -gt [decimal]'0.000000000001') { throw 'Independent valuation differs from driver model' }
if($maxBalanceError -gt [decimal]'0.000000000001') { throw 'Operating balance sheet failed' }

# Reproduce applied Refute findings.
$r1Effects=[ordered]@{}
$r2Effects=[ordered]@{}
$r1Weighted=[decimal]0
$r2Weighted=[decimal]0
for($i=0;$i -lt $base.Count;$i++) {
    $id=$base[$i].Id
    $r1Effects[$id]=$cashCorrected[$i].PerShare-$base[$i].PerShare
    $r2Effects[$id]=$fullyCorrected[$i].PerShare-$cashCorrected[$i].PerShare
    $r1Weighted += $probabilities[$id]*$r1Effects[$id]
    $r2Weighted += $probabilities[$id]*$r2Effects[$id]
}

# Independently reconstruct consolidated RONIC from common NI by adding back
# NCI and after-tax interest; compare it with the corrected diagnostic.
$ronicCheck=[ordered]@{}
foreach($m in $reviewModels) {
    if($m.TerminalNetInv -eq 0) { $ronicCheck[$m.Id]=$null; continue }
    $last=$m.Rows[-1]
    $lastConsolidatedAfterTax=$last.NI/([decimal]1-[decimal]0.038)
    $terminalConsolidatedAfterTax=$m.TerminalNI/([decimal]1-[decimal]0.038)
    $lastNopat=$lastConsolidatedAfterTax+$last.Interest*([decimal]1-$last.TaxRate)
    $terminalInterest=$last.Debt*$interestRates[-1]
    $terminalNopat=$terminalConsolidatedAfterTax+$terminalInterest*([decimal]1-$last.TaxRate)
    $ronic=($terminalNopat-$lastNopat)/$m.TerminalNetInv
    if((AbsD ($ronic-$m.RONIC)) -gt [decimal]'0.000000000001') { throw "$($m.Id) RONIC check failed" }
    $ronicCheck[$m.Id]=$ronic
}

# Confirm the Refute change log contains each valuation change and Compare made
# no applied changes.
$refuteText=Get-Content -Raw ..\04-refute.md
$compareText=Get-Content -Raw ..\05-compare.md
foreach($id in @('O1','O2','O3','O4','O5')) {
    if($refuteText -notmatch "R1.+$id") { throw "Missing R1 change-log entry for $id" }
}
if($refuteText -notmatch 'R2.+O2') { throw 'Missing R2 O2 change-log entry' }
if($compareText -notmatch 'No outside discrepancy was adopted') { throw 'Compare change status mismatch' }

# Validate the exact final JSON form and its match to the table.
$json=@'
[
  {"name": "Core delivery", "probability": 0.44, "fair_value": 146.17},
  {"name": "Technology breakout", "probability": 0.12, "fair_value": 238.76},
  {"name": "Mature harvest", "probability": 0.27, "fair_value": 98.57},
  {"name": "Execution drag", "probability": 0.13, "fair_value": 57.16},
  {"name": "Demand reset", "probability": 0.04, "fair_value": 30.84}
]
'@
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne 5) { throw 'JSON outcome count failed' }
$expectedNames=@('Core delivery','Technology breakout','Mature harvest','Execution drag','Demand reset')
$expectedIds=@('O1','O2','O3','O4','O5')
for($i=0;$i -lt $parsed.Count;$i++) {
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if(($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON property form failed at $i" }
    $id=$expectedIds[$i]
    if($parsed[$i].name -ne $expectedNames[$i]) { throw "JSON name mismatch at $i" }
    if([decimal]$parsed[$i].probability -ne $probabilities[$id]) { throw "JSON probability mismatch at $i" }
    if([decimal]$parsed[$i].fair_value -ne (Round2 $independent[$id].PerShare)) { throw "JSON value mismatch at $i" }
}
$jsonProbability=[decimal]0
$jsonWeighted=[decimal]0
foreach($x in $parsed) {
    $jsonProbability += [decimal]$x.probability
    $jsonWeighted += [decimal]$x.probability*[decimal]$x.fair_value
}
if((AbsD ($jsonProbability-[decimal]1)) -gt [decimal]'0.000000001') { throw 'JSON probability sum failed' }
if((Round2 $jsonWeighted) -ne (Round2 $weightedExact)) { throw 'JSON weighted value failed' }

Write-Output 'CONTROL AND FINAL VALUES'
Write-Output ('100/1.10={0:N12}; probability sum={1:N12}; exact weighted={2:N12}; rounded-row weighted={3:N12}; both to cents={4:N2}' -f $known,$probabilitySum,$weightedExact,$weightedRoundedRows,(Round2 $weightedExact))
foreach($m in $reviewModels) {
    $id=$m.Id
    Write-Output ('{0}: earlier corrected={1:N12}; independent={2:N12}; displayed={3:N2}' -f $id,$m.PerShare,$independent[$id].PerShare,(Round2 $independent[$id].PerShare))
}
Write-Output ('max value difference={0:N18}; max balance error={1:N18}' -f $maxValueDifference,$maxBalanceError)

Write-Output 'APPLIED FINDINGS'
foreach($id in $expectedIds) { Write-Output ('R1 {0}={1:+0.000000000000;-0.000000000000;0.000000000000}' -f $id,$r1Effects[$id]) }
Write-Output ('R1 weighted={0:+0.000000000000;-0.000000000000;0.000000000000}' -f $r1Weighted)
Write-Output ('R2 O2={0:+0.000000000000;-0.000000000000;0.000000000000}; weighted={1:+0.000000000000;-0.000000000000;0.000000000000}' -f $r2Effects.O2,$r2Weighted)
foreach($id in @('O1','O2','O3','O4')) { Write-Output ('R3 {0} RONIC={1:N9}%' -f $id,($ronicCheck[$id]*100)) }

Write-Output 'CORRECTED OWNER CASH SCHEDULE'
for($p=0;$p -lt 10;$p++) {
    $date=$valuationDate.AddYears($p+1).ToString('yyyy-MM-dd')
    Write-Output ('{0}: O1 {1:N3}; O2 {2:N3}; O3 {3:N3}; O4 {4:N3}; O5 {5:N3}' -f $date,$reviewModels[0].Rows[$p].Owner,$reviewModels[1].Rows[$p].Owner,$reviewModels[2].Rows[$p].Owner,$reviewModels[3].Rows[$p].Owner,$reviewModels[4].Rows[$p].Owner)
}

Write-Output 'O2 R2 CHANGED CAPITAL SCHEDULE'
$o2=$reviewModels[1]
foreach($p in 7..9) {
    $row=$o2.Rows[$p]
    Write-Output ('{0}: revenue {1:N3}; PP&E capex {2:N3}; capex/revenue {3:N9}%; owner cash {4:N3}' -f $valuationDate.AddYears($p+1).ToString('yyyy-MM-dd'),$row.Revenue,$row.Capex,($row.Capex/$row.Revenue*100),$row.Owner)
}
Write-Output ('Terminal: revenue {0:N3}; PP&E capex {1:N3}; capex/revenue {2:N9}%; owner cash {3:N3}; RONIC {4:N9}%' -f $o2.TerminalRevenue,$o2.TerminalCapex,($o2.TerminalCapex/$o2.TerminalRevenue*100),$o2.TerminalOwner,($o2.RONIC*100))

Write-Output 'JSON VALIDATION'
Write-Output ('objects={0}; probability sum={1:N12}; weighted={2:N12}; weighted to cents={3:N2}; keys exact=yes; parse=yes' -f $parsed.Count,$jsonProbability,$jsonWeighted,(Round2 $jsonWeighted))
