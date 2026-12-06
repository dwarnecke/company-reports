$ErrorActionPreference = 'Stop'

# MOH compare-stage calculations. Units are USD millions except per-share data.
# The model is dot-sourced so this stage changes no forecast input silently.
$modelOutput = . .\03-model-dcf.ps1

# Required decimal smoke test.
$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }

function CDec([string]$value) { return [decimal]$value }

$comparisonDate = [datetime]'2026-11-15'
$period1End = $comparisonDate.AddYears(1)
$period2End = $comparisonDate.AddYears(2)

# MarketScreener annual GAAP consensus snapshot retrieved 2026-11-15.
# Its 2025 historical net income is $472m, the same GAAP amount in Molina's 10-K.
$consensus = [ordered]@{
    Y2026 = [pscustomobject]@{ Revenue=(CDec '44638'); NetIncome=(CDec '161') }
    Y2027 = [pscustomobject]@{ Revenue=(CDec '47540'); NetIncome=(CDec '509') }
    Y2028 = [pscustomobject]@{ Revenue=(CDec '50737'); NetIncome=(CDec '678') }
}

# Rebase calendar-year consensus to the run's exact dates. Period 2 spans a
# leap day, so it contains 46 days of 2027 and 320 days of 2028.
$p1Days2026 = [decimal](([datetime]'2027-01-01' - [datetime]'2026-11-16').Days)
$p1Days2027 = [decimal](([datetime]'2027-11-16' - [datetime]'2027-01-01').Days)
$p2Days2027 = [decimal](([datetime]'2028-01-01' - [datetime]'2027-11-16').Days)
$p2Days2028 = [decimal](([datetime]'2028-11-16' - [datetime]'2028-01-01').Days)
$p1TotalDays = $p1Days2026 + $p1Days2027
$p2TotalDays = $p2Days2027 + $p2Days2028

function Rebase-Consensus($first, $second, [decimal]$firstDays, [decimal]$secondDays) {
    $total = $firstDays + $secondDays
    $revenue = ($first.Revenue*$firstDays + $second.Revenue*$secondDays) / $total
    $netIncome = ($first.NetIncome*$firstDays + $second.NetIncome*$secondDays) / $total
    return [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares }
}

$consP1 = Rebase-Consensus $consensus.Y2026 $consensus.Y2027 $p1Days2026 $p1Days2027
$consP2 = Rebase-Consensus $consensus.Y2027 $consensus.Y2028 $p2Days2027 $p2Days2028

# Corrected model period-one and period-two data. O5 period two is only the
# pre-event operating interval through the assumed June 2028 capital break.
$modelSeries = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $modelSeries[$id] = [pscustomobject]@{
        Probability=$scenarios[$id].Probability
        P1Revenue=$results[$id].Model.Rows[0].Revenue
        P1NetIncome=$results[$id].Model.Rows[0].NetIncome
        P2Revenue=$results[$id].Model.Rows[1].Revenue
        P2NetIncome=$results[$id].Model.Rows[1].NetIncome
    }
}
$modelSeries.O5 = [pscustomobject]@{
    Probability=(CDec '0.02')
    P1Revenue=$capitalBreak.P1.Revenue
    P1NetIncome=$capitalBreak.P1.NetIncome
    P2Revenue=$capitalBreak.P2.Revenue
    P2NetIncome=$capitalBreak.P2.NetIncome
}

[decimal]$weightedP1Revenue = CDec '0'
[decimal]$weightedP1NetIncome = CDec '0'
[decimal]$weightedP2Revenue = CDec '0'
[decimal]$weightedP2NetIncome = CDec '0'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $item = $modelSeries[$id]
    $weightedP1Revenue += $item.Probability*$item.P1Revenue
    $weightedP1NetIncome += $item.Probability*$item.P1NetIncome
    $weightedP2Revenue += $item.Probability*$item.P2Revenue
    $weightedP2NetIncome += $item.Probability*$item.P2NetIncome
}

$weightedP1 = [pscustomobject]@{Revenue=$weightedP1Revenue;NetIncome=$weightedP1NetIncome;EPS=$weightedP1NetIncome/$shares}
$weightedP2 = [pscustomobject]@{Revenue=$weightedP2Revenue;NetIncome=$weightedP2NetIncome;EPS=$weightedP2NetIncome/$shares}
$o1P1 = [pscustomobject]@{Revenue=$modelSeries.O1.P1Revenue;NetIncome=$modelSeries.O1.P1NetIncome;EPS=$modelSeries.O1.P1NetIncome/$shares}
$o1P2 = [pscustomobject]@{Revenue=$modelSeries.O1.P2Revenue;NetIncome=$modelSeries.O1.P2NetIncome;EPS=$modelSeries.O1.P2NetIncome/$shares}

# Gap convention: outside GAAP consensus minus O1. Both sides include GAAP
# investment income and use net income, so the supported basis adjustment is 0.
function Build-Gap($outside, $outcome) {
    $gap = $outside.NetIncome - $outcome.NetIncome
    $basis = CDec '0'
    $scale = ($outside.Revenue-$outcome.Revenue)*($outcome.NetIncome/$outcome.Revenue)
    $margin = $gap-$basis-$scale
    return [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;Check=$basis+$scale+$margin-$gap}
}
$gapP1 = Build-Gap $consP1 $o1P1
$gapP2 = Build-Gap $consP2 $o1P2

# November 9 management building-block calibration (adjusted EPS, not guidance).
$management2027AdjustedEps = CDec '9.50'
$managementMedicaidMcr = CDec '0.926'
$o1Period1MedicaidMcr = $results.O1.Model.Rows[0].MedMcr
$mcrImprovement = $managementMedicaidMcr-$o1Period1MedicaidMcr
$epsPerMcrPoint = CDec '5.00'
$mcrIndicativeEps = ($mcrImprovement/(CDec '0.01'))*$epsPerMcrPoint
$managementPlusO1Mcr = $management2027AdjustedEps+$mcrIndicativeEps
$o1VsManagementTarget = ($o1P1.EPS/$management2027AdjustedEps)-(CDec '1')

# Outside-method diagnostic: valueinvesting.io's dated 2026-07-23 Growth Exit
# 5Y model discloses a 6.25% WACC and 52.10m shares. Substituting WACC into an
# FCFE model is not methodologically valid; it is computed only as requested.
$outsideDiscount = CDec '0.0625'
[decimal]$weightedAtOutsideRate = CDec '0'
$rateBridge = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $outsideRateValue = Value-Model $results[$id].Model $outsideDiscount
    $rateBridge[$id] = $outsideRateValue.PerShare
    $weightedAtOutsideRate += $scenarios[$id].Probability*$outsideRateValue.PerShare
}
# O5 remains floored at zero under either rate.
$rateEffect = $weightedAtOutsideRate-$weighted

$outsideShares = CDec '52.10'
[decimal]$weightedAtOutsideShares = CDec '0'
$shareBridge = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $newValue = $results[$id].Value.UnflooredEquity/$outsideShares
    if ($newValue -lt (CDec '0')) { $newValue = CDec '0' }
    $shareBridge[$id] = $newValue
    $weightedAtOutsideShares += $scenarios[$id].Probability*$newValue
}
$shareEffect = $weightedAtOutsideShares-$weighted

# QDD's aggregator convention calls consolidated cash/current investments less
# all long-term debt 'net cash'. Replacing only this model's $208m excess-asset
# input with that $4,629m number is an intentionally rejected diagnostic.
$aggregatorNetCash = CDec '4629'
$netCashIncrement = $aggregatorNetCash-$excessAssets
$netCashEffectOperating = $netCashIncrement/$shares
$correctedO5Unfloored = CDec '-41.4586'
$o5WithAggregatorCash = $correctedO5Unfloored+$netCashEffectOperating
if ($o5WithAggregatorCash -lt (CDec '0')) { $o5WithAggregatorCash = CDec '0' }
$netCashWeightedEffect = (CDec '0.98')*$netCashEffectOperating + (CDec '0.02')*$o5WithAggregatorCash

Write-Output "Decimal smoke test (7 / 4): $smoke"
Write-Output ('Period-day checks: P1={0}+{1}={2}; P2={3}+{4}={5}' -f $p1Days2026,$p1Days2027,$p1TotalDays,$p2Days2027,$p2Days2028,$p2TotalDays)
Write-Output "`nConsensus and model comparison"
Write-Output 'Period  Series                         Revenue     Net income     EPS'
foreach ($row in @(
    [pscustomobject]@{Period='P1';Series='Outside GAAP consensus';X=$consP1},
    [pscustomobject]@{Period='P1';Series='Probability-weighted model';X=$weightedP1},
    [pscustomobject]@{Period='P1';Series='O1 Rate repair';X=$o1P1},
    [pscustomobject]@{Period='P2';Series='Outside GAAP consensus';X=$consP2},
    [pscustomobject]@{Period='P2';Series='Probability-weighted model';X=$weightedP2},
    [pscustomobject]@{Period='P2';Series='O1 Rate repair';X=$o1P2}
)) {
    Write-Output ('{0,-6} {1,-30} {2,10:N2} {3,14:N2} {4,8:N2}' -f $row.Period,$row.Series,[double]$row.X.Revenue,[double]$row.X.NetIncome,[double]$row.X.EPS)
}

Write-Output "`nO1 net-income gap decomposition (outside minus O1)"
Write-Output 'Period       Gap      Basis      Scale     Margin       Check'
Write-Output ('P1      {0,9:N2} {1,10:N2} {2,10:N2} {3,10:N2} {4,11:N8}' -f [double]$gapP1.Gap,[double]$gapP1.Basis,[double]$gapP1.Scale,[double]$gapP1.Margin,[double]$gapP1.Check)
Write-Output ('P2      {0,9:N2} {1,10:N2} {2,10:N2} {3,10:N2} {4,11:N8}' -f [double]$gapP2.Gap,[double]$gapP2.Basis,[double]$gapP2.Scale,[double]$gapP2.Margin,[double]$gapP2.Check)
Write-Output ('Management target diagnostic: $9.50 adjusted EPS; O1 Medicaid MCR improvement {0:N0} bp; indicative MCR benefit ${1:N2}; target plus benefit ${2:N2}; O1 period-1 GAAP EPS ${3:N2} ({4:P1} versus unadjusted target)' -f [double]($mcrImprovement*(CDec '10000')),[double]$mcrIndicativeEps,[double]$managementPlusO1Mcr,[double]$o1P1.EPS,[double]$o1VsManagementTarget)

Write-Output "`nOutside-method bridge diagnostics"
Write-Output ('Corrected weighted value at 9.56%: {0:N4}' -f [double]$weighted)
Write-Output ('Replace r with 6.25%: value {0:N4}; effect {1:N4}' -f [double]$weightedAtOutsideRate,[double]$rateEffect)
Write-Output ('Replace 52.50m shares with 52.10m: value {0:N4}; effect {1:N4}' -f [double]$weightedAtOutsideShares,[double]$shareEffect)
foreach ($id in @('O1','O2','O3','O4')) {
    Write-Output ('{0}: at 6.25% {1:N4} (effect {2:N4}); at 52.10m shares {3:N4} (effect {4:N4})' -f $id,[double]$rateBridge[$id],[double]($rateBridge[$id]-$results[$id].Value.PerShare),[double]$shareBridge[$id],[double]($shareBridge[$id]-$results[$id].Value.PerShare))
}
Write-Output ('Rejected net-cash substitution: O1-O4 effect {0:N4}; O5 effect {1:N4}; weighted effect {2:N4}' -f [double]$netCashEffectOperating,[double]$o5WithAggregatorCash,[double]$netCashWeightedEffect)

if ($p1TotalDays -ne (CDec '365')) { throw 'Period 1 day rebase failed.' }
if ($p2TotalDays -ne (CDec '366')) { throw 'Period 2 leap-year rebase failed.' }
if ($gapP1.Check -ne (CDec '0') -or $gapP2.Check -ne (CDec '0')) { throw 'Gap decomposition failed.' }
if ([decimal]::Round($weighted,2) -ne (CDec '98.06')) { throw 'Corrected weighted model value changed unexpectedly.' }
Write-Output 'All compare-stage assertions passed.'
