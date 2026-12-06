$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3

# HUM Compare-stage diagnostics. USD millions except per-share amounts.
# Finance arithmetic is decimal; discount factors are built by multiplication.
$null = . .\refute.ps1

function F2([decimal]$value) { return ('{0:N2}' -f $value) }
function F3([decimal]$value) { return ('{0:N3}' -f $value) }
function F0([decimal]$value) { return ('{0:N0}' -f $value) }

function FiveYearValue([string]$id) {
    $result = $corrected[$id]
    [decimal]$factor = 1
    [decimal]$pv = 0
    for ($i = 0; $i -lt 5; $i++) {
        $factor = $factor * (1 + $r)
        $pv += $result.Rows[$i].ValuationCash / $factor
    }
    if ($id -ne 'O4') {
        $row = $result.Rows[4]
        [decimal]$identifiedRatio = $configs[$id].CapexRatio[4] - $configs[$id].DaRatio[4] + $configs[$id].WcRatio[4] + $configs[$id].OtherReinvestmentRatio[4]
        [decimal]$growth = $r * (($row.Revenue * $identifiedRatio) / $row.NetIncome)
        [decimal]$terminalRevenue = $row.Revenue * (1 + $growth)
        [decimal]$terminalNetIncome = $row.NetIncome * (1 + $growth)
        [decimal]$terminalReinvestment = $terminalRevenue * $identifiedRatio
        [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $pv += ($terminalOwnerCash / ($r - $growth)) / $factor
    }
    $pv += $excessAssets + $result.NoncoreAsset
    [decimal]$answer = $pv / $shares
    if ($answer -lt 0) { $answer = 0 }
    return $answer
}

function TwentyTimesTerminalValue([string]$id) {
    $result = $corrected[$id]
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $result.Rows) {
        $factor = $factor * (1 + $r)
        $pv += $row.ValuationCash / $factor
    }
    if ($id -ne 'O4') {
        $pv += ($result.Rows[9].OwnerCash * [decimal]20) / $factor
    }
    $pv += $excessAssets + $result.NoncoreAsset
    [decimal]$answer = $pv / $shares
    if ($answer -lt 0) { $answer = 0 }
    return $answer
}

function PreFadeTerminalValue([string]$id) {
    $result = $corrected[$id]
    if ($id -eq 'O4') { return [decimal]0 }
    [decimal]$factor = $result.Rows[9].DiscountFactor
    [decimal]$growth = $configs[$id].G
    $prefade = $result.Rows[7]
    $last = $result.Rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $growth)
    [decimal]$ni = $terminalRevenue * ($prefade.NetIncome / $prefade.Revenue)
    [decimal]$da = $terminalRevenue * ($prefade.Da / $prefade.Revenue)
    [decimal]$capex = $terminalRevenue * ($prefade.Capex / $prefade.Revenue)
    [decimal]$wc = $terminalRevenue * ($prefade.WcInvestment / $prefade.Revenue)
    [decimal]$other = $terminalRevenue * ($prefade.OtherReinvestment / $prefade.Revenue)
    [decimal]$ocf = $ni + $da - $capex - $wc - $other
    [decimal]$pv = $result.PvExplicit + (($ocf / ($r - $growth)) / $factor) + $excessAssets + $result.NoncoreAsset
    return $pv / $shares
}

function TerminalGrowthAtHurdleValue([string]$id, [decimal]$growth) {
    $result = $corrected[$id]
    if ($id -eq 'O4') { return [decimal]0 }
    $last = $result.Rows[9]
    [decimal]$terminalNetIncome = $last.NetIncome * (1 + $growth)
    [decimal]$terminalReinvestment = $terminalNetIncome * $growth / $r
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
    [decimal]$pv = $result.PvExplicit + (($terminalOwnerCash / ($r - $growth)) / $last.DiscountFactor) + $excessAssets + $result.NoncoreAsset
    return $pv / $shares
}

# Matching-basis consensus splice from the Humana-hosted analyst feed.
[decimal]$remainingQ4Weight = [decimal]63 / [decimal]92
[decimal]$nextFiscalWeight = [decimal]302 / [decimal]365
[decimal]$p2FirstWeight = [decimal]63 / [decimal]365
[decimal]$p2SecondWeight = [decimal]302 / [decimal]365
[decimal]$consensusP1Ni = ([decimal]-938.81 * $remainingQ4Weight) + ([decimal]2111.50 * $nextFiscalWeight)
[decimal]$consensusP1RebasedEps = $consensusP1Ni / $shares
[decimal]$consensusP1GaapEps = ([decimal]-8.02 * $remainingQ4Weight) + ([decimal]15.77 * $nextFiscalWeight)
[decimal]$consensusP1AdjustedEps = ([decimal]-7.74 * $remainingQ4Weight) + ([decimal]17.09 * $nextFiscalWeight)
[decimal]$consensusP2Ni = ([decimal]2111.50 * $p2FirstWeight) + ([decimal]3620.96 * $p2SecondWeight)
[decimal]$consensusP2RebasedEps = $consensusP2Ni / $shares
[decimal]$consensusP2GaapEps = ([decimal]15.77 * $p2FirstWeight) + ([decimal]29.66 * $p2SecondWeight)
[decimal]$consensusP2AdjustedEps = ([decimal]17.09 * $p2FirstWeight) + ([decimal]30.00 * $p2SecondWeight)

[decimal]$weightedP1Ni = 0
[decimal]$weightedP2Ni = 0
[decimal]$weightedRate85 = 0
[decimal]$weightedFiveYear = 0
[decimal]$weightedTwentyTimes = 0
[decimal]$weightedPreFade = 0
[decimal]$weightedMchShares = 0
[decimal]$weightedGrowth25 = 0
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$probability = $configs[$id].Probability
    $weightedP1Ni += $probability * $corrected[$id].Rows[0].NetIncome
    $weightedP2Ni += $probability * $corrected[$id].Rows[1].NetIncome
    $weightedRate85 += $probability * (CorrectedValueAtRate $corrected[$id] ([decimal]0.085))
    $weightedFiveYear += $probability * (FiveYearValue $id)
    $weightedTwentyTimes += $probability * (TwentyTimesTerminalValue $id)
    $weightedPreFade += $probability * (PreFadeTerminalValue $id)
    $weightedGrowth25 += $probability * (TerminalGrowthAtHurdleValue $id ([decimal]0.025))
    [decimal]$mchShareValue = $corrected[$id].EquityValue / [decimal]121
    if ($mchShareValue -lt 0) { $mchShareValue = 0 }
    $weightedMchShares += $probability * $mchShareValue
}
[decimal]$weightedP1Eps = $weightedP1Ni / $shares
[decimal]$weightedP2Eps = $weightedP2Ni / $shares
[decimal]$weightedOneYearSbcDilution = $correctedWeighted / ([decimal]1 + [decimal]0.015)
[decimal]$putGrossPerShare = [decimal]1600 / $shares
[decimal]$putGrossWeighted = $putGrossPerShare * [decimal]0.98
[decimal]$mchTtmDifference = [decimal]137200 - [decimal]145679
[decimal]$mchTtmDifferencePct = $mchTtmDifference / [decimal]145679
[decimal]$mchGuideDifference = [decimal]148200 - [decimal]160000
[decimal]$mchGuideDifferencePct = $mchGuideDifference / [decimal]160000

Write-Output ('Known decimal test 1/8=' + ([decimal]1 / [decimal]8))
Write-Output ('Consensus P1 NI=' + (F2 $consensusP1Ni) + '; rebased EPS=' + (F2 $consensusP1RebasedEps) + '; vendor GAAP EPS=' + (F2 $consensusP1GaapEps) + '; adjusted EPS=' + (F2 $consensusP1AdjustedEps))
Write-Output ('Consensus P2 NI=' + (F2 $consensusP2Ni) + '; rebased EPS=' + (F2 $consensusP2RebasedEps) + '; vendor GAAP EPS=' + (F2 $consensusP2GaapEps) + '; adjusted EPS=' + (F2 $consensusP2AdjustedEps))
foreach ($id in @('O1','O2','O3','O4')) {
    $result = $corrected[$id]
    Write-Output ($id + ' P1 NI/EPS=' + (F2 $result.Rows[0].NetIncome) + '/' + (F2 ($result.Rows[0].NetIncome / $shares)) + '; P2 NI/EPS=' + (F2 $result.Rows[1].NetIncome) + '/' + (F2 ($result.Rows[1].NetIncome / $shares)))
}
Write-Output ('Weighted P1 NI/EPS=' + (F2 $weightedP1Ni) + '/' + (F2 $weightedP1Eps) + '; P2 NI/EPS=' + (F2 $weightedP2Ni) + '/' + (F2 $weightedP2Eps))
Write-Output ('Bridge base=' + (F2 $correctedWeighted))
Write-Output ('MCH rate 8.5%=' + (F2 $weightedRate85) + '; effect=' + (F2 ($weightedRate85 - $correctedWeighted)))
Write-Output ('MCH 5-year explicit horizon, current terminal convention=' + (F2 $weightedFiveYear) + '; effect=' + (F2 ($weightedFiveYear - $correctedWeighted)))
Write-Output ('MCH 20x terminal at P10, current owner-cash basis=' + (F2 $weightedTwentyTimes) + '; effect=' + (F2 ($weightedTwentyTimes - $correctedWeighted)))
Write-Output ('MCH 121.000m shares=' + (F2 $weightedMchShares) + '; effect=' + (F2 ($weightedMchShares - $correctedWeighted)))
Write-Output ('MCH one-year 1.5% SBC dilution=' + (F2 $weightedOneYearSbcDilution) + '; effect=' + (F2 ($weightedOneYearSbcDilution - $correctedWeighted)))
Write-Output ('MCH Gordon growth 2.5% with marginal return at hurdle=' + (F2 $weightedGrowth25) + '; effect=' + (F2 ($weightedGrowth25 - $correctedWeighted)))
Write-Output ('Mechanical pre-fade P8 ratios held in perpetuity=' + (F2 $weightedPreFade) + '; effect=' + (F2 ($weightedPreFade - $correctedWeighted)))
Write-Output ('WCAS $1.6bn gross liability per solvent share=' + (F2 $putGrossPerShare) + '; probability-weighted gross=' + (F2 $putGrossWeighted))
Write-Output ('MCH TTM revenue difference=' + (F0 $mchTtmDifference) + '; percent=' + ('{0:P2}' -f $mchTtmDifferencePct) + '; $148.2bn vs $160bn guide floor=' + (F0 $mchGuideDifference) + '; percent=' + ('{0:P2}' -f $mchGuideDifferencePct))
