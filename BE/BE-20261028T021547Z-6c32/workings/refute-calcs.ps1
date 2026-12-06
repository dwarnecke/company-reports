$ErrorActionPreference = 'Stop'

# All monetary values are $ billions unless explicitly described otherwise.
# Required known-value test for decimal arithmetic.
$known = [decimal]2 * [decimal]3
Write-Output "KNOWN|2x3=$known"

# Load the disclosed model drivers and schedules, suppressing its presentation output.
. .\model-calcs.ps1 | Out-Null

function Get-AuditPv {
    param([decimal]$Amount, [int]$Period, [decimal]$Rate)
    $factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    }
    return $Amount / $factor
}

# Re-derive the reported TTM baseline from the three filing columns.
$ttmRevenue = [decimal]2.023994 + [decimal]3.052256 - [decimal]1.246311
$ttmNiCommon = [decimal]-0.088434 + [decimal]0.517214 - [decimal]-0.089526
$ttmDa = [decimal]0.050566 + [decimal]0.040830 - [decimal]0.037382
$ttmCapex = [decimal]0.056759 + [decimal]0.231310 - [decimal]0.033805
$ttmWcInvestment = [decimal]0.175093 + [decimal]0.185367 - [decimal]0.428774
$ttmOtherInvestment = [decimal]0.284032 + [decimal]0.038498
$ttmOwnerCash = $ttmNiCommon + $ttmDa - $ttmCapex - $ttmWcInvestment - $ttmOtherInvestment
Write-Output ("TTM|Revenue={0:F6}|NICommon={1:F6}|DA={2:F6}|Capex={3:F6}|WCInv={4:F6}|OtherInv={5:F6}|OwnerCash={6:F6}" -f $ttmRevenue,$ttmNiCommon,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmOtherInvestment,$ttmOwnerCash)

$auditR = [decimal]0.0499 + [decimal]0.0420
Write-Output ("RATE|Treasury={0:F4}|ERP={1:F4}|r={2:F4}" -f ([decimal]0.0499),([decimal]0.0420),$auditR)

# Independently rebuild every displayed bridge, roll-forward, discount factor and terminal value.
foreach ($outcome in $all) {
    $auditStagePv = [decimal]0
    $maxBridgeDifference = [decimal]0
    $maxRollDifference = [decimal]0
    $priorNwcAudit = [decimal]0.913876
    $priorPpeAudit = [decimal]0.539726
    $priorOtherAudit = [decimal]0.383253
    foreach ($row in $outcome.Rows) {
        $bridge = $row.NetIncomeCommon + $row.DA - $row.Capex - $row.WorkingCapitalInvestment - $row.OtherReinvestment
        $bridgeDifference = $bridge - $row.OwnerCash
        if ($bridgeDifference -lt [decimal]0) { $bridgeDifference = -$bridgeDifference }
        if ($bridgeDifference -gt $maxBridgeDifference) { $maxBridgeDifference = $bridgeDifference }

        $nwcRollDifference = ($row.Nwc - $priorNwcAudit) - $row.WorkingCapitalInvestment
        if ($nwcRollDifference -lt [decimal]0) { $nwcRollDifference = -$nwcRollDifference }
        $ppeRollDifference = ($priorPpeAudit + $row.Capex - $row.DA) - $row.Ppe
        if ($ppeRollDifference -lt [decimal]0) { $ppeRollDifference = -$ppeRollDifference }
        $otherRollDifference = ($row.OtherCapital - $priorOtherAudit) - $row.OtherReinvestment
        if ($otherRollDifference -lt [decimal]0) { $otherRollDifference = -$otherRollDifference }
        foreach ($difference in @($nwcRollDifference,$ppeRollDifference,$otherRollDifference)) {
            if ($difference -gt $maxRollDifference) { $maxRollDifference = $difference }
        }

        $auditStagePv += Get-AuditPv -Amount $bridge -Period $row.T -Rate $auditR
        $priorNwcAudit = $row.Nwc
        $priorPpeAudit = $row.Ppe
        $priorOtherAudit = $row.OtherCapital
    }

    $auditTerminalPv = [decimal]0
    if ($outcome.Summary.TerminalValue -ne [decimal]0) {
        $last = $outcome.Rows[9]
        $ni11 = $last.NetIncomeCommon * ([decimal]1 + $g)
        $da11 = $last.DA * ([decimal]1 + $g)
        $capex11 = $da11 + ($last.Ppe * $g)
        $wc11 = $last.Nwc * $g
        $other11 = $last.OtherCapital * $g
        $owner11 = $ni11 + $da11 - $capex11 - $wc11 - $other11
        $auditTerminalValue = $owner11 / ($auditR - $g)
        $auditTerminalPv = Get-AuditPv -Amount $auditTerminalValue -Period 10 -Rate $auditR
    }
    $auditEquity = $auditStagePv + $auditTerminalPv
    if ($outcome.Summary.Id -ne 'O4') { $auditEquity += $netExcessAssets }
    $auditPerShare = [decimal]0
    if ($auditEquity -gt [decimal]0) { $auditPerShare = ($auditEquity * [decimal]1000) / $shares }
    Write-Output ("RECOMPUTE|{0}|StagePV={1:F9}|TVPV={2:F9}|Equity={3:F9}|PerShare={4:F9}|BridgeMaxDiff={5:F12}|RollMaxDiff={6:F12}" -f $outcome.Summary.Id,$auditStagePv,$auditTerminalPv,$auditEquity,$auditPerShare,$maxBridgeDifference,$maxRollDifference)
}

# Valuation-date ownership claims. Outstanding awards/options are point-in-time balances;
# the original 15.610m was a weighted-average EPS increment and is not point-in-time dilution.
$coverShares = [decimal]295.656689
$unvestedAwards = [decimal]9.319315
$optionCount = [decimal]4.979585
$optionStrike = [decimal]15.44
$zeroNotePrincipal = [decimal]2.500000
$zeroNoteShares = [decimal]12.822500
$greenPrincipal = [decimal]0.022771
$greenShares = ([decimal]22.771 * [decimal]47.9795) / [decimal]1000
$recoursePrincipal = $zeroNotePrincipal + $greenPrincipal
$currentVendorAdvance = [decimal]0.028003
$correctOpeningOther = [decimal]0.327014 + [decimal]0.028236
$vendorPvCorrection = -$currentVendorAdvance / ([decimal]1 + $auditR)

function Get-ClaimAdjustedValue {
    param([string]$Id, [decimal]$PreClaimEquity)
    if (($Id -eq 'O4') -or ($PreClaimEquity -le [decimal]0)) { return [decimal]0 }

    if ($Id -eq 'O1') {
        # O1 remains above the $20.84 green-note conversion price but below the
        # $194.97 0% note conversion price after all corrections.
        $equityAfterDebt = $PreClaimEquity - $zeroNotePrincipal
        $fixedShares = $coverShares + $unvestedAwards + $greenShares
    } else {
        # O2 and O3 are below both conversion prices.
        $equityAfterDebt = $PreClaimEquity - $recoursePrincipal
        $fixedShares = $coverShares + $unvestedAwards
    }
    if ($equityAfterDebt -le [decimal]0) { return [decimal]0 }
    $withoutOptions = ($equityAfterDebt * [decimal]1000) / $fixedShares
    if ($withoutOptions -gt $optionStrike) {
        # Treasury-stock method solved algebraically for the circular per-share value.
        return (($equityAfterDebt * [decimal]1000) + ($optionCount * $optionStrike)) / ($fixedShares + $optionCount)
    }
    return $withoutOptions
}

function Get-TerminalMoatCorrection {
    param($Outcome)
    if (($Outcome.Summary.Id -ne 'O1') -and ($Outcome.Summary.Id -ne 'O3')) { return [decimal]0 }
    $last = $Outcome.Rows[9]
    $p10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
    $targetReinvestment = $p10Nopat * $g / $auditR
    $targetOwnerCash11 = $Outcome.Summary.TerminalNiCommon - $targetReinvestment
    $targetTv = $targetOwnerCash11 / ($auditR - $g)
    $targetTvPv = Get-AuditPv -Amount $targetTv -Period 10 -Rate $auditR
    return $targetTvPv - $Outcome.Summary.TerminalPv
}

$modeledWeighted = [decimal]0
$afterClaimsWeighted = [decimal]0
$afterMoatWeighted = [decimal]0
$finalWeighted = [decimal]0
$finalValues = @{}
foreach ($outcome in $all) {
    $id = $outcome.Summary.Id
    $probability = $outcome.Summary.Probability
    $modeled = $outcome.Summary.PerShare
    $afterClaims = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $outcome.Summary.Equity
    $moatCorrection = Get-TerminalMoatCorrection -Outcome $outcome
    $afterMoat = Get-ClaimAdjustedValue -Id $id -PreClaimEquity ($outcome.Summary.Equity + $moatCorrection)
    $vendorCorrection = [decimal]0
    if ($id -ne 'O4') { $vendorCorrection = $vendorPvCorrection }
    $final = Get-ClaimAdjustedValue -Id $id -PreClaimEquity ($outcome.Summary.Equity + $moatCorrection + $vendorCorrection)
    $finalValues[$id] = $final
    $modeledWeighted += $probability * $modeled
    $afterClaimsWeighted += $probability * $afterClaims
    $afterMoatWeighted += $probability * $afterMoat
    $finalWeighted += $probability * $final
    Write-Output ("CORRECT|{0}|Modeled={1:F9}|AfterClaims={2:F9}|ClaimsEffect={3:F9}|AfterMoat={4:F9}|MoatEffect={5:F9}|Final={6:F9}|VendorEffect={7:F9}|MoatEquityDelta={8:F9}" -f $id,$modeled,$afterClaims,($afterClaims-$modeled),$afterMoat,($afterMoat-$afterClaims),$final,($final-$afterMoat),$moatCorrection)
}
Write-Output ("WEIGHTED_STEPS|Modeled={0:F9}|AfterClaims={1:F9}|ClaimsEffect={2:F9}|AfterMoat={3:F9}|MoatEffect={4:F9}|Final={5:F9}|VendorEffect={6:F9}" -f $modeledWeighted,$afterClaimsWeighted,($afterClaimsWeighted-$modeledWeighted),$afterMoatWeighted,($afterMoatWeighted-$afterClaimsWeighted),$finalWeighted,($finalWeighted-$afterMoatWeighted))
Write-Output ("CLAIMS|Cover={0:F6}|Awards={1:F6}|Options={2:F6}|OptionStrike={3:F2}|ZeroPrincipal={4:F6}|ZeroShares={5:F6}|GreenPrincipal={6:F6}|GreenShares={7:F6}|CorrectOpeningOther={8:F6}|VendorPvCorrection={9:F9}" -f $coverShares,$unvestedAwards,$optionCount,$optionStrike,$zeroNotePrincipal,$zeroNoteShares,$greenPrincipal,$greenShares,$correctOpeningOther,$vendorPvCorrection)

# Period-1 checks against the disclosed current run-rate and guidance.
$runRevenue = [decimal]1.235837 * [decimal]4
$runDa = [decimal]0.013805 * [decimal]4
$runCapex = [decimal]0.153487 * [decimal]4
foreach ($outcome in $all) {
    $row = $outcome.Rows[0]
    Write-Output ("P1|{0}|Revenue={1:F6}|GrossMargin={2:F6}|Capex={3:F6}|DA={4:F6}|RevenueVsRun={5:F6}|CapexVsRun={6:F6}|DAVsRun={7:F6}" -f $outcome.Summary.Id,$row.Revenue,$row.GrossMargin,$row.Capex,$row.DA,(($row.Revenue/$runRevenue)-[decimal]1),(($row.Capex/$runCapex)-[decimal]1),(($row.DA/$runDa)-[decimal]1))
}

# Joint sensitivity of non-applied findings: scale service revenue/GW from the modeled
# $145m to the observed 2025 $228.295m / 1.8 GW, and remove the unsupported Oct. 1-27
# cash stub. This deliberately overlaps service revenue, margin, working capital and TV.
$observedServiceYield = [decimal]0.228295 / [decimal]1.8
$serviceScale = $observedServiceYield / [decimal]0.145
$netExcessNoStub = $netExcessAssets - $stubOwnerCashCommon

function Get-ServiceSensitivityEquity {
    param($Outcome)
    $id = $Outcome.Summary.Id
    if ($id -eq 'O4') { return [decimal]0 }
    $priorNwc = [decimal]0.913876
    $priorPpe = [decimal]0.539726
    $priorOther = $correctOpeningOther
    $rows = @()
    $stagePv = [decimal]0
    foreach ($old in $Outcome.Rows) {
        $service = $old.Service * $serviceScale
        $revenue = $old.Product + $old.Installation + $service + $old.Electricity
        $grossProfit = $old.GrossProfit - ($old.Service * $old.ServiceGm) + ($service * $old.ServiceGm)
        $opexRatio = $old.Opex / $old.Revenue
        $opex = $revenue * $opexRatio
        $operatingIncome = $grossProfit - $opex - $old.RuptureCharge
        $pretax = $operatingIncome - $old.InterestExpense - $old.AffiliateLoss
        if ($pretax -gt [decimal]0) { $tax = $pretax * $old.TaxRate } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        $oldNetIncome = $old.Pretax - $old.Tax
        if (($oldNetIncome -gt [decimal]0) -and ($old.Revenue -ne [decimal]0)) {
            $nciRatio = ($oldNetIncome - $old.NetIncomeCommon) / $old.Revenue
        } else { $nciRatio = [decimal]0 }
        if ($netIncome -gt [decimal]0) { $nci = $revenue * $nciRatio } else { $nci = [decimal]0 }
        $niCommon = $netIncome - $nci
        $da = $revenue * ($old.DA / $old.Revenue)
        $capex = $revenue * ($old.Capex / $old.Revenue)
        $nwc = $revenue * ($old.Nwc / $old.Revenue)
        $other = $revenue * ($old.OtherCapital / $old.Revenue)
        $wcInvestment = $nwc - $priorNwc
        $otherInvestment = $other - $priorOther
        $ppe = $priorPpe + $capex - $da
        $ownerCash = $niCommon + $da - $capex - $wcInvestment - $otherInvestment
        $stagePv += Get-AuditPv -Amount $ownerCash -Period $old.T -Rate $auditR
        $rows += [pscustomobject]@{ Revenue=$revenue; OperatingIncome=$operatingIncome; TaxRate=$old.TaxRate; NICommon=$niCommon; DA=$da; Capex=$capex; Nwc=$nwc; Other=$other; Ppe=$ppe; OwnerCash=$ownerCash }
        $priorNwc = $nwc
        $priorPpe = $ppe
        $priorOther = $other
    }
    $last = $rows[9]
    $ni11 = $last.NICommon * ([decimal]1 + $g)
    if (($id -eq 'O1') -or ($id -eq 'O3')) {
        $p10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
        $reinvestment11 = $p10Nopat * $g / $auditR
    } else {
        $reinvestment11 = ($last.Ppe + $last.Nwc + $last.Other) * $g
    }
    $owner11 = $ni11 - $reinvestment11
    $tv = $owner11 / ($auditR - $g)
    $tvPv = Get-AuditPv -Amount $tv -Period 10 -Rate $auditR
    return $stagePv + $tvPv + $netExcessNoStub
}

$sensitivityWeighted = [decimal]0
foreach ($outcome in $all) {
    $sensitivityEquity = Get-ServiceSensitivityEquity -Outcome $outcome
    $sensitivityValue = Get-ClaimAdjustedValue -Id $outcome.Summary.Id -PreClaimEquity $sensitivityEquity
    $sensitivityWeighted += $outcome.Summary.Probability * $sensitivityValue
    Write-Output ("SENSITIVITY|{0}|Final={1:F9}|Joint={2:F9}|Effect={3:F9}" -f $outcome.Summary.Id,$finalValues[$outcome.Summary.Id],$sensitivityValue,($sensitivityValue-$finalValues[$outcome.Summary.Id]))
}
Write-Output ("SENSITIVITY_WEIGHTED|Final={0:F9}|Joint={1:F9}|Effect={2:F9}|ServiceYield={3:F9}|Scale={4:F9}|RemovedStub={5:F9}" -f $finalWeighted,$sensitivityWeighted,($sensitivityWeighted-$finalWeighted),$observedServiceYield,$serviceScale,$stubOwnerCashCommon)

