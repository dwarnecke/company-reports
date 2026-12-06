# MSCI compare-stage consensus alignment and outside-method diagnostics.
# USD millions except per-share values. This script reuses the independently audited
# outcome schedules in 04-refute-audit.ps1 and changes no model input.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Rebuild the corrected schedules and expose $scenarios, $audit, $shares and $r.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

# Outside consensus inputs (QDD Research, retrieved 2026-11-15): normalized/basic EPS.
$consensus = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue = D '3526'; EPS = D '19.68' }
    FY2027 = [pscustomobject]@{ Revenue = D '3842'; EPS = D '22.39' }
    FY2028 = [pscustomobject]@{ Revenue = D '4172'; EPS = D '25.75' }
}

# Calendar-day weights for the model's exact Nov. 15-to-Nov. 15 periods.
$p1Days = D '365'; $p1FY2026Days = D '46'; $p1FY2027Days = D '319'
$p2Days = D '366'; $p2FY2027Days = D '46'; $p2FY2028Days = D '320'

# Current-period basis diagnostic from MSCI's Q3 2026 reconciliation.
$q3AcquiredAmortization = D '21.0'
$q3OtherAcquisitionCosts = D '1.0'
$q3AdjustmentTaxEffect = D '4.0'
$q3AdjustmentTaxRate = $q3AdjustmentTaxEffect / ($q3AcquiredAmortization + $q3OtherAcquisitionCosts)
$annualAfterTaxAcquiredAmortization = $q3AcquiredAmortization * ((D '1') - $q3AdjustmentTaxRate) * (D '4')

# Outside DCF convention disclosed by Fundamentalytics.
$outsideDiscountRate = D '0.085'
$outsideExplicitYears = 10

# Morningstar FY2027 consensus displayed by Market Matters; used only to expose its
# implied share convention, not to modify the model.
$morningstarFY2027Profit = D '1576.95'
$morningstarFY2027EPS = D '22.12'
$morningstarImpliedShares = $morningstarFY2027Profit / $morningstarFY2027EPS

# Required known-value decimal test.
$decimalTest = (D '7') / (D '2')
if ($decimalTest -ne (D '3.5')) { throw 'Decimal arithmetic test failed.' }

function Get-WeightedModelPeriod([int]$periodIndex) {
    $revenue = D '0'; $netIncome = D '0'
    foreach ($s in $scenarios) {
        $row = $audit[$s.ID].Corrected.Schedule[$periodIndex]
        $revenue += [decimal]$s.Probability * [decimal]$row.Revenue
        $netIncome += [decimal]$s.Probability * [decimal]$row.NetIncome
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares }
}

function Get-ConsensusPeriod([int]$period) {
    if ($period -eq 1) {
        $revenue = ($consensus.FY2026.Revenue*$p1FY2026Days + $consensus.FY2027.Revenue*$p1FY2027Days) / $p1Days
        $eps = ($consensus.FY2026.EPS*$p1FY2026Days + $consensus.FY2027.EPS*$p1FY2027Days) / $p1Days
    } elseif ($period -eq 2) {
        $revenue = ($consensus.FY2027.Revenue*$p2FY2027Days + $consensus.FY2028.Revenue*$p2FY2028Days) / $p2Days
        $eps = ($consensus.FY2027.EPS*$p2FY2027Days + $consensus.FY2028.EPS*$p2FY2028Days) / $p2Days
    } else { throw 'Only periods 1 and 2 are supported.' }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$eps*$shares; EPS=$eps }
}

function Get-ValueAtRate($scenario, $case, [decimal]$rate) {
    $factor = D '1'; $pvCash = D '0'
    $limit = if ($scenario.ID -eq 'O5') { 3 } else { 10 }
    for ($i=0; $i -lt $limit; $i++) {
        $factor *= ((D '1')+$rate)
        $pvCash += [decimal]$case.Schedule[$i].OwnerCash/$factor
    }
    $pvTV = D '0'
    if ($scenario.ID -ne 'O5') {
        $tv = [decimal]$case.Terminal.OwnerCash / ($rate-[decimal]$scenario.G)
        $pvTV = $tv/$factor
    }
    ($pvCash+$pvTV+$excessAssets)/$shares
}

$modelP1 = Get-WeightedModelPeriod 0
$modelP2 = Get-WeightedModelPeriod 1
$consP1 = Get-ConsensusPeriod 1
$consP2 = Get-ConsensusPeriod 2
$o2P1 = $audit.O2.Corrected.Schedule[0]
$o2P2 = $audit.O2.Corrected.Schedule[1]

function Get-Gap($cons, $model) {
    $gap = [decimal]$cons.NetIncome - [decimal]$model.NetIncome
    $scale = ([decimal]$cons.Revenue-[decimal]$model.Revenue) * ([decimal]$model.NetIncome/[decimal]$model.Revenue)
    $basis = $annualAfterTaxAcquiredAmortization
    $margin = $gap-$basis-$scale
    [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin }
}
$gapP1 = Get-Gap $consP1 $o2P1
$gapP2 = Get-Gap $consP2 $o2P2

$weightedCorrected = D '0'; $weightedOutsideRate = D '0'
$rateBridge = @()
foreach ($s in $scenarios) {
    $base = [decimal]$audit[$s.ID].Corrected.Value.PerShare
    $outside = Get-ValueAtRate $s $audit[$s.ID].Corrected $outsideDiscountRate
    $weightedCorrected += [decimal]$s.Probability*$base
    $weightedOutsideRate += [decimal]$s.Probability*$outside
    $rateBridge += [pscustomobject]@{ ID=$s.ID; Base=$base; OutsideRate=$outside; Effect=$outside-$base }
}

"DECIMAL TEST|7/2=$(F $decimalTest 1)"
"CONSENSUS INPUT|FY2026 Revenue=$(F $consensus.FY2026.Revenue 0) EPS=$(F $consensus.FY2026.EPS 2)|FY2027 Revenue=$(F $consensus.FY2027.Revenue 0) EPS=$(F $consensus.FY2027.EPS 2)|FY2028 Revenue=$(F $consensus.FY2028.Revenue 0) EPS=$(F $consensus.FY2028.EPS 2)"
"WEIGHTS|P1 FY2026=$(F ($p1FY2026Days/$p1Days) 9) FY2027=$(F ($p1FY2027Days/$p1Days) 9)|P2 FY2027=$(F ($p2FY2027Days/$p2Days) 9) FY2028=$(F ($p2FY2028Days/$p2Days) 9)"

"`nCONSENSUS AND MODEL"
"Period|Series|Revenue|NetIncome|EPS"
"P1|Consensus normalized|$(F $consP1.Revenue 3)|$(F $consP1.NetIncome 3)|$(F $consP1.EPS 3)"
"P1|Probability-weighted model GAAP|$(F $modelP1.Revenue 3)|$(F $modelP1.NetIncome 3)|$(F $modelP1.EPS 3)"
"P1|O2 Index Compounding GAAP|$(F $o2P1.Revenue 3)|$(F $o2P1.NetIncome 3)|$(F ($o2P1.NetIncome/$shares) 3)"
"P2|Consensus normalized|$(F $consP2.Revenue 3)|$(F $consP2.NetIncome 3)|$(F $consP2.EPS 3)"
"P2|Probability-weighted model GAAP|$(F $modelP2.Revenue 3)|$(F $modelP2.NetIncome 3)|$(F $modelP2.EPS 3)"
"P2|O2 Index Compounding GAAP|$(F $o2P2.Revenue 3)|$(F $o2P2.NetIncome 3)|$(F ($o2P2.NetIncome/$shares) 3)"

"`nNET INCOME GAPS: consensus normalized less O2 GAAP"
"Period|Gap|BasisAfterTaxAcquiredAmortization|Scale|MarginResidual|Check"
"P1|$(F $gapP1.Gap 3)|$(F $gapP1.Basis 3)|$(F $gapP1.Scale 3)|$(F $gapP1.Margin 3)|$(F $gapP1.Check 3)"
"P2|$(F $gapP2.Gap 3)|$(F $gapP2.Basis 3)|$(F $gapP2.Scale 3)|$(F $gapP2.Margin 3)|$(F $gapP2.Check 3)"
"Basis input|Q3 amortization=$(F $q3AcquiredAmortization 1)|Other acquisition costs=$(F $q3OtherAcquisitionCosts 1)|Tax effect=$(F $q3AdjustmentTaxEffect 1)|Annual after-tax amortization=$(F $annualAfterTaxAcquiredAmortization 3)"

"`nOUTSIDE RATE BRIDGE"
"ID|ModelRateValue|8.50PercentValue|Effect"
foreach($x in $rateBridge){ "$($x.ID)|$(F $x.Base 6)|$(F $x.OutsideRate 6)|$(F $x.Effect 6)" }
"Weighted|$(F $weightedCorrected 6)|$(F $weightedOutsideRate 6)|$(F ($weightedOutsideRate-$weightedCorrected) 6)"
"Explicit horizon|Model=10 years|Outside=10 years|Effect=0.000000"

"`nOUTSIDE SHARE CONVENTION CHECK"
"Morningstar FY2027 consensus profit=$(F $morningstarFY2027Profit 2)|EPS=$(F $morningstarFY2027EPS 2)|Implied shares=$(F $morningstarImpliedShares 6)|Model shares=$(F $shares 1)"
"If applied mechanically to weighted equity|Per-share effect=$(F (($weightedCorrected*$shares/$morningstarImpliedShares)-$weightedCorrected) 6)"
