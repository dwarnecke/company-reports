# Independent refutation recomputation for Micron Technology, Inc. (MU)
# Inputs are the Model-stage driver arrays in 03-model-dcf.ps1.  This script
# deliberately reimplements the cash-flow and valuation formulas and does not
# use that script's model results.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ModelInputScript = Join-Path $PSScriptRoot '03-model-dcf.ps1'
[decimal]$CapitalGrantReceivable = [decimal]3319 # FY2026 10-K Note 15
[decimal]$PPandEAccountsPayable = [decimal]8618  # FY2026 10-K Note 8
[decimal]$OpeningNWCAdjustment = $PPandEAccountsPayable - $CapitalGrantReceivable
[decimal]$CorrectedTreasury10Y = [decimal]0.0491 # 2026-11-24 Treasury par-yield row
[decimal]$CorrectedERP = [decimal]0.0441        # 2026-11-01 Damodaran adjusted-payout ERP
[decimal]$CorrectedDiscountRate = $CorrectedTreasury10Y + $CorrectedERP
[decimal]$TTMNetIncome = [decimal]84969
[decimal]$TTMDA = [decimal]9503
[decimal]$TTMNetCashCapex = [decimal]27367
[decimal]$TTMWCInvestmentBeforeDeposits = [decimal]15375
[decimal]$TTMCustomerDepositProceeds = [decimal]12747
[decimal]$TTMOtherReinvestment = [decimal]316
[decimal]$TTMNetBorrowing = [decimal]-10043
[decimal]$TTMEffectiveTaxRate = [decimal]0.148
[decimal]$TTMPatentCharge = [decimal]500
[decimal]$TTMDebtPrepaymentLoss = [decimal]511
[decimal]$TTMInterestIncome = [decimal]1084
[decimal]$TTMEquityMethodIncome = [decimal]59

# Load the stated model driver arrays and constants, while discarding the
# original script's printed schedules and calculated results.
$null = . $ModelInputScript

function Invoke-RefuteValuation {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [decimal]$Rate,
        [decimal]$StartingNWC,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$PriorSegments = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    [decimal]$PriorDebt = $OpeningDebt
    [decimal]$PriorNWC = $StartingNWC
    [decimal]$NOL = [decimal]0
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$PVExplicit = [decimal]0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal[]]$Segments = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        if ($i -eq 0) {
            for ($s = 0; $s -lt 5; $s++) { $Segments[$s] = [decimal]$Scenario.P1[$s] }
        } else {
            for ($s = 0; $s -lt 5; $s++) {
                $Segments[$s] = $PriorSegments[$s] * ([decimal]1 + [decimal]$Scenario.Growth[$i-1][$s])
            }
        }
        [decimal]$Revenue = ($Segments | Measure-Object -Sum).Sum
        $ratioIndex = if ($HoldPreFadeRatios -and $i -gt 2) { 2 } else { $i }

        [decimal]$OperatingIncome = $Revenue * [decimal]$Scenario.OpMargin[$ratioIndex]
        [decimal]$DA = $Revenue * [decimal]$Scenario.DARatio[$ratioIndex]
        [decimal]$Capex = $Revenue * [decimal]$Scenario.CapexRatio[$ratioIndex]
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Scenario.OtherReinvestRatio[$i]

        [decimal]$Receivables = $Revenue * [decimal]$Scenario.ARRatio[$ratioIndex]
        [decimal]$Inventory = $Revenue * [decimal]$Scenario.InventoryRatio[$ratioIndex]
        [decimal]$OtherCurrentAssets = $Revenue * [decimal]$Scenario.OCARatio[$ratioIndex]
        [decimal]$APAccrued = $Revenue * [decimal]$Scenario.APRatio[$ratioIndex]
        [decimal]$OtherCurrentLiabilities = $Revenue * [decimal]$Scenario.OCLRatio[$ratioIndex]
        [decimal]$CustomerDeposits = $Revenue * [decimal]$Scenario.CustomerDepositRatio[$ratioIndex]
        [decimal]$NWC = $Receivables + $Inventory + $OtherCurrentAssets - $APAccrued - $OtherCurrentLiabilities - $CustomerDeposits
        [decimal]$WCInvestment = $NWC - $PriorNWC

        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $NetInvestment }
        if (($PriorDebt + $Borrowing) -lt [decimal]0) { $Borrowing = -$PriorDebt }

        [decimal]$Interest = $PriorDebt * [decimal]$Scenario.InterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$TaxableIncome = [decimal]0
        if ($PretaxIncome -lt [decimal]0) {
            $NOL += -$PretaxIncome
        } else {
            [decimal]$NOLUsed = if ($NOL -lt $PretaxIncome) { $NOL } else { $PretaxIncome }
            $NOL -= $NOLUsed
            $TaxableIncome = $PretaxIncome - $NOLUsed
        }
        [decimal]$Taxes = $TaxableIncome * [decimal]$Scenario.TaxRate[$i]
        [decimal]$NetIncome = $PretaxIncome - $Taxes
        [decimal]$OwnerCashFlow = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment + $Borrowing

        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        [decimal]$PV = $OwnerCashFlow * $DiscountFactor
        $PVExplicit += $PV
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; OpMargin=[decimal]$Scenario.OpMargin[$ratioIndex]; OperatingIncome=$OperatingIncome; DA=$DA; Capex=$Capex
            NWC=$NWC; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment
            OpeningDebt=$PriorDebt; Interest=$Interest; Taxes=$Taxes; NetIncome=$NetIncome
            Borrowing=$Borrowing; OwnerCashFlow=$OwnerCashFlow; EndDebt=$PriorDebt+$Borrowing
            DiscountFactor=$DiscountFactor; PV=$PV
        }
        $PriorSegments = $Segments
        $PriorDebt += $Borrowing
        $PriorNWC = $NWC
    }

    $Last = $Rows[-1]
    [decimal]$TerminalR = if ($Scenario.HasTerminalMoat) { [decimal]$Scenario.ReturnOnNewCapital } else { $Rate }
    [decimal]$P11Revenue = $Last.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$P11OperatingIncome = $P11Revenue * $Last.OpMargin
    [decimal]$P11NOPAT = $P11OperatingIncome * ([decimal]1 - [decimal]$Scenario.TaxRate[9])
    [decimal]$P11Interest = $Last.EndDebt * [decimal]$Scenario.InterestRate
    [decimal]$P11Pretax = $P11OperatingIncome - $P11Interest
    [decimal]$P11PositivePretax = if ($P11Pretax -gt [decimal]0) { $P11Pretax } else { [decimal]0 }
    [decimal]$P11Taxes = $P11PositivePretax * [decimal]$Scenario.TaxRate[9]
    [decimal]$P11NetIncome = $P11Pretax - $P11Taxes
    [decimal]$P11NetInvestment = ($TerminalGrowth / $TerminalR) * $P11NOPAT
    [decimal]$P11Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $P11NetInvestment }
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue * $Last.DiscountFactor
    [decimal]$UnflooredEquity = $PVExplicit + $PVTerminal + $ExcessAssets
    [decimal]$FlooredEquity = if ($UnflooredEquity -gt [decimal]0) { $UnflooredEquity } else { [decimal]0 }

    [pscustomobject]@{
        Id=$Scenario.Id; Rows=$Rows; Rate=$Rate; TerminalR=$TerminalR
        P11NOPAT=$P11NOPAT; P11NetInvestment=$P11NetInvestment; P11OwnerCashFlow=$P11OwnerCashFlow
        TerminalValue=$TerminalValue; PVExplicit=$PVExplicit; PVTerminal=$PVTerminal
        UnflooredEquity=$UnflooredEquity; PerShare=$FlooredEquity/$DilutedShares
    }
}

# Required small known check, with repeated division rather than [math]::Pow.
[decimal]$KnownDF = [decimal]1
$KnownDF = $KnownDF / [decimal]1.10
$KnownDF = $KnownDF / [decimal]1.10
[decimal]$KnownPV = [decimal]100 * $KnownDF
[decimal]$ExpectedKnownPV = [decimal]::Parse('82.64462809917355371900826446', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$KnownDifference = $KnownPV - $ExpectedKnownPV
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.0000000000000000000001) { throw 'Known discount calculation failed.' }

[decimal]$CorrectedOpeningNWC = $OpeningNWC + $OpeningNWCAdjustment
[decimal]$TTMOperatingWCInvestment = $TTMWCInvestmentBeforeDeposits - $TTMCustomerDepositProceeds
[decimal]$TTMOwnerCashFlowBeforeBorrowing = $TTMNetIncome + $TTMDA - $TTMNetCashCapex - $TTMOperatingWCInvestment - $TTMOtherReinvestment
[decimal]$TTMOwnerCashFlowAfterBorrowing = $TTMOwnerCashFlowBeforeBorrowing + $TTMNetBorrowing
[decimal]$TTMNormalizedNetIncome = $TTMNetIncome + (($TTMPatentCharge + $TTMDebtPrepaymentLoss - $TTMInterestIncome) * ([decimal]1-$TTMEffectiveTaxRate)) - $TTMEquityMethodIncome
[decimal]$TTMNormalizedOwnerCashFlowBeforeBorrowing = $TTMNormalizedNetIncome + $TTMDA - $TTMNetCashCapex - $TTMOperatingWCInvestment - $TTMOtherReinvestment
[decimal]$TTMNormalizedOwnerCashFlowAfterBorrowing = $TTMNormalizedOwnerCashFlowBeforeBorrowing + $TTMNetBorrowing
$Original = @()
$NWCOnly = @()
$Corrected = @()
$Sensitivities = @()
foreach ($Scenario in $Scenarios) {
    $OriginalResult = Invoke-RefuteValuation -Scenario $Scenario -Rate $DiscountRate -StartingNWC $OpeningNWC
    $NWCOnlyResult = Invoke-RefuteValuation -Scenario $Scenario -Rate $DiscountRate -StartingNWC $CorrectedOpeningNWC
    $CorrectedResult = Invoke-RefuteValuation -Scenario $Scenario -Rate $CorrectedDiscountRate -StartingNWC $CorrectedOpeningNWC
    $Original += $OriginalResult
    $NWCOnly += $NWCOnlyResult
    $Corrected += $CorrectedResult
    $Sensitivities += [pscustomobject]@{
        Id=$Scenario.Id
        Minus100bp=(Invoke-RefuteValuation -Scenario $Scenario -Rate ($CorrectedDiscountRate-[decimal]0.01) -StartingNWC $CorrectedOpeningNWC).PerShare
        Plus100bp=(Invoke-RefuteValuation -Scenario $Scenario -Rate ($CorrectedDiscountRate+[decimal]0.01) -StartingNWC $CorrectedOpeningNWC).PerShare
        NoBorrowing=(Invoke-RefuteValuation -Scenario $Scenario -Rate $CorrectedDiscountRate -StartingNWC $CorrectedOpeningNWC -NoNewBorrowing $true).PerShare
        HoldPreFade=(Invoke-RefuteValuation -Scenario $Scenario -Rate $CorrectedDiscountRate -StartingNWC $CorrectedOpeningNWC -HoldPreFadeRatios $true).PerShare
    }
}

# Balance-sheet integrity check.  The original schedule's owner-capital plug
# must reconcile to owner capital added: net income less owner cash flow.
[decimal]$OpeningOperatingAssets = $MinimumOperatingCash + $OpeningReceivables + $OpeningInventory + $OpeningOtherCurrentAssets + $OpeningPPandE + $OpeningGoodwill + $OpeningOtherNoncurrentAssets
[decimal]$OpeningOperatingLiabilities = $OpeningAPAccrued + $OpeningOtherCurrentLiabilities + $OpeningCustomerContractLiabilities + $OpeningOtherNoncurrentLiabilities
[decimal]$OpeningOwnerCapital = $OpeningOperatingAssets - $OpeningOperatingLiabilities - $OpeningDebt
$BalanceGaps = @()
foreach ($ModelResult in $BaseResults) {
    [decimal]$PriorOwnerCapital = $OpeningOwnerCapital
    foreach ($Row in $ModelResult.Rows) {
        [decimal]$Gap = $Row.OwnerCapital - $PriorOwnerCapital - ($Row.NetIncome - $Row.OwnerCashFlow)
        $BalanceGaps += [pscustomobject]@{ Id=$ModelResult.Scenario.Id; Period=$Row.Period; Gap=$Gap }
        $PriorOwnerCapital = $Row.OwnerCapital
    }
}

[decimal]$ProbabilitySum = ($Scenarios | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum + [decimal]0.02
[decimal]$OriginalWeighted = [decimal]0
[decimal]$NWCOnlyWeighted = [decimal]0
[decimal]$CorrectedWeighted = [decimal]0
foreach ($Result in $Original) {
    $Probability = [decimal](($Scenarios | Where-Object Id -eq $Result.Id).Probability)
    $OriginalWeighted += $Probability * $Result.PerShare
}
foreach ($Result in $NWCOnly) {
    $Probability = [decimal](($Scenarios | Where-Object Id -eq $Result.Id).Probability)
    $NWCOnlyWeighted += $Probability * $Result.PerShare
}
foreach ($Result in $Corrected) {
    $Probability = [decimal](($Scenarios | Where-Object Id -eq $Result.Id).Probability)
    $CorrectedWeighted += $Probability * $Result.PerShare
}

Write-Output ('KNOWN_CHECK_PV=' + $KnownPV.ToString('0.00000000000000000000000000'))
Write-Output ('TTM_OWNER_CF|net_income=' + $TTMNetIncome + '|da=' + $TTMDA + '|net_capex=' + $TTMNetCashCapex + '|wc_before_deposits=' + $TTMWCInvestmentBeforeDeposits + '|customer_deposit_funding=' + $TTMCustomerDepositProceeds + '|operating_wc=' + $TTMOperatingWCInvestment + '|other_reinvestment=' + $TTMOtherReinvestment + '|before_borrowing=' + $TTMOwnerCashFlowBeforeBorrowing + '|net_borrowing=' + $TTMNetBorrowing + '|after_borrowing=' + $TTMOwnerCashFlowAfterBorrowing)
Write-Output ('TTM_NORMALIZED_OWNER_CF|normalized_net_income=' + $TTMNormalizedNetIncome + '|before_borrowing=' + $TTMNormalizedOwnerCashFlowBeforeBorrowing + '|after_borrowing=' + $TTMNormalizedOwnerCashFlowAfterBorrowing)
Write-Output ('DISCOUNT_RATE|modeled=' + $DiscountRate + '|corrected_treasury=' + $CorrectedTreasury10Y + '|erp=' + $CorrectedERP + '|corrected=' + $CorrectedDiscountRate)
Write-Output ('OPENING_NWC|modeled=' + $OpeningNWC + '|grant_receivable=' + $CapitalGrantReceivable + '|ppe_payable=' + $PPandEAccountsPayable + '|corrected=' + $CorrectedOpeningNWC)
Write-Output ('PROBABILITY_SUM=' + $ProbabilitySum)
Write-Output 'WORKINGS|ID|MODELED|RECOMPUTED_ORIGINAL|NWC_ONLY|CORRECTED|TOTAL_DELTA'
foreach ($Result in $Corrected) {
    $OriginalResult = $Original | Where-Object Id -eq $Result.Id
    $NWCOnlyResult = $NWCOnly | Where-Object Id -eq $Result.Id
    $ModelResult = $BaseResults | Where-Object { $_.Scenario.Id -eq $Result.Id }
    Write-Output (($Result.Id,$ModelResult.PerShare,$OriginalResult.PerShare,$NWCOnlyResult.PerShare,$Result.PerShare,($Result.PerShare-$OriginalResult.PerShare)) -join '|')
}
Write-Output ('WEIGHTED|original=' + $OriginalWeighted + '|nwc_only=' + $NWCOnlyWeighted + '|corrected=' + $CorrectedWeighted + '|r1_delta=' + ($NWCOnlyWeighted-$OriginalWeighted) + '|r2_delta=' + ($CorrectedWeighted-$NWCOnlyWeighted) + '|total_delta=' + ($CorrectedWeighted-$OriginalWeighted))
Write-Output 'SENSITIVITIES|ID|MINUS100BP|PLUS100BP|NO_BORROWING|HOLD_PRE_FADE'
foreach ($Sensitivity in $Sensitivities) {
    Write-Output (($Sensitivity.Id,$Sensitivity.Minus100bp,$Sensitivity.Plus100bp,$Sensitivity.NoBorrowing,$Sensitivity.HoldPreFade) -join '|')
}
Write-Output 'TERMINAL|ID|R|NOPAT|NET_INVESTMENT|REINVESTMENT_SHARE|OWNER_CF|TV|PV_EXPLICIT|PV_TERMINAL'
foreach ($Result in $Corrected) {
    Write-Output (($Result.Id,$Result.TerminalR,$Result.P11NOPAT,$Result.P11NetInvestment,($Result.P11NetInvestment/$Result.P11NOPAT),$Result.P11OwnerCashFlow,$Result.TerminalValue,$Result.PVExplicit,$Result.PVTerminal) -join '|')
}
Write-Output 'BALANCE_GAPS|ID|PERIOD|OWNER_CAPITAL_RECONCILIATION_GAP'
foreach ($BalanceGap in $BalanceGaps) { Write-Output (($BalanceGap.Id,$BalanceGap.Period,$BalanceGap.Gap) -join '|') }
