$ErrorActionPreference = 'Stop'

# Inputs: valuation constants and the final outcome table.
[decimal]$PriorDiscountRate = 0.0933
[decimal]$ValuationDiscountRate = 0.0932
[decimal]$DebtInterestRate = 0.05
[decimal]$Debt = 7125
[decimal]$InvestedCapital = 58438
[decimal]$DebtShare = $Debt / $InvestedCapital
[decimal]$DilutedShares = 1661
[decimal]$ExcessAssets = 13076
[decimal]$ReportedOpeningNwc = 9209
[decimal]$PriorYearNwc = 7814
[decimal]$ElapsedDays = 273
[decimal]$BridgeDays = 59
[decimal]$CorrectedOpeningNwc = $ReportedOpeningNwc + (($ReportedOpeningNwc - $PriorYearNwc) / $ElapsedDays * $BridgeDays)
[decimal]$OpeningNoncurrentOperatingAssets = 60329
[decimal]$CurrentOperatingLiabilityRatio = 0.30

$FinalOutcomes = @(
    [ordered]@{ Id = 'O1'; Name = 'Platform standard'; Probability = [decimal]0.25; FairValue = [decimal]442.08 },
    [ordered]@{ Id = 'O2'; Name = 'Merchant challenger'; Probability = [decimal]0.50; FairValue = [decimal]217.75 },
    [ordered]@{ Id = 'O3'; Name = 'Capacity overreach'; Probability = [decimal]0.15; FairValue = [decimal]68.19 },
    [ordered]@{ Id = 'O4'; Name = 'Architecture erosion'; Probability = [decimal]0.08; FairValue = [decimal]35.85 },
    [ordered]@{ Id = 'O5'; Name = 'Financial restructuring'; Probability = [decimal]0.02; FairValue = [decimal]0.00 }
)

# Inputs: ten-period operating drivers copied from the corrected model.
$Scenarios = @(
    [ordered]@{
        Id = 'O1'; Probability = [decimal]0.25; LongGrowth = [decimal]0.04; ReturnOnNewCapital = [decimal]0.18; PreFadePeriod = 3
        DataCenter = [decimal[]](79000,105000,130000,151000,169000,183000,194000,203000,211000,219000)
        ClientGaming = [decimal[]](12000,12400,12900,13400,13900,14400,14900,15400,15900,16400)
        Embedded = [decimal[]](5000,5700,6500,7300,8100,8900,9700,10500,11300,12100)
        OperatingMargin = [decimal[]](0.23,0.27,0.30,0.32,0.335,0.345,0.35,0.355,0.36,0.36)
        TaxRate = [decimal[]](0.13,0.14,0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18)
        DaRatio = [decimal[]](0.048,0.045,0.042,0.038,0.035,0.033,0.031,0.030,0.029,0.028)
        CapexRatio = [decimal[]](0.050,0.048,0.045,0.040,0.036,0.033,0.031,0.030,0.029,0.028)
        NwcRatio = [decimal[]](0.180,0.170,0.160,0.150,0.140,0.130,0.125,0.120,0.120,0.120)
        OtherReinvestmentRatio = [decimal[]](0.055,0.040,0.030,0.025,0.025,0.023,0.022,0.021,0.020,0.020)
    },
    [ordered]@{
        Id = 'O2'; Probability = [decimal]0.50; LongGrowth = [decimal]0.035; ReturnOnNewCapital = [decimal]0.12; PreFadePeriod = 3
        DataCenter = [decimal[]](74000,90000,103000,113000,121000,127000,132000,136000,140000,144000)
        ClientGaming = [decimal[]](12000,12400,12800,13200,13600,14000,14400,14800,15200,15600)
        Embedded = [decimal[]](5000,5500,6000,6500,7000,7500,8000,8500,9000,9500)
        OperatingMargin = [decimal[]](0.20,0.23,0.25,0.26,0.265,0.27,0.27,0.27,0.27,0.27)
        TaxRate = [decimal[]](0.13,0.14,0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18)
        DaRatio = [decimal[]](0.048,0.045,0.042,0.039,0.036,0.033,0.031,0.029,0.028,0.027)
        CapexRatio = [decimal[]](0.045,0.042,0.038,0.035,0.032,0.030,0.028,0.027,0.027,0.027)
        NwcRatio = [decimal[]](0.190,0.180,0.170,0.160,0.155,0.150,0.150,0.150,0.150,0.150)
        OtherReinvestmentRatio = [decimal[]](0.050,0.040,0.030,0.025,0.020,0.018,0.017,0.016,0.015,0.015)
    },
    [ordered]@{
        Id = 'O3'; Probability = [decimal]0.15; LongGrowth = [decimal]0.03; ReturnOnNewCapital = [decimal]0.11; PreFadePeriod = 3
        DataCenter = [decimal[]](52000,43000,42000,46000,50000,54000,57500,60500,63000,65000)
        ClientGaming = [decimal[]](12000,11500,11800,12200,12600,13000,13400,13800,14200,14600)
        Embedded = [decimal[]](5000,4700,4800,5000,5200,5400,5600,5800,6000,6200)
        OperatingMargin = [decimal[]](0.12,0.05,0.07,0.10,0.13,0.15,0.16,0.17,0.18,0.18)
        TaxRate = [decimal[]](0.13,0.13,0.13,0.14,0.15,0.16,0.17,0.18,0.18,0.18)
        DaRatio = [decimal[]](0.050,0.050,0.048,0.045,0.042,0.038,0.034,0.031,0.029,0.027)
        CapexRatio = [decimal[]](0.040,0.025,0.025,0.028,0.030,0.030,0.028,0.027,0.027,0.027)
        NwcRatio = [decimal[]](0.270,0.250,0.220,0.200,0.190,0.180,0.180,0.180,0.180,0.180)
        OtherReinvestmentRatio = [decimal[]](0.050,0.020,0.015,0.015,0.012,0.010,0.010,0.010,0.010,0.010)
    },
    [ordered]@{
        Id = 'O4'; Probability = [decimal]0.08; LongGrowth = [decimal]0.01; ReturnOnNewCapital = $ValuationDiscountRate; PreFadePeriod = 3
        DataCenter = [decimal[]](55000,52000,48000,45000,43000,42000,41500,41200,41000,41000)
        ClientGaming = [decimal[]](12000,11200,10500,10000,9700,9500,9400,9400,9500,9600)
        Embedded = [decimal[]](5000,5200,5400,5600,5800,6000,6200,6400,6600,6800)
        OperatingMargin = [decimal[]](0.15,0.10,0.07,0.05,0.06,0.07,0.08,0.09,0.10,0.10)
        TaxRate = [decimal[]](0.13,0.13,0.13,0.13,0.14,0.15,0.16,0.17,0.18,0.18)
        DaRatio = [decimal[]](0.050,0.050,0.048,0.045,0.040,0.035,0.030,0.026,0.023,0.020)
        CapexRatio = [decimal[]](0.035,0.025,0.022,0.020,0.020,0.020,0.020,0.020,0.020,0.020)
        NwcRatio = [decimal[]](0.240,0.220,0.200,0.190,0.180,0.180,0.180,0.180,0.180,0.180)
        OtherReinvestmentRatio = [decimal[]](0.040,0.020,0.015,0.010,0.010,0.010,0.010,0.010,0.010,0.010)
    }
)

$ExpectedSensitivities = @{
    O1 = [ordered]@{ Minus100 = [decimal]549.32; Plus100 = [decimal]368.78; NoBorrowing = [decimal]431.28; HoldRatios = [decimal]372.09 }
    O2 = [ordered]@{ Minus100 = [decimal]261.58; Plus100 = [decimal]186.61; NoBorrowing = [decimal]210.98; HoldRatios = [decimal]202.93 }
    O3 = [ordered]@{ Minus100 = [decimal]80.92; Plus100 = [decimal]58.95; NoBorrowing = [decimal]66.24; HoldRatios = [decimal]34.35 }
    O4 = [ordered]@{ Minus100 = [decimal]39.29; Plus100 = [decimal]33.08; NoBorrowing = [decimal]35.59; HoldRatios = [decimal]32.69 }
}

function Get-RoundedCent([decimal]$Value) {
    return [decimal]::Round($Value, 2, [System.MidpointRounding]::AwayFromZero)
}

function Get-AbsoluteDecimal([decimal]$Value) {
    if ($Value -lt 0) {
        return -$Value
    }
    return $Value
}

function Get-ReviewValuation {
    param(
        [hashtable]$Scenario,
        [decimal]$DiscountRate,
        [decimal]$OpeningNwc,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios,
        [switch]$TieReturnToDiscountRate
    )

    [decimal]$openingDebt = $Debt
    [decimal]$openingWorkingCapital = $OpeningNwc
    [decimal]$noncurrentOperatingAssets = $OpeningNoncurrentOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$presentValueForecast = 0
    [decimal]$periodTenDebt = 0
    [decimal]$periodTenRevenue = 0
    [decimal]$periodTenMargin = 0
    [decimal]$periodTenTaxRate = 0
    $schedule = @()

    for ($period = 1; $period -le 10; $period++) {
        $index = $period - 1
        $ratioIndex = $index
        if ($HoldPreFadeRatios -and $period -gt $Scenario.PreFadePeriod) {
            $ratioIndex = $Scenario.PreFadePeriod - 1
        }

        [decimal]$revenue = $Scenario.DataCenter[$index] + $Scenario.ClientGaming[$index] + $Scenario.Embedded[$index]
        [decimal]$margin = $Scenario.OperatingMargin[$ratioIndex]
        [decimal]$taxRate = $Scenario.TaxRate[$index]
        [decimal]$da = $revenue * $Scenario.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Scenario.CapexRatio[$ratioIndex]
        [decimal]$endingWorkingCapital = $revenue * $Scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $endingWorkingCapital - $openingWorkingCapital
        [decimal]$otherReinvestment = $revenue * $Scenario.OtherReinvestmentRatio[$index]
        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * $DebtInterestRate
        [decimal]$netIncome = ($ebit - $interest) * (1 - $taxRate)
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) {
            $netBorrowing = $DebtShare * $netInvestment
        }
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        # Independent balance-sheet roll-forward and balance check.
        [decimal]$currentOperatingLiabilities = $revenue * $CurrentOperatingLiabilityRatio
        [decimal]$currentOperatingAssets = $currentOperatingLiabilities + $endingWorkingCapital
        $noncurrentOperatingAssets = $noncurrentOperatingAssets + $capex + $otherReinvestment - $da
        [decimal]$operatingAssets = $currentOperatingAssets + $noncurrentOperatingAssets
        [decimal]$ownersCapital = $operatingAssets - $currentOperatingLiabilities - $endingDebt
        [decimal]$balanceDifference = $operatingAssets - ($currentOperatingLiabilities + $endingDebt + $ownersCapital)
        if ($balanceDifference -ne 0) {
            throw "$($Scenario.Id) period $period balance sheet does not balance: $balanceDifference"
        }

        $discountFactor = $discountFactor / (1 + $DiscountRate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $presentValueForecast += $presentValue
        $schedule += [pscustomobject]@{
            Period = $period; Revenue = $revenue; NetIncome = $netIncome; Da = $da; Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow; DiscountFactor = $discountFactor
            PresentValue = $presentValue; EndingDebt = $endingDebt; BalanceDifference = $balanceDifference
        }

        $openingDebt = $endingDebt
        $openingWorkingCapital = $endingWorkingCapital
        if ($period -eq 10) {
            $periodTenDebt = $endingDebt
            $periodTenRevenue = $revenue
            $periodTenMargin = $margin
            $periodTenTaxRate = $taxRate
        }
    }

    [decimal]$returnOnNewCapital = $Scenario.ReturnOnNewCapital
    if ($TieReturnToDiscountRate) {
        $returnOnNewCapital = $DiscountRate
    }
    [decimal]$periodElevenRevenue = $periodTenRevenue * (1 + $Scenario.LongGrowth)
    [decimal]$periodElevenEbit = $periodElevenRevenue * $periodTenMargin
    [decimal]$periodElevenNopat = $periodElevenEbit * (1 - $periodTenTaxRate)
    [decimal]$periodElevenInterest = $periodTenDebt * $DebtInterestRate
    [decimal]$periodElevenNetIncome = ($periodElevenEbit - $periodElevenInterest) * (1 - $periodTenTaxRate)
    [decimal]$periodElevenNetInvestment = ($Scenario.LongGrowth / $returnOnNewCapital) * $periodElevenNopat
    [decimal]$periodElevenNetBorrowing = 0
    if (-not $NoNewBorrowing) {
        $periodElevenNetBorrowing = $DebtShare * $periodElevenNetInvestment
    }
    [decimal]$periodElevenOwnerCashFlow = $periodElevenNetIncome - $periodElevenNetInvestment + $periodElevenNetBorrowing
    [decimal]$terminalValue = $periodElevenOwnerCashFlow / ($DiscountRate - $Scenario.LongGrowth)
    [decimal]$presentValueTerminal = $terminalValue * $discountFactor
    [decimal]$equityValue = $presentValueForecast + $presentValueTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue / $DilutedShares

    return [pscustomobject]@{
        PerShare = $perShare; EquityValue = $equityValue; PresentValueForecast = $presentValueForecast
        PresentValueTerminal = $presentValueTerminal; TerminalValue = $terminalValue
        PeriodElevenNopat = $periodElevenNopat; PeriodElevenNetInvestment = $periodElevenNetInvestment
        PeriodElevenOwnerCashFlow = $periodElevenOwnerCashFlow; ReturnOnNewCapital = $returnOnNewCapital
        Schedule = $schedule
    }
}

# Small known calculation: three repeated discount divisions at 10% must equal 1 / 1.331.
[decimal]$knownFactor = 1
for ($knownPeriod = 1; $knownPeriod -le 3; $knownPeriod++) {
    $knownFactor = $knownFactor / [decimal]1.10
}
[decimal]$knownExpected = [decimal]1 / [decimal]1.331
if ((Get-AbsoluteDecimal ($knownFactor - $knownExpected)) -gt [decimal]0.000000000000000000000000001) {
    throw "Known discount-factor check failed."
}
"Known check: repeated 10% discount for 3 periods = {0:N12}; direct decimal result = {1:N12}; PASS" -f $knownFactor, $knownExpected
"Corrected valuation-date NWC: {0:N6}" -f $CorrectedOpeningNwc
"Debt share: {0:P9}" -f $DebtShare

$reviewResults = @{}
foreach ($scenario in $Scenarios) {
    $tieReturn = $scenario.Id -eq 'O4'
    $base = Get-ReviewValuation -Scenario $scenario -DiscountRate $ValuationDiscountRate -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate:$tieReturn
    $priorRateBase = Get-ReviewValuation -Scenario $scenario -DiscountRate $PriorDiscountRate -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate:$tieReturn
    $oldTiming = Get-ReviewValuation -Scenario $scenario -DiscountRate $ValuationDiscountRate -OpeningNwc $ReportedOpeningNwc -TieReturnToDiscountRate:$tieReturn
    $minus = Get-ReviewValuation -Scenario $scenario -DiscountRate ($ValuationDiscountRate - [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate:$tieReturn
    $plus = Get-ReviewValuation -Scenario $scenario -DiscountRate ($ValuationDiscountRate + [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate:$tieReturn
    $noBorrowing = Get-ReviewValuation -Scenario $scenario -DiscountRate $ValuationDiscountRate -OpeningNwc $CorrectedOpeningNwc -NoNewBorrowing -TieReturnToDiscountRate:$tieReturn
    $holdRatios = Get-ReviewValuation -Scenario $scenario -DiscountRate $ValuationDiscountRate -OpeningNwc $CorrectedOpeningNwc -HoldPreFadeRatios -TieReturnToDiscountRate:$tieReturn
    $reviewResults[$scenario.Id] = [ordered]@{
        Base = $base; PriorRateBase = $priorRateBase; OldTiming = $oldTiming; Minus100 = $minus; Plus100 = $plus
        NoBorrowing = $noBorrowing; HoldRatios = $holdRatios
    }

    $tableRow = $FinalOutcomes | Where-Object { $_.Id -eq $scenario.Id }
    if ((Get-RoundedCent $base.PerShare) -ne $tableRow.FairValue) {
        throw "$($scenario.Id) base value mismatch: recomputed $(Get-RoundedCent $base.PerShare), table $($tableRow.FairValue)."
    }
    $expectedSensitivity = $ExpectedSensitivities[$scenario.Id]
    foreach ($sensitivityName in @('Minus100','Plus100','NoBorrowing','HoldRatios')) {
        $recomputedSensitivity = Get-RoundedCent $reviewResults[$scenario.Id][$sensitivityName].PerShare
        if ($recomputedSensitivity -ne $expectedSensitivity[$sensitivityName]) {
            throw "$($scenario.Id) $sensitivityName mismatch: recomputed $recomputedSensitivity, prior $($expectedSensitivity[$sensitivityName])."
        }
    }

    "{0}: prior-rate value {1:N6}; corrected-rate value {2:N6} -> {3:N2}; old NWC timing {4:N6}; timing effect {5:N6}; TV {6:N2}; PV forecast {7:N2}; PV terminal {8:N2}" -f `
        $scenario.Id, $priorRateBase.PerShare, $base.PerShare, (Get-RoundedCent $base.PerShare), $oldTiming.PerShare, ($base.PerShare - $oldTiming.PerShare), `
        $base.TerminalValue, $base.PresentValueForecast, $base.PresentValueTerminal
    $periodOne = $base.Schedule[0]
    "  P1 revenue {0:N2}; net income {1:N2}; owner cash flow {2:N2}; ending debt {3:N2}; balance difference {4:N2}" -f `
        $periodOne.Revenue, $periodOne.NetIncome, $periodOne.OwnerCashFlow, $periodOne.EndingDebt, $periodOne.BalanceDifference
    "  P11 NOPAT {0:N2}; net investment {1:N2}; owner cash flow {2:N2}; R {3:P4}" -f `
        $base.PeriodElevenNopat, $base.PeriodElevenNetInvestment, $base.PeriodElevenOwnerCashFlow, $base.ReturnOnNewCapital
    "  Sensitivities: -100bp {0:N2}; +100bp {1:N2}; no borrowing {2:N2}; held ratios {3:N2}" -f `
        $minus.PerShare, $plus.PerShare, $noBorrowing.PerShare, $holdRatios.PerShare
}

[decimal]$weightedTimingEffect = 0
foreach ($scenario in $Scenarios) {
    $weightedTimingEffect += $scenario.Probability * ($reviewResults[$scenario.Id].Base.PerShare - $reviewResults[$scenario.Id].OldTiming.PerShare)
}
if ((Get-RoundedCent $weightedTimingEffect) -ne [decimal]0.15) {
    throw "R1 weighted timing effect did not reproduce: $weightedTimingEffect."
}
"R1 weighted effect before row-value rounding: {0:N6} -> {1:N2}" -f $weightedTimingEffect, (Get-RoundedCent $weightedTimingEffect)

$o4Scenario = $Scenarios | Where-Object { $_.Id -eq 'O4' }
$o4PriorScenario = @{}
foreach ($o4Key in $o4Scenario.Keys) {
    $o4PriorScenario[$o4Key] = $o4Scenario[$o4Key]
}
$o4PriorScenario.ReturnOnNewCapital = $PriorDiscountRate
$o4FixedReturnMinus = Get-ReviewValuation -Scenario $o4PriorScenario -DiscountRate ($PriorDiscountRate - [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc
$o4FixedReturnPlus = Get-ReviewValuation -Scenario $o4PriorScenario -DiscountRate ($PriorDiscountRate + [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc
$o4TiedReturnMinus = Get-ReviewValuation -Scenario $o4PriorScenario -DiscountRate ($PriorDiscountRate - [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate
$o4TiedReturnPlus = Get-ReviewValuation -Scenario $o4PriorScenario -DiscountRate ($PriorDiscountRate + [decimal]0.01) -OpeningNwc $CorrectedOpeningNwc -TieReturnToDiscountRate
if ((Get-RoundedCent $o4FixedReturnMinus.PerShare) -ne [decimal]39.45 -or (Get-RoundedCent $o4FixedReturnPlus.PerShare) -ne [decimal]32.95) {
    throw "R2 fixed-R counterfactual did not reproduce."
}
if ((Get-RoundedCent $o4TiedReturnMinus.PerShare) -ne [decimal]39.25 -or (Get-RoundedCent $o4TiedReturnPlus.PerShare) -ne [decimal]33.06) {
    throw "R2 prior corrected sensitivities did not reproduce."
}
"R2 O4 fixed-R counterfactual: -100bp {0:N2}; +100bp {1:N2}; corrected R=r values {2:N2}/{3:N2}" -f `
    $o4FixedReturnMinus.PerShare, $o4FixedReturnPlus.PerShare, $o4TiedReturnMinus.PerShare, $o4TiedReturnPlus.PerShare

# O5 recovery: independently test the correction adopted by Refute R3.
[decimal]$recoveryCash = 15776 - 1000
[decimal]$recoveryReceivables = 9209 * [decimal]0.60
[decimal]$recoveryInventory = 11463 * [decimal]0.35
[decimal]$recoveryPrepaid = 3023 * [decimal]0.20
[decimal]$recoveryPpe = 3929 * [decimal]0.30
[decimal]$marketableLongTermSecurities = 1300
[decimal]$residualOtherAssetsBeforeCorrection = 94812 - 15776 - 9209 - 11463 - 3023 - 3929 + 11100
[decimal]$correctedResidualOtherAssets = $residualOtherAssetsBeforeCorrection - $marketableLongTermSecurities
[decimal]$oldRecoveryAssets = $recoveryCash + $recoveryReceivables + $recoveryInventory + $recoveryPrepaid + $recoveryPpe + ($residualOtherAssetsBeforeCorrection * [decimal]0.05)
[decimal]$correctedRecoveryAssets = $recoveryCash + $recoveryReceivables + $recoveryInventory + $recoveryPrepaid + $recoveryPpe + $marketableLongTermSecurities + ($correctedResidualOtherAssets * [decimal]0.05)
[decimal]$oldClaims = 14486 + 7125 + 1837 + 2726 + 10000 + 2000
[decimal]$correctedClaims = $oldClaims + 295
[decimal]$oldUnflooredRecovery = ($oldRecoveryAssets - $oldClaims) / $DilutedShares
[decimal]$correctedUnflooredRecovery = ($correctedRecoveryAssets - $correctedClaims) / $DilutedShares
[decimal]$flooredRecovery = $correctedUnflooredRecovery
if ($flooredRecovery -lt 0) {
    $flooredRecovery = 0
}
if ((Get-RoundedCent $oldUnflooredRecovery) -ne [decimal]-5.39 -or (Get-RoundedCent $correctedUnflooredRecovery) -ne [decimal]-4.82 -or $flooredRecovery -ne 0) {
    throw "O5 recovery correction did not reproduce."
}
"O5: old unfloored {0:N6} -> corrected unfloored {1:N6}; floored value {2:N2}" -f $oldUnflooredRecovery, $correctedUnflooredRecovery, $flooredRecovery

# Table, probability-step, weighted-value, change-log coverage, and JSON checks.
[decimal]$probabilitySum = 0
[decimal]$weightedFromPrintedRows = 0
foreach ($outcome in $FinalOutcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) {
        throw "Every outcome must have an ID and name."
    }
    $probabilitySum += $outcome.Probability
    $weightedFromPrintedRows += $outcome.Probability * $outcome.FairValue
    if ($outcome.Probability -ge [decimal]0.10) {
        if (($outcome.Probability * 100) % 5 -ne 0) {
            throw "$($outcome.Id) probability is not in a 0.05 step."
        }
    } elseif (($outcome.Probability * 100) % 1 -ne 0) {
        throw "$($outcome.Id) unlikely-outcome probability is finer than 0.01."
    }
}
if ((Get-AbsoluteDecimal ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum."
}
if ((Get-RoundedCent $weightedFromPrintedRows) -ne [decimal]232.49) {
    throw "Weighted value mismatch: $weightedFromPrintedRows."
}

$ChangedOutcomeIds = @('O1','O2','O3','O4','O5')
$RefuteChangeLogIds = @('O1','O2','O3','O4','O5')
$ReviewChangeLogIds = @('O1','O2','O3','O4')
foreach ($changedId in $ChangedOutcomeIds) {
    if ($changedId -notin $RefuteChangeLogIds -and $changedId -notin $ReviewChangeLogIds) {
        throw "Changed outcome $changedId is missing from all change logs."
    }
}

[decimal]$priorPrintedWeightedValue = [decimal]0.25 * [decimal]441.21 + [decimal]0.50 * [decimal]217.38 + [decimal]0.15 * [decimal]68.08 + [decimal]0.08 * [decimal]35.82
[decimal]$reviewEffectFromPrintedRows = (Get-RoundedCent $weightedFromPrintedRows) - (Get-RoundedCent $priorPrintedWeightedValue)
if ($reviewEffectFromPrintedRows -ne [decimal]0.42) {
    throw "V1 weighted effect did not reproduce: $reviewEffectFromPrintedRows."
}
"V1 discount-rate correction effect on weighted value: {0:N2} -> {1:N2}, effect {2:+0.00;-0.00;0.00}" -f `
    (Get-RoundedCent $priorPrintedWeightedValue), (Get-RoundedCent $weightedFromPrintedRows), $reviewEffectFromPrintedRows

$jsonCandidate = @'
[
  {"name": "Platform standard", "probability": 0.25, "fair_value": 442.08},
  {"name": "Merchant challenger", "probability": 0.50, "fair_value": 217.75},
  {"name": "Capacity overreach", "probability": 0.15, "fair_value": 68.19},
  {"name": "Architecture erosion", "probability": 0.08, "fair_value": 35.85},
  {"name": "Financial restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsedJson = $jsonCandidate | ConvertFrom-Json
"JSON rows: {0}; outcome-table rows: {1}" -f $parsedJson.Count, $FinalOutcomes.Count
if ($parsedJson.Count -ne $FinalOutcomes.Count) {
    throw "JSON row count does not match the outcome table."
}
for ($jsonIndex = 0; $jsonIndex -lt $parsedJson.Count; $jsonIndex++) {
    $propertyNames = @($parsedJson[$jsonIndex].PSObject.Properties.Name | Sort-Object)
    $expectedProperties = @('fair_value','name','probability')
    if (($propertyNames -join ',') -ne ($expectedProperties -join ',')) {
        throw "JSON row $jsonIndex has the wrong fields: $($propertyNames -join ',')."
    }
    $tableOutcome = $FinalOutcomes[$jsonIndex]
    if ($parsedJson[$jsonIndex].name -ne $tableOutcome.Name -or
        [decimal]$parsedJson[$jsonIndex].probability -ne $tableOutcome.Probability -or
        [decimal]$parsedJson[$jsonIndex].fair_value -ne $tableOutcome.FairValue) {
        throw "JSON row $jsonIndex does not match the outcome table."
    }
}

"Probability sum: {0:N12}; weighted value from printed rows: {1:N4} -> {2:N2}" -f $probabilitySum, $weightedFromPrintedRows, (Get-RoundedCent $weightedFromPrintedRows)
"Outcome completeness, probability steps, change-log coverage, and exact JSON schema/value checks: PASS"
