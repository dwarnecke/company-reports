$ErrorActionPreference = 'Stop'

# DUOL review-stage independent check. USD millions except per-share values.
# Load the Refute-stage driver register and its results, suppressing its report.
$null = . .\04-refute-recompute.ps1

# Required decimal arithmetic smoke test.
$Known = [decimal]'7.5' * [decimal]'4' / [decimal]'3'
if ($Known -ne [decimal]'10.0') { throw 'Decimal arithmetic check failed' }

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = [decimal]'0.000000001') {
    $difference = Abs-Decimal ($Actual - $Expected)
    if ($difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$difference"
    }
}

function Round2([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Review-YearDays([int]$Year) {
    return ([datetime]::new($Year + 1, 1, 1) - [datetime]::new($Year, 1, 1)).Days
}

# This is a second implementation of the corrected model. It starts with the
# stated segment drivers rather than importing any Refute-stage schedules.
function Review-Case($Case) {
    $Streams = @('Subscription', 'Advertising', 'DET', 'IAP', 'Other')

    # Build fiscal-year segment revenue from FY2026 and each case's growth path.
    $Fiscal = @()
    $Prior = @{}
    foreach ($stream in $Streams) { $Prior[$stream] = $FY26[$stream] }
    for ($yearIndex = 0; $yearIndex -lt 10; $yearIndex++) {
        $fiscalRow = [ordered]@{ Year = 2027 + $yearIndex }
        foreach ($stream in $Streams) {
            $next = $Prior[$stream] * ([decimal]'1' + $Case[$stream][$yearIndex])
            $fiscalRow[$stream] = $next
            $Prior[$stream] = $next
        }
        $Fiscal += [pscustomobject]$fiscalRow
    }

    $OpeningReviewNWC = $OpeningNWC
    $OpeningReviewFixed = $OpeningNetFixed
    $OpeningReviewDTA = $OpeningDTA
    $DiscountFactor = [decimal]'1'
    $PVExplicit = [decimal]'0'
    $Rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $PeriodStreams = @{}
        foreach ($stream in $Streams) {
            if ($period -eq 1) {
                $PeriodStreams[$stream] = $Q4[$stream] * [decimal]'47' / [decimal]'92' +
                    $Fiscal[0].$stream * [decimal]'318' / [decimal]'365'
            }
            else {
                $currentCalendarYear = 2026 + $period - 1
                $nextCalendarYear = $currentCalendarYear + 1
                $daysInCurrentYear = Review-YearDays $currentCalendarYear
                $daysInNextStub = ([datetime]::new($nextCalendarYear, 11, 15) - [datetime]::new($nextCalendarYear, 1, 1)).Days
                $PeriodStreams[$stream] = $Fiscal[$period - 2].$stream * [decimal]'47' / [decimal]$daysInCurrentYear +
                    $Fiscal[$period - 1].$stream * [decimal]$daysInNextStub / [decimal](Review-YearDays $nextCalendarYear)
            }
        }

        $Revenue = [decimal]'0'
        foreach ($stream in $Streams) { $Revenue += $PeriodStreams[$stream] }
        $OperatingIncome = $Revenue * $Case.OpMargin[$period - 1]

        # Corrected tax convention: retain the observed current provision while
        # a DTA remains, then pay the full 24% book rate after DTA exhaustion.
        if ($OperatingIncome -gt 0) {
            $BookTax = $OperatingIncome * $BookTaxRate
            $NormalizedCurrentTax = $OperatingIncome * $ObservedCurrentTaxRate
            $PotentialDTAUse = $BookTax - $NormalizedCurrentTax
            $DTAUse = if ($PotentialDTAUse -gt $OpeningReviewDTA) { $OpeningReviewDTA } else { $PotentialDTAUse }
            $CashTax = $BookTax - $DTAUse
        }
        else {
            $BookTax = [decimal]'0'
            $DTAUse = [decimal]'0'
            $CashTax = [decimal]'0'
        }
        $ClosingDTA = $OpeningReviewDTA - $DTAUse
        $NormalizedNetIncome = $OperatingIncome - $CashTax

        $DA = $Revenue * $Case.DA[$period - 1]
        $Capex = $Revenue * $Case.Capex[$period - 1]
        $ClosingNWC = $Revenue * $Case.NWC[$period - 1]
        $WCInvestment = $ClosingNWC - $OpeningReviewNWC
        $OwnerCash = $NormalizedNetIncome + $DA - $Capex - $WCInvestment
        $ClosingFixed = $OpeningReviewFixed + $Capex - $DA
        $InvestedCapital = $OperatingCash + $ClosingNWC + $ClosingFixed + $Goodwill + $ClosingDTA

        $DiscountFactor *= ([decimal]'1' + $R)
        $PV = $OwnerCash / $DiscountFactor
        $PVExplicit += $PV

        $Rows += [pscustomobject]@{
            Period = $period
            EndDate = $ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue = $Revenue
            OperatingIncome = $OperatingIncome
            CashTax = $CashTax
            NetIncome = $NormalizedNetIncome
            DA = $DA
            Capex = $Capex
            WCInvestment = $WCInvestment
            OwnerCash = $OwnerCash
            DiscountFactor = $DiscountFactor
            PV = $PV
            DTA = $ClosingDTA
            InvestedCapital = $InvestedCapital
        }

        $OpeningReviewNWC = $ClosingNWC
        $OpeningReviewFixed = $ClosingFixed
        $OpeningReviewDTA = $ClosingDTA
    }

    $P10 = $Rows[9]
    $TerminalNOPAT = $P10.OperatingIncome * ([decimal]'1' - $BookTaxRate)
    $TerminalReinvestmentRate = $Case.G / $R
    $TerminalReinvestment = $TerminalNOPAT * $TerminalReinvestmentRate
    $TerminalOwnerCash = $TerminalNOPAT - $TerminalReinvestment
    $TerminalValue = $TerminalOwnerCash * ([decimal]'1' + $Case.G) / ($R - $Case.G)
    $PVTerminal = $TerminalValue / $P10.DiscountFactor
    $Equity = $PVExplicit + $PVTerminal + $CorrectedExcessAssets - $Debt
    $PerShare = if ($Equity -gt 0) { $Equity / $Shares } else { [decimal]'0' }

    return [pscustomobject]@{
        ID = $Case.ID
        Name = $Case.Name
        Probability = $Case.P
        Rows = $Rows
        PVExplicit = $PVExplicit
        PVTerminal = $PVTerminal
        Equity = $Equity
        PerShare = $PerShare
        TerminalNOPAT = $TerminalNOPAT
        TerminalReinvestment = $TerminalReinvestment
        TerminalOwnerCash = $TerminalOwnerCash
    }
}

$ReviewResults = @()
$ReviewWeighted = [decimal]'0'
foreach ($case in $Cases) {
    $reviewResult = Review-Case $case
    $ReviewResults += $reviewResult
    $ReviewWeighted += $reviewResult.Probability * $reviewResult.PerShare
}

# Compare the independent implementation to the values published by Refute and
# carried through Compare.
for ($i = 0; $i -lt $ReviewResults.Count; $i++) {
    $review = $ReviewResults[$i]
    $reported = $Final.Results[$i]
    Assert-Close "$($review.ID) explicit PV" $review.PVExplicit $reported.PVFlows
    Assert-Close "$($review.ID) terminal PV" $review.PVTerminal $reported.PVTV
    Assert-Close "$($review.ID) equity" $review.Equity $reported.Equity
    Assert-Close "$($review.ID) per share" $review.PerShare $reported.PerShare
    for ($p = 0; $p -lt 10; $p++) {
        Assert-Close "$($review.ID) P$($p + 1) revenue" $review.Rows[$p].Revenue $reported.Rows[$p].Revenue
        Assert-Close "$($review.ID) P$($p + 1) owner cash" $review.Rows[$p].OwnerCash $reported.Rows[$p].OwnerCash
        Assert-Close "$($review.ID) P$($p + 1) PV" $review.Rows[$p].PV $reported.Rows[$p].PV
    }
}
Assert-Close 'Weighted unrounded value' $ReviewWeighted $Final.Weighted

# Applied-finding arithmetic and change-log checkpoints.
Assert-Close 'R2 current provision' ($Actual9MBookTax - $Actual9MDeferredTax) ([decimal]'8.975')
Assert-Close 'R2 current-tax rate' $ObservedCurrentTaxRate ([decimal]'8.975' / [decimal]'136.485')
Assert-Close 'R3 post-balance-sheet buyback' ([decimal]'82.0' - [decimal]'76.7') ([decimal]'5.3')
Assert-Close 'R3 corrected excess assets' $CorrectedExcessAssets ([decimal]'1227.297')

$ExpectedRounded = [ordered]@{
    Original = @([decimal]'167.97', [decimal]'112.95', [decimal]'54.83', [decimal]'20.38')
    AfterR1 = @([decimal]'155.58', [decimal]'108.10', [decimal]'54.83', [decimal]'20.38')
    AfterR2 = @([decimal]'155.44', [decimal]'107.97', [decimal]'54.61', [decimal]'20.25')
    Final = @([decimal]'155.34', [decimal]'107.87', [decimal]'54.51', [decimal]'20.15')
}
$Sets = [ordered]@{ Original = $Original; AfterR1 = $AfterR1; AfterR2 = $AfterR2; Final = $Final }
foreach ($setName in $Sets.Keys) {
    for ($i = 0; $i -lt 4; $i++) {
        Assert-Close "$setName change-log $($Cases[$i].ID)" (Round2 $Sets[$setName].Results[$i].PerShare) $ExpectedRounded[$setName][$i] ([decimal]'0')
    }
}
Assert-Close 'Original weighted rounded' (Round2 $Original.Weighted) ([decimal]'110.46') ([decimal]'0')
Assert-Close 'After R1 weighted rounded' (Round2 $AfterR1.Weighted) ([decimal]'104.93') ([decimal]'0')
Assert-Close 'After R2 weighted rounded' (Round2 $AfterR2.Weighted) ([decimal]'104.78') ([decimal]'0')
Assert-Close 'Final weighted rounded' (Round2 $Final.Weighted) ([decimal]'104.68') ([decimal]'0')

$ProbabilitySum = [decimal]'0'
foreach ($case in $Cases) { $ProbabilitySum += $case.P }
Assert-Close 'Probability sum' $ProbabilitySum ([decimal]'1') ([decimal]'0.000000001')

# The JSON block to be emitted in the final answer: parse it, check its exact
# schema, and match it to the final table.
$JsonText = '[{"name":"Platform expansion","probability":0.25,"fair_value":155.34},{"name":"Language flywheel","probability":0.50,"fair_value":107.87},{"name":"Free-user ceiling","probability":0.20,"fair_value":54.51},{"name":"AI displacement","probability":0.05,"fair_value":20.15}]'
$ParsedJson = $JsonText | ConvertFrom-Json
if ($ParsedJson.Count -ne 4) { throw "JSON outcome count failed: $($ParsedJson.Count)" }
for ($i = 0; $i -lt 4; $i++) {
    $propertyNames = @($ParsedJson[$i].PSObject.Properties.Name | Sort-Object)
    $expectedProperties = @('fair_value', 'name', 'probability')
    if (($propertyNames -join ',') -ne ($expectedProperties -join ',')) {
        throw "JSON schema failed for index ${i}: $($propertyNames -join ',')"
    }
    if ($ParsedJson[$i].name -ne $Cases[$i].Name) { throw "JSON name failed at index $i" }
    Assert-Close "JSON probability $i" ([decimal]$ParsedJson[$i].probability) $Cases[$i].P ([decimal]'0')
    Assert-Close "JSON fair value $i" ([decimal]$ParsedJson[$i].fair_value) (Round2 $ReviewResults[$i].PerShare) ([decimal]'0')
}

# Confirm that the schedule is an invested-capital roll-forward, not a complete
# double-entry balance sheet, as relabeled by applied finding R4.
$ReviewScheduleProperties = @($ReviewResults[0].Rows[0].PSObject.Properties.Name)
$HasCompleteBalanceSheet = ($ReviewScheduleProperties -contains 'Liabilities') -and ($ReviewScheduleProperties -contains 'Equity')
if ($HasCompleteBalanceSheet) { throw 'R4 label check failed: schedule unexpectedly contains a complete balance sheet' }

Write-Output "KNOWN_DECIMAL_TEST=$Known"
Write-Output "PROBABILITY_SUM=$ProbabilitySum"
Write-Output "WEIGHTED_UNROUNDED=$ReviewWeighted WEIGHTED_ROUNDED=$(Round2 $ReviewWeighted)"
Write-Output "JSON_PARSE=PASS JSON_COUNT=$($ParsedJson.Count) JSON_SCHEMA=name,probability,fair_value"
Write-Output "R2_CURRENT_PROVISION=$Actual9MCurrentTax R2_CURRENT_RATE=$ObservedCurrentTaxRate"
Write-Output "R3_BUYBACK_DELTA=$PostBalanceSheetBuybacks R3_EXCESS_ASSETS=$CorrectedExcessAssets"
Write-Output "R4_COMPLETE_BALANCE_SHEET=$HasCompleteBalanceSheet LABEL=operating_invested_capital_roll_forward"
foreach ($review in $ReviewResults) {
    $reported = $Final.Results | Where-Object ID -eq $review.ID
    Write-Output ("{0} RECOMPUTED_PS={1} ROUNDED={2} REPORTED_PS={3} PV_EXPLICIT={4} PV_TERMINAL={5} EQUITY={6}" -f $review.ID,$review.PerShare,(Round2 $review.PerShare),$reported.PerShare,$review.PVExplicit,$review.PVTerminal,$review.Equity)
}
Write-Output "APPLIED_EFFECTS"
for ($i = 0; $i -lt 4; $i++) {
    Write-Output ("{0} R1={1} R2={2} R3={3}" -f $Cases[$i].ID,($AfterR1.Results[$i].PerShare-$Original.Results[$i].PerShare),($AfterR2.Results[$i].PerShare-$AfterR1.Results[$i].PerShare),($Final.Results[$i].PerShare-$AfterR2.Results[$i].PerShare))
}
Write-Output "JSON=$JsonText"
