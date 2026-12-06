$ErrorActionPreference = 'Stop'

# USD millions, millions of diluted shares, and decimal fractions.
$valuationDate = [datetime]'2026-11-30'
$treasuryYield = [decimal]0.0493
$impliedPremium = [decimal]0.0441
$discountRate = $treasuryYield + $impliedPremium
$shares = [decimal]319.762148
$probabilities = [ordered]@{ A = [decimal]0.55; B = [decimal]0.15; C = [decimal]0.25; D = [decimal]0.05 }
$fadeYear = 5
$refinanceYear = 5

# StandardAero Q3 2026 10-Q, FY2025 10-K and November 2026 terms.
$september = @{
    Cash = [decimal]191.329; AccountsReceivable = [decimal]912.770; ContractAssets = [decimal]1335.587
    Inventory = [decimal]752.715; Prepaids = [decimal]34.251; Payables = [decimal]802.342
    Accruals = [decimal]97.470; EmployeeAccruals = [decimal]90.511; CustomerAdvances = [decimal]375.485
    PPE = [decimal]604.920; Intangibles = [decimal]1249.521; Goodwill = [decimal]1710.684
    LeaseROU = [decimal]233.558; TaxReceivable = [decimal]25.173; DTA = [decimal]2.832; OtherAssets = [decimal]7.768
    OperatingLeaseLiability = [decimal]247.099; IncomeTaxesPayable = [decimal]23.334
    DTL = [decimal]147.020; OtherNoncurrentLiabilities = [decimal]5.851
    GrossDebt = [decimal]2499.233; CarryingDebt = [decimal]2470.833; BookEquity = [decimal]2801.163
    Earnout = [decimal]5.300
}
$yearToDate = @{
    EngineRevenue = [decimal]4220.985; ComponentRevenue = [decimal]563.014
    AdjustedEBITDA = [decimal]657.977; CFO = [decimal]81.671
    Capex = [decimal]67.343; DisposalProceeds = [decimal]1.799
}
$guidance = @{
    EngineLow = [decimal]5770; EngineHigh = [decimal]5870
    ComponentLow = [decimal]755; ComponentHigh = [decimal]775
    EBITDA_Low = [decimal]905; EBITDA_High = [decimal]920; CashFlowLow = [decimal]270; CashFlowHigh = [decimal]300
}
$november = @{
    IncrementalTerm = [decimal]600; ASR = [decimal]350; OpenMarketBuybacks = [decimal]10
    RevolverRepayment = [decimal]250; FinancingFees = [decimal]5
    QuarterCfoThroughNovember = [decimal]0.35
}
$quarter = @{
    Capex = [decimal]30; Depreciation = [decimal]19; LicenseAmort = [decimal]12.1; LegacyAmort = [decimal]24.9
    SBC = [decimal]6; RecurringAdjustments = [decimal]4; Overhead = [decimal]87; Interest = [decimal]41
    OtherReinvestment = [decimal]0
}
$historical = @{
    FY24Revenue = [decimal]5237.161; FY24Equity = [decimal]2373.404
    FY24CarryingDebt = [decimal]2231.426; FY24Cash = [decimal]102.581; FY24Earnout = [decimal]15.2
    FY25Revenue = [decimal]6062.513; FY25Equity = [decimal]2667.311
    FY25CarryingDebt = [decimal]2214.605; FY25Cash = [decimal]289.717; FY25Earnout = [decimal]8.2
    FY25EBIT = [decimal]551.069; FY25CashTaxes = [decimal]102.470; FY25PretaxIncome = [decimal]376.852
    FY25TaxExpense = [decimal]99.435; TrailingEBIT = [decimal]621.879
}
$cashMinimumRatio = [decimal]0.02
$trappedCashReserve = [decimal]25
$normalTaxRate = [decimal]0.25
$federalTaxRate = [decimal]0.21
$atiFraction = [decimal]0.65
$domesticInterestFraction = [decimal]0.80
$interestDeductionLimit = [decimal]0.30
$carryTaxPool = [decimal]50
$annualCarryDeductionCap = [decimal]25
$startingLoanCoupon = [decimal]0.06
$unusedRevolverFeePreRefinance = [decimal]4
$recoveryPeriod = 3
$recoveryCosts = [decimal]100
$recoveryHaircuts = @{
    Receivables = [decimal]0.80; ContractAssets = [decimal]0.60; Inventory = [decimal]0.65
    PPE = [decimal]0.60; Intangibles = [decimal]0.30
}

# Input rates below are percentage points. First row represents calendar 2027.
# P2 onward applies volume and price/mix to the preceding period ending November.
# OtherRate is explicit through P5 and fades from that rate to the P10/P11 requirement.
$scenarios = [ordered]@{
    A = @{
        Growth = [decimal]0.026; MoatReturn = [decimal]0.105; RefinanceCoupon = [decimal]0.0575
        Inputs = @'
Period,EngVol,EngPrice,CompVol,CompPrice,EngGross,CompGross,SGA,SBC,PPEDep,LicenseAmort,LegacyAmort,Capex,WC,OtherRate
1,6.5,2.0,5.5,2.0,15.25,30.30,4.85,0.30,1.08,0.68,1.42,1.58,24.7,0.65
2,6.7,1.8,6.0,2.0,15.40,30.60,4.82,0.30,1.10,0.69,1.27,1.70,24.6,0.75
3,5.8,1.8,5.4,1.9,15.55,30.85,4.80,0.30,1.14,0.70,1.12,1.77,24.5,0.95
4,4.8,1.7,4.6,1.9,15.65,31.00,4.76,0.30,1.18,0.72,0.97,1.82,24.4,1.10
5,3.9,1.7,4.0,1.8,15.68,31.00,4.73,0.30,1.23,0.73,0.84,1.88,24.4,1.20
6,3.2,1.7,3.5,1.8,15.62,30.80,4.72,0.30,1.28,0.75,0.73,1.93,24.4,
7,2.5,1.7,3.0,1.7,15.55,30.60,4.72,0.30,1.32,0.77,0.61,1.98,24.5,
8,2.0,1.6,2.4,1.6,15.48,30.40,4.73,0.30,1.35,0.78,0.49,2.03,24.5,
9,1.6,1.6,1.8,1.6,15.40,30.20,4.74,0.30,1.37,0.79,0.39,2.07,24.5,
10,1.2,1.6,1.4,1.6,15.35,30.00,4.75,0.30,1.38,0.80,0.30,2.10,24.5,
'@ | ConvertFrom-Csv
    }
    B = @{
        Growth = [decimal]0.028; MoatReturn = [decimal]0.125; RefinanceCoupon = [decimal]0.056
        Inputs = @'
Period,EngVol,EngPrice,CompVol,CompPrice,EngGross,CompGross,SGA,SBC,PPEDep,LicenseAmort,LegacyAmort,Capex,WC,OtherRate
1,6.5,2.0,6.5,2.0,15.25,30.50,5.02,0.32,1.10,0.70,1.42,1.85,25.1,0.80
2,7.8,2.0,8.5,2.0,15.58,31.20,5.02,0.33,1.16,0.73,1.25,2.08,25.3,1.00
3,7.9,2.0,9.2,2.0,16.05,32.00,5.00,0.34,1.22,0.77,1.08,2.25,25.2,1.20
4,7.0,2.0,8.6,2.0,16.48,32.75,4.97,0.35,1.30,0.81,0.92,2.40,24.6,1.40
5,5.9,1.9,7.5,2.0,16.75,33.25,4.94,0.35,1.38,0.85,0.80,2.50,24.0,1.55
6,4.9,1.9,6.4,1.9,16.92,33.30,4.92,0.35,1.45,0.87,0.67,2.53,23.5,
7,4.0,1.8,5.2,1.9,16.95,33.10,4.91,0.35,1.50,0.89,0.55,2.54,23.1,
8,3.1,1.8,4.0,1.8,16.91,32.80,4.92,0.35,1.53,0.90,0.45,2.53,22.8,
9,2.4,1.7,3.0,1.8,16.84,32.40,4.93,0.35,1.54,0.90,0.36,2.52,22.6,
10,1.7,1.7,2.3,1.8,16.75,32.00,4.95,0.35,1.55,0.90,0.30,2.50,22.5,
'@ | ConvertFrom-Csv
    }
    C = @{
        Growth = [decimal]0.022; MoatReturn = [decimal]0; RefinanceCoupon = [decimal]0.0675
        Inputs = @'
Period,EngVol,EngPrice,CompVol,CompPrice,EngGross,CompGross,SGA,SBC,PPEDep,LicenseAmort,LegacyAmort,Capex,WC,OtherRate
1,4.0,1.5,4.0,1.6,14.75,29.50,4.95,0.30,1.07,0.67,1.45,1.47,26.8,0.70
2,1.8,1.1,2.5,1.5,14.10,28.80,5.02,0.29,1.10,0.67,1.34,1.43,27.5,0.80
3,0.2,0.7,1.3,1.4,13.38,28.10,5.13,0.29,1.12,0.68,1.24,1.40,28.1,0.85
4,-1.0,0.8,0.2,1.3,12.70,27.70,5.24,0.29,1.14,0.68,1.14,1.41,28.5,0.95
5,-0.5,1.0,0.5,1.3,12.23,27.30,5.30,0.29,1.16,0.69,1.00,1.44,28.5,1.00
6,0.1,1.1,0.8,1.4,12.05,27.20,5.30,0.29,1.17,0.70,0.86,1.51,28.4,
7,0.4,1.2,1.0,1.4,12.05,27.25,5.24,0.29,1.19,0.70,0.73,1.58,28.2,
8,0.6,1.3,1.0,1.4,12.10,27.35,5.18,0.29,1.20,0.71,0.61,1.64,28.0,
9,0.7,1.4,1.1,1.4,12.15,27.45,5.13,0.29,1.21,0.72,0.48,1.70,27.9,
10,0.8,1.4,1.1,1.4,12.20,27.50,5.08,0.29,1.22,0.73,0.38,1.75,27.8,
'@ | ConvertFrom-Csv
    }
}

function Get-Midpoint([decimal] $Low, [decimal] $High) {
    return ($Low + $High) / [decimal]2
}

function Get-Ratio($Row, [string] $Field) {
    return [decimal]$Row.$Field / [decimal]100
}

function Get-DiscountFactor([decimal] $Rate, [int] $Periods) {
    $factor = [decimal]1
    for ($year = 1; $year -le $Periods; $year++) {
        $factor *= [decimal]1 + $Rate
    }
    return $factor
}

if (([decimal]121 / (Get-DiscountFactor ([decimal]0.10) 2)) -ne [decimal]100) {
    throw 'Known present value test failed.'
}

$fiscalEngine = Get-Midpoint $guidance.EngineLow $guidance.EngineHigh
$fiscalComponent = Get-Midpoint $guidance.ComponentLow $guidance.ComponentHigh
$fiscalRevenue = $fiscalEngine + $fiscalComponent
$fiscalAdjustedEbitda = Get-Midpoint $guidance.EBITDA_Low $guidance.EBITDA_High
$fiscalAdjustedCash = Get-Midpoint $guidance.CashFlowLow $guidance.CashFlowHigh
$quarterEngine = $fiscalEngine - $yearToDate.EngineRevenue
$quarterComponent = $fiscalComponent - $yearToDate.ComponentRevenue
$quarterDepAmort = $quarter.Depreciation + $quarter.LicenseAmort + $quarter.LegacyAmort
$quarterAdjustedEbitda = $fiscalAdjustedEbitda - $yearToDate.AdjustedEBITDA
$quarterEbit = $quarterAdjustedEbitda - $quarterDepAmort - $quarter.SBC - $quarter.RecurringAdjustments
$quarterGross = $quarterEbit + $quarter.Overhead + $quarter.LegacyAmort
$quarterNetIncome = ($quarterEbit - $quarter.Interest) * ([decimal]1 - $normalTaxRate)
$quarterCfo = $fiscalAdjustedCash - ($yearToDate.CFO - $yearToDate.Capex + $yearToDate.DisposalProceeds) + $quarter.Capex
$twoMonths = [decimal]2 / [decimal]3
$december = [decimal]1 / [decimal]3
$nextCalendarPortion = [decimal]11 / [decimal]12
$octNovCfo = $quarterCfo * $november.QuarterCfoThroughNovember
$octNovFreeCash = $octNovCfo - $twoMonths * $quarter.Capex
$octNovNoncashWC = $twoMonths * ($quarterNetIncome + $quarterDepAmort + $quarter.SBC) - $octNovCfo
$decemberNoncashWC = ($quarterNetIncome + $quarterDepAmort + $quarter.SBC) * $december - ($quarterCfo - $octNovCfo)

$septemberWCAssets = $september.AccountsReceivable + $september.ContractAssets + $september.Inventory + $september.Prepaids
$septemberWCLiabilities = $september.Payables + $september.Accruals + $september.EmployeeAccruals + $september.CustomerAdvances - $september.Earnout
$septemberWC = $septemberWCAssets - $septemberWCLiabilities
$otherOperatingAssets = $september.LeaseROU + $september.TaxReceivable + $september.DTA + $september.OtherAssets
$otherOperatingLiabilities = $september.OperatingLeaseLiability + $september.IncomeTaxesPayable + $september.DTL + $september.OtherNoncurrentLiabilities
$otherNetOp = $otherOperatingAssets - $otherOperatingLiabilities
$openingOperatingCash = $fiscalRevenue * $cashMinimumRatio + $trappedCashReserve
$septemberOperatingCapital = $openingOperatingCash + $septemberWC + $september.PPE +
    $september.Intangibles + $september.Goodwill + $otherNetOp
$septemberCapitalCheck = $september.BookEquity + $september.CarryingDebt + $september.Earnout -
    ($september.Cash - $openingOperatingCash)
if ($septemberOperatingCapital -ne $septemberCapitalCheck) {
    throw 'September operating capital does not reconcile to the filed balance sheet.'
}
$debtShare = ($september.GrossDebt + $september.Earnout) / $septemberOperatingCapital

$openingCash = $september.Cash + $octNovFreeCash + $november.IncrementalTerm -
    $november.RevolverRepayment - $november.ASR - $november.OpenMarketBuybacks - $november.FinancingFees
$excessCash = $openingCash - $openingOperatingCash
$openingDebt = $september.GrossDebt + $november.IncrementalTerm - $november.RevolverRepayment
$openingPPE = $september.PPE + ($quarter.Capex - $quarter.Depreciation) * $twoMonths
$openingIntangibles = $september.Intangibles - ($quarter.LicenseAmort + $quarter.LegacyAmort) * $twoMonths
$openingNoncashWC = $septemberWC + $octNovNoncashWC
$openingCapital = $openingPPE + $openingIntangibles + $openingNoncashWC + $openingOperatingCash +
    $september.Goodwill + $otherNetOp
$openingEquity = $openingCapital - $openingDebt - $september.Earnout
$openingEquityCheck = $september.BookEquity - ($september.GrossDebt - $september.CarryingDebt) +
    ($quarterNetIncome + $quarter.SBC) * $twoMonths - $november.ASR - $november.OpenMarketBuybacks -
    $november.FinancingFees - $excessCash
if ([math]::Abs($openingEquityCheck - $openingEquity) -gt [decimal]0.00001) {
    throw 'November opening equity bridge does not reconcile.'
}

function Get-HistoricalCapital([decimal] $Debt, [decimal] $Equity, [decimal] $Cash, [decimal] $Earnout, [decimal] $Sales) {
    $reserve = $Sales * $cashMinimumRatio + $trappedCashReserve
    $surplus = $Cash - $reserve
    if ($surplus -lt 0) { $surplus = [decimal]0 }
    return $Debt + $Equity + $Earnout - $surplus
}

$capital24 = Get-HistoricalCapital $historical.FY24CarryingDebt $historical.FY24Equity $historical.FY24Cash $historical.FY24Earnout $historical.FY24Revenue
$capital25 = Get-HistoricalCapital $historical.FY25CarryingDebt $historical.FY25Equity $historical.FY25Cash $historical.FY25Earnout $historical.FY25Revenue
$roic25 = $historical.FY25EBIT * ([decimal]1 - $normalTaxRate) / (Get-Midpoint $capital24 $capital25)
$roicTrailing = $historical.TrailingEBIT * ([decimal]1 - $normalTaxRate) / $septemberOperatingCapital

function Get-Revenue([decimal] $Prior, $InputRow, [string] $Volume, [string] $Price) {
    return $Prior * ([decimal]1 + (Get-Ratio $InputRow $Volume)) * ([decimal]1 + (Get-Ratio $InputRow $Price))
}

function Get-OperatingRows($Scenario) {
    $engine = $fiscalEngine
    $component = $fiscalComponent
    foreach ($inputRow in $Scenario.Inputs) {
        $year = [int]$inputRow.Period
        $engine = Get-Revenue $engine $inputRow 'EngVol' 'EngPrice'
        $component = Get-Revenue $component $inputRow 'CompVol' 'CompPrice'
        $sales = $engine + $component
        $gross = $engine * (Get-Ratio $inputRow 'EngGross') + $component * (Get-Ratio $inputRow 'CompGross')
        $overhead = $sales * (Get-Ratio $inputRow 'SGA')
        $sbc = $sales * (Get-Ratio $inputRow 'SBC')
        $legacy = $sales * (Get-Ratio $inputRow 'LegacyAmort')
        $license = $sales * (Get-Ratio $inputRow 'LicenseAmort')
        $depreciation = $sales * (Get-Ratio $inputRow 'PPEDep')
        $capex = $sales * (Get-Ratio $inputRow 'Capex')
        $other = $sales * (Get-Ratio $inputRow 'OtherRate')
        if ($year -eq 1) {
            $engine = $engine * $nextCalendarPortion + $quarterEngine * $december
            $component = $component * $nextCalendarPortion + $quarterComponent * $december
            $sales = $engine + $component
            $gross = $gross * $nextCalendarPortion + $quarterGross * $december
            $overhead = $overhead * $nextCalendarPortion + $quarter.Overhead * $december
            $sbc = $sbc * $nextCalendarPortion + $quarter.SBC * $december
            $legacy = $legacy * $nextCalendarPortion + $quarter.LegacyAmort * $december
            $license = $license * $nextCalendarPortion + $quarter.LicenseAmort * $december
            $depreciation = $depreciation * $nextCalendarPortion + $quarter.Depreciation * $december
            $capex = $capex * $nextCalendarPortion + $quarter.Capex * $december
            $other = $other * $nextCalendarPortion + $quarter.OtherReinvestment * $december
        }
        [pscustomobject]@{
            Year = $year; Engine = $engine; Component = $component; Revenue = $sales
            Gross = $gross; Overhead = $overhead; SBC = $sbc
            LegacyAmort = $legacy; LicenseAmort = $license; Depreciation = $depreciation
            EBIT = $gross - $overhead - $legacy; Capex = $capex
            Other = $other; NoncashWCRatio = Get-Ratio $inputRow 'WC'
        }
    }
}

function Get-Outcome($Scenario, [decimal] $Rate, [bool] $NoNewBorrowing, [bool] $HoldRatios) {
    $growth = $Scenario.Growth
    $return = $Scenario.MoatReturn
    if ($return -eq 0) { $return = $Rate }
    if ($Rate -le $growth) { throw 'Terminal discount rate must exceed perpetual growth.' }
    $operatingRows = @(Get-OperatingRows $Scenario)
    $fade = $operatingRows[$fadeYear - 1]
    $baseLast = $operatingRows[9]
    $baseMarginalReturn = $Scenario.MoatReturn
    if ($baseMarginalReturn -eq 0) { $baseMarginalReturn = $discountRate }
    $baseDAndA = $baseLast.Depreciation + $baseLast.LicenseAmort + $baseLast.LegacyAmort
    $baseOtherRatio = ($growth / $baseMarginalReturn * $baseLast.EBIT * ([decimal]1 - $normalTaxRate) -
        $baseLast.Capex + $baseDAndA) / $baseLast.Revenue -
        ($baseLast.NoncashWCRatio + $cashMinimumRatio) * $growth / ([decimal]1 + $growth)
    if ($HoldRatios) {
        foreach ($row in $operatingRows[$fadeYear..9]) {
            $scale = $row.Revenue / $fade.Revenue
            $row.EBIT = $fade.EBIT * $scale
            $row.Gross = $fade.Gross * $scale
            $row.SBC = $fade.SBC * $scale
            $row.LegacyAmort = $fade.LegacyAmort * $scale
            $row.LicenseAmort = $fade.LicenseAmort * $scale
            $row.Depreciation = $fade.Depreciation * $scale
            $row.Overhead = $row.Gross - $row.LegacyAmort - $row.EBIT
            $row.Capex = $fade.Capex * $scale
            $row.NoncashWCRatio = $fade.NoncashWCRatio
        }
    }

    $last = $operatingRows[9]
    $periodTenGrowth = $last.Revenue / $operatingRows[8].Revenue - [decimal]1
    if ([math]::Abs($periodTenGrowth - $growth) -gt [decimal]0.02) {
        throw 'Period ten revenue growth has not converged toward terminal growth.'
    }
    $terminalEbit = $last.EBIT * ([decimal]1 + $growth)
    $terminalNopat = $terminalEbit * ([decimal]1 - $normalTaxRate)
    $terminalNetInvestment = $growth / $return * $terminalNopat
    $terminalRevenue = $last.Revenue * ([decimal]1 + $growth)
    $terminalCapex = $last.Capex * ([decimal]1 + $growth)
    $terminalDA = ($last.Depreciation + $last.LicenseAmort + $last.LegacyAmort) * ([decimal]1 + $growth)
    $terminalWCInvestment = ($last.NoncashWCRatio + $cashMinimumRatio) * ($terminalRevenue - $last.Revenue)
    $terminalOther = $terminalNetInvestment - $terminalCapex + $terminalDA - $terminalWCInvestment
    $terminalOtherRatio = $terminalOther / $terminalRevenue
    if ($terminalOtherRatio -lt 0) { throw 'Terminal license and platform reinvestment cannot be negative.' }
    $fadeOtherRatio = $fade.Other / $fade.Revenue
    foreach ($row in $operatingRows[$fadeYear..9]) {
        $progress = [decimal]($row.Year - $fadeYear) / [decimal](10 - $fadeYear)
        $row.Other = $row.Revenue * ($fadeOtherRatio + ($baseOtherRatio - $fadeOtherRatio) * $progress)
    }

    $beginWC = $openingNoncashWC + $openingOperatingCash
    $ppe = $openingPPE
    $intangibles = $openingIntangibles
    $debt = $openingDebt
    $equity = $openingEquity
    $priorEarnout = $september.Earnout
    $taxPool = $carryTaxPool
    $discountFactor = [decimal]1
    $pvPeriods = [decimal]0
    $maxLeverage = [decimal]0
    $minCoverage = [decimal]999
    $schedule = foreach ($row in $operatingRows) {
        $da = $row.LegacyAmort + $row.LicenseAmort + $row.Depreciation
        $opCash = $row.Revenue * $cashMinimumRatio + $trappedCashReserve
        $noncashWC = $row.Revenue * $row.NoncashWCRatio
        $endWC = $noncashWC + $opCash
        $wcInvestment = $endWC - $beginWC
        $netInvestment = $row.Capex - $da + $wcInvestment + $row.Other
        $coupon = $startingLoanCoupon
        $commitmentFee = $unusedRevolverFeePreRefinance
        if ($row.Year -gt $refinanceYear) { $coupon = $Scenario.RefinanceCoupon; $commitmentFee = [decimal]0 }
        $interest = $debt * $coupon + $commitmentFee
        $ebt = $row.EBIT - $interest
        $interestRoom = $interestDeductionLimit * $atiFraction * ($row.EBIT + $da) - $domesticInterestFraction * $interest
        $annualDeduction = [math]::Min($annualCarryDeductionCap, [math]::Max([decimal]0, $interestRoom))
        $regularCashTax = [math]::Max([decimal]0, $ebt * $normalTaxRate)
        $taxBenefit = [math]::Min($regularCashTax, [math]::Min($taxPool, $annualDeduction * $federalTaxRate))
        $taxPool -= $taxBenefit
        $cashTax = $regularCashTax - $taxBenefit
        $netIncome = $ebt - $cashTax
        $loanFlow = $debtShare * $netInvestment
        if ($NoNewBorrowing -and $loanFlow -gt 0) { $loanFlow = [decimal]0 }
        $netBorrowing = $loanFlow - $priorEarnout
        $ownerFlow = $netIncome - $netInvestment + $netBorrowing
        $discountFactor *= [decimal]1 + $Rate
        $pv = $ownerFlow / $discountFactor
        $pvPeriods += $pv

        $ppe += $row.Capex - $row.Depreciation
        $intangibles += $row.Other - $row.LegacyAmort - $row.LicenseAmort
        $debt += $loanFlow
        # Economic equity uses full SBC expense. Positive modeled owner cash is distributed.
        $equity += $netIncome - $ownerFlow
        $operatingCapital = $endWC + $ppe + $intangibles + $september.Goodwill + $otherNetOp
        $balanceDifference = $operatingCapital - $debt - $equity
        if ([math]::Abs($balanceDifference) -gt [decimal]0.00001 -or $intangibles -lt 0 -or $debt -lt 0) {
            throw "Unbalanced or negative financing or intangible assets at period $($row.Year)."
        }
        $ebitdaAfterSBC = $row.EBIT + $da
        $leverage = ($debt - $opCash + $trappedCashReserve) / $ebitdaAfterSBC
        $coverage = $row.EBIT / $interest
        $maxLeverage = [math]::Max($maxLeverage, $leverage)
        $minCoverage = [math]::Min($minCoverage, $coverage)

        [pscustomobject][ordered]@{
            P = $row.Year; Date = $valuationDate.AddYears($row.Year).ToString('yyyy-MM-dd')
            Engine = $row.Engine; Comp = $row.Component; Sales = $row.Revenue
            Gross = $row.Gross; SGA = $row.Overhead; SBC = $row.SBC; Legacy = $row.LegacyAmort
            Ebit = $row.EBIT; Margin = $row.EBIT / $row.Revenue; Interest = $interest
            CashTax = $cashTax; TaxShield = $taxBenefit; NI = $netIncome
            DA = $da; Capex = $row.Capex; ChangeWC = $wcInvestment; Other = $row.Other
            NetInv = $netInvestment; Borrow = $netBorrowing; OwnerCF = $ownerFlow; PV = $pv
            OpCash = $opCash; WC = $noncashWC; PPE = $ppe; Intang = $intangibles
            IC = $operatingCapital; Debt = $debt; Equity = $equity; Check = $balanceDifference
        }
        $beginWC = $endWC
        $priorEarnout = [decimal]0
    }
    $terminalInterest = $debt * $Scenario.RefinanceCoupon
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalNI = $terminalPretax - [math]::Max([decimal]0, $terminalPretax * $normalTaxRate)
    $terminalLoan = $terminalNetInvestment * $debtShare
    if ($NoNewBorrowing) { $terminalLoan = [decimal]0 }
    $terminalOwnerCF = $terminalNI - $terminalNetInvestment + $terminalLoan
    $terminalValue = $terminalOwnerCF / ($Rate - $growth)
    $pvTerminal = $terminalValue / $discountFactor
    $pretreatment = ($pvPeriods + $pvTerminal + $excessCash) / $shares
    [pscustomobject]@{
        Rows = $schedule; Growth = $growth; R = $return; ReinvestShare = $growth / $return
        P10Growth = $periodTenGrowth; P10Margin = $last.EBIT / $last.Revenue
        Revenue11 = $terminalRevenue; EBIT11 = $terminalEbit; NOPAT11 = $terminalNopat
        Interest11 = $terminalInterest; NI11 = $terminalNI; Capex11 = $terminalCapex
        DA11 = $terminalDA; WC11 = $terminalWCInvestment; Other11 = $terminalOther
        OtherRatio = $terminalOtherRatio; NetInv11 = $terminalNetInvestment; Loan11 = $terminalLoan
        CF11 = $terminalOwnerCF; TV = $terminalValue; PV10 = $pvPeriods; PVTV = $pvTerminal
        Raw = $pretreatment; Value = [math]::Max([decimal]0, $pretreatment)
        FY27Engine = ($schedule[0].Engine - $quarterEngine * $december) / $nextCalendarPortion
        FY27Comp = ($schedule[0].Comp - $quarterComponent * $december) / $nextCalendarPortion
        MaxLeverage = $maxLeverage; MinCoverage = $minCoverage; RemainingShield = $taxPool
    }
}

# Default asset recovery uses full opening cash. Asset haircuts are judgments.
$dReceivables = $september.AccountsReceivable * $recoveryHaircuts.Receivables
$dContracts = $september.ContractAssets * $recoveryHaircuts.ContractAssets
$dInventory = $september.Inventory * $recoveryHaircuts.Inventory
$dPPE = $openingPPE * $recoveryHaircuts.PPE
$dIntangibles = $openingIntangibles * $recoveryHaircuts.Intangibles
$dAssets = $openingCash + $dReceivables + $dContracts + $dInventory + $dPPE + $dIntangibles
$dOtherClaims = $septemberWCLiabilities + $september.IncomeTaxesPayable + $september.OtherNoncurrentLiabilities
$dClaims = $openingDebt + $september.Earnout + $dOtherClaims + $recoveryCosts
$dResidual = $dAssets - $dClaims
$dRaw = $dResidual / (Get-DiscountFactor $discountRate $recoveryPeriod) / $shares
$dValue = [math]::Max([decimal]0, $dRaw)
$dLowRate = [math]::Max([decimal]0, $dResidual / (Get-DiscountFactor ($discountRate - [decimal]0.01) $recoveryPeriod) / $shares)
$dHighRate = [math]::Max([decimal]0, $dResidual / (Get-DiscountFactor ($discountRate + [decimal]0.01) $recoveryPeriod) / $shares)

[pscustomobject][ordered]@{
    Rate = $discountRate; Shares = $shares; L = $debtShare; SeptemberIC = $septemberOperatingCapital
    SepNoncashWC = $septemberWC; NovemberCash = $openingCash; OpCash = $openingOperatingCash
    Excess = $excessCash; NovemberDebt = $openingDebt; Earnout = $september.Earnout
    NovemberWC = $openingNoncashWC; NovemberPPE = $openingPPE; NovemberIntangibles = $openingIntangibles
    OtherNetOp = $otherNetOp; Goodwill = $september.Goodwill; OpeningIC = $openingCapital
    OpeningEquity = $openingEquity; Q4Engine = $quarterEngine; Q4Comp = $quarterComponent
    Q4AdjEbitda = $quarterAdjustedEbitda; Q4EBIT = $quarterEbit; Q4Gross = $quarterGross; Q4NI = $quarterNetIncome
    Q4CFO = $quarterCfo; OctNovCFO = $octNovCfo; OctNovFCF = $octNovFreeCash
    OctNovWCInvestment = $octNovNoncashWC; DecWCInvestment = $decemberNoncashWC
    FY24IC = $capital24; FY25IC = $capital25; FY25ROIC = $roic25; TrailingROIC = $roicTrailing
    FY25ETR = $historical.FY25TaxExpense / $historical.FY25PretaxIncome
    FY25CashTaxRate = $historical.FY25CashTaxes / $historical.FY25PretaxIncome
} | Format-List | Out-String -Width 180

$weighted = [decimal]0
$outcomeRows = foreach ($entry in $scenarios.GetEnumerator()) {
    $result = Get-Outcome $entry.Value $discountRate $false $false
    $low = Get-Outcome $entry.Value ($discountRate - [decimal]0.01) $false $false
    $high = Get-Outcome $entry.Value ($discountRate + [decimal]0.01) $false $false
    $noBorrow = Get-Outcome $entry.Value $discountRate $true $false
    $hold = Get-Outcome $entry.Value $discountRate $false $true
    $weighted += $result.Value * $probabilities[$entry.Key]
    "SCHEDULE $($entry.Key)" | Write-Host
    foreach ($row in $result.Rows) {
        $display = foreach ($property in $row.PSObject.Properties) {
            if ($property.Name -eq 'Margin') {
                '{0:F2}%' -f ($property.Value * [decimal]100)
            } elseif ($property.Value -is [decimal]) {
                '{0:F3}' -f $property.Value
            } else { $property.Value }
        }
        ($display -join '|') | Write-Host
    }
    ($result | Select-Object -ExcludeProperty Rows -Property * | Format-List | Out-String -Width 180) | Write-Host
    [pscustomobject][ordered]@{
        ID = $entry.Key; Probability = $probabilities[$entry.Key]; Base = $result.Value
        Raw = $result.Raw; RateMinus100 = $low.Value; RatePlus100 = $high.Value
        NoNewBorrow = $noBorrow.Value; HoldRatios = $hold.Value
    }
}

'Schedule order: P|Date|Engine|Comp|Sales|Gross|SGA|SBC|Legacy|EBIT|Margin|Interest|CashTax|TaxShield|NI|DA|Capex|ChangeWC|Other|NetInv|Borrow|OwnerCF|PV|OpCash|WC|PPE|Intang|IC|Debt|Equity|Check'
$outcomeRows += [pscustomobject][ordered]@{
    ID = 'D'; Probability = $probabilities.D; Base = $dValue
    Raw = $dRaw; RateMinus100 = $dLowRate; RatePlus100 = $dHighRate; NoNewBorrow = $dValue; HoldRatios = $dValue
}
$weighted += $dValue * $probabilities.D
$outcomeRows | Format-Table -AutoSize | Out-String -Width 220
[pscustomobject][ordered]@{
    DefaultCash = $openingCash; DefaultAR = $dReceivables; DefaultContractAssets = $dContracts
    DefaultInventory = $dInventory; DefaultPPE = $dPPE; DefaultIntangibles = $dIntangibles
    DefaultAssetRecoveries = $dAssets; DefaultOtherClaims = $dOtherClaims; DefaultTotalClaims = $dClaims
    DefaultRawResidual = $dResidual; DefaultRawPVperShare = $dRaw; DefaultValue = $dValue
    WeightedValue = $weighted
} | Format-List | Out-String -Width 180
