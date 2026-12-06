# Klarna model-stage outcome valuation.
# USD millions except per-share values and rates. All monetary arithmetic is [decimal].
# Market inputs retrieved November 24, 2026.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic sanity check required by the run policy.
[decimal]$knownPrincipal = 100
[decimal]$knownRate = 0.10
[decimal]$knownDiscount = $knownPrincipal / (1 + $knownRate)
if ([decimal]::Round($knownDiscount, 6) -ne [decimal]90.909091) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output 'Known decimal check: 100 / 1.10 = 90.909091 (PASS)'

# Discount rate inputs: newest data available on the valuation date.
[decimal]$treasury10Year = 0.0492       # U.S. Treasury, nominal 10-year par yield, 2026-11-23.
[decimal]$equityRiskPremium = 0.0441    # Damodaran, TTM adjusted-payout implied ERP, 2026-11-01.
[decimal]$baseDiscountRate = $treasury10Year + $equityRiskPremium

# Valuation-date capital and share inputs from Klarna Q3 2026 interim statements / research stage.
[decimal]$dilutedShares = 386.040853
[decimal]$excessAssets = 0
[decimal]$openingCommonEquity = 2363
[decimal]$openingFinancingClaims = 457 + 177 + 100 + 231 # unsecured bonds, sub debt, CP, AT1/NCI.
[decimal]$openingInvestedCapital = 3328                 # Operating assets 18,939 less op liabilities 15,611.
[decimal]$debtShare = $openingFinancingClaims / $openingInvestedCapital
[decimal]$openingOperatingLiabilities = 15611
[decimal]$openingOperatingAssets = 18939
[decimal]$openingNetFixedAssets = 24 + 323              # PPE plus identifiable intangibles.
[decimal]$openingWorkingCapital = 4145 * 0.01           # Normalized; reported cash-flow series is settlement-distorted.
[decimal]$openingOtherCapital = $openingInvestedCapital - $openingNetFixedAssets - $openingWorkingCapital
[decimal]$openingNol = 2100                              # Gross unrecognized losses at 2025-12-31.
[decimal]$normalizedTaxRate = 0.24
[decimal]$minimumCashTaxRate = 0.005                     # Revenue floor for jurisdictional cash taxes.
[decimal]$nolCashTaxRate = 0.15                          # Minimum tax while disclosed losses shelter regular tax.

# Persistence benchmarks derived from peer filings.
[decimal]$affirmQ1Revenue = 1262.216
[decimal]$affirmQ1OperatingIncome = 187.052
[decimal]$affirmQ1OperatingMargin = $affirmQ1OperatingIncome / $affirmQ1Revenue
[decimal]$paypalQ3Revenue = 8584
[decimal]$paypalQ3OperatingIncome = 1402
[decimal]$paypalQ3OperatingMargin = $paypalQ3OperatingIncome / $paypalQ3Revenue
[decimal]$paypalNineMonthOperatingIncome = 4317
[decimal]$paypalNineMonthPreTaxIncome = 4077
[decimal]$paypalNineMonthTax = 787
[decimal]$paypalCapital = 2533 + 10939 + 19483 # Short debt, long debt and book equity.
[decimal]$paypalAnnualizedNopat = ($paypalNineMonthOperatingIncome * 4 / 3) * (1 - ($paypalNineMonthTax / $paypalNineMonthPreTaxIncome))
[decimal]$paypalAnnualizedReturnOnCapital = $paypalAnnualizedNopat / $paypalCapital

# Period 1: 37/92 of Q4 2026 plus 328/365 of FY2027.
[decimal]$remainingQ4Fraction = 37 / 92
[decimal]$nextYearFraction = 328 / 365
[decimal]$q4TransactionService = 712
[decimal]$q4ReceivableGains = 60
[decimal]$q4InterestIncome = 285
[decimal]$fy2026TransactionService = 2061 + $q4TransactionService
[decimal]$fy2026ReceivableGains = 179 + $q4ReceivableGains
[decimal]$fy2026InterestIncome = 823 + $q4InterestIncome

# Recovery inputs for O4.
[decimal]$resolutionAssets = 18939
[decimal]$resolutionLiabilities = 16345
[decimal]$resolutionNonCommonClaim = 231
[decimal]$resolutionAssetRecoveryRate = 0.90
[decimal]$resolutionCostRate = 0.03

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

function Get-DecimalArray([string[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) { $result += D $value }
    return $result
}

function Get-Min([decimal]$a, [decimal]$b) {
    if ($a -lt $b) { return $a }
    return $b
}

function Get-Max([decimal]$a, [decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}

function Get-Abs([decimal]$value) {
    if ($value -lt 0) { return -$value }
    return $value
}

function Get-CashTax {
    param(
        [decimal]$Revenue,
        [decimal]$PreTaxIncome,
        [decimal]$NolBalance
    )
    [decimal]$taxFloor = $Revenue * $minimumCashTaxRate
    [decimal]$tax = $taxFloor
    [decimal]$nolUsed = 0
    if ($PreTaxIncome -gt 0) {
        $nolUsed = Get-Min $PreTaxIncome $NolBalance
        [decimal]$incomeOutsideNol = $PreTaxIncome - $nolUsed
        [decimal]$candidate = ($PreTaxIncome * $nolCashTaxRate) + ($incomeOutsideNol * ($normalizedTaxRate - $nolCashTaxRate))
        $tax = Get-Max $taxFloor $candidate
    }
    return [pscustomobject]@{ Tax = $tax; NolUsed = $nolUsed; ClosingNol = $NolBalance - $nolUsed }
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [string[]]$Year2027Growth,
        [string[]]$TransactionGrowth,
        [string[]]$GainGrowth,
        [string[]]$InterestGrowth,
        [string[]]$ContributionRatio,
        [string[]]$CashOpexRatio,
        [string[]]$DaRatio,
        [string[]]$SbcRatio,
        [string[]]$CapexRatio,
        [string[]]$WorkingCapitalRatio,
        [string[]]$InvestedCapitalRatio,
        [string[]]$OperatingLiabilityRatio,
        [string[]]$ConsumerReceivableRatio,
        [decimal]$FinancingRate,
        [decimal]$TerminalGrowth,
        [decimal]$MoatReturn,
        [bool]$HasTerminalMoat,
        [bool]$FinancingConstrained
    )
    return [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability
        Year2027Growth = Get-DecimalArray $Year2027Growth
        TransactionGrowth = Get-DecimalArray $TransactionGrowth
        GainGrowth = Get-DecimalArray $GainGrowth
        InterestGrowth = Get-DecimalArray $InterestGrowth
        ContributionRatio = Get-DecimalArray $ContributionRatio
        CashOpexRatio = Get-DecimalArray $CashOpexRatio
        DaRatio = Get-DecimalArray $DaRatio
        SbcRatio = Get-DecimalArray $SbcRatio
        CapexRatio = Get-DecimalArray $CapexRatio
        WorkingCapitalRatio = Get-DecimalArray $WorkingCapitalRatio
        InvestedCapitalRatio = Get-DecimalArray $InvestedCapitalRatio
        OperatingLiabilityRatio = Get-DecimalArray $OperatingLiabilityRatio
        ConsumerReceivableRatio = Get-DecimalArray $ConsumerReceivableRatio
        FinancingRate = $FinancingRate; TerminalGrowth = $TerminalGrowth; MoatReturn = $MoatReturn
        HasTerminalMoat = $HasTerminalMoat; FinancingConstrained = $FinancingConstrained
    }
}

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Network compounds' -Probability (D '0.30') `
        -Year2027Growth @('0.14','0.15','0.25') `
        -TransactionGrowth @('0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.052','0.045') `
        -GainGrowth @('0.10','0.08','0.07','0.06','0.05','0.045','0.04','0.038','0.035') `
        -InterestGrowth @('0.20','0.17','0.14','0.12','0.10','0.08','0.07','0.06','0.05') `
        -ContributionRatio @('0.415','0.425','0.435','0.445','0.453','0.460','0.465','0.470','0.473','0.475') `
        -CashOpexRatio @('0.305','0.300','0.295','0.290','0.286','0.282','0.280','0.278','0.275','0.275') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.035','0.034','0.033','0.032','0.031','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.019','0.020') `
        -WorkingCapitalRatio @('0.015','0.0125','0.010','0.009','0.008','0.007','0.006','0.0055','0.005','0.005') `
        -InvestedCapitalRatio @('0.75','0.70','0.67','0.64','0.62','0.60','0.585','0.57','0.56','0.55') `
        -OperatingLiabilityRatio @('3.50','3.35','3.20','3.05','2.90','2.78','2.68','2.60','2.52','2.45') `
        -ConsumerReceivableRatio @('2.20','2.10','2.00','1.90','1.80','1.72','1.65','1.60','1.55','1.50') `
        -FinancingRate (D '0.065') -TerminalGrowth (D '0.035') -MoatReturn (D '0.14') `
        -HasTerminalMoat $true -FinancingConstrained $false),
    (New-Outcome -Id 'O2' -Name 'Competitive utility' -Probability (D '0.45') `
        -Year2027Growth @('0.08','0.00','0.12') `
        -TransactionGrowth @('0.075','0.070','0.065','0.060','0.055','0.050','0.045','0.040','0.035') `
        -GainGrowth @('0.00','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.025','0.03') `
        -InterestGrowth @('0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035') `
        -ContributionRatio @('0.405','0.410','0.415','0.420','0.423','0.426','0.428','0.430','0.430','0.430') `
        -CashOpexRatio @('0.315','0.313','0.310','0.308','0.306','0.304','0.302','0.300','0.300','0.300') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.035','0.034','0.033','0.032','0.031','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.019','0.020') `
        -WorkingCapitalRatio @('0.015','0.015','0.015','0.014','0.013','0.012','0.011','0.010','0.010','0.010') `
        -InvestedCapitalRatio @('0.78','0.77','0.76','0.75','0.74','0.73','0.72','0.71','0.70','0.70') `
        -OperatingLiabilityRatio @('3.60','3.50','3.40','3.30','3.20','3.10','3.05','3.00','2.95','2.90') `
        -ConsumerReceivableRatio @('2.30','2.25','2.20','2.15','2.10','2.05','2.00','1.95','1.85','1.80') `
        -FinancingRate (D '0.075') -TerminalGrowth (D '0.030') -MoatReturn 0 `
        -HasTerminalMoat $false -FinancingConstrained $false),
    (New-Outcome -Id 'O3' -Name 'Credit retrenchment' -Probability (D '0.20') `
        -Year2027Growth @('-0.05','-0.40','-0.15') `
        -TransactionGrowth @('-0.05','0.00','0.02','0.03','0.03','0.03','0.028','0.025','0.022') `
        -GainGrowth @('-0.30','-0.10','-0.05','0.00','0.01','0.02','0.02','0.02','0.02') `
        -InterestGrowth @('-0.15','-0.05','0.00','0.02','0.03','0.03','0.03','0.025','0.025') `
        -ContributionRatio @('0.300','0.315','0.340','0.360','0.375','0.385','0.390','0.395','0.395','0.395') `
        -CashOpexRatio @('0.350','0.340','0.330','0.325','0.320','0.318','0.315','0.315','0.315','0.315') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.040','0.038','0.035','0.033','0.032','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.005','0.005','0.005','0.008','0.010','0.012','0.014','0.016','0.018','0.020') `
        -WorkingCapitalRatio @('0.030','0.030','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020') `
        -InvestedCapitalRatio @('0.70','0.60','0.52','0.48','0.46','0.45','0.45','0.45','0.45','0.45') `
        -OperatingLiabilityRatio @('3.00','2.60','2.30','2.10','1.95','1.85','1.80','1.75','1.70','1.65') `
        -ConsumerReceivableRatio @('1.70','1.45','1.30','1.20','1.15','1.10','1.08','1.05','1.02','1.00') `
        -FinancingRate (D '0.10') -TerminalGrowth (D '0.020') -MoatReturn 0 `
        -HasTerminalMoat $false -FinancingConstrained $true)
)

function Get-Forecast {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$NoNewBorrowing,
        [bool]$HoldPreFadeRatios
    )
    [object[]]$schedule = @()

    [decimal]$fy2027Ts = $fy2026TransactionService * (1 + $Outcome.Year2027Growth[0])
    [decimal]$fy2027Gain = $fy2026ReceivableGains * (1 + $Outcome.Year2027Growth[1])
    [decimal]$fy2027Interest = $fy2026InterestIncome * (1 + $Outcome.Year2027Growth[2])
    [decimal]$transactionService = ($q4TransactionService * $remainingQ4Fraction) + ($fy2027Ts * $nextYearFraction)
    [decimal]$receivableGains = ($q4ReceivableGains * $remainingQ4Fraction) + ($fy2027Gain * $nextYearFraction)
    [decimal]$interestIncome = ($q4InterestIncome * $remainingQ4Fraction) + ($fy2027Interest * $nextYearFraction)

    [decimal]$priorInvestedCapital = $openingInvestedCapital
    [decimal]$priorDebt = $openingFinancingClaims
    [decimal]$priorNfa = $openingNetFixedAssets
    [decimal]$priorWc = $openingWorkingCapital
    [decimal]$priorOtherCapital = $openingOtherCapital
    [decimal]$nol = $openingNol
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0

    for ($period = 1; $period -le 10; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $transactionService *= (1 + $Outcome.TransactionGrowth[$i - 1])
            $receivableGains *= (1 + $Outcome.GainGrowth[$i - 1])
            $interestIncome *= (1 + $Outcome.InterestGrowth[$i - 1])
        }
        [decimal]$revenue = $transactionService + $receivableGains + $interestIncome

        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $period -ge 4) { $ratioIndex = 2 }
        [decimal]$contribution = $revenue * $Outcome.ContributionRatio[$ratioIndex]
        [decimal]$cashOpex = $revenue * $Outcome.CashOpexRatio[$ratioIndex]
        [decimal]$da = $revenue * $Outcome.DaRatio[$ratioIndex]
        [decimal]$sbc = $revenue * $Outcome.SbcRatio[$ratioIndex]
        [decimal]$operatingIncome = $contribution - $cashOpex - $da - $sbc
        [decimal]$financingCharge = $priorDebt * $Outcome.FinancingRate
        [decimal]$preTaxIncome = $operatingIncome - $financingCharge
        $taxResult = Get-CashTax -Revenue $revenue -PreTaxIncome $preTaxIncome -NolBalance $nol
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.ClosingNol
        [decimal]$netIncome = $preTaxIncome - $tax

        [decimal]$capex = $revenue * $Outcome.CapexRatio[$ratioIndex]
        [decimal]$workingCapital = $revenue * $Outcome.WorkingCapitalRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $workingCapital - $priorWc
        [decimal]$netFixedAssets = $priorNfa + $capex - $da
        [decimal]$investedCapital = $revenue * $Outcome.InvestedCapitalRatio[$i]
        [decimal]$otherCapital = $investedCapital - $netFixedAssets - $workingCapital
        [decimal]$otherReinvestment = $otherCapital - $priorOtherCapital
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        if ((Get-Abs ($netInvestment - ($investedCapital - $priorInvestedCapital))) -gt (D '0.000001')) {
            throw "Invested-capital roll-forward failed for $($Outcome.Id) period $period"
        }

        [bool]$denyPositiveBorrowing = $NoNewBorrowing -or $Outcome.FinancingConstrained
        [decimal]$netBorrowing = $debtShare * $netInvestment
        if ($denyPositiveBorrowing -and $netBorrowing -gt 0) { $netBorrowing = 0 }
        if (($priorDebt + $netBorrowing) -lt 0) { $netBorrowing = -$priorDebt }
        [decimal]$financingClaims = $priorDebt + $netBorrowing
        [decimal]$commonEquity = $investedCapital - $financingClaims
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$operatingLiabilities = $revenue * $Outcome.OperatingLiabilityRatio[$i]
        [decimal]$operatingAssets = $operatingLiabilities + $investedCapital
        [decimal]$consumerReceivables = $revenue * $Outcome.ConsumerReceivableRatio[$i]
        [decimal]$otherOperatingAssets = $operatingAssets - $consumerReceivables
        if ((Get-Abs (($operatingLiabilities + $financingClaims + $commonEquity) - $operatingAssets)) -gt (D '0.000001')) {
            throw "Balance sheet failed for $($Outcome.Id) period $period"
        }

        $discountFactor = $discountFactor / (1 + $DiscountRate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pvOwnerCashFlow
        [datetime]$periodEnd = (Get-Date '2026-11-24').AddYears($period)

        $schedule += [pscustomobject]@{
            Period = $period; EndDate = $periodEnd.ToString('yyyy-MM-dd')
            TransactionService = $transactionService; ReceivableGains = $receivableGains; InterestIncome = $interestIncome; Revenue = $revenue
            Contribution = $contribution; CashOpex = $cashOpex; DA = $da; SBC = $sbc; OperatingIncome = $operatingIncome
            FinancingCharge = $financingCharge; CashTax = $tax; NetIncomeCommon = $netIncome
            Capex = $capex; WorkingCapitalInvestment = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow; PvOwnerCashFlow = $pvOwnerCashFlow
            ConsumerReceivables = $consumerReceivables; OtherOperatingAssets = $otherOperatingAssets; OperatingAssets = $operatingAssets
            OperatingLiabilities = $operatingLiabilities; FinancingClaims = $financingClaims; CommonEquity = $commonEquity
            InvestedCapital = $investedCapital; ClosingNol = $nol; OperatingMargin = $operatingIncome / $revenue
        }

        $priorInvestedCapital = $investedCapital
        $priorDebt = $financingClaims
        $priorNfa = $netFixedAssets
        $priorWc = $workingCapital
        $priorOtherCapital = $otherCapital
    }

    $period10 = $schedule[9]
    [decimal]$returnOnNewCapital = $DiscountRate
    if ($Outcome.HasTerminalMoat) { $returnOnNewCapital = $Outcome.MoatReturn }
    [decimal]$period11Revenue = $period10.Revenue * (1 + $Outcome.TerminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $period10.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $normalizedTaxRate)
    [decimal]$period11FinanceCharge = $period10.FinancingClaims * $Outcome.FinancingRate
    [decimal]$period11PreTaxIncome = $period11OperatingIncome - $period11FinanceCharge
    [decimal]$period11Tax = Get-Max ($period11Revenue * $minimumCashTaxRate) ($period11PreTaxIncome * $normalizedTaxRate)
    [decimal]$period11NetIncome = $period11PreTaxIncome - $period11Tax
    [decimal]$period11NetInvestment = ($Outcome.TerminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11NetBorrowing = $debtShare * $period11NetInvestment
    if (($NoNewBorrowing -or $Outcome.FinancingConstrained) -and $period11NetBorrowing -gt 0) { $period11NetBorrowing = 0 }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $Outcome.TerminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $discountFactor
    [decimal]$equityValueUnfloored = $pvCashFlows + $pvTerminalValue + $excessAssets
    [decimal]$perShareUnfloored = $equityValueUnfloored / $dilutedShares
    [decimal]$perShare = Get-Max 0 $perShareUnfloored

    return [pscustomobject]@{
        Schedule = $schedule; PvCashFlows = $pvCashFlows; ReturnOnNewCapital = $returnOnNewCapital
        Period11Nopat = $period11Nopat; ReinvestmentShare = $Outcome.TerminalGrowth / $returnOnNewCapital
        Period11NetInvestment = $period11NetInvestment; Period11NetBorrowing = $period11NetBorrowing
        Period11OwnerCashFlow = $period11OwnerCashFlow; TerminalValue = $terminalValue; PvTerminalValue = $pvTerminalValue
        EquityValueUnfloored = $equityValueUnfloored; PerShareUnfloored = $perShareUnfloored; PerShare = $perShare
    }
}

$results = @{}
foreach ($outcome in $outcomes) {
    $base = Get-Forecast -Outcome $outcome -DiscountRate $baseDiscountRate -NoNewBorrowing $false -HoldPreFadeRatios $false
    $minus100 = Get-Forecast -Outcome $outcome -DiscountRate ($baseDiscountRate - 0.01) -NoNewBorrowing $false -HoldPreFadeRatios $false
    $plus100 = Get-Forecast -Outcome $outcome -DiscountRate ($baseDiscountRate + 0.01) -NoNewBorrowing $false -HoldPreFadeRatios $false
    $noBorrow = Get-Forecast -Outcome $outcome -DiscountRate $baseDiscountRate -NoNewBorrowing $true -HoldPreFadeRatios $false
    $heldRatios = Get-Forecast -Outcome $outcome -DiscountRate $baseDiscountRate -NoNewBorrowing $false -HoldPreFadeRatios $true
    $results[$outcome.Id] = [pscustomobject]@{ Outcome = $outcome; Base = $base; Minus100 = $minus100; Plus100 = $plus100; NoBorrow = $noBorrow; HeldRatios = $heldRatios }
}

[decimal]$resolutionRecoveredAssets = $resolutionAssets * $resolutionAssetRecoveryRate
[decimal]$resolutionCosts = $resolutionAssets * $resolutionCostRate
[decimal]$resolutionCommonRecovery = $resolutionRecoveredAssets - $resolutionLiabilities - $resolutionNonCommonClaim - $resolutionCosts
[decimal]$resolutionPerShareUnfloored = $resolutionCommonRecovery / $dilutedShares
[decimal]$resolutionPerShare = Get-Max 0 $resolutionPerShareUnfloored

# Historical ROIC: reported and financing-reclassified TTM, using average opening/closing invested capital.
[decimal]$dec2025InvestedCapital = 2507 + 177 + 326 + 184 + 84
[decimal]$averageInvestedCapital = ($dec2025InvestedCapital + $openingInvestedCapital) / 2
[decimal]$reportedTtmRoic = -21 / $averageInvestedCapital
[decimal]$reclassifiedTtmOperatingIncome = -21 + ($openingFinancingClaims * 0.065)
[decimal]$reclassifiedTtmRoic = ($reclassifiedTtmOperatingIncome * (1 - $normalizedTaxRate)) / $averageInvestedCapital

Write-Output ''
Write-Output 'CONSTANTS'
Write-Output ("r={0}; Treasury10Y={1}; ERP={2}; shares={3}; excessAssets={4}; L={5}; openingIC={6}; reportedTTM_ROIC={7}; reclassifiedTTM_ROIC={8}" -f `
    $baseDiscountRate,$treasury10Year,$equityRiskPremium,$dilutedShares,$excessAssets,$debtShare,$openingInvestedCapital,$reportedTtmRoic,$reclassifiedTtmRoic)
Write-Output ("PEERS|Affirm_Q1_OpMargin={0}|PayPal_Q3_OpMargin={1}|PayPal_Annualized_NOPAT={2}|PayPal_Capital={3}|PayPal_Annualized_ROC={4}" -f `
    $affirmQ1OperatingMargin,$paypalQ3OperatingMargin,$paypalAnnualizedNopat,$paypalCapital,$paypalAnnualizedReturnOnCapital)

foreach ($outcome in $outcomes) {
    $result = $results[$outcome.Id].Base
    Write-Output ''
    Write-Output ("SCHEDULE {0} {1}" -f $outcome.Id,$outcome.Name)
    Write-Output 'P|End|TxnService|Gains|Interest|Revenue|Contribution|CashOpex|DA|SBC|OpIncome|FinCharge|Tax|NICommon|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCF|PV_OCF'
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F1}|{16:F1}|{17:F1}|{18:F1}|{19:F1}|{20:F1}" -f `
            $row.Period,$row.EndDate,$row.TransactionService,$row.ReceivableGains,$row.InterestIncome,$row.Revenue,$row.Contribution,$row.CashOpex,$row.DA,$row.SBC,$row.OperatingIncome,$row.FinancingCharge,$row.CashTax,$row.NetIncomeCommon,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.PvOwnerCashFlow)
    }
    Write-Output 'P|OpAssets|ConsumerRec|OtherOpAssets|OpLiabilities|FinClaims|CommonEquity|InvestedCapital'
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1:F1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}" -f `
            $row.Period,$row.OperatingAssets,$row.ConsumerReceivables,$row.OtherOperatingAssets,$row.OperatingLiabilities,$row.FinancingClaims,$row.CommonEquity,$row.InvestedCapital)
    }
    Write-Output ("VALUE|PV10={0:F1}|P11_NOPAT={1:F1}|R={2:P4}|ReinvestShare={3:P4}|P11_NetInv={4:F1}|P11_NetBorrow={5:F1}|P11_OCF={6:F1}|TV={7:F1}|PVTV={8:F1}|Equity={9:F1}|UnflooredPS={10:F2}|FlooredPS={11:F2}" -f `
        $result.PvCashFlows,$result.Period11Nopat,$result.ReturnOnNewCapital,$result.ReinvestmentShare,$result.Period11NetInvestment,$result.Period11NetBorrowing,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvTerminalValue,$result.EquityValueUnfloored,$result.PerShareUnfloored,$result.PerShare)
}

Write-Output ''
Write-Output ("RESOLUTION|RecoveredAssets={0:F1}|Liabilities={1:F1}|NonCommonClaim={2:F1}|Costs={3:F1}|CommonRecovery={4:F1}|UnflooredPS={5:F2}|FlooredPS={6:F2}" -f `
    $resolutionRecoveredAssets,$resolutionLiabilities,$resolutionNonCommonClaim,$resolutionCosts,$resolutionCommonRecovery,$resolutionPerShareUnfloored,$resolutionPerShare)

Write-Output ''
Write-Output 'SENSITIVITIES'
Write-Output 'ID|Minus100bp|Plus100bp|NoNewBorrowing|PreFadeRatiosHeld'
foreach ($outcome in $outcomes) {
    $r = $results[$outcome.Id]
    Write-Output ("{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}" -f $outcome.Id,$r.Minus100.PerShare,$r.Plus100.PerShare,$r.NoBorrow.PerShare,$r.HeldRatios.PerShare)
}
Write-Output ("O4|{0:F2}|{0:F2}|{0:F2}|{0:F2}" -f $resolutionPerShare)

[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) { $weightedValue += $outcome.Probability * $results[$outcome.Id].Base.PerShare }
$weightedValue += (D '0.05') * $resolutionPerShare
Write-Output ''
Write-Output 'OUTCOMES'
Write-Output 'ID|Name|Probability|PerShare|UnflooredPerShare'
foreach ($outcome in $outcomes) {
    $base = $results[$outcome.Id].Base
    Write-Output ("{0}|{1}|{2:P0}|{3:F2}|{4:F2}" -f $outcome.Id,$outcome.Name,$outcome.Probability,$base.PerShare,$base.PerShareUnfloored)
}
Write-Output ("O4|Bank resolution|5%|{0:F2}|{1:F2}" -f $resolutionPerShare,$resolutionPerShareUnfloored)
Write-Output ("Probability-weighted per share={0:F2}" -f $weightedValue)
