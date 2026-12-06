$ErrorActionPreference = "Stop"

function DecArray([string]$Values) {
    $items = @()
    foreach ($value in ($Values -split ',')) { $items += [decimal]$value.Trim() }
    return ,$items
}
function N3([decimal]$Value) { '{0:N3}' -f $Value }
function N6([decimal]$Value) { '{0:N6}' -f $Value }
function Price([decimal]$Value) { '$' + ('{0:N2}' -f $Value) }

# Rebuild only O1, the sole outcome whose value changed in Refute. Compare applied no changes.
$rate = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]458.871690 + [decimal]92.664912 + [decimal]29 + [decimal]24 + [decimal]4
$exerciseProceeds = [decimal]24 * [decimal]1.84 + [decimal]4 * [decimal]1.5495
$excessAssets = [decimal]3854
$debt = [decimal]42151
$openingActive = [decimal]1.75
$openingNOWC = [decimal]-20000
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

# Baseline recheck from the filed inputs already recorded.
$ttmRevenue = [decimal]5131 + [decimal]4653 - [decimal]2194
$ttmNI = [decimal]-1196 + [decimal]-1366 - ([decimal]-634)
$ttmDA = [decimal]2454 + [decimal]2540 - [decimal]1003
$ttmCapex = [decimal]10309 + [decimal]14117 - [decimal]3860
$fy25WC = -(-[decimal]2749 - [decimal]784 + [decimal]253 + [decimal]4174)
$h126WC = -([decimal]607 - [decimal]611 + [decimal]304 + [decimal]1365)
$h125WC = -(-[decimal]1505 - [decimal]70 - [decimal]289 + [decimal]743)
$ttmWC = $fy25WC + $h126WC - $h125WC
$ttmOther = ([decimal]108 + [decimal]90 + [decimal]14) + ([decimal]550 + [decimal]138 + [decimal]87) - ([decimal]32 + [decimal]73 + [decimal]46 - [decimal]6)
$ttmOwner = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $ttmOther

$active = DecArray '3,4.5,6.2,8,9,9.8,10.5,11.1,11.6,12'
$yield = DecArray '9000,8800,8600,8400,8200,8000,7900,7800,7750,7700'
$ebitMargin = DecArray '0.12,0.18,0.22,0.25,0.27,0.28,0.28,0.27,0.252,0.25'
$daMargin = DecArray '0.42,0.35,0.30,0.25,0.22,0.20,0.18,0.17,0.16,0.15'
$capex = DecArray '30000,32000,30000,28000,25000,23000,21000,20000,19000,19001'
$nowc = DecArray '-21000,-22000,-21000,-19000,-16000,-12000,-8000,-6000,-5000,-4543'
$otherRate = DecArray '0.02,0.015,0.01,0.008,0.007,0.006,0.005,0.005,0.005,0.005'
$debtRate = DecArray '0.078,0.072,0.066,0.062,0.058,0.055,0.055,0.055,0.055,0.055'
$taxRate = DecArray '0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21,0.21'
$lossTaxRevenueRate = DecArray '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'

$rows = @()
$priorActive = $openingActive
$priorNOWC = $openingNOWC
for ($i = 0; $i -lt 10; $i++) {
    $revenue = (($priorActive + $active[$i]) / [decimal]2) * $yield[$i]
    $ebit = $revenue * $ebitMargin[$i]
    $da = $revenue * $daMargin[$i]
    $interest = $debt * $debtRate[$i]
    $pretax = $ebit - $interest
    if ($pretax -gt [decimal]0) { $tax = $pretax * $taxRate[$i] } else { $tax = $revenue * $lossTaxRevenueRate[$i] }
    $ni = $pretax - $tax
    $wc = $nowc[$i] - $priorNOWC
    $other = $revenue * $otherRate[$i]
    $ownerCash = $ni + $da - $capex[$i] - $wc - $other
    $rows += [pscustomobject]@{P=$i+1; End=$dates[$i]; Revenue=$revenue; EBIT=$ebit; DA=$da; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni; Capex=$capex[$i]; WC=$wc; Other=$other; OCF=$ownerCash}
    $priorActive = $active[$i]
    $priorNOWC = $nowc[$i]
}

$last = $rows[9]
$terminalGrowth = [decimal]0.03
$terminalRevenue = $last.Revenue * ([decimal]1 + $terminalGrowth)
$terminalEBIT = $terminalRevenue * $ebitMargin[9]
$terminalDA = $terminalRevenue * $daMargin[9]
$terminalInterest = $debt * $debtRate[9]
$terminalPretax = $terminalEBIT - $terminalInterest
$terminalTax = $terminalPretax * $taxRate[9]
$terminalNI = $terminalPretax - $terminalTax
$terminalNOPAT = $terminalEBIT * ([decimal]1 - $taxRate[9])
$terminalNOWC = $nowc[9] / $last.Revenue * $terminalRevenue
$terminalWC = $terminalNOWC - $nowc[9]
$terminalCapexOld = $last.Capex / $last.Revenue * $terminalRevenue
$terminalOther = $terminalRevenue * $otherRate[9]
$terminalReinvestmentOld = $terminalCapexOld - $terminalDA + $terminalWC + $terminalOther
$terminalCashOld = $terminalNI - $terminalReinvestmentOld
$terminalReinvestmentCorrected = $terminalNOPAT * $terminalGrowth / $rate
$terminalCashCorrected = $terminalNI - $terminalReinvestmentCorrected
$terminalCapexCorrected = $terminalDA - $terminalWC - $terminalOther + $terminalReinvestmentCorrected

function Value([decimal]$TerminalCash, [decimal]$Extra) {
    $factor = [decimal]1
    $pvFlows = [decimal]0
    foreach ($row in $rows) {
        $factor = $factor * ([decimal]1 + $rate)
        $pvFlows += $row.OCF / $factor
    }
    $tv = $TerminalCash / ($rate - $terminalGrowth)
    $pvTV = $tv / $factor
    $equity = $pvFlows + $pvTV + $excessAssets + $Extra
    return [pscustomobject]@{Factor=$factor; PVFlows=$pvFlows; TV=$tv; PVTV=$pvTV; Equity=$equity; PerShare=$equity/$shares}
}

$old = Value $terminalCashOld ([decimal]0)
$terminalOnly = Value $terminalCashCorrected ([decimal]0)
$final = Value $terminalCashCorrected $exerciseProceeds

$prob = @{O1=[decimal]0.30;O2=[decimal]0.27;O3=[decimal]0.24;O4=[decimal]0.12;O5=[decimal]0.07}
$value = @{O1=$final.PerShare;O2=[decimal]0;O3=[decimal]0;O4=[decimal]0;O5=[decimal]0}
$probabilitySum = [decimal]0
$weighted = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) { $probabilitySum += $prob[$id]; $weighted += $prob[$id] * $value[$id] }

# Compare-stage unapplied sensitivities expressed on the final Run basis.
$zeroExcessO1 = ($final.Equity - $excessAssets) / $shares
$zeroExcessWeightedEffect = ($zeroExcessO1 - $final.PerShare) * $prob.O1
$oppenheimerO5 = ([decimal]83000 - [decimal]42000 - [decimal]37000) / $shares
$oppenheimerWeightedEffect = $oppenheimerO5 * $prob.O5
$capexProxy = [decimal]13470.888
$capexProxyO1Effect = -$capexProxy / ([decimal]1 + $rate) / $shares
$capexProxyWeightedEffect = $capexProxyO1Effect * $prob.O1
$nolRemaining = [decimal]4300
$nolTaxPV = [decimal]0
$nolFactor = [decimal]1
foreach ($row in $rows) {
    $nolFactor *= ([decimal]1 + $rate)
    if ($row.Pretax -gt [decimal]0 -and $nolRemaining -gt [decimal]0) {
        $offset = $row.Pretax
        if ($offset -gt $nolRemaining) { $offset = $nolRemaining }
        $effectiveTaxRate = $row.Tax / $row.Pretax
        $nolTaxPV += ($offset * $effectiveTaxRate) / $nolFactor
        $nolRemaining -= $offset
    }
}
$nolO1Effect = $nolTaxPV / $shares
$nolWeightedEffect = $nolO1Effect * $prob.O1

Write-Output "Arithmetic test: 2 + 3 = $([decimal]2+[decimal]3)"
Write-Output "TTM baseline: revenue=$(N3 $ttmRevenue); NI=$(N3 $ttmNI); D&A=$(N3 $ttmDA); capex=$(N3 $ttmCapex); WC=$(N3 $ttmWC); other=$(N3 $ttmOther); owner cash=$(N3 $ttmOwner)."
Write-Output "Rate=$rate; shares=$(N6 $shares); exercise proceeds=$(N3 $exerciseProceeds)."
Write-Output ""
Write-Output "|P|End|Revenue|EBIT|D&A|Interest|Tax|NI common|Capex|WC investment|Other reinvestment|Owner cash|"
Write-Output "|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
foreach ($row in $rows) { Write-Output "|$($row.P)|$($row.End)|$(N3 $row.Revenue)|$(N3 $row.EBIT)|$(N3 $row.DA)|$(N3 $row.Interest)|$(N3 $row.Tax)|$(N3 $row.NI)|$(N3 $row.Capex)|$(N3 $row.WC)|$(N3 $row.Other)|$(N3 $row.OCF)|" }
Write-Output ""
Write-Output "Terminal revenue=$(N3 $terminalRevenue); EBIT=$(N3 $terminalEBIT); NOPAT=$(N3 $terminalNOPAT); NI=$(N3 $terminalNI); D&A=$(N3 $terminalDA); WC investment=$(N3 $terminalWC); other=$(N3 $terminalOther)."
Write-Output "Old reinvestment=$(N3 $terminalReinvestmentOld); old OCF=$(N3 $terminalCashOld); old NOPAT reinvestment rate=$(N6 ($terminalReinvestmentOld/$terminalNOPAT)); old g/reinvestment=$(N6 ($terminalGrowth/($terminalReinvestmentOld/$terminalNOPAT)))."
Write-Output "Corrected reinvestment=$(N3 $terminalReinvestmentCorrected); corrected capex=$(N3 $terminalCapexCorrected); corrected OCF=$(N3 $terminalCashCorrected); corrected NOPAT reinvestment rate=$(N6 ($terminalReinvestmentCorrected/$terminalNOPAT)); corrected g/reinvestment=$(N6 ($terminalGrowth/($terminalReinvestmentCorrected/$terminalNOPAT)))."
Write-Output "Discount factor P10=$(N6 $final.Factor); PV P1-P10=$(N3 $final.PVFlows)."
Write-Output "Old: TV=$(N3 $old.TV); PVTV=$(N3 $old.PVTV); equity=$(N3 $old.Equity); per share=$(Price $old.PerShare)."
Write-Output "Terminal correction: TV=$(N3 $terminalOnly.TV); PVTV=$(N3 $terminalOnly.PVTV); equity=$(N3 $terminalOnly.Equity); per share=$(Price $terminalOnly.PerShare); effect=$(Price ($terminalOnly.PerShare-$old.PerShare))."
Write-Output "Exercise correction: equity=$(N3 $final.Equity); per share=$(Price $final.PerShare); effect=$(Price ($final.PerShare-$terminalOnly.PerShare))."
Write-Output "Probability sum=$(N6 $probabilitySum); weighted exact=$(N6 $weighted); weighted rounded=$(Price $weighted)."
Write-Output "Sensitivities: zero excess assets O1 effect=$(Price ($zeroExcessO1-$final.PerShare)), weighted=$(Price $zeroExcessWeightedEffect); full federal NOL O1=$(Price $nolO1Effect), weighted=$(Price $nolWeightedEffect), tax PV=$(N3 $nolTaxPV); Oppenheimer O5=$(Price $oppenheimerO5), weighted=$(Price $oppenheimerWeightedEffect); one-time P1 capex-proxy O1=$(Price $capexProxyO1Effect), weighted=$(Price $capexProxyWeightedEffect)."
