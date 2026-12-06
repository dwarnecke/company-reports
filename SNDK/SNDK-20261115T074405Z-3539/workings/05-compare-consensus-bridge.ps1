$ErrorActionPreference = 'Stop'

# SNDK stage 05 comparison calculations. Monetary amounts are USD millions;
# per-share values use the run's 151 million pre-split diluted share count.
# Consensus inputs are the S&P Global analyst-consensus series displayed by
# Simply Wall St on 2026-11-15. The inputs are fiscal-year revenue and net
# income/"earnings"; EPS below is deliberately recomputed on 151 million shares.

function Dec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function F6([decimal]$x) { '{0:F6}' -f $x }
function F2([decimal]$x) { '{0:F2}' -f $x }

# Known-value checks required before material calculations.
$known = Dec '1'
1..3 | ForEach-Object { $known *= Dec '1.10' }
if ($known -ne (Dec '1.331')) { throw 'Repeated-decimal test failed' }
if ((Dec '100')/(Dec '4') -ne (Dec '25')) { throw 'Decimal division test failed' }

# Load the independently rebuilt, refute-corrected schedules and suppress their
# report output. This supplies $final, $r, $g, $shares and $excessAssets.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Fiscal consensus inputs as displayed on 2026-11-15.
$fy27Revenue = Dec '49574'
$fy27NetIncome = Dec '34822'
$fy28Revenue = Dec '61324'
$fy28NetIncome = Dec '40605'
$fy29Revenue = Dec '60287'
$fy29NetIncome = Dec '39578'

# Q1 FY2027 was reported before the 2026-11-15 valuation date and therefore is
# removed before allocating the rest of FY2027 to the future period.
$q1Revenue = Dec '11031'
$q1NetIncome = Dec '8101'

$valuationDate = Get-Date '2026-11-15'
$futureStart = $valuationDate.AddDays(1)
$fy27StartAfterQ1 = Get-Date '2026-10-03'
$fy27EndExclusive = Get-Date '2027-07-03'
$fy28Start = Get-Date '2027-07-03'
$fy28EndExclusive = Get-Date '2028-07-01'
$fy29Start = Get-Date '2028-07-01'
$fy29EndExclusive = Get-Date '2029-06-30'
$p1EndExclusive = Get-Date '2027-11-16'
$p2EndExclusive = Get-Date '2028-11-16'

$fy27RemainingDays = [decimal](($fy27EndExclusive-$fy27StartAfterQ1).Days)
$p1Fy27Days = [decimal](($fy27EndExclusive-$futureStart).Days)
$fy28Days = [decimal](($fy28EndExclusive-$fy28Start).Days)
$p1Fy28Days = [decimal](($p1EndExclusive-$fy28Start).Days)
$p2Fy28Days = [decimal](($fy28EndExclusive-$p1EndExclusive).Days)
$fy29Days = [decimal](($fy29EndExclusive-$fy29Start).Days)
$p2Fy29Days = [decimal](($p2EndExclusive-$fy29Start).Days)

if (($p1Fy27Days+$p1Fy28Days) -ne (Dec '365')) { throw 'Period 1 day allocation failed' }
if (($p2Fy28Days+$p2Fy29Days) -ne (Dec '366')) { throw 'Period 2 day allocation failed' }

$consensusP1Revenue = ($fy27Revenue-$q1Revenue)*$p1Fy27Days/$fy27RemainingDays + $fy28Revenue*$p1Fy28Days/$fy28Days
$consensusP1NI = ($fy27NetIncome-$q1NetIncome)*$p1Fy27Days/$fy27RemainingDays + $fy28NetIncome*$p1Fy28Days/$fy28Days
$consensusP2Revenue = $fy28Revenue*$p2Fy28Days/$fy28Days + $fy29Revenue*$p2Fy29Days/$fy29Days
$consensusP2NI = $fy28NetIncome*$p2Fy28Days/$fy28Days + $fy29NetIncome*$p2Fy29Days/$fy29Days

$weightedP1Revenue = Dec '0'; $weightedP1NI = Dec '0'
$weightedP2Revenue = Dec '0'; $weightedP2NI = Dec '0'
foreach ($x in $final) {
    $weightedP1Revenue += $x.P*$x.Rows[0].Revenue
    $weightedP1NI += $x.P*$x.Rows[0].NI
    $weightedP2Revenue += $x.P*$x.Rows[1].Revenue
    $weightedP2NI += $x.P*$x.Rows[1].NI
}
$o2 = $final | Where-Object ID -eq 'O2'

# Gap convention: consensus minus O2. No separately quantified basis item is
# identifiable in the aggregator data, so the arithmetic basis is zero and the
# residual is explicitly labelled "margin plus any undisclosed basis".
$gap1 = $consensusP1NI-$o2.Rows[0].NI
$scale1 = ($consensusP1Revenue-$o2.Rows[0].Revenue)*($o2.Rows[0].NI/$o2.Rows[0].Revenue)
$residual1 = $gap1-$scale1
$gap2 = $consensusP2NI-$o2.Rows[1].NI
$scale2 = ($consensusP2Revenue-$o2.Rows[1].Revenue)*($o2.Rows[1].NI/$o2.Rows[1].Revenue)
$residual2 = $gap2-$scale2

Write-Output ("DAYS|FY27_remaining={0}|P1_FY27={1}|FY28={2}|P1_FY28={3}|P2_FY28={4}|FY29={5}|P2_FY29={6}" -f $fy27RemainingDays,$p1Fy27Days,$fy28Days,$p1Fy28Days,$p2Fy28Days,$fy29Days,$p2Fy29Days)
Write-Output ("CONSENSUS|P1|revenue={0}|NI={1}|EPS={2}" -f (F6 $consensusP1Revenue),(F6 $consensusP1NI),(F6 ($consensusP1NI/$shares)))
Write-Output ("MODEL_WEIGHTED|P1|revenue={0}|NI={1}|EPS={2}" -f (F6 $weightedP1Revenue),(F6 $weightedP1NI),(F6 ($weightedP1NI/$shares)))
Write-Output ("MODEL_O2|P1|revenue={0}|NI={1}|EPS={2}|net_margin={3}" -f (F6 $o2.Rows[0].Revenue),(F6 $o2.Rows[0].NI),(F6 ($o2.Rows[0].NI/$shares)),(F6 ($o2.Rows[0].NI/$o2.Rows[0].Revenue)))
Write-Output ("GAP|P1|NI={0}|basis_identified=0|scale={1}|residual_margin_plus_unknown_basis={2}|check={3}" -f (F6 $gap1),(F6 $scale1),(F6 $residual1),(F6 ($scale1+$residual1)))
Write-Output ("CONSENSUS|P2|revenue={0}|NI={1}|EPS={2}" -f (F6 $consensusP2Revenue),(F6 $consensusP2NI),(F6 ($consensusP2NI/$shares)))
Write-Output ("MODEL_WEIGHTED|P2|revenue={0}|NI={1}|EPS={2}" -f (F6 $weightedP2Revenue),(F6 $weightedP2NI),(F6 ($weightedP2NI/$shares)))
Write-Output ("MODEL_O2|P2|revenue={0}|NI={1}|EPS={2}|net_margin={3}" -f (F6 $o2.Rows[1].Revenue),(F6 $o2.Rows[1].NI),(F6 ($o2.Rows[1].NI/$shares)),(F6 ($o2.Rows[1].NI/$o2.Rows[1].Revenue)))
Write-Output ("GAP|P2|NI={0}|basis_identified=0|scale={1}|residual_margin_plus_unknown_basis={2}|check={3}" -f (F6 $gap2),(F6 $scale2),(F6 $residual2),(F6 ($scale2+$residual2)))

# Morningstar method diagnostics: one disclosed convention at a time, always
# starting from the corrected run rather than chaining the changes.
$morningstarRate = Dec '0.107'
$morningstarShares = Dec '141'
$morningstarCash = Dec '4762'
$morningstarTerminalRONC = Dec '0.107'
$baseWeighted = Dec '0'
$rateWeighted = Dec '0'
$sharesWeighted = Dec '0'
$cashWeighted = Dec '0'
$terminalRoncWeighted = Dec '0'
$horizon15Weighted = Dec '0'

function ValueWithTerminalCash([object]$x,[decimal]$terminalCash) {
    return ($x.PVExplicit+($terminalCash/($r-$g))/$x.Rows[9].DF+$excessAssets)/$shares
}

function ValueAtFifteenYears([object]$x) {
    $pv = $x.PVExplicit
    $factor = $x.Rows[9].DF
    $cash = $x.TerminalOCF
    foreach ($year in 11..15) {
        $factor *= (Dec '1')+$r
        $pv += $cash/$factor
        $cash *= (Dec '1')+$g
    }
    $tv15 = $cash/($r-$g)
    return ($pv+$tv15/$factor+$excessAssets)/$shares
}

foreach ($x in $final) {
    $baseWeighted += $x.P*$x.Value
    $rateWeighted += $x.P*(ValueAtRate $x $morningstarRate)
    $sharesWeighted += $x.P*($x.Value*$shares/$morningstarShares)
    $cashWeighted += $x.P*($x.Value+($morningstarCash-$excessAssets)/$shares)
    $targetTerminalCash = $x.TerminalNOPAT*((Dec '1')-$g/$morningstarTerminalRONC)
    $terminalRoncWeighted += $x.P*(ValueWithTerminalCash $x $targetTerminalCash)
    $horizon15Weighted += $x.P*(ValueAtFifteenYears $x)
    Write-Output ("OUTCOME_BRIDGE|{0}|rate_effect={1}|shares_effect={2}|cash_effect={3}|terminal_RONC_effect={4}|horizon15_effect={5}" -f $x.ID,(F6 ((ValueAtRate $x $morningstarRate)-$x.Value)),(F6 (($x.Value*$shares/$morningstarShares)-$x.Value)),(F6 (($morningstarCash-$excessAssets)/$shares)),(F6 ((ValueWithTerminalCash $x $targetTerminalCash)-$x.Value)),(F6 ((ValueAtFifteenYears $x)-$x.Value)))
}
Write-Output ("BASE_WEIGHTED|{0}" -f (F6 $baseWeighted))
Write-Output ("BRIDGE_WEIGHTED|rate_10.7={0}|effect={1}" -f (F6 $rateWeighted),(F6 ($rateWeighted-$baseWeighted)))
Write-Output ("BRIDGE_WEIGHTED|shares_141={0}|effect={1}" -f (F6 $sharesWeighted),(F6 ($sharesWeighted-$baseWeighted)))
Write-Output ("BRIDGE_WEIGHTED|cash_4762={0}|effect={1}" -f (F6 $cashWeighted),(F6 ($cashWeighted-$baseWeighted)))
Write-Output ("BRIDGE_WEIGHTED|terminal_RONC_10.7={0}|effect={1}" -f (F6 $terminalRoncWeighted),(F6 ($terminalRoncWeighted-$baseWeighted)))
Write-Output ("BRIDGE_WEIGHTED|horizon_15_stabilized={0}|effect={1}" -f (F6 $horizon15Weighted),(F6 ($horizon15Weighted-$baseWeighted)))
