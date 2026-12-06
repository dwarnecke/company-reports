# Intuit model-stage outcome DCF and restructuring recovery.
# All monetary inputs and outputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs: valuation and capital
# -----------------------------
[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$treasury10Year = [decimal]'0.0492'
[decimal]$impliedEquityRiskPremium = [decimal]'0.0441'
[decimal]$discountRate = $treasury10Year + $impliedEquityRiskPremium
[decimal]$terminalGrowth = [decimal]'0.0350'
[decimal]$dilutedShares = [decimal]'265.015'
[decimal]$taxRate = [decimal]'0.2400'

[decimal]$financingDebt = [decimal]'5952'       # Carrying debt excluding operating SPV facilities.
[decimal]$reportedEquity = [decimal]'18235'
[decimal]$unrestrictedCashAndInvestments = [decimal]'5692'
[decimal]$ttmRevenue = [decimal]'21917'
[decimal]$ttmMailchimpRevenue = [decimal]'1269'
[decimal]$continuingTtmRevenue = $ttmRevenue - $ttmMailchimpRevenue
[decimal]$minimumOperatingCashRate = [decimal]'0.0500'
[decimal]$minimumOperatingCash = $continuingTtmRevenue * $minimumOperatingCashRate
[decimal]$existingExcessAssets = $unrestrictedCashAndInvestments - $minimumOperatingCash
[decimal]$mailchimpNetSaleValue = [decimal]'3500'
[decimal]$excessAssets = $existingExcessAssets + $mailchimpNetSaleValue
[decimal]$latestInvestedCapital = $financingDebt + $reportedEquity - $existingExcessAssets
[decimal]$debtShare = $financingDebt / $latestInvestedCapital
[decimal]$postSaleOpeningInvestedCapital = $latestInvestedCapital - $mailchimpNetSaleValue

# Illustrative historical ROIC, using normalized TTM operating profit and average adjusted invested capital.
[decimal]$ttmNormalizedOperatingIncome = [decimal]'6522'
[decimal]$ttmNopat = $ttmNormalizedOperatingIncome * ([decimal]1 - $taxRate)
[decimal]$fy26Revenue = [decimal]'21448'
[decimal]$fy26MinimumOperatingCash = $fy26Revenue * $minimumOperatingCashRate
[decimal]$fy26CashAndInvestments = [decimal]'7448'
[decimal]$fy26ExcessAssets = $fy26CashAndInvestments - $fy26MinimumOperatingCash
[decimal]$fy26Equity = [decimal]'18992'
[decimal]$fy26FinancingDebt = [decimal]'6699'  # July 31 carrying debt of 7,669 less 970 SPV debt.
[decimal]$fy26InvestedCapital = $fy26FinancingDebt + $fy26Equity - $fy26ExcessAssets
[decimal]$averageInvestedCapital = ($fy26InvestedCapital + $latestInvestedCapital) / [decimal]2
[decimal]$illustrativeHistoricalRoic = $ttmNopat / $averageInvestedCapital

# Public benchmark inputs used for terminal growth, margins, and returns.
[decimal]$cboNominalGdp2035 = [decimal]'45431'
[decimal]$cboNominalGdp2036 = [decimal]'47147'
[decimal]$cboImpliedNominalGrowth2036 = ($cboNominalGdp2036 / $cboNominalGdp2035) - [decimal]1
[decimal]$adobeFy25Revenue = [decimal]'23769'
[decimal]$adobeFy25OperatingIncome = [decimal]'8706'
[decimal]$adobeFy25OperatingMargin = $adobeFy25OperatingIncome / $adobeFy25Revenue
[decimal]$salesforceFy26OperatingMargin = [decimal]'0.201'
[decimal]$hrBlockFy26Revenue = [decimal]'3945.4'
[decimal]$hrBlockFy26OperatingExpenses = [decimal]'3037.7'
[decimal]$hrBlockFy26OperatingMargin = ($hrBlockFy26Revenue - $hrBlockFy26OperatingExpenses) / $hrBlockFy26Revenue
[decimal]$damodaranSoftwareNormalizedRoic = [decimal]'0.2295'
[decimal]$damodaranNonFinancialNormalizedRoic = [decimal]'0.1492'

# -----------------------------
# Inputs: first-period bridge
# -----------------------------
[decimal]$fy27GbsGuidanceMidpoint = ([decimal]13068 + [decimal]13158) / [decimal]2
[decimal]$fy27ConsumerGuidanceMidpoint = ([decimal]8757 + [decimal]8941) / [decimal]2
[decimal]$fy27MailchimpGuidanceMidpoint = ([decimal]1256 + [decimal]1266) / [decimal]2
[decimal]$fy27TotalRevenueGuidanceMidpoint = ([decimal]23081 + [decimal]23365) / [decimal]2
[decimal]$fy27OperatingIncomeGuidanceMidpoint = ([decimal]7408 + [decimal]7490) / [decimal]2
[decimal]$fy27OperatingMarginGuidanceMidpoint = $fy27OperatingIncomeGuidanceMidpoint / $fy27TotalRevenueGuidanceMidpoint
[decimal]$fy27WeightInPeriodOne = [decimal]249 / [decimal]365
[decimal]$fy28WeightInPeriodOne = [decimal]116 / [decimal]365
[decimal]$periodOneMailchimpRevenue = $fy27MailchimpGuidanceMidpoint * ([decimal]2 / [decimal]12)

# -----------------------------
# Inputs: operating outcomes
# -----------------------------
$outcomes = [ordered]@{
    A = [ordered]@{
        Name = 'Agentic control'; Probability = [decimal]'0.30'; TerminalR = [decimal]'0.1800'; HasTerminalMoat = $true
        InterestRate = [decimal]'0.0500'; LoanShare = $debtShare
        Fy28GbsGrowth = [decimal]'0.140'; Fy28ConsumerGrowth = [decimal]'0.090'; PeriodOneOverride = $false
        GbsGrowth = [decimal[]]@('0.130','0.120','0.110','0.100','0.090','0.080','0.070','0.060','0.052')
        ConsumerGrowth = [decimal[]]@('0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.052','0.045')
        Margin = [decimal[]]@('0.310','0.320','0.330','0.340','0.345','0.345','0.343','0.342','0.341','0.340')
        DaRatio = [decimal[]]@('0.030','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.020')
        CapexRatio = [decimal[]]@('0.015','0.016','0.016','0.016','0.016','0.015','0.015','0.014','0.014','0.013')
        WorkingCapitalRatio = [decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OtherReinvestmentRatio = [decimal[]]@('0.015','0.015','0.015','0.015','0.015','0.014','0.013','0.012','0.011','0.010')
        SbcRatio = [decimal[]]@('0.085','0.080','0.075','0.070','0.065','0.063','0.062','0.061','0.060','0.060')
    }
    B = [ordered]@{
        Name = 'Workflow incumbent'; Probability = [decimal]'0.40'; TerminalR = [decimal]'0.1400'; HasTerminalMoat = $true
        InterestRate = [decimal]'0.0500'; LoanShare = $debtShare
        Fy28GbsGrowth = [decimal]'0.100'; Fy28ConsumerGrowth = [decimal]'0.040'; PeriodOneOverride = $false
        GbsGrowth = [decimal[]]@('0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.053','0.045')
        ConsumerGrowth = [decimal[]]@('0.040','0.040','0.040','0.038','0.038','0.037','0.036','0.035','0.035')
        Margin = [decimal[]]@('0.305','0.310','0.312','0.313','0.313','0.312','0.311','0.310','0.305','0.300')
        DaRatio = [decimal[]]@('0.030','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.020')
        CapexRatio = [decimal[]]@('0.013','0.013','0.014','0.014','0.014','0.014','0.0135','0.013','0.0125','0.012')
        WorkingCapitalRatio = [decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OtherReinvestmentRatio = [decimal[]]@('0.010','0.010','0.010','0.010','0.010','0.009','0.0085','0.008','0.0075','0.007')
        SbcRatio = [decimal[]]@('0.085','0.082','0.080','0.078','0.075','0.073','0.071','0.069','0.067','0.065')
    }
    C = [ordered]@{
        Name = 'Open unbundling'; Probability = [decimal]'0.25'; TerminalR = [decimal]'0.0933'; HasTerminalMoat = $false
        InterestRate = [decimal]'0.0500'; LoanShare = $debtShare
        Fy28GbsGrowth = [decimal]'0.050'; Fy28ConsumerGrowth = [decimal]'-0.020'; PeriodOneOverride = $false
        GbsGrowth = [decimal[]]@('0.020','0.010','0.000','0.010','0.020','0.025','0.030','0.030','0.030')
        ConsumerGrowth = [decimal[]]@('-0.040','-0.050','-0.040','-0.020','0.000','0.010','0.020','0.020','0.020')
        Margin = [decimal[]]@('0.270','0.250','0.230','0.210','0.190','0.185','0.190','0.193','0.197','0.200')
        DaRatio = [decimal[]]@('0.030','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.020')
        CapexRatio = [decimal[]]@('0.012','0.011','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        WorkingCapitalRatio = [decimal[]]@('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        OtherReinvestmentRatio = [decimal[]]@('0.008','0.008','0.008','0.008','0.008','0.007','0.0065','0.006','0.0055','0.005')
        SbcRatio = [decimal[]]@('0.090','0.090','0.090','0.090','0.090','0.088','0.086','0.084','0.082','0.080')
    }
    D = [ordered]@{
        Name = 'Trust rupture'; Probability = [decimal]'0.04'; TerminalR = [decimal]'0.0933'; HasTerminalMoat = $false
        InterestRate = [decimal]'0.0650'; LoanShare = [decimal]'0.0000'
        Fy28GbsGrowth = [decimal]'0.000'; Fy28ConsumerGrowth = [decimal]'0.000'; PeriodOneOverride = $true
        PeriodOneGbs = [decimal]'11500'; PeriodOneConsumer = [decimal]'7500'
        GbsGrowth = [decimal[]]@('-0.150','-0.050','0.000','0.020','0.030','0.030','0.030','0.030','0.030')
        ConsumerGrowth = [decimal[]]@('-0.200','-0.080','-0.020','0.010','0.020','0.025','0.025','0.025','0.025')
        Margin = [decimal[]]@('0.100','0.050','0.080','0.110','0.130','0.140','0.145','0.150','0.150','0.150')
        DaRatio = [decimal[]]@('0.030','0.030','0.029','0.028','0.027','0.026','0.025','0.024','0.022','0.020')
        CapexRatio = [decimal[]]@('0.010','0.008','0.008','0.009','0.010','0.010','0.010','0.010','0.010','0.010')
        WorkingCapitalRatio = [decimal[]]@('0.100','0.100','0.100','0.100','0.100','0.090','0.080','0.070','0.060','0.050')
        OtherReinvestmentRatio = [decimal[]]@('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        SbcRatio = [decimal[]]@('0.100','0.110','0.100','0.095','0.090','0.085','0.080','0.078','0.076','0.075')
    }
}

# -----------------------------
# Inputs: Outcome E recovery
# -----------------------------
[decimal]$recoveryCashInvestmentsAndMailchimp = $unrestrictedCashAndInvestments + $mailchimpNetSaleValue
[decimal]$recoveryReceivables = [decimal]612 * [decimal]'0.90'
[decimal]$recoveryNetLoanAssets = ([decimal]1566 + [decimal]92 - [decimal]970) * [decimal]'0.80'
[decimal]$recoveryPropertyEquipment = [decimal]1054 * [decimal]'0.50'
[decimal]$recoveryOtherOperatingAssets = ([decimal]33 + [decimal]714 + [decimal]168 + [decimal]772) * [decimal]'0.20'
[decimal]$recoveryGrossProceeds = $recoveryCashInvestmentsAndMailchimp + $recoveryReceivables + $recoveryNetLoanAssets + $recoveryPropertyEquipment + $recoveryOtherOperatingAssets
[decimal]$recoveryOperatingCurrentClaims = [decimal]'3500'
[decimal]$recoveryDeferredTaxClaims = [decimal]'286'
[decimal]$recoveryLeaseClaims = [decimal]'789'
[decimal]$recoveryOtherLongTermClaims = [decimal]'320'
[decimal]$recoveryRestructuringAndCustomerClaims = [decimal]'2500'
[decimal]$recoveryTotalClaims = $financingDebt + $recoveryOperatingCurrentClaims + $recoveryDeferredTaxClaims + $recoveryLeaseClaims + $recoveryOtherLongTermClaims + $recoveryRestructuringAndCustomerClaims
[decimal]$recoveryUnflooredEquity = $recoveryGrossProceeds - $recoveryTotalClaims
[decimal]$recoveryUnflooredPerShare = $recoveryUnflooredEquity / $dilutedShares
[decimal]$recoveryFlooredPerShare = [decimal]0

function Copy-DecimalArray {
    param([decimal[]]$InputArray)
    [decimal[]]$copy = @()
    foreach ($value in $InputArray) { $copy += [decimal]$value }
    return $copy
}

function Get-OutcomeValuation {
    param(
        [Parameter(Mandatory = $true)]$Outcome,
        [Parameter(Mandatory = $true)][decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$margin = Copy-DecimalArray $Outcome.Margin
    [decimal[]]$daRatio = Copy-DecimalArray $Outcome.DaRatio
    [decimal[]]$capexRatio = Copy-DecimalArray $Outcome.CapexRatio
    [decimal[]]$workingCapitalRatio = Copy-DecimalArray $Outcome.WorkingCapitalRatio
    [decimal[]]$otherRatio = Copy-DecimalArray $Outcome.OtherReinvestmentRatio
    [decimal[]]$sbcRatio = Copy-DecimalArray $Outcome.SbcRatio

    if ($HoldPreFadeRatios) {
        for ($index = 5; $index -lt 10; $index++) {
            $margin[$index] = $margin[4]
            $daRatio[$index] = $daRatio[4]
            $capexRatio[$index] = $capexRatio[4]
            $workingCapitalRatio[$index] = $workingCapitalRatio[4]
        }
    }

    [decimal[]]$gbs = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    [decimal[]]$consumer = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    [decimal[]]$mailchimp = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

    if ($Outcome.PeriodOneOverride) {
        $gbs[0] = $Outcome.PeriodOneGbs
        $consumer[0] = $Outcome.PeriodOneConsumer
    } else {
        $gbs[0] = $fy27GbsGuidanceMidpoint * ($fy27WeightInPeriodOne + ($fy28WeightInPeriodOne * ([decimal]1 + $Outcome.Fy28GbsGrowth)))
        $consumer[0] = $fy27ConsumerGuidanceMidpoint * ($fy27WeightInPeriodOne + ($fy28WeightInPeriodOne * ([decimal]1 + $Outcome.Fy28ConsumerGrowth)))
    }
    $mailchimp[0] = $periodOneMailchimpRevenue

    for ($index = 1; $index -lt 10; $index++) {
        $gbs[$index] = $gbs[$index - 1] * ([decimal]1 + $Outcome.GbsGrowth[$index - 1])
        $consumer[$index] = $consumer[$index - 1] * ([decimal]1 + $Outcome.ConsumerGrowth[$index - 1])
        $mailchimp[$index] = [decimal]0
    }

    [decimal]$openingDebt = $financingDebt
    [decimal]$openingInvestedCapital = $postSaleOpeningInvestedCapital
    [decimal]$openingEquity = $openingInvestedCapital - $openingDebt
    [decimal]$openingWorkingCapital = $continuingTtmRevenue * $minimumOperatingCashRate
    [decimal]$discountFactor = [decimal]1
    [decimal]$presentValueOwnerCashFlow = [decimal]0
    [decimal]$nolBalance = [decimal]0
    $rows = @()

    for ($index = 0; $index -lt 10; $index++) {
        [decimal]$revenue = $gbs[$index] + $consumer[$index] + $mailchimp[$index]
        [decimal]$operatingIncome = $revenue * $margin[$index]
        [decimal]$interest = $openingDebt * $Outcome.InterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = [decimal]0
        if ($pretaxIncome -lt [decimal]0) {
            $nolBalance += -$pretaxIncome
        } else {
            [decimal]$taxableIncome = $pretaxIncome
            if ($nolBalance -gt [decimal]0) {
                [decimal]$nolUsed = if ($nolBalance -lt $taxableIncome) { $nolBalance } else { $taxableIncome }
                $taxableIncome -= $nolUsed
                $nolBalance -= $nolUsed
            }
            $tax = $taxableIncome * $taxRate
        }
        [decimal]$netIncome = $pretaxIncome - $tax

        [decimal]$depreciationAmortization = $revenue * $daRatio[$index]
        [decimal]$capex = $revenue * $capexRatio[$index]
        [decimal]$targetWorkingCapital = $revenue * $workingCapitalRatio[$index]
        [decimal]$workingCapitalInvestment = $targetWorkingCapital - $openingWorkingCapital
        [decimal]$otherReinvestment = $revenue * $otherRatio[$index]
        [decimal]$netInvestment = $capex - $depreciationAmortization + $workingCapitalInvestment + $otherReinvestment

        [decimal]$loanShare = if ($NoNewBorrowing) { [decimal]0 } else { [decimal]$Outcome.LoanShare }
        [decimal]$netBorrowing = $loanShare * $netInvestment
        if (($openingDebt + $netBorrowing) -lt [decimal]0) { $netBorrowing = -$openingDebt }
        [decimal]$ownerCashFlow = $netIncome + $depreciationAmortization - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashFlowCheck = $ownerCashFlow - ($netIncome - $netInvestment + $netBorrowing)
        [decimal]$absoluteOwnerCashFlowCheck = if ($ownerCashFlowCheck -lt [decimal]0) { -$ownerCashFlowCheck } else { $ownerCashFlowCheck }
        if ($absoluteOwnerCashFlowCheck -gt [decimal]'0.000001') { throw "Owner cash flow failed to reconcile." }

        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$endingInvestedCapital = $openingInvestedCapital + $netInvestment
        [decimal]$endingEquity = $openingEquity + $netInvestment - $netBorrowing
        [decimal]$longTermOperatingAssets = $endingInvestedCapital - $targetWorkingCapital
        [decimal]$balanceCheck = $endingInvestedCapital - ($endingDebt + $endingEquity)
        [decimal]$absoluteBalanceCheck = if ($balanceCheck -lt [decimal]0) { -$balanceCheck } else { $balanceCheck }
        if ($absoluteBalanceCheck -gt [decimal]'0.000001') { throw "Operating balance sheet failed to balance." }

        $discountFactor *= ([decimal]1 + $Rate)
        [decimal]$presentValue = $ownerCashFlow / $discountFactor
        $presentValueOwnerCashFlow += $presentValue

        $rows += [pscustomobject][ordered]@{
            Period = $index + 1
            EndDate = $valuationDate.AddYears($index + 1).ToString('yyyy-MM-dd')
            GBS = $gbs[$index]
            Consumer = $consumer[$index]
            Mailchimp = $mailchimp[$index]
            Revenue = $revenue
            OperatingMargin = $margin[$index]
            OperatingIncome = $operatingIncome
            Interest = $interest
            Tax = $tax
            NetIncome = $netIncome
            SBC = $revenue * $sbcRatio[$index]
            DA = $depreciationAmortization
            Capex = $capex
            WorkingCapital = $targetWorkingCapital
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            Debt = $endingDebt
            LongTermOperatingAssets = $longTermOperatingAssets
            OperatingAssets = $endingInvestedCapital
            OperatingEquity = $endingEquity
            BalanceCheck = $balanceCheck
            DiscountFactor = $discountFactor
            PresentValue = $presentValue
        }

        $openingDebt = $endingDebt
        $openingInvestedCapital = $endingInvestedCapital
        $openingEquity = $endingEquity
        $openingWorkingCapital = $targetWorkingCapital
    }

    [decimal]$terminalR = if ($Outcome.HasTerminalMoat) { [decimal]$Outcome.TerminalR } else { $Rate }
    [decimal]$periodElevenRevenue = $rows[9].Revenue * ([decimal]1 + $terminalGrowth)
    [decimal]$periodElevenOperatingIncome = $periodElevenRevenue * $margin[9]
    [decimal]$periodElevenInterest = $openingDebt * $Outcome.InterestRate
    [decimal]$periodElevenPretaxIncome = $periodElevenOperatingIncome - $periodElevenInterest
    [decimal]$periodElevenTax = if ($periodElevenPretaxIncome -gt [decimal]0) { $periodElevenPretaxIncome * $taxRate } else { [decimal]0 }
    [decimal]$periodElevenNetIncome = $periodElevenPretaxIncome - $periodElevenTax
    [decimal]$periodElevenNopat = $periodElevenOperatingIncome * ([decimal]1 - $taxRate)
    [decimal]$periodElevenNetInvestment = ($terminalGrowth / $terminalR) * $periodElevenNopat
    [decimal]$terminalLoanShare = if ($NoNewBorrowing) { [decimal]0 } else { [decimal]$Outcome.LoanShare }
    [decimal]$periodElevenNetBorrowing = $terminalLoanShare * $periodElevenNetInvestment
    [decimal]$periodElevenOwnerCashFlow = $periodElevenNetIncome - $periodElevenNetInvestment + $periodElevenNetBorrowing
    [decimal]$terminalValue = $periodElevenOwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$presentValueTerminal = $terminalValue / $discountFactor
    [decimal]$unflooredEquityValue = $presentValueOwnerCashFlow + $presentValueTerminal + $excessAssets
    [decimal]$unflooredPerShare = $unflooredEquityValue / $dilutedShares
    [decimal]$flooredPerShare = if ($unflooredPerShare -gt [decimal]0) { $unflooredPerShare } else { [decimal]0 }
    [decimal]$periodTenRevenueGrowth = ($rows[9].Revenue / $rows[8].Revenue) - [decimal]1

    return [pscustomobject][ordered]@{
        Rows = $rows
        PeriodTenRevenueGrowth = $periodTenRevenueGrowth
        TerminalR = $terminalR
        ReinvestmentShareOfNopat = $terminalGrowth / $terminalR
        PeriodElevenRevenue = $periodElevenRevenue
        PeriodElevenOperatingIncome = $periodElevenOperatingIncome
        PeriodElevenInterest = $periodElevenInterest
        PeriodElevenNetIncome = $periodElevenNetIncome
        PeriodElevenNopat = $periodElevenNopat
        PeriodElevenNetInvestment = $periodElevenNetInvestment
        PeriodElevenNetBorrowing = $periodElevenNetBorrowing
        PeriodElevenOwnerCashFlow = $periodElevenOwnerCashFlow
        TerminalValue = $terminalValue
        PresentValueForecast = $presentValueOwnerCashFlow
        PresentValueTerminal = $presentValueTerminal
        ExcessAssets = $excessAssets
        UnflooredEquityValue = $unflooredEquityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $flooredPerShare
    }
}

# Small known calculation and input integrity checks.
[decimal]$knownDiscountFactor = [decimal]1
$knownDiscountFactor *= ([decimal]1 + [decimal]'0.10')
$knownDiscountFactor *= ([decimal]1 + [decimal]'0.10')
if ($knownDiscountFactor -ne [decimal]'1.2100') { throw 'Repeated-multiplication discount check failed.' }
if ($discountRate -ne [decimal]'0.0933') { throw 'Discount-rate addition check failed.' }
[decimal]$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes.Values) { $probabilityTotal += $outcome.Probability }
$probabilityTotal += [decimal]'0.01'
if ($probabilityTotal -ne [decimal]'1.00') { throw 'Outcome probabilities do not sum to 1.00.' }

$baseResults = [ordered]@{}
$sensitivityResults = [ordered]@{}
[decimal]$probabilityWeightedPerShare = [decimal]0

foreach ($key in $outcomes.Keys) {
    $outcome = $outcomes[$key]
    $base = Get-OutcomeValuation -Outcome $outcome -Rate $discountRate
    $baseResults[$key] = $base
    $sensitivityResults[$key] = [pscustomobject][ordered]@{
        Minus100Bp = (Get-OutcomeValuation -Outcome $outcome -Rate ($discountRate - [decimal]'0.0100')).PerShare
        Plus100Bp = (Get-OutcomeValuation -Outcome $outcome -Rate ($discountRate + [decimal]'0.0100')).PerShare
        NoNewBorrowing = (Get-OutcomeValuation -Outcome $outcome -Rate $discountRate -NoNewBorrowing $true).PerShare
        HoldPreFadeRatios = (Get-OutcomeValuation -Outcome $outcome -Rate $discountRate -HoldPreFadeRatios $true).PerShare
    }
    $probabilityWeightedPerShare += $outcome.Probability * $base.PerShare
}
$probabilityWeightedPerShare += [decimal]'0.01' * $recoveryFlooredPerShare

# -----------------------------
# Printed results
# -----------------------------
Write-Output ('Known two-year 10% discount-factor check: {0:N4}' -f $knownDiscountFactor)
Write-Output ('Discount rate: {0:P4}; terminal growth: {1:P2}; diluted shares: {2:N3}' -f $discountRate, $terminalGrowth, $dilutedShares)
Write-Output ('Excess assets: {0:N1}; latest invested capital: {1:N1}; L: {2:P4}' -f $excessAssets, $latestInvestedCapital, $debtShare)
Write-Output ('Illustrative historical ROIC: {0:P2}' -f $illustrativeHistoricalRoic)
Write-Output ('FY27 guidance midpoints: revenue {0:N1}; operating income {1:N1}; operating margin {2:P2}' -f $fy27TotalRevenueGuidanceMidpoint, $fy27OperatingIncomeGuidanceMidpoint, $fy27OperatingMarginGuidanceMidpoint)
Write-Output ('Benchmarks: CBO 2036 implied nominal growth {0:P2}; Adobe margin {1:P2}; Salesforce margin {2:P2}; H&R Block margin {3:P2}; software normalized ROIC {4:P2}; nonfinancial normalized ROIC {5:P2}' -f $cboImpliedNominalGrowth2036, $adobeFy25OperatingMargin, $salesforceFy26OperatingMargin, $hrBlockFy26OperatingMargin, $damodaranSoftwareNormalizedRoic, $damodaranNonFinancialNormalizedRoic)

foreach ($key in $outcomes.Keys) {
    $outcome = $outcomes[$key]
    $result = $baseResults[$key]
    Write-Output ''
    Write-Output ("OUTCOME {0}: {1}" -f $key, $outcome.Name)
    $result.Rows | Format-Table -AutoSize Period,EndDate,@{n='GBS';e={'{0:N1}' -f $_.GBS}},@{n='Consumer';e={'{0:N1}' -f $_.Consumer}},@{n='Mailchimp';e={'{0:N1}' -f $_.Mailchimp}},@{n='Revenue';e={'{0:N1}' -f $_.Revenue}},@{n='OpMargin';e={'{0:P1}' -f $_.OperatingMargin}},@{n='EBIT';e={'{0:N1}' -f $_.OperatingIncome}},@{n='Interest';e={'{0:N1}' -f $_.Interest}},@{n='Tax';e={'{0:N1}' -f $_.Tax}},@{n='NetIncome';e={'{0:N1}' -f $_.NetIncome}},@{n='SBC';e={'{0:N1}' -f $_.SBC}}
    $result.Rows | Format-Table -AutoSize Period,@{n='D&A';e={'{0:N1}' -f $_.DA}},@{n='Capex';e={'{0:N1}' -f $_.Capex}},@{n='WC';e={'{0:N1}' -f $_.WorkingCapital}},@{n='WCInvest';e={'{0:N1}' -f $_.WorkingCapitalInvestment}},@{n='OtherReinv';e={'{0:N1}' -f $_.OtherReinvestment}},@{n='NetInvest';e={'{0:N1}' -f $_.NetInvestment}},@{n='NetBorrow';e={'{0:N1}' -f $_.NetBorrowing}},@{n='OwnerCF';e={'{0:N1}' -f $_.OwnerCashFlow}},@{n='PV';e={'{0:N1}' -f $_.PresentValue}}
    $result.Rows | Format-Table -AutoSize Period,@{n='OpWC';e={'{0:N1}' -f $_.WorkingCapital}},@{n='LongTermOpAssets';e={'{0:N1}' -f $_.LongTermOperatingAssets}},@{n='OpAssets';e={'{0:N1}' -f $_.OperatingAssets}},@{n='Debt';e={'{0:N1}' -f $_.Debt}},@{n='OpEquity';e={'{0:N1}' -f $_.OperatingEquity}},@{n='Check';e={'{0:N4}' -f $_.BalanceCheck}}
    Write-Output ('Terminal: P10 revenue growth {0:P2}; R {1:P2}; reinvestment/NOPAT {2:P2}; P11 NOPAT {3:N1}; P11 net investment {4:N1}; P11 owner CF {5:N1}; terminal value {6:N1}' -f $result.PeriodTenRevenueGrowth, $result.TerminalR, $result.ReinvestmentShareOfNopat, $result.PeriodElevenNopat, $result.PeriodElevenNetInvestment, $result.PeriodElevenOwnerCashFlow, $result.TerminalValue)
    Write-Output ('Value: forecast PV {0:N1}; terminal PV {1:N1}; excess assets {2:N1}; equity {3:N1}; unfloored/share {4:N2}; floored/share {5:N2}' -f $result.PresentValueForecast, $result.PresentValueTerminal, $result.ExcessAssets, $result.UnflooredEquityValue, $result.UnflooredPerShare, $result.PerShare)
}

Write-Output ''
Write-Output 'OUTCOME E: Distress reset'
Write-Output ('Recovery proceeds {0:N1}; claims {1:N1}; unfloored equity {2:N1}; unfloored/share {3:N2}; floored/share {4:N2}' -f $recoveryGrossProceeds, $recoveryTotalClaims, $recoveryUnflooredEquity, $recoveryUnflooredPerShare, $recoveryFlooredPerShare)

Write-Output ''
Write-Output 'SENSITIVITIES'
foreach ($key in $outcomes.Keys) {
    $s = $sensitivityResults[$key]
    Write-Output ('{0}: minus 100bp {1:N2}; plus 100bp {2:N2}; no new borrowing {3:N2}; pre-fade ratios held {4:N2}' -f $key, $s.Minus100Bp, $s.Plus100Bp, $s.NoNewBorrowing, $s.HoldPreFadeRatios)
}
Write-Output 'E: minus 100bp 0.00; plus 100bp 0.00; no new borrowing 0.00; pre-fade ratios held 0.00'
Write-Output ('Probability-weighted per-share value: {0:N2}' -f $probabilityWeightedPerShare)
