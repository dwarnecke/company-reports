$loaded = . "$PSScriptRoot\refute_calc.ps1"

# Required constrained-language decimal sanity check.
[decimal]$known = [decimal]1 / [decimal]4
Write-Output ("DECIMAL_TEST|1/4|{0}" -f $known)

function F2($v) { return ("{0:N2}" -f $v) }
function F4($v) { return ("{0:N4}" -f $v) }

function Review-Outcome($sp) {
    [decimal]$gmv = $baseGMV
    [decimal]$tpv = $baseTPV
    [decimal]$discountFactor = 1
    [decimal]$pvBefore = 0
    [decimal]$pvAfter = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $index = $period - 1
        $gmv = $gmv * (1 + $sp.GMVG[$index])
        $tpv = $tpv * (1 + $sp.TPVG[$index])
        [decimal]$revenue = $gmv * $sp.CMon[$index] + $tpv * $sp.FMon[$index]
        [decimal]$operatingIncome = $revenue * $sp.OpM[$index]
        [decimal]$pretaxIncome = $operatingIncome + $revenue * $sp.OtherM[$index]
        [decimal]$tax = 0
        if ($pretaxIncome -gt 0) { $tax = $pretaxIncome * $sp.TaxR[$index] }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$nopat = $operatingIncome * (1 - $sp.TaxR[$index])
        [decimal]$reinvestBefore = 0
        [decimal]$reinvestAfter = 0
        if ($period -eq 10) {
            $reinvestBefore = $netIncome * $rr
            $reinvestAfter = $nopat * $rr
        } else {
            [decimal]$da = $revenue * $sp.DAR[$index]
            [decimal]$capex = $revenue * $sp.CapexR[$index]
            [decimal]$workingCapital = $revenue * $sp.WCR[$index]
            [decimal]$credit = $revenue * $sp.CreditR[$index]
            $reinvestBefore = ($capex - $da) + $workingCapital + $credit
            $reinvestAfter = $reinvestBefore
        }
        [decimal]$ownerCashBefore = $netIncome - $reinvestBefore
        [decimal]$ownerCashAfter = $netIncome - $reinvestAfter
        $discountFactor = $discountFactor * (1 + $r)
        $pvBefore = $pvBefore + $ownerCashBefore / $discountFactor
        $pvAfter = $pvAfter + $ownerCashAfter / $discountFactor
        $rows += @{
            Period=$period; Revenue=$revenue; NetIncome=$netIncome; NOPAT=$nopat
            ReinvestBefore=$reinvestBefore; ReinvestAfter=$reinvestAfter
            OwnerCashBefore=$ownerCashBefore; OwnerCashAfter=$ownerCashAfter
        }
    }

    $p10 = $rows[9]
    [decimal]$terminalRevenue = $p10.Revenue * (1 + $g)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $sp.OpM[9]
    [decimal]$terminalPretax = $terminalOperatingIncome + $terminalRevenue * $sp.OtherM[9]
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $sp.TaxR[9] }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalNopat = $terminalOperatingIncome * (1 - $sp.TaxR[9])
    [decimal]$terminalReinvestBefore = $terminalNetIncome * $rr
    [decimal]$terminalReinvestAfter = $terminalNopat * $rr
    [decimal]$terminalOwnerCashBefore = $terminalNetIncome - $terminalReinvestBefore
    [decimal]$terminalOwnerCashAfter = $terminalNetIncome - $terminalReinvestAfter
    [decimal]$terminalValueBefore = $terminalOwnerCashBefore / ($r - $g)
    [decimal]$terminalValueAfter = $terminalOwnerCashAfter / ($r - $g)
    [decimal]$pvTerminalBefore = $terminalValueBefore / $discountFactor
    [decimal]$pvTerminalAfter = $terminalValueAfter / $discountFactor
    [decimal]$valueBefore = ($pvBefore + $pvTerminalBefore + $excessAssets) / $shares
    [decimal]$valueAfter = ($pvAfter + $pvTerminalAfter + $excessAssets) / $shares

    return @{
        ID=$sp.ID; Probability=$sp.Probability; P10=$p10
        TerminalRevenue=$terminalRevenue; TerminalNetIncome=$terminalNetIncome; TerminalNOPAT=$terminalNopat
        TerminalReinvestBefore=$terminalReinvestBefore; TerminalReinvestAfter=$terminalReinvestAfter
        TerminalOwnerCashBefore=$terminalOwnerCashBefore; TerminalOwnerCashAfter=$terminalOwnerCashAfter
        PVExplicitBefore=$pvBefore; PVExplicitAfter=$pvAfter
        PVTerminalBefore=$pvTerminalBefore; PVTerminalAfter=$pvTerminalAfter
        ValueBefore=$valueBefore; ValueAfter=$valueAfter
    }
}

$checks = @()
foreach ($sp in $specs) { $checks += Review-Outcome $sp }

# Independently rebuild Funding Failure's one-period receipt and equity floor.
[decimal]$ffReviewRevenue = 38000
[decimal]$ffReviewNetIncome = $ffReviewRevenue * ([decimal]0.01 - [decimal]0.03)
[decimal]$ffReviewReinvest = $ffReviewRevenue * (([decimal]0.04 - [decimal]0.028) + [decimal]0.01 + [decimal]0.08)
[decimal]$ffReviewOwnerCash = $ffReviewNetIncome - $ffReviewReinvest
[decimal]$ffReviewUnfloored = ($ffReviewOwnerCash / (1 + $r) + $excessAssets) / $shares
[decimal]$ffReviewValue = 0
if ($ffReviewUnfloored -gt 0) { $ffReviewValue = $ffReviewUnfloored }

[decimal]$probabilityTotal = [decimal]0.02
[decimal]$weightedBefore = 0
[decimal]$weightedAfter = 0
foreach ($check in $checks) {
    $probabilityTotal = $probabilityTotal + $check.Probability
    $weightedBefore = $weightedBefore + $check.Probability * $check.ValueBefore
    $weightedAfter = $weightedAfter + $check.Probability * $check.ValueAfter
}
$weightedBefore = $weightedBefore + [decimal]0.02 * $ffReviewValue
$weightedAfter = $weightedAfter + [decimal]0.02 * $ffReviewValue

[decimal]$reviewDf10 = 1
1..10 | ForEach-Object { $reviewDf10 = $reviewDf10 * (1 + $r) }
Write-Output ("RATE|r|{0}|g|{1}|terminal_reinvestment_rate|{2}" -f (F4 $r),(F4 $g),(F4 $rr))
Write-Output ("TIMING|Valuation|2026-10-27|P1End|2027-10-27|P10End|2036-10-27|P11TerminalCash|2037-10-27|P10DiscountFactor|{0}" -f (F4 $reviewDf10))
Write-Output "CHANGED_SCHEDULE|ID|Line|Revenue|NetIncome|NOPAT|ReinvestBefore|ReinvestAfter|OwnerCashBefore|OwnerCashAfter"
foreach ($check in $checks) {
    $p10 = $check.P10
    Write-Output ("CHANGED_SCHEDULE|{0}|P10|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $check.ID,(F2 $p10.Revenue),(F2 $p10.NetIncome),(F2 $p10.NOPAT),(F2 $p10.ReinvestBefore),(F2 $p10.ReinvestAfter),(F2 $p10.OwnerCashBefore),(F2 $p10.OwnerCashAfter))
    Write-Output ("CHANGED_SCHEDULE|{0}|P11 terminal|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $check.ID,(F2 $check.TerminalRevenue),(F2 $check.TerminalNetIncome),(F2 $check.TerminalNOPAT),(F2 $check.TerminalReinvestBefore),(F2 $check.TerminalReinvestAfter),(F2 $check.TerminalOwnerCashBefore),(F2 $check.TerminalOwnerCashAfter))
}

Write-Output "DCF_RECHECK|ID|PVExplicit|PVTerminal|ExcessAssets|EquityValue|PerShare|PriorStageValue|Difference"
for ($i = 0; $i -lt $checks.Count; $i++) {
    $check = $checks[$i]
    $prior = $results[$i]
    [decimal]$equityValue = $check.PVExplicitAfter + $check.PVTerminalAfter + $excessAssets
    Write-Output ("DCF_RECHECK|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $check.ID,(F2 $check.PVExplicitAfter),(F2 $check.PVTerminalAfter),(F2 $excessAssets),(F2 $equityValue),(F2 $check.ValueAfter),(F2 $prior.NopatValue),(F4 ($check.ValueAfter-$prior.NopatValue)))
}
Write-Output ("DCF_RECHECK|FF|one-period owner cash {0}|n/a|{1}|unfloored {2}|{3}|{4}|{5}" -f (F2 $ffReviewOwnerCash),(F2 $excessAssets),(F2 $ffReviewUnfloored),(F2 $ffReviewValue),(F2 $ffModelValue),(F4 ($ffReviewValue-$ffModelValue)))
Write-Output ("CHANGE_RECHECK|WeightedBefore|{0}|WeightedAfter|{1}|Effect|{2}" -f (F2 $weightedBefore),(F2 $weightedAfter),(F2 ($weightedAfter-$weightedBefore)))
Write-Output ("FINAL_CHECK|Probability|{0}|WeightedUnrounded|{1}|WeightedRounded|{2}" -f $probabilityTotal,$weightedAfter,(F2 $weightedAfter))

[decimal]$displayWeighted = [decimal]0.28 * [decimal]2535.98 + [decimal]0.40 * [decimal]1103.40 + [decimal]0.19 * [decimal]195.89 + [decimal]0.11 * [decimal]472.98 + [decimal]0.02 * [decimal]0
Write-Output ("DISPLAY_CHECK|WeightedFromDisplayedValues|{0}|Rounded|{1}" -f $displayWeighted,(F2 $displayWeighted))
