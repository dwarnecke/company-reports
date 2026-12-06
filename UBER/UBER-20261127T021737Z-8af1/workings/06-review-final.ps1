[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Review inputs. Monetary amounts and share counts are USD millions except rates.
[decimal]$ReviewedDeliveryHeroDebtEuro = 5098
[decimal]$ReviewedEuroToUsd = 1.0975
[decimal]$ReviewedNciNumerator = 98
[decimal]$ReviewedNciDenominator = 3267
[decimal]$AppliedNciRate = 0.03
[decimal]$ValueTolerance = 0.005
[decimal]$ProbabilityTolerance = 0.000000001

# Import only the model-stage driver arrays and constants. The refute audit is
# deliberately not imported, so its corrected calculations are recomputed here.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Get-ReviewPower {
    param([decimal]$Base, [int]$Exponent)
    [decimal]$result = 1
    for ($i = 0; $i -lt $Exponent; $i++) { $result *= $Base }
    return $result
}

if ((Get-ReviewPower 1.05 2) -ne [decimal]1.1025) { throw 'Decimal power check failed.' }

[decimal]$ReviewedDeliveryHeroDebtUsd = $ReviewedDeliveryHeroDebtEuro * $ReviewedEuroToUsd
[decimal]$ObservedNciRate = $ReviewedNciNumerator / $ReviewedNciDenominator

function Invoke-ReviewValuation {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [decimal]$AcquiredDebtAtPeriod1End = 0,
        [decimal]$NciRate = $NciShareOfPostTaxIncome,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$mobility = 0
    [decimal]$delivery = 0
    [decimal]$freight = 0
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNwc
    [decimal]$dta = $OpeningDeferredTaxAsset
    [decimal]$netFixedAssets = $OpeningNetFixedOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$explicitPv = 0
    [decimal]$maximumBalanceError = 0
    $schedule = @()

    for ($periodIndex = 0; $periodIndex -lt 10; $periodIndex++) {
        [int]$ratioIndex = $periodIndex
        if ($HoldPreFadeRatios -and $periodIndex -gt 4) { $ratioIndex = 4 }

        if ($periodIndex -eq 0) {
            [decimal]$mobility2027 = $Q42026MobilityAnnualized * (1 + $Scenario.MobilityGrowth[0])
            [decimal]$delivery2027 = $Q42026DeliveryAnnualized * (1 + $Scenario.DeliveryGrowth[0])
            [decimal]$freight2027 = $Q42026FreightAnnualized * (1 + $Scenario.FreightGrowth[0])
            $mobility = ($Q42026MobilityAnnualized + (11 * $mobility2027)) / 12
            $delivery = ($Q42026DeliveryAnnualized + (11 * $delivery2027)) / 12
            $freight = ($Q42026FreightAnnualized + (11 * $freight2027)) / 12
        }
        else {
            $mobility *= 1 + $Scenario.MobilityGrowth[$periodIndex]
            $delivery *= 1 + $Scenario.DeliveryGrowth[$periodIndex]
            if ($periodIndex -eq 1) { $delivery += $Scenario.AcquiredDeliveryRevenueP2 }
            $freight *= 1 + $Scenario.FreightGrowth[$periodIndex]
        }

        [decimal]$revenue = $mobility + $delivery + $freight
        [decimal]$ebit = $revenue * $Scenario.OperatingMargin[$ratioIndex]
        [decimal]$dAndA = $revenue * $Scenario.DandARatio[$ratioIndex]
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $Scenario.InterestRate[$periodIndex]
        [decimal]$pretax = $ebit - $interest
        [decimal]$bookTax = 0
        [decimal]$cashTax = 0
        if ($pretax -gt 0) {
            $bookTax = $pretax * $BookTaxRate
            $cashTax = $pretax * $Scenario.CashTaxRate[$periodIndex]
        }

        [decimal]$dtaUsed = $bookTax - $cashTax
        if ($dtaUsed -lt 0) { $dtaUsed = 0 }
        if ($dtaUsed -gt $dta) { $dtaUsed = $dta }
        $dta -= $dtaUsed

        [decimal]$netIncomeCommon = $pretax - $bookTax
        if ($netIncomeCommon -gt 0) { $netIncomeCommon *= 1 - $NciRate }

        [decimal]$capex = $revenue * $Scenario.CapexRatio[$ratioIndex]
        [decimal]$targetNwc = $revenue * $Scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = ($targetNwc - $nwc) - $dtaUsed
        [decimal]$otherInvestment = $Scenario.OtherReinvestmentFixed[$periodIndex] + ($revenue * $Scenario.OtherReinvestmentRatio[$periodIndex])
        [decimal]$netInvestment = $capex - $dAndA + $workingCapitalInvestment + $otherInvestment

        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) {
            [decimal]$formulaInvestment = $netInvestment
            if ($periodIndex -eq 0) { $formulaInvestment -= $DealAndEzCaterCashP1 }
            $netBorrowing = $DebtShare * $formulaInvestment
            if ($periodIndex -eq 0) { $netBorrowing += $DealDebtBorrowingP1 }
        }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }

        [decimal]$ownerCash = $netIncomeCommon + $dAndA - $capex - $workingCapitalInvestment - $otherInvestment + $netBorrowing
        [decimal]$endingDebt = $debt + $netBorrowing
        if ($periodIndex -eq 0) { $endingDebt += $AcquiredDebtAtPeriod1End }

        $discountFactor *= 1 + $Rate
        $explicitPv += $ownerCash / $discountFactor

        [decimal]$grossOperatingAssets = $revenue * $Scenario.GrossOperatingAssetRatio[$ratioIndex]
        [decimal]$operatingLiabilities = $grossOperatingAssets - $targetNwc
        $netFixedAssets += $capex + $otherInvestment - $dAndA
        [decimal]$operatingAssets = $grossOperatingAssets + $netFixedAssets + $dta
        [decimal]$equity = $operatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceError = $operatingAssets - $operatingLiabilities - $endingDebt - $equity
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }

        $schedule += [pscustomobject]@{
            Period = $periodIndex + 1
            Revenue = $revenue
            OperatingMargin = $Scenario.OperatingMargin[$ratioIndex]
            OpeningDebt = $openingDebt
            Interest = $interest
            NetIncomeCommon = $netIncomeCommon
            OwnerCash = $ownerCash
            EndingDebt = $endingDebt
            BalanceError = $balanceError
        }

        $debt = $endingDebt
        $nwc = $targetNwc
    }

    $period10 = $schedule[-1]
    [decimal]$period11Revenue = $period10.Revenue * (1 + $Scenario.G)
    [decimal]$period11Ebit = $period11Revenue * $period10.OperatingMargin
    [decimal]$period11Nopat = $period11Ebit * (1 - $BookTaxRate)
    [decimal]$period11Pretax = $period11Ebit - ($period10.EndingDebt * $Scenario.InterestRate[9])
    [decimal]$period11NetIncome = $period11Pretax * (1 - $BookTaxRate)
    if ($period11NetIncome -gt 0) { $period11NetIncome *= 1 - $NciRate }

    [decimal]$terminalReturn = $Scenario.R
    if ($Scenario.R -eq $DiscountRate) { $terminalReturn = $Rate }
    [decimal]$period11NetInvestment = ($Scenario.G / $terminalReturn) * $period11Nopat
    [decimal]$period11Borrowing = 0
    if (-not $NoNewBorrowing) { $period11Borrowing = $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCash = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCash / ($Rate - $Scenario.G)
    [decimal]$terminalPv = $terminalValue / $discountFactor
    [decimal]$unflooredEquity = $explicitPv + $terminalPv + $ExcessAssets
    [decimal]$flooredEquity = $unflooredEquity
    if ($flooredEquity -lt 0) { $flooredEquity = 0 }

    return [pscustomobject]@{
        Id = $Scenario.Id
        Schedule = $schedule
        ExplicitPv = $explicitPv
        Period11Nopat = $period11Nopat
        Period11NetInvestment = $period11NetInvestment
        Period11OwnerCash = $period11OwnerCash
        TerminalValue = $terminalValue
        TerminalPv = $terminalPv
        UnflooredEquity = $unflooredEquity
        PerShare = $flooredEquity / $DilutedShares
        MaximumBalanceError = $maximumBalanceError
    }
}

$published = @{
    O1 = [pscustomobject]@{ Name='Platform Orchestrator'; Probability=[decimal]0.30; Original=[decimal]154.80; DebtOnly=[decimal]153.47; Final=[decimal]151.85; Minus=[decimal]185.53; Plus=[decimal]128.22; NoDebt=[decimal]135.17; Hold=[decimal]132.58 }
    O2 = [pscustomobject]@{ Name='Hybrid Marketplace'; Probability=[decimal]0.35; Original=[decimal]112.14; DebtOnly=[decimal]110.87; Final=[decimal]109.74; Minus=[decimal]130.83; Plus=[decimal]94.49; NoDebt=[decimal]99.06; Hold=[decimal]99.56 }
    O3 = [pscustomobject]@{ Name='Regulated Network'; Probability=[decimal]0.15; Original=[decimal]53.12; DebtOnly=[decimal]51.88; Final=[decimal]51.38; Minus=[decimal]59.35; Plus=[decimal]45.46; NoDebt=[decimal]45.09; Hold=[decimal]48.11 }
    O4 = [pscustomobject]@{ Name='Autonomy Bypass'; Probability=[decimal]0.15; Original=[decimal]38.03; DebtOnly=[decimal]36.83; Final=[decimal]36.47; Minus=[decimal]40.67; Plus=[decimal]33.21; NoDebt=[decimal]30.35; Hold=[decimal]36.58 }
    O5 = [pscustomobject]@{ Name='Acquisition Repair'; Probability=[decimal]0.05; Original=[decimal]49.04; DebtOnly=[decimal]47.75; Final=[decimal]47.27; Minus=[decimal]55.47; Plus=[decimal]41.24; NoDebt=[decimal]39.78; Hold=[decimal]33.58 }
}

[decimal]$probabilitySum = 0
[decimal]$weightedOriginal = 0
[decimal]$weightedDebtOnly = 0
[decimal]$weightedFinalExact = 0
[decimal]$weightedFromPrinted = 0
$reviewedFinal = @()

Write-Output ("SANITY|1.05^2={0}|DebtUSD={1}|ObservedNCI={2:P6}|AppliedNCI={3:P2}" -f (Get-ReviewPower 1.05 2),$ReviewedDeliveryHeroDebtUsd,$ObservedNciRate,$AppliedNciRate)
Write-Output 'REVIEW|ID|OriginalRecompute|DebtOnlyRecompute|FinalRecompute|FinalPrinted|P1InterestDifference|P2InterestDifference|MaxBalanceError|P11NOPAT|P11NetInvestment|P11OwnerCash|TerminalValue'

foreach ($scenario in $Scenarios) {
    if (-not $published.ContainsKey($scenario.Id)) { throw "Missing published outcome $($scenario.Id)." }
    $expected = $published[$scenario.Id]
    if ($scenario.Name -ne $expected.Name) { throw "Name mismatch for $($scenario.Id)." }
    if ($scenario.Probability -ne $expected.Probability) { throw "Probability mismatch for $($scenario.Id)." }

    [decimal]$stepUnits = $scenario.Probability * 20
    if ($stepUnits -ne [decimal]::Truncate($stepUnits)) { throw "Probability step failure for $($scenario.Id)." }

    $original = Invoke-ReviewValuation -Scenario $scenario
    $debtOnly = Invoke-ReviewValuation -Scenario $scenario -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd
    $final = Invoke-ReviewValuation -Scenario $scenario -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd -NciRate $AppliedNciRate
    $minus = Invoke-ReviewValuation -Scenario $scenario -Rate ($DiscountRate - [decimal]0.01) -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd -NciRate $AppliedNciRate
    $plus = Invoke-ReviewValuation -Scenario $scenario -Rate ($DiscountRate + [decimal]0.01) -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd -NciRate $AppliedNciRate
    $noDebt = Invoke-ReviewValuation -Scenario $scenario -NoNewBorrowing -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd -NciRate $AppliedNciRate
    $hold = Invoke-ReviewValuation -Scenario $scenario -HoldPreFadeRatios -AcquiredDebtAtPeriod1End $ReviewedDeliveryHeroDebtUsd -NciRate $AppliedNciRate

    $checks = @(
        @($original.PerShare,$expected.Original,'original'),
        @($debtOnly.PerShare,$expected.DebtOnly,'debt-only'),
        @($final.PerShare,$expected.Final,'final'),
        @($minus.PerShare,$expected.Minus,'minus-100bp'),
        @($plus.PerShare,$expected.Plus,'plus-100bp'),
        @($noDebt.PerShare,$expected.NoDebt,'no-new-borrowing'),
        @($hold.PerShare,$expected.Hold,'held-ratios')
    )
    foreach ($check in $checks) {
        [decimal]$difference = [decimal]$check[0] - [decimal]$check[1]
        if ($difference -lt 0) { $difference = -$difference }
        if ($difference -ge $ValueTolerance) { throw "$($scenario.Id) $($check[2]) differs from published value." }
    }

    [decimal]$p1InterestDifference = $final.Schedule[0].Interest - $original.Schedule[0].Interest
    [decimal]$p2InterestDifference = $debtOnly.Schedule[1].Interest - $original.Schedule[1].Interest
    [decimal]$expectedP2Difference = $ReviewedDeliveryHeroDebtUsd * $scenario.InterestRate[1]
    if ($p1InterestDifference -ne 0) { throw "Acquired debt was charged before closing in $($scenario.Id)." }
    if ($p2InterestDifference -ne $expectedP2Difference) { throw "Acquired debt interest timing failed in $($scenario.Id)." }
    if ($final.MaximumBalanceError -ne 0) { throw "Balance sheet failed in $($scenario.Id)." }

    $probabilitySum += $scenario.Probability
    $weightedOriginal += $scenario.Probability * $original.PerShare
    $weightedDebtOnly += $scenario.Probability * $debtOnly.PerShare
    $weightedFinalExact += $scenario.Probability * $final.PerShare
    $weightedFromPrinted += $expected.Probability * $expected.Final
    $reviewedFinal += $final

    Write-Output ("REVIEW|{0}|{1:N4}|{2:N4}|{3:N4}|{4:N2}|{5:N4}|{6:N4}|{7}|{8:N1}|{9:N1}|{10:N1}|{11:N1}" -f $scenario.Id,$original.PerShare,$debtOnly.PerShare,$final.PerShare,$expected.Final,$p1InterestDifference,$p2InterestDifference,$final.MaximumBalanceError,$final.Period11Nopat,$final.Period11NetInvestment,$final.Period11OwnerCash,$final.TerminalValue)
}

if (($probabilitySum - 1) -gt $ProbabilityTolerance -or ($probabilitySum - 1) -lt -$ProbabilityTolerance) { throw 'Probabilities do not sum to one.' }
if ($published.Count -ne $Scenarios.Count) { throw 'Outcome count mismatch.' }

[decimal]$weightedPrintedToCent = [decimal]::Round($weightedFromPrinted,2,[MidpointRounding]::ToEven)
[decimal]$weightedExactToCent = [decimal]::Round($weightedFinalExact,2,[MidpointRounding]::ToEven)
if ($weightedPrintedToCent -ne [decimal]99.50) { throw 'Weighted value from printed table failed.' }
if ($weightedExactToCent -ne [decimal]99.50) { throw 'Weighted value from exact schedules failed.' }

$jsonObjects = @()
foreach ($scenario in $Scenarios) {
    $expected = $published[$scenario.Id]
    $jsonObjects += [ordered]@{
        name = $expected.Name
        probability = [decimal]$expected.Probability
        fair_value = [decimal]$expected.Final
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Compress
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne $Scenarios.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $Scenarios.Count; $i++) {
    $properties = @($parsedJson[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw "JSON schema mismatch at index $i." }
    $expected = $published[$Scenarios[$i].Id]
    if ($parsedJson[$i].name -ne $expected.Name -or [decimal]$parsedJson[$i].probability -ne $expected.Probability -or [decimal]$parsedJson[$i].fair_value -ne $expected.Final) { throw "JSON value mismatch at index $i." }
}

Write-Output ("WEIGHTED|ProbabilitySum={0}|OriginalExact={1:N4}|DebtOnlyExact={2:N4}|FinalExact={3:N4}|FromPrintedRaw={4}|FromPrintedToEvenCent={5:N2}|R1Effect={6:N4}|R2Effect={7:N4}|TotalEffect={8:N4}" -f $probabilitySum,$weightedOriginal,$weightedDebtOnly,$weightedFinalExact,$weightedFromPrinted,$weightedPrintedToCent,($weightedDebtOnly-$weightedOriginal),($weightedFinalExact-$weightedDebtOnly),($weightedFinalExact-$weightedOriginal))
Write-Output ("JSON|{0}" -f $jsonText)
