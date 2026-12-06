param([string]$Mode = "Summary")

$ErrorActionPreference = "Stop"

# Load the independently re-derived, Refute-corrected schedules. Suppress their report;
# the variables and functions remain available in this script scope.
. .\refute_calc.ps1 Summary | Out-Null

function F3([decimal]$Value) { '{0:N3}' -f $Value }
function F4([decimal]$Value) { '{0:N4}' -f $Value }
function Money([decimal]$Value) { '$' + ('{0:N2}' -f $Value) }

function RatePV($Rows, [decimal]$TerminalCash, [decimal]$Growth, [decimal]$DiscountRate, [decimal]$Extra) {
    $factor = [decimal]1
    $flowPV = [decimal]0
    foreach ($row in $Rows) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $flowPV = $flowPV + $row.OCF / $factor
    }
    $terminalValue = $TerminalCash / ($DiscountRate - $Growth)
    $equity = $flowPV + $terminalValue / $factor + $excessAssets + $Extra
    return [pscustomobject]@{ FlowPV=$flowPV; TerminalValue=$terminalValue; Equity=$equity }
}

# Filing-derived gross PP&E balance-increase proxy. These are not substituted for cash capex
# because doing so without a PP&E-liability roll would double-count later settlements.
$fy25GrossAdditions = [decimal]33941 - [decimal]12880
$h126GrossAdditions = [decimal]52622 - [decimal]33941
$h125GrossAdditions = [decimal]18585.117 - [decimal]12880.005
$ttmGrossAdditions = $fy25GrossAdditions + $h126GrossAdditions - $h125GrossAdditions
$ttmGrossLessCash = $ttmGrossAdditions - $ttmCapex
$grossBasisOwnerCash = $ttmOwner - $ttmGrossLessCash

# O5 pre-event rows, derived from the same stated Model drivers.
$o5Rows = @(
    [pscustomobject]@{P=1; Revenue=[decimal]17222.5; NI=[decimal]-4779.3575},
    [pscustomobject]@{P=2; Revenue=[decimal]7995; NI=[decimal]-7576.545},
    [pscustomobject]@{P=3; Revenue=[decimal]0; NI=[decimal]0}
)

# Calendarize the model's 12-month periods to consensus fiscal years. FY2027 uses
# 302/365 of P1 and 63/365 of P2; leap-year FY2028 uses 303/366 of P2 and
# 63/366 of P3. This is a time-weighting diagnostic, not a change to the model.
$fy27P1Weight = [decimal]302 / [decimal]365
$fy27P2Weight = [decimal]63 / [decimal]365
$fy28P2Weight = [decimal]303 / [decimal]366
$fy28P3Weight = [decimal]63 / [decimal]366

$calendar = @{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    if ($id -eq 'O5') { $rows = $o5Rows } else { $rows = $R[$id].Rows }
    $calendar[$id] = [pscustomobject]@{
        FY27Revenue = $rows[0].Revenue * $fy27P1Weight + $rows[1].Revenue * $fy27P2Weight
        FY27NI = $rows[0].NI * $fy27P1Weight + $rows[1].NI * $fy27P2Weight
        FY28Revenue = $rows[1].Revenue * $fy28P2Weight + $rows[2].Revenue * $fy28P3Weight
        FY28NI = $rows[1].NI * $fy28P2Weight + $rows[2].NI * $fy28P3Weight
    }
}

$probabilities = @{O1=[decimal]0.30; O2=[decimal]0.27; O3=[decimal]0.24; O4=[decimal]0.12; O5=[decimal]0.07}
$weightedFY27Revenue = [decimal]0
$weightedFY27NI = [decimal]0
$weightedFY28Revenue = [decimal]0
$weightedFY28NI = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $weightedFY27Revenue += $probabilities[$id] * $calendar[$id].FY27Revenue
    $weightedFY27NI += $probabilities[$id] * $calendar[$id].FY27NI
    $weightedFY28Revenue += $probabilities[$id] * $calendar[$id].FY28Revenue
    $weightedFY28NI += $probabilities[$id] * $calendar[$id].FY28NI
}
$weightedFY27EPS = $weightedFY27NI / $shares
$weightedFY28EPS = $weightedFY28NI / $shares

$weightedP1Revenue = [decimal]0
$weightedP1NI = [decimal]0
$weightedP2Revenue = [decimal]0
$weightedP2NI = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    if ($id -eq 'O5') { $rows = $o5Rows } else { $rows = $R[$id].Rows }
    $weightedP1Revenue += $probabilities[$id] * $rows[0].Revenue
    $weightedP1NI += $probabilities[$id] * $rows[0].NI
    $weightedP2Revenue += $probabilities[$id] * $rows[1].Revenue
    $weightedP2NI += $probabilities[$id] * $rows[1].NI
}

# MarketScreener/S&P Global Market Intelligence consensus, October 29, 2026.
$consensusFY27Revenue = [decimal]26468
$consensusFY27NI = [decimal]-2791
$consensusFY27PublishedEPS = [decimal]-4.678
$consensusFY28Revenue = [decimal]43549
$consensusFY28NI = [decimal]-1094
$consensusFY28PublishedEPS = [decimal]-1.98
$consensusFY27RebasedEPS = $consensusFY27NI / $shares
$consensusFY28RebasedEPS = $consensusFY28NI / $shares

# Bridge 1: only JT Capital's 12.1% discount convention; retain every Run cash flow,
# growth assumption, terminal reinvestment and the common-equity floor.
$jtRate = [decimal]0.121
$jtRateO1 = RatePV $R.O1.Rows $R.O1.CorrectedTerminal $O.O1.G $jtRate $exerciseProceeds
$jtRateO1PS = if ($jtRateO1.Equity -gt [decimal]0) { $jtRateO1.Equity / $shares } else { [decimal]0 }
$jtRateWeighted = $jtRateO1PS * [decimal]0.30

# Sonde's disclosed 9.0% WACC, changed alone in the Run schedules.
$sondeRate = [decimal]0.09
$sondeRateO1 = RatePV $R.O1.Rows $R.O1.CorrectedTerminal $O.O1.G $sondeRate $exerciseProceeds
$sondeRateO1PS = if ($sondeRateO1.Equity -gt [decimal]0) { $sondeRateO1.Equity / $shares } else { [decimal]0 }
$sondeRateWeighted = $sondeRateO1PS * [decimal]0.30

# Bridge 2: only JT Capital's 2% terminal-growth convention. Retain the Run hurdle,
# explicit cash flows and no-moat rule, so terminal reinvestment funds growth at r.
$jtGrowth = [decimal]0.02
$last = $R.O1.Rows[9]
$jtTerminalRevenue = $last.Revenue * ([decimal]1 + $jtGrowth)
$jtTerminalEBIT = $jtTerminalRevenue * $O.O1.EM[9]
$jtTerminalDA = $jtTerminalRevenue * $O.O1.DM[9]
$jtTerminalInterest = $debt * $O.O1.DR[9]
$jtTerminalPretax = $jtTerminalEBIT - $jtTerminalInterest
$jtTerminalTax = $jtTerminalPretax * $O.O1.TR[9]
$jtTerminalNI = $jtTerminalPretax - $jtTerminalTax
$jtTerminalNOPAT = $jtTerminalEBIT * ([decimal]1 - $O.O1.TR[9])
$jtTerminalReinvestment = $jtTerminalNOPAT * $jtGrowth / $rate
$jtGrowthTerminalCash = $jtTerminalNI - $jtTerminalReinvestment
$jtGrowthO1 = RatePV $R.O1.Rows $jtGrowthTerminalCash $jtGrowth $rate $exerciseProceeds
$jtGrowthO1PS = if ($jtGrowthO1.Equity -gt [decimal]0) { $jtGrowthO1.Equity / $shares } else { [decimal]0 }
$jtGrowthWeighted = $jtGrowthO1PS * [decimal]0.30

# Bridge 3: only JT Capital's terminal maintenance-capex-equals-D&A convention.
# Retain the Run's 3% growth and 9.18% hurdle. This intentionally exposes the
# convention's unfunded-growth effect and is not a model correction.
$terminalNOWC = $last.NOWC / $last.Revenue * $R.O1.TerminalRevenue
$terminalWC = $terminalNOWC - $last.NOWC
$terminalOther = $R.O1.TerminalRevenue * $O.O1.OR[9]
$maintenanceTerminalCash = $R.O1.TerminalNI - $terminalWC - $terminalOther
$maintenanceO1 = RatePV $R.O1.Rows $maintenanceTerminalCash $O.O1.G $rate $exerciseProceeds
$maintenanceO1PS = if ($maintenanceO1.Equity -gt [decimal]0) { $maintenanceO1.Equity / $shares } else { [decimal]0 }
$maintenanceWeighted = $maintenanceO1PS * [decimal]0.30

# Kerrisdale's disclosed $7.297bn equity value, rebased only from its 548m shares
# to this Run's 608.536602m shares.
$kerrisdaleEquity = [decimal]7297
$kerrisdaleOriginalPS = $kerrisdaleEquity / [decimal]548
$kerrisdaleRebasedPS = $kerrisdaleEquity / $shares

# Change only the Run denominator toward the outside reports' disclosed counts.
$runEquityO1 = $R.O1.Corrected.Equity
$sondeShares = [decimal]546
$sondeShareWeighted = ($runEquityO1 / $sondeShares) * [decimal]0.30
$kerrisdaleShares = [decimal]548
$kerrisdaleShareWeighted = ($runEquityO1 / $kerrisdaleShares) * [decimal]0.30

# Oppenheimer liquidation diagnostic reported by StreetInsider: $83bn assets less
# $42bn debt and $37bn other liabilities. The source values are analyst estimates.
$oppenheimerResidual = [decimal]83000 - [decimal]42000 - [decimal]37000
$oppenheimerRecoveryPS = $oppenheimerResidual / $shares
$oppenheimerWeightedEffect = $oppenheimerRecoveryPS * [decimal]0.07

Write-Output "Arithmetic test: 2 + 3 = $([decimal]2 + [decimal]3)"
Write-Output "TTM gross PP&E balance-increase proxy = 21,061 + 18,681 - 5,705.112 = $(F3 $ttmGrossAdditions); cash capex=$(F3 $ttmCapex); difference=$(F3 $ttmGrossLessCash); gross-basis owner cash=$(F3 $grossBasisOwnerCash)."
Write-Output "Calendar weights: FY27=$(F4 $fy27P1Weight)/$(F4 $fy27P2Weight); FY28=$(F4 $fy28P2Weight)/$(F4 $fy28P3Weight)."
Write-Output "Raw weighted model periods: P1 revenue=$(F3 $weightedP1Revenue), NI=$(F3 $weightedP1NI), EPS=$(Money ($weightedP1NI/$shares)); P2 revenue=$(F3 $weightedP2Revenue), NI=$(F3 $weightedP2NI), EPS=$(Money ($weightedP2NI/$shares))."
Write-Output ""
Write-Output "|Basis|FY2027 revenue|FY2027 NI|FY2027 EPS|FY2028 revenue|FY2028 NI|FY2028 EPS|"
Write-Output "|---|---:|---:|---:|---:|---:|---:|"
Write-Output "|Calendarized probability-weighted model|$(F3 $weightedFY27Revenue)|$(F3 $weightedFY27NI)|$(Money $weightedFY27EPS)|$(F3 $weightedFY28Revenue)|$(F3 $weightedFY28NI)|$(Money $weightedFY28EPS)|"
Write-Output "|Consensus reported|$(F3 $consensusFY27Revenue)|$(F3 $consensusFY27NI)|$(Money $consensusFY27PublishedEPS)|$(F3 $consensusFY28Revenue)|$(F3 $consensusFY28NI)|$(Money $consensusFY28PublishedEPS)|"
Write-Output "|Consensus NI / Run shares|$(F3 $consensusFY27Revenue)|$(F3 $consensusFY27NI)|$(Money $consensusFY27RebasedEPS)|$(F3 $consensusFY28Revenue)|$(F3 $consensusFY28NI)|$(Money $consensusFY28RebasedEPS)|"
Write-Output "FY27 model minus consensus: revenue=$(F3 ($weightedFY27Revenue-$consensusFY27Revenue)) ($(F4 (($weightedFY27Revenue/$consensusFY27Revenue)-[decimal]1))), NI=$(F3 ($weightedFY27NI-$consensusFY27NI)); FY28 revenue=$(F3 ($weightedFY28Revenue-$consensusFY28Revenue)) ($(F4 (($weightedFY28Revenue/$consensusFY28Revenue)-[decimal]1))), NI=$(F3 ($weightedFY28NI-$consensusFY28NI))."
Write-Output ""
Write-Output "Calendarized outcome detail:"
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $c = $calendar[$id]
    Write-Output "$id FY27 rev=$(F3 $c.FY27Revenue), NI=$(F3 $c.FY27NI), EPS=$(Money ($c.FY27NI/$shares)); FY28 rev=$(F3 $c.FY28Revenue), NI=$(F3 $c.FY28NI), EPS=$(Money ($c.FY28NI/$shares))."
}
Write-Output ""
Write-Output "Current corrected weighted value=$(Money ([decimal]22.05))."
Write-Output "JT rate-only bridge: O1=$(Money $jtRateO1PS), weighted=$(Money $jtRateWeighted), weighted effect=$(Money ($jtRateWeighted-[decimal]22.05))."
Write-Output "Sonde rate-only bridge: O1=$(Money $sondeRateO1PS), weighted=$(Money $sondeRateWeighted), weighted effect=$(Money ($sondeRateWeighted-[decimal]22.05))."
Write-Output "JT growth-only bridge: O1=$(Money $jtGrowthO1PS), weighted=$(Money $jtGrowthWeighted), weighted effect=$(Money ($jtGrowthWeighted-[decimal]22.05))."
Write-Output "JT maintenance-capex-only bridge: O1=$(Money $maintenanceO1PS), weighted=$(Money $maintenanceWeighted), weighted effect=$(Money ($maintenanceWeighted-[decimal]22.05))."
Write-Output "Kerrisdale share-only rebase: $(Money $kerrisdaleOriginalPS) to $(Money $kerrisdaleRebasedPS), effect=$(Money ($kerrisdaleRebasedPS-$kerrisdaleOriginalPS))."
Write-Output "Run-to-Sonde share-only bridge: weighted=$(Money $sondeShareWeighted), effect=$(Money ($sondeShareWeighted-[decimal]22.05))."
Write-Output "Run-to-Kerrisdale share-only bridge: weighted=$(Money $kerrisdaleShareWeighted), effect=$(Money ($kerrisdaleShareWeighted-[decimal]22.05))."
Write-Output "Oppenheimer liquidation diagnostic: residual=$(F3 $oppenheimerResidual), O5 recovery=$(Money $oppenheimerRecoveryPS), weighted effect=$(Money $oppenheimerWeightedEffect)."
