$ErrorActionPreference = 'Stop'

# Compare-stage diagnostics. USD millions except per-share figures.
# Inputs: corrected outcomes and probabilities from 04-refute-recompute.ps1.
$refuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

[decimal]$ShareCount = 830.549940
[decimal]$ExpectedProbability = 1
[decimal]$probabilitySum = ($Os | Measure-Object P -Sum).Sum
if ($probabilitySum -ne $ExpectedProbability) { throw "Probability sum is $probabilitySum" }

$Corrected = @()
foreach ($o in $Os) {
    $calc = Calculate $o $false $true
    $Corrected += [pscustomobject]@{ O=$o; Calc=$calc }
}

Write-Output ('PROBABILITY_SUM={0}; SHARES={1}' -f $probabilitySum,$ShareCount)
Write-Output '|Period|Series|Revenue|Net income|EPS|Owner cash|'
Write-Output '|---|---|---:|---:|---:|---:|'
for ($i=0; $i -lt 2; $i++) {
    [decimal]$weightedRevenue=0
    [decimal]$weightedNI=0
    [decimal]$weightedOwnerCash=0
    foreach ($r0 in $Corrected) {
        $weightedRevenue += $r0.O.P*$r0.Calc.Rows[$i].Revenue
        $weightedNI += $r0.O.P*$r0.Calc.Rows[$i].NI
        $weightedOwnerCash += $r0.O.P*$r0.Calc.Rows[$i].OwnerCash
    }
    $o1=$Corrected | Where-Object {$_.O.Id -eq 'O1'}
    $endDate=('{0}-11-14' -f (2027+$i))
    Write-Output ('|P{0} ending {1}|Probability-weighted model|{2:N3}|{3:N3}|{4:N6}|{5:N3}|' -f ($i+1),$endDate,$weightedRevenue,$weightedNI,($weightedNI/$ShareCount),$weightedOwnerCash)
    Write-Output ('|P{0} ending {1}|O1 highest-probability outcome|{2:N3}|{3:N3}|{4:N6}|{5:N3}|' -f ($i+1),$endDate,$o1.Calc.Rows[$i].Revenue,$o1.Calc.Rows[$i].NI,($o1.Calc.Rows[$i].NI/$ShareCount),$o1.Calc.Rows[$i].OwnerCash)
}

[decimal]$p3WeightedOwnerCash=0
foreach($r0 in $Corrected){ $p3WeightedOwnerCash += $r0.O.P*$r0.Calc.Rows[2].OwnerCash }
$o1Target=$Corrected | Where-Object {$_.O.Id -eq 'O1'}
Write-Output ('P3_ENDING_2029-11-14 weighted_owner_cash={0:N3}; O1_owner_cash={1:N3}' -f $p3WeightedOwnerCash,$o1Target.Calc.Rows[2].OwnerCash)

# Diagnostic only: management's calendar-year FCF targets cannot be translated
# into policy owner cash without a CFO and calendar-quarter allocation.
Write-Output 'MANAGEMENT_FCF_TARGETS: CY2027=3000; CY2028=6000; CY2029=10000'
Write-Output 'CONSENSUS_GAP=NOT_COMPUTABLE; reason=no accessible dated revenue/net-income consensus with source methodology and period definitions'
Write-Output 'OUTSIDE_FAIR_VALUE_BRIDGE=NOT_COMPUTABLE; reason=no accessible method-based BA fair-value report'
