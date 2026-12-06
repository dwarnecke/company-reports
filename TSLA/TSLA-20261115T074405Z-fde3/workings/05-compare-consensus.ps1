# Tesla compare-stage consensus rebasing and outside-method diagnostics.
# Monetary inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$v) { [decimal]$v }

$smoke = (D '1') / (D '4')
if ($smoke -ne (D '0.25')) { throw 'Decimal arithmetic smoke test failed' }

# Reuse the corrected outcome schedules and values produced by the refute-stage
# independent recomputation. Suppress its report output; its declared inputs
# remain visible in 04-refute-recompute.ps1.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') *> $null

# Outside consensus inputs, QDD Research report dated 2026-11-13.
# Revenue is USD millions. EPS is normalized consensus and is rebased to this
# run's constant diluted share count rather than QDD's 3,953m basic shares.
$consensus = [ordered]@{
    FY2026Revenue = D '107545'
    FY2027Revenue = D '119995'
    FY2028Revenue = D '139620'
    FY2026EPS     = D '1.68'
    FY2027EPS     = D '2.11'
    FY2028EPS     = D '2.75'
}

# Filing-derived actual 9M 2026 figures used to isolate the remaining half of
# Q4 2026. Revenue is GAAP; normalized NI is Tesla's disclosed non-GAAP NI.
$actual9MRevenue = D '78669'
$actual9MNormalizedNI = (D '1453') + (D '1153') + (D '1697')
$q4Revenue = $consensus.FY2026Revenue - $actual9MRevenue
$q4NormalizedNI = $consensus.FY2026EPS * $shares - $actual9MNormalizedNI

# Model periods are the twelve months ending each November 15. P1 comprises
# 46/92 of Q4 2026 and 319/365 of FY2027; P2 comprises the remaining 46/365 of
# FY2027 and 319/365 of FY2028.
$halfQ4 = (D '46') / (D '92')
$fyRemain = (D '319') / (D '365')
$fyLead = (D '46') / (D '365')

$consensusP1Revenue = $halfQ4*$q4Revenue + $fyRemain*$consensus.FY2027Revenue
$consensusP1NI = $halfQ4*$q4NormalizedNI + $fyRemain*($consensus.FY2027EPS*$shares)
$consensusP2Revenue = $fyLead*$consensus.FY2027Revenue + $fyRemain*$consensus.FY2028Revenue
$consensusP2NI = $fyLead*($consensus.FY2027EPS*$shares) + $fyRemain*($consensus.FY2028EPS*$shares)

# Probability-weighted model P1/P2. O6 is a three-period restructuring path and
# is not part of the O1-O5 central-schedule array.
$weightedP1Revenue=D '0'; $weightedP1NI=D '0'; $weightedP2Revenue=D '0'; $weightedP2NI=D '0'
foreach ($x in $central) {
    $weightedP1Revenue += $x.P*$x.Rows[0].Revenue
    $weightedP1NI += $x.P*$x.Rows[0].NI
    $weightedP2Revenue += $x.P*$x.Rows[1].Revenue
    $weightedP2NI += $x.P*$x.Rows[1].NI
}
$weightedP1Revenue += (D '0.02')*(D '100000')
$weightedP1NI += (D '0.02')*(D '-3186.72')
$weightedP2Revenue += (D '0.02')*(D '85000')
$weightedP2NI += (D '0.02')*(D '-6230.08')

$o3 = $central | Where-Object ID -eq 'O3'

# Gap diagnostic against highest-probability O3. Scale is the revenue gap at
# O3's GAAP net margin. Basis is only an estimate: the latest quarter's actual
# normalized-minus-GAAP difference (910m) annualized. The residual is labeled
# margin only after that explicitly estimated basis allocation.
$basisRunRate = (D '4')*((D '1697')-(D '787'))
$gaps = @()
foreach ($p in 1,2) {
    $cRevenue = if ($p -eq 1) { $consensusP1Revenue } else { $consensusP2Revenue }
    $cNI = if ($p -eq 1) { $consensusP1NI } else { $consensusP2NI }
    $m = $o3.Rows[$p-1]
    $gap = $cNI-$m.NI
    $scale = ($cRevenue-$m.Revenue)*($m.NI/$m.Revenue)
    $marginResidual = $gap-$basisRunRate-$scale
    $gaps += [pscustomobject]@{Period=$p;Gap=$gap;Basis=$basisRunRate;Scale=$scale;Margin=$marginResidual;Check=$basisRunRate+$scale+$marginResidual-$gap}
}

# Share-count diagnostic: QDD displays 3,953m shares outstanding. This is not
# the policy count, but its one-at-a-time per-share effect is reproducible.
$qddShares = D '3953'
$shareDiagnostics = @()
$weightedAtQddShares = D '0'
foreach ($x in $central) {
    $atQddShares = $x.Value*$shares/$qddShares
    $shareDiagnostics += [pscustomobject]@{ID=$x.ID;RunValue=$x.Value;AtQddShares=$atQddShares;Effect=$atQddShares-$x.Value}
    $weightedAtQddShares += $x.P*$atQddShares
}

# Rate diagnostics are the corrected model values at r +/-100 bp. Morningstar
# does not publish its Tesla-specific WACC in the accessible current article;
# these are bounds, not a Morningstar bridge.
$weightedLowRate=D '0'; $weightedHighRate=D '0'
foreach ($x in $central) {
    $weightedLowRate += $x.P*$x.Low
    $weightedHighRate += $x.P*$x.High
}
$morningstarFV = D '475'

Write-Output "Decimal smoke test: 1/4 = $smoke"
Write-Output "`nCONSENSUS INPUTS AND REBASE"
[pscustomobject]@{
    Shares=$shares; Actual9MRevenue=$actual9MRevenue; Actual9MNormalizedNI=$actual9MNormalizedNI
    Q4ConsensusRevenue=$q4Revenue; Q4ConsensusNormalizedNI=$q4NormalizedNI
    P1Revenue=$consensusP1Revenue; P1NormalizedNI=$consensusP1NI; P1EPS=$consensusP1NI/$shares
    P2Revenue=$consensusP2Revenue; P2NormalizedNI=$consensusP2NI; P2EPS=$consensusP2NI/$shares
} | Format-List

Write-Output "`nMODEL COMPARATORS"
@(
    [pscustomobject]@{Period=1;Series='Probability weighted';Revenue=$weightedP1Revenue;NI=$weightedP1NI;EPS=$weightedP1NI/$shares}
    [pscustomobject]@{Period=1;Series='O3 Industrial Expansion';Revenue=$o3.Rows[0].Revenue;NI=$o3.Rows[0].NI;EPS=$o3.Rows[0].NI/$shares}
    [pscustomobject]@{Period=1;Series='Consensus normalized';Revenue=$consensusP1Revenue;NI=$consensusP1NI;EPS=$consensusP1NI/$shares}
    [pscustomobject]@{Period=2;Series='Probability weighted';Revenue=$weightedP2Revenue;NI=$weightedP2NI;EPS=$weightedP2NI/$shares}
    [pscustomobject]@{Period=2;Series='O3 Industrial Expansion';Revenue=$o3.Rows[1].Revenue;NI=$o3.Rows[1].NI;EPS=$o3.Rows[1].NI/$shares}
    [pscustomobject]@{Period=2;Series='Consensus normalized';Revenue=$consensusP2Revenue;NI=$consensusP2NI;EPS=$consensusP2NI/$shares}
) | Format-Table -AutoSize

Write-Output "`nGAP DECOMPOSITION"
$gaps | Format-Table -AutoSize

Write-Output "`nOUTSIDE SHARE-COUNT DIAGNOSTIC"
$shareDiagnostics | Format-Table -AutoSize
[pscustomobject]@{RunWeighted=$weightedCorrect;AtQddShares=$weightedAtQddShares;Effect=$weightedAtQddShares-$weightedCorrect} | Format-List

Write-Output "`nOUTSIDE METHOD COVERAGE"
[pscustomobject]@{
    MorningstarFV=$morningstarFV; RunWeighted=$weightedCorrect; TotalOutsideGap=$morningstarFV-$weightedCorrect
    RateMinus100bp=$weightedLowRate; Minus100bpEffect=$weightedLowRate-$weightedCorrect
    RatePlus100bp=$weightedHighRate; Plus100bpEffect=$weightedHighRate-$weightedCorrect
} | Format-List

if ([math]::Abs([double]$gaps[0].Check) -gt 0.000001 -or [math]::Abs([double]$gaps[1].Check) -gt 0.000001) {
    throw 'Gap decomposition failed to add.'
}
