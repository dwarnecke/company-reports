$ErrorActionPreference = 'Stop'

# MELI Compare-stage calculations. Amounts are USD millions except per-share
# values. Dot-source the corrected Refute model so every comparison starts from
# the post-Refute schedules rather than the superseded Model-stage values.
[decimal]$compareSelfTest = [decimal]11 / [decimal]8
if ($compareSelfTest -ne [decimal]1.375) { throw 'Decimal arithmetic self-test failed.' }
$null = . "$PSScriptRoot\04-refute-audit.ps1"

# Current public consensus inputs. StockAnalysis/S&P Global (updated November 9)
# supplies FY2026-27 revenue and adjusted EPS; the public page withholds FY2028.
# The FY2028 revenue is therefore the latest exact public QDD figure (November 5,
# but its report is stale through Q2), while FY2028 EPS is Nasdaq consensus read
# November 5 (four estimates). Revenue is USD millions. Net income below is
# derived by rebasing EPS to this run's constant diluted share count.
$consensusFY = [ordered]@{
    '2026' = [pscustomobject]@{ Revenue = [decimal]41670; EPS = [decimal]37.37 }
    '2027' = [pscustomobject]@{ Revenue = [decimal]53950; EPS = [decimal]54.44 }
    '2028' = [pscustomobject]@{ Revenue = [decimal]67076; EPS = [decimal]77.68 }
}

[decimal]$p1FirstDays = [decimal]53
[decimal]$p1SecondDays = [decimal]312
[decimal]$p2FirstDays = [decimal]53
[decimal]$p2SecondDays = [decimal]313
if (($p1FirstDays + $p1SecondDays) -ne [decimal]365) { throw 'P1 day count failed.' }
if (($p2FirstDays + $p2SecondDays) -ne [decimal]366) { throw 'P2 leap-year day count failed.' }

function Rebase-FiscalPair(
    [int]$firstYear, [int]$secondYear,
    [decimal]$firstDays, [decimal]$secondDays
) {
    [decimal]$daysInPeriod = $firstDays + $secondDays
    [decimal]$revenue = (
        $consensusFY["$firstYear"].Revenue * $firstDays +
        $consensusFY["$secondYear"].Revenue * $secondDays
    ) / $daysInPeriod
    [decimal]$eps = (
        $consensusFY["$firstYear"].EPS * $firstDays +
        $consensusFY["$secondYear"].EPS * $secondDays
    ) / $daysInPeriod
    [decimal]$netIncome = $eps * $sharesMillions
    return [pscustomobject]@{ Revenue = $revenue; NetIncome = $netIncome; EPS = $eps }
}

$consensus = [ordered]@{
    P1 = (Rebase-FiscalPair -firstYear 2026 -secondYear 2027 -firstDays $p1FirstDays -secondDays $p1SecondDays)
    P2 = (Rebase-FiscalPair -firstYear 2027 -secondYear 2028 -firstDays $p2FirstDays -secondDays $p2SecondDays)
}

$modelPeriods = [ordered]@{}
for ($period = 1; $period -le 2; $period++) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    foreach ($outcome in $outcomes) {
        $row = $audit[$outcome.Id].Final.Rows[$period - 1]
        $weightedRevenue += $outcome.Probability * $row.Revenue
        $weightedNI += $outcome.Probability * $row.NetIncome
    }
    $o4row = $audit.O4.Final.Rows[$period - 1]
    $modelPeriods["P$period"] = [pscustomobject]@{
        WeightedRevenue = $weightedRevenue
        WeightedNI = $weightedNI
        WeightedEPS = $weightedNI / $sharesMillions
        O4Revenue = $o4row.Revenue
        O4NI = $o4row.NetIncome
        O4EPS = $o4row.NetIncome / $sharesMillions
    }
}

# Gap split against the highest-probability O4 path. The basis item is a
# screening estimate for recurring income on assets added separately to equity:
# valuation-date excess assets x the cited Treasury yield x (1 - O4 tax rate).
# It is not an assertion about the aggregator's undisclosed normalization rules.
$gapRows = [ordered]@{}
for ($period = 1; $period -le 2; $period++) {
    $key = "P$period"
    $outside = $consensus[$key]
    $model = $modelPeriods[$key]
    [decimal]$gap = $outside.NetIncome - $model.O4NI
    [decimal]$o4NetMargin = $model.O4NI / $model.O4Revenue
    [decimal]$basisScreen = $audit.O4.Final.Opening.ExcessAssets * $treasury10Y *
        ([decimal]1 - $outcomes[3].TaxRate[$period - 1])
    [decimal]$scale = ($outside.Revenue - $model.O4Revenue) * $o4NetMargin
    [decimal]$marginResidual = $gap - $basisScreen - $scale
    if (($basisScreen + $scale + $marginResidual) -ne $gap) {
        throw "Gap split failed for $key."
    }
    $gapRows[$key] = [pscustomobject]@{
        Gap = $gap; BasisScreen = $basisScreen; Scale = $scale
        MarginResidual = $marginResidual; O4NetMargin = $o4NetMargin
    }
}

function Rate-Bridge([decimal]$outsideRate) {
    $effects = [ordered]@{}
    [decimal]$weightedValue = 0
    [decimal]$weightedBase = 0
    foreach ($outcome in $outcomes) {
        $outsideModel = Audit-Scenario $outcome 'Corrected' 'Corrected' $outsideRate
        [decimal]$base = $audit[$outcome.Id].Final.PerShare
        [decimal]$effect = $outsideModel.PerShare - $base
        $effects[$outcome.Id] = [pscustomobject]@{
            Value = $outsideModel.PerShare; Effect = $effect
        }
        $weightedValue += $outcome.Probability * $outsideModel.PerShare
        $weightedBase += $outcome.Probability * $base
    }
    return [pscustomobject]@{
        Rate = $outsideRate; Effects = $effects
        WeightedValue = $weightedValue; WeightedEffect = $weightedValue - $weightedBase
    }
}

$rateBridges = [ordered]@{
    TGM = Rate-Bridge ([decimal]0.106)
    Morningstar = Rate-Bridge ([decimal]0.119)
    Academic = Rate-Bridge ([decimal]0.1361)
}

# TGM uses a common 2.5% perpetuity growth assumption. Change only terminal g,
# leaving this run's outcome cash flows, discount rate and all other conventions
# unchanged. O1 has no terminal value and therefore no g effect.
$tgmGrowthEffects = [ordered]@{}
[decimal]$tgmGrowthWeightedValue = 0
[decimal]$baseWeightedValue = 0
foreach ($outcome in $outcomes) {
    [decimal]$savedGrowth = $outcome.TerminalGrowth
    if ($outcome.EventPeriod -eq 0) { $outcome.TerminalGrowth = [decimal]0.025 }
    $growthModel = Audit-Scenario $outcome 'Corrected' 'Corrected' $equityHurdle
    $outcome.TerminalGrowth = $savedGrowth
    [decimal]$base = $audit[$outcome.Id].Final.PerShare
    $tgmGrowthEffects[$outcome.Id] = [pscustomobject]@{
        Value = $growthModel.PerShare; Effect = $growthModel.PerShare - $base
    }
    $tgmGrowthWeightedValue += $outcome.Probability * $growthModel.PerShare
    $baseWeightedValue += $outcome.Probability * $base
}
[decimal]$tgmGrowthWeightedEffect = $tgmGrowthWeightedValue - $baseWeightedValue

[decimal]$zeroBorrowWeightedValue = 0
$zeroBorrowEffects = [ordered]@{}
foreach ($outcome in $outcomes) {
    [decimal]$zeroValue = $audit[$outcome.Id].ZeroBorrow.PerShare
    [decimal]$base = $audit[$outcome.Id].Final.PerShare
    $zeroBorrowEffects[$outcome.Id] = $zeroValue - $base
    $zeroBorrowWeightedValue += $outcome.Probability * $zeroValue
}
[decimal]$zeroBorrowWeightedEffect = $zeroBorrowWeightedValue - $baseWeightedValue

Write-Output 'COMPARE CONSTANTS'
Write-Output ("Self-test 11/8={0}; shares={1:N6}m; P1 days={2}; P2 days={3}; corrected weighted value={4:N6}" -f $compareSelfTest,$sharesMillions,($p1FirstDays+$p1SecondDays),($p2FirstDays+$p2SecondDays),$baseWeightedValue)

Write-Output "`nCONSENSUS FISCAL INPUTS"
Write-Output 'Fiscal year|Revenue|Normalized/basic EPS|Derived NI on run shares'
foreach ($year in 2026,2027,2028) {
    [decimal]$derivedNI = ($consensusFY["$year"].EPS) * $sharesMillions
    Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}" -f $year,($consensusFY["$year"].Revenue),($consensusFY["$year"].EPS),$derivedNI)
}

Write-Output "`nCONSENSUS AND MODEL REBASED PERIODS"
Write-Output 'Period|Series|Revenue|Net income|EPS'
for ($period = 1; $period -le 2; $period++) {
    $key = "P$period"
    $c = $consensus[$key]
    $m = $modelPeriods[$key]
    Write-Output ("{0}|Outside consensus (mixed EPS basis)|{1:N3}|{2:N3}|{3:N3}" -f $key,$c.Revenue,$c.NetIncome,$c.EPS)
    Write-Output ("{0}|Probability-weighted model GAAP|{1:N3}|{2:N3}|{3:N3}" -f $key,$m.WeightedRevenue,$m.WeightedNI,$m.WeightedEPS)
    Write-Output ("{0}|O4 Adaptive platform GAAP|{1:N3}|{2:N3}|{3:N3}" -f $key,$m.O4Revenue,$m.O4NI,$m.O4EPS)
}

Write-Output "`nGAPS VERSUS O4"
Write-Output 'Period|NI gap|Basis screen|Scale|Margin residual|O4 net margin'
for ($period = 1; $period -le 2; $period++) {
    $key = "P$period"
    $g = $gapRows[$key]
    Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:P6}" -f $key,$g.Gap,$g.BasisScreen,$g.Scale,$g.MarginResidual,$g.O4NetMargin)
}

Write-Output "`nRATE BRIDGES"
Write-Output 'Method|Rate|O1 effect|O2 effect|O3 effect|O4 effect|O5 effect|Weighted value|Weighted effect'
foreach ($entry in $rateBridges.GetEnumerator()) {
    $b = $entry.Value
    Write-Output ("{0}|{1:P4}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}" -f $entry.Key,$b.Rate,$b.Effects.O1.Effect,$b.Effects.O2.Effect,$b.Effects.O3.Effect,$b.Effects.O4.Effect,$b.Effects.O5.Effect,$b.WeightedValue,$b.WeightedEffect)
}

Write-Output "`nTGM TERMINAL-GROWTH BRIDGE"
Write-Output ("Common g=2.5%|O1={0:N6}|O2={1:N6}|O3={2:N6}|O4={3:N6}|O5={4:N6}|weighted value={5:N6}|weighted effect={6:N6}" -f $tgmGrowthEffects.O1.Effect,$tgmGrowthEffects.O2.Effect,$tgmGrowthEffects.O3.Effect,$tgmGrowthEffects.O4.Effect,$tgmGrowthEffects.O5.Effect,$tgmGrowthWeightedValue,$tgmGrowthWeightedEffect)

Write-Output "`nZERO-NET-BORROWING BRIDGE"
Write-Output ("O1={0:N6}|O2={1:N6}|O3={2:N6}|O4={3:N6}|O5={4:N6}|weighted value={5:N6}|weighted effect={6:N6}" -f $zeroBorrowEffects.O1,$zeroBorrowEffects.O2,$zeroBorrowEffects.O3,$zeroBorrowEffects.O4,$zeroBorrowEffects.O5,$zeroBorrowWeightedValue,$zeroBorrowWeightedEffect)

Write-Output "`nOUTSIDE DRIVER COMPARISON"
Write-Output ("Morningstar 2035 op margin=16.6%; O4 P9={0:P3}; O5 P9={1:P3}" -f $outcomes[3].OperatingMargin[8],$outcomes[4].OperatingMargin[8])
Write-Output ("Morningstar 2035 commerce take rate=26.1%; O4 P9={0:P3}; O5 P9={1:P3}" -f $outcomes[3].CommerceMonetization[8],$outcomes[4].CommerceMonetization[8])
