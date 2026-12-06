$ErrorActionPreference = 'Stop'

# Final review of the corrected Bloom Energy outcome model.
# USD millions except shares and per-share amounts.

[decimal]$control=[decimal]2+[decimal]3
if ($control -ne [decimal]5) { throw 'Decimal control failed.' }

# Load the complete driver set and corrected Refute implementation. Suppress its
# report output, then rerun every scenario from the drivers below.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function Assert-Close([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    if ([math]::Abs([double]($Actual-$Expected)) -gt [double]$Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}
function R2D([decimal]$x) { [math]::Round($x,2) }

$expected=@(
    [pscustomobject]@{ID='O1';Name='Power Platform';Probability=[decimal]0.28;FairValue=[decimal]52.95},
    [pscustomobject]@{ID='O2';Name='AI Bridge';Probability=[decimal]0.42;FairValue=[decimal]23.21},
    [pscustomobject]@{ID='O3';Name='Project Retrenchment';Probability=[decimal]0.20;FairValue=[decimal]6.88},
    [pscustomobject]@{ID='O4';Name='Supply Breakdown';Probability=[decimal]0.08;FairValue=[decimal]0.00},
    [pscustomobject]@{ID='O5';Name='Capital Restructuring';Probability=[decimal]0.02;FairValue=[decimal]0.00}
)

# Recompute all five outcomes because Refute restored every outcome mechanism
# and probability, changed O1-O3 values, and changed O4's unfloored tail.
$rerun=@($scenarios | ForEach-Object {
    Run-AuditScenario $_ $debtConsistentShares $false $true $true
})

[decimal]$rawWeighted=0
[decimal]$tableWeighted=0
[decimal]$probabilitySum=0
$review=@()
for ($i=0;$i -lt $expected.Count;$i++) {
    $e=$expected[$i]; $s=$scenarios[$i]; $x=$rerun[$i]
    if ($e.ID -ne $s.ID -or $e.Name -ne $s.Name) { throw "ID/name mismatch at index $i" }
    Assert-Close $s.Probability $e.Probability ([decimal]0.000000001) "$($e.ID) probability"
    Assert-Close (R2D $x.Value) $e.FairValue ([decimal]0.000000001) "$($e.ID) rounded value"

    # Timing, bridge, balance-sheet and discount-factor checks.
    [decimal]$df=1; [decimal]$pvExplicit=0
    for ($j=0;$j -lt $x.Rows.Count;$j++) {
        $row=$x.Rows[$j]
        [datetime]$endDate=([datetime]'2026-11-14').AddYears($j+1)
        if ($j -eq 0 -and $endDate.ToString('yyyy-MM-dd') -ne '2027-11-14') { throw 'P1 timing failed.' }
        if ($j -eq 9 -and $endDate.ToString('yyyy-MM-dd') -ne '2036-11-14') { throw 'P10 timing failed.' }
        $df=$df*([decimal]1+$r)
        Assert-Close $row.DF $df ([decimal]0.000000001) "$($e.ID) P$($j+1) discount factor"
        [decimal]$bridge=$row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow
        Assert-Close $bridge $row.OCF ([decimal]0.000000001) "$($e.ID) P$($j+1) owner cash bridge"
        Assert-Close ($row.PPE+$row.NWC+$row.OtherIC) $row.IC ([decimal]0.000000001) "$($e.ID) P$($j+1) balance sheet"
        $pvExplicit += $row.OCF/$df
    }
    Assert-Close $pvExplicit $x.PVExplicit ([decimal]0.000000001) "$($e.ID) explicit PV"
    if (-not $s.Default) {
        Assert-Close ($x.TailAtP10/$x.Rows[-1].DF) $x.PVTerminal ([decimal]0.000000001) "$($e.ID) terminal discounting"
        Assert-Close ($x.PVExplicit+$x.PVTerminal+$excessAssets) $x.Unfloored ([decimal]0.000000001) "$($e.ID) equity reconciliation"
    } else {
        Assert-Close $x.PVExplicit $x.Unfloored ([decimal]0.000000001) "$($e.ID) default recovery reconciliation"
    }
    Assert-Close ((MaxD $x.Unfloored ([decimal]0))/$debtConsistentShares) $x.Value ([decimal]0.000000001) "$($e.ID) per-share value"

    $rawWeighted += $s.Probability*$x.Value
    $tableWeighted += $e.Probability*$e.FairValue
    $probabilitySum += $e.Probability
    $review += [pscustomobject]@{ID=$e.ID;Reported=$e.FairValue;Recomputed=$x.Value;Rounded=R2D $x.Value;PVExplicit=$x.PVExplicit;PVTerminal=$x.PVTerminal;Unfloored=$x.Unfloored}
}

Assert-Close $probabilitySum ([decimal]1) ([decimal]0.000000001) 'Probability sum'
if ((@($expected.ID | Select-Object -Unique)).Count -ne $expected.Count) { throw 'Outcome IDs are not unique.' }
Assert-Close (R2D $rawWeighted) ([decimal]25.95) ([decimal]0.000000001) 'Raw weighted fair value'
Assert-Close (R2D $tableWeighted) ([decimal]25.95) ([decimal]0.000000001) 'Displayed-table weighted fair value'

# Baseline classification touched by R8: treating the managed-services repayment
# as other reinvestment must leave mechanical TTM owner cash unchanged.
[decimal]$reviewOtherReinvestment=[decimal]287.488+[decimal]38.498+[decimal]20.058
[decimal]$reviewNetBorrowing=[decimal]1522.708
[decimal]$reviewTTMOwnerCash=[decimal]518.306+[decimal]54.014-[decimal]254.264-[decimal]-68.314-$reviewOtherReinvestment+$reviewNetBorrowing
Assert-Close $reviewOtherReinvestment ([decimal]346.044) ([decimal]0.000000001) 'R8 other reinvestment'
Assert-Close $reviewTTMOwnerCash ([decimal]1563.034) ([decimal]0.000000001) 'R8 TTM owner cash'

# Confirm that the Refute report recorded every applied finding and that its
# value-changing R3-R5 rows include before/after value text.
$refuteText=Get-Content -Raw "$PSScriptRoot\04-refute-attempt-1\attempt-candidate.md"
foreach ($finding in @('R1','R2','R3','R4','R5','R6','R7','R8')) {
    if ($refuteText -notmatch "\| $finding \|") { throw "Missing applied finding $finding in Refute ledger/change material." }
}
foreach ($finding in @('R3','R4','R5')) {
    if ($refuteText -notmatch "\| $finding \| O1") { throw "Missing before/after change-log row for $finding." }
}

# Reproduce the sequential value effects stated for the three value-changing
# applied findings. R1/R2 and R6-R8 are presentation/classification changes with
# zero valuation effect.
$effectExpected=@(
    [pscustomobject]@{Finding='R3';From=0;To=1;O1=[decimal]2.23;O2=[decimal]0.95;O3=[decimal]0.27;Weighted=[decimal]1.08},
    [pscustomobject]@{Finding='R4';From=1;To=2;O1=[decimal]0.01;O2=[decimal]0.02;O3=[decimal]0.06;Weighted=[decimal]0.03},
    [pscustomobject]@{Finding='R5';From=2;To=3;O1=[decimal]-2.62;O2=[decimal]-0.37;O3=[decimal]0.01;Weighted=[decimal]-0.89}
)
$effectReview=@()
foreach ($e in $effectExpected) {
    [decimal]$o1=R2D ($versions[$e.To].Results[0].Value-$versions[$e.From].Results[0].Value)
    [decimal]$o2=R2D ($versions[$e.To].Results[1].Value-$versions[$e.From].Results[1].Value)
    [decimal]$o3=R2D ($versions[$e.To].Results[2].Value-$versions[$e.From].Results[2].Value)
    [decimal]$weighted=R2D ($versions[$e.To].Weighted-$versions[$e.From].Weighted)
    Assert-Close $o1 $e.O1 ([decimal]0.000000001) "$($e.Finding) O1 effect"
    Assert-Close $o2 $e.O2 ([decimal]0.000000001) "$($e.Finding) O2 effect"
    Assert-Close $o3 $e.O3 ([decimal]0.000000001) "$($e.Finding) O3 effect"
    Assert-Close $weighted $e.Weighted ([decimal]0.000000001) "$($e.Finding) weighted effect"
    $effectReview += [pscustomobject]@{Finding=$e.Finding;O1=$o1;O2=$o2;O3=$o3;Weighted=$weighted}
}

# Exact final JSON. Validate that it is a bare array, has one object per outcome,
# contains exactly the three required fields, and repeats the table.
$json=@'
[
  {"name": "Power Platform", "probability": 0.28, "fair_value": 52.95},
  {"name": "AI Bridge", "probability": 0.42, "fair_value": 23.21},
  {"name": "Project Retrenchment", "probability": 0.20, "fair_value": 6.88},
  {"name": "Supply Breakdown", "probability": 0.08, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed=$json | ConvertFrom-Json
if ($parsed.Count -ne $expected.Count) { throw "JSON outcome count failed: parsed=$($parsed.Count) expected=$($expected.Count)." }
for ($i=0;$i -lt $parsed.Count;$i++) {
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or @($propertyNames | Where-Object {$_ -notin @('name','probability','fair_value')}).Count -ne 0) { throw "JSON shape failed at index $i" }
    if ($parsed[$i].name -ne $expected[$i].Name) { throw "JSON name failed at index $i" }
    Assert-Close ([decimal]$parsed[$i].probability) $expected[$i].Probability ([decimal]0.000000001) "JSON probability $i"
    Assert-Close ([decimal]$parsed[$i].fair_value) $expected[$i].FairValue ([decimal]0.000000001) "JSON fair value $i"
}

Write-Output "Decimal test: $control"
Write-Output "FINAL OUTCOME RECOMPUTATION"
@($review | ForEach-Object {[pscustomobject]@{ID=$_.ID;Reported=$_.Reported;Recomputed=R2D $_.Recomputed;PVExplicit=R2D $_.PVExplicit;PVTerminal=R2D $_.PVTerminal;Unfloored=R2D $_.Unfloored}}) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "Probability sum: $probabilitySum"
Write-Output "Raw weighted value: $rawWeighted"
Write-Output "Weighted from displayed values: $tableWeighted"
Write-Output "Both rounded: $(R2D $rawWeighted) / $(R2D $tableWeighted)"
Write-Output "R8 baseline: other reinvestment=$reviewOtherReinvestment; net borrowing=$reviewNetBorrowing; owner cash=$reviewTTMOwnerCash"
Write-Output "APPLIED VALUE-EFFECT RECOMPUTATION"
$effectReview | Format-Table -AutoSize | Out-String -Width 140 | Write-Output
Write-Output "JSON parsed and matched: $($parsed.Count) outcomes, exactly 3 fields each"
