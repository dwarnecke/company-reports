# Final independent review of Micron Technology, Inc. (MU) outcome values
# All monetary amounts are USD millions; shares are millions.
# Driver arrays come from 03-model-dcf.ps1, but every valuation formula below
# is reimplemented for the Review stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs
$ModelInputScript = Join-Path $PSScriptRoot '03-model-dcf.ps1'
[decimal]$OriginalRate = [decimal]0.0933
[decimal]$CorrectedTreasury10Y = [decimal]0.0491
[decimal]$CorrectedERP = [decimal]0.0441
[decimal]$CorrectedRate = $CorrectedTreasury10Y + $CorrectedERP
[decimal]$CapitalGrantReceivable = [decimal]3319
[decimal]$PPandEAccountsPayable = [decimal]8618
[decimal]$CorrectedOpeningNWC = [decimal]13049

$PriorPrinted = [ordered]@{
    A = [decimal]1468.82
    B = [decimal]857.90
    C = [decimal]276.82
    D = [decimal]369.87
    E = [decimal]0.00
}
$PriorNWCOnlyPrinted = [ordered]@{
    A = [decimal]1466.40
    B = [decimal]856.68
    C = [decimal]276.53
    D = [decimal]369.45
}
$OriginalPrinted = [ordered]@{
    A = [decimal]1462.25
    B = [decimal]852.53
    C = [decimal]272.34
    D = [decimal]365.26
}
$FinalProbabilities = [ordered]@{
    A = [decimal]0.25
    B = [decimal]0.40
    C = [decimal]0.25
    D = [decimal]0.08
    E = [decimal]0.02
}
$FinalNames = [ordered]@{
    A = 'Architectural memory'
    B = 'Contracted oligopoly'
    C = 'Commodity reset'
    D = 'Execution displacement'
    E = 'Restructuring'
}
$RefuteReportPath = Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md'

# Load only the model's stated constants and scenario driver arrays. Suppress
# its own schedules and use no results or valuation function from that script.
$null = . $ModelInputScript

function Invoke-ReviewDCF {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [Parameter(Mandatory=$true)][decimal]$Rate,
        [Parameter(Mandatory=$true)][decimal]$StartingNWC,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$PriorSegmentRevenue = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    [decimal]$OpeningPeriodDebt = $OpeningDebt
    [decimal]$OpeningPeriodNWC = $StartingNWC
    [decimal]$TaxLossCarryforward = [decimal]0
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$ExplicitPresentValue = [decimal]0
    $Schedule = @()

    for ($PeriodIndex = 0; $PeriodIndex -lt 10; $PeriodIndex++) {
        [decimal[]]$SegmentRevenue = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        if ($PeriodIndex -eq 0) {
            for ($SegmentIndex = 0; $SegmentIndex -lt 5; $SegmentIndex++) {
                $SegmentRevenue[$SegmentIndex] = [decimal]$Scenario.P1[$SegmentIndex]
            }
        } else {
            for ($SegmentIndex = 0; $SegmentIndex -lt 5; $SegmentIndex++) {
                $SegmentRevenue[$SegmentIndex] = $PriorSegmentRevenue[$SegmentIndex] *
                    ([decimal]1 + [decimal]$Scenario.Growth[$PeriodIndex-1][$SegmentIndex])
            }
        }
        [decimal]$Revenue = ($SegmentRevenue | Measure-Object -Sum).Sum
        $RatioIndex = if ($HoldPreFadeRatios -and $PeriodIndex -gt 2) { 2 } else { $PeriodIndex }

        [decimal]$OperatingIncome = $Revenue * [decimal]$Scenario.OpMargin[$RatioIndex]
        [decimal]$Depreciation = $Revenue * [decimal]$Scenario.DARatio[$RatioIndex]
        [decimal]$CapitalExpenditures = $Revenue * [decimal]$Scenario.CapexRatio[$RatioIndex]
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Scenario.OtherReinvestRatio[$PeriodIndex]

        [decimal]$OperatingNWC =
            $Revenue * [decimal]$Scenario.ARRatio[$RatioIndex] +
            $Revenue * [decimal]$Scenario.InventoryRatio[$RatioIndex] +
            $Revenue * [decimal]$Scenario.OCARatio[$RatioIndex] -
            $Revenue * [decimal]$Scenario.APRatio[$RatioIndex] -
            $Revenue * [decimal]$Scenario.OCLRatio[$RatioIndex] -
            $Revenue * [decimal]$Scenario.CustomerDepositRatio[$RatioIndex]
        [decimal]$WorkingCapitalInvestment = $OperatingNWC - $OpeningPeriodNWC
        [decimal]$NetInvestment = $CapitalExpenditures - $Depreciation +
            $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $NetInvestment }
        if (($OpeningPeriodDebt + $NetBorrowing) -lt [decimal]0) {
            $NetBorrowing = -$OpeningPeriodDebt
        }

        [decimal]$InterestExpense = $OpeningPeriodDebt * [decimal]$Scenario.InterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$CurrentTaxBase = [decimal]0
        if ($PretaxIncome -lt [decimal]0) {
            $TaxLossCarryforward += -$PretaxIncome
        } else {
            [decimal]$TaxLossUsed = if ($TaxLossCarryforward -lt $PretaxIncome) {
                $TaxLossCarryforward
            } else {
                $PretaxIncome
            }
            $TaxLossCarryforward -= $TaxLossUsed
            $CurrentTaxBase = $PretaxIncome - $TaxLossUsed
        }
        [decimal]$Tax = $CurrentTaxBase * [decimal]$Scenario.TaxRate[$PeriodIndex]
        [decimal]$NetIncome = $PretaxIncome - $Tax
        [decimal]$OwnerCashFlow = $NetIncome + $Depreciation - $CapitalExpenditures -
            $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        # Cash is at period end; build discount factors by repeated division.
        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $ExplicitPresentValue += $PresentValue
        [decimal]$ClosingDebt = $OpeningPeriodDebt + $NetBorrowing
        $Schedule += [pscustomobject]@{
            Period=$PeriodIndex+1; Revenue=$Revenue; OpMargin=[decimal]$Scenario.OpMargin[$RatioIndex]
            OperatingIncome=$OperatingIncome
            Depreciation=$Depreciation; CapitalExpenditures=$CapitalExpenditures
            WorkingCapitalInvestment=$WorkingCapitalInvestment; OtherReinvestment=$OtherReinvestment
            OpeningDebt=$OpeningPeriodDebt; Interest=$InterestExpense; Tax=$Tax; NetIncome=$NetIncome
            NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; ClosingDebt=$ClosingDebt
            OperatingNWC=$OperatingNWC; DiscountFactor=$DiscountFactor; PresentValue=$PresentValue
        }
        $PriorSegmentRevenue = $SegmentRevenue
        $OpeningPeriodDebt = $ClosingDebt
        $OpeningPeriodNWC = $OperatingNWC
    }

    $Period10 = $Schedule[-1]
    [decimal]$ReturnOnNewCapital = if ($Scenario.HasTerminalMoat) {
        [decimal]$Scenario.ReturnOnNewCapital
    } else {
        $Rate
    }
    [decimal]$Period11Revenue = $Period10.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$Period11OperatingIncome = $Period11Revenue * $Period10.OpMargin
    [decimal]$Period11NOPAT = $Period11OperatingIncome *
        ([decimal]1 - [decimal]$Scenario.TaxRate[9])
    [decimal]$Period11Interest = $Period10.ClosingDebt * [decimal]$Scenario.InterestRate
    [decimal]$Period11PretaxIncome = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11Tax = if ($Period11PretaxIncome -gt [decimal]0) {
        $Period11PretaxIncome * [decimal]$Scenario.TaxRate[9]
    } else {
        [decimal]0
    }
    [decimal]$Period11NetIncome = $Period11PretaxIncome - $Period11Tax
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $ReturnOnNewCapital) * $Period11NOPAT
    [decimal]$Period11NetBorrowing = if ($NoNewBorrowing) {
        [decimal]0
    } else {
        $DebtShare * $Period11NetInvestment
    }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment +
        $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$TerminalPresentValue = $TerminalValue * $Period10.DiscountFactor
    [decimal]$UnflooredEquityValue = $ExplicitPresentValue + $TerminalPresentValue + $ExcessAssets
    [decimal]$EquityValue = if ($UnflooredEquityValue -gt [decimal]0) {
        $UnflooredEquityValue
    } else {
        [decimal]0
    }

    [pscustomobject]@{
        Id=$Scenario.Id; Schedule=$Schedule; Rate=$Rate; ReturnOnNewCapital=$ReturnOnNewCapital
        Period11NOPAT=$Period11NOPAT; Period11NetInvestment=$Period11NetInvestment
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue
        ExplicitPresentValue=$ExplicitPresentValue; TerminalPresentValue=$TerminalPresentValue
        UnflooredEquityValue=$UnflooredEquityValue; PerShare=$EquityValue/$DilutedShares
    }
}

# Required small known calculation.
[decimal]$KnownDiscountFactor = [decimal]1
$KnownDiscountFactor = $KnownDiscountFactor / [decimal]1.10
$KnownDiscountFactor = $KnownDiscountFactor / [decimal]1.10
[decimal]$KnownPresentValue = [decimal]100 * $KnownDiscountFactor
[decimal]$KnownExpected = [decimal]::Parse(
    '82.64462809917355371900826446',
    [Globalization.CultureInfo]::InvariantCulture
)
[decimal]$KnownError = $KnownPresentValue - $KnownExpected
if ($KnownError -lt [decimal]0) { $KnownError = -$KnownError }
if ($KnownError -gt [decimal]0.0000000000000000000001) {
    throw 'Known repeated-division discount calculation failed.'
}

# Check the source-data arithmetic behind R1 before using it.
[decimal]$ExpectedOpeningNWC = $OpeningNWC + $PPandEAccountsPayable - $CapitalGrantReceivable
if ($ExpectedOpeningNWC -ne $CorrectedOpeningNWC) {
    throw 'Corrected opening NWC does not reproduce from its source inputs.'
}

$OriginalResults = @()
$NWCOnlyResults = @()
$FinalResults = @()
$SensitivityResults = @()
foreach ($Scenario in $Scenarios) {
    $OriginalResults += Invoke-ReviewDCF -Scenario $Scenario -Rate $OriginalRate -StartingNWC $OpeningNWC
    $NWCOnlyResults += Invoke-ReviewDCF -Scenario $Scenario -Rate $OriginalRate -StartingNWC $CorrectedOpeningNWC
    $FinalResults += Invoke-ReviewDCF -Scenario $Scenario -Rate $CorrectedRate -StartingNWC $CorrectedOpeningNWC
    $SensitivityResults += [pscustomobject]@{
        Id=$Scenario.Id
        Minus100bp=(Invoke-ReviewDCF -Scenario $Scenario -Rate ($CorrectedRate-[decimal]0.01) -StartingNWC $CorrectedOpeningNWC).PerShare
        Plus100bp=(Invoke-ReviewDCF -Scenario $Scenario -Rate ($CorrectedRate+[decimal]0.01) -StartingNWC $CorrectedOpeningNWC).PerShare
        NoBorrowing=(Invoke-ReviewDCF -Scenario $Scenario -Rate $CorrectedRate -StartingNWC $CorrectedOpeningNWC -NoNewBorrowing $true).PerShare
        HoldPreFade=(Invoke-ReviewDCF -Scenario $Scenario -Rate $CorrectedRate -StartingNWC $CorrectedOpeningNWC -HoldPreFadeRatios $true).PerShare
    }
}

# Outcome E waterfall is recomputed even though it was unchanged.
[decimal]$ERemainingCashAndInvestments = [decimal]30000
[decimal]$EReceivablesRecovery = $OpeningReceivables * [decimal]0.50
[decimal]$EInventoryRecovery = $OpeningInventory * [decimal]0.20
[decimal]$EPPandERecovery = $OpeningPPandE * [decimal]0.20
[decimal]$EOtherAssetRecovery = ($OpeningOtherCurrentAssets + $OpeningGoodwill +
    $OpeningOtherNoncurrentAssets) * [decimal]0.05
[decimal]$ERecordedLiabilities = [decimal]57510
[decimal]$EPurchaseObligations = [decimal]10800
[decimal]$EAdditionalClaims = [decimal]15000
[decimal]$EUnflooredEquity = $ERemainingCashAndInvestments + $EReceivablesRecovery +
    $EInventoryRecovery + $EPPandERecovery + $EOtherAssetRecovery -
    $ERecordedLiabilities - $EPurchaseObligations - $EAdditionalClaims
[decimal]$EPerShare = if ($EUnflooredEquity -gt [decimal]0) {
    $EUnflooredEquity / $DilutedShares
} else {
    [decimal]0
}

# Final-table checks use its printed two-decimal values, as the Review prompt requires.
[decimal]$ProbabilitySum = [decimal]0
[decimal]$WeightedFromPrinted = [decimal]0
[decimal]$WeightedFromPrecise = [decimal]0
$FinalTable = @()
foreach ($Result in $FinalResults) {
    [decimal]$Probability = $FinalProbabilities[$Result.Id]
    [decimal]$RoundedValue = [decimal]::Round($Result.PerShare, 2, [MidpointRounding]::AwayFromZero)
    if ($RoundedValue -ne $PriorPrinted[$Result.Id]) {
        throw ('Final printed value mismatch for outcome ' + $Result.Id)
    }
    $FinalTable += [pscustomobject]@{
        Id=$Result.Id; Name=$FinalNames[$Result.Id]; Probability=$Probability
        FairValue=$RoundedValue
    }
    $ProbabilitySum += $Probability
    $WeightedFromPrinted += $Probability * $RoundedValue
    $WeightedFromPrecise += $Probability * $Result.PerShare
}

# R3 reproduction: the original balance-check plug was always zero, but owner
# capital failed the cash-flow roll. Check its four period-1 gaps directly.
[decimal]$OpeningOperatingAssets = $MinimumOperatingCash + $OpeningReceivables +
    $OpeningInventory + $OpeningOtherCurrentAssets + $OpeningPPandE +
    $OpeningGoodwill + $OpeningOtherNoncurrentAssets
[decimal]$OpeningOperatingLiabilities = $OpeningAPAccrued +
    $OpeningOtherCurrentLiabilities + $OpeningCustomerContractLiabilities +
    $OpeningOtherNoncurrentLiabilities
[decimal]$OpeningOwnerCapital = $OpeningOperatingAssets - $OpeningOperatingLiabilities - $OpeningDebt
$ExpectedPeriod1CapitalGaps = [ordered]@{
    A=[decimal]1026; B=[decimal]1086; C=[decimal]1226; D=[decimal]981
}
$R3CapitalGaps = @()
foreach ($ModelResult in $BaseResults) {
    [decimal]$PriorOwnerCapital = $OpeningOwnerCapital
    foreach ($Row in $ModelResult.Rows) {
        [decimal]$CapitalRollGap = $Row.OwnerCapital - $PriorOwnerCapital -
            ($Row.NetIncome - $Row.OwnerCashFlow)
        $R3CapitalGaps += [pscustomobject]@{
            Id=$ModelResult.Scenario.Id; Period=$Row.Period; Gap=$CapitalRollGap
        }
        if ($Row.Period -eq 1) {
            [decimal]$Period1GapError = $CapitalRollGap -
                $ExpectedPeriod1CapitalGaps[$ModelResult.Scenario.Id]
            if ($Period1GapError -lt [decimal]0) { $Period1GapError = -$Period1GapError }
            if ($Period1GapError -gt [decimal]0.000000000001) {
                throw ('R3 period-1 owner-capital gap mismatch for ' + $ModelResult.Scenario.Id)
            }
        }
        if ($Row.Period -gt 1) {
            [decimal]$ExpectedLaterGap = -([decimal]$Row.OtherReinvestment)
            [decimal]$LaterGapError = $CapitalRollGap - $ExpectedLaterGap
            if ($LaterGapError -lt [decimal]0) { $LaterGapError = -$LaterGapError }
            if ($LaterGapError -gt [decimal]0.000000000001) {
                throw ('R3 later-period owner-capital gap mismatch for ' + $ModelResult.Scenario.Id +
                    ' period ' + $Row.Period + ': actual=' + $CapitalRollGap +
                    ', expected=' + $ExpectedLaterGap)
            }
        }
        $PriorOwnerCapital = $Row.OwnerCapital
    }
}
$FinalTable += [pscustomobject]@{
    Id='E'; Name=$FinalNames.E; Probability=$FinalProbabilities.E; FairValue=[decimal]0
}
$ProbabilitySum += $FinalProbabilities.E
$WeightedFromPrinted += $FinalProbabilities.E * [decimal]0
$WeightedFromPrecise += $FinalProbabilities.E * $EPerShare
[decimal]$ProbabilityError = $ProbabilitySum - [decimal]1
if ($ProbabilityError -lt [decimal]0) { $ProbabilityError = -$ProbabilityError }
if ($ProbabilityError -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to one within 1e-9.'
}

# Confirm that each final outcome has all required fields and permitted steps.
foreach ($Outcome in $FinalTable) {
    if ([string]::IsNullOrWhiteSpace([string]$Outcome.Id) -or
        [string]::IsNullOrWhiteSpace([string]$Outcome.Name)) {
        throw 'An outcome is missing an ID or name.'
    }
    if ($Outcome.Probability -lt [decimal]0 -or $Outcome.FairValue -lt [decimal]0) {
        throw 'An outcome has a negative probability or floored fair value.'
    }
    [decimal]$StepRemainder = ($Outcome.Probability * [decimal]100) % [decimal]5
    if ($Outcome.Probability -ge [decimal]0.10 -and $StepRemainder -ne [decimal]0) {
        throw ('Probability is not in 0.05 steps for outcome ' + $Outcome.Id)
    }
}

# R1 and R2 change-log reproduction, outcome by outcome.
foreach ($Result in $FinalResults) {
    $OriginalResult = $OriginalResults | Where-Object Id -eq $Result.Id
    $NWCOnlyResult = $NWCOnlyResults | Where-Object Id -eq $Result.Id
    [decimal]$OriginalRounded = [decimal]::Round($OriginalResult.PerShare,2,[MidpointRounding]::AwayFromZero)
    [decimal]$NWCOnlyRounded = [decimal]::Round($NWCOnlyResult.PerShare,2,[MidpointRounding]::AwayFromZero)
    if ($OriginalRounded -ne $OriginalPrinted[$Result.Id] -or
        $NWCOnlyRounded -ne $PriorNWCOnlyPrinted[$Result.Id]) {
        throw ('Change-log reproduction failed for outcome ' + $Result.Id)
    }
}

# Check the actual prior-stage report: every A-D change has before and after
# values in the R1/R2 change log. Compare adopted no discrepancy.
$RefuteReport = Get-Content -LiteralPath $RefuteReportPath -Raw
$ExpectedChangeRows = @(
    @{ Finding='R1'; Id='A'; Before='$1,462.25'; After='$1,466.40' },
    @{ Finding='R1'; Id='B'; Before='$852.53'; After='$856.68' },
    @{ Finding='R1'; Id='C'; Before='$272.34'; After='$276.53' },
    @{ Finding='R1'; Id='D'; Before='$365.26'; After='$369.45' },
    @{ Finding='R2'; Id='A'; Before='$1,466.40'; After='$1,468.82' },
    @{ Finding='R2'; Id='B'; Before='$856.68'; After='$857.90' },
    @{ Finding='R2'; Id='C'; Before='$276.53'; After='$276.82' },
    @{ Finding='R2'; Id='D'; Before='$369.45'; After='$369.87' }
)
foreach ($ExpectedRow in $ExpectedChangeRows) {
    $ReportLine = @(($RefuteReport -split "`r?`n") | Where-Object {
        $_ -like ('| ' + $ExpectedRow.Finding + ' | ' + $ExpectedRow.Id + ' |*')
    })
    if ($ReportLine.Count -ne 1 -or
        $ReportLine -notlike ('*' + $ExpectedRow.Before + '*') -or
        $ReportLine -notlike ('*' + $ExpectedRow.After + '*')) {
        throw ('Prior change-log row missing or mismatched for ' +
            $ExpectedRow.Finding + '/' + $ExpectedRow.Id)
    }
}

# Parse the exact proposed JSON and compare every value and field with the table.
$JsonText = @'
[
  {"name": "Architectural memory", "probability": 0.25, "fair_value": 1468.82},
  {"name": "Contracted oligopoly", "probability": 0.40, "fair_value": 857.90},
  {"name": "Commodity reset", "probability": 0.25, "fair_value": 276.82},
  {"name": "Execution displacement", "probability": 0.08, "fair_value": 369.87},
  {"name": "Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$ParsedJson = $JsonText | ConvertFrom-Json
if ($ParsedJson.Count -ne $FinalTable.Count) { throw 'JSON outcome count mismatch.' }
for ($Index = 0; $Index -lt $FinalTable.Count; $Index++) {
    $JsonProperties = @($ParsedJson[$Index].PSObject.Properties.Name)
    if ($JsonProperties.Count -ne 3 -or
        $JsonProperties -notcontains 'name' -or
        $JsonProperties -notcontains 'probability' -or
        $JsonProperties -notcontains 'fair_value') {
        throw 'JSON contains fields other than the required three.'
    }
    if ([string]$ParsedJson[$Index].name -ne [string]$FinalTable[$Index].Name -or
        [decimal]$ParsedJson[$Index].probability -ne [decimal]$FinalTable[$Index].Probability -or
        [decimal]$ParsedJson[$Index].fair_value -ne [decimal]$FinalTable[$Index].FairValue) {
        throw ('JSON/table mismatch at row ' + $Index)
    }
}

Write-Output ('KNOWN_CHECK_PV=' + $KnownPresentValue.ToString('0.00000000000000000000000000'))
Write-Output ('SOURCE_CHECK|opening_nwc=' + $OpeningNWC + '|ppe_payable=' + $PPandEAccountsPayable +
    '|capital_grant_receivable=' + $CapitalGrantReceivable + '|corrected=' + $CorrectedOpeningNWC)
Write-Output ('RATE_CHECK|treasury=' + $CorrectedTreasury10Y + '|erp=' + $CorrectedERP +
    '|sum=' + $CorrectedRate)
Write-Output 'RECOMPUTE|ID|ORIGINAL|R1_NWC_ONLY|FINAL|PRIOR_PRINTED|DELTA_TO_PRIOR_PRECISE'
foreach ($Result in $FinalResults) {
    $OriginalResult = $OriginalResults | Where-Object Id -eq $Result.Id
    $NWCOnlyResult = $NWCOnlyResults | Where-Object Id -eq $Result.Id
    Write-Output (($Result.Id,$OriginalResult.PerShare,$NWCOnlyResult.PerShare,$Result.PerShare,
        $PriorPrinted[$Result.Id],($Result.PerShare-$PriorPrinted[$Result.Id])) -join '|')
}
Write-Output 'R3_CAPITAL_ROLL|ID|PERIOD1_GAP|LATER_GAP_TEST'
foreach ($Scenario in $Scenarios) {
    $Period1Gap = ($R3CapitalGaps | Where-Object { $_.Id -eq $Scenario.Id -and $_.Period -eq 1 }).Gap
    Write-Output (($Scenario.Id,$Period1Gap,'equals_negative_other_reinvestment') -join '|')
}
Write-Output 'TERMINAL|ID|R|P11_NOPAT|P11_NET_INVESTMENT|P11_OWNER_CF|TV|PV_EXPLICIT|PV_TERMINAL|UNFLOORED|PER_SHARE'
foreach ($Result in $FinalResults) {
    Write-Output (($Result.Id,$Result.ReturnOnNewCapital,$Result.Period11NOPAT,
        $Result.Period11NetInvestment,$Result.Period11OwnerCashFlow,$Result.TerminalValue,
        $Result.ExplicitPresentValue,$Result.TerminalPresentValue,$Result.UnflooredEquityValue,
        $Result.PerShare) -join '|')
}
Write-Output 'SENSITIVITIES|ID|MINUS100BP|PLUS100BP|NO_BORROWING|HOLD_PRE_FADE'
foreach ($Sensitivity in $SensitivityResults) {
    Write-Output (($Sensitivity.Id,$Sensitivity.Minus100bp,$Sensitivity.Plus100bp,
        $Sensitivity.NoBorrowing,$Sensitivity.HoldPreFade) -join '|')
}
Write-Output ('RESTRUCTURING|unfloored=' + $EUnflooredEquity + '|per_share=' + $EPerShare)
Write-Output ('PROBABILITY_SUM=' + $ProbabilitySum)
[decimal]$OriginalWeighted = [decimal]0
[decimal]$NWCOnlyWeighted = [decimal]0
foreach ($Result in $FinalResults) {
    [decimal]$Probability = $FinalProbabilities[$Result.Id]
    $OriginalWeighted += $Probability * [decimal](
        ($OriginalResults | Where-Object Id -eq $Result.Id).PerShare
    )
    $NWCOnlyWeighted += $Probability * [decimal](
        ($NWCOnlyResults | Where-Object Id -eq $Result.Id).PerShare
    )
}
Write-Output ('FINDING_EFFECTS|R1=' + ($NWCOnlyWeighted-$OriginalWeighted) +
    '|R2=' + ($WeightedFromPrecise-$NWCOnlyWeighted) + '|R3=0|R4=0')
Write-Output ('WEIGHTED_FROM_PRINTED=' + $WeightedFromPrinted +
    '|rounded=' + ([decimal]::Round($WeightedFromPrinted,2,[MidpointRounding]::AwayFromZero)) +
    '|weighted_from_precise=' + $WeightedFromPrecise)
Write-Output 'FINAL_TABLE|ID|NAME|PROBABILITY|FAIR_VALUE'
foreach ($Outcome in $FinalTable) {
    Write-Output (($Outcome.Id,$Outcome.Name,$Outcome.Probability,$Outcome.FairValue.ToString('0.00')) -join '|')
}
Write-Output 'JSON_PARSE_AND_MATCH=PASS'
Write-Output 'PRIOR_CHANGE_LOG_CHECK=PASS'
