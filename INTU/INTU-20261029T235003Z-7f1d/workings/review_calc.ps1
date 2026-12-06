$ErrorActionPreference = 'Stop'

[decimal]$known = 1
1..2 | ForEach-Object { $known = $known * (1 + [decimal]0.10) }
if ($known -ne [decimal]1.21) { throw 'Known-value decimal test failed.' }

# Load only the disclosed model driver register. The calculations below are rebuilt.
$driverNoise = . .\model_calc.ps1

function Get-ReviewSum($items) {
    [decimal]$sum = 0
    foreach ($item in $items) { $sum += [decimal]$item }
    return $sum
}

function Invoke-ReviewScenario(
    [string]$id,
    [decimal]$reviewRate,
    [decimal]$reviewExcess,
    [bool]$enforceSegmentMoat
) {
    $s = $scenarios[$id]
    $fy27 = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $fy27[$i] = $guideSegments[$i] * $s.Fy27Mult[$i] }
    [decimal]$fy27Total = Get-ReviewSum $fy27
    [decimal]$p1 = $fy27Total + ([decimal]90/[decimal]92) * ($s.Q1 * (1 + $s.Q1Growth) - $s.Q1)

    $raw = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $raw[$i] = $fy27[$i] * (1 + ([decimal]90/[decimal]365) * $s.Growth[$i][0]) }
    [decimal]$scale = $p1 / (Get-ReviewSum $raw)
    $segment = @()
    for ($t=0; $t -lt 10; $t++) { $segment += ,([decimal[]]@(0,0,0,0,0)) }
    for ($i=0; $i -lt 5; $i++) { $segment[0][$i] = $raw[$i] * $scale }
    for ($t=1; $t -lt 10; $t++) {
        for ($i=0; $i -lt 5; $i++) { $segment[$t][$i] = $segment[$t-1][$i] * (1 + $s.Growth[$i][$t-1]) }
    }

    $rows = @()
    [decimal]$factor = 1
    [decimal]$explicitPv = 0
    for ($t=0; $t -lt 10; $t++) {
        [decimal]$revenue = Get-ReviewSum $segment[$t]
        [decimal]$operatingIncome = $revenue * $s.Op[$t]
        [decimal]$interest = 0
        if ($id -eq 'FD') {
            if ($t -eq 0) { $interest=350 } elseif ($t -eq 1) { $interest=500 } elseif ($t -eq 2) { $interest=800 }
        } else {
            if ($t -eq 0) { $interest=330 } else { $interest=350 }
        }
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $s.Tax[$t] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $s.Da[$t]
        [decimal]$capex = $revenue * $s.Capex[$t]
        [decimal]$wc = $revenue * $s.Wc[$t]
        [decimal]$loan = $revenue * $s.Loan[$t]
        [decimal]$other = $revenue * $s.Other[$t]
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $loan - $other
        $factor = $factor * (1 + $reviewRate)
        [decimal]$pv = $ownerCash / $factor
        if (($id -ne 'FD') -or ($t -lt 3)) { $explicitPv += $pv }
        $rows += @{
            Date=$periodEnds[$t]; Revenue=$revenue; NetIncome=$netIncome; DA=$da;
            Capex=$capex; WC=$wc; Loan=$loan; Other=$other; OwnerCash=$ownerCash;
            DiscountFactor=$factor; PV=$pv
        }
    }

    [decimal]$terminalExtra = 0
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalValue = 0
    [decimal]$terminalPv = 0
    [decimal]$equity = 0
    [decimal]$unfloored = 0
    [decimal]$reported = 0
    $terminal = @{}
    if ($id -eq 'FD') {
        $unfloored = $explicitPv / [decimal]268.236
        if ($unfloored -gt 0) { $reported = $unfloored }
    } else {
        [decimal]$revenue10 = $rows[9].Revenue
        [decimal]$revenue11 = $revenue10 * (1 + $s.G)
        [decimal]$op11 = $revenue11 * $s.Op[9]
        [decimal]$pretax11 = $op11 - [decimal]350
        [decimal]$tax11 = 0
        if ($pretax11 -gt 0) { $tax11 = $pretax11 * $s.Tax[9] }
        [decimal]$ni11 = $pretax11 - $tax11
        [decimal]$da11 = $revenue11 * $s.Da[9]
        [decimal]$capex11 = $revenue11 * $s.Capex[9]
        [decimal]$wc11 = $revenue11 * $s.Wc[9]
        [decimal]$loan11 = $revenue11 * $s.Loan[9]
        [decimal]$other11 = $revenue11 * $s.Other[9]

        if ($enforceSegmentMoat -and (($id -eq 'PF') -or ($id -eq 'CC'))) {
            [decimal]$nonMoatRevenue10 = $revenue10 - $segment[9][0]
            [decimal]$nonMoatNopat10 = $nonMoatRevenue10 * $s.Op[9] * (1 - $s.Tax[9])
            [decimal]$requiredNonMoat = ($s.G / $reviewRate) * $nonMoatNopat10
            [decimal]$genericTerminal = $capex11 - $da11 + $wc11 + $loan11
            [decimal]$assignedNonMoat = $genericTerminal * ($nonMoatRevenue10 / $revenue10) + $other11
            $terminalExtra = $requiredNonMoat - $assignedNonMoat
            if ($terminalExtra -lt 0) { $terminalExtra = 0 }
        }

        $terminalOwnerCash = $ni11 + $da11 - $capex11 - $wc11 - $loan11 - $other11 - $terminalExtra
        $terminalValue = $terminalOwnerCash / ($reviewRate - $s.G)
        $terminalPv = $terminalValue / $factor
        $equity = $explicitPv + $terminalPv + $reviewExcess
        $unfloored = $equity / [decimal]268.236
        if ($unfloored -gt 0) { $reported = $unfloored }
        $terminal = @{
            Revenue=$revenue11; NetIncome=$ni11; DA=$da11; Capex=$capex11; WC=$wc11;
            Loan=$loan11; Other=$other11; Extra=$terminalExtra; OwnerCash=$terminalOwnerCash;
            Value=$terminalValue; PV=$terminalPv
        }
    }

    return @{
        Rows=$rows; ExplicitPV=$explicitPv; Terminal=$terminal; TerminalPV=$terminalPv;
        Equity=$equity; Unfloored=$unfloored; Value=$reported
    }
}

[decimal]$oldRate = [decimal]0.0918
[decimal]$correctRate = [decimal]0.0912
[decimal]$oldExcess = 4198
[decimal]$correctExcess = [decimal]3798.21432
$priorFinal = @{
    PF=[decimal]503.46453444326389556299941842
    CC=[decimal]389.78657607503951305471526294
    CO=[decimal]289.97911084741298746202122137
    CE=[decimal]139.08152501954471314992379452
    FD=[decimal]0
}
$displayFinal = @{
    PF=[decimal]503.46
    CC=[decimal]389.79
    CO=[decimal]289.98
    CE=[decimal]139.08
    FD=[decimal]0.00
}

[decimal]$probabilitySum = 0
[decimal]$weighted = 0
[decimal]$weightedRounded = 0
foreach ($id in @('PF','CC','CO','CE','FD')) {
    $old = Invoke-ReviewScenario $id $oldRate $oldExcess $false
    $rateOnly = Invoke-ReviewScenario $id $correctRate $oldExcess $false
    $moat = Invoke-ReviewScenario $id $correctRate $oldExcess $true
    $final = Invoke-ReviewScenario $id $correctRate $correctExcess $true
    [decimal]$probability = $scenarios[$id].Probability
    $probabilitySum += $probability
    $weighted += $probability * $final.Value
    $weightedRounded += $probability * $displayFinal[$id]
    [decimal]$difference = $final.Value - $priorFinal[$id]
    "CHECK|$id|Old=$($old.Value)|RateOnly=$($rateOnly.Value)|Moat=$($moat.Value)|Final=$($final.Value)|Prior=$($priorFinal[$id])|Difference=$difference|RateEffect=$($rateOnly.Value-$old.Value)|MoatEffect=$($moat.Value-$rateOnly.Value)|CashEffect=$($final.Value-$moat.Value)|Unfloored=$($final.Unfloored)"
    if ($id -ne 'FD') {
        for ($t=0; $t -lt 10; $t++) {
            $row = $final.Rows[$t]
            "ROW|$id|$($row.Date)|Revenue=$($row.Revenue)|NI=$($row.NetIncome)|DA=$($row.DA)|Capex=$($row.Capex)|WC=$($row.WC)|Loan=$($row.Loan)|Other=$($row.Other)|OCF=$($row.OwnerCash)|DF=$($row.DiscountFactor)|PV=$($row.PV)"
        }
        $term = $final.Terminal
        "TERM|$id|Revenue=$($term.Revenue)|NI=$($term.NetIncome)|DA=$($term.DA)|Capex=$($term.Capex)|WC=$($term.WC)|Loan=$($term.Loan)|Other=$($term.Other)|Extra=$($term.Extra)|OCF=$($term.OwnerCash)|TV=$($term.Value)|PVTV=$($term.PV)|ExplicitPV=$($final.ExplicitPV)|Excess=$correctExcess|Equity=$($final.Equity)|PerShare=$($final.Value)"
    }
}

if (($probabilitySum - 1) -gt [decimal]0.000000001 -or (($probabilitySum - 1) -lt [decimal]-0.000000001)) {
    throw "Probability sum failed: $probabilitySum"
}
"TOTAL|Probability=$probabilitySum|Weighted=$weighted|RoundedOutcomeWeighted=$weightedRounded"
"BASELINE|Revenue=21448|NI=4566|DA=846|Capex=221|WC=4|Loan=292|OwnerCash=4895|OldExcess=4198|KnownUses=399.78568|FinalExcess=3798.21432"
