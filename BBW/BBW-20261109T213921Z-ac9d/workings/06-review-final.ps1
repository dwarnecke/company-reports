# BBW review-stage final independent recomputation
# Monetary amounts are USD millions except per-share values.
# This script imports only the model-stage driver vectors and then rebuilds every
# corrected schedule, valuation, partition test, final table, and JSON output.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function RDec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

# PowerShell defines `rd` as an alias for Remove-Item. Override it only in this
# script so the compact decimal parser calls below cannot resolve to that cmdlet.
Set-Alias -Name RD -Value RDec -Scope Script -Option AllScope -Force

function RSum([object[]]$Values) {
    [decimal]$sum = RD '0'
    foreach ($value in $Values) { $sum += [decimal]$value }
    return $sum
}

function RAbs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

$decimalTest = (RD '0.1') + (RD '0.2')
if ($decimalTest -ne (RD '0.3')) { throw 'Decimal arithmetic test failed.' }

# Import the driver vectors and probabilities. No stage-3 or stage-4 cash flows
# or values are reused.
. .\03-model-dcf.ps1 | Out-Null
$reviewDrivers = $outcomes

# Filing-derived segment baseline touched by R1.
$dtcStart = (RD '485.956') + (RD '220.010') - (RD '234.224')
$commercialStart = (RD '38.750') + (RD '19.034') - (RD '16.251')
$franchiseStart = (RD '5.126') + (RD '1.517') - (RD '2.167')
$totalStart = $dtcStart + $commercialStart + $franchiseStart

# Original stage-3 erroneous segment allocation, used only to reproduce R1.
$stage3CommercialStart = RD '41.524'
$stage3FranchiseStart = RD '4.485'

# R2 rate inputs.
$stage3Rate = (RD '0.0486') + (RD '0.0441')
$correctedRate = (RD '0.0488') + (RD '0.0441')
$terminalGrowth = RD '0.0200'
$shares = RD '12.330489'
$inflation = RD '0.0200'
$valuationDate = [datetime]'2026-11-09'

# Opening operating balance sheet.
$openingOperatingCash = RD '15.000'
$openingNWC = RD '60.429'
$openingPPE = RD '79.058'
$openingOther = RD '5.506'
$openingIC = $openingOperatingCash + $openingNWC + $openingPPE + $openingOther

function Invoke-ReviewDCF(
    [decimal]$StartingCommercial,
    [decimal]$StartingFranchise,
    [decimal]$Rate
) {
    $result = @()
    foreach ($driver in $reviewDrivers) {
        [decimal]$dtc = $dtcStart
        [decimal]$commercial = $StartingCommercial
        [decimal]$franchise = $StartingFranchise
        [decimal]$nwc = $openingNWC
        [decimal]$ppe = $openingPPE
        [decimal]$other = $openingOther
        [decimal]$priorIC = $openingIC
        [decimal]$discountFactor = RD '1'
        [decimal]$inflationFactor = RD '1'
        [decimal]$explicitPV = RD '0'
        [decimal]$maxRollResidual = RD '0'
        [decimal]$maxBridgeResidual = RD '0'
        $rows = @()

        for ($i=0; $i -lt 10; $i++) {
            $period = $i + 1
            $dtc *= ((RD '1') + [decimal]$driver.DTCPrice[$i]) * ((RD '1') + [decimal]$driver.DTCVolume[$i])
            $commercial *= ((RD '1') + [decimal]$driver.PartnerLocations[$i]) * ((RD '1') + [decimal]$driver.PartnerUnitRevenue[$i])
            $franchise *= ((RD '1') + [decimal]$driver.FranchiseLocations[$i]) * ((RD '1') + [decimal]$driver.FranchiseUnitRevenue[$i])
            $revenue = $dtc + $commercial + $franchise
            $netIncome = $revenue * [decimal]$driver.NetMargin[$i]
            $da = $revenue * [decimal]$driver.DARatio[$i]
            $capex = $revenue * [decimal]$driver.CapexRatio[$i]
            $wcInvestment = $revenue * [decimal]$driver.WCRatio[$i]
            $otherInvestment = $revenue * [decimal]$driver.OtherRatio[$i]
            $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
            $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment

            $nwc += $wcInvestment
            $ppe += $capex - $da
            $other += $otherInvestment
            $ic = $openingOperatingCash + $nwc + $ppe + $other
            $bridgeResidual = RAbs ($ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherInvestment))
            $rollResidual = RAbs ($ic - ($priorIC + $netInvestment))
            if ($bridgeResidual -gt $maxBridgeResidual) { $maxBridgeResidual = $bridgeResidual }
            if ($rollResidual -gt $maxRollResidual) { $maxRollResidual = $rollResidual }
            $priorIC = $ic

            $discountFactor *= ((RD '1') + $Rate)
            $pv = $ownerCash / $discountFactor
            $explicitPV += $pv
            $inflationFactor *= ((RD '1') + $inflation)
            $externalShare = if ($revenue -eq 0) { RD '0' } else { ($commercial + $franchise) / $revenue }
            $ownerMargin = if ($revenue -eq 0) { RD '0' } else { $ownerCash / $revenue }
            $realDTC = if ($inflationFactor -eq 0) { RD '0' } else { $dtc / $inflationFactor }

            $rows += [pscustomobject]@{
                Period=$period
                EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
                DTC=$dtc; Commercial=$commercial; Franchise=$franchise; Revenue=$revenue
                NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
                OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
                OwnerCash=$ownerCash; DiscountFactor=$discountFactor; PV=$pv
                IC=$ic; ExternalShare=$externalShare; OwnerMargin=$ownerMargin
                RealDTC=$realDTC; CorpLocations=[decimal]$driver.CorpLocations[$i]
                Failure=[int](($driver.FailurePeriod -gt 0) -and ($period -ge [int]$driver.FailurePeriod))
            }
        }

        [decimal]$terminalRevenue = RD '0'
        [decimal]$terminalNI = RD '0'
        [decimal]$terminalReinvestment = RD '0'
        [decimal]$terminalOwnerCash = RD '0'
        [decimal]$terminalValue = RD '0'
        [decimal]$terminalPV = RD '0'
        if ([int]$driver.FailurePeriod -eq 0) {
            $p10 = $rows[9]
            $terminalRevenue = $p10.Revenue * ((RD '1') + $terminalGrowth)
            $terminalNI = $terminalRevenue * [decimal]$driver.NetMargin[9]
            $terminalReinvestment = $terminalNI * ($terminalGrowth / $Rate)
            $terminalOwnerCash = $terminalNI - $terminalReinvestment
            $terminalValue = $terminalOwnerCash / ($Rate - $terminalGrowth)
            $terminalPV = $terminalValue / $rows[9].DiscountFactor
        }

        $unflooredEquity = $explicitPV + $terminalPV
        $equity = if ($unflooredEquity -lt 0) { RD '0' } else { $unflooredEquity }
        $perShare = $equity / $shares

        # Re-test the ordered partition.
        $avgExternal = ($rows[7].ExternalShare + $rows[8].ExternalShare + $rows[9].ExternalShare) / (RD '3')
        $avgRealDTC = ($rows[7].RealDTC + $rows[8].RealDTC + $rows[9].RealDTC) / (RD '3')
        $avgOwnerMargin = ($rows[7].OwnerMargin + $rows[8].OwnerMargin + $rows[9].OwnerMargin) / (RD '3')
        $positiveCashCount = @($rows[7..9] | Where-Object { $_.OwnerCash -gt 0 }).Count
        $hasFailure = @($rows | Where-Object { $_.Failure -eq 1 }).Count -gt 0
        if ($hasFailure) {
            $assigned = 'O5'
        } elseif (($avgExternal -ge (RD '0.20')) -and ($avgRealDTC -ge $dtcStart) -and (($rows[9].Commercial + $rows[9].Franchise) * [decimal]$driver.ExternalContributionMargin -gt 0) -and ($positiveCashCount -ge 2)) {
            $assigned = 'O1'
        } elseif ($avgExternal -ge (RD '0.20')) {
            $assigned = 'O3'
        } else {
            $symptoms = 0
            if ($avgRealDTC -le ((RD '0.80') * $dtcStart)) { $symptoms++ }
            if ($rows[9].CorpLocations -le (RD '322')) { $symptoms++ }
            if ($avgOwnerMargin -lt (RD '0.03')) { $symptoms++ }
            $assigned = if ($symptoms -ge 2) { 'O4' } else { 'O2' }
        }

        $result += [pscustomobject]@{
            ID=$driver.ID; Name=$driver.Name; Probability=[decimal]$driver.Probability
            Rows=$rows; ExplicitPV=$explicitPV; TerminalRevenue=$terminalRevenue
            TerminalNI=$terminalNI; TerminalReinvestment=$terminalReinvestment
            TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
            TerminalPV=$terminalPV; UnflooredEquity=$unflooredEquity
            Equity=$equity; PerShare=$perShare; Assigned=$assigned
            AvgExternal=$avgExternal; AvgRealDTC=$avgRealDTC
            AvgOwnerMargin=$avgOwnerMargin; MaxBridgeResidual=$maxBridgeResidual
            MaxRollResidual=$maxRollResidual
        }
    }
    return $result
}

function Get-ReviewWeighted([object[]]$Scenarios) {
    [decimal]$weighted = RD '0'
    foreach ($scenario in $Scenarios) { $weighted += $scenario.Probability * $scenario.PerShare }
    return $weighted
}

$stage3Rebuilt = Invoke-ReviewDCF $stage3CommercialStart $stage3FranchiseStart $stage3Rate
$r1Rebuilt = Invoke-ReviewDCF $commercialStart $franchiseStart $stage3Rate
$finalRebuilt = Invoke-ReviewDCF $commercialStart $franchiseStart $correctedRate
$stage3Weighted = Get-ReviewWeighted $stage3Rebuilt
$r1Weighted = Get-ReviewWeighted $r1Rebuilt
$finalWeighted = Get-ReviewWeighted $finalRebuilt

# Exact values given by the refute-stage corrected calculation.
$refuteValues = [ordered]@{
    O1 = RD '42.922526049698067893274138642'
    O2 = RD '28.115914349390161546256623415'
    O3 = RD '23.987335337921478288493594655'
    O4 = RD '8.14007910689350849870541171'
    O5 = RD '0'
}
$refuteWeighted = RD '24.155842346116049464587428127'

# Final outcome descriptions used in the JSON handoff.
$descriptions = [ordered]@{
    O1 = 'DTC remains at least as large in real terms while external channels become additive and reach at least 20% of revenue with positive cash generation.'
    O2 = 'Corporate and partner formats remain the main engine, external revenue stays below 20%, and the solvent business avoids the material-contraction test.'
    O3 = 'External channels reach at least 20% of revenue but DTC or cash generation fails the additive platform tests.'
    O4 = 'External revenue remains below 20% while at least two persistent contraction symptoms reduce the business to a smaller solvent base.'
    O5 = 'A demand, operational, or liability shock causes payment failure, restructuring, or liquidation and leaves common equity with zero recovery.'
}

$jsonObjects = @()
foreach ($scenario in $finalRebuilt) {
    $jsonObjects += [ordered]@{
        id = $scenario.ID
        name = $scenario.Name
        description = $descriptions[$scenario.ID]
        probability = [decimal]$scenario.Probability
        fair_value = [decimal]::Round([decimal]$scenario.PerShare, 2, [MidpointRounding]::AwayFromZero)
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsed = $jsonText | ConvertFrom-Json

# Structural JSON and table validation.
if (@($parsed).Count -ne $finalRebuilt.Count) { throw 'JSON outcome count mismatch.' }
if (@($parsed.id | Select-Object -Unique).Count -ne @($parsed).Count) { throw 'JSON IDs are not unique.' }
foreach ($item in $parsed) {
    if ([string]::IsNullOrWhiteSpace([string]$item.id) -or [string]::IsNullOrWhiteSpace([string]$item.name) -or [string]::IsNullOrWhiteSpace([string]$item.description)) { throw 'JSON contains a blank required field.' }
    if (($item.probability -is [string]) -or ($item.fair_value -is [string])) { throw 'JSON probability or value is not numeric.' }
    $match = $finalRebuilt | Where-Object ID -eq $item.id
    if ($null -eq $match) { throw "JSON ID $($item.id) not in final table." }
    $rounded = [decimal]::Round([decimal]$match.PerShare, 2, [MidpointRounding]::AwayFromZero)
    if ([decimal]$item.probability -ne [decimal]$match.Probability -or [decimal]$item.fair_value -ne $rounded -or [string]$item.name -ne [string]$match.Name) { throw "JSON/table mismatch for $($item.id)." }
}

$probabilitySum = RSum @($finalRebuilt.Probability)
if (RAbs ($probabilitySum - (RD '1')) -gt (RD '0.000000001')) { throw 'Probability total failed tolerance.' }
$jsonProbabilitySum = RSum @($parsed.probability)
if (RAbs ($jsonProbabilitySum - (RD '1')) -gt (RD '0.000000001')) { throw 'JSON probability total failed tolerance.' }
[decimal]$jsonWeighted = RD '0'
foreach ($item in $parsed) { $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value }
$jsonWeightedRounded = [decimal]::Round($jsonWeighted, 2, [MidpointRounding]::AwayFromZero)
$exactWeightedRounded = [decimal]::Round($finalWeighted, 2, [MidpointRounding]::AwayFromZero)
if ($jsonWeightedRounded -ne $exactWeightedRounded) { throw 'Rounded JSON weighted value does not match exact weighted value to the cent.' }

# Check that every refute-stage changed outcome appears for both applied findings
# in the recorded change log. Compare had no applied finding.
$refuteReport = Get-Content ..\04-refute.md -Raw
foreach ($finding in 'R1','R2') {
    foreach ($id in 'O1','O2','O3','O4','O5') {
        if ($refuteReport -notmatch "\| $finding \| $id \|") { throw "Missing $finding/$id change-log row." }
    }
}
$compareReport = Get-Content ..\05-compare.md -Raw
if ($compareReport -notmatch 'No compare-stage discrepancy was adopted') { throw 'Compare-stage no-change record not found.' }

"DECIMAL TEST: 0.1 + 0.2 = $decimalTest"
"BASELINE: DTC=$dtcStart; commercial=$commercialStart; franchise=$franchiseStart; total=$totalStart"
"RATE: 0.0488 + 0.0441 = $correctedRate"
"PROBABILITY SUM: $probabilitySum; JSON probability sum=$jsonProbabilitySum"
"WEIGHTED: exact=$finalWeighted; exact rounded=$exactWeightedRounded; JSON-table weighted=$jsonWeighted; JSON-table rounded=$jsonWeightedRounded"
"CHANGE-LOG COVERAGE: R1 and R2 each contain O1-O5; compare records no adopted discrepancy"

"`nRECOMPUTATION AND EFFECT CHECKS:"
for ($i=0; $i -lt $finalRebuilt.Count; $i++) {
    $final = $finalRebuilt[$i]
    $r1Effect = $r1Rebuilt[$i].PerShare - $stage3Rebuilt[$i].PerShare
    $r2Effect = $final.PerShare - $r1Rebuilt[$i].PerShare
    $refuteDifference = $final.PerShare - $refuteValues[$final.ID]
    "$($final.ID): refute=$($refuteValues[$final.ID]); review=$($final.PerShare); diff=$refuteDifference; R1=$r1Effect; R2=$r2Effect; assigned=$($final.Assigned); bridgeResidual=$($final.MaxBridgeResidual); rollResidual=$($final.MaxRollResidual)"
}
"Weighted: stage3=$stage3Weighted; afterR1=$r1Weighted; final=$finalWeighted; R1=$($r1Weighted-$stage3Weighted); R2=$($finalWeighted-$r1Weighted); refuteDiff=$($finalWeighted-$refuteWeighted)"

"`nCHANGED SCHEDULES:"
foreach ($scenario in $finalRebuilt) {
    "[$($scenario.ID) $($scenario.Name)]"
    foreach ($row in $scenario.Rows) {
        "P$($row.Period) $($row.EndDate): revenue=$($row.Revenue); NI=$($row.NetIncome); DA=$($row.DA); capex=$($row.Capex); WC=$($row.WCInvestment); other=$($row.OtherInvestment); ownerCash=$($row.OwnerCash); DF=$($row.DiscountFactor); PV=$($row.PV); IC=$($row.IC)"
    }
    "Terminal: revenue=$($scenario.TerminalRevenue); NI=$($scenario.TerminalNI); reinvestment=$($scenario.TerminalReinvestment); ownerCash=$($scenario.TerminalOwnerCash); TV=$($scenario.TerminalValue); PVTV=$($scenario.TerminalPV); explicitPV=$($scenario.ExplicitPV); unfloored=$($scenario.UnflooredEquity); perShare=$($scenario.PerShare)"
}

"`nFINAL JSON:"
$jsonText
