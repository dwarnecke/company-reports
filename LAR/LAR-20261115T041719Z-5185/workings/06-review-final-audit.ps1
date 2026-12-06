$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Final review of the corrected LAR outcome model.
# Units: US$ millions except ratios and per-share values.
# Valuation date: 2026-11-14. Period t ends t years after that date.
# Expected final values are the full-precision values reported by the refute
# stage; displayed values and JSON are rounded to cents.

$known = [decimal]1 / [decimal]8
if ($known -ne [decimal]0.125) { throw 'Decimal arithmetic test failed' }

$expected = [ordered]@{
    O1=[decimal]'2.3483862242440312045215212832'
    O2=[decimal]'3.4940500212710410687419211575'
    O3=[decimal]'6.4050002173707073658758487117'
    O4=[decimal]'5.0611499738701041757286904443'
    O5=[decimal]'9.142092031242557211585510309'
    O6=[decimal]0
    O7=[decimal]0
}
$displayed = [ordered]@{
    O1=[decimal]2.35; O2=[decimal]3.49; O3=[decimal]6.41; O4=[decimal]5.06
    O5=[decimal]9.14; O6=[decimal]0.00; O7=[decimal]0.00
}
$finalNames = [ordered]@{
    O1='Steady Harvest'; O2='Modular Growth'; O3='Cauchari Buildout'
    O4='PPG First'; O5='Dual Buildout'; O6='Operating Impairment'
    O7='Financial Restructuring'
}
$finalProbability = [ordered]@{
    O1=[decimal]0.18; O2=[decimal]0.27; O3=[decimal]0.14; O4=[decimal]0.13
    O5=[decimal]0.18; O6=[decimal]0.08; O7=[decimal]0.02
}

# Load the corrected drivers and schedule builder. Its printed audit output is
# captured, while its variables and functions remain in this script's scope.
$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-AuditDiscountFactor([decimal]$rate,[int]$periods) {
    $factor=[decimal]1
    for($i=1;$i-le$periods;$i++){$factor *= ([decimal]1+$rate)}
    return $factor
}

function Get-AuditGrowingAnnuity([decimal]$rate,[decimal]$growth,[int]$payments) {
    $ratio=([decimal]1+$growth)/([decimal]1+$rate)
    $power=[decimal]1
    for($i=1;$i-le$payments;$i++){$power *= $ratio}
    return ([decimal]1-$power)/($rate-$growth)
}

function Get-AuditFiniteValue([string]$id,$model) {
    if($model.Rows.Count-ne10){throw "$id does not contain ten periods"}
    for($i=0;$i-lt10;$i++){
        if($model.Rows[$i].Period-ne($i+1)){throw "$id period sequence failed"}
        $endDate=(Get-Date '2026-11-14').AddYears($i+1)
        if($endDate.ToString('yyyy-MM-dd')-ne("{0}-11-14"-f(2027+$i))){throw "$id period date failed"}
    }

    $explicit=[decimal]0
    foreach($row in $model.Rows){$explicit += $row.OwnerCash/(Get-AuditDiscountFactor $r $row.Period)}
    $last=$model.Rows[-1]
    $terminalNOPAT=$last.NOPAT*([decimal]1+$g)
    $terminalNetInvestment=$terminalNOPAT*$g/$r
    $positiveProjectNOPAT=$last.NOPAT1+$last.NOPAT2+$last.NOPATP
    $revenueTotal=$last.Rev1+$last.Rev2+$last.RevP
    $parentNI11=$last.ParentNI*([decimal]1+$g)

    $ni1=$last.ProjectNI1*([decimal]1+$g)+$parentNI11*($last.Rev1/$revenueTotal)
    $ni2=$last.ProjectNI2*([decimal]1+$g)+$parentNI11*($last.Rev2/$revenueTotal)
    $nip=$last.ProjectNIP*([decimal]1+$g)+$parentNI11*($last.RevP/$revenueTotal)
    $inv1=$terminalNetInvestment*($last.NOPAT1/$positiveProjectNOPAT)
    $inv2=$terminalNetInvestment*($last.NOPAT2/$positiveProjectNOPAT)
    $invp=$terminalNetInvestment*($last.NOPATP/$positiveProjectNOPAT)
    $cash1=$ni1-([decimal]1-$L)*$inv1
    $cash2=$ni2-([decimal]1-$L)*$inv2
    $cashp=$nip-([decimal]1-$L)*$invp

    $terminalAtP10=[decimal]0
    if($last.Rev1-gt0){$terminalAtP10 += $cash1*(Get-AuditGrowingAnnuity $r $g 24)}
    if($last.Rev2-gt0){
        $payments=if($id-eq'O2'){31}else{33}
        $terminalAtP10 += $cash2*(Get-AuditGrowingAnnuity $r $g $payments)
    }
    if($last.RevP-gt0){$terminalAtP10 += $cashp*(Get-AuditGrowingAnnuity $r $g 25)}
    $terminalPV=$terminalAtP10/(Get-AuditDiscountFactor $r 10)
    $equity=$explicit+$terminalPV+$excessAssets
    $perShare=$equity/$shares
    return [pscustomobject]@{
        ID=$id; ExplicitPV=$explicit; TerminalPV=$terminalPV; Equity=$equity
        PerShare=$perShare; ModelPerShare=$model.Value
        Difference=$perShare-$model.Value
    }
}

$audit=@()
$models=[ordered]@{}
foreach($id in 'O1','O2','O3','O4','O5'){
    $model=Invoke-Recompute $id NOPAT $true $true
    $models[$id]=$model
    $row=Get-AuditFiniteValue $id $model
    if([math]::Abs($row.Difference)-gt[decimal]'0.000000000001'){throw "$id independent terminal audit failed"}
    if([math]::Abs($row.PerShare-$expected[$id])-gt[decimal]'0.000000000001'){throw "$id differs from final expected value"}
    $audit += $row
}

# Reproduce each applied valuation correction sequentially.
$effects=@()
foreach($id in 'O1','O2','O3','O4','O5'){
    $original=Invoke-Recompute $id Original $false $false
    $nopatPerpetual=Invoke-Recompute $id NOPAT $false $false
    $finiteBeforePpg=Invoke-Recompute $id NOPAT $true $false
    $corrected=$models[$id]
    $effects += [pscustomobject]@{
        ID=$id
        R1=$nopatPerpetual.Value-$original.Value
        R2=$finiteBeforePpg.Value-$nopatPerpetual.Value
        R3=$corrected.Value-$finiteBeforePpg.Value
        Final=$corrected.Value
    }
}

$probabilitySum=[decimal]0;$weightedFull=[decimal]0;$weightedDisplayed=[decimal]0
foreach($id in $finalProbability.Keys){
    $probabilitySum += $finalProbability[$id]
    $weightedFull += $finalProbability[$id]*$expected[$id]
    $weightedDisplayed += $finalProbability[$id]*$displayed[$id]
}
if([math]::Abs($probabilitySum-[decimal]1)-gt[decimal]'0.000000001'){throw 'Probability total failed'}
if([math]::Round($weightedFull,2)-ne[decimal]4.57){throw 'Full precision weighted value failed'}
if([math]::Round($weightedDisplayed,2)-ne[decimal]4.57){throw 'Displayed weighted value failed'}

# Confirm the refute-stage change log contains each valuation-changing outcome.
$refuteText=Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
foreach($id in 'O1','O2','O3','O4','O5'){
    if($refuteText-notmatch("\| R1 \| {0} \|"-f$id)){throw "R1 change-log entry missing for $id"}
    if($refuteText-notmatch("\| R2 \| {0} \|"-f$id)){throw "R2 change-log entry missing for $id"}
}
foreach($id in 'O4','O5'){
    if($refuteText-notmatch("\| R3 \| {0} \|"-f$id)){throw "R3 change-log entry missing for $id"}
}

# Parse and validate the exact JSON that the review will emit.
$json=@'
[
  {"name": "Steady Harvest", "probability": 0.18, "fair_value": 2.35},
  {"name": "Modular Growth", "probability": 0.27, "fair_value": 3.49},
  {"name": "Cauchari Buildout", "probability": 0.14, "fair_value": 6.41},
  {"name": "PPG First", "probability": 0.13, "fair_value": 5.06},
  {"name": "Dual Buildout", "probability": 0.18, "fair_value": 9.14},
  {"name": "Operating Impairment", "probability": 0.08, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsedRaw=$json|ConvertFrom-Json
$parsed=@($parsedRaw)
if($parsed.Count-eq1 -and $parsed[0] -is [System.Array]){$parsed=@($parsed[0])}
if($parsed.Count-ne7){throw 'JSON outcome count failed'}
for($i=0;$i-lt7;$i++){
    $id='O'+($i+1)
    $keys=@($parsed[$i].PSObject.Properties.Name)-join','
    if($keys-ne'name,probability,fair_value'){throw "$id JSON fields failed"}
    if($parsed[$i].name-ne$finalNames[$id]){throw "$id JSON name failed"}
    if([decimal]$parsed[$i].probability-ne$finalProbability[$id]){throw "$id JSON probability failed"}
    if([decimal]$parsed[$i].fair_value-ne$displayed[$id]){throw "$id JSON value failed"}
}

'INDEPENDENT VALUE AUDIT'
$audit|Format-Table ID,ExplicitPV,TerminalPV,Equity,PerShare,ModelPerShare,Difference -AutoSize
'SEQUENTIAL EFFECT AUDIT'
$effects|Format-Table ID,R1,R2,R3,Final -AutoSize
[pscustomobject]@{
    ProbabilitySum=$probabilitySum
    WeightedFullPrecision=$weightedFull
    WeightedFromDisplayedCents=$weightedDisplayed
    WeightedRounded=[math]::Round($weightedFull,2)
    JsonParsed=$true
    JsonCount=$parsed.Count
    JsonFields='name,probability,fair_value'
}
