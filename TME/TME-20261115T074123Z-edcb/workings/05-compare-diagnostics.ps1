$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load the Refute-stage reconstruction and its corrected outcome objects.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function CDec([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

# Required decimal-arithmetic check.
[decimal]$known = ((CDec '144') + (CDec '36')) / (CDec '9')
if ($known -ne (CDec '20')) { throw 'Decimal arithmetic test failed' }

# MarketScreener consensus, accessed 2026-11-15.  Quarterly estimates are
# used directly where available.  The site publishes FY2028 but not Q4 2028,
# so Q4 2028 is estimated at the FY2027 Q4/FY share for the same series.
[decimal]$c26q4Revenue = CDec '9319'
[decimal[]]$c27Revenue = @((CDec '8582'),(CDec '9782'),(CDec '9980'),(CDec '10174'))
[decimal[]]$c28H1Revenue = @((CDec '9363'),(CDec '10707'))
[decimal]$c28FyRevenue = CDec '40826'
[decimal]$c27FyRevenue = CDec '38173'
[decimal]$c28q4Revenue = $c28FyRevenue * ($c27Revenue[3] / $c27FyRevenue)
[decimal]$c28q3Revenue = $c28FyRevenue - $c28H1Revenue[0] - $c28H1Revenue[1] - $c28q4Revenue

[decimal]$c26q4Ni = CDec '2262'
[decimal[]]$c27Ni = @((CDec '2063'),(CDec '2476'),(CDec '2501'),(CDec '2618'))
[decimal]$c28FyNi = CDec '10875'
[decimal]$c27FyNi = CDec '9728'
[decimal]$c28q4Ni = $c28FyNi * ($c27Ni[3] / $c27FyNi)
[decimal]$c28q3Ni = $c28FyNi - $c28q4Ni # H1 is not needed for period rebasing.

[decimal]$consensusP1Revenue = ((CDec '0.5') * $c26q4Revenue) + $c27Revenue[0] + $c27Revenue[1] + $c27Revenue[2] + ((CDec '0.5') * $c27Revenue[3])
[decimal]$consensusP1Ni = ((CDec '0.5') * $c26q4Ni) + $c27Ni[0] + $c27Ni[1] + $c27Ni[2] + ((CDec '0.5') * $c27Ni[3])
[decimal]$consensusP2Revenue = ((CDec '0.5') * $c27Revenue[3]) + $c28FyRevenue - ((CDec '0.5') * $c28q4Revenue)
[decimal]$consensusP2Ni = ((CDec '0.5') * $c27Ni[3]) + $c28FyNi - ((CDec '0.5') * $c28q4Ni)

$modelPeriods = @{}
foreach ($p in 0..1) {
    [decimal]$weightedRevenue = CDec '0'
    [decimal]$weightedNi = CDec '0'
    foreach ($id in $audits.Keys) {
        $weightedRevenue += $audits[$id].Probability * $audits[$id].Rows[$p].Revenue
        $weightedNi += $audits[$id].Probability * $audits[$id].Rows[$p].CommonNI
    }
    $modelPeriods[($p+1)] = [pscustomobject]@{
        WeightedRevenue=$weightedRevenue
        WeightedNi=$weightedNi
        O2Revenue=$audits.O2.Rows[$p].Revenue
        O2Ni=$audits.O2.Rows[$p].CommonNI
    }
}

# Gap split.  Consensus GAAP earnings include income from investments and cash,
# while the DCF removes it because the related assets are valued separately.
# The basis estimate annualizes H1 2026 primary-source amounts: interest income
# 475 + dividends 107 + investment FV gain 11 + equity gains 2 + equity-method
# profit 30 = RMB625m before tax for six months.
[decimal]$h1InvestmentIncome = (CDec '475') + (CDec '107') + (CDec '11') + (CDec '2') + (CDec '30')
$gaps = @{}
foreach ($p in 1..2) {
    [decimal]$consensusRevenue = if ($p -eq 1) { $consensusP1Revenue } else { $consensusP2Revenue }
    [decimal]$consensusNi = if ($p -eq 1) { $consensusP1Ni } else { $consensusP2Ni }
    [decimal]$outcomeRevenue = $modelPeriods[$p].O2Revenue
    [decimal]$outcomeNi = $modelPeriods[$p].O2Ni
    [decimal]$outcomeNetMargin = $outcomeNi / $outcomeRevenue
    [decimal]$basis = ((CDec '2') * $h1InvestmentIncome) * ((CDec '1') - $audits.O2.Rows[$p-1].TaxRate) * (CDec '0.973')
    [decimal]$scale = ($consensusRevenue - $outcomeRevenue) * $outcomeNetMargin
    [decimal]$gap = $consensusNi - $outcomeNi
    [decimal]$margin = $gap - $basis - $scale
    $gaps[$p] = [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; OutcomeNetMargin=$outcomeNetMargin }
}

function Compare-ValueAtRate($audit, [decimal]$rate) {
    [decimal]$factor = CDec '1'
    [decimal]$explicitPv = CDec '0'
    foreach ($row in $audit.Rows) {
        $factor *= ((CDec '1') + $rate)
        $explicitPv += $row.OwnerCash / $factor
    }
    [decimal]$fixedCommonInterest = $audit.Value.FixedCommonInterest
    [decimal]$scalableCash = $audit.Terminal.OwnerCash + $fixedCommonInterest
    [decimal]$terminalValue = ($scalableCash / ($rate - $audit.Terminal.Growth)) - ($fixedCommonInterest / $rate)
    [decimal]$equity = $explicitPv + ($terminalValue / $factor) + $excessAssets
    return ($equity / $adsMillions) / $fxRmbPerUsd
}

function Compare-TerminalRonicAtRate($audit) {
    [decimal]$factor = CDec '1'
    [decimal]$explicitPv = CDec '0'
    foreach ($row in $audit.Rows) {
        $factor *= ((CDec '1') + $r)
        $explicitPv += $row.OwnerCash / $factor
    }
    [decimal]$commonNi = $audit.Terminal.OwnerCash + (((CDec '1') - $L) * $audit.Terminal.NetInvestment)
    [decimal]$newInvestment = $audit.Terminal.NOPAT * ($audit.Terminal.Growth / $r)
    [decimal]$newOwnerCash = $commonNi - (((CDec '1') - $L) * $newInvestment)
    [decimal]$fixedCommonInterest = $audit.Value.FixedCommonInterest
    [decimal]$terminalValue = (($newOwnerCash + $fixedCommonInterest) / ($r - $audit.Terminal.Growth)) - ($fixedCommonInterest / $r)
    [decimal]$equity = $explicitPv + ($terminalValue / $factor) + $excessAssets
    return ($equity / $adsMillions) / $fxRmbPerUsd
}

function Compare-ExtendHorizon($audit) {
    [decimal]$factor = CDec '1'
    [decimal]$pv = CDec '0'
    foreach ($row in $audit.Rows) {
        $factor *= ((CDec '1') + $r)
        $pv += $row.OwnerCash / $factor
    }
    [decimal]$fixedCommonInterest = $audit.Value.FixedCommonInterest
    [decimal]$scalableCash = $audit.Terminal.OwnerCash + $fixedCommonInterest
    foreach ($year in 11..15) {
        $factor *= ((CDec '1') + $r)
        $pv += ($scalableCash - $fixedCommonInterest) / $factor
        $scalableCash *= ((CDec '1') + $audit.Terminal.Growth)
    }
    # scalableCash is now P16 cash; the fixed interest burden remains level.
    [decimal]$terminalValue = ($scalableCash / ($r - $audit.Terminal.Growth)) - ($fixedCommonInterest / $r)
    [decimal]$equity = $pv + ($terminalValue / $factor) + $excessAssets
    return ($equity / $adsMillions) / $fxRmbPerUsd
}

[decimal]$morningstarWacc = CDec '0.094'
[decimal]$morningstarOrdinaryShares = CDec '3194'
[decimal]$morningstarAds = $morningstarOrdinaryShares / (CDec '2')
[decimal]$weightedAtMorningstarRate = CDec '0'
[decimal]$weightedAtMorningstarShares = CDec '0'
[decimal]$weightedAtCostRonic = CDec '0'
[decimal]$weightedAtYear15 = CDec '0'
$bridges = [ordered]@{}
foreach ($id in $audits.Keys) {
    [decimal]$base = $audits[$id].Value.CorrectedUsd
    [decimal]$atRate = Compare-ValueAtRate $audits[$id] $morningstarWacc
    [decimal]$atShares = $base * ($adsMillions / $morningstarAds)
    [decimal]$atCostRonic = Compare-TerminalRonicAtRate $audits[$id]
    [decimal]$atYear15 = Compare-ExtendHorizon $audits[$id]
    $bridges[$id] = [pscustomobject]@{ Base=$base; AtRate=$atRate; RateEffect=$atRate-$base; AtShares=$atShares; ShareEffect=$atShares-$base; AtCostRonic=$atCostRonic; RonicEffect=$atCostRonic-$base; AtYear15=$atYear15; HorizonEffect=$atYear15-$base }
    $weightedAtMorningstarRate += $audits[$id].Probability * $atRate
    $weightedAtMorningstarShares += $audits[$id].Probability * $atShares
    $weightedAtCostRonic += $audits[$id].Probability * $atCostRonic
    $weightedAtYear15 += $audits[$id].Probability * $atYear15
}

"Known decimal test: (144 + 36) / 9 = $known"
"Consensus Q4 2028 revenue estimate from FY2027 seasonality: $c28q4Revenue; Q3 residual: $c28q3Revenue"
"Consensus Q4 2028 NI estimate from FY2027 seasonality: $c28q4Ni; FY2028 less Q4: $c28q3Ni"
"Period | Series | Revenue | Net income | EPS on run ADS count"
foreach ($p in 1..2) {
    [decimal]$cRevenue = if ($p -eq 1) { $consensusP1Revenue } else { $consensusP2Revenue }
    [decimal]$cNi = if ($p -eq 1) { $consensusP1Ni } else { $consensusP2Ni }
    "$p | Consensus | $cRevenue | $cNi | $($cNi/$adsMillions)"
    "$p | Weighted model | $($modelPeriods[$p].WeightedRevenue) | $($modelPeriods[$p].WeightedNi) | $($modelPeriods[$p].WeightedNi/$adsMillions)"
    "$p | O2 Premium defense | $($modelPeriods[$p].O2Revenue) | $($modelPeriods[$p].O2Ni) | $($modelPeriods[$p].O2Ni/$adsMillions)"
}
"Period | Gap | Basis | Scale | Margin | O2 net margin"
foreach ($p in 1..2) { "$p | $($gaps[$p].Gap) | $($gaps[$p].Basis) | $($gaps[$p].Scale) | $($gaps[$p].Margin) | $($gaps[$p].OutcomeNetMargin)" }
"Outcome | Refute value | At 9.4% | Rate effect | At 1,597m ADS | Share effect"
foreach ($id in $bridges.Keys) { "$id | $($bridges[$id].Base) | $($bridges[$id].AtRate) | $($bridges[$id].RateEffect) | $($bridges[$id].AtShares) | $($bridges[$id].ShareEffect)" }
"Weighted | $weightedCorrected | $weightedAtMorningstarRate | $($weightedAtMorningstarRate-$weightedCorrected) | $weightedAtMorningstarShares | $($weightedAtMorningstarShares-$weightedCorrected)"
"Outcome | Terminal RONIC set to r | RONIC effect | Horizon extended to P15 | Horizon effect"
foreach ($id in $bridges.Keys) { "$id | $($bridges[$id].AtCostRonic) | $($bridges[$id].RonicEffect) | $($bridges[$id].AtYear15) | $($bridges[$id].HorizonEffect)" }
"Weighted | $weightedAtCostRonic | $($weightedAtCostRonic-$weightedCorrected) | $weightedAtYear15 | $($weightedAtYear15-$weightedCorrected)"
