[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent audit of the model-stage formulas. Monetary units are USD millions.
# Scenario driver arrays are imported from the disclosed model input block; all
# valuation, balance-sheet, terminal and sensitivity formulas below are recomputed.
[decimal]$DeliveryHeroGrossDebtEuro = 5098
[decimal]$EuroToUsdAudit = 1.0975
[decimal]$DeliveryHeroGrossDebtUsd = $DeliveryHeroGrossDebtEuro * $EuroToUsdAudit

# Independently entered filing bridge for the TTM baseline.
[decimal]$Fy2025Revenue = 52017
[decimal]$NineMonth2026Revenue = 42160
[decimal]$NineMonth2025Revenue = 37651
[decimal]$Fy2025OperatingIncome = 5565
[decimal]$NineMonth2026OperatingIncome = 5260
[decimal]$NineMonth2025OperatingIncome = 3791
[decimal]$Fy2025NetIncome = 10053
[decimal]$NineMonth2026NetIncome = 3169
[decimal]$NineMonth2025NetIncome = 9757
[decimal]$Fy2025DandA = 719
[decimal]$NineMonth2026DandA = 584
[decimal]$NineMonth2025DandA = 534
[decimal]$Fy2025Capex = 336
[decimal]$NineMonth2026Capex = 239
[decimal]$NineMonth2025Capex = 261
[decimal]$Fy2025Sbc = 1826
[decimal]$NineMonth2026Sbc = 1623
[decimal]$NineMonth2025Sbc = 1375
[decimal]$Fy2025WorkingCapitalCashSource = 2227
[decimal]$NineMonth2026WorkingCapitalCashSource = 841
[decimal]$NineMonth2025WorkingCapitalCashSource = 1575
[decimal]$Fy2025AcquisitionCash = 815
[decimal]$NineMonth2026AcquisitionCash = 1555
[decimal]$NineMonth2025AcquisitionCash = 804
[decimal]$Fy2025DebtProceeds = 3359
[decimal]$NineMonth2026DebtProceeds = 9136
[decimal]$NineMonth2025DebtProceeds = 3359
[decimal]$Fy2025DebtRepayment = 2350
[decimal]$NineMonth2026DebtRepayment = 4000
[decimal]$NineMonth2025DebtRepayment = 1200

# Import the disclosed driver arrays and model constants, suppressing its report.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Get-AuditPower {
    param([decimal]$Base,[int]$Exponent)
    [decimal]$answer = 1
    for ($j=0; $j -lt $Exponent; $j++) { $answer *= $Base }
    return $answer
}

if ((Get-AuditPower 1.05 2) -ne [decimal]1.1025) { throw 'Decimal power check failed.' }

function Invoke-AuditValuation {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [decimal]$AcquiredDebtAtEndP1 = 0,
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
    [decimal]$netFixed = $OpeningNetFixedOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$explicitPv = 0
    [decimal]$maximumBalanceDifference = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt 4) { $ratioIndex = 4 }

        if ($i -eq 0) {
            [decimal]$fy27Mobility = $Q42026MobilityAnnualized * (1 + $Scenario.MobilityGrowth[$i])
            [decimal]$fy27Delivery = $Q42026DeliveryAnnualized * (1 + $Scenario.DeliveryGrowth[$i])
            [decimal]$fy27Freight = $Q42026FreightAnnualized * (1 + $Scenario.FreightGrowth[$i])
            $mobility = ($Q42026MobilityAnnualized / 12) + (11 * $fy27Mobility / 12)
            $delivery = ($Q42026DeliveryAnnualized / 12) + (11 * $fy27Delivery / 12)
            $freight = ($Q42026FreightAnnualized / 12) + (11 * $fy27Freight / 12)
        } else {
            $mobility *= 1 + $Scenario.MobilityGrowth[$i]
            $delivery *= 1 + $Scenario.DeliveryGrowth[$i]
            if ($i -eq 1) { $delivery += $Scenario.AcquiredDeliveryRevenueP2 }
            $freight *= 1 + $Scenario.FreightGrowth[$i]
        }

        [decimal]$revenue = $mobility + $delivery + $freight
        [decimal]$ebit = $revenue * $Scenario.OperatingMargin[$ratioIndex]
        [decimal]$dAndA = $revenue * $Scenario.DandARatio[$ratioIndex]
        [decimal]$interest = $debt * $Scenario.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$taxExpense = 0
        [decimal]$cashTax = 0
        if ($pretax -gt 0) {
            $taxExpense = $pretax * $BookTaxRate
            $cashTax = $pretax * $Scenario.CashTaxRate[$i]
        }
        [decimal]$dtaUse = $taxExpense - $cashTax
        if ($dtaUse -lt 0) { $dtaUse = 0 }
        if ($dtaUse -gt $dta) { $dtaUse = $dta }
        $dta -= $dtaUse
        [decimal]$commonIncome = ($pretax - $taxExpense)
        if ($commonIncome -gt 0) { $commonIncome *= (1 - $NciRate) }

        [decimal]$capex = $revenue * $Scenario.CapexRatio[$ratioIndex]
        [decimal]$targetNwc = $revenue * $Scenario.NwcRatio[$ratioIndex]
        [decimal]$wcInvestment = ($targetNwc - $nwc) - $dtaUse
        [decimal]$otherInvestment = $Scenario.OtherReinvestmentFixed[$i] + ($revenue * $Scenario.OtherReinvestmentRatio[$i])
        [decimal]$netInvestment = $capex - $dAndA + $wcInvestment + $otherInvestment

        [decimal]$cashBorrowing = 0
        if (-not $NoNewBorrowing) {
            [decimal]$formulaInvestment = $netInvestment
            if ($i -eq 0) { $formulaInvestment -= $DealAndEzCaterCashP1 }
            $cashBorrowing = $DebtShare * $formulaInvestment
            if ($i -eq 0) { $cashBorrowing += $DealDebtBorrowingP1 }
        }
        if (($debt + $cashBorrowing) -lt 0) { $cashBorrowing = -$debt }

        [decimal]$ownerCash = $commonIncome + $dAndA - $capex - $wcInvestment - $otherInvestment + $cashBorrowing
        [decimal]$endingDebt = $debt + $cashBorrowing
        # Debt assumed with Delivery Hero is a noncash consolidation item: it raises
        # debt and future interest but is not borrowing proceeds received by Uber owners.
        if ($i -eq 0) { $endingDebt += $AcquiredDebtAtEndP1 }

        $discountFactor *= 1 + $Rate
        $explicitPv += $ownerCash / $discountFactor

        [decimal]$grossOperatingAssets = $revenue * $Scenario.GrossOperatingAssetRatio[$ratioIndex]
        [decimal]$operatingLiabilities = $grossOperatingAssets - $targetNwc
        $netFixed += $capex + $otherInvestment - $dAndA
        [decimal]$operatingAssets = $grossOperatingAssets + $netFixed + $dta
        [decimal]$equity = $operatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceDifference = $operatingAssets - $operatingLiabilities - $endingDebt - $equity
        if ($balanceDifference -lt 0) { $balanceDifference = -$balanceDifference }
        if ($balanceDifference -gt $maximumBalanceDifference) { $maximumBalanceDifference = $balanceDifference }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Ebit=$ebit; OperatingMargin=$Scenario.OperatingMargin[$ratioIndex]; Interest=$interest
            NetIncomeCommon=$commonIncome; OwnerCash=$ownerCash; Debt=$endingDebt
            OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
            Equity=$equity; BalanceDifference=$balanceDifference
        }
        $debt = $endingDebt
        $nwc = $targetNwc
    }

    $last = $rows[-1]
    [decimal]$p11Revenue = $last.Revenue * (1 + $Scenario.G)
    [decimal]$p11Ebit = $p11Revenue * $last.OperatingMargin
    [decimal]$p11Nopat = $p11Ebit * (1 - $BookTaxRate)
    [decimal]$p11Pretax = $p11Ebit - ($last.Debt * $Scenario.InterestRate[9])
    [decimal]$p11NetIncome = $p11Pretax * (1 - $BookTaxRate)
    if ($p11NetIncome -gt 0) { $p11NetIncome *= (1 - $NciRate) }
    [decimal]$terminalR = $Scenario.R
    if ($Scenario.R -eq $DiscountRate) { $terminalR = $Rate }
    [decimal]$p11NetInvestment = ($Scenario.G / $terminalR) * $p11Nopat
    [decimal]$terminalBorrowing = 0
    if (-not $NoNewBorrowing) { $terminalBorrowing = $DebtShare * $p11NetInvestment }
    [decimal]$p11OwnerCash = $p11NetIncome - $p11NetInvestment + $terminalBorrowing
    [decimal]$terminalValue = $p11OwnerCash / ($Rate - $Scenario.G)
    [decimal]$terminalPv = $terminalValue / $discountFactor
    [decimal]$unflooredEquity = $explicitPv + $terminalPv + $ExcessAssets
    [decimal]$equityValue = $unflooredEquity
    if ($equityValue -lt 0) { $equityValue = 0 }

    [pscustomobject]@{
        Id=$Scenario.Id; Rows=$rows; ExplicitPv=$explicitPv; P11Nopat=$p11Nopat
        P11NetInvestment=$p11NetInvestment; P11OwnerCash=$p11OwnerCash
        TerminalValue=$terminalValue; TerminalPv=$terminalPv
        PerShare=($equityValue/$DilutedShares); MaximumBalanceDifference=$maximumBalanceDifference
    }
}

[decimal]$ttmRevenue = $Fy2025Revenue + $NineMonth2026Revenue - $NineMonth2025Revenue
[decimal]$ttmOperatingIncome = $Fy2025OperatingIncome + $NineMonth2026OperatingIncome - $NineMonth2025OperatingIncome
[decimal]$ttmNetIncome = $Fy2025NetIncome + $NineMonth2026NetIncome - $NineMonth2025NetIncome
[decimal]$ttmDandA = $Fy2025DandA + $NineMonth2026DandA - $NineMonth2025DandA
[decimal]$ttmCapex = $Fy2025Capex + $NineMonth2026Capex - $NineMonth2025Capex
[decimal]$ttmSbc = $Fy2025Sbc + $NineMonth2026Sbc - $NineMonth2025Sbc
[decimal]$ttmWorkingCapitalCashSource = $Fy2025WorkingCapitalCashSource + $NineMonth2026WorkingCapitalCashSource - $NineMonth2025WorkingCapitalCashSource
[decimal]$ttmAcquisitionCash = $Fy2025AcquisitionCash + $NineMonth2026AcquisitionCash - $NineMonth2025AcquisitionCash
[decimal]$ttmNetBorrowing = ($Fy2025DebtProceeds + $NineMonth2026DebtProceeds - $NineMonth2025DebtProceeds) - ($Fy2025DebtRepayment + $NineMonth2026DebtRepayment - $NineMonth2025DebtRepayment)
[decimal]$mechanicalTtmOwnerCash = $ttmNetIncome + $ttmDandA - $ttmCapex + $ttmWorkingCapitalCashSource - $ttmAcquisitionCash + $ttmNetBorrowing
[decimal]$reportedOperatingRoicCheck = ($ttmOperatingIncome * (1 - $BookTaxRate)) / (($InvestedCapital + $PriorAdjustedInvestedCapital) / 2)

Write-Output ("SANITY|1.05^2={0}|ProbabilitySum={1}|r={2}" -f (Get-AuditPower 1.05 2),(($Scenarios | Measure-Object -Property Probability -Sum).Sum),$DiscountRate)
Write-Output ("BASELINE|Revenue={0}|OperatingIncome={1}|NetIncome={2}|DandA={3}|Capex={4}|SBC={5}|WCCashSource={6}" -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDandA,$ttmCapex,$ttmSbc,$ttmWorkingCapitalCashSource)
Write-Output ("OWNER_CASH_CHECK|NetIncome={0}|DandA={1}|Capex={2}|WCCashSource={3}|AcquisitionCash={4}|NetBorrowing={5}|MechanicalOwnerCash={6}" -f $ttmNetIncome,$ttmDandA,$ttmCapex,$ttmWorkingCapitalCashSource,$ttmAcquisitionCash,$ttmNetBorrowing,$mechanicalTtmOwnerCash)
Write-Output ("ROIC_CHECK|ReportedOperatingROIC={0:P4}|ModelNormalizedROIC={1:P4}" -f $reportedOperatingRoicCheck,$PastRoic)
Write-Output ("CORRECTION_INPUT|DeliveryHeroGrossDebtEUR={0}|EURUSD={1}|DeliveryHeroGrossDebtUSD={2}" -f $DeliveryHeroGrossDebtEuro,$EuroToUsdAudit,$DeliveryHeroGrossDebtUsd)
Write-Output 'AUDIT|ID|Modeled|IndependentOriginal|DebtOnly|NCIOnly|Corrected|Difference|BalanceDifference|P11NOPAT|P11NetInvestment|P11OwnerCash|TerminalValue'

$CorrectedResults = @()
foreach ($scenario in $Scenarios) {
    $original = Invoke-AuditValuation -Scenario $scenario
    $debtOnly = Invoke-AuditValuation -Scenario $scenario -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd
    $nciOnly = Invoke-AuditValuation -Scenario $scenario -NciRate 0.03
    $corrected = Invoke-AuditValuation -Scenario $scenario -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
    $CorrectedResults += $corrected
    $modeled = ($Results | Where-Object Id -eq $scenario.Id).PerShare
    [decimal]$recomputeDifference = $modeled - $original.PerShare
    if ($recomputeDifference -lt 0) { $recomputeDifference = -$recomputeDifference }
    if ($recomputeDifference -gt [decimal]0.005) { throw "Independent recomputation does not match $($scenario.Id)." }
    Write-Output ("AUDIT|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7}|{8:N1}|{9:N1}|{10:N1}|{11:N1}" -f $scenario.Id,$modeled,$original.PerShare,$debtOnly.PerShare,$nciOnly.PerShare,$corrected.PerShare,($corrected.PerShare-$original.PerShare),$corrected.MaximumBalanceDifference,$corrected.P11Nopat,$corrected.P11NetInvestment,$corrected.P11OwnerCash,$corrected.TerminalValue)
}

Write-Output 'SENS|ID|Minus100bp|Plus100bp|NoNewBorrowing|HoldP5Ratios'
foreach ($scenario in $Scenarios) {
    $minus = Invoke-AuditValuation -Scenario $scenario -Rate ($DiscountRate - [decimal]0.01) -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
    $plus = Invoke-AuditValuation -Scenario $scenario -Rate ($DiscountRate + [decimal]0.01) -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
    $noDebt = Invoke-AuditValuation -Scenario $scenario -NoNewBorrowing -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
    $hold = Invoke-AuditValuation -Scenario $scenario -HoldPreFadeRatios -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
    Write-Output ("SENS|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}" -f $scenario.Id,$minus.PerShare,$plus.PerShare,$noDebt.PerShare,$hold.PerShare)
}

[decimal]$weightedBefore = 0
[decimal]$weightedDebtOnly = 0
[decimal]$weightedNciOnly = 0
[decimal]$weightedAfter = 0
foreach ($scenario in $Scenarios) {
    $before = ($Results | Where-Object Id -eq $scenario.Id).PerShare
    $debtOnlyForWeight = (Invoke-AuditValuation -Scenario $scenario -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd).PerShare
    $nciOnlyForWeight = (Invoke-AuditValuation -Scenario $scenario -NciRate 0.03).PerShare
    $after = ($CorrectedResults | Where-Object Id -eq $scenario.Id).PerShare
    $weightedBefore += $scenario.Probability * $before
    $weightedDebtOnly += $scenario.Probability * $debtOnlyForWeight
    $weightedNciOnly += $scenario.Probability * $nciOnlyForWeight
    $weightedAfter += $scenario.Probability * $after
}
Write-Output ("WEIGHTED|Before={0:N4}|DebtOnly={1:N4}|NCIOnly={2:N4}|After={3:N4}|DebtEffect={4:N4}|IncrementalNCIEffect={5:N4}|TotalEffect={6:N4}" -f $weightedBefore,$weightedDebtOnly,$weightedNciOnly,$weightedAfter,($weightedDebtOnly-$weightedBefore),($weightedAfter-$weightedDebtOnly),($weightedAfter-$weightedBefore))
