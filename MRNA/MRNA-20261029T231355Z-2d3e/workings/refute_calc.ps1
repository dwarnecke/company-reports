$ErrorActionPreference = 'Stop'

# The source model is loaded only for its disclosed driver arrays.  All statement,
# cash-flow, tax, discounting and terminal calculations below are independently rebuilt.
$null = . .\model_calc.ps1

function Refute-Interest($o, [int]$i, [bool]$marketRefi) {
    if (-not $marketRefi -or $o.Id -eq 6) { return [decimal]$o.Interest[$i] }
    if ($i -lt 4) { return [decimal]$o.Interest[$i] }
    if ($i -eq 4) { return [decimal]0.0552 }
    if ($i -eq 5) { return [decimal]0.2392 }
    return [decimal]0.3312
}

function Refute-Value($o, [bool]$exactTerminal, [bool]$includeNolShield,
    [bool]$includeOtherReinvestment, [bool]$marketRefi, [decimal]$assetAdjustment) {
    $rows = @()
    $previousNwc = $startNwc
    $ppe = $startPpe
    $nol = $startNol
    $discountFactor = [decimal]1
    $explicitPv = [decimal]0
    $active = 10
    if ($o.EventPeriod -gt 0) { $active = $o.EventPeriod }

    for ($i = 0; $i -lt $active; $i++) {
        $revenue = [decimal]0
        foreach ($segment in @('Covid','Rsv','Flu','Intis','New','Other')) {
            $revenue += [decimal]$o[$segment][$i]
        }
        $cashCogs = $revenue * [decimal]$o.CogsPct[$i]
        $rd = [decimal]$o.Rd[$i]
        $sga = [decimal]$o.Sga[$i]
        $sbc = [decimal]$o.Sbc[$i]
        $da = [decimal]$o.Da[$i]
        $capex = [decimal]$o.Capex[$i]
        $ebit = $revenue - $cashCogs - $rd - $sga - $sbc - $da
        $interest = Refute-Interest $o $i $marketRefi
        $pretax = $ebit - $interest
        $tax = [decimal]0
        if ($pretax -le 0) {
            $nol += -$pretax
        } else {
            $maximumUse = $pretax * [decimal]0.80
            $nolUse = MinD $nol $maximumUse
            $tax = ($pretax - $nolUse) * $taxRate
            $nol -= $nolUse
        }
        $netIncome = $pretax - $tax
        $nwc = $revenue * [decimal]$o.NwcPct[$i]
        $wcInvestment = $nwc - $previousNwc
        $ppe += $capex - $da
        $nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ([decimal]1-$taxRate) }
        $otherReinvestment = [decimal]0
        if ($includeOtherReinvestment -and $i -ge 6 -and $o.G -gt 0) {
            $ramp = [decimal]0.25 * [decimal]($i-5)
            $target = $nopat * ($o.G/$o.Ronic) * $ramp
            $identified = ($capex-$da)+$wcInvestment
            $otherReinvestment = MaxD ([decimal]0) ($target-$identified)
        }
        $ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherReinvestment
        $discountFactor *= ([decimal]1+$rate)
        $pv = $ownerCash/$discountFactor
        $explicitPv += $pv
        $rows += [pscustomobject]@{
            T=$i+1; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Pretax=$pretax
            Tax=$tax; NI=$netIncome; DA=$da; Capex=$capex; NWC=$nwc
            WCInv=$wcInvestment; OtherReinv=$otherReinvestment; OwnerCash=$ownerCash
            PPE=$ppe; NOL=$nol; DF=$discountFactor; PV=$pv; NOPAT=$nopat
        }
        $previousNwc = $nwc
    }

    $terminalCash = [decimal]0
    $terminalPv = [decimal]0
    $nolShieldPv = [decimal]0
    if ($o.EventPeriod -eq 0) {
        $last = $rows[-1]
        if (-not $exactTerminal) {
            $terminalTax = [decimal]0
            if ($last.Pretax -gt 0) { $terminalTax = $last.Pretax*$taxRate }
            $normalizedNi = $last.Pretax-$terminalTax
            $periodTenCash = $normalizedNi+$last.DA-$last.Capex-$last.WCInv-$last.OtherReinv
            $terminalCash = $periodTenCash*([decimal]1+$o.G)
        } else {
            $growthFactor = [decimal]1+$o.G
            $ebit11 = $last.EBIT*$growthFactor
            $interest11 = Refute-Interest $o 9 $marketRefi
            $pretax11 = $ebit11-$interest11
            $tax11 = [decimal]0
            if ($pretax11 -gt 0) { $tax11=$pretax11*$taxRate }
            $ni11 = $pretax11-$tax11
            $da11 = $last.DA*$growthFactor
            $capex11 = $last.Capex*$growthFactor
            $wcInvestment11 = $last.NWC*$o.G
            $other11 = [decimal]0
            if ($includeOtherReinvestment -and $o.G -gt 0) {
                $nopat11 = $ebit11
                if ($ebit11 -gt 0) { $nopat11=$ebit11*([decimal]1-$taxRate) }
                $target11 = $nopat11*($o.G/$o.Ronic)
                $identified11 = ($capex11-$da11)+$wcInvestment11
                $other11 = MaxD ([decimal]0) ($target11-$identified11)
            }
            $terminalCash = $ni11+$da11-$capex11-$wcInvestment11-$other11
        }
        $terminalValue = $terminalCash/($rate-$o.G)
        $terminalPv = $terminalValue/$last.DF

        if ($includeNolShield -and $last.NOL -gt 0) {
            $remainingNol = [decimal]$last.NOL
            $futureEbit = [decimal]$last.EBIT
            $futureDiscount = [decimal]$last.DF
            for ($n=1; $n -le 200 -and $remainingNol -gt 0; $n++) {
                $futureEbit *= ([decimal]1+$o.G)
                $futureDiscount *= ([decimal]1+$rate)
                $futurePretax = $futureEbit-(Refute-Interest $o 9 $marketRefi)
                if ($futurePretax -gt 0) {
                    $use = MinD $remainingNol ($futurePretax*[decimal]0.80)
                    $nolShieldPv += ($use*$taxRate)/$futureDiscount
                    $remainingNol -= $use
                }
            }
        }
    }
    $unfloored = $explicitPv+$terminalPv+$nolShieldPv+$excessAssets+$assetAdjustment
    $equity = MaxD ([decimal]0) $unfloored
    return [pscustomobject]@{
        Rows=$rows; ExplicitPV=$explicitPv; TerminalPV=$terminalPv; NolShieldPV=$nolShieldPv
        TerminalCash=$terminalCash; Unfloored=$unfloored; PerShare=$equity/$shares
    }
}

function Refute-HeldFade($o) {
    $heldOutcome = [ordered]@{}
    foreach ($key in $o.Keys) { $heldOutcome[$key]=$o[$key] }
    $revenue6=[decimal]0
    foreach ($segment in @('Covid','Rsv','Flu','Intis','New','Other')) { $revenue6 += $o[$segment][5] }
    foreach ($field in @('Rd','Sga','Sbc','Da','Capex')) {
        $copy=@($o[$field])
        $ratio=$o[$field][5]/$revenue6
        for ($i=6;$i -lt 10;$i++) {
            $rev=[decimal]0
            foreach ($segment in @('Covid','Rsv','Flu','Intis','New','Other')) { $rev += $o[$segment][$i] }
            $copy[$i]=$rev*$ratio
        }
        $heldOutcome[$field]=$copy
    }
    foreach ($field in @('CogsPct','NwcPct')) {
        $copy=@($o[$field]); for ($i=6;$i -lt 10;$i++) { $copy[$i]=$o[$field][5] }; $heldOutcome[$field]=$copy
    }
    return Refute-Value $heldOutcome $false $false $true $false ([decimal]0)
}

function Refute-PartialRestructuring($value) {
    # P6 starts 2031-10-29; the disclosed note maturity is 2032-03-01.
    # There are 124 days to maturity in the 366-day period.  Recovery is zero.
    $fraction=[decimal]124/[decimal]366
    $last=$value.Rows[-1]
    $partialPv=($last.OwnerCash*$fraction)/$last.DF
    $explicitPv=$value.ExplicitPV-$last.PV+$partialPv
    $unfloored=$explicitPv+$excessAssets
    return [pscustomobject]@{
        Rows=$value.Rows; ExplicitPV=$explicitPv; TerminalPV=[decimal]0; NolShieldPV=[decimal]0
        TerminalCash=[decimal]0; Unfloored=$unfloored
        PerShare=(MaxD ([decimal]0) $unfloored)/$shares; Fraction=$fraction
    }
}

# Required baseline arithmetic, from filing line items in USD billions.
$known = [decimal]2+[decimal]3
$ttmRevenue=[decimal]1.944+[decimal]0.534-[decimal]0.250
$ttmNi=[decimal]-2.822+[decimal]-2.125-[decimal]-1.796
$ttmDa=[decimal]0.215+[decimal]0.122-[decimal]0.096
$ttmCapex=[decimal]0.192+[decimal]0.099-[decimal]0.120
$fyWcInvestment=[decimal]-0.222
$cyWcInvestment=[decimal]-0.653+[decimal]0.950
$pyWcInvestment=[decimal]0.492
$ttmWcInvestment=$fyWcInvestment+$cyWcInvestment-$pyWcInvestment
$ttmOwnerCash=$ttmNi+$ttmDa-$ttmCapex-$ttmWcInvestment
$ttmNormalized=$ttmOwnerCash+[decimal]0.876
$hurdle=([decimal]4.98/[decimal]100)+([decimal]4.20/[decimal]100)

"KNOWN|2+3=$known"
"TTM|Revenue=$ttmRevenue|NI=$ttmNi|DA=$ttmDa|Capex=$ttmCapex|WCInv=$ttmWcInvestment|Owner=$ttmOwnerCash|Normalized=$ttmNormalized"
"RATE|$hurdle"

$probability=[decimal]0
$weightedBase=[decimal]0
$weightedA=[decimal]0
$weightedB=[decimal]0
$weightedC=[decimal]0
$weightedD=[decimal]0
$weightedE=[decimal]0
$weightedSensitivity=[decimal]0
$weightedMoat=[decimal]0

foreach ($o in $outcomes) {
    $probability += $o.Probability
    $base=Refute-Value $o $false $false $true $false ([decimal]0)
    $stepA=Refute-Value $o $true $false $true $false ([decimal]0)
    $stepB=Refute-Value $o $true $true $true $false ([decimal]0)
    $stepC=Refute-Value $o $true $true $false $false ([decimal]0)
    $stepD=Refute-Value $o $true $true $false $true ([decimal]0)
    $stepE=$stepD
    if ($o.Id -eq 6) { $stepE=Refute-PartialRestructuring $stepD }
    $moat=$stepD
    $sensitivity=Refute-Value $o $true $true $false $true ([decimal]-1.260)
    if ($o.Id -le 2) {
        $moatOutcome=[ordered]@{}
        foreach ($key in $o.Keys) { $moatOutcome[$key]=$o[$key] }
        $moatOutcome.Ronic=$rate
        $moat=Refute-Value $moatOutcome $true $true $true $true ([decimal]0)
        $sensitivity=Refute-Value $moatOutcome $true $true $true $true ([decimal]-1.260)
    }
    $held=Refute-HeldFade $o
    $weightedBase += $o.Probability*$base.PerShare
    $weightedA += $o.Probability*$stepA.PerShare
    $weightedB += $o.Probability*$stepB.PerShare
    $weightedC += $o.Probability*$stepC.PerShare
    $weightedD += $o.Probability*$stepD.PerShare
    $weightedE += $o.Probability*$stepE.PerShare
    $weightedMoat += $o.Probability*$moat.PerShare
    $weightedSensitivity += $o.Probability*$sensitivity.PerShare
    "RESULT|ID=$($o.Id)|Base=$($base.PerShare)|A=$($stepA.PerShare)|B=$($stepB.PerShare)|C=$($stepC.PerShare)|D=$($stepD.PerShare)|E=$($stepE.PerShare)|Moat=$($moat.PerShare)|Sens=$($sensitivity.PerShare)|Held=$($held.PerShare)|DExplicit=$($stepD.ExplicitPV)|DTV=$($stepD.TerminalPV)|DShield=$($stepD.NolShieldPV)|DUnfloored=$($stepD.Unfloored)|EExplicit=$($stepE.ExplicitPV)|EUnfloored=$($stepE.Unfloored)|DNOL10=$($stepD.Rows[-1].NOL)|DTerminalCash=$($stepD.TerminalCash)"
}
"TOTAL|Probability=$probability|Base=$weightedBase|A=$weightedA|B=$weightedB|C=$weightedC|D=$weightedD|E=$weightedE|Moat=$weightedMoat|Sens=$weightedSensitivity"
