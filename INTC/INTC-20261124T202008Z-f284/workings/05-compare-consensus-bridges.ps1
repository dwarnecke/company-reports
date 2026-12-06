# Intel Compare-stage calculations. USD millions except EPS and per-share values.
# Forecast periods end November 24, 2027 and November 24, 2028.
# All arithmetic is [decimal]; discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function R4([decimal]$x) { [decimal]::Round($x, 4) }

# ---------- Compare-stage inputs ----------
$compareValuationDate = '2026-11-24'
$refuteShares = Dec '5373'
$currentQuarterDilutedShares = Dec '5440' # Intel Q4 2026 management outlook
$continuingManufacturingP1GrossCapexFloor = Dec '20000'

$q4RevenueMidpoint = Dec '15500'
$q4AdjustedEPS = Dec '0.25'
$fy2027ConsensusRevenue = Dec '69500'
$fy2027ConsensusAdjustedEPS = Dec '1.80'
$fy2028ConsensusRevenue = Dec '84700'
$fy2028ConsensusAdjustedEPS = Dec '2.98'

$pierceRate = Dec '0.085'
$pierceGrowth = Dec '0.025'
$trefisRate = Dec '0.102'
$trefisGrowth = Dec '0.030'
$moschovakisRate = Dec '0.07'
$moschovakisShares = Dec '6000'

if (((Dec '2') + (Dec '3')) -ne (Dec '5')) { throw 'Known decimal check failed.' }

# Reuse the independently checked Refute schedules and formulas without printing that script again.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Weighted-Value($runs, [decimal]$DefaultValue = 0) {
    [decimal]$answer = (Dec '0')
    foreach ($c in $cases) { $answer += $c.P * $runs[$c.ID].Value.PerShare }
    $answer += (Dec '0.05') * $DefaultValue
    $answer
}

function Run-All([decimal]$DiscountRate) {
    $answer = @{}
    foreach ($c in $cases) {
        $answer[$c.ID] = Run-Case $c $correctedL $c.CorrectedR $DiscountRate $false $false
    }
    $answer
}

function Value-AtHorizon($c, $rows, [int]$Horizon, [decimal]$DiscountRate, [decimal]$TerminalR, [decimal]$DebtShare) {
    [decimal]$df = Dec '1'; [decimal]$pv = Dec '0'
    for ($i = 0; $i -lt $Horizon; $i++) {
        $df = $df / ((Dec '1') + $DiscountRate)
        $pv += $rows[$i].OCF * $df
    }
    $last = $rows[$Horizon - 1]
    [decimal]$nextRevenue = $last.Revenue * ((Dec '1') + $g)
    [decimal]$nextOI = $nextRevenue * $last.Margin
    [decimal]$nextNOPAT = $nextOI * ((Dec '1') - $tax)
    [decimal]$nextPretax = $nextOI - ($last.Debt * $costDebt)
    [decimal]$nextTax = Dec '0'; if ($nextPretax -gt (Dec '0')) { $nextTax = $nextPretax * $tax }
    [decimal]$nextNI = $nextPretax - $nextTax - ($nextRevenue * $c.NCIRatio[$Horizon - 1])
    [decimal]$nextInvestment = ($g / $TerminalR) * $nextNOPAT
    [decimal]$nextBorrowing = $DebtShare * $nextInvestment
    [decimal]$nextOCF = $nextNI - $nextInvestment + $nextBorrowing
    [decimal]$terminal = $nextOCF / ($DiscountRate - $g)
    [decimal]$equity = $pv + ($terminal * $df) + $excessAssets
    if ($equity -lt (Dec '0')) { $equity = Dec '0' }
    $equity / $shares
}

# Refute-stage starting value at 5,373m shares.
$refuteWeighted = Weighted-Value $final

# C1: replace the derived point-in-time proxy with management's Q4 diluted-share forecast.
$shares = $currentQuarterDilutedShares
$afterShare = Run-All $r
$afterShareWeighted = Weighted-Value $afterShare

# C2: for outcomes that retain manufacturing, raise P1 gross capex to a conservative
# $20bn floor. This is below the unquantified "up strongly" FY2027 outlook and does
# not adopt the outside $28bn-$30bn estimate.
foreach ($c in $cases) {
    if ($c.ID -eq 'O1' -or $c.ID -eq 'O2') {
        [decimal]$p1Revenue = ($c.P1 | Measure-Object -Sum).Sum
        $c.Capex[0] = $continuingManufacturingP1GrossCapexFloor / $p1Revenue
    }
}
$compareFinal = Run-All $r
$compareWeighted = Weighted-Value $compareFinal

# Corrected sensitivities.
$compareSensitivity = @{}
foreach ($c in $cases) {
    $compareSensitivity[$c.ID] = [pscustomobject]@{
        Minus = (Run-Case $c $correctedL $c.CorrectedR ($r - (Dec '0.01')) $false $false).Value.PerShare
        Plus = (Run-Case $c $correctedL $c.CorrectedR ($r + (Dec '0.01')) $false $false).Value.PerShare
        NoBorrow = (Run-Case $c $correctedL $c.CorrectedR $r $true $false).Value.PerShare
        Held = (Run-Case $c $correctedL $c.CorrectedR $r $false $true).Value.PerShare
    }
}

# Consensus is adjusted EPS. Rebase calendar/fiscal-year estimates to exact
# November 24 periods and multiply by this run's corrected fixed share count.
[decimal]$consensusRevenueP1 = ($q4RevenueMidpoint / (Dec '3')) + (($fy2027ConsensusRevenue * (Dec '11')) / (Dec '12'))
[decimal]$consensusEPSP1 = ($q4AdjustedEPS / (Dec '3')) + (($fy2027ConsensusAdjustedEPS * (Dec '11')) / (Dec '12'))
[decimal]$consensusNIP1 = $consensusEPSP1 * $shares
[decimal]$consensusRevenueP2 = ($fy2027ConsensusRevenue / (Dec '12')) + (($fy2028ConsensusRevenue * (Dec '11')) / (Dec '12'))
[decimal]$consensusEPSP2 = ($fy2027ConsensusAdjustedEPS / (Dec '12')) + (($fy2028ConsensusAdjustedEPS * (Dec '11')) / (Dec '12'))
[decimal]$consensusNIP2 = $consensusEPSP2 * $shares

$modelPeriods = @()
for ($p = 0; $p -lt 2; $p++) {
    [decimal]$weightedRevenue = Dec '0'; [decimal]$weightedNI = Dec '0'
    foreach ($c in $cases) {
        $weightedRevenue += $c.P * $compareFinal[$c.ID].Rows[$p].Revenue
        $weightedNI += $c.P * $compareFinal[$c.ID].Rows[$p].NI
    }
    # O5 has no going-concern operations and contributes zero revenue and income.
    $modelPeriods += [pscustomobject]@{
        Period = $p + 1
        WeightedRevenue = $weightedRevenue
        WeightedNI = $weightedNI
        WeightedEPS = $weightedNI / $shares
        O2Revenue = $compareFinal.O2.Rows[$p].Revenue
        O2NI = $compareFinal.O2.Rows[$p].NI
        O2EPS = $compareFinal.O2.Rows[$p].NI / $shares
    }
}

[decimal]$gapP1 = $consensusNIP1 - $modelPeriods[0].O2NI
[decimal]$gapP2 = $consensusNIP2 - $modelPeriods[1].O2NI
[decimal]$scaleP1 = ($consensusRevenueP1 - $modelPeriods[0].O2Revenue) * ($modelPeriods[0].O2NI / $modelPeriods[0].O2Revenue)
[decimal]$scaleP2 = ($consensusRevenueP2 - $modelPeriods[1].O2Revenue) * ($modelPeriods[1].O2NI / $modelPeriods[1].O2Revenue)
[decimal]$identifiedSBCP1 = $modelPeriods[0].O2Revenue * (Dec '0.04')
[decimal]$identifiedSBCP2 = $modelPeriods[1].O2Revenue * (Dec '0.04')

# One-convention-at-a-time outside-method bridges from the corrected base.
$morningstarNoMoatRuns = @{}
foreach ($c in $cases) {
    $morningstarNoMoatRuns[$c.ID] = Run-Case $c $correctedL $r $r $false $false
}
$morningstarNoMoatWeighted = Weighted-Value $morningstarNoMoatRuns

$pierceRateRuns = Run-All $pierceRate
$pierceRateWeighted = Weighted-Value $pierceRateRuns
$baseG = $g
$g = $pierceGrowth
$pierceGrowthRuns = Run-All $r
$pierceGrowthWeighted = Weighted-Value $pierceGrowthRuns
$g = $baseG

[decimal]$pierceHorizonWeighted = Dec '0'
foreach ($c in $cases) {
    [decimal]$terminalR = $c.CorrectedR; if ($c.ID -eq 'O4') { $terminalR = $r }
    $pierceHorizonWeighted += $c.P * (Value-AtHorizon $c $compareFinal[$c.ID].Rows 5 $r $terminalR $correctedL)
}

$trefisRateRuns = Run-All $trefisRate
$trefisRateWeighted = Weighted-Value $trefisRateRuns
$g = $trefisGrowth
$trefisGrowthRuns = Run-All $r
$trefisGrowthWeighted = Weighted-Value $trefisGrowthRuns
$g = $baseG

$moschovakisRateRuns = Run-All $moschovakisRate
$moschovakisRateWeighted = Weighted-Value $moschovakisRateRuns
$shares = $moschovakisShares
$moschovakisShareRuns = Run-All $r
$moschovakisShareWeighted = Weighted-Value $moschovakisShareRuns
$shares = $currentQuarterDilutedShares

Write-Output 'Known decimal check: 2 + 3 = 5'
Write-Output "Valuation date=$compareValuationDate; r=$r; g=$g; corrected shares=$shares"
Write-Output "Refute weighted=$(R4 $refuteWeighted); after C1=$(R4 $afterShareWeighted); after C2=$(R4 $compareWeighted)"
Write-Output "C1 effect=$(R4 ($afterShareWeighted-$refuteWeighted)); C2 effect=$(R4 ($compareWeighted-$afterShareWeighted))"
Write-Output "CHANGE LOG VALUES"
foreach ($c in $cases) { Write-Output "$($c.ID) refute=$(R4 $final[$c.ID].Value.PerShare) afterC1=$(R4 $afterShare[$c.ID].Value.PerShare) afterC2=$(R4 $compareFinal[$c.ID].Value.PerShare)" }

Write-Output "`nCORRECTED OUTCOMES"
foreach ($c in $cases) { Write-Output "$($c.ID) value=$(R4 $compareFinal[$c.ID].Value.PerShare) P1 gross capex=$(R4 ($compareFinal[$c.ID].Rows[0].NetCapex / ((Dec '1')-$c.Funding[0])))" }

Write-Output "`nCORRECTED SENSITIVITIES"
foreach ($c in $cases) { $s=$compareSensitivity[$c.ID]; Write-Output "$($c.ID) minus=$(R4 $s.Minus) plus=$(R4 $s.Plus) noBorrow=$(R4 $s.NoBorrow) held=$(R4 $s.Held)" }

Write-Output "`nCONSENSUS AND MODEL"
Write-Output "P1 consensus revenue=$(R4 $consensusRevenueP1) NI=$(R4 $consensusNIP1) EPS=$(R4 $consensusEPSP1)"
Write-Output "P2 consensus revenue=$(R4 $consensusRevenueP2) NI=$(R4 $consensusNIP2) EPS=$(R4 $consensusEPSP2)"
foreach ($m in $modelPeriods) { Write-Output "P$($m.Period) weighted revenue=$(R4 $m.WeightedRevenue) NI=$(R4 $m.WeightedNI) EPS=$(R4 $m.WeightedEPS); O2 revenue=$(R4 $m.O2Revenue) NI=$(R4 $m.O2NI) EPS=$(R4 $m.O2EPS)" }
Write-Output "P1 NI gap=$(R4 $gapP1) scale=$(R4 $scaleP1) identified model SBC=$(R4 $identifiedSBCP1)"
Write-Output "P2 NI gap=$(R4 $gapP2) scale=$(R4 $scaleP2) identified model SBC=$(R4 $identifiedSBCP2)"

Write-Output "`nOUTSIDE-METHOD BRIDGES (effect versus compare base)"
Write-Output "Morningstar no moat (R=r for all): value=$(R4 $morningstarNoMoatWeighted) effect=$(R4 ($morningstarNoMoatWeighted-$compareWeighted))"
Write-Output "Pierce rate 8.5%: value=$(R4 $pierceRateWeighted) effect=$(R4 ($pierceRateWeighted-$compareWeighted))"
Write-Output "Pierce g 2.5%: value=$(R4 $pierceGrowthWeighted) effect=$(R4 ($pierceGrowthWeighted-$compareWeighted))"
Write-Output "Pierce 5-year horizon with owner-CF convention retained: value=$(R4 $pierceHorizonWeighted) effect=$(R4 ($pierceHorizonWeighted-$compareWeighted))"
Write-Output "Trefis rate 10.2%: value=$(R4 $trefisRateWeighted) effect=$(R4 ($trefisRateWeighted-$compareWeighted))"
Write-Output "Trefis g 3.0%: value=$(R4 $trefisGrowthWeighted) effect=$(R4 ($trefisGrowthWeighted-$compareWeighted))"
Write-Output "Moschovakis rate 7.0%: value=$(R4 $moschovakisRateWeighted) effect=$(R4 ($moschovakisRateWeighted-$compareWeighted))"
Write-Output "Moschovakis 6,000m shares: value=$(R4 $moschovakisShareWeighted) effect=$(R4 ($moschovakisShareWeighted-$compareWeighted))"

if ($shares -ne $currentQuarterDilutedShares) { throw 'Share count not restored.' }
if ($g -ne $baseG) { throw 'Terminal growth not restored.' }
Write-Output 'All Compare calculations completed.'
