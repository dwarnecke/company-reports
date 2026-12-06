# Inputs: USD millions except per-share figures. All arithmetic is [decimal].
[decimal]$Tolerance = 0.000000001
[decimal]$PrintedA = 17.80
[decimal]$PrintedB = 12.67
[decimal]$PrintedC = 6.08
[decimal]$PrintedD = 11.59
[decimal]$PrintedE = 0.00
[decimal]$ProbabilityA = 0.30
[decimal]$ProbabilityB = 0.45
[decimal]$ProbabilityC = 0.15
[decimal]$ProbabilityD = 0.08
[decimal]$ProbabilityE = 0.02
[decimal]$ReportedReceivables = 4106
[decimal]$LitigationIndemnificationReceivable = 76
[decimal]$Inventory = 2661
[decimal]$AccountsPayable = 2514
[decimal]$DeferredRevenue = 67
[decimal]$ReportedDebt = 1004
[decimal]$ReportedCommonEquity = 11881
[decimal]$ReportedNci = 239
[decimal]$ReportedCash = 1798
[decimal]$ReportedSecurities = 1

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the corrected driver schedules, suppressing their report output while retaining variables.
$RefuteOutput = . .\04-refute-recompute.ps1

function Abs-Decimal([decimal]$value) {
    if ($value -lt 0) { return -$value }
    return $value
}

function Revalue-FromFinalRows([string]$id) {
    $forecast = $Corrected[$id]
    $case = $Cases[$id]
    [decimal]$pvExplicit = 0
    foreach ($row in $forecast.Rows) {
        $pvExplicit += [decimal]$row.OCF * [decimal]$row.DF
    }

    $p10 = $forecast.Rows[9]
    [decimal]$terminalReturn = if ($null -eq $case.MoatR) { $R } else { [decimal]$case.MoatR }
    [decimal]$period11Revenue = [decimal]$p10.Sales * (1 + [decimal]$case.G)
    [decimal]$period11Ebit = $period11Revenue * [decimal]$case.OM[9]
    [decimal]$period11Nopat = $period11Ebit * (1 - $TaxRate)
    [decimal]$period11NetInvestment = ([decimal]$case.G / $terminalReturn) * $period11Nopat
    [decimal]$period11Interest = [decimal]$p10.Debt * $DebtRate
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $TaxRate } else { 0 }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax - 10
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $LCorrect * $period11NetInvestment
    [decimal]$terminalValue = $period11OwnerCashFlow / ($R - [decimal]$case.G)
    [decimal]$pvTerminal = $terminalValue * [decimal]$p10.DF
    [decimal]$unfloored = ($pvExplicit + $pvTerminal + $ExcessAssets) / $Shares
    [decimal]$fairValue = if ($unfloored -gt 0) { $unfloored } else { 0 }

    return [pscustomobject]@{
        ID = $id
        PVExplicit = $pvExplicit
        Period11Nopat = $period11Nopat
        Period11NetInvestment = $period11NetInvestment
        Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        Unfloored = $unfloored
        FairValue = $fairValue
    }
}

function Assert-Close([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$allowed) {
    if ((Abs-Decimal ($actual - $expected)) -gt $allowed) {
        throw ($label + ' failed: actual=' + $actual + '; expected=' + $expected)
    }
}

# Small known calculation before the valuation checks.
[decimal]$known = 1
$known *= [decimal]1.10
$known *= [decimal]1.10
Assert-Close 'Known repeated multiplication' $known ([decimal]1.21) $Tolerance

# Recheck the two baseline corrections touched by R2 and R3.
[decimal]$reportedNwc = $ReportedReceivables + $Inventory - $AccountsPayable - $DeferredRevenue
[decimal]$correctedOperatingNwc = ($ReportedReceivables - $LitigationIndemnificationReceivable) + $Inventory - $AccountsPayable - $DeferredRevenue
[decimal]$reviewInvestedCapital = $ReportedDebt + $ReportedCommonEquity + $ReportedNci - $ReportedCash - $ReportedSecurities
[decimal]$reviewDebtShare = $ReportedDebt / $reviewInvestedCapital
Assert-Close 'R2 reported NWC' $reportedNwc ([decimal]4186) $Tolerance
Assert-Close 'R2 corrected NWC' $correctedOperatingNwc ([decimal]4110) $Tolerance
Assert-Close 'R3 invested capital' $reviewInvestedCapital ([decimal]11325) $Tolerance
Assert-Close 'R3 debt share' $reviewDebtShare $LCorrect $Tolerance

# Independent revaluation from final schedule rows and terminal drivers.
$ReviewValues = [ordered]@{}
$ReviewP10Investment = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $ReviewValues[$id] = Revalue-FromFinalRows $id
    Assert-Close ($id + ' independent value') ([decimal]$ReviewValues[$id].FairValue) ([decimal]$Corrected[$id].Value) $Tolerance
    $case = $Cases[$id]
    [decimal]$terminalReturn = if ($null -eq $case.MoatR) { $R } else { [decimal]$case.MoatR }
    [decimal]$requiredP10Investment = ([decimal]$case.G / $terminalReturn) * [decimal]$Corrected[$id].Rows[9].NOPAT
    $ReviewP10Investment[$id] = $requiredP10Investment
    Assert-Close ($id + ' P10 sustainable investment fade') ([decimal]$Corrected[$id].Rows[9].NetInv) $requiredP10Investment $Tolerance
}

# Distress waterfall and floor.
[decimal]$reviewDistressUnfloored = ($DistressAssets - $DistressClaims) / $Shares
[decimal]$reviewDistressValue = if ($reviewDistressUnfloored -gt 0) { $reviewDistressUnfloored } else { 0 }
Assert-Close 'E distress unfloored' $reviewDistressUnfloored $DistressUnfloored $Tolerance
Assert-Close 'E distress floored' $reviewDistressValue $DistressValue $Tolerance

# Reproduce each applied Refute finding's weighted effect.
[decimal]$reviewR1Effect = $AfterR1Weighted - $OriginalWeighted
[decimal]$reviewR2Effect = $AfterR2Weighted - $AfterR1Weighted
[decimal]$reviewR3Effect = $CorrectedWeighted - $AfterR2Weighted
[decimal]$reviewTotalEffect = $CorrectedWeighted - $OriginalWeighted
Assert-Close 'R1 weighted effect rounds to -0.42' ([decimal]::Round($reviewR1Effect,2)) ([decimal]-0.42) $Tolerance
Assert-Close 'R2 weighted effect rounds to -0.10' ([decimal]::Round($reviewR2Effect,2)) ([decimal]-0.10) $Tolerance
Assert-Close 'R3 weighted effect rounds to +0.02' ([decimal]::Round($reviewR3Effect,2)) ([decimal]0.02) $Tolerance
Assert-Close 'Total refute effect rounds to -0.50' ([decimal]::Round($reviewTotalEffect,2)) ([decimal]-0.50) $Tolerance

# Final table checks, including the printed-value weighted total.
$FinalRows = @(
    [pscustomobject]@{ID='A';Name='Innovation compounds';Probability=$ProbabilityA;FairValue=$PrintedA},
    [pscustomobject]@{ID='B';Name='Scale replacement';Probability=$ProbabilityB;FairValue=$PrintedB},
    [pscustomobject]@{ID='C';Name='Commercial erosion';Probability=$ProbabilityC;FairValue=$PrintedC},
    [pscustomobject]@{ID='D';Name='Legacy overhang';Probability=$ProbabilityD;FairValue=$PrintedD},
    [pscustomobject]@{ID='E';Name='Distress';Probability=$ProbabilityE;FairValue=$PrintedE}
)
[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
foreach ($row in $FinalRows) {
    if ([string]::IsNullOrWhiteSpace($row.ID) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Outcome identity missing.' }
    $probabilitySum += [decimal]$row.Probability
    $printedWeighted += [decimal]$row.Probability * [decimal]$row.FairValue
    if ([decimal]$row.Probability -ge [decimal]0.10) {
        Assert-Close ($row.ID + ' five-point probability step') (([decimal]$row.Probability * 20) % 1) 0 $Tolerance
    } else {
        Assert-Close ($row.ID + ' one-point probability step') (([decimal]$row.Probability * 100) % 1) 0 $Tolerance
    }
}
Assert-Close 'Probability sum' $probabilitySum 1 $Tolerance
Assert-Close 'Printed weighted value rounds to 12.88' ([decimal]::Round($printedWeighted,2)) ([decimal]12.88) $Tolerance
Assert-Close 'Unrounded weighted value rounds to 12.88' ([decimal]::Round($CorrectedWeighted,2)) ([decimal]12.88) $Tolerance

# Every changed A-D outcome must appear under each applied Refute finding in the Refute change log.
$AppliedFindings = @('R1','R2','R3')
$ChangedOutcomeIds = @('A','B','C','D')
foreach ($finding in $AppliedFindings) {
    foreach ($id in $ChangedOutcomeIds) {
        $needle = '| ' + $finding + ' | ' + $id + ' |'
        $refuteDocument = Get-Content ..\04-refute.md -Raw
        if (-not $refuteDocument.Contains($needle)) { throw ('Missing change-log row ' + $finding + '/' + $id) }
    }
}

# Validate the exact JSON schema and values that will be printed in the Review deliverable.
$JsonRows = @(
    [ordered]@{name='Innovation compounds';probability=[decimal]0.30;fair_value=[decimal]17.80},
    [ordered]@{name='Scale replacement';probability=[decimal]0.45;fair_value=[decimal]12.67},
    [ordered]@{name='Commercial erosion';probability=[decimal]0.15;fair_value=[decimal]6.08},
    [ordered]@{name='Legacy overhang';probability=[decimal]0.08;fair_value=[decimal]11.59},
    [ordered]@{name='Distress';probability=[decimal]0.02;fair_value=[decimal]0.00}
)
$json = $JsonRows | ConvertTo-Json -Depth 3 -Compress
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw ('JSON schema failed at index ' + $i) }
    if ($parsed[$i].name -ne $FinalRows[$i].Name) { throw ('JSON name failed at index ' + $i) }
    Assert-Close ('JSON probability index ' + $i) ([decimal]$parsed[$i].probability) ([decimal]$FinalRows[$i].Probability) $Tolerance
    Assert-Close ('JSON value index ' + $i) ([decimal]$parsed[$i].fair_value) ([decimal]$FinalRows[$i].FairValue) $Tolerance
}

Write-Output ('Known check: {0:N2}' -f $known)
Write-Output ('Baseline R2 reported/corrected NWC: {0:N1} / {1:N1}' -f $reportedNwc,$correctedOperatingNwc)
Write-Output ('Baseline R3 invested capital/debt share: {0:N1} / {1:P6}' -f $reviewInvestedCapital,$reviewDebtShare)
foreach ($id in @('A','B','C','D')) {
    $v = $ReviewValues[$id]
    Write-Output ('{0}: explicit PV {1:N4}; P10 investment {2:N4}; P11 NOPAT {3:N4}; P11 investment {4:N4}; P11 OCF {5:N4}; TV {6:N4}; PVTV {7:N4}; value {8:N4}; prior {9:N4}' -f $id,$v.PVExplicit,$ReviewP10Investment[$id],$v.Period11Nopat,$v.Period11NetInvestment,$v.Period11OwnerCashFlow,$v.TerminalValue,$v.PVTerminal,$v.FairValue,$Corrected[$id].Value)
}
Write-Output ('E: assets {0:N1}; claims {1:N1}; unfloored {2:N4}; floored {3:N2}' -f $DistressAssets,$DistressClaims,$reviewDistressUnfloored,$reviewDistressValue)
Write-Output ('Finding effects R1/R2/R3/total: {0:N4} / {1:N4} / {2:N4} / {3:N4}' -f $reviewR1Effect,$reviewR2Effect,$reviewR3Effect,$reviewTotalEffect)
Write-Output ('Probability sum: {0:N10}; weighted from printed values: {1:N4}; weighted unrounded schedules: {2:N4}' -f $probabilitySum,$printedWeighted,$CorrectedWeighted)
Write-Output ('JSON parses and matches: ' + $json)
