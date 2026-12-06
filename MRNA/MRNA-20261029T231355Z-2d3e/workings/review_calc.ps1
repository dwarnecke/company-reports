$ErrorActionPreference = 'Stop'

# Load only the disclosed scenario-driver arrays. This review rebuilds statements,
# owner cash, taxes, discounting, terminal value and equity independently.
$null = . .\model_calc.ps1

function Review-Min([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Review-Max([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }

function Review-Interest($o, [int]$index, [bool]$useRefinancing) {
    if (-not $useRefinancing -or $o.Id -eq 6) { return [decimal]$o.Interest[$index] }
    if ($index -lt 4) { return [decimal]$o.Interest[$index] }
    if ($index -eq 4) { return [decimal]0.0552 }
    if ($index -eq 5) { return [decimal]0.2392 }
    return [decimal]0.3312
}

function Review-Value($o, [bool]$exactTerminal, [bool]$includeNolShield,
    [bool]$includeOtherReinvestment, [bool]$useRefinancing,
    [decimal]$assetAdjustment) {

    $rows = @()
    $nwcPrior = $startNwc
    $nol = $startNol
    $discountFactor = [decimal]1
    $explicitPv = [decimal]0
    $periodCount = 10
    if ($o.EventPeriod -gt 0) { $periodCount = $o.EventPeriod }

    for ($index = 0; $index -lt $periodCount; $index++) {
        $revenue = [decimal]0
        foreach ($segment in @('Covid','Rsv','Flu','Intis','New','Other')) {
            $revenue += [decimal]$o[$segment][$index]
        }
        $cashCogs = $revenue * [decimal]$o.CogsPct[$index]
        $rd = [decimal]$o.Rd[$index]
        $sga = [decimal]$o.Sga[$index]
        $sbc = [decimal]$o.Sbc[$index]
        $da = [decimal]$o.Da[$index]
        $capex = [decimal]$o.Capex[$index]
        $ebit = $revenue-$cashCogs-$rd-$sga-$sbc-$da
        $interest = Review-Interest $o $index $useRefinancing
        $pretax = $ebit-$interest
        $tax = [decimal]0
        if ($pretax -le 0) {
            $nol += -$pretax
        } else {
            $nolUse = Review-Min $nol ($pretax*[decimal]0.80)
            $tax = ($pretax-$nolUse)*$taxRate
            $nol -= $nolUse
        }
        $netIncome = $pretax-$tax
        $nwc = $revenue*[decimal]$o.NwcPct[$index]
        $wcInvestment = $nwc-$nwcPrior
        $nopat = $ebit
        if ($ebit -gt 0) { $nopat=$ebit*([decimal]1-$taxRate) }
        $otherReinvestment = [decimal]0
        if ($includeOtherReinvestment -and $index -ge 6 -and $o.G -gt 0) {
            $fadeFraction = [decimal]0.25*[decimal]($index-5)
            $target = $nopat*($o.G/$o.Ronic)*$fadeFraction
            $identified = ($capex-$da)+$wcInvestment
            $otherReinvestment = Review-Max ([decimal]0) ($target-$identified)
        }
        $ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherReinvestment
        $discountFactor *= ([decimal]1+$rate)
        $pv = $ownerCash/$discountFactor
        $explicitPv += $pv
        $rows += [pscustomobject]@{
            T=$index+1; End=$periodEnds[$index]; Revenue=$revenue; EBIT=$ebit
            Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$netIncome
            DA=$da; Capex=$capex; NWC=$nwc; WCInv=$wcInvestment
            OtherReinv=$otherReinvestment; OwnerCash=$ownerCash; NOL=$nol
            DF=$discountFactor; PV=$pv
        }
        $nwcPrior=$nwc
    }

    $terminalCash=[decimal]0
    $terminalValue=[decimal]0
    $terminalPv=[decimal]0
    $nolShieldPv=[decimal]0
    if ($o.EventPeriod -eq 0) {
        $last=$rows[-1]
        if ($exactTerminal) {
            $factor=[decimal]1+$o.G
            $ebit11=$last.EBIT*$factor
            $interest11=Review-Interest $o 9 $useRefinancing
            $pretax11=$ebit11-$interest11
            $tax11=[decimal]0
            if ($pretax11 -gt 0) { $tax11=$pretax11*$taxRate }
            $ni11=$pretax11-$tax11
            $da11=$last.DA*$factor
            $capex11=$last.Capex*$factor
            $wcInvestment11=$last.NWC*$o.G
            $other11=[decimal]0
            if ($includeOtherReinvestment -and $o.G -gt 0) {
                $nopat11=$ebit11
                if ($ebit11 -gt 0) { $nopat11=$ebit11*([decimal]1-$taxRate) }
                $required11=$nopat11*($o.G/$o.Ronic)
                $identified11=($capex11-$da11)+$wcInvestment11
                $other11=Review-Max ([decimal]0) ($required11-$identified11)
            }
            $terminalCash=$ni11+$da11-$capex11-$wcInvestment11-$other11
        } else {
            $tax10=[decimal]0
            if ($last.Pretax -gt 0) { $tax10=$last.Pretax*$taxRate }
            $normalizedNi=$last.Pretax-$tax10
            $cash10=$normalizedNi+$last.DA-$last.Capex-$last.WCInv-$last.OtherReinv
            $terminalCash=$cash10*([decimal]1+$o.G)
        }
        $terminalValue=$terminalCash/($rate-$o.G)
        $terminalPv=$terminalValue/$last.DF

        if ($includeNolShield -and $last.NOL -gt 0) {
            $remainingNol=[decimal]$last.NOL
            $futureEbit=[decimal]$last.EBIT
            $futureDf=[decimal]$last.DF
            for ($year=1; $year -le 200 -and $remainingNol -gt 0; $year++) {
                $futureEbit *= ([decimal]1+$o.G)
                $futureDf *= ([decimal]1+$rate)
                $futurePretax=$futureEbit-(Review-Interest $o 9 $useRefinancing)
                if ($futurePretax -gt 0) {
                    $use=Review-Min $remainingNol ($futurePretax*[decimal]0.80)
                    $nolShieldPv += ($use*$taxRate)/$futureDf
                    $remainingNol -= $use
                }
            }
        }
    }

    $unfloored=$explicitPv+$terminalPv+$nolShieldPv+$excessAssets+$assetAdjustment
    $equity=Review-Max ([decimal]0) $unfloored
    return [pscustomobject]@{
        Rows=$rows; ExplicitPV=$explicitPv; TerminalCash=$terminalCash
        TerminalValue=$terminalValue; TerminalPV=$terminalPv
        NolShieldPV=$nolShieldPv; Unfloored=$unfloored; PerShare=$equity/$shares
    }
}

function Review-ProrateRestructuring($value) {
    $days=(New-TimeSpan -Start ([datetime]'2031-10-29') -End ([datetime]'2032-03-01')).Days
    $periodDays=(New-TimeSpan -Start ([datetime]'2031-10-29') -End ([datetime]'2032-10-29')).Days
    $fraction=[decimal]$days/[decimal]$periodDays
    $last=$value.Rows[-1]
    $partialPv=($last.OwnerCash*$fraction)/$last.DF
    $explicitPv=$value.ExplicitPV-$last.PV+$partialPv
    $unfloored=$explicitPv+$excessAssets
    return [pscustomobject]@{
        Rows=$value.Rows; ExplicitPV=$explicitPv; TerminalCash=[decimal]0
        TerminalValue=[decimal]0; TerminalPV=[decimal]0; NolShieldPV=[decimal]0
        Unfloored=$unfloored; PerShare=(Review-Max ([decimal]0) $unfloored)/$shares
        Days=$days; PeriodDays=$periodDays; Fraction=$fraction; PartialPv=$partialPv
    }
}

# Filing-derived baseline touched by refute.
$known=[decimal]2+[decimal]3
$ttmRevenue=[decimal]1.944+[decimal]0.534-[decimal]0.250
$ttmNi=[decimal]-2.822+[decimal]-2.125-[decimal]-1.796
$ttmDa=[decimal]0.215+[decimal]0.122-[decimal]0.096
$ttmCapex=[decimal]0.192+[decimal]0.099-[decimal]0.120
$ttmWc=[decimal]-0.222+([decimal]-0.653+[decimal]0.950)-[decimal]0.492
$ttmOwner=$ttmNi+$ttmDa-$ttmCapex-$ttmWc
$ttmNormalized=$ttmOwner+[decimal]0.876

$expected=@{
    1=[decimal]'76.324074663259919483533912351'
    2=[decimal]'46.184636413397596660730277258'
    3=[decimal]'27.40523577904851839696001784'
    4=[decimal]'14.85529147785620988579066143'
    5=[decimal]'2.6614056140631629665944197864'
    6=[decimal]'0'
}

$probability=[decimal]0
$weighted=[decimal]0
$weightedRounded=[decimal]0
$final=@{}

"KNOWN|2+3=$known"
"BASELINE|Revenue=$ttmRevenue|NI=$ttmNi|DA=$ttmDa|Capex=$ttmCapex|WCInv=$ttmWc|Owner=$ttmOwner|Normalized=$ttmNormalized"

foreach ($o in $outcomes) {
    $probability += $o.Probability
    $base=Review-Value $o $false $false $true $false ([decimal]0)
    $exact=Review-Value $o $true $false $true $false ([decimal]0)
    $nol=Review-Value $o $true $true $true $false ([decimal]0)
    $removed=Review-Value $o $true $true $false $false ([decimal]0)
    $corrected=Review-Value $o $true $true $false $true ([decimal]0)
    if ($o.Id -eq 6) { $corrected=Review-ProrateRestructuring $corrected }
    $final[$o.Id]=$corrected
    $weighted += $o.Probability*$corrected.PerShare
    $rounded=[decimal]('{0:F2}' -f $corrected.PerShare)
    $weightedRounded += $o.Probability*$rounded
    $difference=$corrected.PerShare-$expected[$o.Id]
    "VALUE|ID=$($o.Id)|Base=$($base.PerShare)|Exact=$($exact.PerShare)|NOL=$($nol.PerShare)|Removed=$($removed.PerShare)|Final=$($corrected.PerShare)|Expected=$($expected[$o.Id])|Difference=$difference|Explicit=$($corrected.ExplicitPV)|TerminalCash=$($corrected.TerminalCash)|TV=$($corrected.TerminalValue)|TerminalPV=$($corrected.TerminalPV)|Shield=$($corrected.NolShieldPV)|Unfloored=$($corrected.Unfloored)"
    if ($o.Id -le 5) {
        foreach ($row in $corrected.Rows | Where-Object { $_.T -ge 5 }) {
            "SCHEDULE|ID=$($o.Id)|T=$($row.T)|End=$($row.End)|Interest=$($row.Interest)|Tax=$($row.Tax)|NI=$($row.NI)|NOL=$($row.NOL)|Other=$($row.OtherReinv)|Owner=$($row.OwnerCash)|DF=$($row.DF)|PV=$($row.PV)"
        }
    } else {
        $last=$corrected.Rows[-1]
        "SCHEDULE|ID=6|T=6|End=2032-03-01 event|Interest=$($last.Interest)|Tax=$($last.Tax)|NI=$($last.NI)|NOL=$($last.NOL)|Other=$($last.OtherReinv)|FullOwner=$($last.OwnerCash)|Fraction=$($corrected.Fraction)|PartialPV=$($corrected.PartialPv)"
        "TIMING|ID=6|Days=$($corrected.Days)|PeriodDays=$($corrected.PeriodDays)|Fraction=$($corrected.Fraction)"
    }
    "STEP|ID=$($o.Id)|ExactEffect=$($exact.PerShare-$base.PerShare)|NOLEffect=$($nol.PerShare-$exact.PerShare)|RemoveEffect=$($removed.PerShare-$nol.PerShare)|RefiEffect=$($corrected.PerShare-$removed.PerShare)"
}

"TOTAL|Probability=$probability|Weighted=$weighted|WeightedRounded=$weightedRounded"

# Previously disclosed unresolved sensitivities/bounds, recomputed one at a time.
$weightedNoExcess=[decimal]0
$weightedMissingCash=[decimal]0
$weightedAppealMax=[decimal]0
foreach ($o in $outcomes) {
    $noExcess=$final[$o.Id]
    if ($o.Id -le 2) {
        $copy=[ordered]@{}
        foreach ($key in $o.Keys) { $copy[$key]=$o[$key] }
        $copy.Ronic=$rate
        $noExcess=Review-Value $copy $true $true $true $true ([decimal]0)
    }
    $cash=Review-Value $o $true $true $false $true ([decimal]-1.260)
    $appeal=Review-Value $o $true $true $false $true ([decimal]-1.300)
    if ($o.Id -eq 6) {
        $cash=Review-ProrateRestructuring $cash
        $appeal=Review-ProrateRestructuring $appeal
    }
    $weightedNoExcess += $o.Probability*$noExcess.PerShare
    $weightedMissingCash += $o.Probability*$cash.PerShare
    $weightedAppealMax += $o.Probability*$appeal.PerShare
}
"LEFT|NoExcess=$weightedNoExcess|Effect=$($weightedNoExcess-$weighted)|MissingCash=$weightedMissingCash|Effect=$($weightedMissingCash-$weighted)|AppealMax=$weightedAppealMax|Effect=$($weightedAppealMax-$weighted)"
