# Stage Review: independent recomputation from the stated outcome drivers.
# Monetary values are USD millions except per-share results.
. "$PSScriptRoot\model_calc.ps1" | Out-Null

$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Recheck the TTM baseline touched in Refute: FY2026 + H1 FY2027 - H1 FY2026.
$ttmRevenue = [decimal]713163 + [decimal]365688 - [decimal]343011
$ttmCommonIncome = [decimal]21893 + [decimal]11696 - [decimal]11513
$ttmDA = [decimal]14203 + [decimal]7746 - [decimal]6856
$ttmCapex = [decimal]26642 + [decimal]14181 - [decimal]11409
$ttmWorkingCapital = -[decimal]639 + [decimal]2452 - [decimal]1215
$ttmMechanicalOwnerCash = $ttmCommonIncome + $ttmDA - $ttmCapex - $ttmWorkingCapital
$ttmOtherLoss = -[decimal]2075 + [decimal]925 - (-[decimal]2111)
$ttmNormalizedIncome = $ttmCommonIncome + ($ttmOtherLoss * [decimal]0.76) - ([decimal]500 * [decimal]0.76) - [decimal]400
$ttmNormalizedOwnerCash = $ttmNormalizedIncome + $ttmDA - $ttmCapex - $ttmWorkingCapital

function Recompute-Outcome([object]$o) {
    $rows = @()
    $us = $baseUS; $intl = $baseIntl; $sams = $baseSams; $other = $baseOther
    $discountFactor = [decimal]1
    $pvCash = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) { $priorRevenue = $baseRevenue } else { $priorRevenue = $rows[$i - 1].Revenue }
        $us *= 1 + $o.US[$i]
        $intl *= 1 + $o.Intl[$i]
        $sams *= 1 + $o.Sams[$i]
        $other *= 1 + $o.Other[$i]
        $revenue = $us + $intl + $sams + $other
        if ($priorRevenue -eq 0) { $growth = [decimal]0 } else { $growth = $revenue / $priorRevenue - 1 }
        $operatingIncome = $revenue * $o.Op[$i]
        $pretaxIncome = $operatingIncome - $o.Interest[$i]
        if ($pretaxIncome -gt 0) { $tax = $pretaxIncome * $o.Tax[$i] } else { $tax = [decimal]0 }
        $commonIncome = $pretaxIncome - $tax - ($revenue * $o.Nci[$i])
        $da = $revenue * $o.Da[$i]
        $capex = $revenue * $o.Capex[$i]
        $workingCapitalInvestment = $revenue * $o.Wc[$i]
        $otherReinvestment = $revenue * $o.OtherRe[$i]
        $ownerCash = $commonIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
        if ($o.Id -eq 'O5' -and $i -ge 1) { $ownerCash = [decimal]0 }

        $discountFactor *= 1 + $r
        $presentValue = $ownerCash / $discountFactor
        $pvCash += $presentValue
        $channelCount = 0
        if ($o.Comp[$i] -le 0 -and $o.Txn[$i] -le 0) { $channelCount++ }
        if ($o.Ecom[$i] -le $growth) { $channelCount++ }
        if ((($o.Ads[$i] + $o.Member[$i]) / 2) -le $growth) { $channelCount++ }
        if ($o.Network[$i] -eq 1) { $channelCount++ }
        if ($channelCount -ge 2) { $channelObservation = 1 } else { $channelObservation = 0 }
        if ($o.Ads[$i] -gt $growth -and $o.Member[$i] -gt $growth -and $o.Market[$i] -gt $growth) { $platformGrowth = 1 } else { $platformGrowth = 0 }
        $rows += [pscustomobject]@{
            Period = $i + 1; Revenue = $revenue; Growth = $growth; OpMargin = $o.Op[$i]
            CommonIncome = $commonIncome; DA = $da; Capex = $capex
            WorkingCapital = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            OwnerCash = $ownerCash; DiscountFactor = $discountFactor; PresentValue = $presentValue
            PlatformGrowth = $platformGrowth; ChannelObservation = $channelObservation
            Auto = $o.Auto[$i]; Identity = $o.Identity[$i]; Cost = $o.Cost[$i]; Capital = $o.Capital[$i]
        }
    }

    $terminalValue = [decimal]0
    $pvTerminal = [decimal]0
    $equityUnfloored = $pvCash
    if ($o.Id -ne 'O5') {
        $terminalValue = $rows[9].OwnerCash * (1 + $o.G) / ($r - $o.G)
        $pvTerminal = $terminalValue / $rows[9].DiscountFactor
        $equityUnfloored = $pvCash + $pvTerminal + $excessAssets
    }
    if ($equityUnfloored -lt 0) { $equity = [decimal]0 } else { $equity = $equityUnfloored }

    [pscustomobject]@{
        Id = $o.Id; Name = $o.Name; Probability = $o.Probability; Rows = $rows
        PvCash = $pvCash; PvTerminal = $pvTerminal; EquityUnfloored = $equityUnfloored
        FairValue = $equity / $shares
    }
}

$reviewed = @()
foreach ($outcome in $outcomes) { $reviewed += Recompute-Outcome $outcome }

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($result in $reviewed) {
    $probabilityTotal += $result.Probability
    $weightedValue += $result.Probability * $result.FairValue
}

$o1 = $reviewed | Where-Object Id -eq 'O1'
$o2 = $reviewed | Where-Object Id -eq 'O2'
$o3 = $reviewed | Where-Object Id -eq 'O3'
$o4 = $reviewed | Where-Object Id -eq 'O4'
$o5 = $reviewed | Where-Object Id -eq 'O5'

$o5OldUnfloored = $o5.PvCash + $excessAssets
$o5OldFairValue = $o5OldUnfloored / $shares
if ($o5OldFairValue -lt 0) { $o5OldReported = [decimal]0 } else { $o5OldReported = $o5OldFairValue }

$o1MarginPass = $true
$o2MarginPass = $true
for ($i = 3; $i -lt 10; $i++) {
    if ($o1.Rows[$i].OpMargin -lt [decimal]0.05) { $o1MarginPass = $false }
    if ($o2.Rows[$i].OpMargin -lt [decimal]0.05) { $o2MarginPass = $false }
}

$o3MaxStreak = 0
$o3Streak = 0
for ($i = 1; $i -le 6; $i++) {
    $capexRatio = $o3.Rows[$i].Capex / $o3.Rows[$i].Revenue
    if ($o3.Rows[$i].OpMargin -le [decimal]0.0375 -and $capexRatio -ge [decimal]0.038) {
        $o3Streak++
        if ($o3Streak -gt $o3MaxStreak) { $o3MaxStreak = $o3Streak }
    } else { $o3Streak = 0 }
}

$o4PersistentPass = $false
$o4Streak = 0
foreach ($row in $o4.Rows) {
    if ($row.ChannelObservation -eq 1) {
        $o4Streak++
        if ($o4Streak -ge 3) { $o4PersistentPass = $true }
    } else { $o4Streak = 0 }
}

'DECIMAL_TEST={0:F1}' -f $known
'TTM|REVENUE={0}|COMMON_NI={1}|DA={2}|CAPEX={3}|WC={4}|MECHANICAL_OWNER={5}|OTHER_LOSS={6}|NORMALIZED_NI={7:F2}|NORMALIZED_OWNER={8:F2}' -f $ttmRevenue,$ttmCommonIncome,$ttmDA,$ttmCapex,$ttmWorkingCapital,$ttmMechanicalOwnerCash,$ttmOtherLoss,$ttmNormalizedIncome,$ttmNormalizedOwnerCash
'PROBABILITY_TOTAL={0:F12}' -f $probabilityTotal
'WEIGHTED_EXACT={0:F12}' -f $weightedValue
'WEIGHTED_CENTS={0:F2}' -f $weightedValue
foreach ($result in $reviewed) {
    '{0}|{1}|P={2:F3}|FV_EXACT={3:F12}|FV_CENTS={4:F2}|PV_CASH={5:F6}|PV_TV={6:F6}|UNFLOORED={7:F6}' -f $result.Id,$result.Name,$result.Probability,$result.FairValue,$result.FairValue,$result.PvCash,$result.PvTerminal,$result.EquityUnfloored
}
'O5_OLD_UNFLOORED_PS={0:F12}' -f $o5OldFairValue
'O5_NEW_UNFLOORED_PS={0:F12}' -f ($o5.EquityUnfloored / $shares)
'O5_UNFLOORED_EFFECT_PS={0:F12}' -f (($o5.EquityUnfloored - $o5OldUnfloored) / $shares)
'O5_REPORTED_OLD={0:F2}|NEW={1:F2}' -f $o5OldReported,$o5.FairValue
'PARTITION_O1_MARGIN_PASS={0}|O2_MARGIN_PASS={1}|O3_MAX_STREAK={2}|O4_PERSISTENT_PASS={3}|O5_CAPITAL_EVENT_P2=1' -f $o1MarginPass,$o2MarginPass,$o3MaxStreak,$o4PersistentPass
'O1_O2_MARGIN_TEST_P4_P10'
for ($i = 3; $i -lt 10; $i++) {
    $o1Pass = if ($o1.Rows[$i].OpMargin -ge [decimal]0.05) { 1 } else { 0 }
    $o2Pass = if ($o2.Rows[$i].OpMargin -ge [decimal]0.05) { 1 } else { 0 }
    'P{0}|O1_OPM={1:P2}|O1_PASS={2}|O2_OPM={3:P2}|O2_PASS={4}' -f ($i + 1),$o1.Rows[$i].OpMargin,$o1Pass,$o2.Rows[$i].OpMargin,$o2Pass
}
'O1_PLATFORM_P1_P4={0}|O1_AUTO_P4={1}|O1_IDENTITY_P4={2}' -f (($o1.Rows[0..3] | ForEach-Object PlatformGrowth) -join ''),$o1.Rows[3].Auto,$o1.Rows[3].Identity
'O3_SQUEEZE_TEST_P2_P7'
for ($i = 1; $i -le 6; $i++) {
    $capexRatio = $o3.Rows[$i].Capex / $o3.Rows[$i].Revenue
    $pass = if ($o3.Rows[$i].OpMargin -le [decimal]0.0375 -and $capexRatio -ge [decimal]0.038) { 1 } else { 0 }
    'P{0}|OPM={1:P2}|CAPEX_REV={2:P2}|COST={3}|PASS={4}' -f ($i + 1),$o3.Rows[$i].OpMargin,$capexRatio,$o3.Rows[$i].Cost,$pass
}
'O4_CHANNEL_FLAGS={0}' -f (($o4.Rows | ForEach-Object ChannelObservation) -join '')
'O5_CAPITAL_FLAGS={0}' -f (($o5.Rows | ForEach-Object Capital) -join '')
'O5_CHANGED_SCHEDULE'
foreach ($row in $o5.Rows) {
    '{0}|REV={1:F3}|OPM={2:P2}|COMMON_NI={3:F3}|DA={4:F3}|CAPEX={5:F3}|WC={6:F3}|OTHER_REINV={7:F3}|OWNER={8:F3}|DF={9:F9}|PV={10:F3}' -f $row.Period,$row.Revenue,$row.OpMargin,$row.CommonIncome,$row.DA,$row.Capex,$row.WorkingCapital,$row.OtherReinvestment,$row.OwnerCash,$row.DiscountFactor,$row.PresentValue
}
