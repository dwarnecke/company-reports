# Caterpillar (CAT) compare-stage calculations
# Units: USD millions except per-share amounts, rates and ratios.

$ErrorActionPreference = 'Stop'

function CMPD([string]$value) { return [decimal]$value }
function CF([decimal]$value, [int]$digits = 6) {
    return (('{0:N' + $digits + '}') -f $value)
}

# Decimal-arithmetic self-test required by the analytical policy.
$selfTest = (CMPD '100') / (CMPD '4')
if ($selfTest -ne (CMPD '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Load the independently rebuilt model schedules and the refute-stage corrections.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$compareShares = CMPD '459.394174'
$compareTax = CMPD '0.23'
$cashYieldProxy = CMPD '0.0486'
$compareExcess = CMPD '2269'

# MarketScreener consensus snapshot retrieved 2026-11-09. Calendar-year figures.
$consensus = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue=(CMPD '79407'); NetIncome=(CMPD '12312') }
    FY2027 = [pscustomobject]@{ Revenue=(CMPD '88541'); NetIncome=(CMPD '14530') }
    FY2028 = [pscustomobject]@{ Revenue=(CMPD '98376'); NetIncome=(CMPD '16627') }
}

# Rebase calendar years to the run's twelve-month periods by exact calendar-day
# weights. P1 has 52 future days in 2026 and 313 in 2027. P2 has 52 days in
# 2027 and 314 in leap-year 2028. This is a straight-line timing convention;
# it does not claim that Caterpillar's quarterly seasonality is uniform.
$p1w2026 = (CMPD '52') / (CMPD '365')
$p1w2027 = (CMPD '313') / (CMPD '365')
$p2w2027 = (CMPD '52') / (CMPD '366')
$p2w2028 = (CMPD '314') / (CMPD '366')

$rebased = [ordered]@{
    P1 = [pscustomobject]@{
        Revenue=$consensus.FY2026.Revenue*$p1w2026 + $consensus.FY2027.Revenue*$p1w2027
        NetIncome=$consensus.FY2026.NetIncome*$p1w2026 + $consensus.FY2027.NetIncome*$p1w2027
    }
    P2 = [pscustomobject]@{
        Revenue=$consensus.FY2027.Revenue*$p2w2027 + $consensus.FY2028.Revenue*$p2w2028
        NetIncome=$consensus.FY2027.NetIncome*$p2w2027 + $consensus.FY2028.NetIncome*$p2w2028
    }
}

$weightedPeriods = [ordered]@{}
foreach ($period in 1..2) {
    $rev=CMPD '0'; $ni=CMPD '0'
    foreach ($id in $scenarios.Keys) {
        $prob=[decimal]$scenarios[$id].Probability
        $rev += $prob*[decimal]$independent[$id].Rows[$period-1].Revenue
        $ni += $prob*[decimal]$independent[$id].Rows[$period-1].NetIncome
    }
    $weightedPeriods["P$period"]=[pscustomobject]@{Revenue=$rev;NetIncome=$ni;EPS=$ni/$compareShares}
}

$o2Periods = [ordered]@{}
foreach ($period in 1..2) {
    $row=$independent.O2.Rows[$period-1]
    $o2Periods["P$period"]=[pscustomobject]@{
        Revenue=[decimal]$row.Revenue
        NetIncome=[decimal]$row.NetIncome
        EPS=[decimal]$row.NetIncome/$compareShares
        NetMargin=[decimal]$row.NetIncome/[decimal]$row.Revenue
    }
}

# Gap split: consensus minus O2. The basis estimate represents after-tax income
# on the excess assets that the model excludes. The 10-year Treasury yield is a
# transparent yield proxy, not a claim about consensus analysts' portfolios.
$basisEstimate = $compareExcess*$cashYieldProxy*((CMPD '1')-$compareTax)
$gaps=[ordered]@{}
foreach ($periodName in @('P1','P2')) {
    $c=$rebased[$periodName]; $o=$o2Periods[$periodName]
    $gap=[decimal]$c.NetIncome-[decimal]$o.NetIncome
    $scale=([decimal]$c.Revenue-[decimal]$o.Revenue)*[decimal]$o.NetMargin
    $margin=$gap-$basisEstimate-$scale
    $gaps[$periodName]=[pscustomobject]@{Gap=$gap;Basis=$basisEstimate;Scale=$scale;Margin=$margin;Check=$basisEstimate+$scale+$margin-$gap}
}

$gapPvDiagnostic = $gaps.P1.Gap/((CMPD '1')+$refRate) + $gaps.P2.Gap/(((CMPD '1')+$refRate)*((CMPD '1')+$refRate))
$gapPvPerShareDiagnostic = $gapPvDiagnostic/$compareShares

# Morningstar-method diagnostic. Refute capped incremental returns at r at P11.
# Morningstar's published method gives wide-moat firms a 10-15+ year Stage-II
# fade. Extend only the P11 excess owner cash that R1 removed, linearly to zero
# over ten years, growing it at each outcome's terminal growth. This is a
# mechanical one-convention diagnostic, not Morningstar's inaccessible CAT model.
$moatFadeEffectWeighted=CMPD '0'
$moatFadeByOutcome=[ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $deltaP11=[decimal]$corrected[$id].OriginalTerminalCash-[decimal]$corrected[$id].AdjustedTerminalCash
    $growth=[decimal]$scenarios[$id].TerminalGrowth
    $discountFactor=CMPD '1'; 1..10 | ForEach-Object { $discountFactor*=((CMPD '1')+$refRate) }
    $growthFactor=CMPD '1'; $pv=CMPD '0'
    foreach ($year in 11..20) {
        $discountFactor*=((CMPD '1')+$refRate)
        if ($year -gt 11) { $growthFactor*=((CMPD '1')+$growth) }
        $fade=(CMPD ([string](21-$year)))/(CMPD '10')
        $pv += $deltaP11*$growthFactor*$fade/$discountFactor
    }
    $perShare=$pv/$compareShares
    $moatFadeByOutcome[$id]=$perShare
    $moatFadeEffectWeighted += [decimal]$scenarios[$id].Probability*$perShare
}

$morningstarFairValue=CMPD '720'
$outsideGap=$morningstarFairValue-$weightedCorrected

"`nConsensus rebase"
"Period | FY first weight | FY second weight | Revenue | Net income | EPS on run shares"
"P1 | $(CF $p1w2026 9) | $(CF $p1w2027 9) | $(CF $rebased.P1.Revenue 3) | $(CF $rebased.P1.NetIncome 3) | $(CF ($rebased.P1.NetIncome/$compareShares) 4)"
"P2 | $(CF $p2w2027 9) | $(CF $p2w2028 9) | $(CF $rebased.P2.Revenue 3) | $(CF $rebased.P2.NetIncome 3) | $(CF ($rebased.P2.NetIncome/$compareShares) 4)"

"`nModel comparison"
"Period | Series | Revenue | Net income | EPS"
foreach ($periodName in @('P1','P2')) {
    $c=$rebased[$periodName]; $w=$weightedPeriods[$periodName]; $o=$o2Periods[$periodName]
    "$periodName | Consensus rebased | $(CF $c.Revenue 3) | $(CF $c.NetIncome 3) | $(CF ($c.NetIncome/$compareShares) 4)"
    "$periodName | Probability-weighted model | $(CF $w.Revenue 3) | $(CF $w.NetIncome 3) | $(CF $w.EPS 4)"
    "$periodName | O2 Diversified Conversion | $(CF $o.Revenue 3) | $(CF $o.NetIncome 3) | $(CF $o.EPS 4)"
}

"`nO2 net-income gap split (consensus less O2)"
"Period | Gap | Basis estimate | Scale | Margin/residual | Check"
foreach ($periodName in @('P1','P2')) {
    $x=$gaps[$periodName]
    "$periodName | $(CF $x.Gap 3) | $(CF $x.Basis 3) | $(CF $x.Scale 3) | $(CF $x.Margin 3) | $(CF $x.Check 9)"
}

"`nMorningstar bridge diagnostics"
"Corrected weighted value = $(CF $weightedCorrected 6)"
"Morningstar 2026-08-04 fair value = $(CF $morningstarFairValue 2)"
"Outside value less corrected weighted value = $(CF $outsideGap 6)"
"Weighted 10-year linear wide-moat fade effect = $(CF $moatFadeEffectWeighted 6)"
foreach ($id in $moatFadeByOutcome.Keys) { "$id moat-fade effect = $(CF ([decimal]$moatFadeByOutcome[$id]) 6)" }
"Pre-refute perpetual-excess-return effect = $(CF ($weightedModel-$weightedCorrected) 6)"
"Two-period O2 net-income-gap PV per share (if owner cash, no continuation) = $(CF $gapPvPerShareDiagnostic 6)"
