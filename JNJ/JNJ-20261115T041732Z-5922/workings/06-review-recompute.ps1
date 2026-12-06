# Johnson & Johnson (JNJ) review-stage independent recomputation.
# USD millions except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]7 / [decimal]4
if ($known -ne [decimal]'1.75') { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 7 / 4 = $known"

function R2([decimal]$value) { [math]::Round($value,2) }
function AbsD([decimal]$value) { if ($value -lt 0) { -$value } else { $value } }

# Load the stated post-refute drivers, but do not use its valuation function.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Build-AnnualSeries([decimal]$base,[object[]]$growth) {
    $series = @()
    $value = $base
    foreach ($rate in $growth) {
        $value *= ([decimal]1 + [decimal]$rate)
        $series += $value
    }
    $series
}

# Independent implementation: sequential discount factor, separately rolled debt
# and invested capital, and a fresh terminal bridge.
function Review-Outcome(
    $case,
    [decimal]$lenderShare,
    [decimal]$openingInvestedCapital,
    [decimal]$liabilityDeduction,
    [bool]$includeOperatingCashIncome
) {
    $annualIM = Build-AnnualSeries $baseIM $case.IMGrowth
    $annualMT = Build-AnnualSeries $baseMT $case.MTGrowth
    $annualOrtho = Build-AnnualSeries $baseOrtho $case.OrthoGrowth

    $segmentIM = $p1Q4IM + $annualIM[0]*([decimal]315/[decimal]364)
    $segmentMT = $p1Q4MT + $annualMT[0]*([decimal]315/[decimal]364)
    $segmentOrtho = $p1Q4Ortho + $annualOrtho[0]*([decimal]315/[decimal]364)
    $debt = $debt0
    $investedCapital = $openingInvestedCapital
    $discountFactor = [decimal]1
    $pvForecast = [decimal]0
    $rows = @()
    $maxBridgeResidual = [decimal]0
    $maxBalanceResidual = [decimal]0

    for ($period=1; $period -le 10; $period++) {
        $index = $period-1
        if ($period -gt 1) {
            $segmentIM *= ([decimal]1 + $case.IMGrowth[$index])
            $segmentMT *= ([decimal]1 + $case.MTGrowth[$index])
            $segmentOrtho *= ([decimal]1 + $case.OrthoGrowth[$index])
        }
        $revenue = $segmentIM+$segmentMT+$segmentOrtho
        $openingDebt = $debt
        $openingIC = $investedCapital
        $cashInterest = if ($includeOperatingCashIncome) { $operatingCash*$operatingCashYield } else { [decimal]0 }
        $ebit = $revenue*$case.EBITMargin[$index]
        $debtInterest = $openingDebt*$interestRates[$index]
        $netIncome = ($ebit+$cashInterest-$debtInterest)*([decimal]1-$case.Tax[$index])
        $da = $revenue*$case.DA[$index]
        $capex = $revenue*$case.Capex[$index]
        $workingCapital = $revenue*$case.WC[$index]
        $otherReinvestment = $revenue*$case.Other[$index]
        $netInvestment = $capex-$da+$workingCapital+$otherReinvestment
        $netBorrowing = $lenderShare*$netInvestment
        $ownerCash = $netIncome+$da-$capex-$workingCapital-$otherReinvestment+$netBorrowing
        $debt = $openingDebt+$netBorrowing
        $investedCapital = $openingIC+$netInvestment

        $bridgeResidual = $ownerCash-($netIncome+$da-$capex-$workingCapital-$otherReinvestment+$netBorrowing)
        $balanceResidual = ($investedCapital-$debt)-(($openingIC-$openingDebt)+($netInvestment-$netBorrowing))
        if ((AbsD $bridgeResidual) -gt $maxBridgeResidual) { $maxBridgeResidual=AbsD $bridgeResidual }
        if ((AbsD $balanceResidual) -gt $maxBalanceResidual) { $maxBalanceResidual=AbsD $balanceResidual }

        $discountFactor *= ([decimal]1+$r)
        $pvForecast += $ownerCash/$discountFactor
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; NetIncome=$netIncome; DA=$da; Capex=$capex
            WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            Debt=$debt; InvestedCapital=$investedCapital
        }
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue*([decimal]1+$case.G)
    $terminalEBIT = $terminalRevenue*$case.EBITMargin[9]
    $terminalCashInterest = if ($includeOperatingCashIncome) { $operatingCash*$operatingCashYield } else { [decimal]0 }
    $terminalNetIncome = ($terminalEBIT+$terminalCashInterest-$last.Debt*$interestRates[9])*([decimal]1-$case.Tax[9])
    $terminalDA = $terminalRevenue*$case.DA[9]
    $terminalCapex = $terminalRevenue*$case.Capex[9]
    $terminalWC = $terminalRevenue*$case.WC[9]
    $terminalOther = $terminalRevenue*$case.Other[9]
    $terminalInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
    $terminalBorrowing = $lenderShare*$terminalInvestment
    $terminalOwnerCash = $terminalNetIncome+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
    $terminalValueAtTen = $terminalOwnerCash/($r-$case.G)
    $pvTerminal = $terminalValueAtTen/$discountFactor
    $equityValue = $pvForecast+$pvTerminal+$cashAndInvestments-$claims-$liabilityDeduction

    [pscustomobject]@{
        Rows=$rows
        PVForecast=$pvForecast
        PVTerminal=$pvTerminal
        TerminalRevenue=$terminalRevenue
        TerminalOwnerCash=$terminalOwnerCash
        EquityValue=$equityValue
        PerShare=$equityValue/$shares
        MaxBridgeResidual=$maxBridgeResidual
        MaxBalanceResidual=$maxBalanceResidual
    }
}

$finalProbability = [ordered]@{
    O1=[decimal]'0.24'; O2=[decimal]'0.47'; O3=[decimal]'0.17'; O4=[decimal]'0.09'; O5=[decimal]'0.03'
}
$oldProbability = [ordered]@{
    O1=[decimal]'0.24'; O2=[decimal]'0.46'; O3=[decimal]'0.18'; O4=[decimal]'0.09'; O5=[decimal]'0.03'
}
$reportedFinal = [ordered]@{
    O1=[decimal]'164.94'; O2=[decimal]'127.70'; O3=[decimal]'84.05'; O4=[decimal]'101.30'; O5=[decimal]'56.38'
}
$names = [ordered]@{
    O1='Launch flywheel'; O2='Orderly handoff'; O3='Patent squeeze'; O4='Device stall'; O5='Capital retreat'
}

$review = [ordered]@{}
$variant = [ordered]@{}
foreach ($case in $cases) {
    $base = Review-Outcome $case $reportedL $reportedOperatingIC 0 $false
    $cash = Review-Outcome $case $reportedL $reportedOperatingIC 0 $true
    $claimsAdjusted = Review-Outcome $case $claimAdjustedL $claimAdjustedIC 0 $true
    $final = Review-Outcome $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $true
    $review[$case.ID]=$final
    $variant[$case.ID]=[pscustomobject]@{
        Base=$base.PerShare
        Cash=$cash.PerShare
        ClaimsAdjusted=$claimsAdjusted.PerShare
        Final=$final.PerShare
        R1Effect=$cash.PerShare-$base.PerShare
        R2Effect=$claimsAdjusted.PerShare-$cash.PerShare
        R3Effect=$final.PerShare-$claimsAdjusted.PerShare
    }
    if ((R2 $final.PerShare) -ne $reportedFinal[$case.ID]) { throw "Final value mismatch for $($case.ID)" }
    if ($final.MaxBridgeResidual -ne 0) { throw "Owner-cash bridge failed for $($case.ID)" }
    if ($final.MaxBalanceResidual -gt [decimal]'0.000000000000000000001') { throw "Balance roll-forward failed for $($case.ID)" }
}

$probabilityTotal = ($finalProbability.Values | Measure-Object -Sum).Sum
if ((AbsD ($probabilityTotal-[decimal]1)) -gt [decimal]'0.000000001') { throw 'Probability sum failed.' }

$weightedExact = [decimal]0
$weightedRoundedTable = [decimal]0
$weightedBeforeR4 = [decimal]0
foreach ($id in $finalProbability.Keys) {
    $weightedExact += $finalProbability[$id]*$review[$id].PerShare
    $weightedRoundedTable += $finalProbability[$id]*$reportedFinal[$id]
    $weightedBeforeR4 += $oldProbability[$id]*$review[$id].PerShare
}
$r4Effect = $weightedExact-$weightedBeforeR4
if ((R2 $weightedExact) -ne [decimal]'124.70') { throw 'Exact weighted value did not round to 124.70.' }
if ((R2 $weightedRoundedTable) -ne [decimal]'124.70') { throw 'Displayed table did not recompute to 124.70.' }

# Recheck change-log coverage in the saved refute document.
$refuteText = Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
foreach ($finding in @('R1','R2','R3')) {
    foreach ($id in $finalProbability.Keys) {
        if ($refuteText -notmatch "\| $finding \| $id \|") { throw "Missing change-log row: $finding $id" }
    }
}
foreach ($id in @('O2','O3')) {
    if ($refuteText -notmatch "\| R4 \| $id \|") { throw "Missing change-log row: R4 $id" }
}
if ($refuteText -notmatch "\| R5 \| All \|") { throw 'Missing change-log row: R5 All' }

# Construct and parse the exact deliverable JSON form.
$jsonObjects = @()
foreach ($id in $finalProbability.Keys) {
    $jsonObjects += [ordered]@{
        name=$names[$id]
        probability=$finalProbability[$id]
        fair_value=$reportedFinal[$id]
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 3
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON field mismatch at index $i" }
    $id = @($finalProbability.Keys)[$i]
    if ($parsed[$i].name -ne $names[$id] -or [decimal]$parsed[$i].probability -ne $finalProbability[$id] -or [decimal]$parsed[$i].fair_value -ne $reportedFinal[$id]) {
        throw "JSON value mismatch at index $i"
    }
}

Write-Output "Baseline touched: reported operating IC=$reportedOperatingIC; +claims=$claimAdjustedIC; +contingent=$fullyAdjustedIC; final L=$fullyAdjustedL"
Write-Output "Operating cash yield=$operatingCashYield; pretax income=$($operatingCash*$operatingCashYield)"
Write-Output "Probability total=$probabilityTotal"
Write-Output "Weighted exact=$(R2 $weightedExact) (unrounded $weightedExact); from rounded table=$(R2 $weightedRoundedTable) (unrounded $weightedRoundedTable)"
Write-Output "R4 probability effect=$(R2 $r4Effect) (unrounded $r4Effect)"
Write-Output "Change-log coverage: R1-R3 all five outcomes; R4 O2/O3; R5 All — PASS"
Write-Output "JSON parse/schema/table match — PASS"
Write-Output "`nIndependent outcome recomputation:"
foreach ($id in $finalProbability.Keys) {
    $x=$review[$id]
    Write-Output "$id value=$(R2 $x.PerShare) PV10=$(R2 $x.PVForecast) PVterminal=$(R2 $x.PVTerminal) equity=$(R2 $x.EquityValue) terminalOCF=$(R2 $x.TerminalOwnerCash) bridgeResidual=$($x.MaxBridgeResidual) balanceResidual=$($x.MaxBalanceResidual)"
}
Write-Output "`nSequential applied effects:"
foreach ($id in $finalProbability.Keys) {
    $x=$variant[$id]
    Write-Output "$id base=$(R2 $x.Base) R1=$(R2 $x.R1Effect) afterR1=$(R2 $x.Cash) R2=$(R2 $x.R2Effect) afterR2=$(R2 $x.ClaimsAdjusted) R3=$(R2 $x.R3Effect) final=$(R2 $x.Final)"
}
Write-Output "`nParsed JSON:"
Write-Output $jsonText
