$ErrorActionPreference = 'Stop'

# Compare-stage calculations for PayPal. Dollar amounts are USD millions,
# shares are millions, and rates are decimals. This script first runs the
# independently rebuilt Refute schedules to obtain their corrected cash flows,
# then calculates date-rebased consensus comparisons and isolated outside-
# method convention diagnostics.

function D([string]$Value) { [decimal]$Value }
function R2([decimal]$Value) { [math]::Round($Value, 2) }
function R3([decimal]$Value) { [math]::Round($Value, 3) }

# Required decimal arithmetic check.
$knownAdd = (D '2') + (D '3')
$knownDivide = (D '12') / (D '4')
if ($knownAdd -ne (D '5') -or $knownDivide -ne (D '3')) {
    throw 'Decimal arithmetic sanity check failed.'
}

# The refute script independently states all forecast inputs and leaves its
# corrected schedules in $corrected and its O5 cash flows in $failureRows.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# S&P Global Market Intelligence consensus surfaced by Simply Wall St on
# 2026-11-15. "Earnings" is GAAP net income: the historical FY2025 row is
# $5,233m, identical to PayPal's filed FY2025 GAAP net income.
$consensus = @{
    FY2026 = [pscustomobject]@{Revenue=D '34534'; NetIncome=D '4444'}
    FY2027 = [pscustomobject]@{Revenue=D '35910'; NetIncome=D '4621'}
    FY2028 = [pscustomobject]@{Revenue=D '37529'; NetIncome=D '4642'}
}

# Period 1 is 2026-11-16 through 2027-11-15: 46/365 of FY2026 plus
# 319/365 of FY2027. Period 2 is 2027-11-16 through 2028-11-15:
# 46/365 of FY2027 plus 320/366 of leap-year FY2028.
$p1OldDays = D '46'; $p1NewDays = D '319'; $days2026 = D '365'; $days2027 = D '365'
$p2OldDays = D '46'; $p2NewDays = D '320'; $days2028 = D '366'
$consensusP1Revenue = $consensus.FY2026.Revenue*$p1OldDays/$days2026 + $consensus.FY2027.Revenue*$p1NewDays/$days2027
$consensusP1NetIncome = $consensus.FY2026.NetIncome*$p1OldDays/$days2026 + $consensus.FY2027.NetIncome*$p1NewDays/$days2027
$consensusP2Revenue = $consensus.FY2027.Revenue*$p2OldDays/$days2027 + $consensus.FY2028.Revenue*$p2NewDays/$days2028
$consensusP2NetIncome = $consensus.FY2027.NetIncome*$p2OldDays/$days2027 + $consensus.FY2028.NetIncome*$p2NewDays/$days2028

# Model period 1 and 2 net income and revenue. O1-O4 are the corrected Refute
# schedules; the refute corrections do not change these income statement rows.
$modelSeries = @()
for ($i=0; $i -lt $corrected.Count; $i++) {
    $modelSeries += [pscustomobject]@{
        ID=$corrected[$i].ID
        Probability=$corrected[$i].Probability
        P1Revenue=$corrected[$i].Rows[0].Revenue
        P1NetIncome=$corrected[$i].Rows[0].NetIncome
        P2Revenue=$corrected[$i].Rows[1].Revenue
        P2NetIncome=$corrected[$i].Rows[1].NetIncome
    }
}
$modelSeries += [pscustomobject]@{
    ID='O5'; Probability=D '0.01'
    P1Revenue=$failureRows[0].Revenue; P1NetIncome=$failureRows[0].NetIncome
    P2Revenue=$failureRows[1].Revenue; P2NetIncome=$failureRows[1].NetIncome
}

$weightedP1Revenue=D '0'; $weightedP1NetIncome=D '0'
$weightedP2Revenue=D '0'; $weightedP2NetIncome=D '0'
foreach ($series in $modelSeries) {
    $weightedP1Revenue += $series.Probability*$series.P1Revenue
    $weightedP1NetIncome += $series.Probability*$series.P1NetIncome
    $weightedP2Revenue += $series.Probability*$series.P2Revenue
    $weightedP2NetIncome += $series.Probability*$series.P2NetIncome
}
$o3Series = $modelSeries | Where-Object ID -eq 'O3'

# Gap decomposition. Scale is revenue difference at the O3 net margin. The
# remaining amount is mechanically the combined margin-and-basis remainder.
# It cannot be split further because the consensus provider does not disclose
# forecast line items and PayPal's non-GAAP reconciliation bundles SBC (which
# this model keeps) with items the model may normalize.
$o3P1Margin = $o3Series.P1NetIncome/$o3Series.P1Revenue
$o3P2Margin = $o3Series.P2NetIncome/$o3Series.P2Revenue
$gapP1 = $consensusP1NetIncome-$o3Series.P1NetIncome
$gapP2 = $consensusP2NetIncome-$o3Series.P2NetIncome
$scaleP1 = ($consensusP1Revenue-$o3Series.P1Revenue)*$o3P1Margin
$scaleP2 = ($consensusP2Revenue-$o3Series.P2Revenue)*$o3P2Margin
$combinedBasisMarginP1 = $gapP1-$scaleP1
$combinedBasisMarginP2 = $gapP2-$scaleP2

# Isolate an alternative discount-rate convention on exactly the corrected
# owner-cash schedules. Fundamentalytics uses 8.5%; the run uses 9.56%.
function Value-CorrectedAtRate {
    param([pscustomobject]$Model,[decimal]$Growth,[decimal]$Rate)
    $factor=D '1'; $pv=D '0'
    foreach ($row in $Model.Rows) {
        $factor *= ((D '1')+$Rate)
        $pv += $row.OwnerCash/$factor
    }
    $pv += ($Model.TerminalOwnerCash/($Rate-$Growth))/$factor
    ($pv+$excessAssets)/$shares
}
function Failure-ValueAtRate([decimal]$Rate) {
    $factor=D '1'; $pv=D '0'
    foreach ($row in $failureRows) {
        $factor *= ((D '1')+$Rate)
        $pv += $row.OwnerCash/$factor
    }
    $unfloored=($pv+$excessAssets)/$shares
    if ($unfloored -gt 0) { $unfloored } else { D '0' }
}

$outsideRate=D '0.085'
$rateBridge=@(); $weightedAtOutsideRate=D '0'
for ($i=0; $i -lt $corrected.Count; $i++) {
    $value=Value-CorrectedAtRate $corrected[$i] $outcomes[$i].G $outsideRate
    $rateBridge += [pscustomobject]@{ID=$outcomes[$i].ID; Value=$value; Effect=$value-$corrected[$i].PerShare}
    $weightedAtOutsideRate += $outcomes[$i].Probability*$value
}
$failureAtOutsideRate=Failure-ValueAtRate $outsideRate
$weightedAtOutsideRate += (D '0.01')*$failureAtOutsideRate

# Isolate Fundamentalytics' 2.5% terminal-growth convention while leaving all
# other outcome drivers and the run's discount rate unchanged. O3 already uses
# 2.5%; O5 has no terminal value.
$gBridge=@(); $weightedAtOutsideG=D '0'
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $gCase=Copy-Outcome $outcomes[$i]
    if ($gCase.ID -eq 'O3') { $gCase.Capex=A '0.020,0.022,0.024,0.024,0.024,0.0242,0.0244,0.0246,0.0248,0.0250' }
    if ($gCase.ID -eq 'O4') { $gCase.Capex=A '0.020,0.021,0.022,0.022,0.022,0.0226,0.0232,0.0238,0.0244,0.0250' }
    $gCase.G=D '0.025'
    $gModel=Build-Outcome -Outcome $gCase -InterestMethod Fixed
    $gBridge += [pscustomobject]@{ID=$gCase.ID; Value=$gModel.PerShare; Effect=$gModel.PerShare-$corrected[$i].PerShare}
    $weightedAtOutsideG += $gCase.Probability*$gModel.PerShare
}
$weightedAtOutsideG += (D '0.01')*$failureCorrectedReported

# Share-count diagnostic. Fundamentalytics' history table reports 899m TTM
# diluted shares; substituting an average historical count for the run's
# valuation-date diluted count is not appropriate, but its isolated effect is
# reproducible.
$outsideShares=D '899'
$weightedAtOutsideShares=$correctedWeighted*$shares/$outsideShares
$shareEffectWeighted=$weightedAtOutsideShares-$correctedWeighted
$shareBridge=@()
for ($i=0; $i -lt $corrected.Count; $i++) {
    $shareValue=$corrected[$i].PerShare*$shares/$outsideShares
    $shareBridge += [pscustomobject]@{ID=$corrected[$i].ID; Value=$shareValue; Effect=$shareValue-$corrected[$i].PerShare}
}
$failureAtOutsideShares=$failureCorrectedReported*$shares/$outsideShares
$morningstarFairValue=D '80'
$fundamentalyticsDcfValue=D '130'
$morningstarWholeValueGap=$morningstarFairValue-$correctedWeighted
$fundamentalyticsWholeValueGap=$fundamentalyticsDcfValue-$correctedWeighted

Write-Output "DECIMAL CHECK: 2 + 3 = $knownAdd; 12 / 4 = $knownDivide"
Write-Output 'CONSENSUS REBASING (USD millions except EPS)'
@(
    [pscustomobject]@{Period='P1'; Series='S&P consensus'; Revenue=R2 $consensusP1Revenue; NetIncome=R2 $consensusP1NetIncome; EPS=R2 ($consensusP1NetIncome/$shares)},
    [pscustomobject]@{Period='P1'; Series='Probability-weighted model'; Revenue=R2 $weightedP1Revenue; NetIncome=R2 $weightedP1NetIncome; EPS=R2 ($weightedP1NetIncome/$shares)},
    [pscustomobject]@{Period='P1'; Series='O3 Managed Rebalance'; Revenue=R2 $o3Series.P1Revenue; NetIncome=R2 $o3Series.P1NetIncome; EPS=R2 ($o3Series.P1NetIncome/$shares)},
    [pscustomobject]@{Period='P2'; Series='S&P consensus'; Revenue=R2 $consensusP2Revenue; NetIncome=R2 $consensusP2NetIncome; EPS=R2 ($consensusP2NetIncome/$shares)},
    [pscustomobject]@{Period='P2'; Series='Probability-weighted model'; Revenue=R2 $weightedP2Revenue; NetIncome=R2 $weightedP2NetIncome; EPS=R2 ($weightedP2NetIncome/$shares)},
    [pscustomobject]@{Period='P2'; Series='O3 Managed Rebalance'; Revenue=R2 $o3Series.P2Revenue; NetIncome=R2 $o3Series.P2NetIncome; EPS=R2 ($o3Series.P2NetIncome/$shares)}
) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output 'GAP DECOMPOSITION VERSUS O3 (consensus minus O3; USD millions)'
@(
    [pscustomobject]@{Period='P1'; Gap=R2 $gapP1; Scale=R2 $scaleP1; CombinedBasisAndMargin=R2 $combinedBasisMarginP1; Check=R2 ($scaleP1+$combinedBasisMarginP1)},
    [pscustomobject]@{Period='P2'; Gap=R2 $gapP2; Scale=R2 $scaleP2; CombinedBasisAndMargin=R2 $combinedBasisMarginP2; Check=R2 ($scaleP2+$combinedBasisMarginP2)}
) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output 'ISOLATED 8.5% DISCOUNT-RATE DIAGNOSTIC'
$rateBridge | ForEach-Object { [pscustomobject]@{ID=$_.ID; Value=R2 $_.Value; Effect=R2 $_.Effect} } |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output
[pscustomobject]@{ID='O5'; Value=R2 $failureAtOutsideRate; Effect=R2 ($failureAtOutsideRate-$failureCorrectedReported)} |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output
Write-Output ("Weighted value={0}; effect={1}" -f (R2 $weightedAtOutsideRate),(R2 ($weightedAtOutsideRate-$correctedWeighted)))

Write-Output 'ISOLATED 2.5% TERMINAL-GROWTH DIAGNOSTIC'
$gBridge | ForEach-Object { [pscustomobject]@{ID=$_.ID; Value=R2 $_.Value; Effect=R2 $_.Effect} } |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output
Write-Output ("O5: value={0}; effect=0.00" -f (R2 $failureCorrectedReported))
Write-Output ("Weighted value={0}; effect={1}" -f (R2 $weightedAtOutsideG),(R2 ($weightedAtOutsideG-$correctedWeighted)))

Write-Output 'ISOLATED 899m SHARE-COUNT DIAGNOSTIC'
[pscustomobject]@{RunShares=$shares; OutsideReportedShares=$outsideShares; WeightedValue=R2 $weightedAtOutsideShares; Effect=R2 $shareEffectWeighted} |
    Format-List | Out-String | Write-Output
$shareBridge | ForEach-Object { [pscustomobject]@{ID=$_.ID; Value=R2 $_.Value; Effect=R2 $_.Effect} } |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output
[pscustomobject]@{ID='O5'; Value=R2 $failureAtOutsideShares; Effect=R2 ($failureAtOutsideShares-$failureCorrectedReported)} |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output
Write-Output 'OUTSIDE WHOLE-VALUE GAPS (diagnostic only)'
@(
    [pscustomobject]@{Source='Morningstar'; OutsideValue=$morningstarFairValue; RunWeightedValue=R2 $correctedWeighted; Gap=R2 $morningstarWholeValueGap},
    [pscustomobject]@{Source='Fundamentalytics DCF'; OutsideValue=$fundamentalyticsDcfValue; RunWeightedValue=R2 $correctedWeighted; Gap=R2 $fundamentalyticsWholeValueGap}
) | Format-Table -AutoSize | Out-String -Width 140 | Write-Output
