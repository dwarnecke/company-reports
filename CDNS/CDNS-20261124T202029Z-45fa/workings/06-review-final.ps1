# CDNS review-stage independent recomputation and final-table validation
# Units: USD millions except per-share values. All arithmetic uses [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----- Inputs to the review -----
$DriverScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
[decimal]$ReviewTreasuryYield = 0.0491
[decimal]$ReviewEquityRiskPremium = 0.0441
[decimal]$ReviewRate = $ReviewTreasuryYield + $ReviewEquityRiskPremium
[decimal]$OldRate = 0.0933
[decimal]$ReviewShares = 275.278
[decimal]$ReviewCash = 1452.020
[decimal]$ReviewLongTermInvestments = 145.037
[decimal]$ReviewMarketableEquity = 10.530
[decimal]$ReviewDebtSecurities = 80.663
[decimal]$ReviewDebt = 2633.242
[decimal]$ReviewBookEquity = 6875.251
[decimal]$ReviewTtmRevenue = 6132.096
[decimal]$ReviewMinimumCashRatio = 0.05
[decimal]$ReviewReceivables = 1110.591
[decimal]$ReviewInventory = 448.824
[decimal]$ReviewPrepaids = 342.452
[decimal]$ReviewCurrentOperatingLiabilities = 1817.670

$Expected = @(
    [ordered]@{ ID='1'; Name='Platform convergence'; Probability=[decimal]0.40; Exact=[decimal]133.995880; Printed=[decimal]134.00 },
    [ordered]@{ ID='2'; Name='Core fortress'; Probability=[decimal]0.40; Exact=[decimal]105.016179; Printed=[decimal]105.02 },
    [ordered]@{ ID='3'; Name='Workflow erosion'; Probability=[decimal]0.15; Exact=[decimal]47.397732; Printed=[decimal]47.40 },
    [ordered]@{ ID='4'; Name='Regulatory retreat'; Probability=[decimal]0.05; Exact=[decimal]83.188412; Printed=[decimal]83.19 }
)

$ExpectedSensitivities = @{
    '1' = [ordered]@{ Minus=[decimal]161.081567; Plus=[decimal]114.822189; NoPositive=[decimal]128.088455; Held=[decimal]141.881953 }
    '2' = [ordered]@{ Minus=[decimal]123.719905; Plus=[decimal]91.386223; NoPositive=[decimal]100.740400; Held=[decimal]107.643660 }
    '3' = [ordered]@{ Minus=[decimal]52.932955; Plus=[decimal]43.027356; NoPositive=[decimal]45.655293; Held=[decimal]49.139000 }
    '4' = [ordered]@{ Minus=[decimal]96.893768; Plus=[decimal]72.972875; NoPositive=[decimal]80.276259; Held=[decimal]79.838872 }
}

# Load the outcome drivers without using the refute-stage valuation function.
. $DriverScript | Out-Null

function Absolute-Decimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Max-ReviewDecimal([decimal]$Left, [decimal]$Right) {
    if ($Left -gt $Right) { return $Left }
    return $Right
}

function New-ReviewConfiguration {
    param([bool]$IncludeCurrentInvestments)
    [decimal]$currentInvestments = 0
    if ($IncludeCurrentInvestments) {
        $currentInvestments = $ReviewMarketableEquity + $ReviewDebtSecurities
    }
    [decimal]$minimumCash = $ReviewTtmRevenue * $ReviewMinimumCashRatio
    [decimal]$excessAssets = $ReviewCash - $minimumCash + $ReviewLongTermInvestments + $currentInvestments
    [decimal]$investedCapital = $ReviewDebt + $ReviewBookEquity - $excessAssets
    [decimal]$debtShare = $ReviewDebt / $investedCapital
    [decimal]$currentOperatingAssets = $ReviewReceivables + $ReviewInventory + $ReviewPrepaids - $currentInvestments
    [decimal]$openingWorkingCapital = $minimumCash + $currentOperatingAssets - $ReviewCurrentOperatingLiabilities
    [decimal]$openingLongLivedAssets = $investedCapital - $openingWorkingCapital
    return [pscustomobject]@{
        ExcessAssets=$excessAssets
        InvestedCapital=$investedCapital
        DebtShare=$debtShare
        CurrentOperatingAssetRatio=$currentOperatingAssets/$ReviewTtmRevenue
        OpeningWorkingCapital=$openingWorkingCapital
        OpeningLongLivedAssets=$openingLongLivedAssets
    }
}

function Invoke-ReviewCase {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate,
        [pscustomobject]$Configuration,
        [ValidateSet('Base','NoPositiveBorrowing','ZeroNetBorrowing')][string]$Funding = 'Base',
        [bool]$HoldPreFade = $false
    )

    [decimal[]]$fy27 = @(0,0,0)
    [decimal[]]$category = @(0,0,0)
    for ($c = 0; $c -lt 3; $c++) {
        $fy27[$c] = $Fy26CategoryRevenue[$c] * (1 + $Case.Fy27Growth[$c])
        $category[$c] = ($Q4CategoryRevenue[$c] * $Q4BridgeDays / $Q4Days) + ($fy27[$c] * $Fy27BridgeDays / $YearDays)
    }
    [decimal]$p1Revenue = $category[0] + $category[1] + $category[2]
    [decimal]$p1OperatingIncome = ($ImpliedQ4OperatingIncome * $Q4BridgeDays / $Q4Days) + (($fy27[0]+$fy27[1]+$fy27[2]) * $Case.Fy27Margin * $Fy27BridgeDays / $YearDays)
    [decimal]$p1Margin = $p1OperatingIncome / $p1Revenue

    [decimal]$debt = $ReviewDebt
    [decimal]$workingCapital = $Configuration.OpeningWorkingCapital
    [decimal]$longLivedAssets = $Configuration.OpeningLongLivedAssets
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $category[0] *= 1 + $Case.CoreGrowth[$i]
            $category[1] *= 1 + $Case.IpGrowth[$i]
            $category[2] *= 1 + $Case.SdaGrowth[$i]
        }
        [decimal]$revenue = $category[0] + $category[1] + $category[2]
        [decimal]$margin = if ($period -eq 1) { $p1Margin } else { $Case.Margin[$i] }
        [decimal]$daRatio = $Case.Da[$i]
        [decimal]$capexRatio = $Case.Capex[$i]
        [decimal]$wcRatio = $Case.WorkingCapital[$i]
        if ($HoldPreFade -and $period -ge 4) {
            $margin = $Case.Margin[2]
            $daRatio = $Case.Da[2]
            $capexRatio = $Case.Capex[2]
            $wcRatio = $Case.WorkingCapital[2]
        }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interestExpense = $debt * $DebtCoupon
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$tax = (Max-ReviewDecimal $pretaxIncome 0) * $Case.Tax[$i]
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $Case.Other[$i]
        [decimal]$endingWorkingCapital = $revenue * $wcRatio
        [decimal]$workingCapitalInvestment = $endingWorkingCapital - $workingCapital
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$plannedBorrowing = $Configuration.DebtShare * $netInvestment
        [decimal]$netBorrowing = $plannedBorrowing
        if ($Funding -eq 'NoPositiveBorrowing' -and $plannedBorrowing -gt 0) { $netBorrowing = 0 }
        if ($Funding -eq 'ZeroNetBorrowing') { $netBorrowing = 0 }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome - $netInvestment + $netBorrowing

        [decimal]$endingLongLivedAssets = $longLivedAssets + $capex + $otherReinvestment - $da
        [decimal]$endingInvestedCapital = $endingWorkingCapital + $endingLongLivedAssets
        [decimal]$endingEquity = $endingInvestedCapital - $endingDebt
        [decimal]$minimumCash = $revenue * $ReviewMinimumCashRatio
        [decimal]$currentOperatingAssets = $revenue * $Configuration.CurrentOperatingAssetRatio
        [decimal]$currentOperatingLiabilities = $minimumCash + $currentOperatingAssets - $endingWorkingCapital
        [decimal]$balanceError = ($minimumCash + $currentOperatingAssets + $endingLongLivedAssets) - ($currentOperatingLiabilities + $endingDebt + $endingEquity)
        $balanceError = Absolute-Decimal $balanceError
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $discountFactor /= 1 + $Rate
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; Margin=$margin; OperatingIncome=$operatingIncome
            NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; Debt=$endingDebt; DiscountFactor=$discountFactor
            PresentValue=$presentValue; BalanceError=$balanceError
        }
        $debt = $endingDebt
        $workingCapital = $endingWorkingCapital
        $longLivedAssets = $endingLongLivedAssets
    }

    $p10 = $rows[-1]
    [decimal]$terminalR = if ($Case.RAtRate) { $Rate } else { $Case.R }
    [decimal]$p11Revenue = $p10.Revenue * (1 + $Case.G)
    [decimal]$p11OperatingIncome = $p11Revenue * $p10.Margin
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $Case.Tax[9])
    [decimal]$p11NetIncome = ($p11OperatingIncome - ($p10.Debt * $DebtCoupon)) * (1 - $Case.Tax[9])
    [decimal]$p11NetInvestment = ($Case.G / $terminalR) * $p11Nopat
    [decimal]$p11PlannedBorrowing = $Configuration.DebtShare * $p11NetInvestment
    [decimal]$p11NetBorrowing = $p11PlannedBorrowing
    if ($Funding -eq 'NoPositiveBorrowing' -and $p11PlannedBorrowing -gt 0) { $p11NetBorrowing = 0 }
    if ($Funding -eq 'ZeroNetBorrowing') { $p11NetBorrowing = 0 }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11NetBorrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $Case.G)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $Configuration.ExcessAssets
    [decimal]$equity = Max-ReviewDecimal $unflooredEquity 0

    return [pscustomobject]@{
        ID=$Case.ID; PerShare=$equity/$ReviewShares; Rows=$rows
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; TerminalValue=$terminalValue
        P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment
        P11OwnerCashFlow=$p11OwnerCashFlow; MaxBalanceError=$maxBalanceError
    }
}

function Invoke-ReviewSet {
    param(
        [decimal]$Rate,
        [pscustomobject]$Configuration,
        [ValidateSet('Base','NoPositiveBorrowing','ZeroNetBorrowing')][string]$Funding = 'Base',
        [bool]$HoldPreFade = $false
    )
    $results = @{}
    [decimal]$weighted = 0
    foreach ($case in $Cases) {
        $result = Invoke-ReviewCase -Case $case -Rate $Rate -Configuration $Configuration -Funding $Funding -HoldPreFade $HoldPreFade
        $results[$case.ID] = $result
        $weighted += $case.Probability * $result.PerShare
    }
    return [pscustomobject]@{ Results=$results; Weighted=$weighted }
}

# Small known decimal calculation.
[decimal]$KnownPv = [decimal]100 / (1 + [decimal]0.10)
if ((Absolute-Decimal ($KnownPv - [decimal]90.909090909091)) -gt [decimal]0.000000000001) {
    throw 'Known decimal discount check failed.'
}

$OldConfiguration = New-ReviewConfiguration -IncludeCurrentInvestments $false
$FinalConfiguration = New-ReviewConfiguration -IncludeCurrentInvestments $true
$OldSet = Invoke-ReviewSet -Rate $OldRate -Configuration $OldConfiguration
$R1Set = Invoke-ReviewSet -Rate $ReviewRate -Configuration $OldConfiguration
$FinalSet = Invoke-ReviewSet -Rate $ReviewRate -Configuration $FinalConfiguration
$NoPositiveSet = Invoke-ReviewSet -Rate $ReviewRate -Configuration $FinalConfiguration -Funding NoPositiveBorrowing
$ZeroBorrowSet = Invoke-ReviewSet -Rate $ReviewRate -Configuration $FinalConfiguration -Funding ZeroNetBorrowing
$MinusSet = Invoke-ReviewSet -Rate ($ReviewRate - [decimal]0.01) -Configuration $FinalConfiguration
$PlusSet = Invoke-ReviewSet -Rate ($ReviewRate + [decimal]0.01) -Configuration $FinalConfiguration
$HeldSet = Invoke-ReviewSet -Rate $ReviewRate -Configuration $FinalConfiguration -HoldPreFade $true

[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
foreach ($expectedOutcome in $Expected) {
    $probabilitySum += $expectedOutcome.Probability
    $printedWeighted += $expectedOutcome.Probability * $expectedOutcome.Printed
    $actual = $FinalSet.Results[$expectedOutcome.ID]
    if ((Absolute-Decimal ($actual.PerShare - $expectedOutcome.Exact)) -gt [decimal]0.000001) {
        throw "Outcome $($expectedOutcome.ID) exact value mismatch."
    }
    if ($actual.MaxBalanceError -gt [decimal]0.000000001) {
        throw "Outcome $($expectedOutcome.ID) balance sheet does not balance."
    }
    if ([decimal]::Round($actual.PerShare,2,[MidpointRounding]::AwayFromZero) -ne $expectedOutcome.Printed) {
        throw "Outcome $($expectedOutcome.ID) printed value mismatch."
    }
    [decimal]$stepUnits = $expectedOutcome.Probability / [decimal]0.05
    if ($stepUnits -ne [decimal]::Truncate($stepUnits)) {
        throw "Outcome $($expectedOutcome.ID) probability is not in 0.05 steps."
    }
    $expectedSensitivity = $ExpectedSensitivities[$expectedOutcome.ID]
    if ((Absolute-Decimal ($MinusSet.Results[$expectedOutcome.ID].PerShare - $expectedSensitivity.Minus)) -gt [decimal]0.000001) { throw "Minus sensitivity mismatch for $($expectedOutcome.ID)." }
    if ((Absolute-Decimal ($PlusSet.Results[$expectedOutcome.ID].PerShare - $expectedSensitivity.Plus)) -gt [decimal]0.000001) { throw "Plus sensitivity mismatch for $($expectedOutcome.ID)." }
    if ((Absolute-Decimal ($NoPositiveSet.Results[$expectedOutcome.ID].PerShare - $expectedSensitivity.NoPositive)) -gt [decimal]0.000001) { throw "No-positive-borrowing sensitivity mismatch for $($expectedOutcome.ID)." }
    if ((Absolute-Decimal ($HeldSet.Results[$expectedOutcome.ID].PerShare - $expectedSensitivity.Held)) -gt [decimal]0.000001) { throw "Held-ratio sensitivity mismatch for $($expectedOutcome.ID)." }
}
if ((Absolute-Decimal ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }

# Validate the final JSON shape and contents without writing it.
$jsonText = @'
[
  {"name": "Platform convergence", "probability": 0.40, "fair_value": 134.00},
  {"name": "Core fortress", "probability": 0.40, "fair_value": 105.02},
  {"name": "Workflow erosion", "probability": 0.15, "fair_value": 47.40},
  {"name": "Regulatory retreat", "probability": 0.05, "fair_value": 83.19}
]
'@
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne $Expected.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $Expected.Count; $i++) {
    $properties = @($json[$i].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties[0] -ne 'name' -or $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value') {
        throw "JSON shape mismatch at index $i."
    }
    if ($json[$i].name -ne $Expected[$i].Name -or [decimal]$json[$i].probability -ne $Expected[$i].Probability -or [decimal]$json[$i].fair_value -ne $Expected[$i].Printed) {
        throw "JSON content mismatch at index $i."
    }
}

Write-Output ('known_pv={0:N12}' -f $KnownPv)
Write-Output ('r={0:P4}; excess_assets={1:N6}; invested_capital={2:N6}; L={3:P9}' -f $ReviewRate,$FinalConfiguration.ExcessAssets,$FinalConfiguration.InvestedCapital,$FinalConfiguration.DebtShare)
Write-Output ('probability_sum={0:N12}; exact_weighted={1:N12}; printed_weighted={2:N12}; printed_weighted_rounded={3:N2}' -f $probabilitySum,$FinalSet.Weighted,$printedWeighted,[decimal]::Round($printedWeighted,2,[MidpointRounding]::AwayFromZero))
Write-Output ('R1_weighted_effect={0:N12}' -f ($R1Set.Weighted-$OldSet.Weighted))
Write-Output ('R2_weighted_effect={0:N12}' -f ($FinalSet.Weighted-$R1Set.Weighted))
Write-Output ('R3_weighted_stress_effect={0:N12}' -f ($NoPositiveSet.Weighted-$ZeroBorrowSet.Weighted))
foreach ($expectedOutcome in $Expected) {
    $actual = $FinalSet.Results[$expectedOutcome.ID]
    Write-Output ('id={0}; name={1}; probability={2:N2}; recomputed={3:N12}; prior={4:N6}; printed={5:N2}; terminal={6:N6}; pv_explicit={7:N6}; pv_terminal={8:N6}; balance_error={9:N12}' -f $expectedOutcome.ID,$expectedOutcome.Name,$expectedOutcome.Probability,$actual.PerShare,$expectedOutcome.Exact,$expectedOutcome.Printed,$actual.TerminalValue,$actual.PvExplicit,$actual.PvTerminal,$actual.MaxBalanceError)
}
Write-Output 'json_valid=true'
