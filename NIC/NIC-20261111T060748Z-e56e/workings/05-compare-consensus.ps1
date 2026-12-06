# Stage 05 Compare: consensus re-basing, gap decomposition, and method bridges.
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt, Refute-corrected outcome schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function F2([decimal]$x) { $x.ToString('0.00') }
function F3([decimal]$x) { $x.ToString('0.000') }
function P2([decimal]$x) { ($x * [decimal]100).ToString('0.00') + '%' }

# Outside inputs available as of the valuation date.
# QDD Research, report dated 2026-11-03: normalized annual EPS consensus.
$qddEPS2026 = [decimal]'12.15'
$qddEPS2027 = [decimal]'13.66'
$qddEPS2028 = [decimal]'14.49'

# Business Quant, snapshot dated 2026-10-27: total-revenue quarterly consensus.
$bqQ42026Revenue = [decimal]'168.42'
$bqQ12027Revenue = [decimal]'186.09'
$bqQ22027Revenue = [decimal]'189.79'
$bqQ32027Revenue = [decimal]'173.60'
$bqQ42027Revenue = [decimal]'191.02'
$bqQ12028Revenue = [decimal]'171.91'
$bqQ22028Revenue = [decimal]'200.95'
$bqQ32028Revenue = [decimal]'179.81'
# No Q4 2028 estimate was published in the accessible snapshot.

# Period date weights. Period 1 has 365 days; period 2 spans leap day and has 366.
$p1DaysFY2026 = [decimal]50
$p1DaysFY2027 = [decimal]315
$p2DaysFY2027 = [decimal]50
$p2DaysFY2028 = [decimal]316
$days2026 = [decimal]365
$days2027 = [decimal]365
$days2028 = [decimal]366
$daysQ4 = [decimal]92
$p1DaysQ42026 = [decimal]50
$p1DaysQ42027 = [decimal]42
$p2DaysQ42027 = [decimal]50
$p2DaysQ42028 = [decimal]42

# Filed basis differences between outside normalized EPS and the model.
$q3LoanAccretion = [decimal]'7.876'
$annualizedLoanAccretion = $q3LoanAccretion * [decimal]4
$annualizedExcessAssetIncome = [decimal]'7.372'
$comparisonTaxRate = [decimal]'0.215'

# Outside basic-share figure for the share-count discrepancy test.
$outsideBasicShares = [decimal]'20.8'

# KBW pro-forma combined DDM conventions disclosed in the merger proxy.
$kbwLowRate = [decimal]'0.10'
$kbwHighRate = [decimal]'0.14'
$kbwLowPE = [decimal]'11'
$kbwHighPE = [decimal]'15'
$kbwHorizon = 5
$kbwOutsideLow = [decimal]'116.34'
$kbwOutsideHigh = [decimal]'168.14'

# UWM December 2020 student-report conventions (stale predecessor-company diagnostic).
$uwmRate = [decimal]'0.09'
$uwmPE = [decimal]'14.5'
$uwmHorizon = 7
$uwmOutsideValue = [decimal]'65.74'

function Discount-Factor([decimal]$rate, [int]$period) {
    $f = [decimal]1
    1..$period | ForEach-Object { $f = $f * ([decimal]1 + $rate) }
    return $f
}

function Revalue-At-Rate($result, [decimal]$rate) {
    $pv = [decimal]0
    for ($i = 0; $i -lt $result.Rows.Count; $i++) {
        $pv += $result.Rows[$i].OwnerCash / (Discount-Factor $rate ($i + 1))
    }
    $g = [decimal]$result.Outcome.TerminalGrowth
    $tv = [decimal]$result.TerminalOwnerCash / ($rate - $g)
    $pv += $tv / (Discount-Factor $rate 10)
    return ($pv + $ExcessAssets) / $Shares
}

function Revalue-At-Horizon($result, [int]$horizon) {
    $pv = [decimal]0
    for ($i = 0; $i -lt $horizon; $i++) {
        $pv += $result.Rows[$i].OwnerCash / (Discount-Factor $R ($i + 1))
    }
    $g = [decimal]$result.Outcome.TerminalGrowth
    $nextOwnerCash = [decimal]$result.Rows[$horizon].OwnerCash
    $tv = $nextOwnerCash / ($R - $g)
    $pv += $tv / (Discount-Factor $R $horizon)
    return ($pv + $ExcessAssets) / $Shares
}

function Revalue-With-TerminalPE($result, [decimal]$multiple) {
    $pv = [decimal]0
    for ($i = 0; $i -lt $result.Rows.Count; $i++) {
        $pv += $result.Rows[$i].OwnerCash / (Discount-Factor $R ($i + 1))
    }
    # As in KBW, terminal value is a multiple of next-period earnings.
    $tv = [decimal]$result.TerminalNetIncome * $multiple
    $pv += $tv / (Discount-Factor $R 10)
    return ($pv + $ExcessAssets) / $Shares
}

function Weighted-Value([scriptblock]$selector) {
    $total = [decimal]0
    foreach ($result in $corrected) {
        $value = & $selector $result
        $total += $value * [decimal]$result.Outcome.Probability
    }
    # O5 has 2% probability and zero value.
    return $total
}

# Outside consensus re-based to the model's valuation-date periods and share count.
$consensusP1EPS = $qddEPS2026 * $p1DaysFY2026 / $days2026 +
    $qddEPS2027 * $p1DaysFY2027 / $days2027
$consensusP2EPS = $qddEPS2027 * $p2DaysFY2027 / $days2027 +
    $qddEPS2028 * $p2DaysFY2028 / $days2028
$consensusP1NetIncome = $consensusP1EPS * $Shares
$consensusP2NetIncome = $consensusP2EPS * $Shares

$consensusP1Revenue = $bqQ42026Revenue * $p1DaysQ42026 / $daysQ4 +
    $bqQ12027Revenue + $bqQ22027Revenue + $bqQ32027Revenue +
    $bqQ42027Revenue * $p1DaysQ42027 / $daysQ4
$consensusP2KnownRevenue = $bqQ42027Revenue * $p2DaysQ42027 / $daysQ4 +
    $bqQ12028Revenue + $bqQ22028Revenue + $bqQ32028Revenue

# Probability-weighted model and highest-probability outcome O2.
$model = @()
foreach ($periodIndex in 0,1) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($result in $corrected) {
        $prob = [decimal]$result.Outcome.Probability
        $weightedRevenue += [decimal]$result.Rows[$periodIndex].Revenue * $prob
        $weightedNI += [decimal]$result.Rows[$periodIndex].NetIncome * $prob
    }
    $o2Result = $corrected | Where-Object { $_.Outcome.Id -eq 'O2' }
    $model += [pscustomobject]@{
        Period=$periodIndex + 1
        WeightedRevenue=$weightedRevenue
        WeightedNI=$weightedNI
        WeightedEPS=$weightedNI / $Shares
        O2Revenue=[decimal]$o2Result.Rows[$periodIndex].Revenue
        O2NI=[decimal]$o2Result.Rows[$periodIndex].NetIncome
        O2EPS=[decimal]$o2Result.Rows[$periodIndex].NetIncome / $Shares
    }
}

# Period-1 gap split: consensus less O2. Consensus includes loan accretion and
# income on excess assets, while the policy model excludes both.
$p1Gap = $consensusP1NetIncome - $model[0].O2NI
$p1BasisRevenue = $annualizedLoanAccretion + $annualizedExcessAssetIncome
$p1BasisNI = $p1BasisRevenue * ([decimal]1 - $comparisonTaxRate)
$p1O2Margin = $model[0].O2NI / $model[0].O2Revenue
$p1ComparableRevenueGap = $consensusP1Revenue - $model[0].O2Revenue - $p1BasisRevenue
$p1Scale = $p1ComparableRevenueGap * $p1O2Margin
$p1Margin = $p1Gap - $p1BasisNI - $p1Scale
$p2Gap = $consensusP2NetIncome - $model[1].O2NI

# Share-count diagnostic.
$shareEffects = @()
foreach ($result in $corrected) {
    $outsidePerShare = $result.UnflooredEquity / $outsideBasicShares
    $shareEffects += [pscustomobject]@{
        Id=$result.Outcome.Id
        Current=$result.PerShare
        OutsideBasic=$outsidePerShare
        Effect=$outsidePerShare - $result.PerShare
    }
}
$shareWeightedEffect = [decimal]0
foreach ($row in $shareEffects) {
    $prob = [decimal](($Outcomes | Where-Object { $_.Id -eq $row.Id }).Probability)
    $shareWeightedEffect += $row.Effect * $prob
}

# Outside-method bridges, all from the corrected weighted value and changing
# one convention at a time. O5 remains zero.
$baseWeighted = [decimal]0
foreach ($result in $corrected) {
    $baseWeighted += [decimal]$result.PerShare * [decimal]$result.Outcome.Probability
}
$kbwRateLowValue = Weighted-Value { param($x) Revalue-At-Rate $x $kbwLowRate }
$kbwRateHighValue = Weighted-Value { param($x) Revalue-At-Rate $x $kbwHighRate }
$kbwHorizonValue = Weighted-Value { param($x) Revalue-At-Horizon $x $kbwHorizon }
$kbwPELowValue = Weighted-Value { param($x) Revalue-With-TerminalPE $x $kbwLowPE }
$kbwPEHighValue = Weighted-Value { param($x) Revalue-With-TerminalPE $x $kbwHighPE }
$uwmRateValue = Weighted-Value { param($x) Revalue-At-Rate $x $uwmRate }
$uwmHorizonValue = Weighted-Value { param($x) Revalue-At-Horizon $x $uwmHorizon }
$uwmPEValue = Weighted-Value { param($x) Revalue-With-TerminalPE $x $uwmPE }

'DECIMAL TEST'
"1 / 8 = $([decimal]1 / [decimal]8)"
''
'CONSENSUS REBASE'
"P1 EPS: $(F3 $consensusP1EPS); NI: $(F3 $consensusP1NetIncome); Revenue: $(F3 $consensusP1Revenue)"
"P2 EPS: $(F3 $consensusP2EPS); NI: $(F3 $consensusP2NetIncome); Revenue known portion: $(F3 $consensusP2KnownRevenue) + 42/92 of unavailable Q4 2028"
''
'MODEL COMPARISON'
'Period|Weighted revenue|Weighted NI|Weighted EPS|O2 revenue|O2 NI|O2 EPS'
foreach ($row in $model) {
    '{0}|{1}|{2}|{3}|{4}|{5}|{6}' -f $row.Period,(F3 $row.WeightedRevenue),(F3 $row.WeightedNI),(F3 $row.WeightedEPS),(F3 $row.O2Revenue),(F3 $row.O2NI),(F3 $row.O2EPS)
}
''
'GAP DECOMPOSITION'
"P1 gap: $(F3 $p1Gap) = basis $(F3 $p1BasisNI) + scale $(F3 $p1Scale) + margin $(F3 $p1Margin)"
"P1 basis revenue: $(F3 $p1BasisRevenue); comparable revenue gap: $(F3 $p1ComparableRevenueGap); O2 margin: $(P2 $p1O2Margin)"
"P2 gap: $(F3 $p2Gap); components not computable without comparable P2 revenue and an accretion schedule"
''
'SHARE COUNT DIAGNOSTIC'
'ID|Current value|20.8m basic-share value|Effect'
foreach ($row in $shareEffects) { '{0}|{1}|{2}|{3}' -f $row.Id,(F2 $row.Current),(F2 $row.OutsideBasic),(F2 $row.Effect) }
"Weighted effect: $(F2 $shareWeightedEffect)"
''
'OUTSIDE METHOD BRIDGES'
"Base weighted value: $(F3 $baseWeighted)"
"KBW rate only, 10%: value $(F3 $kbwRateLowValue); effect $(F3 ($kbwRateLowValue-$baseWeighted))"
"KBW rate only, 14%: value $(F3 $kbwRateHighValue); effect $(F3 ($kbwRateHighValue-$baseWeighted))"
"KBW horizon only, 5 years: value $(F3 $kbwHorizonValue); effect $(F3 ($kbwHorizonValue-$baseWeighted))"
"KBW terminal P/E only, 11x: value $(F3 $kbwPELowValue); effect $(F3 ($kbwPELowValue-$baseWeighted))"
"KBW terminal P/E only, 15x: value $(F3 $kbwPEHighValue); effect $(F3 ($kbwPEHighValue-$baseWeighted))"
"UWM rate only, 9%: value $(F3 $uwmRateValue); effect $(F3 ($uwmRateValue-$baseWeighted))"
"UWM horizon only, 7 years: value $(F3 $uwmHorizonValue); effect $(F3 ($uwmHorizonValue-$baseWeighted))"
"UWM terminal P/E only, 14.5x: value $(F3 $uwmPEValue); effect $(F3 ($uwmPEValue-$baseWeighted))"
"KBW stated outside range less base: $(F3 ($kbwOutsideLow-$baseWeighted)) to $(F3 ($kbwOutsideHigh-$baseWeighted))"
"UWM stated outside value less base: $(F3 ($uwmOutsideValue-$baseWeighted))"
