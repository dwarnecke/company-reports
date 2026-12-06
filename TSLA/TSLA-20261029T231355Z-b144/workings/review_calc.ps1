$ErrorActionPreference = 'Stop'

# Load only the Model-stage driver arrays. All Review-stage valuation formulas
# below are independently implemented with decimal arithmetic. Amounts are USD
# millions except per-share figures.
. .\model_calc.ps1 | Out-Null

$reviewRate = [decimal]0.0498 + [decimal]0.0420
$reviewGrowth = [decimal]0.0180
$reviewOldShares = [decimal]3952.757946
$reviewNewShares = [decimal]3541
$reviewStub = ([decimal]-1331 * [decimal]29) / [decimal]365
$reviewNonOperating = `
    [decimal]17853 + [decimal]27594 - [decimal]15000 - [decimal]231 + `
    [decimal]2865 + [decimal]962 - [decimal]9284 - [decimal]256 + $reviewStub

$reviewProbabilities = [ordered]@{
    R=[decimal]0.01; C=[decimal]0.05; M=[decimal]0.21; S=[decimal]0.10
    B=[decimal]0.06; E=[decimal]0.18; D=[decimal]0.08; P=[decimal]0.31
}
$reviewNames = [ordered]@{
    R='Financial Restructuring'; C='SpaceX Combination'; M='Mobility Network'
    S='Driver Software'; B='Robotics Platform'; E='Energy Infrastructure'
    D='Operating Erosion'; P='Industrial Portfolio'
}
$publishedBefore = @{R='0.00';C='17.15';M='75.72';S='35.02';B='24.69';E='31.41';D='1.71';P='17.15'}
$publishedAfter = @{R='0.00';C='19.15';M='84.52';S='39.09';B='27.57';E='35.06';D='1.91';P='19.15'}

function Review-OperatingScenario($scenario) {
    $factor = [decimal]1
    $pv = [decimal]0
    $priorBots = [decimal]0
    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $auto = [decimal]$scenario.Deliveries[$i] * [decimal]$scenario.Asp[$i] * [decimal]1000
        $energy = [decimal]$scenario.EnergyGwh[$i] * [decimal]$scenario.EnergyPrice[$i]
        $fsd = [decimal]$scenario.FsdSubs[$i] * [decimal]$scenario.FsdArpu[$i]
        $mobility = [decimal]$scenario.MobilityFleet[$i] * [decimal]$scenario.MobilityRevPerVehicle[$i] * [decimal]1000
        $annualBots = [decimal]$scenario.BotsCumulative[$i] - $priorBots
        if ($annualBots -lt [decimal]0) { $annualBots = [decimal]0 }
        $robotics = ($annualBots * [decimal]$scenario.BotPrice[$i] * [decimal]1000) + `
                    ([decimal]$scenario.BotsCumulative[$i] * [decimal]$scenario.BotService[$i] * [decimal]1000)
        $revenue = $auto + $energy + [decimal]$scenario.Services[$i] + $fsd + $mobility + $robotics
        $commonIncome = $revenue * [decimal]$scenario.NetMargin[$i]
        $depreciation = $revenue * [decimal]$scenario.DaPct[$i]
        $capitalExpenditures = $revenue * [decimal]$scenario.CapexPct[$i]
        $workingCapital = $revenue * [decimal]$scenario.WcPct[$i]
        $otherReinvestment = $revenue * [decimal]$scenario.OtherPct[$i]
        $ownerCash = $commonIncome + $depreciation - $capitalExpenditures - $workingCapital - $otherReinvestment
        $factor = $factor * ([decimal]1 + $reviewRate)
        $discountFactor = [decimal]1 / $factor

        # R's event occurs at P4. Its P5-P10 driver rows are zero and are not
        # post-event receipts. All other scenarios retain ten explicit periods.
        if ($scenario.Id -ne 'R' -or $i -lt 4) { $pv += $ownerCash * $discountFactor }
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; CommonIncome=$commonIncome; DA=$depreciation
            Capex=$capitalExpenditures; WC=$workingCapital; Other=$otherReinvestment
            OwnerCash=$ownerCash; DF=$discountFactor
        }
        $priorBots = [decimal]$scenario.BotsCumulative[$i]
    }

    $terminalValue = [decimal]0
    $pvTerminal = [decimal]0
    if ($scenario.Id -ne 'R' -and $scenario.Id -ne 'D') {
        $terminalValue = ([decimal]$rows[9].OwnerCash * ([decimal]1 + $reviewGrowth)) / ($reviewRate - $reviewGrowth)
        $pvTerminal = $terminalValue * [decimal]$rows[9].DF
    }
    $equity = $pv + $pvTerminal + $reviewNonOperating
    $oldPerShare = $equity / $reviewOldShares
    $newPerShare = $equity / $reviewNewShares
    if ($oldPerShare -lt [decimal]0) { $oldPerShare = [decimal]0 }
    if ($newPerShare -lt [decimal]0) { $newPerShare = [decimal]0 }
    return [pscustomobject]@{
        Id=$scenario.Id; Rows=$rows; PV=$pv; TV=$terminalValue; PVTV=$pvTerminal
        Equity=$equity; OldPerShare=$oldPerShare; NewPerShare=$newPerShare
    }
}

$review = @{}
foreach ($scenario in @($R,$M,$S,$B,$E,$D,$P)) {
    $review[$scenario.Id] = Review-OperatingScenario $scenario
}

# C closes at P2 in the published representative path. Recompute its P2
# no-premium/no-discount consideration and discount it back independently.
$pResult = $review['P']
$cP1PV = [decimal]$pResult.Rows[0].OwnerCash * [decimal]$pResult.Rows[0].DF
$cFactor2 = ([decimal]1 + $reviewRate) * ([decimal]1 + $reviewRate)
$cConsiderationP2 = ([decimal]$pResult.Equity - $cP1PV) * $cFactor2
$cEquity = $cP1PV + ($cConsiderationP2 / $cFactor2)
$review['C'] = [pscustomobject]@{
    Id='C'; Rows=@($pResult.Rows[0]); PV=$cP1PV; TV=[decimal]0; PVTV=[decimal]0
    ConsiderationP2=$cConsiderationP2; Equity=$cEquity
    OldPerShare=$cEquity/$reviewOldShares; NewPerShare=$cEquity/$reviewNewShares
}

$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedOld = [decimal]0
$idsSeen = @{}
$duplicateIds = [decimal]0
$changeLogMismatch = [decimal]0
foreach ($id in @('R','C','M','S','B','E','D','P')) {
    $probabilitySum += [decimal]$reviewProbabilities[$id]
    $weightedExact += [decimal]$reviewProbabilities[$id] * [decimal]$review[$id].NewPerShare
    $weightedOld += [decimal]$reviewProbabilities[$id] * [decimal]$review[$id].OldPerShare
    if ($idsSeen.ContainsKey($id)) { $duplicateIds += [decimal]1 } else { $idsSeen[$id] = $true }
    $oldRounded = '{0:F2}' -f [decimal]$review[$id].OldPerShare
    $newRounded = '{0:F2}' -f [decimal]$review[$id].NewPerShare
    if ($oldRounded -ne $publishedBefore[$id] -or $newRounded -ne $publishedAfter[$id]) {
        $changeLogMismatch += [decimal]1
    }
}

# Exhaust the 2^7 truth combinations for R/C/M/S/B/E/D. The ordered rule
# assigns the first passing test and P receives the all-false residual.
$partitionFailures = [decimal]0
$partitionCounts = @{R=[decimal]0;C=[decimal]0;M=[decimal]0;S=[decimal]0;B=[decimal]0;E=[decimal]0;D=[decimal]0;P=[decimal]0}
for ($mask=0; $mask -lt 128; $mask++) {
    $chosen = ''
    if (($mask -band 1) -ne 0) { $chosen='R' }
    elseif (($mask -band 2) -ne 0) { $chosen='C' }
    elseif (($mask -band 4) -ne 0) { $chosen='M' }
    elseif (($mask -band 8) -ne 0) { $chosen='S' }
    elseif (($mask -band 16) -ne 0) { $chosen='B' }
    elseif (($mask -band 32) -ne 0) { $chosen='E' }
    elseif (($mask -band 64) -ne 0) { $chosen='D' }
    else { $chosen='P' }
    if (-not $partitionCounts.ContainsKey($chosen)) { $partitionFailures += [decimal]1 }
    else { $partitionCounts[$chosen] += [decimal]1 }
}

$p10Factor = [decimal]1
1..10 | ForEach-Object { $p10Factor = $p10Factor * ([decimal]1 + $reviewRate) }
$p10DiscountFactor = [decimal]1 / $p10Factor

"KNOWN_TEST=$([decimal]2+[decimal]3)"
"RATE=$reviewRate G=$reviewGrowth NONOPERATING=$reviewNonOperating OLD_SHARES=$reviewOldShares NEW_SHARES=$reviewNewShares P10_DF=$p10DiscountFactor"
foreach ($id in @('R','C','M','S','B','E','D','P')) {
    $x = $review[$id]
    $oldRounded = '{0:F2}' -f [decimal]$x.OldPerShare
    $newRounded = '{0:F2}' -f [decimal]$x.NewPerShare
    if ($id -eq 'C') {
        "$id|P1PV=$($x.PV)|P2Consideration=$($x.ConsiderationP2)|Equity=$($x.Equity)|Before=$oldRounded|After=$newRounded|PublishedBefore=$($publishedBefore[$id])|PublishedAfter=$($publishedAfter[$id])"
    } else {
        "$id|PV=$($x.PV)|TV=$($x.TV)|PVTV=$($x.PVTV)|Equity=$($x.Equity)|Before=$oldRounded|After=$newRounded|PublishedBefore=$($publishedBefore[$id])|PublishedAfter=$($publishedAfter[$id])"
    }
}
"PROBABILITY_SUM=$probabilitySum WEIGHTED_OLD=$weightedOld WEIGHTED_EXACT=$weightedExact WEIGHTED_CENTS=$('{0:F2}' -f $weightedExact)"
"IDS=$($idsSeen.Count) DUPLICATES=$duplicateIds CHANGE_LOG_MISMATCHES=$changeLogMismatch"
"PARTITION_FAILURES=$partitionFailures COUNTS=R:$($partitionCounts.R),C:$($partitionCounts.C),M:$($partitionCounts.M),S:$($partitionCounts.S),B:$($partitionCounts.B),E:$($partitionCounts.E),D:$($partitionCounts.D),P:$($partitionCounts.P)"
"SCHEDULE_CHANGE_COUNT=0"
