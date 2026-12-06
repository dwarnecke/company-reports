$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent final review of FOUR. USD millions except ratios and per-share values.
# Inputs are stated here rather than imported from any prior calculation script.

# Valuation constants.
[decimal]$ReviewTreasuryYield = 0.0491
[decimal]$ReviewEquityRiskPremium = 0.0441
[decimal]$ReviewDiscountRate = $ReviewTreasuryYield + $ReviewEquityRiskPremium
[decimal]$ReviewTerminalGrowth = 0.0300
[decimal]$ReviewShares = 90.374997

# Capital and financing inputs at September 30, 2026.
[decimal]$ReviewDebtCarrying = 5483
[decimal]$ReviewEquityCarrying = 1575
[decimal]$ReviewDebtShare = $ReviewDebtCarrying / ($ReviewDebtCarrying + $ReviewEquityCarrying)
[decimal]$ReviewConvertiblePrincipal = 633
[decimal]$ReviewConvertibleEffectiveRate = 0.0090
[decimal]$ReviewConvertibleDays = 250
[decimal]$ReviewTermLoanPrincipal = 1990
[decimal]$ReviewTermLoanRate = 0.0635
[decimal]$ReviewSeniorNotesPrincipal = 1650
[decimal]$ReviewSeniorNotesRate = 0.0690
[decimal]$ReviewEuroNotesPrincipal = 1266
[decimal]$ReviewEuroNotesRate = 0.0555
[decimal]$ReviewContinuingPrincipal = $ReviewTermLoanPrincipal + $ReviewSeniorNotesPrincipal + $ReviewEuroNotesPrincipal
[decimal]$ReviewContinuingRate = (($ReviewTermLoanPrincipal * $ReviewTermLoanRate) +
    ($ReviewSeniorNotesPrincipal * $ReviewSeniorNotesRate) +
    ($ReviewEuroNotesPrincipal * $ReviewEuroNotesRate)) / $ReviewContinuingPrincipal

# Nonoperating asset bridge.
[decimal]$ReviewCash = 1242
[decimal]$ReviewParamountCash = 143
[decimal]$ReviewMinimumCash = 400
[decimal]$ReviewTraClaim = 227
[decimal]$ReviewExistingEarnout = 15
[decimal]$ReviewParamountEarnoutMidpoint = 87
[decimal]$ReviewOtherClaims = $ReviewTraClaim + $ReviewExistingEarnout + $ReviewParamountEarnoutMidpoint
[decimal]$ReviewExcessBeforeTimingFix = $ReviewCash - $ReviewConvertiblePrincipal - $ReviewParamountCash - $ReviewMinimumCash - $ReviewOtherClaims
[decimal]$ReviewExcessAfterTimingFix = $ReviewCash - $ReviewParamountCash - $ReviewMinimumCash - $ReviewOtherClaims

# Opening operating balances and the period-one revenue bridge.
[decimal]$ReviewOpeningNwc = -51
[decimal]$ReviewOpeningNetDepreciableAssets = 3235
[decimal]$ReviewGoodwill = 2739
[decimal]$ReviewOtherOperatingAssets = 130
[decimal]$ReviewSettlementRatio = 0.1400
[decimal]$ReviewCurrentOperatingAssetRatio = 0.1640
[decimal]$ReviewNciRate = 0.0100
[decimal]$ReviewStubWeight = 37 / 365
[decimal]$ReviewForwardWeight = 328 / 365
[decimal]$ReviewPaymentsExit = 4280
[decimal]$ReviewTfsExit = 500
[decimal]$ReviewSubscriptionExit = 400

function Review-DecimalArray([object[]]$Values) {
    [decimal[]]$Output = @()
    foreach ($Value in $Values) { $Output += [decimal]$Value }
    return ,$Output
}

# Final outcome drivers and probabilities from Weigh/Model, unchanged by Compare.
$ReviewOutcomes = [ordered]@{
    O1 = @{
        Name = 'Platform Flywheel'; Probability = [decimal]0.35; TerminalReturn = [decimal]0.17; StructuralMoat = $true
        PaymentsGrowth = Review-DecimalArray @(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04)
        TfsGrowth = Review-DecimalArray @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.0325,0.03)
        SubscriptionGrowth = Review-DecimalArray @(0.03,0.05,0.05,0.05,0.045,0.04,0.035,0.0325,0.03,0.03)
        Margin = Review-DecimalArray @(0.10,0.11,0.12,0.13,0.14,0.145,0.15,0.15,0.15,0.15)
        DaRatio = Review-DecimalArray @(0.105,0.095,0.085,0.075,0.065,0.055,0.05,0.045,0.04,0.04)
        CapexRatio = Review-DecimalArray @(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025)
        OtherRatio = Review-DecimalArray @(0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.031,0.03,0.03)
        NwcRatio = Review-DecimalArray @(-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005)
        TaxRate = Review-DecimalArray @(0.20,0.22,0.23,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
    }
    O2 = @{
        Name = 'Processor Equilibrium'; Probability = [decimal]0.40; TerminalReturn = $ReviewDiscountRate; StructuralMoat = $false
        PaymentsGrowth = Review-DecimalArray @(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.0325,0.03)
        TfsGrowth = Review-DecimalArray @(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        SubscriptionGrowth = Review-DecimalArray @(0.00,0.02,0.025,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        Margin = Review-DecimalArray @(0.09,0.0925,0.095,0.0975,0.10,0.10,0.10,0.10,0.10,0.10)
        DaRatio = Review-DecimalArray @(0.105,0.095,0.085,0.075,0.065,0.055,0.05,0.045,0.04,0.04)
        CapexRatio = Review-DecimalArray @(0.03,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.023,0.023)
        OtherRatio = Review-DecimalArray @(0.04,0.039,0.038,0.037,0.035,0.033,0.031,0.029,0.028,0.028)
        NwcRatio = Review-DecimalArray @(-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01)
        TaxRate = Review-DecimalArray @(0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
    }
    O3 = @{
        Name = 'Roll-up Retrenchment'; Probability = [decimal]0.20; TerminalReturn = $ReviewDiscountRate; StructuralMoat = $false
        PaymentsGrowth = Review-DecimalArray @(0.02,0.01,0.00,0.01,0.02,0.025,0.03,0.03,0.03,0.03)
        TfsGrowth = Review-DecimalArray @(-0.12,-0.08,-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        SubscriptionGrowth = Review-DecimalArray @(-0.05,-0.03,-0.02,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        Margin = Review-DecimalArray @(0.055,0.045,0.04,0.045,0.05,0.055,0.06,0.06,0.06,0.06)
        DaRatio = Review-DecimalArray @(0.105,0.10,0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04)
        CapexRatio = Review-DecimalArray @(0.025,0.024,0.023,0.022,0.021,0.02,0.02,0.02,0.02,0.02)
        OtherRatio = Review-DecimalArray @(0.03,0.029,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025)
        NwcRatio = Review-DecimalArray @(0.005,0.005,0.004,0.003,0.002,0.001,0.00,0.00,0.00,0.00)
        TaxRate = Review-DecimalArray @(0.00,0.00,0.00,0.10,0.15,0.20,0.23,0.25,0.25,0.25)
    }
}

function Review-ValueGoingConcern {
    param(
        [string]$Id,
        [hashtable]$Outcome,
        [bool]$ApplyConvertibleTimingFix
    )

    [decimal]$OpeningDebt = if ($ApplyConvertibleTimingFix) { $ReviewContinuingPrincipal + $ReviewConvertiblePrincipal } else { $ReviewContinuingPrincipal }
    [decimal]$Debt = $OpeningDebt
    [decimal]$OpeningNwc = $ReviewOpeningNwc
    [decimal]$NetDepreciableAssets = $ReviewOpeningNetDepreciableAssets
    [decimal]$PaymentsRevenue = 0
    [decimal]$TfsRevenue = 0
    [decimal]$SubscriptionRevenue = 0
    [decimal]$DiscountFactor = 1
    [decimal]$ExplicitPv = 0
    [decimal]$LargestBalanceDifference = 0
    $Schedule = @()

    for ($PeriodIndex = 0; $PeriodIndex -lt 10; $PeriodIndex++) {
        if ($PeriodIndex -eq 0) {
            $PaymentsRevenue = $ReviewPaymentsExit * ($ReviewStubWeight + ($ReviewForwardWeight * (1 + $Outcome.PaymentsGrowth[$PeriodIndex])))
            $TfsRevenue = $ReviewTfsExit * ($ReviewStubWeight + ($ReviewForwardWeight * (1 + $Outcome.TfsGrowth[$PeriodIndex])))
            $SubscriptionRevenue = $ReviewSubscriptionExit * ($ReviewStubWeight + ($ReviewForwardWeight * (1 + $Outcome.SubscriptionGrowth[$PeriodIndex])))
        } else {
            $PaymentsRevenue *= 1 + $Outcome.PaymentsGrowth[$PeriodIndex]
            $TfsRevenue *= 1 + $Outcome.TfsGrowth[$PeriodIndex]
            $SubscriptionRevenue *= 1 + $Outcome.SubscriptionGrowth[$PeriodIndex]
        }

        [decimal]$Revenue = $PaymentsRevenue + $TfsRevenue + $SubscriptionRevenue
        [decimal]$Ebit = $Revenue * $Outcome.Margin[$PeriodIndex]
        [decimal]$Interest = if ($ApplyConvertibleTimingFix -and $PeriodIndex -eq 0) {
            ($ReviewContinuingPrincipal * $ReviewContinuingRate) +
                ($ReviewConvertiblePrincipal * $ReviewConvertibleEffectiveRate * $ReviewConvertibleDays / 365)
        } else {
            $Debt * $ReviewContinuingRate
        }
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Outcome.TaxRate[$PeriodIndex] } else { 0 }
        [decimal]$ConsolidatedNetIncome = $Pretax - $Tax
        [decimal]$Nci = if ($ConsolidatedNetIncome -gt 0) { $ConsolidatedNetIncome * $ReviewNciRate } else { 0 }
        [decimal]$PreferredDividend = if ($PeriodIndex -eq 0) { 61 } elseif ($PeriodIndex -eq 1) { 25 } else { 0 }
        [decimal]$CommonNetIncome = $ConsolidatedNetIncome - $Nci - $PreferredDividend

        [decimal]$Capex = $Revenue * $Outcome.CapexRatio[$PeriodIndex]
        [decimal]$OtherReinvestment = $Revenue * $Outcome.OtherRatio[$PeriodIndex]
        [decimal]$Depreciation = $Revenue * $Outcome.DaRatio[$PeriodIndex]
        [decimal]$MaximumDepreciation = $NetDepreciableAssets + $Capex + $OtherReinvestment
        if ($Depreciation -gt $MaximumDepreciation) { $Depreciation = $MaximumDepreciation }
        [decimal]$ClosingNwc = $Revenue * $Outcome.NwcRatio[$PeriodIndex]
        [decimal]$NwcInvestment = $ClosingNwc - $OpeningNwc
        [decimal]$NetInvestment = $Capex - $Depreciation + $NwcInvestment + $OtherReinvestment
        [decimal]$GrowthBorrowing = $ReviewDebtShare * $NetInvestment
        [decimal]$ConvertibleRepayment = if ($ApplyConvertibleTimingFix -and $PeriodIndex -eq 0) { $ReviewConvertiblePrincipal } else { 0 }
        [decimal]$NetBorrowing = $GrowthBorrowing - $ConvertibleRepayment
        [decimal]$ClosingDebt = $Debt + $NetBorrowing
        [decimal]$OwnerCashFlow = $CommonNetIncome + $Depreciation - $Capex - $NwcInvestment - $OtherReinvestment + $NetBorrowing

        $DiscountFactor /= 1 + $ReviewDiscountRate
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $ExplicitPv += $PresentValue

        [decimal]$ClosingNetDepreciableAssets = $NetDepreciableAssets + $Capex + $OtherReinvestment - $Depreciation
        [decimal]$SettlementAssets = $Revenue * $ReviewSettlementRatio
        [decimal]$CurrentOperatingAssets = $Revenue * $ReviewCurrentOperatingAssetRatio
        [decimal]$PayablesAndAccruals = $CurrentOperatingAssets - $ClosingNwc
        [decimal]$Assets = $ReviewMinimumCash + $SettlementAssets + $CurrentOperatingAssets + $ClosingNetDepreciableAssets + $ReviewGoodwill + $ReviewOtherOperatingAssets
        [decimal]$EquityFunding = ($ReviewMinimumCash + $ClosingNwc + $ClosingNetDepreciableAssets + $ReviewGoodwill + $ReviewOtherOperatingAssets) - $ClosingDebt
        [decimal]$LiabilitiesAndEquity = $SettlementAssets + $PayablesAndAccruals + $ClosingDebt + $EquityFunding
        [decimal]$BalanceDifference = $Assets - $LiabilitiesAndEquity
        [decimal]$AbsoluteBalanceDifference = if ($BalanceDifference -lt 0) { -$BalanceDifference } else { $BalanceDifference }
        if ($AbsoluteBalanceDifference -gt $LargestBalanceDifference) { $LargestBalanceDifference = $AbsoluteBalanceDifference }
        if ($AbsoluteBalanceDifference -gt [decimal]0.000001) { throw "$Id period $($PeriodIndex + 1) balance sheet does not balance." }

        $Schedule += [pscustomobject]@{
            Period = $PeriodIndex + 1; Revenue = $Revenue; EBIT = $Ebit; CommonNetIncome = $CommonNetIncome
            Depreciation = $Depreciation; Capex = $Capex; NwcInvestment = $NwcInvestment
            OtherReinvestment = $OtherReinvestment; NetBorrowing = $NetBorrowing; OwnerCashFlow = $OwnerCashFlow
            DiscountFactor = $DiscountFactor; PresentValue = $PresentValue; ClosingDebt = $ClosingDebt
        }
        $Debt = $ClosingDebt
        $OpeningNwc = $ClosingNwc
        $NetDepreciableAssets = $ClosingNetDepreciableAssets
    }

    $Period10 = $Schedule[9]
    [decimal]$TerminalReturn = if ($Outcome.StructuralMoat) { $Outcome.TerminalReturn } else { $ReviewDiscountRate }
    [decimal]$Period11Revenue = $Period10.Revenue * (1 + $ReviewTerminalGrowth)
    [decimal]$Period11Ebit = $Period11Revenue * $Outcome.Margin[9]
    [decimal]$Period11Nopat = $Period11Ebit * (1 - [decimal]0.25)
    [decimal]$Period11Interest = $Period10.ClosingDebt * $ReviewContinuingRate
    [decimal]$Period11Pretax = $Period11Ebit - $Period11Interest
    [decimal]$Period11Tax = if ($Period11Pretax -gt 0) { $Period11Pretax * [decimal]0.25 } else { 0 }
    [decimal]$Period11ConsolidatedNetIncome = $Period11Pretax - $Period11Tax
    [decimal]$Period11Nci = if ($Period11ConsolidatedNetIncome -gt 0) { $Period11ConsolidatedNetIncome * $ReviewNciRate } else { 0 }
    [decimal]$Period11CommonNetIncome = $Period11ConsolidatedNetIncome - $Period11Nci
    [decimal]$Period11NetInvestment = ($ReviewTerminalGrowth / $TerminalReturn) * $Period11Nopat
    [decimal]$Period11Borrowing = $ReviewDebtShare * $Period11NetInvestment
    [decimal]$Period11OwnerCashFlow = $Period11CommonNetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($ReviewDiscountRate - $ReviewTerminalGrowth)
    [decimal]$TerminalPresentValue = $TerminalValue * $DiscountFactor
    [decimal]$ExcessAssets = if ($ApplyConvertibleTimingFix) { $ReviewExcessAfterTimingFix } else { $ReviewExcessBeforeTimingFix }
    [decimal]$UnflooredEquityValue = $ExplicitPv + $TerminalPresentValue + $ExcessAssets
    [decimal]$EquityValue = if ($UnflooredEquityValue -gt 0) { $UnflooredEquityValue } else { 0 }

    return [pscustomobject]@{
        Id = $Id; Schedule = $Schedule; ExplicitPv = $ExplicitPv; Period11Nopat = $Period11Nopat
        Period11NetInvestment = $Period11NetInvestment; Period11OwnerCashFlow = $Period11OwnerCashFlow
        TerminalValue = $TerminalValue; TerminalPresentValue = $TerminalPresentValue; ExcessAssets = $ExcessAssets
        UnflooredEquityValue = $UnflooredEquityValue; PerShare = $EquityValue / $ReviewShares
        LargestBalanceDifference = $LargestBalanceDifference
    }
}

function Review-RoundCent([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

# Required small known decimal check.
[decimal]$ReviewKnown = 1
for ($ReviewCheckIndex = 0; $ReviewCheckIndex -lt 3; $ReviewCheckIndex++) { $ReviewKnown /= [decimal]1.10 }
if ((Review-RoundCent $ReviewKnown) -ne [decimal]0.75) { throw "Known discount check failed: $ReviewKnown" }
Write-Output ('KNOWN CHECK: 1/(1.10)^3=' + $ReviewKnown.ToString('0.0000000000'))

$ReviewBefore = @{}
$ReviewAfter = @{}
foreach ($ReviewId in @('O1','O2','O3')) {
    $ReviewBefore[$ReviewId] = Review-ValueGoingConcern -Id $ReviewId -Outcome $ReviewOutcomes[$ReviewId] -ApplyConvertibleTimingFix $false
    $ReviewAfter[$ReviewId] = Review-ValueGoingConcern -Id $ReviewId -Outcome $ReviewOutcomes[$ReviewId] -ApplyConvertibleTimingFix $true
}

# O4 recovery, before and after R3. R2 adds equal cash and debt and has no recovery effect.
[decimal]$ReviewO4OriginalAssets = 466 + 10 + (740 * [decimal]0.70) + (127 * [decimal]0.25) + (265 * [decimal]0.30) + (42 * [decimal]0.50) + (109 * [decimal]0.10) + (2764 * [decimal]0.05) + (78 * [decimal]0.25)
[decimal]$ReviewO4OriginalClaims = 4906 + 648 + 270 + 227 + 57 + 37 + 1000
[decimal]$ReviewO4OriginalUnfloored = $ReviewO4OriginalAssets - $ReviewO4OriginalClaims
[decimal]$ReviewO4CorrectedAssets = $ReviewO4OriginalAssets + $ReviewConvertiblePrincipal
[decimal]$ReviewO4CorrectedClaims = $ReviewO4OriginalClaims + $ReviewConvertiblePrincipal + $ReviewExistingEarnout + $ReviewParamountEarnoutMidpoint
[decimal]$ReviewO4CorrectedUnfloored = $ReviewO4CorrectedAssets - $ReviewO4CorrectedClaims
[decimal]$ReviewO4PerShare = 0

# Validate earlier-stage values to the displayed cent.
$ReviewExpectedBefore = @{ O1 = [decimal]99.34; O2 = [decimal]40.48; O3 = [decimal]3.95 }
$ReviewExpectedAfter = @{ O1 = [decimal]99.91; O2 = [decimal]41.05; O3 = [decimal]4.51 }
foreach ($ReviewId in @('O1','O2','O3')) {
    if ((Review-RoundCent $ReviewBefore[$ReviewId].PerShare) -ne $ReviewExpectedBefore[$ReviewId]) { throw "$ReviewId before value does not reproduce." }
    if ((Review-RoundCent $ReviewAfter[$ReviewId].PerShare) -ne $ReviewExpectedAfter[$ReviewId]) { throw "$ReviewId after value does not reproduce." }
}
if ((Review-RoundCent $ReviewO4OriginalUnfloored) -ne [decimal]-5850.15) { throw 'O4 original unfloored value does not reproduce.' }
if ((Review-RoundCent $ReviewO4CorrectedUnfloored) -ne [decimal]-5952.15) { throw 'O4 corrected unfloored value does not reproduce.' }

# Validate the final printed outcome table, probabilities, steps, weighted value, change log and JSON.
$ReviewFinalTable = @(
    [pscustomobject]@{ Id = 'O1'; Name = 'Platform Flywheel'; Probability = [decimal]0.35; FairValue = [decimal]99.91 },
    [pscustomobject]@{ Id = 'O2'; Name = 'Processor Equilibrium'; Probability = [decimal]0.40; FairValue = [decimal]41.05 },
    [pscustomobject]@{ Id = 'O3'; Name = 'Roll-up Retrenchment'; Probability = [decimal]0.20; FairValue = [decimal]4.51 },
    [pscustomobject]@{ Id = 'O4'; Name = 'Financial Restructuring'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)
[decimal]$ReviewProbabilityTotal = 0
[decimal]$ReviewWeightedFromPrintedTable = 0
foreach ($ReviewRow in $ReviewFinalTable) {
    if ([string]::IsNullOrWhiteSpace($ReviewRow.Id) -or [string]::IsNullOrWhiteSpace($ReviewRow.Name)) { throw 'Outcome ID or name is missing.' }
    $ReviewProbabilityTotal += $ReviewRow.Probability
    $ReviewWeightedFromPrintedTable += $ReviewRow.Probability * $ReviewRow.FairValue
    [decimal]$ReviewStepCheck = $ReviewRow.Probability * 20
    if ($ReviewStepCheck -ne [decimal]::Truncate($ReviewStepCheck)) { throw "$($ReviewRow.Id) probability is not in 0.05 steps." }
}
[decimal]$ReviewProbabilityDifference = $ReviewProbabilityTotal - 1
if ($ReviewProbabilityDifference -lt 0) { $ReviewProbabilityDifference = -$ReviewProbabilityDifference }
if ($ReviewProbabilityDifference -gt [decimal]0.000000001) { throw "Probabilities sum to $ReviewProbabilityTotal" }
if ((Review-RoundCent $ReviewWeightedFromPrintedTable) -ne [decimal]52.29) { throw 'Printed outcome table does not weight to $52.29.' }

$ReviewAppliedChangeRows = @(
    [pscustomobject]@{ Finding = 'R2'; Id = 'O1' },
    [pscustomobject]@{ Finding = 'R2'; Id = 'O2' },
    [pscustomobject]@{ Finding = 'R2'; Id = 'O3' },
    [pscustomobject]@{ Finding = 'R3'; Id = 'O4' }
)
foreach ($ReviewId in @('O1','O2','O3','O4')) {
    if (-not ($ReviewAppliedChangeRows | Where-Object { $_.Id -eq $ReviewId })) { throw "$ReviewId is missing from the applied change log." }
}

$ReviewJsonText = '[{"name":"Platform Flywheel","probability":0.35,"fair_value":99.91},{"name":"Processor Equilibrium","probability":0.40,"fair_value":41.05},{"name":"Roll-up Retrenchment","probability":0.20,"fair_value":4.51},{"name":"Financial Restructuring","probability":0.05,"fair_value":0.00}]'
$ReviewParsedJson = ConvertFrom-Json -InputObject $ReviewJsonText
if ($ReviewParsedJson.Count -ne $ReviewFinalTable.Count) { throw 'JSON outcome count does not match the table.' }
for ($ReviewJsonIndex = 0; $ReviewJsonIndex -lt $ReviewParsedJson.Count; $ReviewJsonIndex++) {
    $ReviewJsonObject = $ReviewParsedJson[$ReviewJsonIndex]
    $ReviewPropertyNames = @($ReviewJsonObject.PSObject.Properties.Name)
    if ($ReviewPropertyNames.Count -ne 3 -or
        -not ($ReviewPropertyNames -contains 'name') -or
        -not ($ReviewPropertyNames -contains 'probability') -or
        -not ($ReviewPropertyNames -contains 'fair_value')) { throw 'JSON has the wrong fields.' }
    $ReviewTableRow = $ReviewFinalTable[$ReviewJsonIndex]
    if ($ReviewJsonObject.name -ne $ReviewTableRow.Name -or
        [decimal]$ReviewJsonObject.probability -ne $ReviewTableRow.Probability -or
        [decimal]$ReviewJsonObject.fair_value -ne $ReviewTableRow.FairValue) { throw 'JSON does not match the table.' }
}

Write-Output ('CHECKS: r=' + ($ReviewDiscountRate * 100).ToString('0.00') + '%; probabilities=' + $ReviewProbabilityTotal.ToString('0.0000000000') + '; weighted from printed table=' + $ReviewWeightedFromPrintedTable.ToString('0.0000') + '; rounded=' + (Review-RoundCent $ReviewWeightedFromPrintedTable).ToString('0.00'))
Write-Output ('BRIDGE: continuing debt=' + $ReviewContinuingPrincipal.ToString('0.00') + '; pre-fix excess=' + $ReviewExcessBeforeTimingFix.ToString('0.00') + '; post-fix excess=' + $ReviewExcessAfterTimingFix.ToString('0.00') + '; convert stub interest=' + ($ReviewConvertiblePrincipal * $ReviewConvertibleEffectiveRate * $ReviewConvertibleDays / 365).ToString('0.000000'))
foreach ($ReviewId in @('O1','O2','O3')) {
    $ReviewResult = $ReviewAfter[$ReviewId]
    Write-Output ($ReviewId + ': before=' + $ReviewBefore[$ReviewId].PerShare.ToString('0.000000') + '; after=' + $ReviewResult.PerShare.ToString('0.000000') + '; P1 revenue=' + $ReviewResult.Schedule[0].Revenue.ToString('0.000000') + '; P1 NI=' + $ReviewResult.Schedule[0].CommonNetIncome.ToString('0.000000') + '; explicit PV=' + $ReviewResult.ExplicitPv.ToString('0.000000') + '; P11 NOPAT=' + $ReviewResult.Period11Nopat.ToString('0.000000') + '; P11 net investment=' + $ReviewResult.Period11NetInvestment.ToString('0.000000') + '; P11 OCF=' + $ReviewResult.Period11OwnerCashFlow.ToString('0.000000') + '; terminal value=' + $ReviewResult.TerminalValue.ToString('0.000000') + '; terminal PV=' + $ReviewResult.TerminalPresentValue.ToString('0.000000') + '; max balance difference=' + $ReviewResult.LargestBalanceDifference.ToString('0.000000'))
}
Write-Output ('O4: before assets=' + $ReviewO4OriginalAssets.ToString('0.00') + '; before claims=' + $ReviewO4OriginalClaims.ToString('0.00') + '; before unfloored=' + $ReviewO4OriginalUnfloored.ToString('0.00') + '; after assets=' + $ReviewO4CorrectedAssets.ToString('0.00') + '; after claims=' + $ReviewO4CorrectedClaims.ToString('0.00') + '; after unfloored=' + $ReviewO4CorrectedUnfloored.ToString('0.00') + '; floored/share=' + $ReviewO4PerShare.ToString('0.00'))
Write-Output ('JSON=' + $ReviewJsonText)
