# Duolingo weigh-stage probability and operating-path checks
# Units: $ millions except percentages. Periods are consecutive twelve-month
# periods beginning on the 2026-11-09 valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Grow([decimal]$start, [decimal[]]$rates) {
    $value = $start
    foreach ($rate in $rates) {
        $value = $value * ([decimal]1 + $rate)
    }
    return $value
}

$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic smoke test failed' }
Write-Output "Arithmetic check: 10 / 4 = $known"

# Research-stage baseline, after removing interest on separately valued excess cash.
$baselineRevenue = [decimal]1182.296
$baselineOwnerCash = [decimal]160.370552
$baselineOwnerCashMargin = $baselineOwnerCash / $baselineRevenue

$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Learning platform'; Probability=[decimal]0.230; P1=[decimal]0.18; P2To5=[decimal]0.16; P6To10=[decimal]0.09; M1=[decimal]0.14; M5=[decimal]0.21; M10=[decimal]0.24 },
    [pscustomobject]@{ ID='O2'; Name='Language compounder'; Probability=[decimal]0.390; P1=[decimal]0.15; P2To5=[decimal]0.12; P6To10=[decimal]0.06; M1=[decimal]0.14; M5=[decimal]0.18; M10=[decimal]0.20 },
    [pscustomobject]@{ ID='O3'; Name='Mature utility'; Probability=[decimal]0.250; P1=[decimal]0.10; P2To5=[decimal]0.07; P6To10=[decimal]0.03; M1=[decimal]0.12; M5=[decimal]0.15; M10=[decimal]0.16 },
    [pscustomobject]@{ ID='O4'; Name='AI substitution'; Probability=[decimal]0.075; P1=[decimal]0.08; P2To5=[decimal]-0.03; P6To10=[decimal]0.01; M1=[decimal]0.09; M5=[decimal]-0.02; M10=[decimal]0.05 },
    [pscustomobject]@{ ID='O5'; Name='Trust fracture'; Probability=[decimal]0.050; P1=[decimal]0.05; P2To5=[decimal]-0.045; P6To10=[decimal]0.03; M1=[decimal]0.08; M5=[decimal]0.01; M10=[decimal]0.08 },
    [pscustomobject]@{ ID='O6'; Name='Solvency loss'; Probability=[decimal]0.005; P1=$null; P2To5=$null; P6To10=$null; M1=$null; M5=$null; M10=$null }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum, not 1" }

Write-Output ("Baseline owner-cash margin: {0:N4}%" -f ([decimal]100 * $baselineOwnerCashMargin))
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
Write-Output ''
Write-Output 'Operating-path endpoint checks'

foreach ($outcome in $outcomes) {
    if ($outcome.ID -eq 'O6') {
        Write-Output "$($outcome.ID) $($outcome.Name): no going-concern revenue endpoint"
        continue
    }

    $ratesToP5 = @($outcome.P1) + @($outcome.P2To5, $outcome.P2To5, $outcome.P2To5, $outcome.P2To5)
    $revenueP5 = Grow $baselineRevenue $ratesToP5
    $ratesP6ToP10 = @($outcome.P6To10, $outcome.P6To10, $outcome.P6To10, $outcome.P6To10, $outcome.P6To10)
    $revenueP10 = Grow $revenueP5 $ratesP6ToP10
    $ownerCashP5 = $revenueP5 * $outcome.M5
    $ownerCashP10 = $revenueP10 * $outcome.M10

    Write-Output (("{0} {1}: probability={2:N1}%; P5 revenue={3:N3}; P10 revenue={4:N3}; P5 owner cash={5:N3}; P10 owner cash={6:N3}" -f `
        $outcome.ID, $outcome.Name, ([decimal]100 * $outcome.Probability), $revenueP5, $revenueP10, $ownerCashP5, $ownerCashP10))
}

