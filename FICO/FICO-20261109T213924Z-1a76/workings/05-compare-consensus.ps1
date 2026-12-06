$ErrorActionPreference = 'Stop'

# Compare-stage calculations for FICO. USD millions except per-share data.
# The refute script supplies the corrected schedules, probabilities and valuation functions.
$refuteOutput = . .\04-refute-recompute.ps1

# Arithmetic control required by the common policy.
if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic control failed' }

# LSEG consensus as displayed on FICO's investor site on 2026-11-09.
# "Net income" is FICO/LSEG's adjusted series: FY2026 actual equals FICO's $988.300m
# non-GAAP net income, rather than its $834.967m GAAP net income.
$consensus = [ordered]@{
  FY27 = [pscustomobject]@{ Revenue=[decimal]2645.10; NetIncome=[decimal]973.00; PublishedEPS=[decimal]45.94 }
  FY28 = [pscustomobject]@{ Revenue=[decimal]2840.93; NetIncome=[decimal]1034.97; PublishedEPS=[decimal]51.52 }
  FY29 = [pscustomobject]@{ Revenue=[decimal]2975.37; NetIncome=[decimal]1092.36; PublishedEPS=[decimal]56.80 }
}

# A twelve-month period from 2026-11-09 contains 326 days of the fiscal year ending
# the following September 30 and 39 days of the next fiscal year.
[decimal]$fiscalWeight = [decimal]326 / [decimal]365
[decimal]$nextFiscalWeight = [decimal]39 / [decimal]365
if (($fiscalWeight + $nextFiscalWeight) -ne [decimal]1) { throw 'Date weights do not sum to one' }

function Blend-Consensus($a, $b) {
  [decimal]$rev = $fiscalWeight * $a.Revenue + $nextFiscalWeight * $b.Revenue
  [decimal]$ni = $fiscalWeight * $a.NetIncome + $nextFiscalWeight * $b.NetIncome
  return [pscustomobject]@{ Revenue=$rev; NetIncome=$ni; EPS=$ni/$shares }
}

$consensusP1 = Blend-Consensus $consensus.FY27 $consensus.FY28
$consensusP2 = Blend-Consensus $consensus.FY28 $consensus.FY29

function Model-Period([int]$index, [string]$setName) {
  [decimal]$rev = 0; [decimal]$ni = 0
  foreach ($id in 'O1','O2','O3','O4','O5') {
    $row = $corrected[$id].Rows[$index]
    if ($setName -eq 'Weighted') {
      $rev += $prob[$id] * $row.Revenue
      $ni += $prob[$id] * $row.NI
    } elseif ($id -eq $setName) {
      $rev = $row.Revenue; $ni = $row.NI
    }
  }
  return [pscustomobject]@{ Revenue=$rev; NetIncome=$ni; EPS=$ni/$shares }
}

$weightedP1 = Model-Period 0 'Weighted'
$weightedP2 = Model-Period 1 'Weighted'
$o2P1 = Model-Period 0 'O2'
$o2P2 = Model-Period 1 'O2'

# Split adjusted-consensus NI less O2 GAAP NI. Basis is forecast SBC after a 26% tax
# effect; scale is the revenue gap at O2's GAAP net margin; margin is the exact residual.
# This makes the three parts add to the total, while leaving all unknown future non-GAAP
# tax and restructuring adjustments in the margin residual.
function Gap-Parts($outside, $model, [decimal]$sbcRatio) {
  [decimal]$gap = $outside.NetIncome - $model.NetIncome
  [decimal]$basis = $model.Revenue * $sbcRatio * ([decimal]1 - $taxRate)
  [decimal]$scale = ($outside.Revenue - $model.Revenue) * ($model.NetIncome / $model.Revenue)
  [decimal]$margin = $gap - $basis - $scale
  if ([math]::Abs([double](($basis + $scale + $margin) - $gap)) -gt 0.000001) { throw 'Gap parts do not add' }
  return [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin }
}

$gapP1 = Gap-Parts $consensusP1 $o2P1 ([decimal]0.072)
$gapP2 = Gap-Parts $consensusP2 $o2P2 ([decimal]0.070)

function Build-Set-AtRate([decimal]$rate) {
  $set = [ordered]@{}
  foreach ($id in 'O1','O2','O3','O4') { $set[$id] = Build-Outcome $cfg[$id] $basisCorrected $rate $false $false }
  $set.O5 = $corrected.O5
  return $set
}

function Clone-Config($source) {
  $copy = @{}
  foreach ($key in $source.Keys) {
    if ($source[$key] -is [System.Array]) { $copy[$key] = $source[$key].Clone() }
    else { $copy[$key] = $source[$key] }
  }
  return $copy
}

function Build-Set-AtGrowth([decimal]$terminalGrowth) {
  $set = [ordered]@{}
  foreach ($id in 'O1','O2','O3','O4') {
    $c = Clone-Config $cfg[$id]
    $c.G = $terminalGrowth
    $set[$id] = Build-Outcome $c $basisCorrected $r $false $false
  }
  $set.O5 = $corrected.O5
  return $set
}

[decimal]$baseWeighted = Weighted $corrected
$morningstarRate = Build-Set-AtRate ([decimal]0.082)
$fairValueJournalRate = Build-Set-AtRate ([decimal]0.0978)
$marketFairRate = Build-Set-AtRate ([decimal]0.098)
$marketFairGrowth = Build-Set-AtGrowth ([decimal]0.025)
$fairValueJournalGrowth = Build-Set-AtGrowth ([decimal]0.0498)

# Morningstar's secondary reproduction states 5% average Scores revenue growth for
# FY2027-FY2031. Apply that only to O2's first five annual score-growth steps and leave
# every other O2 driver and years 6-10 unchanged. This is a diagnostic, not an adoption.
$morningstarO2 = Clone-Config $cfg.O2
for ($i=0; $i -lt 5; $i++) {
  $morningstarO2.ScoreVol[$i] = [decimal]0
  $morningstarO2.ScorePrice[$i] = [decimal]0.05
}
$morningstarO2Result = Build-Outcome $morningstarO2 $basisCorrected $r $false $false
[decimal]$o2FiveYearScoresCAGR = [decimal]([math]::Pow([double]($corrected.O2.Rows[4].Scores / $scoresBase), [double]([decimal]1/[decimal]5)) - 1)

# Fair Value Journal used 21.6m shares. Hold each outcome's corrected equity value fixed.
[decimal]$share216Weighted = 0
foreach ($id in 'O1','O2','O3','O4','O5') {
  [decimal]$alt = if ($corrected[$id].Unfloored -gt 0) { $corrected[$id].Unfloored / [decimal]21.6 } else { [decimal]0 }
  $share216Weighted += $prob[$id] * $alt
}

# MarketFairValue explicitly applies a 15% safety cushion after its DCF.
[decimal]$safetyCushionValue = $baseWeighted * ([decimal]1 - [decimal]0.15)

Write-Output 'Arithmetic control: 2 + 3 = 5'
Write-Output ('Date weights: FY t {0:N9}; FY t+1 {1:N9}; total {2:N9}' -f $fiscalWeight,$nextFiscalWeight,($fiscalWeight+$nextFiscalWeight))
Write-Output 'Consensus inputs (fiscal): FY | revenue | adjusted NI | published adjusted EPS | EPS rebased to 21.684871m shares'
foreach ($fy in 'FY27','FY28','FY29') {
  $x=$consensus[$fy]
  Write-Output ('{0}|{1:N3}|{2:N3}|{3:N2}|{4:N6}' -f $fy,$x.Revenue,$x.NetIncome,$x.PublishedEPS,($x.NetIncome/$shares))
}
Write-Output 'Period | series | revenue | net income | EPS'
foreach ($line in @(
  @('P1 consensus-adjusted',$consensusP1),@('P1 weighted-GAAP',$weightedP1),@('P1 O2-GAAP',$o2P1),
  @('P2 consensus-adjusted',$consensusP2),@('P2 weighted-GAAP',$weightedP2),@('P2 O2-GAAP',$o2P2))) {
  $x=$line[1]; Write-Output ('{0}|{1:N6}|{2:N6}|{3:N6}' -f $line[0],$x.Revenue,$x.NetIncome,$x.EPS)
}
Write-Output 'Gap | total | basis (after-tax SBC) | scale | margin residual | check'
foreach ($line in @(@('P1',$gapP1),@('P2',$gapP2))) {
  $x=$line[1]; Write-Output ('{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}' -f $line[0],$x.Gap,$x.Basis,$x.Scale,$x.Margin,($x.Basis+$x.Scale+$x.Margin))
}
Write-Output ('Base corrected weighted value: {0:N6}' -f $baseWeighted)
Write-Output 'Outside bridge | recomputed value | per-share effect'
Write-Output ('Morningstar r=8.20%|{0:N6}|{1:N6}' -f (Weighted $morningstarRate),((Weighted $morningstarRate)-$baseWeighted))
Write-Output ('Fair Value Journal r=9.78%|{0:N6}|{1:N6}' -f (Weighted $fairValueJournalRate),((Weighted $fairValueJournalRate)-$baseWeighted))
Write-Output ('MarketFairValue r=9.80%|{0:N6}|{1:N6}' -f (Weighted $marketFairRate),((Weighted $marketFairRate)-$baseWeighted))
Write-Output ('Fair Value Journal terminal g=4.98%|{0:N6}|{1:N6}' -f (Weighted $fairValueJournalGrowth),((Weighted $fairValueJournalGrowth)-$baseWeighted))
Write-Output ('MarketFairValue terminal g=2.50%|{0:N6}|{1:N6}' -f (Weighted $marketFairGrowth),((Weighted $marketFairGrowth)-$baseWeighted))
Write-Output ('Fair Value Journal shares=21.6m|{0:N6}|{1:N6}' -f $share216Weighted,($share216Weighted-$baseWeighted))
Write-Output ('MarketFairValue 15% safety cushion|{0:N6}|{1:N6}' -f $safetyCushionValue,($safetyCushionValue-$baseWeighted))
Write-Output ('Morningstar O2 first-five-year Scores growth=5%|O2 {0:N6}|O2 effect {1:N6}|weighted effect {2:N6}' -f $morningstarO2Result.PerShare,($morningstarO2Result.PerShare-$corrected.O2.PerShare),($prob.O2*($morningstarO2Result.PerShare-$corrected.O2.PerShare)))
Write-Output ('O2 first-five-year Scores revenue CAGR|{0:N9}%' -f ([decimal]100*$o2FiveYearScoresCAGR))
Write-Output 'Morningstar r=8.20% effects by outcome:'
foreach ($id in 'O1','O2','O3','O4','O5') { Write-Output ('{0}|{1:N6}' -f $id,($morningstarRate[$id].PerShare-$corrected[$id].PerShare)) }
Write-Output 'Fair Value Journal terminal g=4.98% effects by outcome:'
foreach ($id in 'O1','O2','O3','O4','O5') { Write-Output ('{0}|{1:N6}' -f $id,($fairValueJournalGrowth[$id].PerShare-$corrected[$id].PerShare)) }
Write-Output 'Fair Value Journal shares=21.6m effects by outcome:'
foreach ($id in 'O1','O2','O3','O4','O5') {
  [decimal]$alt = if ($corrected[$id].Unfloored -gt 0) { $corrected[$id].Unfloored / [decimal]21.6 } else { [decimal]0 }
  Write-Output ('{0}|{1:N6}' -f $id,($alt-$corrected[$id].PerShare))
}
