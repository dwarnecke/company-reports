$ErrorActionPreference = 'Stop'

# Reproduce the corrected refute-stage model and then change one convention at a time.
. "$PSScriptRoot\refute_calc.ps1" | Out-Null

'KNOWN DECIMAL TEST=' + ([decimal]1.2 + [decimal]3.4)

$rate = [decimal]0.0919
$shares = [decimal]824
$assets = [decimal]14763
$baseWeighted = [decimal]0
foreach ($item in $audit) { $baseWeighted += $item.Scenario.Prob * $item.Corrected.PerShare }
'BASE WEIGHTED=' + $baseWeighted

# Probability-weighted modeled GAAP net income, on the same October-to-October periods.
$modelNI1 = [decimal]0
$modelNI2 = [decimal]0
foreach ($scenario in $scenarios) {
    $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $modelNI1 += $scenario.Prob * $path[0].NetIncome
    $modelNI2 += $scenario.Prob * $path[1].NetIncome
    'MODEL ' + $scenario.Id + ' P1 NI=' + $path[0].NetIncome + '; EPS=' + ($path[0].NetIncome / $shares) + '; P2 NI=' + $path[1].NetIncome + '; EPS=' + ($path[1].NetIncome / $shares)
}
'MODEL P1 NI=' + $modelNI1 + '; EPS=' + ($modelNI1 / $shares)
'MODEL P2 NI=' + $modelNI2 + '; EPS=' + ($modelNI2 / $shares)

# MarketScreener/FactSet GAAP consensus aligned to the model dates.
# P1 contains 4/92 of Q3 FY27, Q4 FY27, Q1-Q2 FY28 and 88/92 of Q3 FY28.
$consensusNI1 = ([decimal]1558 * [decimal]4 / [decimal]92) + [decimal]1485 + [decimal]1797 + [decimal]1873 + ([decimal]1939 * [decimal]88 / [decimal]92)
# P2 needs Q3 FY29, which was not separately published. Split the FY29 H2 residual
# using the Q3/Q4 FY28 seasonal ratio, then apply the same 4/92 and 88/92 timing.
$fy29H2 = [decimal]9646 - [decimal]2187 - [decimal]2302
$q3fy29 = $fy29H2 * [decimal]1939 / ([decimal]1939 + [decimal]2109)
$consensusNI2 = ([decimal]1939 * [decimal]4 / [decimal]92) + [decimal]2109 + [decimal]2187 + [decimal]2302 + ($q3fy29 * [decimal]88 / [decimal]92)
'CONSENSUS P1 NI=' + $consensusNI1 + '; EPS REBASED TO 824=' + ($consensusNI1 / $shares) + '; MODEL GAP=' + ($modelNI1 - $consensusNI1) + '; GAP PCT=' + (($modelNI1 / $consensusNI1) - [decimal]1)
'CONSENSUS FY29 H2=' + $fy29H2 + '; DERIVED Q3 FY29=' + $q3fy29
'CONSENSUS P2 NI=' + $consensusNI2 + '; EPS REBASED TO 824=' + ($consensusNI2 / $shares) + '; MODEL GAP=' + ($modelNI2 - $consensusNI2) + '; GAP PCT=' + (($modelNI2 / $consensusNI2) - [decimal]1)
$consensusTwoYearEffect = (($consensusNI1 - $modelNI1) / (Pow-Factor $rate 1) + ($consensusNI2 - $modelNI2) / (Pow-Factor $rate 2)) / $shares
'CONSENSUS TWO-YEAR CASH-ONLY EFFECT=' + $consensusTwoYearEffect

function Weighted-AtRate([decimal]$newRate) {
    $weighted = [decimal]0
    foreach ($scenario in $scenarios) {
        $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
        $scenarioAssets = $assets
        if ($scenario.Id -eq 'O5') { $scenarioAssets = [decimal]0 }
        $value = Revalue-Path $scenario $path $newRate $scenarioAssets $shares ([decimal]0.06) ([decimal]1825) 'AppliedCorrections'
        $weighted += $scenario.Prob * $value.PerShare
    }
    return $weighted
}

$atMorningstarRate = Weighted-AtRate ([decimal]0.088)
$atMchRate = Weighted-AtRate ([decimal]0.09)
'MORNINGSTAR 8.8 RATE=' + $atMorningstarRate + '; EFFECT=' + ($atMorningstarRate - $baseWeighted)
'MCH 9.0 RATE=' + $atMchRate + '; EFFECT=' + ($atMchRate - $baseWeighted)

$atMorningstarShares = $baseWeighted * $shares / [decimal]959
$atMchShares = $baseWeighted * $shares / [decimal]780
$atTwoPctDilution = $baseWeighted / ([decimal]1 + [decimal]0.02)
'MORNINGSTAR 959 SHARES=' + $atMorningstarShares + '; EFFECT=' + ($atMorningstarShares - $baseWeighted)
'MCH 780 SHARES=' + $atMchShares + '; EFFECT=' + ($atMchShares - $baseWeighted)
'ONE-YEAR 2 PCT DILUTION=' + $atTwoPctDilution + '; EFFECT=' + ($atTwoPctDilution - $baseWeighted)

# P10 proxy for Morningstar's Stage III convention: marginal return equals the hurdle.
# This is stricter than Morningstar's disclosed year-20 fade and therefore is a diagnostic bound.
$atHurdleWeighted = [decimal]0
foreach ($item in $audit) {
    $scenario = $item.Scenario
    $newPerShare = $item.Corrected.PerShare
    if ($scenario.DefaultAt -eq 0) {
        $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
        $last = $path[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $scenario.TerminalG)
        $terminalOperatingIncome = $terminalRevenue * $scenario.OpM[9]
        $terminalPretax = $terminalOperatingIncome - [decimal]1825
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $scenario.Tax[9] } else { $terminalTax = [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $scenario.Tax[9])
        if ($scenario.TerminalG -gt 0) { $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat } else { $terminalReinvestment = [decimal]0 }
        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $newTerminalValue = $terminalOwnerCash / ($rate - $scenario.TerminalG)
        $scenarioAssets = $assets
        $newEquity = $item.Corrected.PVFlows + ($newTerminalValue / (Pow-Factor $rate 10)) + $scenarioAssets
        $newPerShare = $newEquity / $shares
    }
    $atHurdleWeighted += $scenario.Prob * $newPerShare
    'P10 RONIC=R ' + $scenario.Id + '=' + $newPerShare + '; EFFECT=' + ($newPerShare - $item.Corrected.PerShare)
}
'P10 RONIC=R WEIGHTED=' + $atHurdleWeighted + '; EFFECT=' + ($atHurdleWeighted - $baseWeighted)

# MCH convention diagnostics: first replace only the P10 Gordon terminal with 8x P10 owner cash.
$exitEightWeighted = [decimal]0
foreach ($item in $audit) {
    $scenario = $item.Scenario
    $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $scenarioAssets = $assets
    if ($scenario.Id -eq 'O5') { $scenarioAssets = [decimal]0 }
    $terminal = [decimal]0
    if ($scenario.DefaultAt -eq 0) { $terminal = [decimal]8 * $path[9].OwnerCash }
    $equity = $item.Corrected.PVFlows + ($terminal / (Pow-Factor $rate 10)) + $scenarioAssets
    $perShare = $equity / $shares
    $exitEightWeighted += $scenario.Prob * $perShare
}
'P10 8X EXIT WEIGHTED=' + $exitEightWeighted + '; EFFECT=' + ($exitEightWeighted - $baseWeighted)

# Then isolate a five-year explicit horizon while retaining a Gordon terminal and the model's P5 ratios.
$fiveYearWeighted = [decimal]0
foreach ($scenario in $scenarios) {
    $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $pvFive = [decimal]0
    for ($i = 0; $i -lt 5; $i++) { $pvFive += $path[$i].ValuedCash / (Pow-Factor $rate ($i + 1)) }
    $scenarioAssets = $assets
    if ($scenario.Id -eq 'O5') { $scenarioAssets = [decimal]0 }
    $terminal = [decimal]0
    if ($scenario.DefaultAt -eq 0) {
        $last = $path[4]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $scenario.TerminalG)
        $terminalOperatingIncome = $terminalRevenue * $scenario.OpM[4]
        $terminalPretax = $terminalOperatingIncome - [decimal]1825
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $scenario.Tax[4] } else { $terminalTax = [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $scenario.Tax[4])
        $terminalDA = $terminalRevenue * $scenario.DAPct[4]
        $terminalCapex = $terminalRevenue * $scenario.CapexPct[4]
        $terminalWC = ($terminalRevenue - $last.Revenue) * [decimal]0.06
        $terminalOther = [decimal]0
        if ($scenario.Id -eq 'O3') { $terminalOther = $terminalRevenue * [decimal]0.05 }
        $terminalReinvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
        if (($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2') -and $terminalReinvestment -lt 0) { $terminalReinvestment = [decimal]0 }
        if ($scenario.Id -eq 'O3') { $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat }
        if ($scenario.Id -eq 'O4') { $terminalReinvestment = [decimal]0 }
        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $terminal = $terminalOwnerCash / ($rate - $scenario.TerminalG)
    }
    $equity = $pvFive + ($terminal / (Pow-Factor $rate 5)) + $scenarioAssets
    if ($equity -lt 0) { $equity = [decimal]0 }
    $perShare = $equity / $shares
    $fiveYearWeighted += $scenario.Prob * $perShare
}
'FIVE-YEAR GORDON WEIGHTED=' + $fiveYearWeighted + '; EFFECT=' + ($fiveYearWeighted - $baseWeighted)

# Replace forecast capex with MCH's 3% of revenue, holding all other model inputs fixed.
$capexThreeWeighted = [decimal]0
foreach ($scenario in $scenarios) {
    $path = Rebuild-Path $scenario ([decimal]0.06) ([decimal]1825)
    $pvFlows = [decimal]0
    foreach ($row in $path) {
        $adjustedCash = $row.ValuedCash
        if ($scenario.DefaultAt -eq 0 -or $row.T -lt $scenario.DefaultAt) {
            $adjustedCash -= $row.Revenue * ([decimal]0.03 - $scenario.CapexPct[$row.T - 1])
        }
        $pvFlows += $adjustedCash / (Pow-Factor $rate $row.T)
    }
    $scenarioAssets = $assets
    if ($scenario.Id -eq 'O5') { $scenarioAssets = [decimal]0 }
    $terminal = [decimal]0
    if ($scenario.DefaultAt -eq 0) {
        $last = $path[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $scenario.TerminalG)
        $terminalOperatingIncome = $terminalRevenue * $scenario.OpM[9]
        $terminalPretax = $terminalOperatingIncome - [decimal]1825
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $scenario.Tax[9] } else { $terminalTax = [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $scenario.Tax[9])
        $terminalDA = $terminalRevenue * $scenario.DAPct[9]
        $terminalCapex = $terminalRevenue * [decimal]0.03
        $terminalWC = ($terminalRevenue - $last.Revenue) * [decimal]0.06
        $terminalOther = [decimal]0
        if ($scenario.Id -eq 'O3') { $terminalOther = $terminalRevenue * [decimal]0.05 }
        $terminalReinvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
        if (($scenario.Id -eq 'O1' -or $scenario.Id -eq 'O2') -and $terminalReinvestment -lt 0) { $terminalReinvestment = [decimal]0 }
        if ($scenario.Id -eq 'O3') { $terminalReinvestment = ($scenario.TerminalG / $rate) * $terminalNopat }
        if ($scenario.Id -eq 'O4') { $terminalReinvestment = [decimal]0 }
        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $terminal = $terminalOwnerCash / ($rate - $scenario.TerminalG)
    }
    $equity = $pvFlows + ($terminal / (Pow-Factor $rate 10)) + $scenarioAssets
    if ($equity -lt 0) { $equity = [decimal]0 }
    $perShare = $equity / $shares
    $capexThreeWeighted += $scenario.Prob * $perShare
}
'CAPEX 3 PCT WEIGHTED=' + $capexThreeWeighted + '; EFFECT=' + ($capexThreeWeighted - $baseWeighted)
