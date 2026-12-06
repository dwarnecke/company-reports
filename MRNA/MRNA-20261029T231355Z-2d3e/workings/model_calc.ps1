$ErrorActionPreference = 'Stop'

# All amounts are USD billions unless noted. Plain decimal arithmetic is used throughout.
$rate = [decimal]0.0918
$shares = [decimal]0.441235889
$excessAssets = [decimal]7.0885
$startNwc = [decimal]-0.744
$startPpe = [decimal]2.059
$startNol = [decimal]5.500
$taxRate = [decimal]0.21
$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([string]$x) { return [decimal]$x }
function A([string]$csv) { return @($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a } return $b }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a } return $b }

$outcomes = @(
    [ordered]@{
        Id=1; Name='Dual platform'; Probability=(D '0.24'); G=(D '0.03'); Ronic=(D '0.15'); EventPeriod=0
        Covid=(A '1.90,1.85,1.80,1.78,1.76,1.75,1.76,1.78,1.80,1.82')
        Rsv=(A '0.18,0.25,0.32,0.38,0.43,0.48,0.52,0.55,0.58,0.60')
        Flu=(A '0.35,0.70,1.05,1.30,1.55,1.75,1.90,2.00,2.08,2.15')
        Intis=(A '0.10,0.45,1.05,1.70,2.40,3.00,3.45,3.75,3.95,4.10')
        New=(A '0.10,0.15,0.30,0.55,0.85,1.10,1.30,1.45,1.55,1.62')
        Other=(A '0.15,0.16,0.17,0.18,0.18,0.19,0.20,0.20,0.21,0.21')
        CogsPct=(A '0.305755,0.28,0.25,0.23,0.22,0.215,0.21,0.205,0.20,0.20')
        Rd=(A '1.95,1.85,1.80,1.75,1.70,1.65,1.80,2.00,2.18,2.25')
        Sga=(A '0.90,0.86,0.84,0.84,0.86,0.88,0.90,0.92,0.94,0.97')
        Sbc=(A '0.45,0.42,0.40,0.40,0.42,0.44,0.46,0.48,0.50,0.52')
        Da=(A '0.24,0.23,0.23,0.24,0.25,0.27,0.29,0.31,0.33,0.35')
        Capex=(A '0.25,0.30,0.36,0.43,0.50,0.55,0.58,0.60,0.62,0.64')
        NwcPct=(A '-0.12,-0.12,-0.12,-0.115,-0.11,-0.105,-0.10,-0.095,-0.09,-0.085')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0.045,0.045,0.045,0.045')
    },
    [ordered]@{
        Id=2; Name='Oncology franchise'; Probability=(D '0.30'); G=(D '0.03'); Ronic=(D '0.14'); EventPeriod=0
        Covid=(A '1.90,1.80,1.70,1.65,1.60,1.57,1.55,1.54,1.54,1.55')
        Rsv=(A '0.15,0.18,0.20,0.22,0.24,0.25,0.26,0.27,0.28,0.29')
        Flu=(A '0.35,0.55,0.70,0.80,0.85,0.88,0.90,0.92,0.94,0.96')
        Intis=(A '0.10,0.45,1.10,1.80,2.60,3.25,3.75,4.05,4.25,4.40')
        New=(A '0.10,0.10,0.10,0.12,0.14,0.16,0.18,0.20,0.22,0.24')
        Other=(A '0.15,0.16,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20')
        CogsPct=(A '0.320755,0.29,0.27,0.25,0.235,0.225,0.22,0.215,0.21,0.21')
        Rd=(A '1.95,1.85,1.80,1.75,1.70,1.65,1.60,1.58,1.58,1.60')
        Sga=(A '0.90,0.85,0.82,0.82,0.84,0.86,0.88,0.90,0.92,0.94')
        Sbc=(A '0.45,0.42,0.40,0.40,0.40,0.41,0.42,0.43,0.44,0.45')
        Da=(A '0.24,0.23,0.23,0.24,0.25,0.26,0.28,0.29,0.31,0.33')
        Capex=(A '0.25,0.28,0.33,0.38,0.43,0.47,0.50,0.52,0.54,0.56')
        NwcPct=(A '-0.12,-0.12,-0.12,-0.115,-0.11,-0.105,-0.10,-0.095,-0.09,-0.085')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0.045,0.045,0.045,0.045')
    },
    [ordered]@{
        Id=3; Name='Portfolio renewal'; Probability=(D '0.12'); G=(D '0.025'); Ronic=(D '0.075'); EventPeriod=0
        Covid=(A '1.90,1.82,1.73,1.66,1.60,1.55,1.51,1.47,1.44,1.42')
        Rsv=(A '0.15,0.18,0.21,0.24,0.27,0.29,0.31,0.33,0.34,0.35')
        Flu=(A '0.35,0.60,0.82,0.98,1.10,1.18,1.23,1.26,1.28,1.30')
        Intis=(A '0.10,0.25,0.50,0.70,0.80,0.85,0.85,0.82,0.78,0.75')
        New=(A '0.10,0.15,0.30,0.65,1.05,1.35,1.55,1.70,1.80,1.90')
        Other=(A '0.15,0.16,0.17,0.18,0.18,0.19,0.19,0.20,0.20,0.20')
        CogsPct=(A '0.309091,0.29,0.275,0.26,0.25,0.245,0.24,0.235,0.23,0.23')
        Rd=(A '1.95,1.80,1.70,1.65,1.60,1.55,1.50,1.48,1.48,1.46')
        Sga=(A '0.90,0.82,0.78,0.76,0.76,0.77,0.78,0.79,0.80,0.82')
        Sbc=(A '0.45,0.41,0.38,0.36,0.36,0.36,0.37,0.38,0.39,0.40')
        Da=(A '0.24,0.23,0.23,0.24,0.25,0.26,0.27,0.28,0.29,0.30')
        Capex=(A '0.25,0.27,0.30,0.34,0.37,0.40,0.42,0.44,0.46,0.48')
        NwcPct=(A '-0.12,-0.12,-0.115,-0.11,-0.105,-0.10,-0.095,-0.09,-0.085,-0.08')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0.045,0.045,0.045,0.045')
    },
    [ordered]@{
        Id=4; Name='Intismeran bridge'; Probability=(D '0.25'); G=(D '0.02'); Ronic=(D '0.07'); EventPeriod=0
        Covid=(A '1.90,1.80,1.70,1.62,1.55,1.50,1.46,1.43,1.41,1.40')
        Rsv=(A '0.15,0.17,0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.25')
        Flu=(A '0.35,0.50,0.60,0.68,0.75,0.80,0.84,0.87,0.90,0.93')
        Intis=(A '0.10,0.40,0.75,1.05,1.25,1.40,1.50,1.55,1.58,1.60')
        New=(A '0.10,0.09,0.08,0.07,0.06,0.05,0.05,0.05,0.05,0.05')
        Other=(A '0.15,0.16,0.16,0.17,0.17,0.18,0.18,0.19,0.19,0.20')
        CogsPct=(A '0.309091,0.30,0.29,0.28,0.27,0.265,0.26,0.255,0.25,0.25')
        Rd=(A '1.95,1.75,1.60,1.50,1.40,1.35,1.30,1.28,1.28,1.30')
        Sga=(A '0.90,0.80,0.74,0.70,0.68,0.66,0.65,0.64,0.64,0.65')
        Sbc=(A '0.45,0.41,0.38,0.36,0.35,0.34,0.33,0.33,0.33,0.33')
        Da=(A '0.24,0.23,0.23,0.23,0.24,0.24,0.25,0.25,0.26,0.26')
        Capex=(A '0.25,0.25,0.26,0.27,0.28,0.29,0.30,0.31,0.32,0.33')
        NwcPct=(A '-0.12,-0.12,-0.115,-0.11,-0.105,-0.10,-0.095,-0.09,-0.085,-0.08')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0.045,0.045,0.045,0.045')
    },
    [ordered]@{
        Id=5; Name='Solvent retrenchment'; Probability=(D '0.05'); G=(D '0.00'); Ronic=(D '0.0918'); EventPeriod=0
        Covid=(A '1.90,1.70,1.50,1.30,1.15,1.05,0.98,0.92,0.88,0.85')
        Rsv=(A '0.15,0.15,0.14,0.13,0.12,0.11,0.10,0.10,0.10,0.10')
        Flu=(A '0.35,0.45,0.52,0.58,0.62,0.65,0.67,0.68,0.69,0.70')
        Intis=(A '0,0,0,0,0,0,0,0,0,0')
        New=(A '0,0,0,0,0,0,0,0,0,0')
        Other=(A '0.15,0.14,0.13,0.12,0.12,0.11,0.11,0.10,0.10,0.10')
        CogsPct=(A '0.333333,0.33,0.35,0.36,0.37,0.37,0.36,0.35,0.34,0.34')
        Rd=(A '1.95,1.40,1.05,0.80,0.65,0.58,0.54,0.52,0.50,0.48')
        Sga=(A '0.90,0.70,0.58,0.48,0.42,0.39,0.37,0.36,0.34,0.33')
        Sbc=(A '0.45,0.35,0.28,0.23,0.20,0.18,0.17,0.16,0.15,0.14')
        Da=(A '0.24,0.22,0.20,0.18,0.16,0.15,0.14,0.13,0.12,0.12')
        Capex=(A '0.25,0.20,0.16,0.13,0.12,0.12,0.12,0.12,0.12,0.12')
        NwcPct=(A '-0.12,-0.11,-0.10,-0.09,-0.08,-0.07,-0.06,-0.05,-0.04,-0.04')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0.045,0.045,0.045,0.045')
    },
    [ordered]@{
        Id=6; Name='Capital restructuring'; Probability=(D '0.04'); G=(D '0.00'); Ronic=(D '0.0918'); EventPeriod=6
        Covid=(A '1.90,1.65,1.35,1.10,0.85,0.60,0,0,0,0')
        Rsv=(A '0.15,0.13,0.10,0.08,0.05,0.03,0,0,0,0')
        Flu=(A '0.35,0.42,0.45,0.42,0.35,0.25,0,0,0,0')
        Intis=(A '0,0,0,0,0,0,0,0,0,0')
        New=(A '0,0,0,0,0,0,0,0,0,0')
        Other=(A '0.15,0.13,0.11,0.09,0.07,0.05,0,0,0,0')
        CogsPct=(A '0.333333,0.36,0.40,0.45,0.50,0.55,0,0,0,0')
        Rd=(A '1.95,1.70,1.50,1.30,1.10,0.90,0,0,0,0')
        Sga=(A '0.90,0.80,0.72,0.65,0.58,0.50,0,0,0,0')
        Sbc=(A '0.45,0.40,0.35,0.30,0.25,0.20,0,0,0,0')
        Da=(A '0.24,0.22,0.20,0.18,0.16,0.14,0,0,0,0')
        Capex=(A '0.25,0.22,0.20,0.18,0.16,0.14,0,0,0,0')
        NwcPct=(A '-0.12,-0.10,-0.08,-0.06,-0.04,-0.02,0,0,0,0')
        Interest=(A '0.060,0.060,0.060,0.060,0.050,0.045,0,0,0,0')
    }
)

function Calculate-Schedule($o, [bool]$holdFade) {
    $rows = @()
    $prevNwc = $startNwc
    $ppe = $startPpe
    $otherAsset = [decimal]0
    $nol = $startNol
    $discountFactor = [decimal]1
    $pvFlows = [decimal]0
    $activePeriods = 10
    if ($o.EventPeriod -gt 0) { $activePeriods = $o.EventPeriod }

    $rev6 = [decimal]0
    foreach ($s in @('Covid','Rsv','Flu','Intis','New','Other')) { $rev6 += $o[$s][5] }
    $held = [ordered]@{}
    foreach ($field in @('Rd','Sga','Sbc','Da','Capex')) { $held[$field] = $o[$field][5] / $rev6 }
    $held['CogsPct'] = $o.CogsPct[5]
    $held['NwcPct'] = $o.NwcPct[5]

    for ($i=0; $i -lt $activePeriods; $i++) {
        $revenue = [decimal]0
        foreach ($s in @('Covid','Rsv','Flu','Intis','New','Other')) { $revenue += $o[$s][$i] }
        $cogsPct = $o.CogsPct[$i]
        $rd = $o.Rd[$i]; $sga = $o.Sga[$i]; $sbc = $o.Sbc[$i]; $da = $o.Da[$i]; $capex = $o.Capex[$i]; $nwcPct = $o.NwcPct[$i]
        if ($holdFade -and $i -ge 6) {
            $cogsPct = $held.CogsPct; $rd = $revenue*$held.Rd; $sga = $revenue*$held.Sga
            $sbc = $revenue*$held.Sbc; $da = $revenue*$held.Da; $capex = $revenue*$held.Capex; $nwcPct = $held.NwcPct
        }
        $cashCogs = $revenue * $cogsPct
        $ebit = $revenue - $cashCogs - $rd - $sga - $sbc - $da
        $pretax = $ebit - $o.Interest[$i]
        $tax = [decimal]0
        if ($pretax -le 0) {
            $nol += -$pretax
        } else {
            $maxUse = $pretax * (D '0.80')
            $nolUse = MinD $nol $maxUse
            $tax = ($pretax - $nolUse) * $taxRate
            $nol -= $nolUse
        }
        $netIncome = $pretax - $tax
        $nwc = $revenue * $nwcPct
        $wcInvestment = $nwc - $prevNwc
        $ppe = $ppe + $capex - $da
        $nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ([decimal]1-$taxRate) }
        $otherReinvestment = [decimal]0
        if (($i -ge 6) -and ($o.G -gt 0)) {
            $ramp = (D '0.25') * ([decimal]($i-5))
            $reinvestmentRate = $o.G / $o.Ronic
            $targetTotal = $nopat * $reinvestmentRate * $ramp
            $identified = ($capex - $da) + $wcInvestment
            $otherReinvestment = MaxD ([decimal]0) ($targetTotal - $identified)
        }
        $otherAsset += $otherReinvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $discountFactor *= ([decimal]1+$rate)
        $pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        $investedCapital = $ppe + $nwc + $otherAsset
        $rows += [pscustomobject]@{
            T=$i+1; End=$periodEnds[$i]; Covid=$o.Covid[$i]; RSV=$o.Rsv[$i]; Flu=$o.Flu[$i]; Intis=$o.Intis[$i]; New=$o.New[$i]; Other=$o.Other[$i]
            Revenue=$revenue; CashCOGS=$cashCogs; RD=$rd; SGA=$sga; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$o.Interest[$i]; Tax=$tax; NI=$netIncome
            NWC=$nwc; WCInv=$wcInvestment; Capex=$capex; OtherReinv=$otherReinvestment; OwnerCash=$ownerCash; PPE=$ppe; OtherAsset=$otherAsset; IC=$investedCapital
            NOL=$nol; DF=$discountFactor; PV=$pv; NOPAT=$nopat
        }
        $prevNwc = $nwc
    }

    $tv = [decimal]0; $tvPv = [decimal]0; $terminalOcf = [decimal]0
    if ($o.EventPeriod -eq 0) {
        $last = $rows[-1]
        $terminalTax = [decimal]0
        if (($last.EBIT - $last.Interest) -gt 0) { $terminalTax = ($last.EBIT - $last.Interest) * $taxRate }
        $terminalNi = ($last.EBIT - $last.Interest) - $terminalTax
        $terminalOcf = $terminalNi + $last.DA - $last.Capex - $last.WCInv - $last.OtherReinv
        $tv = ($terminalOcf * ([decimal]1+$o.G)) / ($rate-$o.G)
        $tvPv = $tv / $last.DF
    }
    $unfloored = $pvFlows + $tvPv + $excessAssets
    $equity = MaxD ([decimal]0) $unfloored
    $perShare = $equity / $shares
    return [pscustomobject]@{ Rows=$rows; PVFlows=$pvFlows; TV=$tv; TVPV=$tvPv; TerminalOCF=$terminalOcf; Unfloored=$unfloored; Equity=$equity; PerShare=$perShare }
}

function Value-AtRate($result, $o, [decimal]$testRate) {
    $pv = [decimal]0; $f=[decimal]1
    foreach ($row in $result.Rows) { $f *= ([decimal]1+$testRate); $pv += $row.OwnerCash/$f }
    if ($o.EventPeriod -eq 0) {
        $tv=($result.TerminalOCF*([decimal]1+$o.G))/($testRate-$o.G)
        $pv += $tv/$f
    }
    $unfloored=$pv+$excessAssets
    return (MaxD ([decimal]0) $unfloored)/$shares
}

function F2([decimal]$x) { return $x.ToString('0.00') }
function F3([decimal]$x) { return $x.ToString('0.000') }
function P1([decimal]$x) { return ($x*[decimal]100).ToString('0.0') + '%' }

$all = @()
$weighted=[decimal]0
foreach ($o in $outcomes) {
    $base=Calculate-Schedule $o $false
    $held=Calculate-Schedule $o $true
    $low=Value-AtRate $base $o ($rate-(D '0.01'))
    $high=Value-AtRate $base $o ($rate+(D '0.01'))
    $weighted += $o.Probability*$base.PerShare
    $all += [pscustomobject]@{ O=$o; Base=$base; Held=$held; LowRate=$low; HighRate=$high }
}

Write-Output ('CHECK probability=' + (F3 (($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum)) + ' weighted=' + (F2 $weighted))
foreach ($x in $all) {
    $o=$x.O; $b=$x.Base
    Write-Output ('OUTCOME ' + $o.Id + '|' + $o.Name + '|p=' + (P1 $o.Probability) + '|value=' + (F2 $b.PerShare) + '|unfloored=' + (F2 $b.Unfloored) + '|PVflows=' + (F2 $b.PVFlows) + '|TVPV=' + (F2 $b.TVPV) + '|held=' + (F2 $x.Held.PerShare) + '|r-100=' + (F2 $x.LowRate) + '|r+100=' + (F2 $x.HighRate))
    Write-Output 'T|End|Covid|RSV|FluCombo|Intis|New|Other|Revenue|CashCOGS|RD|SGA|SBC|DA|EBIT|Interest|Tax|NI|NWC|WCInv|Capex|OtherReinv|OwnerCash|PPE|IC|NOL|DF|PV'
    foreach ($row in $b.Rows) {
        Write-Output (($row.T,$row.End,(F2 $row.Covid),(F2 $row.RSV),(F2 $row.Flu),(F2 $row.Intis),(F2 $row.New),(F2 $row.Other),(F2 $row.Revenue),(F2 $row.CashCOGS),(F2 $row.RD),(F2 $row.SGA),(F2 $row.SBC),(F2 $row.DA),(F2 $row.EBIT),(F2 $row.Interest),(F2 $row.Tax),(F2 $row.NI),(F2 $row.NWC),(F2 $row.WCInv),(F2 $row.Capex),(F2 $row.OtherReinv),(F2 $row.OwnerCash),(F2 $row.PPE),(F2 $row.IC),(F2 $row.NOL),(F3 $row.DF),(F2 $row.PV)) -join '|')
    }
    if ($o.EventPeriod -eq 0) {
        $r9=$b.Rows[-2]; $r10=$b.Rows[-1]
        $incrementalRonic=($r10.NOPAT-$r9.NOPAT)/(($r10.Capex-$r10.DA)+$r10.WCInv+$r10.OtherReinv)
        Write-Output ('TERMINAL|g='+(P1 $o.G)+'|reinvRate='+(P1 ($o.G/$o.Ronic))+'|g/reinv='+(P1 $o.Ronic)+'|balanceRONIC='+(P1 $incrementalRonic)+'|terminalOCF='+(F2 $b.TerminalOCF)+'|TV='+(F2 $b.TV))
    } else {
        Write-Output 'TERMINAL|restructuring at P6|common recovery=0.00'
    }
}
