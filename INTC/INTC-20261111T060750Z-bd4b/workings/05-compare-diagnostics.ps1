$ErrorActionPreference = 'Stop'

# Intel compare-stage diagnostics. USD millions except per-share values.
# Reuses the independently rebuilt outcome schedules from 04-refute-recompute.ps1.
# Outside inputs were retrieved 2026-11-11 CST:
# - Backpack Securities quarterly consensus: Q4 2026 through Q3 2028.
# - QDD Research FY2028 consensus, used only to derive Q4 2028.
# - Morningstar report dated 2026-01-22: 9.0% cost of equity, 8.5% WACC,
#   10-year perpetuity, 4,856m projected diluted shares, no-moat rating.
# - Equity-Pulse report dated 2026-11-02: 12.8% cost of equity, 11.4% WACC,
#   five-year explicit DCF, 3.0% terminal growth, 15% terminal RONC,
#   12x exit EBITDA cross-check, and 5,315m shares.

function D5([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function R2C([decimal]$x) { [decimal]::Round($x, 2) }
function R4C([decimal]$x) { [decimal]::Round($x, 4) }
if (((D5 '11') * (D5 '13')) -ne (D5 '143')) { throw 'Decimal arithmetic smoke test failed' }

# Load the refute-stage independent schedules without repeating their printed audit.
$null = . .\04-refute-recompute.ps1

# Consensus inputs. Backpack's actual Q3 EPS equals Intel's non-GAAP EPS, so its
# forward EPS series is treated as adjusted/non-GAAP, not GAAP.
$q4_2026_rev = D5 '15650'; $q4_2026_eps = D5 '.26'
$q1_2027_rev = D5 '15410'; $q1_2027_eps = D5 '.27'
$q2_2027_rev = D5 '16410'; $q2_2027_eps = D5 '.37'
$q3_2027_rev = D5 '17960'; $q3_2027_eps = D5 '.51'
$q4_2027_rev = D5 '19180'; $q4_2027_eps = D5 '.61'
$q1_2028_rev = D5 '19350'; $q1_2028_eps = D5 '.61'
$q2_2028_rev = D5 '20440'; $q2_2028_eps = D5 '.70'
$q3_2028_rev = D5 '21800'; $q3_2028_eps = D5 '.81'
$fy2028_rev = D5 '84236'; $fy2028_eps = D5 '3.04'
$q4_2028_rev = $fy2028_rev - $q1_2028_rev - $q2_2028_rev - $q3_2028_rev
$q4_2028_eps = $fy2028_eps - $q1_2028_eps - $q2_2028_eps - $q3_2028_eps

# November 11-to-November 11 rebase: 46/91 of the opening Q4, three full
# quarters, and 46/91 of the closing Q4. P2 starts with the remaining 45/91.
$openingStub = (D5 '46') / (D5 '91'); $closingStub = $openingStub
$remainingStub = (D5 '45') / (D5 '91')
$consP1Rev = $openingStub*$q4_2026_rev + $q1_2027_rev + $q2_2027_rev + $q3_2027_rev + $closingStub*$q4_2027_rev
$consP1EPS = $openingStub*$q4_2026_eps + $q1_2027_eps + $q2_2027_eps + $q3_2027_eps + $closingStub*$q4_2027_eps
$consP2Rev = $remainingStub*$q4_2027_rev + $q1_2028_rev + $q2_2028_rev + $q3_2028_rev + $closingStub*$q4_2028_rev
$consP2EPS = $remainingStub*$q4_2027_eps + $q1_2028_eps + $q2_2028_eps + $q3_2028_eps + $closingStub*$q4_2028_eps
$consP1NI = $consP1EPS*$correctedShares; $consP2NI = $consP2EPS*$correctedShares

$weightedP1Rev=D5 '0';$weightedP1NI=D5 '0';$weightedP2Rev=D5 '0';$weightedP2NI=D5 '0'
foreach($c in $cfgs){
    $m=$audit[$c.ID].Model; $p=$probs[$c.ID]
    $weightedP1Rev += $p*$m.Rows[0].Revenue; $weightedP1NI += $p*$m.Rows[0].NI
    $weightedP2Rev += $p*$m.Rows[1].Revenue; $weightedP2NI += $p*$m.Rows[1].NI
}
$o2P1=$audit.O2.Model.Rows[0];$o2P2=$audit.O2.Model.Rows[1]

# Gap decomposition against O2. The only quantified basis item is modeled SBC,
# because Intel's definition and Backpack's Q3 actual establish that consensus
# excludes SBC. Remaining non-GAAP/GAAP basis differences stay in margin/residual.
$o2P1SBC=D5 '2452';$o2P2SBC=D5 '2398.56'
$p1Basis=$o2P1SBC*((D5 '1')-(D5 '.31'))
$p2Basis=$o2P2SBC*((D5 '1')-(D5 '.10'))
$p1Gap=$consP1NI-$o2P1.NI;$p2Gap=$consP2NI-$o2P2.NI
$p1Scale=($consP1Rev-$o2P1.Revenue)*($o2P1.NI/$o2P1.Revenue)
$p2Scale=($consP2Rev-$o2P2.Revenue)*($o2P2.NI/$o2P2.Revenue)
$p1Margin=$p1Gap-$p1Basis-$p1Scale;$p2Margin=$p2Gap-$p2Basis-$p2Scale

function ValueAtRate([pscustomobject]$m,[pscustomobject]$c,[decimal]$rate,[decimal]$shares){
    $pv=D5 '0';foreach($x in $m.Rows){$pv += $x.OCF/(DF $rate $x.P)}
    $pvTV=D5 '0';if($null -ne $m.Terminal){$pvTV=($m.Terminal.OCF/($rate-$c.G))/(DF $rate 10)}
    ($pv+$pvTV+$excessAssets)/$shares
}

function TerminalWithRONC([pscustomobject]$m,[pscustomobject]$c,[decimal]$ronc,[decimal]$rate,[decimal]$shares){
    $pv=D5 '0';foreach($x in $m.Rows){$pv += $x.OCF/(DF $rate $x.P)}
    $pvTV=D5 '0'
    if($null -ne $m.Terminal){
        $netInv=if($c.G -eq 0){D5 '0'}else{$m.Terminal.NOPAT*$c.G/$ronc}
        $borrow=$L*$netInv
        $terminalOCF=$m.Terminal.NI-$netInv+$borrow
        $pvTV=($terminalOCF/($rate-$c.G))/(DF $rate 10)
    }
    ($pv+$pvTV+$excessAssets)/$shares
}

function TerminalWithGrowth([pscustomobject]$m,[pscustomobject]$c,[decimal]$g,[decimal]$rate,[decimal]$shares){
    $pv=D5 '0';foreach($x in $m.Rows){$pv += $x.OCF/(DF $rate $x.P)}
    $pvTV=D5 '0'
    if($null -ne $m.Terminal){
        $x=$m.Rows[9];$rev=$x.Revenue*((D5 '1')+$g);$oi=$rev*$c.OM[9]
        $interest=$x.Debt*$c.Interest[9];$pretax=$oi-$interest
        $tax=if($pretax -gt 0){$pretax*$c.Tax[9]}else{D5 '0'}
        $ni=$pretax-$tax-$c.NCI[9]*((D5 '1')+$g)
        $da=$rev*$c.DA[9];$capex=$rev*$c.Capex[9];$wc=$rev*$c.WC[9]
        $netInv=$capex-$da+$wc;$borrow=$L*$netInv;$terminalOCF=$ni-$netInv+$borrow
        $pvTV=($terminalOCF/($rate-$g))/(DF $rate 10)
    }
    ($pv+$pvTV+$excessAssets)/$shares
}

function ValueAtFiveYears([pscustomobject]$m,[pscustomobject]$c,[decimal]$rate,[decimal]$shares){
    $pv=D5 '0';foreach($x in $m.Rows | Where-Object {$_.P -le 5}){$pv += $x.OCF/(DF $rate $x.P)}
    $pvTV=D5 '0'
    if($c.EventPeriod -eq 0){
        $x=$m.Rows[4];$g=$c.G;$rev=$x.Revenue*((D5 '1')+$g);$oi=$rev*$c.OM[4]
        $interest=$x.Debt*$c.Interest[4];$pretax=$oi-$interest
        $tax=if($pretax -gt 0){$pretax*$c.Tax[4]}else{D5 '0'}
        $ni=$pretax-$tax-$c.NCI[4]*((D5 '1')+$g)
        $da=$rev*$c.DA[4];$capex=$rev*$c.Capex[4];$wc=$rev*$c.WC[4]
        $netInv=$capex-$da+$wc;$borrow=$L*$netInv;$terminalOCF=$ni-$netInv+$borrow
        $pvTV=($terminalOCF/($rate-$g))/(DF $rate 5)
    }
    ($pv+$pvTV+$excessAssets)/$shares
}

function ValueAtFiveYearExit([pscustomobject]$m,[pscustomobject]$c,[decimal]$multiple,[decimal]$rate,[decimal]$shares){
    $pv=D5 '0';foreach($x in $m.Rows | Where-Object {$_.P -le 5}){$pv += $x.OCF/(DF $rate $x.P)}
    $terminalEquity=D5 '0'
    if($c.EventPeriod -eq 0){
        $x=$m.Rows[4];$ebitda=$x.OI+$x.DA
        $terminalEquity=$multiple*$ebitda-$x.Debt-$openingNCI
    }
    ($pv+$terminalEquity/(DF $rate 5)+$excessAssets)/$shares
}

$baseWeighted=D5 '0';$morningRateWeighted=D5 '0';$morningRONCWeighted=D5 '0';$morningSharesWeighted=D5 '0'
$epRateWeighted=D5 '0';$epHorizonWeighted=D5 '0';$epGrowthWeighted=D5 '0';$epRONCWeighted=D5 '0';$epSharesWeighted=D5 '0';$epExitWeighted=D5 '0'
foreach($c in $cfgs){
    $m=$audit[$c.ID].Model;$p=$probs[$c.ID]
    $base=ValueAtRate $m $c $r $correctedShares
    $baseWeighted += $p*$base
    $morningRateWeighted += $p*(ValueAtRate $m $c (D5 '.09') $correctedShares)
    $morningRONCWeighted += $p*(TerminalWithRONC $m $c (D5 '.085') $r $correctedShares)
    $morningSharesWeighted += $p*(ValueAtRate $m $c $r (D5 '4856'))
    $epRateWeighted += $p*(ValueAtRate $m $c (D5 '.128') $correctedShares)
    $epHorizonWeighted += $p*(ValueAtFiveYears $m $c $r $correctedShares)
    $epGrowthWeighted += $p*(TerminalWithGrowth $m $c (D5 '.03') $r $correctedShares)
    $epRONCWeighted += $p*(TerminalWithRONC $m $c (D5 '.15') $r $correctedShares)
    $epSharesWeighted += $p*(ValueAtRate $m $c $r (D5 '5315'))
    $epExitWeighted += $p*(ValueAtFiveYearExit $m $c (D5 '12') $r $correctedShares)
}

Write-Output 'CONSENSUS REBASE'
Write-Output ("Derived Q4 2028 revenue {0}; EPS {1}" -f (R2C $q4_2028_rev),(R4C $q4_2028_eps))
Write-Output ("P1 consensus revenue {0}; adjusted NI {1}; adjusted EPS {2}" -f (R2C $consP1Rev),(R2C $consP1NI),(R4C $consP1EPS))
Write-Output ("P2 consensus revenue {0}; adjusted NI {1}; adjusted EPS {2}" -f (R2C $consP2Rev),(R2C $consP2NI),(R4C $consP2EPS))
Write-Output ("P1 weighted model revenue {0}; GAAP NI {1}; EPS {2}; O2 revenue {3}; NI {4}; EPS {5}" -f (R2C $weightedP1Rev),(R2C $weightedP1NI),(R4C ($weightedP1NI/$correctedShares)),(R2C $o2P1.Revenue),(R2C $o2P1.NI),(R4C ($o2P1.NI/$correctedShares)))
Write-Output ("P2 weighted model revenue {0}; GAAP NI {1}; EPS {2}; O2 revenue {3}; NI {4}; EPS {5}" -f (R2C $weightedP2Rev),(R2C $weightedP2NI),(R4C ($weightedP2NI/$correctedShares)),(R2C $o2P2.Revenue),(R2C $o2P2.NI),(R4C ($o2P2.NI/$correctedShares)))
Write-Output 'O2 NET-INCOME GAP'
Write-Output ("P1 gap {0}; quantified SBC basis {1}; scale {2}; margin/residual {3}; check {4}" -f (R2C $p1Gap),(R2C $p1Basis),(R2C $p1Scale),(R2C $p1Margin),(R2C ($p1Basis+$p1Scale+$p1Margin)))
Write-Output ("P2 gap {0}; quantified SBC basis {1}; scale {2}; margin/residual {3}; check {4}" -f (R2C $p2Gap),(R2C $p2Basis),(R2C $p2Scale),(R2C $p2Margin),(R2C ($p2Basis+$p2Scale+$p2Margin)))
Write-Output 'OUTSIDE METHOD BRIDGES (each change independently from base)'
Write-Output ("Base weighted value {0}" -f (R4C $baseWeighted))
Write-Output ("Morningstar cost of equity 9.0: value {0}; effect {1}" -f (R4C $morningRateWeighted),(R4C ($morningRateWeighted-$baseWeighted)))
Write-Output ("Morningstar terminal RONC 8.5: value {0}; effect {1}" -f (R4C $morningRONCWeighted),(R4C ($morningRONCWeighted-$baseWeighted)))
Write-Output ("Morningstar shares 4856: value {0}; effect {1}" -f (R4C $morningSharesWeighted),(R4C ($morningSharesWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse cost of equity 12.8: value {0}; effect {1}" -f (R4C $epRateWeighted),(R4C ($epRateWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse 5-year horizon: value {0}; effect {1}" -f (R4C $epHorizonWeighted),(R4C ($epHorizonWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse terminal growth 3.0: value {0}; effect {1}" -f (R4C $epGrowthWeighted),(R4C ($epGrowthWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse terminal RONC 15: value {0}; effect {1}" -f (R4C $epRONCWeighted),(R4C ($epRONCWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse shares 5315: value {0}; effect {1}" -f (R4C $epSharesWeighted),(R4C ($epSharesWeighted-$baseWeighted)))
Write-Output ("Equity-Pulse 12x P5 EBITDA exit: value {0}; effect {1}" -f (R4C $epExitWeighted),(R4C ($epExitWeighted-$baseWeighted)))
Write-Output 'OUTSIDE VALUES REBASED ONLY FOR SHARE COUNT'
$morningFVE=D5 '32';$morningReportShares=D5 '4856'
$equityPulseFVE=D5 '37.04';$equityPulseDCF=D5 '31.31';$equityPulseReportShares=D5 '5315'
Write-Output ("Morningstar 32.00 at 4856 shares -> {0} at 5440 shares" -f (R4C ($morningFVE*$morningReportShares/$correctedShares)))
Write-Output ("Equity-Pulse blended 37.04 at 5315 shares -> {0} at 5440 shares" -f (R4C ($equityPulseFVE*$equityPulseReportShares/$correctedShares)))
Write-Output ("Equity-Pulse DCF 31.31 at 5315 shares -> {0} at 5440 shares" -f (R4C ($equityPulseDCF*$equityPulseReportShares/$correctedShares)))
