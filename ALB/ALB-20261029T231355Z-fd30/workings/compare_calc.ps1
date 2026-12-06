$ErrorActionPreference = 'Stop'

# Load the independently rebuilt Refute schedules and corrections without
# repeating that script's printed audit trail. All arithmetic remains decimal.
$null = . .\refute_calc.ps1

function CorrectedRateValue([string]$id, [decimal]$testRate) {
    $z = $res[$id]
    $x = $D[$id]
    $factor = [decimal]1
    $equity = [decimal]0
    foreach ($row in $z.Rows) {
        $factor = $factor * ([decimal]1 + $testRate)
        $equity += $row.OwnerCash / $factor
    }
    if ($id -ne 'R6') {
        $equity += ($z.TerminalCash / ($testRate - $x.G)) / $factor
    }
    $equity += $correctedExcessCash

    # Refute F1: selected 11% RONIC remains through 2049, then fades to the
    # model hurdle (9.18%). Only the diagnostic discount rate changes here.
    if ($id -eq 'R1') {
        $growth12 = [decimal]1
        $disc12 = [decimal]1
        1..12 | ForEach-Object {
            $growth12 = $growth12 * ([decimal]1 + $D.R1.G)
            $disc12 = $disc12 * ([decimal]1 + $testRate)
        }
        $nopat23 = $res.R1.TerminalNopat * $growth12
        $cashReduction23 = $nopat23 * $D.R1.G * (([decimal]1 / $r) - ([decimal]1 / $D.R1.Ronic))
        $reductionAtP10 = ($cashReduction23 / ($testRate - $D.R1.G)) / $disc12
        $equity -= $reductionAtP10 / $factor
    }
    if ($id -eq 'R3') {
        $equity -= $r3P10Shortfall / $factor
    }
    $value = $equity / $shares
    if ($value -lt 0) { $value = [decimal]0 }
    return $value
}

# Morningstar terminal convention diagnostic. It is an EV convention, so
# convert the P10 EBITDA multiple to equity by deducting parent face debt and
# ALB's proportionate Windfield debt. Required operating cash stays inside EV;
# current excess cash is added once. Explicit owner cash remains after interest.
$exitMultiple = [decimal]11.5
$parentFaceDebt = [decimal]1922.765
$windfieldDebtShare = [decimal]718.079
$totalDebtForExit = $parentFaceDebt + $windfieldDebtShare
$preferredDoubleCount = [decimal]83.375
$preferredDoubleCountPv = $preferredDoubleCount / ([decimal]1 + $r)
$compareValues = @{}
$compareWeighted = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $value = $corrected[$id].Equity / $shares
    if ($value -lt 0) { $value = [decimal]0 }
    $compareValues[$id] = $value
    $compareWeighted += $D[$id].Probability * $value
}
$exitValues = @{}
$exitWeighted = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $z = $res[$id]
    $factor = $z.DF10
    $equity = $z.PVFlows + $correctedExcessCash
    if ($id -ne 'R6') {
        $terminalEquity = $exitMultiple * $z.Rows[9].EBITDA - $totalDebtForExit
        $equity += $terminalEquity / $factor
    }
    if ($id -eq 'R3') { $equity -= $r3CorrectionPV }
    $value = $equity / $shares
    if ($value -lt 0) { $value = [decimal]0 }
    $exitValues[$id] = $value
    $exitWeighted += $D[$id].Probability * $value
}

$rateValues = @{}
$rateWeighted = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $rateValues[$id] = CorrectedRateValue $id ([decimal]0.10)
    $rateWeighted += $D[$id].Probability * $rateValues[$id]
}

$mchRateValues = @{}
$mchRateWeighted = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $mchRateValues[$id] = CorrectedRateValue $id ([decimal]0.105)
    $mchRateWeighted += $D[$id].Probability * $mchRateValues[$id]
}

# Isolate MCH's 10x final-year FCFE convention while retaining the model's
# ten-year horizon and 9.18% rate. R3 includes the Refute P10 reinvestment fix.
$mchTerminalValues = @{}
$mchTerminalWeighted = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $z = $res[$id]
    $equity = $z.PVFlows + $correctedExcessCash
    if ($id -ne 'R6') {
        $p10OwnerCash = $z.Rows[9].OwnerCash
        if ($id -eq 'R3') { $p10OwnerCash -= $r3P10Shortfall }
        $equity += ([decimal]10 * $p10OwnerCash) / $z.DF10
    }
    if ($id -eq 'R3') { $equity -= $r3CorrectionPV }
    $value = $equity / $shares
    if ($value -lt 0) { $value = [decimal]0 }
    $mchTerminalValues[$id] = $value
    $mchTerminalWeighted += $D[$id].Probability * $value
}

# Consensus calendarization to exact model periods. P1 has 63 days of FY26
# and 302 days of FY27. P2 spans a leap year: 63 days FY27, 303 days FY28.
$consensus = @(
    [pscustomobject]@{Name='Finanzen.net'; FY26=[decimal]11.11; FY27=[decimal]9.74},
    [pscustomobject]@{Name='S&P Global via StockAnalysis'; FY26=[decimal]11.29; FY27=[decimal]10.54},
    [pscustomobject]@{Name='Zacks'; FY26=[decimal]11.39; FY27=[decimal]11.07}
)

$modelP1Ni = [decimal]0
$modelP2Ni = [decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $modelP1Ni += $D[$id].Probability * $res[$id].Rows[0].CommonIncome
    $modelP2Ni += $D[$id].Probability * $res[$id].Rows[1].CommonIncome
}

$decimalTest = [decimal]1
1..2 | ForEach-Object { $decimalTest = $decimalTest * [decimal]1.10 }
Write-Output "DECIMAL_TEST|1.1^2=$decimalTest"
Write-Output "MODEL_CONSENSUS|Period|NI|EPS"
Write-Output "P1|$modelP1Ni|$($modelP1Ni/$shares)"
Write-Output "P2|$modelP2Ni|$($modelP2Ni/$shares)"
foreach ($c in $consensus) {
    $p1eps = ([decimal]63/[decimal]365)*$c.FY26 + ([decimal]302/[decimal]365)*$c.FY27
    $commonBasisEps = $p1eps - ($preferredDoubleCount/$shares)
    Write-Output "CONSENSUS_P1|$($c.Name)|PublishedBasisEPS=$p1eps|CommonClaimBasisEPS=$commonBasisEps|CommonClaimNI=$($commonBasisEps*$shares)"
}
$p2eps = ([decimal]63/[decimal]366)*[decimal]9.74 + ([decimal]303/[decimal]366)*[decimal]10.36
Write-Output "CONSENSUS_P2|Finanzen.net|EPS=$p2eps|NI_on_136.2=$($p2eps*$shares)"
Write-Output "PREFERRED_BASIS_ADJUSTMENT|Amount=$preferredDoubleCount|EPS=$($preferredDoubleCount/$shares)"
Write-Output "COMPARE_CORRECTED|Weighted=$compareWeighted|Change=$($compareWeighted-$correctedWeighted)"
foreach ($id in 'R1','R2','R3','R4','R5','R6') { Write-Output "$id|$($compareValues[$id])" }

Write-Output "MORNINGSTAR_RATE_10|Weighted=$rateWeighted|Change=$($rateWeighted-$compareWeighted)"
foreach ($id in 'R1','R2','R3','R4','R5','R6') { Write-Output "$id|$($rateValues[$id])" }
Write-Output "MORNINGSTAR_EXIT_11.5X|Debt=$totalDebtForExit|Weighted=$exitWeighted|Change=$($exitWeighted-$compareWeighted)"
foreach ($id in 'R1','R2','R3','R4','R5','R6') { Write-Output "$id|$($exitValues[$id])" }
Write-Output "MCH_RATE_10.5|Weighted=$mchRateWeighted|Change=$($mchRateWeighted-$compareWeighted)"
foreach ($id in 'R1','R2','R3','R4','R5','R6') { Write-Output "$id|$($mchRateValues[$id])" }
Write-Output "MCH_TERMINAL_10X_P10_FCFE|Weighted=$mchTerminalWeighted|Change=$($mchTerminalWeighted-$compareWeighted)"
foreach ($id in 'R1','R2','R3','R4','R5','R6') { Write-Output "$id|$($mchTerminalValues[$id])" }
