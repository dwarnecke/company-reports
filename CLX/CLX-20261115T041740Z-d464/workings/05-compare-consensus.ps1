$ErrorActionPreference = 'Stop'

# CLX Stage 05 Compare calculations.
# Monetary values are USD millions; rates are decimals; per-share values are USD.

function DPow([decimal]$Base, [int]$Exponent) {
    $answer = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $answer *= $Base } }
    return $answer
}

Write-Output 'KNOWN DECIMAL TEST'
Write-Output ('1.5 + 2.5 = {0}' -f ([decimal]1.5 + [decimal]2.5))

# Run constants and outside consensus inputs.
$runShares = [decimal]121.555396
$outsideShares = [decimal]121.147
$q1FY27Revenue = [decimal]1905
$q1FY27NetIncome = [decimal]170
$consensus = @{
    FY27 = @{Revenue=[decimal]7638; NetIncome=[decimal]679.2}
    FY28 = @{Revenue=[decimal]7808; NetIncome=[decimal]762.2}
    FY29 = @{Revenue=[decimal]8011; NetIncome=[decimal]802.3}
}

# Rebase fiscal consensus to the model's Nov. 14 annual periods using the same
# convention as the model: 7.5 months of one fiscal year plus 4.5 months of the next.
$consensusP1Revenue = ($consensus.FY27.Revenue-$q1FY27Revenue)*[decimal]7.5/[decimal]9 + $consensus.FY28.Revenue*[decimal]4.5/[decimal]12
$consensusP1NI = ($consensus.FY27.NetIncome-$q1FY27NetIncome)*[decimal]7.5/[decimal]9 + $consensus.FY28.NetIncome*[decimal]4.5/[decimal]12
$consensusP2Revenue = $consensus.FY28.Revenue*[decimal]7.5/[decimal]12 + $consensus.FY29.Revenue*[decimal]4.5/[decimal]12
$consensusP2NI = $consensus.FY28.NetIncome*[decimal]7.5/[decimal]12 + $consensus.FY29.NetIncome*[decimal]4.5/[decimal]12

# Load the model schedules, whose operating rows are unchanged by the refute-stage
# terminal-value correction. Suppress the model's presentation output.
. .\03-model-dcf.ps1 *> $null

$operating = @()
foreach ($result in $modelResults) {
    $operating += [pscustomobject]@{
        ID=$result.Outcome.ID
        Probability=$result.Outcome.Probability
        P1Revenue=$result.BaseModel.Rows[0].Revenue
        P1NI=$result.BaseModel.Rows[0].NetIncomeCommon
        P2Revenue=$result.BaseModel.Rows[1].Revenue
        P2NI=$result.BaseModel.Rows[1].NetIncomeCommon
    }
}

[decimal]$weightedP1Revenue=0; [decimal]$weightedP1NI=0
[decimal]$weightedP2Revenue=0; [decimal]$weightedP2NI=0
foreach ($row in $operating) {
    $weightedP1Revenue += $row.Probability*$row.P1Revenue
    $weightedP1NI += $row.Probability*$row.P1NI
    $weightedP2Revenue += $row.Probability*$row.P2Revenue
    $weightedP2NI += $row.Probability*$row.P2NI
}
# O5 has 3% probability and no post-event operating statements, so its contribution is zero.
$o2 = $operating | Where-Object ID -eq 'O2'

function Gap-Row([string]$Period,[decimal]$ConsensusRevenue,[decimal]$ConsensusNI,[decimal]$ModelRevenue,[decimal]$ModelNI) {
    $netMargin = $ModelNI/$ModelRevenue
    $gap = $ConsensusNI-$ModelNI
    $scale = ($ConsensusRevenue-$ModelRevenue)*$netMargin
    $basisAndMargin = $gap-$scale
    return [pscustomobject]@{
        Period=$Period; ConsensusNI=$ConsensusNI; ModelNI=$ModelNI; Gap=$gap
        RevenueGap=($ConsensusRevenue-$ModelRevenue); ModelNetMargin=$netMargin
        Scale=$scale; BasisPlusMargin=$basisAndMargin
    }
}

$gapP1=Gap-Row 'P1' $consensusP1Revenue $consensusP1NI $o2.P1Revenue $o2.P1NI
$gapP2=Gap-Row 'P2' $consensusP2Revenue $consensusP2NI $o2.P2Revenue $o2.P2NI

Write-Output "`nCONSENSUS REBASE"
[pscustomobject]@{Period='P1';Revenue=$consensusP1Revenue;NetIncome=$consensusP1NI;EPS=$consensusP1NI/$runShares} | Format-List | Out-String | Write-Output
[pscustomobject]@{Period='P2';Revenue=$consensusP2Revenue;NetIncome=$consensusP2NI;EPS=$consensusP2NI/$runShares} | Format-List | Out-String | Write-Output

Write-Output "`nMODEL COMPARISON"
@(
    [pscustomobject]@{Period='P1';Series='Probability-weighted';Revenue=$weightedP1Revenue;NetIncome=$weightedP1NI;EPS=$weightedP1NI/$runShares},
    [pscustomobject]@{Period='P1';Series='O2 Managed Repair';Revenue=$o2.P1Revenue;NetIncome=$o2.P1NI;EPS=$o2.P1NI/$runShares},
    [pscustomobject]@{Period='P2';Series='Probability-weighted';Revenue=$weightedP2Revenue;NetIncome=$weightedP2NI;EPS=$weightedP2NI/$runShares},
    [pscustomobject]@{Period='P2';Series='O2 Managed Repair';Revenue=$o2.P2Revenue;NetIncome=$o2.P2NI;EPS=$o2.P2NI/$runShares}
) | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nO2 NET-INCOME GAP"
@($gapP1,$gapP2) | Format-List | Out-String | Write-Output

# Load the corrected terminal-value functions and calculate method diagnostics.
. .\04-refute-recompute.ps1 *> $null

function Weighted-Value([decimal]$Rate) {
    [decimal]$value=0
    foreach ($case in $cases) {
        $v=Recompute-Case $case $Rate $L $false
        $value += $case.Probability*$v.CorrectPerShare
    }
    return $value # O5 contributes zero.
}

function Rate-Diagnostic-Rows([decimal]$Rate,[string]$Label) {
    $rows=@()
    foreach ($case in $cases) {
        $base=Recompute-Case $case ([decimal]0.0956) $L $false
        $alt=Recompute-Case $case $Rate $L $false
        $rows += [pscustomobject]@{Convention=$Label;Outcome=$case.ID;Value=$alt.CorrectPerShare;Effect=$alt.CorrectPerShare-$base.CorrectPerShare}
    }
    return $rows
}

$correctedBase = Weighted-Value ([decimal]0.0956)
$morningstarRate = Weighted-Value ([decimal]0.0700)
$mchRate = Weighted-Value ([decimal]0.0750)
$sweetValueRate = Weighted-Value ([decimal]0.0690)

# Diagnostic: impose an 18% period-10 EBIT margin in every operating outcome,
# preserving all other outcome drivers and the corrected terminal calculation.
[decimal]$margin18Value=0
$marginRows=@()
foreach ($case in $cases) {
    $base=Recompute-Case $case ([decimal]0.0956) $L $false
    $old=$case.EBIT[2]
    $case.EBIT[2]=[decimal]0.18
    $v=Recompute-Case $case ([decimal]0.0956) $L $false
    $margin18Value += $case.Probability*$v.CorrectPerShare
    $marginRows += [pscustomobject]@{Convention='P10 EBIT margin = 18%';Outcome=$case.ID;Value=$v.CorrectPerShare;Effect=$v.CorrectPerShare-$base.CorrectPerShare}
    $case.EBIT[2]=$old
}

$weightedEquity = $correctedBase*$runShares
$outsideShareValue = $weightedEquity/$outsideShares
$shareRows=@()
foreach ($case in $cases) {
    $base=Recompute-Case $case ([decimal]0.0956) $L $false
    $alt=$base.CorrectPerShare*$runShares/$outsideShares
    $shareRows += [pscustomobject]@{Convention='121.147m shares';Outcome=$case.ID;Value=$alt;Effect=$alt-$base.CorrectPerShare}
}

Write-Output "`nOUTSIDE-METHOD DIAGNOSTICS"
@(
    [pscustomobject]@{Convention='Corrected base';Value=$correctedBase;Effect=[decimal]0},
    [pscustomobject]@{Convention='r = 7.00%';Value=$morningstarRate;Effect=$morningstarRate-$correctedBase},
    [pscustomobject]@{Convention='r = 7.50%';Value=$mchRate;Effect=$mchRate-$correctedBase},
    [pscustomobject]@{Convention='r = 6.90%';Value=$sweetValueRate;Effect=$sweetValueRate-$correctedBase},
    [pscustomobject]@{Convention='P10 EBIT margin = 18% in O1-O4';Value=$margin18Value;Effect=$margin18Value-$correctedBase},
    [pscustomobject]@{Convention='121.147m shares';Value=$outsideShareValue;Effect=$outsideShareValue-$correctedBase}
) | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nPER-OUTCOME DIAGNOSTICS"
@(
    Rate-Diagnostic-Rows ([decimal]0.0700) 'r = 7.00%'
    Rate-Diagnostic-Rows ([decimal]0.0750) 'r = 7.50%'
    Rate-Diagnostic-Rows ([decimal]0.0690) 'r = 6.90%'
    $marginRows
    $shareRows
) | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nIDENTITY CHECKS"
Write-Output ('Probability-weighted operating probability represented={0}; with O5={1}' -f (($operating | Measure-Object Probability -Sum).Sum),([decimal]0.03))
Write-Output ('P1 gap identity: {0} = scale {1} + basis-and-margin {2}' -f $gapP1.Gap,$gapP1.Scale,$gapP1.BasisPlusMargin)
Write-Output ('P2 gap identity: {0} = scale {1} + basis-and-margin {2}' -f $gapP2.Gap,$gapP2.Scale,$gapP2.BasisPlusMargin)
