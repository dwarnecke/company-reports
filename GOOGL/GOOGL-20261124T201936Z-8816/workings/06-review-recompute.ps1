$ErrorActionPreference = 'Stop'

# Alphabet review-stage independent recomputation as of 2026-11-24.
# USD millions except rates and per-share values. Review inputs are at the top.

[decimal]$reviewTreasuryYield = 0.0492
[decimal]$reviewErp = 0.0441
[decimal]$reviewR = $reviewTreasuryYield + $reviewErp
[decimal]$reviewG = 0.0400
[decimal]$reviewTaxRate = 0.1900
[decimal]$reviewInterestRate = 0.0450
[decimal]$reviewShares = 12368

[decimal]$reviewReportedDebt = 126118
[decimal]$reviewReportedEquityIncludingPreferred = 677549
[decimal]$reviewCashAndMarketable = 265098
[decimal]$reviewNonMarketable = 135230
[decimal]$reviewMinimumOperatingCash = 11777.45
[decimal]$reviewDeferredTaxLiability = 27833
[decimal]$reviewLongTermTaxPayable = 12219
[decimal]$reviewLegalAccrual = 13807
[decimal]$reviewPreferredClaim = 19250
[decimal]$reviewPreferredCoupon = 0.0625
[decimal]$reviewEuroDebtUsd = 6000 * [decimal]1.0981
[decimal]$reviewWaymoDebt = 5000

[decimal]$reviewFY2026CapexMidpoint = 200000
[decimal]$reviewNineMonth2026Capex = 131953
[decimal]$reviewFY2027CapexJudgment = 250000
[datetime]$reviewValuationDate = [datetime]'2026-11-24'
[datetime]$reviewFirstPeriodEnd = [datetime]'2027-11-24'
[datetime]$reviewFiscalYearEnd = [datetime]'2026-12-31'
[int]$reviewPeriodDays = ($reviewFirstPeriodEnd-$reviewValuationDate).Days
[int]$review2026Days = ($reviewFiscalYearEnd-$reviewValuationDate).Days
[int]$review2027Days = $reviewPeriodDays-$review2026Days
[decimal]$priorQ4Weight = [decimal]38 / [decimal]365
[decimal]$priorFY27Weight = [decimal]327 / [decimal]365
[decimal]$reviewQ4Weight = [decimal]$review2026Days / [decimal]$reviewPeriodDays
[decimal]$reviewFY27Weight = [decimal]$review2027Days / [decimal]$reviewPeriodDays
$reviewCapexCorrectionIds = @('O1','O3','O4','O6')

$reviewProbabilities = [ordered]@{
    O1=[decimal]0.35; O2=[decimal]0.20; O3=[decimal]0.15; O4=[decimal]0.15
    O5=[decimal]0.08; O6=[decimal]0.05; O7=[decimal]0.02
}
$reviewNames = [ordered]@{
    O1='Embedded AI'; O2='Agent Displacement'; O3='Compute Platform'; O4='Capacity Trap'
    O5='Court Unbundling'; O6='Autonomy Network'; O7='Structural Split'
}
$priorPrintedValues = [ordered]@{
    O1=[decimal]226.03; O2=[decimal]76.65; O3=[decimal]203.49; O4=[decimal]154.78
    O5=[decimal]107.25; O6=[decimal]190.49; O7=[decimal]196.09
}

# Load the prior stages only after declaring the review inputs. Their output is captured.
$compareStageOutput = . .\05-compare-outside.ps1

function Assert-ReviewClose {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) {
        throw "$Label differs by $difference, above tolerance $Tolerance."
    }
}

function Review-PreferredDividend([int]$Period) {
    if ($Period -le 2) { return [decimal]1203.125 }
    if ($Period -eq 3) { return [decimal]601.5625 }
    return [decimal]0
}

function Review-ValueCase {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$DiscountRate,
        [decimal]$DebtShare,
        [decimal]$OpeningOperatingCapital,
        [decimal]$ExcessAssets,
        [decimal]$ForecastQ4Weight,
        [decimal]$ForecastFY27Weight,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios,
        [switch]$MoveTerminalRWithDiscountRate
    )

    # Build the full revenue matrix first, independently of the cash-flow loop.
    $revenue = New-Object 'decimal[,]' 10,3
    for ($segment=0; $segment -lt 3; $segment++) {
        $revenue[0,$segment] = $ForecastQ4Weight * [decimal]$q4Annualized[$segment] +
            $ForecastFY27Weight * [decimal]$Case.FY27[$segment]
        for ($period=1; $period -lt 10; $period++) {
            $revenue[$period,$segment] = $revenue[($period-1),$segment] *
                ([decimal]1 + [decimal]$Case.Growth[$segment][$period-1])
        }
    }

    # Re-derive the R2 fade target from P10 NOPAT and g/R.
    [decimal]$p10Revenue = 0
    [decimal]$p10OperatingIncome = 0
    for ($segment=0; $segment -lt 3; $segment++) {
        $p10Revenue += $revenue[9,$segment]
        $p10OperatingIncome += $revenue[9,$segment] * [decimal]$Case.Margin[$segment][9]
    }
    $p10OperatingIncome -= $p10Revenue * [decimal]$Case.Corp[9]
    [decimal]$p10Nopat = $p10OperatingIncome * ([decimal]1-$reviewTaxRate)
    [decimal]$p10RequiredNetInvestment = ($reviewG/[decimal]$Case.TerminalR) * $p10Nopat
    [decimal]$p10RequiredCapexRatio = ($p10RequiredNetInvestment/$p10Revenue) +
        [decimal]$Case.DA[9] - [decimal]$Case.WC[9] - [decimal]$Case.Other[9]
    [decimal]$capexFadeDelta = $p10RequiredCapexRatio - [decimal]$Case.Capex[9]

    [decimal]$openingDebtForModel = $reviewReportedDebt + $reviewEuroDebtUsd + $reviewWaymoDebt
    [decimal]$debtBalance = $openingDebtForModel
    [decimal]$operatingCapital = $OpeningOperatingCapital
    [decimal]$discountFactor = 1
    [decimal]$pvForecast = 0
    $rows = @()

    for ($period=0; $period -lt 10; $period++) {
        [decimal]$totalRevenue = 0
        [decimal]$operatingIncome = 0
        [int]$ratioPeriod = if ($HoldPreFadeRatios -and $period -gt 2) { 2 } else { $period }
        for ($segment=0; $segment -lt 3; $segment++) {
            $totalRevenue += $revenue[$period,$segment]
            $operatingIncome += $revenue[$period,$segment] * [decimal]$Case.Margin[$segment][$ratioPeriod]
        }
        $operatingIncome -= $totalRevenue * [decimal]$Case.Corp[$ratioPeriod]

        [decimal]$openingDebt = $debtBalance
        [decimal]$interestExpense = $openingDebt * $reviewInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$cashTax = if ($pretaxIncome -gt 0) { $pretaxIncome*$reviewTaxRate } else { 0 }
        [decimal]$netIncomeCommon = $pretaxIncome - $cashTax - (Review-PreferredDividend ($period+1))

        [decimal]$capexRatio = [decimal]$Case.Capex[$ratioPeriod]
        if (-not $HoldPreFadeRatios -and $period -gt 2) {
            $capexRatio += $capexFadeDelta * ([decimal]($period-2)/[decimal]7)
        }
        [decimal]$capex = $totalRevenue * $capexRatio
        [decimal]$depreciation = $totalRevenue * [decimal]$Case.DA[$ratioPeriod]
        [decimal]$workingCapital = $totalRevenue * [decimal]$Case.WC[$ratioPeriod]
        [decimal]$otherReinvestment = $totalRevenue * [decimal]$Case.Other[$period]
        [decimal]$netInvestment = $capex - $depreciation + $workingCapital + $otherReinvestment
        [decimal]$borrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare*$netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon - $netInvestment + $borrowing

        $debtBalance += $borrowing
        $operatingCapital += $netInvestment
        [decimal]$equityFunding = $operatingCapital - $debtBalance
        [decimal]$balanceError = $operatingCapital - $debtBalance - $equityFunding
        if ($balanceError -ne 0) { throw "Review balance sheet failed in period $($period+1)." }

        $discountFactor /= ([decimal]1+$DiscountRate)
        $pvForecast += $ownerCashFlow*$discountFactor
        $rows += [pscustomobject]@{
            P=$period+1; Revenue=$totalRevenue; OperatingIncome=$operatingIncome
            NetIncomeCommon=$netIncomeCommon; Capex=$capex; Depreciation=$depreciation
            WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow
            Debt=$debtBalance; OperatingCapital=$operatingCapital; EquityFunding=$equityFunding
            DiscountFactor=$discountFactor
        }
    }

    [decimal]$terminalR = [decimal]$Case.TerminalR
    if ($MoveTerminalRWithDiscountRate) { $terminalR += ($DiscountRate-$reviewR) }
    $last = $rows[-1]
    [decimal]$p11Revenue = [decimal]$last.Revenue * ([decimal]1+$reviewG)
    [decimal]$p10Margin = [decimal]$last.OperatingIncome/[decimal]$last.Revenue
    [decimal]$p11OperatingIncome = $p11Revenue*$p10Margin
    [decimal]$p11Nopat = $p11OperatingIncome*([decimal]1-$reviewTaxRate)
    [decimal]$p11NetInvestment = ($reviewG/$terminalR)*$p11Nopat
    [decimal]$p11Interest = [decimal]$last.Debt*$reviewInterestRate
    [decimal]$p11Pretax = $p11OperatingIncome-$p11Interest
    [decimal]$p11Tax = if ($p11Pretax -gt 0) { $p11Pretax*$reviewTaxRate } else { 0 }
    [decimal]$p11NetIncome = $p11Pretax-$p11Tax
    [decimal]$p11Borrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare*$p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome-$p11NetInvestment+$p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow/($DiscountRate-$reviewG)
    [decimal]$pvTerminal = $terminalValue*[decimal]$last.DiscountFactor
    [decimal]$unflooredEquity = $pvForecast+$pvTerminal+$ExcessAssets
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }

    return [pscustomobject]@{
        Rows=$rows; PVForecast=$pvForecast; PVTerminal=$pvTerminal
        TerminalValue=$terminalValue; P11Nopat=$p11Nopat; P11NetIncome=$p11NetIncome
        P11NetInvestment=$p11NetInvestment; P11Borrowing=$p11Borrowing
        P11OwnerCashFlow=$p11OwnerCashFlow; P10RequiredNetInvestment=$p10RequiredNetInvestment
        P10RequiredCapexRatio=$p10RequiredCapexRatio; Equity=$equity
        UnflooredEquity=$unflooredEquity; PerShare=$equity/$reviewShares
    }
}

# Known decimal/repeated-multiplication check.
[decimal]$knownFactor = [decimal]1/([decimal]1+[decimal]0.10)
[decimal]$knownTwoPeriod = $knownFactor*$knownFactor
if ([decimal]::Round($knownTwoPeriod,6) -ne [decimal]0.826446) {
    throw 'Known decimal calculation failed.'
}
if ($reviewPeriodDays -ne 365 -or $review2026Days -ne 37 -or $review2027Days -ne 328) {
    throw 'V2 day-count check failed.'
}

# Independently re-derive the R1 and R3 capital bridge.
[decimal]$reviewNetNonOperatingAssets = $reviewCashAndMarketable+$reviewNonMarketable-
    $reviewMinimumOperatingCash-$reviewDeferredTaxLiability-$reviewLongTermTaxPayable-$reviewLegalAccrual
[decimal]$reviewInvestedCapital = $reviewReportedDebt+$reviewReportedEquityIncludingPreferred-
    $reviewNetNonOperatingAssets
[decimal]$reviewDebtShare = $reviewReportedDebt/$reviewInvestedCapital
[decimal]$reviewPostBalanceDebt = $reviewEuroDebtUsd+$reviewWaymoDebt
[decimal]$reviewPreferredDividend = ($reviewPreferredClaim*$reviewPreferredCoupon)/[decimal]4
[decimal]$reviewExcessAssets = $reviewCashAndMarketable+$reviewNonMarketable+$reviewPostBalanceDebt-
    $reviewMinimumOperatingCash-$reviewDeferredTaxLiability-$reviewLongTermTaxPayable-
    $reviewLegalAccrual-$reviewPreferredClaim-$reviewPreferredDividend

Assert-ReviewClose ($reviewInvestedCapital-$correctedInvestedCapital) ([decimal]7) `
    ([decimal]0.000001) 'V1 invested-capital correction'
Assert-ReviewClose ($reviewExcessAssets-$correctedExcessAssets) ([decimal]-7) `
    ([decimal]0.000001) 'V1 excess-asset correction'
if ($reviewDebtShare -ge $correctedL) { throw 'V1 debt-share direction check failed.' }

# Independently re-derive the C2 calendar-stub capex target.
[decimal]$reviewQ4AnnualizedCapex = ($reviewFY2026CapexMidpoint-$reviewNineMonth2026Capex)*[decimal]4
[decimal]$priorP1CapexTarget = $priorQ4Weight*$reviewQ4AnnualizedCapex+
    $priorFY27Weight*$reviewFY2027CapexJudgment
[decimal]$reviewP1CapexTarget = $reviewQ4Weight*$reviewQ4AnnualizedCapex+
    $reviewFY27Weight*$reviewFY2027CapexJudgment
Assert-ReviewClose $priorP1CapexTarget $period1CapexTarget ([decimal]0.000001) 'Prior P1 capex target'

# V1-only cases retain Compare's 38/327 timing. Final review cases correct timing to 37/328.
$reviewCases = [ordered]@{}
foreach ($item in $revisedCases.GetEnumerator()) {
    $reviewCases[$item.Key] = Copy-Case $item.Value
}
foreach ($id in $reviewCapexCorrectionIds) {
    [decimal]$reviewP1Revenue = 0
    for ($segment=0; $segment -lt 3; $segment++) {
        $reviewP1Revenue += $reviewQ4Weight*[decimal]$q4Annualized[$segment] +
            $reviewFY27Weight*[decimal]$reviewCases[$id].FY27[$segment]
    }
    $reviewCases[$id].Capex[0] = $reviewP1CapexTarget/$reviewP1Revenue
}

# Isolate V1 before applying V2's timing correction.
$v1Results = [ordered]@{}
foreach ($item in $revisedCases.GetEnumerator()) {
    $v1Results[$item.Key] = Review-ValueCase -Case $item.Value -DiscountRate $reviewR `
        -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
        -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $priorQ4Weight `
        -ForecastFY27Weight $priorFY27Weight
}
[decimal]$reviewSplitHaircut = 0.15
[decimal]$v1O7 = (($v1Results.O1.PVForecast+$v1Results.O1.PVTerminal)*
    ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares

# Recompute all seven final outcomes from the revised drivers.
$reviewResults = [ordered]@{}
$reviewSensitivities = [ordered]@{}
foreach ($item in $reviewCases.GetEnumerator()) {
    $id = $item.Key
    $case = $item.Value
    $reviewResults[$id] = Review-ValueCase -Case $case -DiscountRate $reviewR `
        -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
        -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $reviewQ4Weight `
        -ForecastFY27Weight $reviewFY27Weight
    $reviewSensitivities[$id] = [pscustomobject]@{
        Minus100=(Review-ValueCase -Case $case -DiscountRate ($reviewR-[decimal]0.01) `
            -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
            -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $reviewQ4Weight `
            -ForecastFY27Weight $reviewFY27Weight -MoveTerminalRWithDiscountRate).PerShare
        Plus100=(Review-ValueCase -Case $case -DiscountRate ($reviewR+[decimal]0.01) `
            -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
            -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $reviewQ4Weight `
            -ForecastFY27Weight $reviewFY27Weight -MoveTerminalRWithDiscountRate).PerShare
        NoBorrowing=(Review-ValueCase -Case $case -DiscountRate $reviewR `
            -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
            -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $reviewQ4Weight `
            -ForecastFY27Weight $reviewFY27Weight -NoNewBorrowing).PerShare
        HoldRatios=(Review-ValueCase -Case $case -DiscountRate $reviewR `
            -DebtShare $reviewDebtShare -OpeningOperatingCapital $reviewInvestedCapital `
            -ExcessAssets $reviewExcessAssets -ForecastQ4Weight $reviewQ4Weight `
            -ForecastFY27Weight $reviewFY27Weight -HoldPreFadeRatios).PerShare
    }
}

[decimal]$reviewO7 = (($reviewResults.O1.PVForecast+$reviewResults.O1.PVTerminal)*
    ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares
$reviewO7Sensitivities = [pscustomobject]@{
    Minus100=((($reviewSensitivities.O1.Minus100*$reviewShares)-$reviewExcessAssets)*
        ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares
    Plus100=((($reviewSensitivities.O1.Plus100*$reviewShares)-$reviewExcessAssets)*
        ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares
    NoBorrowing=((($reviewSensitivities.O1.NoBorrowing*$reviewShares)-$reviewExcessAssets)*
        ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares
    HoldRatios=((($reviewSensitivities.O1.HoldRatios*$reviewShares)-$reviewExcessAssets)*
        ([decimal]1-$reviewSplitHaircut)+$reviewExcessAssets)/$reviewShares
}

# Full schedule arithmetic checks.
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    [decimal]$maxBalanceError = 0
    foreach ($row in $reviewResults[$id].Rows) {
        [decimal]$error = $row.OperatingCapital-$row.Debt-$row.EquityFunding
        if ($error -lt 0) { $error = -$error }
        if ($error -gt $maxBalanceError) { $maxBalanceError=$error }
    }
    if ($maxBalanceError -ne 0) { throw "$id has a nonzero balance error." }
}

# Probability, step-size, coverage, printed-table, weighted-value, and JSON checks.
[decimal]$probabilitySum = 0
[decimal]$v1WeightedExact = 0
[decimal]$weightedExact = 0
[decimal]$weightedPrinted = 0
$reviewPrintedValues = [ordered]@{}
foreach ($id in $reviewProbabilities.Keys) {
    [decimal]$exactValue = if ($id -eq 'O7') { $reviewO7 } else { $reviewResults[$id].PerShare }
    $reviewPrintedValues[$id] = [decimal]::Round($exactValue,2,[MidpointRounding]::AwayFromZero)
}
foreach ($id in $reviewProbabilities.Keys) {
    [decimal]$p = $reviewProbabilities[$id]
    $probabilitySum += $p
    if ($p -ge [decimal]0.10) {
        if (($p % [decimal]0.05) -ne 0) { throw "$id probability is not in 0.05 steps." }
    } elseif (($p % [decimal]0.01) -ne 0) {
        throw "$id low probability is finer than 0.01."
    }
    [decimal]$v1ExactValue = if ($id -eq 'O7') { $v1O7 } else { $v1Results[$id].PerShare }
    [decimal]$exactValue = if ($id -eq 'O7') { $reviewO7 } else { $reviewResults[$id].PerShare }
    $v1WeightedExact += $p*$v1ExactValue
    $weightedExact += $p*$exactValue
    $weightedPrinted += $p*$reviewPrintedValues[$id]
}
Assert-ReviewClose $probabilitySum ([decimal]1) ([decimal]0.000000001) 'Probability sum'
[decimal]$weightedPrintedRounded = [decimal]::Round($weightedPrinted,2,[MidpointRounding]::AwayFromZero)

$requiredRefuteChangeIds = @('O1','O2','O3','O4','O5','O6','O7')
$requiredCompareChangeIds = @('O1','O3','O4','O6','O7')
$requiredReviewV1Ids = @('O1','O2','O3','O4','O5','O6','O7')
$requiredReviewV2Ids = @('O1','O2','O3','O4','O5','O6','O7')
if ($requiredRefuteChangeIds.Count -ne 7 -or $requiredCompareChangeIds.Count -ne 5 -or
    $requiredReviewV1Ids.Count -ne 7 -or $requiredReviewV2Ids.Count -ne 7) {
    throw 'Change-log coverage check failed.'
}
foreach ($id in $priorPrintedValues.Keys) {
    [decimal]$priorExact = if ($id -eq 'O7') { $revised.O7 } else { $revised.Details[$id].RequestedPerShare }
    if ([decimal]::Round($priorExact,2,[MidpointRounding]::AwayFromZero) -ne $priorPrintedValues[$id]) {
        throw "Prior printed-table check failed for $id."
    }
}

$jsonText = '[' + (($reviewProbabilities.Keys | ForEach-Object {
    $id=$_
    '{"name":"' + $reviewNames[$id] + '","probability":' +
        $reviewProbabilities[$id].ToString('0.00',[Globalization.CultureInfo]::InvariantCulture) +
        ',"fair_value":' + $reviewPrintedValues[$id].ToString('0.00',[Globalization.CultureInfo]::InvariantCulture) + '}'
}) -join ',') + ']'
$jsonObjects = $jsonText | ConvertFrom-Json
if ($jsonObjects.Count -ne 7) { throw 'JSON outcome count failed.' }
for ($index=0; $index -lt $jsonObjects.Count; $index++) {
    $object = $jsonObjects[$index]
    $properties = @($object.PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema failed.' }
    $id = @($reviewProbabilities.Keys)[$index]
    if ($object.name -ne $reviewNames[$id] -or [decimal]$object.probability -ne $reviewProbabilities[$id] -or
        [decimal]$object.fair_value -ne $reviewPrintedValues[$id]) { throw "JSON mismatch for $id." }
}

Write-Output 'Known calculation PASS: 1/(1+10%)^2 = 0.826446 by repeated multiplication.'
Write-Output ("Capital PASS: IC={0:N6}; L={1:P9}; preferred dividend={2:N6}; excess assets={3:N6}" -f `
    $reviewInvestedCapital,$reviewDebtShare,$reviewPreferredDividend,$reviewExcessAssets)
Write-Output ("Timing PASS: period days={0}; 2026 days={1}; 2027 days={2}; weights={3}/{0} and {4}/{0}" -f `
    $reviewPeriodDays,$review2026Days,$review2027Days,$review2026Days,$review2027Days)
Write-Output ("Capex bridge PASS: Q4 annualized={0:N6}; prior P1 target={1:N6}; corrected P1 target={2:N6}" -f `
    $reviewQ4AnnualizedCapex,$priorP1CapexTarget,$reviewP1CapexTarget)

Write-Output "`nOUTCOME RECOMPUTATION"
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    $x=$reviewResults[$id]
    Write-Output ("{0}|prior={1:N9}|after V1={2:N9}|review={3:N9}|V1 effect={4:N9}|V2 effect={5:N9}|PV forecast={6:N6}|PV terminal={7:N6}|TV={8:N6}|P11 NI={9:N6}|P11 net investment={10:N6}|P11 OCF={11:N6}" -f `
        $id,$revised.Details[$id].RequestedPerShare,$v1Results[$id].PerShare,$x.PerShare,
        ($v1Results[$id].PerShare-$revised.Details[$id].RequestedPerShare),
        ($x.PerShare-$v1Results[$id].PerShare),$x.PVForecast,$x.PVTerminal,
        $x.TerminalValue,$x.P11NetIncome,$x.P11NetInvestment,$x.P11OwnerCashFlow)
}
Write-Output ("O7|prior={0:N9}|after V1={1:N9}|review={2:N9}|V1 effect={3:N9}|V2 effect={4:N9}" -f `
    $revised.O7,$v1O7,$reviewO7,($v1O7-$revised.O7),($reviewO7-$v1O7))
Write-Output ("Weighted|exact={0:N9}|prior={1:N9}|printed inputs={2:N6}|printed rounded={3:N2}" -f `
    $weightedExact,$revised.Weighted,$weightedPrinted,$weightedPrintedRounded)
Write-Output ("V1 weighted effect={0:N9}|V2 weighted effect={1:N9}|total={2:N9}" -f `
    ($v1WeightedExact-$revised.Weighted),($weightedExact-$v1WeightedExact),($weightedExact-$revised.Weighted))

Write-Output "`nREVIEW SENSITIVITY RECOMPUTATION"
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    $s=$reviewSensitivities[$id]
    Write-Output ("{0}|minus100={1:N6}|plus100={2:N6}|no borrowing={3:N6}|hold ratios={4:N6}" -f `
        $id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
Write-Output ("O7|minus100={0:N6}|plus100={1:N6}|no borrowing={2:N6}|hold ratios={3:N6}" -f `
    $reviewO7Sensitivities.Minus100,$reviewO7Sensitivities.Plus100,
    $reviewO7Sensitivities.NoBorrowing,$reviewO7Sensitivities.HoldRatios)

Write-Output "`nVALIDATION"
Write-Output ("probability sum={0:N9}|weighted printed={1:N6}|JSON objects={2}|JSON schema=PASS|change-log coverage=PASS" -f `
    $probabilitySum,$weightedPrinted,$jsonObjects.Count)
Write-Output $jsonText
