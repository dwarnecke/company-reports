# ServiceNow (NOW) compare-stage calculations, valuation date 2026-11-12.
# USD millions except EPS and per-share values. Material arithmetic uses [decimal].
#
# Inputs at the top:
# - Corrected schedules/functions: 04-refute-recompute.ps1.
# - Consensus snapshot (Tenet, 2026-11-12): FY26/FY27/FY28 revenue
#   $16.2bn/$19.2bn/$22.7bn and Street EPS $3.95/$4.80/$5.86.
# - Actual 9M26 revenue $11,863m and company non-GAAP NI $2,981m.
# - O2 modeled SBC: P1 $2,635.48m; P2 $2,761.64m.
# - Purchased-intangible amortization at 2026-09-30: remainder 2026 $197m,
#   2027 $783m, 2028 $730m.
# - Morningstar diagnostic: 5% revenue growth for ten extra years before the
#   run's 3.75% terminal growth (a labeled approximation of "mid-single digits").
# - Henry Fund discount convention: 8.55% WACC and 1,046.3m shares.

$ErrorActionPreference = 'Stop'

$consRev26 = [decimal]'16200'
$consRev27 = [decimal]'19200'
$consRev28 = [decimal]'22700'
$consEps26 = [decimal]'3.95'
$consEps27 = [decimal]'4.80'
$consEps28 = [decimal]'5.86'
$actual9mRevenue = [decimal]'11863'
$actual9mNonGaapNi = [decimal]'2981'
$o2SbcP1 = [decimal]'2635.48'
$o2SbcP2 = [decimal]'2761.64'
$amortRem26 = [decimal]'197'
$amort27 = [decimal]'783'
$amort28 = [decimal]'730'
$morningstarMidSingleGrowth = [decimal]'0.05'
$morningstarExtraYears = 10
$henryWacc = [decimal]'0.0855'
$henryShares = [decimal]'1046.3'
$correctedWeightedReported = [decimal]'87.99'

# Import the independently rebuilt cases and valuation functions without
# reproducing their printed audit report.
. .\04-refute-recompute.ps1 | Out-Null

$baselineR = [decimal]'0.0951'
$r = $baselineR
$finalProb = @{ O1=[decimal]'0.22'; O2=[decimal]'0.51'; O3=[decimal]'0.19'; O4=[decimal]'0.08' }

$known = (([decimal]'100' + [decimal]'50' - [decimal]'25') / [decimal]'5')
if ($known -ne 25) { throw 'Decimal arithmetic test failed.' }

# Rebase calendar-fiscal consensus onto the run's anniversary periods and
# constant diluted share count. Period 1 is 49/92 of Q4 2026 plus 316/365 of
# FY2027. Period 2 is 49/365 of FY2027 plus 317/366 of leap-year FY2028.
$consNi26 = $consEps26 * $shares
$consNi27 = $consEps27 * $shares
$consNi28 = $consEps28 * $shares
$impliedQ4Rev = $consRev26 - $actual9mRevenue
$impliedQ4Ni = $consNi26 - $actual9mNonGaapNi

$consP1Rev = $impliedQ4Rev * [decimal]'49' / [decimal]'92' + $consRev27 * [decimal]'316' / [decimal]'365'
$consP1Ni = $impliedQ4Ni * [decimal]'49' / [decimal]'92' + $consNi27 * [decimal]'316' / [decimal]'365'
$consP2Rev = $consRev27 * [decimal]'49' / [decimal]'365' + $consRev28 * [decimal]'317' / [decimal]'366'
$consP2Ni = $consNi27 * [decimal]'49' / [decimal]'365' + $consNi28 * [decimal]'317' / [decimal]'366'
$consP1Eps = $consP1Ni / $shares
$consP2Eps = $consP2Ni / $shares

$byId = @{}
foreach ($x in $results) { $byId[$x.Id] = $x }

# Preserve R3's 3% federal condition in the statement comparison by using the
# same O2-minus-O5 loss proxy that the refute stage used for per-share value.
$fedP1Rev = [decimal]'0.03' * ($byId.O2.Rows[0].Revenue - $byId.O5.Rows[0].Revenue)
$fedP1Ni = [decimal]'0.03' * ($byId.O2.Rows[0].NI - $byId.O5.Rows[0].NI)
$fedP2Rev = [decimal]'0.03' * ($byId.O2.Rows[1].Revenue - $byId.O5.Rows[1].Revenue)
$fedP2Ni = [decimal]'0.03' * ($byId.O2.Rows[1].NI - $byId.O5.Rows[1].NI)

$modelRows = @()
$weightedP1Rev = [decimal]0; $weightedP1Ni = [decimal]0
$weightedP2Rev = [decimal]0; $weightedP2Ni = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $byId[$id]
    $p1Rev = $x.Rows[0].Revenue - $fedP1Rev
    $p1Ni = $x.Rows[0].NI - $fedP1Ni
    $p2Rev = $x.Rows[1].Revenue - $fedP2Rev
    $p2Ni = $x.Rows[1].NI - $fedP2Ni
    $weightedP1Rev += $finalProb[$id] * $p1Rev
    $weightedP1Ni += $finalProb[$id] * $p1Ni
    $weightedP2Rev += $finalProb[$id] * $p2Rev
    $weightedP2Ni += $finalProb[$id] * $p2Ni
    $modelRows += [pscustomobject]@{ Id=$id; P1Rev=$p1Rev; P1Ni=$p1Ni; P2Rev=$p2Rev; P2Ni=$p2Ni }
}
$weightedP1Eps = $weightedP1Ni / $shares
$weightedP2Eps = $weightedP2Ni / $shares
$o2Row = $modelRows | Where-Object Id -eq 'O2'

# Net-income gap decomposition: consensus minus corrected O2. "Basis" is the
# computable minimum from model SBC and scheduled purchased-intangible
# amortization after modeled tax. Undisclosed future restructuring/transaction
# adjustments and non-operating investment income remain inside the residual.
$amortP1 = $amortRem26 * [decimal]'49' / [decimal]'92' + $amort27 * [decimal]'316' / [decimal]'365'
$amortP2 = $amort27 * [decimal]'49' / [decimal]'365' + $amort28 * [decimal]'317' / [decimal]'366'
$basisP1 = ($o2SbcP1 + $amortP1) * (1 - [decimal]'0.25')
$basisP2 = ($o2SbcP2 + $amortP2) * (1 - [decimal]'0.24')
$gapP1 = $consP1Ni - $o2Row.P1Ni
$gapP2 = $consP2Ni - $o2Row.P2Ni
$scaleP1 = ($consP1Rev - $o2Row.P1Rev) * ($o2Row.P1Ni / $o2Row.P1Rev)
$scaleP2 = ($consP2Rev - $o2Row.P2Rev) * ($o2Row.P2Ni / $o2Row.P2Rev)
$marginP1 = $gapP1 - $basisP1 - $scaleP1
$marginP2 = $gapP2 - $basisP2 - $scaleP2

function Value-ExtendedMidSingleGrowth([object[]]$rows, [decimal]$excess) {
    $pv = [decimal]0
    foreach ($row in $rows) { $pv += $row.FCFE / (Factor $r $row.Year) }
    $y10 = $rows[-1]
    $revenue = $y10.Revenue
    $debt = $y10.Debt
    $netInvMargin = $y10.NetInv / $y10.Revenue
    $discount = Factor $r 10

    # One changed convention: retain mid-single-digit revenue growth for ten
    # additional explicit years; all other year-10 operating ratios stay fixed.
    foreach ($n in 1..$morningstarExtraYears) {
        $revenue *= (1 + $morningstarMidSingleGrowth)
        $opIncome = $revenue * $y10.OpMargin
        $interest = $debt * $interestRates[-1]
        $ni = ($opIncome - $interest) * (1 - $y10.TaxRate)
        $netInv = $revenue * $netInvMargin
        $netBorrow = $L * $netInv
        $fcfe = $ni - (1 - $L) * $netInv
        $debt += $netBorrow
        $discount *= (1 + $r)
        $pv += $fcfe / $discount
    }

    # Thereafter return to the run's 3.75% terminal convention and recursively
    # value the debt/interest transition, as corrected in R1.
    foreach ($n in 1..500) {
        $revenue *= (1 + $g)
        $opIncome = $revenue * $y10.OpMargin
        $interest = $debt * $interestRates[-1]
        $ni = ($opIncome - $interest) * (1 - $y10.TaxRate)
        $netInv = $revenue * $netInvMargin
        $netBorrow = $L * $netInv
        $fcfe = $ni - (1 - $L) * $netInv
        $debt += $netBorrow
        $discount *= (1 + $r)
        $pv += $fcfe / $discount
    }
    ($pv + $excess) / $shares
}

function FourOutcomeValuesAtCurrentRate([switch]$ExtendedGrowth) {
    $standalone = @{}
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $x = $byId[$id]
        if ($ExtendedGrowth) {
            $standalone[$id] = Value-ExtendedMidSingleGrowth $x.Rows $correctExcess
        } else {
            $standalone[$id] = (Value-RecursiveTerminal $x.Rows $correctExcess).PerShare
        }
    }
    $condition = [decimal]'0.03' * ($standalone.O2 - $standalone.O5)
    $weighted = [decimal]0
    $final = @{}
    foreach ($id in @('O1','O2','O3','O4')) {
        $final[$id] = $standalone[$id] - $condition
        $weighted += $finalProb[$id] * $final[$id]
    }
    [pscustomobject]@{ Final=$final; Weighted=$weighted; FederalCondition=$condition }
}

$baseline = FourOutcomeValuesAtCurrentRate
$morningstarGrowthBridge = FourOutcomeValuesAtCurrentRate -ExtendedGrowth

$r = $henryWacc
$henryRateBridge = FourOutcomeValuesAtCurrentRate
$r = $baselineR

$henryShareFinal = @{}
$henryShareWeighted = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $henryShareFinal[$id] = $baseline.Final[$id] * $shares / $henryShares
    $henryShareWeighted += $finalProb[$id] * $henryShareFinal[$id]
}

"Known decimal check: $known PASS"
""
"CONSENSUS REBASE"
"ImpliedQ4 | Revenue=$(R2 $impliedQ4Rev) | StreetNI=$(R2 $impliedQ4Ni)"
"P1 | Revenue=$(R2 $consP1Rev) | NI=$(R2 $consP1Ni) | EPS=$(R2 $consP1Eps)"
"P2 | Revenue=$(R2 $consP2Rev) | NI=$(R2 $consP2Ni) | EPS=$(R2 $consP2Eps)"
"ModelWeighted P1 | Revenue=$(R2 $weightedP1Rev) | NI=$(R2 $weightedP1Ni) | EPS=$(R2 $weightedP1Eps)"
"ModelWeighted P2 | Revenue=$(R2 $weightedP2Rev) | NI=$(R2 $weightedP2Ni) | EPS=$(R2 $weightedP2Eps)"
"O2 P1 | Revenue=$(R2 $o2Row.P1Rev) | NI=$(R2 $o2Row.P1Ni) | EPS=$(R2 ($o2Row.P1Ni/$shares))"
"O2 P2 | Revenue=$(R2 $o2Row.P2Rev) | NI=$(R2 $o2Row.P2Ni) | EPS=$(R2 ($o2Row.P2Ni/$shares))"
"Federal expected statement decrement P1 | Revenue=$(R2 $fedP1Rev) | NI=$(R2 $fedP1Ni)"
"Federal expected statement decrement P2 | Revenue=$(R2 $fedP2Rev) | NI=$(R2 $fedP2Ni)"
""
"GAPS (consensus minus corrected O2)"
"P1 | Gap=$(R2 $gapP1) | Basis=$(R2 $basisP1) | Scale=$(R2 $scaleP1) | MarginResidual=$(R2 $marginP1) | Check=$(R2 ($basisP1+$scaleP1+$marginP1))"
"P2 | Gap=$(R2 $gapP2) | Basis=$(R2 $basisP2) | Scale=$(R2 $scaleP2) | MarginResidual=$(R2 $marginP2) | Check=$(R2 ($basisP2+$scaleP2+$marginP2))"
"Basis detail | P1SBC=$o2SbcP1 | P1Amort=$(R2 $amortP1) | P2SBC=$o2SbcP2 | P2Amort=$(R2 $amortP2)"
""
"BRIDGES"
"Baseline recomputed weighted=$(R2 $baseline.Weighted) vs reported=$correctedWeightedReported"
"Morningstar 5pct years11-20 then 3.75pct | Weighted=$(R2 $morningstarGrowthBridge.Weighted) | Effect=$(R2 ($morningstarGrowthBridge.Weighted-$baseline.Weighted))"
foreach ($id in @('O1','O2','O3','O4')) { "  $id effect=$(R2 ($morningstarGrowthBridge.Final[$id]-$baseline.Final[$id]))" }
"Henry rate 8.55pct only | Weighted=$(R2 $henryRateBridge.Weighted) | Effect=$(R2 ($henryRateBridge.Weighted-$baseline.Weighted))"
foreach ($id in @('O1','O2','O3','O4')) { "  $id effect=$(R2 ($henryRateBridge.Final[$id]-$baseline.Final[$id]))" }
"Henry shares 1046.3m only | Weighted=$(R2 $henryShareWeighted) | Effect=$(R2 ($henryShareWeighted-$baseline.Weighted))"
foreach ($id in @('O1','O2','O3','O4')) { "  $id effect=$(R2 ($henryShareFinal[$id]-$baseline.Final[$id]))" }
"Outside endpoints vs run (not adopted): Morningstar100=$(R2 ([decimal]'100'-$baseline.Weighted)); GLS103.89=$(R2 ([decimal]'103.89'-$baseline.Weighted)); Henry20.53=$(R2 ([decimal]'20.53'-$baseline.Weighted))"
