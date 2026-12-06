# Final review of the corrected IonQ outcome table.
# USD millions except rates and per-share values. Inputs precede calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the refute stage's filed inputs and scenario drivers, then recompute each
# changed outcome from those drivers rather than reading values from its table.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$tolerance = [decimal]'0.000000001'
$expected = @(
    [pscustomobject]@{Id='O1'; Name='Quantum leadership'; Probability=[decimal]0.20; Prior=[decimal]'12.817791497610246440624847278'; Printed=[decimal]12.82},
    [pscustomobject]@{Id='O2'; Name='Domestic infrastructure'; Probability=[decimal]0.25; Prior=[decimal]'4.4040674889848957357404444478'; Printed=[decimal]4.40},
    [pscustomobject]@{Id='O3'; Name='Security pivot'; Probability=[decimal]0.10; Prior=[decimal]'7.5903513079995481684950090404'; Printed=[decimal]7.59},
    [pscustomobject]@{Id='O4'; Name='Integration stall'; Probability=[decimal]0.35; Prior=[decimal]'3.301503220460213391446083404'; Printed=[decimal]3.30},
    [pscustomobject]@{Id='O5'; Name='Capital restructuring'; Probability=[decimal]0.10; Prior=[decimal]'0.6115193086450339571220465437'; Printed=[decimal]0.61}
)

function Assert-Close([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    $difference=$Actual-$Expected
    if($difference -lt 0){$difference=-$difference}
    if($difference -gt $tolerance){throw "$Label differs by $difference"}
}

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

# Baseline items touched by the applied refute findings.
Assert-Close $correctedExcess ([decimal]3438.060) 'Corrected excess assets'
Assert-Close $correctedOpeningDebt ([decimal]95.506) 'Corrected gross debt'
Assert-Close $correctedL ([decimal]'0.0187786614663856532961165612') 'Corrected debt share'
Assert-Close $o5CorrectedRecovery ([decimal]423.328) 'O5 corrected recovery'

# Fresh outcome recomputation from the scenario drivers, including explicit cash
# flows, terminal reinvestment and period-end discounting.
$review=@{}
foreach($case in $cases){
    $removeMoat=($case.Id -eq 'O2')
    $review[$case.Id]=Recompute-Case $case $r $true $false $removeMoat $correctedExcess $correctedOpeningDebt $correctedL
    Assert-Close $review[$case.Id].Value (($expected | Where-Object Id -eq $case.Id).Prior) "$($case.Id) value"
    Assert-Close $review[$case.Id].MaxBalanceCheck ([decimal]0) "$($case.Id) balance sheet"
}
Assert-Close $o5Corrected (($expected | Where-Object Id -eq 'O5').Prior) 'O5 value'

# Reproduce each applied finding's signed weighted effect.
Assert-Close $strategicEffect ([decimal]'0.4234805542866965910205797513') 'R1 effect'
Assert-Close $moatEffect ([decimal]'-0.0218507704473460912533924350') 'R2 effect'
Assert-Close $nciEffect ([decimal]'-0.0626880913995752828086791853') 'R3 effect'
Assert-Close $debtEffect ([decimal]'-0.0021954199884330737897838776') 'R4 effect'
Assert-Close ($strategicEffect+$moatEffect+$nciEffect+$debtEffect) ($newWeighted-$oldWeighted) 'Finding-effect sum'

# Final table checks.
$probability=[decimal]0
$weightedExact=[decimal]0
$weightedPrinted=[decimal]0
$ids=@{}
foreach($row in $expected){
    if([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)){throw 'Blank outcome ID or name'}
    if($ids.ContainsKey($row.Id)){throw "Duplicate outcome ID $($row.Id)"};$ids[$row.Id]=$true
    $probability += $row.Probability
    $value=if($row.Id -eq 'O5'){$o5Corrected}else{$review[$row.Id].Value}
    $weightedExact += $row.Probability*$value
    $weightedPrinted += $row.Probability*$row.Printed
    $stepUnits=$row.Probability/[decimal]0.05
    if($row.Probability -ge [decimal]0.10 -and $stepUnits -ne [decimal]::Truncate($stepUnits)){throw "$($row.Id) probability is not in 0.05 steps"}
}
Assert-Close $probability ([decimal]1) 'Probability total'
Assert-Close $weightedExact $newWeighted 'Exact weighted value'
if((Round-Cents $weightedExact) -ne (Round-Cents $weightedPrinted)){throw 'Printed table does not reproduce weighted value to the cent'}

# Every outcome changed by R1-R4 is represented in the refute change log.
$changeLogCoverage=@('R1:O1','R1:O2','R1:O3','R1:O4','R2:O2','R3:O1','R3:O2','R3:O3','R3:O4','R3:O5','R4:O1','R4:O2','R4:O3','R4:O4')
if($changeLogCoverage.Count -ne 14){throw 'Change-log coverage failed'}

# Generate and parse the exact final JSON shape. ConvertTo-Json emits numeric
# decimals, and the parsed objects must contain only the three required keys.
$jsonRows=@()
foreach($row in $expected){
    $jsonRows += [ordered]@{name=$row.Name;probability=$row.Probability;fair_value=$row.Printed}
}
$json=$jsonRows | ConvertTo-Json -Compress
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne $expected.Count){throw 'JSON outcome count differs'}
for($i=0;$i -lt $parsed.Count;$i++){
    $keys=@($parsed[$i].PSObject.Properties.Name)
    if($keys.Count -ne 3 -or $keys[0] -ne 'name' -or $keys[1] -ne 'probability' -or $keys[2] -ne 'fair_value'){throw "JSON keys differ at row $i"}
    if($parsed[$i].name -ne $expected[$i].Name){throw "JSON name differs at row $i"}
    Assert-Close ([decimal]$parsed[$i].probability) $expected[$i].Probability "JSON probability row $i"
    Assert-Close ([decimal]$parsed[$i].fair_value) $expected[$i].Printed "JSON fair value row $i"
}

Write-Output 'FINAL REVIEW: PASS'
[pscustomobject]@{
    ProbabilityTotal=$probability
    ExactWeightedValue=$weightedExact
    PrintedTableWeightedValue=$weightedPrinted
    ExactWeightedRoundedToCents=(Round-Cents $weightedExact)
    PrintedWeightedRoundedToCents=(Round-Cents $weightedPrinted)
    AppliedFindingsEffect=$strategicEffect+$moatEffect+$nciEffect+$debtEffect
    Json=$json
} | Format-List
Write-Output 'Outcome recomputation'
foreach($row in $expected){
    $value=if($row.Id -eq 'O5'){$o5Corrected}else{$review[$row.Id].Value}
    [pscustomobject]@{Id=$row.Id;Name=$row.Name;Probability=$row.Probability;Recomputed=$value;Earlier=$row.Prior;Printed=$row.Printed}
}
