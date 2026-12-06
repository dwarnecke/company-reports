$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Review inputs. The Refute script supplies the final operating drivers and case definitions;
# this script independently rebuilds the valuation formulas and applies only Compare's two
# sourced corrections (share count and the post-balance-sheet dividend).
$null = . .\04-refute-recompute.ps1

[decimal]$ReviewShares = 199.000000
[decimal]$ActualSharesAt20261113 = 197.824759
[decimal]$DeclaredDividendPerShare = 0.20
[decimal]$PostBalanceSheetDividend = $ActualSharesAt20261113 * $DeclaredDividendPerShare
[decimal]$ReviewExcessAssets = 250.5750482 - $PostBalanceSheetDividend
[decimal]$ReviewDebt = 3367.000000
[decimal]$OpeningOperatingNwc = 80.000000

$PriorValues = [ordered]@{
    '1' = 47.2625
    '2' = 23.9426
    '3' = 6.2250
    '4' = 0.0000
}
$Probabilities = [ordered]@{
    '1' = 0.30
    '2' = 0.40
    '3' = 0.25
    '4' = 0.05
}
$OutcomeNames = [ordered]@{
    '1' = 'Relevance renewal'
    '2' = 'Managed maturity'
    '3' = 'Promotion spiral'
    '4' = 'Restructuring'
}

function Copy-ReviewDecimals {
    param([decimal[]]$Values)
    [decimal[]]$copy = @()
    foreach ($value in $Values) { $copy += [decimal]$value }
    return $copy
}

function Get-ReviewDiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$factor = 1.000000000000
    [decimal]$onePlusRate = 1.000000000000 + $Rate
    for ($i = 1; $i -le $Period; $i++) { $factor = $factor / $onePlusRate }
    return $factor
}

function Get-ReviewRevenueRows {
    param($Case)

    [decimal[]]$stores = @(0) * 10
    [decimal[]]$direct = @(0) * 10
    [decimal[]]$international = @(0) * 10
    [decimal[]]$total = @(0) * 10

    $stores[0] = $Q4Stores + $Ytd26Stores * (1 + [decimal]$Case.YtdGrowth[0]) +
        $ShiftFraction * $Q4Stores * [decimal]$Case.YtdGrowth[0]
    $direct[0] = $Q4Direct + $Ytd26Direct * (1 + [decimal]$Case.YtdGrowth[1]) +
        $ShiftFraction * $Q4Direct * [decimal]$Case.YtdGrowth[1]
    $international[0] = $Q4Intl + $Ytd26Intl * (1 + [decimal]$Case.YtdGrowth[2]) +
        $ShiftFraction * $Q4Intl * [decimal]$Case.YtdGrowth[2]
    $total[0] = $stores[0] + $direct[0] + $international[0]

    for ($i = 1; $i -lt 10; $i++) {
        $stores[$i] = $stores[$i - 1] * (1 + [decimal]$Case.StoreGrowth[$i])
        $direct[$i] = $direct[$i - 1] * (1 + [decimal]$Case.DirectGrowth[$i])
        $international[$i] = $international[$i - 1] * (1 + [decimal]$Case.IntlGrowth[$i])
        $total[$i] = $stores[$i] + $direct[$i] + $international[$i]
    }

    return [pscustomobject]@{
        Stores = $stores
        Direct = $direct
        International = $international
        Total = $total
    }
}

function Get-ReviewTerminalConsistentCapexRatios {
    param($Case, $RevenueRows, [decimal]$Rate)

    [decimal[]]$ratios = Copy-ReviewDecimals $Case.Capex
    [decimal]$revenue9 = $RevenueRows.Total[8]
    [decimal]$revenue10 = $RevenueRows.Total[9]
    [decimal]$nopat10 = $revenue10 * [decimal]$Case.Margin[9] * (1 - $TaxRate)
    [decimal]$requiredNetInvestment10 = ([decimal]$Case.G / $R) * $nopat10
    [decimal]$workingCapitalInvestment10 = $revenue10 * [decimal]$Case.Nwc[9] -
        $revenue9 * [decimal]$Case.Nwc[8]
    [decimal]$da10 = $revenue10 * [decimal]$Case.Da[9]
    [decimal]$capex10 = $da10 - $workingCapitalInvestment10 + $requiredNetInvestment10
    [decimal]$targetRatio = $capex10 / $revenue10
    [decimal]$startingRatio = $ratios[2]

    for ($i = 3; $i -lt 10; $i++) {
        [decimal]$fraction = [decimal]($i - 2) / 7
        $ratios[$i] = $startingRatio + ($targetRatio - $startingRatio) * $fraction
    }
    return $ratios
}

function Set-ReviewHeldRatios {
    param($Case, [decimal[]]$Margins, [decimal[]]$CapexRatios,
        [decimal[]]$DaRatios, [decimal[]]$NwcRatios)

    if ($Case.Id -eq 1) {
        for ($i = 7; $i -lt 10; $i++) { $Margins[$i] = 0.155 }
        for ($i = 3; $i -lt 10; $i++) { $CapexRatios[$i] = 0.034 }
        for ($i = 1; $i -lt 10; $i++) { $DaRatios[$i] = 0.033 }
        for ($i = 3; $i -lt 10; $i++) { $NwcRatios[$i] = 0.025 }
    }
    elseif ($Case.Id -eq 2) {
        for ($i = 2; $i -lt 10; $i++) { $Margins[$i] = 0.120 }
        for ($i = 3; $i -lt 10; $i++) { $CapexRatios[$i] = 0.030 }
        for ($i = 1; $i -lt 10; $i++) { $DaRatios[$i] = 0.033 }
        for ($i = 2; $i -lt 10; $i++) { $NwcRatios[$i] = 0.040 }
    }
    else {
        for ($i = 1; $i -lt 10; $i++) { $Margins[$i] = 0.100 }
        for ($i = 1; $i -lt 10; $i++) { $CapexRatios[$i] = 0.027 }
        for ($i = 1; $i -lt 10; $i++) { $DaRatios[$i] = 0.033 }
        for ($i = 4; $i -lt 10; $i++) { $NwcRatios[$i] = 0.070 }
    }
}

function Invoke-ReviewValuation {
    param(
        $Case,
        [decimal]$Rate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFade
    )

    $revenueRows = Get-ReviewRevenueRows $Case
    [decimal[]]$margins = Copy-ReviewDecimals $Case.Margin
    [decimal[]]$daRatios = Copy-ReviewDecimals $Case.Da
    [decimal[]]$nwcRatios = Copy-ReviewDecimals $Case.Nwc
    [decimal[]]$capexRatios = if ($HoldPreFade) {
        Copy-ReviewDecimals $Case.Capex
    } else {
        Get-ReviewTerminalConsistentCapexRatios $Case $revenueRows $Rate
    }

    if ($HoldPreFade) {
        Set-ReviewHeldRatios $Case $margins $capexRatios $daRatios $nwcRatios
    }

    [decimal]$openingDebt = $ReviewDebt
    [decimal]$openingNwc = $OpeningOperatingNwc
    [decimal]$pvExplicit = 0
    [object[]]$schedule = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $revenueRows.Total[$i]
        [decimal]$ebit = $revenue * $margins[$i]
        [decimal]$interest = $openingDebt * [decimal]$Case.Interest
        [decimal]$pretaxIncome = $ebit - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $TaxRate } else { 0 }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRatios[$i]
        [decimal]$capex = $revenue * $capexRatios[$i]
        [decimal]$endingNwc = $revenue * $nwcRatios[$i]
        [decimal]$workingCapitalInvestment = $endingNwc - $openingNwc
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment
        [decimal]$netBorrowing = $L * $netInvestment
        if ($NoNewBorrowing -and $netBorrowing -gt 0) { $netBorrowing = 0 }
        [decimal]$ownerCashFlow = $netIncome - $netInvestment + $netBorrowing
        [decimal]$discountFactor = Get-ReviewDiscountFactor $Rate ($i + 1)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue
        [decimal]$endingDebt = $openingDebt + $netBorrowing

        $schedule += [pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            EBIT = $ebit
            Interest = $interest
            NetIncome = $netIncome
            DandA = $da
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            EndingDebt = $endingDebt
            DiscountFactor = $discountFactor
            PresentValue = $presentValue
        }

        $openingDebt = $endingDebt
        $openingNwc = $endingNwc
    }

    [decimal]$revenue10 = $revenueRows.Total[9]
    [decimal]$revenue11 = $revenue10 * (1 + [decimal]$Case.G)
    [decimal]$ebit11 = $revenue11 * $margins[9]
    [decimal]$interest11 = $openingDebt * [decimal]$Case.Interest
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $TaxRate } else { 0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$returnOnNewCapital = $Rate
    [decimal]$netInvestment11 = ([decimal]$Case.G / $returnOnNewCapital) * $nopat11
    [decimal]$netBorrowing11 = $L * $netInvestment11
    if ($NoNewBorrowing -and $netBorrowing11 -gt 0) { $netBorrowing11 = 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - [decimal]$Case.G)
    [decimal]$pvTerminal = $terminalValue * (Get-ReviewDiscountFactor $Rate 10)
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ReviewExcessAssets
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    [decimal]$perShare = $equity / $ReviewShares

    return [pscustomobject]@{
        Id = $Case.Id
        PerShare = $perShare
        UnflooredPerShare = $unflooredEquity / $ReviewShares
        PvExplicit = $pvExplicit
        PvTerminal = $pvTerminal
        Revenue1 = $revenueRows.Total[0]
        Revenue10 = $revenueRows.Total[9]
        Period10Margin = $margins[9]
        Period10CapexRatio = $capexRatios[9]
        TerminalNetInvestment = $netInvestment11
        TerminalNopat = $nopat11
        TerminalOwnerCashFlow = $ownerCashFlow11
        TerminalValue = $terminalValue
        Schedule = $schedule
    }
}

# First verify decimal arithmetic and the repeated-multiplication discount factor with a known case.
[decimal]$knownFactor = Get-ReviewDiscountFactor 0.10 2
[decimal]$knownExpected = 1 / 1.10 / 1.10
if ([Math]::Abs([decimal]($knownFactor - $knownExpected)) -gt 0.000000000001) {
    throw 'Known discount-factor test failed.'
}

$ReviewResults = [ordered]@{}
$ReviewSensitivities = [ordered]@{}
foreach ($case in $Cases) {
    $base = Invoke-ReviewValuation $case $R
    $minus = Invoke-ReviewValuation $case ($R - 0.01)
    $plus = Invoke-ReviewValuation $case ($R + 0.01)
    $noBorrowing = Invoke-ReviewValuation $case $R -NoNewBorrowing
    $held = Invoke-ReviewValuation $case $R -HoldPreFade
    [string]$caseId = $case.Id
    $ReviewResults[$caseId] = $base
    $ReviewSensitivities[$caseId] = [pscustomobject]@{
        Minus100bp = $minus.PerShare
        Plus100bp = $plus.PerShare
        NoNewBorrowing = $noBorrowing.PerShare
        HeldRatios = $held.PerShare
    }
}

# Restructuring is a recovery valuation, not a going-concern DCF.
$ReviewResults['4'] = [pscustomobject]@{
    Id = '4'; PerShare = 0; UnflooredPerShare = 0; PvExplicit = 0; PvTerminal = 0
    Revenue1 = 0; Revenue10 = 0; Period10Margin = 0; Period10CapexRatio = 0
    TerminalNetInvestment = 0; TerminalNopat = 0; TerminalOwnerCashFlow = 0
    TerminalValue = 0; Schedule = @()
}
$ReviewSensitivities['4'] = [pscustomobject]@{
    Minus100bp = 0; Plus100bp = 0; NoNewBorrowing = 0; HeldRatios = 0
}

# Check every Compare change-log transformation against the unrounded Refute values.
$LoggedC1 = [ordered]@{'1' = 47.4613; '2' = 24.1414; '3' = 6.4238}
$LoggedC2 = [ordered]@{'1' = 47.2625; '2' = 23.9426; '3' = 6.2250}
$LoggedSensitivities = [ordered]@{
    '1' = [decimal[]](54.9099, 41.4868, 39.5976, 50.4986)
    '2' = [decimal[]](27.0829, 21.5091, 20.7472, 29.5676)
    '3' = [decimal[]](6.6245, 5.8961, 5.9406, 14.2550)
}
foreach ($case in $Cases) {
    [string]$caseId = $case.Id
    [decimal]$before = ($Corrected | Where-Object Id -eq $case.Id).Value
    [decimal]$afterShares = $before * $Shares / $ReviewShares
    [decimal]$afterDividend = ($before * $Shares - $PostBalanceSheetDividend) / $ReviewShares
    [decimal]$loggedAfterShares = [decimal]::Round($afterShares, 4, [MidpointRounding]::AwayFromZero)
    [decimal]$loggedAfterDividend = [decimal]::Round($afterDividend, 4, [MidpointRounding]::AwayFromZero)
    if ($loggedAfterShares -ne $LoggedC1[$caseId] -or $loggedAfterDividend -ne $LoggedC2[$caseId]) {
        throw "Compare change log does not reproduce for outcome $caseId."
    }
    if ([Math]::Abs([decimal]($ReviewResults[$caseId].PerShare - $afterDividend)) -gt 0.000000001) {
        throw "Independent valuation and Compare transformation disagree for outcome $caseId."
    }

    $sensitivity = $ReviewSensitivities[$caseId]
    [decimal[]]$reviewSensitivity = @(
        [decimal]::Round($sensitivity.Minus100bp, 4, [MidpointRounding]::AwayFromZero),
        [decimal]::Round($sensitivity.Plus100bp, 4, [MidpointRounding]::AwayFromZero),
        [decimal]::Round($sensitivity.NoNewBorrowing, 4, [MidpointRounding]::AwayFromZero),
        [decimal]::Round($sensitivity.HeldRatios, 4, [MidpointRounding]::AwayFromZero)
    )
    for ($i = 0; $i -lt 4; $i++) {
        if ($reviewSensitivity[$i] -ne $LoggedSensitivities[$caseId][$i]) {
            throw "Compare sensitivity does not reproduce for outcome $caseId."
        }
    }

    [decimal]$pvCheck = 0
    foreach ($row in $ReviewResults[$caseId].Schedule) { $pvCheck += [decimal]$row.PresentValue }
    if ([Math]::Abs([decimal]($pvCheck - $ReviewResults[$caseId].PvExplicit)) -gt 0.000000001) {
        throw "Explicit present values do not add for outcome $caseId."
    }
    if ((($Corrected | Where-Object Id -eq $case.Id).MaxBalanceError) -gt 0.000000001) {
        throw "Operating balance sheet does not balance for outcome $caseId."
    }
}

[decimal]$probabilitySum = 0
[decimal]$weightedUnrounded = 0
[decimal]$weightedPrinted = 0
[decimal]$maximumPriorDifference = 0
$jsonObjects = @()

foreach ($id in $OutcomeNames.Keys) {
    [decimal]$probability = $Probabilities[$id]
    [decimal]$value = $ReviewResults[$id].PerShare
    [decimal]$printedValue = [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
    $probabilitySum += $probability
    $weightedUnrounded += $probability * $value
    $weightedPrinted += $probability * $printedValue
    [decimal]$priorDifference = [Math]::Abs([decimal]($value - $PriorValues[$id]))
    if ($priorDifference -gt $maximumPriorDifference) { $maximumPriorDifference = $priorDifference }

    [decimal]$stepTest = $probability * 20
    if ($stepTest -ne [decimal]::Truncate($stepTest)) {
        throw "Probability for outcome $id does not use a 0.05 step."
    }

    $jsonObjects += [ordered]@{
        name = $OutcomeNames[$id]
        probability = $probability
        fair_value = $printedValue
    }
}

if ([Math]::Abs([decimal]($probabilitySum - 1)) -gt 0.000000001) {
    throw 'Probabilities do not sum to one within 1e-9.'
}
if ($ReviewResults.Count -ne 4 -or $OutcomeNames.Count -ne 4 -or $Probabilities.Count -ne 4) {
    throw 'Outcome IDs, names, probabilities, and values are incomplete.'
}

$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$jsonRows = @()
foreach ($item in $jsonObjects) {
    $jsonRows += ('  {{"name":"{0}","probability":{1},"fair_value":{2}}}' -f `
        $item.name,
        ([decimal]$item.probability).ToString('0.00', $invariant),
        ([decimal]$item.fair_value).ToString('0.00', $invariant))
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsedJson = ConvertFrom-Json -InputObject $json
if (@($parsedJson).Count -ne 4) { throw 'JSON does not contain exactly four outcomes.' }
for ($i = 0; $i -lt 4; $i++) {
    $properties = @($parsedJson[$i].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties[0] -ne 'name' -or
        $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value') {
        throw 'JSON does not have exactly the required fields in the required form.'
    }
    $id = @($OutcomeNames.Keys)[$i]
    [decimal]$jsonProbability = $parsedJson[$i].probability
    [decimal]$jsonFairValue = $parsedJson[$i].fair_value
    [decimal]$tableFairValue = [decimal]::Round($ReviewResults[$id].PerShare, 2,
        [MidpointRounding]::AwayFromZero)
    if ($parsedJson[$i].name -ne $OutcomeNames[$id] -or
        $jsonProbability -ne $Probabilities[$id] -or $jsonFairValue -ne $tableFairValue) {
        throw 'JSON and the rounded outcome table do not match.'
    }
}

# Reproduce the two Compare-stage weighted effects from the sourced adjustments.
[decimal]$shareCountEffect = $CorrectedWeighted * ($Shares / $ReviewShares - 1)
[decimal]$dividendEffect = -(1 - $Probabilities['4']) * $PostBalanceSheetDividend / $ReviewShares

Write-Output ('Known decimal discount check: {0:N12} = {1:N12}' -f $knownFactor, $knownExpected)
Write-Output ('Review shares: {0:N6}; post-BS dividend: {1:N7}; excess assets: {2:N7}' -f `
    $ReviewShares, $PostBalanceSheetDividend, $ReviewExcessAssets)
Write-Output ('Probability sum: {0:N12}; weighted unrounded: {1:N6}; weighted from printed values: {2:N6}' -f `
    $probabilitySum, $weightedUnrounded, $weightedPrinted)
Write-Output ('Reproduced C1 weighted effect: {0:N4}; reproduced C2 weighted effect: {1:N4}' -f `
    $shareCountEffect, $dividendEffect)
Write-Output ('Maximum absolute difference from Compare values as printed: {0:N6}' -f $maximumPriorDifference)

foreach ($id in $OutcomeNames.Keys) {
    $result = $ReviewResults[$id]
    $sensitivity = $ReviewSensitivities[$id]
    Write-Output ('ID {0} {1}: value {2:N6}; PV explicit {3:N4}; PV terminal {4:N4}; P1 revenue {5:N4}; P10 revenue {6:N4}; P10 margin {7:P4}; terminal NI {8:N4}; terminal NOPAT {9:N4}' -f `
        $id, $OutcomeNames[$id], $result.PerShare, $result.PvExplicit, $result.PvTerminal,
        $result.Revenue1, $result.Revenue10, $result.Period10Margin,
        $result.TerminalNetInvestment, $result.TerminalNopat)
    Write-Output ('  Sensitivities: -100bp {0:N6}; +100bp {1:N6}; no new borrowing {2:N6}; held ratios {3:N6}' -f `
        $sensitivity.Minus100bp, $sensitivity.Plus100bp,
        $sensitivity.NoNewBorrowing, $sensitivity.HeldRatios)
}
Write-Output ('JSON parse and table-match check: passed')
Write-Output $json
