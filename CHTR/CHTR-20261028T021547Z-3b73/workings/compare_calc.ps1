param()
$ErrorActionPreference = 'Stop'

# Compare-stage calculations.  Dollars are billions and shares are millions.
# Import the refute-stage rebuild without printing its audit trail.
$null = . "$PSScriptRoot\refute_calc.ps1"

$ids = @('O1','O2','O3','O4','O5')
$baseRate = $R
$baseWeighted = [decimal]0
$base = @{}

foreach ($id in $ids) {
    $o = Rebuild-Outcome -Id $id @correctedArgs
    $base[$id] = $o
    $p = (Get-Config $id).Probability
    $baseWeighted = $baseWeighted + $p * $o.PerShare
    foreach ($i in @(0,1)) {
        $row = $o.Rows[$i]
        $eps = $row.NetIncome / ($CorrectedShares / [decimal]1000)
        Write-Output ("MODEL_EARNINGS|{0}|P{1}|NetIncome={2:F6}|EPS={3:F6}" -f $id,($i+1),$row.NetIncome,$eps)
    }
}

foreach ($i in @(0,1)) {
    $weightedNi = [decimal]0
    foreach ($id in $ids) {
        $weightedNi = $weightedNi + (Get-Config $id).Probability * $base[$id].Rows[$i].NetIncome
    }
    $weightedEps = $weightedNi / ($CorrectedShares / [decimal]1000)
    Write-Output ("MODEL_EARNINGS|WEIGHTED|P{0}|NetIncome={1:F6}|EPS={2:F6}" -f ($i+1),$weightedNi,$weightedEps)
}

# Calendar-year FMP aggregator estimates time-apportioned to the run's
# Oct. 27-to-Oct. 27 periods.  This is a diagnostic approximation, not an
# adopted model input.  A separate quarterly-source P1 is shown as a cross-check.
$fy26Eps = [decimal]41.28
$fy27Eps = [decimal]45.07
$fy28Eps = [decimal]51.80
$consensusP1Eps = ([decimal]2/[decimal]12)*$fy26Eps + ([decimal]10/[decimal]12)*$fy27Eps
$consensusP2Eps = ([decimal]2/[decimal]12)*$fy27Eps + ([decimal]10/[decimal]12)*$fy28Eps
$consensusP1Ni = $consensusP1Eps * $CorrectedShares / [decimal]1000
$consensusP2Ni = $consensusP2Eps * $CorrectedShares / [decimal]1000
Write-Output ("CONSENSUS|P1|NetIncome={0:F6}|EPS={1:F6}" -f $consensusP1Ni,$consensusP1Eps)
Write-Output ("CONSENSUS|P2|NetIncome={0:F6}|EPS={1:F6}" -f $consensusP2Ni,$consensusP2Eps)
# Exact valuation-date stub approximation: 65/92 of Q4 2026, Q1-Q3 2027,
# and 27/92 of Q4 2027.
$quarterlyP1Eps = ([decimal]65/[decimal]92)*[decimal]10.62+[decimal]10.27+[decimal]11.66+[decimal]11.05+([decimal]27/[decimal]92)*[decimal]13.17
$quarterlyP1Ni = $quarterlyP1Eps*$CorrectedShares/[decimal]1000
Write-Output ("CONSENSUS_QUARTERLY|P1|NetIncome={0:F6}|EPS={1:F6}" -f $quarterlyP1Ni,$quarterlyP1Eps)

function Decimal-Sqrt([decimal]$Value) {
    $x = [decimal]1
    1..30 | ForEach-Object { $x = ($x + $Value / $x) / [decimal]2 }
    return $x
}

function Discount-Factor([decimal]$Rate, [int]$Years) {
    $df = [decimal]1
    if ($Years -gt 0) { 1..$Years | ForEach-Object { $df = $df * ([decimal]1 + $Rate) } }
    return $df
}

function Public-Pref-PV-At([int]$Horizon, [decimal]$Rate) {
    # The redemption date is 12 years and 133/365 days after the valuation date.
    $yearsToIntegerEvent = 12 - $Horizon
    $pv = [decimal]0
    if ($yearsToIntegerEvent -gt 0) {
        1..$yearsToIntegerEvent | ForEach-Object {
            $pv = $pv + $PublicPreferredDividend / (Discount-Factor $Rate $_)
        }
    }
    $dfA = Discount-Factor $Rate $yearsToIntegerEvent
    $dfB = Discount-Factor $Rate ($yearsToIntegerEvent + 1)
    $eventFactor = ([decimal]1/$dfA) + $PublicPreferredPartialYear * (([decimal]1/$dfB) - ([decimal]1/$dfA))
    $pv = $pv + ($PublicPreferredPrincipal + $PublicPreferredDividend*$PublicPreferredPartialYear) * $eventFactor
    return $pv
}

function Terminal-Value-At(
    [string]$Id,
    [hashtable]$Outcome,
    [int]$Horizon,
    [decimal]$Rate,
    [decimal]$Growth
) {
    $c = Get-Config $Id
    $last = $Outcome.Rows[$Horizon-1]
    $nextRevenue = $last.Revenue * ([decimal]1 + $Growth)
    $nextEbitda = $last.EBITDA * ([decimal]1 + $Growth)
    $nextSbc = $last.SBC * ([decimal]1 + $Growth)
    $nextDa = $last.DA * ([decimal]1 + $Growth)
    $nextNwc = $last.NWC * ([decimal]1 + $Growth)
    $nextWc = $nextNwc - $last.NWC
    $nextOther = $last.OriginalOther * ([decimal]1 + $Growth)
    $nopat = ($nextEbitda - $nextSbc - $nextDa) * ([decimal]1 - $TaxRate)
    if ($Growth -ne [decimal]0) { $netReinvestment = $nopat * $Growth / $c.Ronic } else { $netReinvestment = [decimal]0 }
    $nextCapex = $nextDa + $netReinvestment - $nextWc - $nextOther

    $pretax = $ParentShare * ($nextEbitda - $nextSbc - $nextDa - $last.Interest - $NormalizedOtherExpense - $CoxPreferred)
    $taxCoefficient = if ($pretax -gt [decimal]0) { $ParentShare * ([decimal]1-$TaxRate) } else { $ParentShare }
    $variableCash = $taxCoefficient * ($nextEbitda-$nextSbc-$nextDa) + $ParentShare * ($nextDa-$nextCapex-$nextWc-$nextOther)
    $fixedClaims = $taxCoefficient * ($last.Interest+$NormalizedOtherExpense+$CoxPreferred)
    $prefPv = Public-Pref-PV-At -Horizon $Horizon -Rate $Rate
    return $variableCash/($Rate-$Growth) - $fixedClaims/$Rate - $prefPv
}

function Revalue-At(
    [string]$Id,
    [hashtable]$Outcome,
    [int]$Horizon,
    [decimal]$Rate,
    [decimal]$Growth,
    [bool]$Midyear
) {
    $pvCash = [decimal]0
    for ($i=0; $i -lt $Horizon; $i++) {
        $df = Discount-Factor $Rate ($i+1)
        $cashPv = $Outcome.Rows[$i].OwnerCash / $df
        if ($Midyear) { $cashPv = $cashPv * (Decimal-Sqrt ([decimal]1+$Rate)) }
        $pvCash = $pvCash + $cashPv
    }
    if ($Id -eq 'O5') {
        $unfloored = $pvCash / ($CorrectedShares/[decimal]1000)
    } else {
        $tv = Terminal-Value-At -Id $Id -Outcome $Outcome -Horizon $Horizon -Rate $Rate -Growth $Growth
        $tvPv = $tv / (Discount-Factor $Rate $Horizon)
        if ($Midyear) { $tvPv = $tvPv * (Decimal-Sqrt ([decimal]1+$Rate)) }
        $unfloored = ($pvCash+$tvPv) / ($CorrectedShares/[decimal]1000)
    }
    $reported = if ($unfloored -lt [decimal]0) { [decimal]0 } else { $unfloored }
    return @{PerShare=$reported;Unfloored=$unfloored}
}

function Show-Bridge(
    [string]$Label,
    [int]$Horizon,
    [decimal]$Rate,
    [string]$GrowthMode,
    [bool]$Midyear
) {
    $weighted = [decimal]0
    foreach ($id in $ids) {
        $g = if ($GrowthMode -eq 'ONE_PERCENT') { [decimal]0.01 } else { (Get-Config $id).G }
        $v = Revalue-At -Id $id -Outcome $base[$id] -Horizon $Horizon -Rate $Rate -Growth $g -Midyear $Midyear
        $weighted = $weighted + (Get-Config $id).Probability * $v.PerShare
        Write-Output ("BRIDGE_OUTCOME|{0}|{1}|PerShare={2:F6}|Unfloored={3:F6}" -f $Label,$id,$v.PerShare,$v.Unfloored)
    }
    Write-Output ("BRIDGE|{0}|Value={1:F6}|Effect={2:F6}" -f $Label,$weighted,($weighted-$baseWeighted))
}

Write-Output ("BASE_WEIGHTED|{0:F6}" -f $baseWeighted)
Show-Bridge -Label 'BASE_REVALUE_CHECK' -Horizon 10 -Rate $baseRate -GrowthMode 'SCENARIO' -Midyear $false
Show-Bridge -Label 'CITI_RATE_7_25' -Horizon 10 -Rate ([decimal]0.0725) -GrowthMode 'SCENARIO' -Midyear $false
Show-Bridge -Label 'CITI_G_1_PERCENT' -Horizon 10 -Rate $baseRate -GrowthMode 'ONE_PERCENT' -Midyear $false
Show-Bridge -Label 'CITI_SIX_YEAR_HORIZON' -Horizon 6 -Rate $baseRate -GrowthMode 'SCENARIO' -Midyear $false
Show-Bridge -Label 'CITI_MIDYEAR' -Horizon 10 -Rate $baseRate -GrowthMode 'SCENARIO' -Midyear $true

# Conservative California-condition bound: assume the entire $275m network
# commitment is incremental, paid evenly in P1-P3, and attributable to parent
# common at the corrected 70.8% share.  The central case treats it as embedded.
$caAnnual = [decimal]0.275/[decimal]3
$caDf = [decimal]1
$caPv = [decimal]0
1..3 | ForEach-Object {
    $caDf = $caDf*([decimal]1+$baseRate)
    $caPv = $caPv+$caAnnual*$ParentShare/$caDf
}
$caPerShare = $caPv/($CorrectedShares/[decimal]1000)
Write-Output ("BOUND|CPUC_FULL_INCREMENTAL|PV={0:F6}|PerShareEffect=-{1:F6}" -f $caPv,$caPerShare)
