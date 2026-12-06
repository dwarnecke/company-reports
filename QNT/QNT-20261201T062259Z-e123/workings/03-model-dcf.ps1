param([switch]$Compact)

$ErrorActionPreference = 'Stop'

# Dollar amounts are in millions. Sources and judgment inputs are described in 03-model.md.
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0462
$valuationDate = [datetime]'2026-12-01'
$shares = [decimal]269.343500
$cashSeptember = [decimal]1936.114
$minimumCash = [decimal]100
$trappedCash = [decimal]0
$equitySeptember = [decimal]2919.836
$ppeSeptember = [decimal]162.598
$intangiblesSeptember = [decimal]101.027
$goodwill = [decimal]771.506
$rightOfUseAsset = [decimal]30.171
$leaseLiability = [decimal]31.995
$customerLeaseSeptember = [decimal]11.546
$otherOperatingAssets = [decimal[]]@(3.254, 0.336, 8.057, 39.894, 20.373)
$tradePayables = [decimal]19.478
$accruals = [decimal]60.475
$otherLiabilities = [decimal]0.605
$currentLease = [decimal]2.858
$currentLicense = [decimal]4.607
$longLicense = [decimal]55.345
$accruedInterest = [decimal]3.974
$debtRate = [decimal]0.09
$annualLicensePayment = [decimal]10
$remainingLicensePayments = 9
$cashUsedFromOperationsSixMonths = [decimal]129.085
$cashUsedFromOperationsNineMonths = [decimal]229.912
$capexSixMonths = [decimal]39.177
$capexNineMonths = [decimal]64.705
$depreciationSixMonths = [decimal]18.460
$depreciationNineMonths = [decimal]27.868
$annualRevenueGuidanceLow = [decimal]31
$annualRevenueGuidanceHigh = [decimal]34
$firstNineMonthsRevenue = [decimal]22.285

# Third-quarter run rate informs the last month of FY2026 and the first eleven months of FY2027.
# FY2027 system revenue is a single delivery milestone assumed to be within period 1.
$fourthQuarter2026 = @{ Research = [decimal]103; Selling = [decimal]14.5; Admin = [decimal]21
    SBC = [decimal]37; Capex = [decimal]27; DA = [decimal]10; OtherInvestment = [decimal]0.4 }
$fullYear2027 = @{ Access = [decimal]54.5; Hardware = [decimal]18; Software = [decimal]2.5
    Research = [decimal]425; Selling = [decimal]64; Admin = [decimal]93; SBC = [decimal]141
    Capex = [decimal]118; DA = [decimal]44; OtherInvestment = [decimal]1.6 }
$firstYearGrossMargins = [decimal[]]@(0.42, 0.30, 0.68)
$firstYearWorkingCapitalRatio = [decimal]0.15
$customerLeaseAtFirstYearEnd = [decimal]5.773

# FY24 and FY25 capital includes redeemable preferred and financing-classified warrants.
$history = @(
    @{ Period = 'FY2024'; EBIT = [decimal]-152.754; Equity = [decimal]998.633
        Debt = [decimal]35.500; Cash = [decimal]172.343 },
    @{ Period = 'FY2025'; EBIT = [decimal]-199.295; Equity = [decimal]1687.593
        Debt = [decimal]98.352; Cash = [decimal]762.642 }
)
$ttmGaapEbit = [decimal]-830.446
$ipoStockCompensation = [decimal]431.651
$cadence2025 = @{ EBIT = [decimal]1492.042; Equity = [decimal]5474.181
    Debt = [decimal]2480.150; Cash = [decimal]3001.317 }

# Two tax pools are an approximation for a fully distributed ownership basis.
$usProfitShare = [decimal]0.75
$usTaxRate = [decimal]0.24
$ukTaxRate = [decimal]0.25
$usLossUsageLimit = [decimal]0.80
$ukLossUsageLimit = [decimal]0.50
$openingUsLosses = [decimal]0
$openingUkLosses = [decimal]200
$minimumCashTax = [decimal]0.35
$preFadeYear = 8
$protectedReturn = [decimal]0.14
$rateSensitivity = [decimal]0.01

# Each array runs from P2 to P10. Capacities and contracts are procurement equivalents.
# Cost budgets and gross margins include stock compensation and depreciation where applicable.
$scenarios = [ordered]@{
    R = @{
        Name = 'Research Supplier'; Probability = [decimal]0.45; Growth = [decimal]0.030
        Weigh5 = [decimal]120; Weigh10 = [decimal]200; OtherRatio = [decimal]0.010
        AccessUnits = @(41, 45, 50, 55, 61, 66, 70, 74, 77)
        AccessPrice = @(1.40, 1.42, 1.45, 1.47, 1.50, 1.52, 1.53, 1.54, 1.55)
        Systems = @(1, 1, 2, 2, 2, 2, 2, 2, 2)
        SystemPrice = @(16, 16, 16, 16, 17, 17, 18, 18, 18)
        SoftwareUnits = @(9, 13, 17, 22, 26, 29, 32, 35, 38)
        SoftwarePrice = @(0.45, 0.47, 0.50, 0.51, 0.52, 0.52, 0.53, 0.54, 0.55)
        AccessMargin = @(0.46, 0.48, 0.50, 0.52, 0.54, 0.55, 0.56, 0.55, 0.55)
        SystemMargin = @(0.30, 0.31, 0.32, 0.33, 0.35, 0.36, 0.37, 0.36, 0.35)
        SoftwareMargin = @(0.70, 0.71, 0.72, 0.73, 0.74, 0.75, 0.75, 0.75, 0.75)
        Research = @(245, 122, 72, 51, 48, 45, 43, 43, 43)
        Selling = @(37, 24, 17, 14, 14, 14, 14, 14, 14)
        Admin = @(44, 30, 23, 20, 19, 19, 19, 20, 20)
        SBC = @(90, 58, 37, 23, 18, 17, 17, 18, 18)
        Capex = @(85, 49, 25, 22, 22, 24, 26, 27, 28)
        DA = @(48, 44, 36, 30, 26, 24, 24, 25, 26)
        WCRatio = @(0.145, 0.140, 0.135, 0.130, 0.120, 0.115, 0.110, 0.115, 0.120)
    }
    C = @{
        Name = 'Competitive Utility'; Probability = [decimal]0.20; Growth = [decimal]0.030
        Weigh5 = [decimal]300; Weigh10 = [decimal]1200; OtherRatio = [decimal]0.010
        AccessUnits = @(52, 70, 94, 120, 151, 183, 215, 245, 254)
        AccessPrice = @(1.55, 1.62, 1.72, 1.80, 1.88, 1.97, 2.03, 2.06, 2.07)
        Systems = @(2, 3, 4, 5, 7, 8, 9, 10, 10)
        SystemPrice = @(18, 19, 20, 21, 22, 23, 24, 24, 24)
        SoftwareUnits = @(12, 20, 36, 51, 70, 90, 115, 140, 152)
        SoftwarePrice = @(0.55, 0.60, 0.65, 0.70, 0.73, 0.75, 0.77, 0.79, 0.80)
        AccessMargin = @(0.45, 0.48, 0.52, 0.56, 0.60, 0.63, 0.64, 0.62, 0.61)
        SystemMargin = @(0.29, 0.30, 0.33, 0.36, 0.40, 0.42, 0.42, 0.40, 0.38)
        SoftwareMargin = @(0.68, 0.70, 0.73, 0.75, 0.77, 0.79, 0.80, 0.79, 0.78)
        Research = @(500, 490, 430, 360, 310, 277, 254, 249, 249)
        Selling = @(80, 91, 93, 90, 89, 86, 85, 85, 84)
        Admin = @(105, 110, 105, 100, 96, 86, 80, 77, 76)
        SBC = @(148, 146, 131, 113, 102, 99, 96, 96, 95)
        Capex = @(147, 175, 194, 173, 145, 127, 110, 99, 94)
        DA = @(57, 79, 108, 127, 130, 120, 108, 95, 87)
        WCRatio = @(0.155, 0.165, 0.172, 0.171, 0.165, 0.158, 0.145, 0.148, 0.150)
    }
    U = @{
        Name = 'Protected Platform'; Probability = [decimal]0.15; Growth = [decimal]0.040
        Weigh5 = [decimal]600; Weigh10 = [decimal]4200; OtherRatio = [decimal]0.016
        AccessUnits = @(60, 92, 130, 167, 215, 263, 310, 367, 380)
        AccessPrice = @(1.60, 1.85, 2.20, 2.55, 2.90, 3.30, 3.65, 3.80, 3.85)
        Systems = @(2, 4, 5, 7, 10, 13, 16, 19, 19)
        SystemPrice = @(18, 21, 24, 27, 29, 31, 32, 33, 34)
        SoftwareUnits = @(18, 30, 48, 70, 105, 140, 185, 229, 240)
        SoftwarePrice = @(0.60, 0.70, 0.85, 1.00, 1.15, 1.30, 1.45, 1.60, 1.65)
        AccessMargin = @(0.49, 0.54, 0.59, 0.64, 0.68, 0.71, 0.72, 0.70, 0.68)
        SystemMargin = @(0.32, 0.36, 0.40, 0.44, 0.47, 0.49, 0.50, 0.48, 0.46)
        SoftwareMargin = @(0.72, 0.76, 0.80, 0.82, 0.83, 0.85, 0.86, 0.85, 0.83)
        Research = @(530, 580, 610, 600, 565, 515, 480, 500, 520)
        Selling = @(92, 122, 153, 179, 203, 213, 228, 240, 255)
        Admin = @(112, 138, 157, 171, 177, 177, 179, 190, 198)
        SBC = @(169, 192, 207, 215, 220, 223, 228, 231, 235)
        Capex = @(158, 208, 255, 292, 317, 342, 350, 335, 306)
        DA = @(58, 85, 112, 150, 184, 213, 226, 231, 225)
        WCRatio = @(0.160, 0.170, 0.180, 0.190, 0.190, 0.185, 0.170, 0.175, 0.180)
    }
    P = @{
        Name = 'Software Pivot'; Probability = [decimal]0.10; Growth = [decimal]0.025
        Weigh5 = [decimal]60; Weigh10 = [decimal]120; OtherRatio = [decimal]0.040
        AccessUnits = @(25, 20, 15, 14, 14, 15, 16, 16, 16)
        AccessPrice = @(1.30, 1.20, 1.00, 0.95, 0.93, 0.95, 0.95, 0.96, 0.97)
        Systems = @(1, 1, 0, 0, 0, 0, 0, 0, 0)
        SystemPrice = @(16, 16, 0, 0, 0, 0, 0, 0, 0)
        SoftwareUnits = @(11, 17, 29, 44, 60, 75, 86, 98, 101)
        SoftwarePrice = @(0.52, 0.54, 0.60, 0.66, 0.71, 0.75, 0.77, 0.80, 0.81)
        AccessMargin = @(0.42, 0.41, 0.44, 0.48, 0.51, 0.53, 0.55, 0.55, 0.55)
        SystemMargin = @(0.25, 0.25, 0, 0, 0, 0, 0, 0, 0)
        SoftwareMargin = @(0.66, 0.69, 0.71, 0.73, 0.75, 0.77, 0.78, 0.77, 0.76)
        Research = @(185, 78, 32, 28, 26, 25, 26, 27, 28)
        Selling = @(31, 21, 12, 11, 10, 11, 11, 12, 13)
        Admin = @(40, 28, 19, 16, 15, 15, 15, 16, 16)
        SBC = @(70, 37, 21, 13, 12, 12, 12, 13, 14)
        Capex = @(46, 24, 14, 9, 8, 8, 8, 8, 8)
        DA = @(41, 35, 28, 21, 16, 13, 12, 11, 10)
        WCRatio = @(0.140, 0.125, 0.110, 0.100, 0.090, 0.085, 0.080, 0.080, 0.080)
    }
}
$failure = @{ Name = 'Financial Failure'; Probability = [decimal]0.10; Year = 4
    Cash = [decimal]50; OtherProceeds = [decimal]30; FinancingClaims = [decimal]60
    OperatingClaimsAndCosts = [decimal]40 }

$checkFactor = [decimal]1
foreach ($year in 1..2) {
    $checkFactor *= [decimal]1.25
}
if ([decimal]100 / $checkFactor -ne [decimal]64) {
    throw 'Repeated decimal discount check failed.'
}
Write-Output 'Decimal control: 100 discounted at 25% for two periods is 64.'

$rate = $treasuryYield + $equityRiskPremium
$initialDebt = $currentLicense + $longLicense + $accruedInterest
$opLiabilities = $tradePayables + $accruals + $otherLiabilities - $currentLease - $currentLicense - $accruedInterest
$coreWorkingCapital = -$opLiabilities
foreach ($asset in $otherOperatingAssets) {
    $coreWorkingCapital += $asset
}
$fixedOperatingCapital = $minimumCash + $goodwill + $rightOfUseAsset - $leaseLiability
$septemberCapital = $fixedOperatingCapital + $ppeSeptember + $intangiblesSeptember + $coreWorkingCapital + $customerLeaseSeptember
$capitalFromFinancing = $equitySeptember + $initialDebt - ($cashSeptember - $minimumCash)
if ([math]::Abs([decimal]($septemberCapital - $capitalFromFinancing)) -gt [decimal]0.000001) {
    throw 'September operating and financing capital do not reconcile.'
}
$leverage = $initialDebt / $septemberCapital
$thirdQuarterCashUse = $cashUsedFromOperationsNineMonths - $cashUsedFromOperationsSixMonths
$thirdQuarterCapex = $capexNineMonths - $capexSixMonths
$thirdQuarterDA = $depreciationNineMonths - $depreciationSixMonths
$elapsedQuarter = [decimal]2 / [decimal]3
$cashAtValuation = $cashSeptember - ($thirdQuarterCashUse + $thirdQuarterCapex) * $elapsedQuarter
$excessCash = $cashAtValuation - $trappedCash - $minimumCash
$initialDepreciableAssets = $ppeSeptember + $intangiblesSeptember + ($thirdQuarterCapex - $thirdQuarterDA) * $elapsedQuarter
$initialWorkingCapital = $coreWorkingCapital + $customerLeaseSeptember
$initialCapital = $fixedOperatingCapital + $initialDepreciableAssets + $initialWorkingCapital
$initialEquity = $initialCapital - $initialDebt
$statutoryTax = $usProfitShare * $usTaxRate + ([decimal]1 - $usProfitShare) * $ukTaxRate
$quarter4Revenue = ($annualRevenueGuidanceLow + $annualRevenueGuidanceHigh) / [decimal]2 - $firstNineMonthsRevenue
$oneMonthOfQuarter = [decimal]1 / [decimal]3
$elevenMonths = [decimal]11 / [decimal]12
$firstYear = @{
    Access = $quarter4Revenue * $oneMonthOfQuarter + $fullYear2027.Access * $elevenMonths
    Hardware = $fullYear2027.Hardware
    Software = $fullYear2027.Software * $elevenMonths
    AccessMargin = $firstYearGrossMargins[0]
    SystemMargin = $firstYearGrossMargins[1]
    SoftwareMargin = $firstYearGrossMargins[2]
    WCRatio = $firstYearWorkingCapitalRatio
    CustomerLease = $customerLeaseAtFirstYearEnd
}
foreach ($line in @('Research', 'Selling', 'Admin', 'SBC', 'Capex', 'DA', 'OtherInvestment')) {
    $firstYear[$line] = $fourthQuarter2026[$line] * $oneMonthOfQuarter + $fullYear2027[$line] * $elevenMonths
}

function Get-TaxResult {
    param([decimal]$Profit, [decimal]$Losses, [decimal]$Rate, [decimal]$UsageLimit)

    if ($Profit -le 0) {
        return @{ CashTax = [decimal]0; Losses = $Losses - $Profit }
    }
    $lossesUsed = [math]::Min($Losses, ($Profit * $UsageLimit))
    return @{ CashTax = ($Profit - $lossesUsed) * $Rate; Losses = $Losses - $lossesUsed }
}

function Get-TaxAssetValue {
    param(
        [decimal]$USProfit, [decimal]$UKProfit,
        [decimal]$USLosses, [decimal]$UKLosses,
        [decimal]$Growth, [decimal]$DiscountRate, [decimal]$DiscountFactor
    )

    # The recurring terminal value is fully taxed. Capitalize only the finite
    # benefit of the carryforwards unused at P10, on the same tax and growth basis.
    $presentValue = [decimal]0
    for ($year = 11; $year -le 210; $year++) {
        $hasUSShield = $USLosses -gt 0 -and $USProfit -gt 0
        $hasUKShield = $UKLosses -gt 0 -and $UKProfit -gt 0
        if (-not ($hasUSShield -or $hasUKShield)) {
            return $presentValue
        }
        $DiscountFactor *= [decimal]1 + $DiscountRate
        $us = Get-TaxResult -Profit $USProfit -Losses $USLosses -Rate $usTaxRate -UsageLimit $usLossUsageLimit
        $uk = Get-TaxResult -Profit $UKProfit -Losses $UKLosses -Rate $ukTaxRate -UsageLimit $ukLossUsageLimit
        $USLosses = $us.Losses
        $UKLosses = $uk.Losses
        $regularTax = [math]::Max($minimumCashTax, ([math]::Max([decimal]0, $USProfit) * $usTaxRate + [math]::Max([decimal]0, $UKProfit) * $ukTaxRate))
        $reducedTax = [math]::Max($minimumCashTax, ($us.CashTax + $uk.CashTax))
        $presentValue += ($regularTax - $reducedTax) / $DiscountFactor
        $USProfit *= [decimal]1 + $Growth
        $UKProfit *= [decimal]1 + $Growth
    }
    throw 'The forecast tax asset did not run off within 200 periods.'
}

function Get-Valuation {
    param([string]$Id, [decimal]$DiscountRate, [decimal]$DebtShare, [switch]$Freeze)

    $scenario = $scenarios[$Id]
    $debt = $initialDebt
    $ownerEquity = $initialEquity
    $netAssets = $initialDepreciableAssets
    $workingCapital = $initialWorkingCapital
    $usLosses = $openingUsLosses
    $ukLosses = $openingUkLosses
    $factor = [decimal]1
    $explicitPV = [decimal]0
    $cumulativeOwnerCash = [decimal]0
    $peakOwnerFunding = [decimal]0
    $forecast = [System.Collections.Generic.List[object]]::new()
    foreach ($year in 1..10) {
        $parameters = $firstYear
        $index = $year - 2
        if ($year -gt 1) {
            $parameters = @{
                Access = [decimal]$scenario.AccessUnits[$index] * [decimal]$scenario.AccessPrice[$index]
                Hardware = [decimal]$scenario.Systems[$index] * [decimal]$scenario.SystemPrice[$index]
                Software = [decimal]$scenario.SoftwareUnits[$index] * [decimal]$scenario.SoftwarePrice[$index]
                CustomerLease = [decimal]0
            }
            foreach ($line in @('AccessMargin', 'SystemMargin', 'SoftwareMargin', 'Research', 'Selling', 'Admin', 'SBC', 'Capex', 'DA', 'WCRatio')) {
                $parameters[$line] = [decimal]$scenario[$line][$index]
            }
            $parameters.OtherInvestment = ($parameters.Access + $parameters.Hardware + $parameters.Software) * $scenario.OtherRatio
        }
        $revenue = $parameters.Access + $parameters.Hardware + $parameters.Software
        $grossProfit = $parameters.Access * $parameters.AccessMargin + $parameters.Hardware * $parameters.SystemMargin + $parameters.Software * $parameters.SoftwareMargin
        $operatingIncome = $grossProfit - $parameters.Research - $parameters.Selling - $parameters.Admin
        $capex = $parameters.Capex
        $da = $parameters.DA
        $wcRatio = $parameters.WCRatio
        if ($Freeze -and $year -gt $preFadeYear) {
            $reference = $forecast[$preFadeYear - 1]
            $operatingIncome = $revenue * $reference.OperatingMargin
            $capex = $revenue * $reference.Capex / $reference.Revenue
            $da = $revenue * $reference.DA / $reference.Revenue
            $wcRatio = $reference.WCRatio
        }
        $interest = $debt * $debtRate
        $usTax = Get-TaxResult -Profit ($operatingIncome * $usProfitShare - $interest) -Losses $usLosses -Rate $usTaxRate -UsageLimit $usLossUsageLimit
        $ukTax = Get-TaxResult -Profit ($operatingIncome * ([decimal]1 - $usProfitShare)) -Losses $ukLosses -Rate $ukTaxRate -UsageLimit $ukLossUsageLimit
        $usLosses = $usTax.Losses
        $ukLosses = $ukTax.Losses
        $cashTax = [math]::Max($minimumCashTax, ($usTax.CashTax + $ukTax.CashTax))
        $netIncome = $operatingIncome - $interest - $cashTax
        $endWorkingCapital = $revenue * $wcRatio + $parameters.CustomerLease
        $workingCapitalInvestment = $endWorkingCapital - $workingCapital
        $workingCapital = $endWorkingCapital
        $investment = $capex - $da + $workingCapitalInvestment + $parameters.OtherInvestment
        $borrowing = $investment * $DebtShare
        $debt += $borrowing
        $ownerCash = $netIncome - $investment + $borrowing
        $netAssets += $capex - $da + $parameters.OtherInvestment
        $ownerEquity += $netIncome - $ownerCash
        $capital = $fixedOperatingCapital + $netAssets + $workingCapital
        $residual = $capital - $debt - $ownerEquity
        if ([math]::Abs([decimal]$residual) -gt [decimal]0.000001 -or $netAssets -lt 0 -or $debt -lt 0) {
            throw "Invalid balance sheet for $Id year $year. Residual $residual."
        }
        $factor *= [decimal]1 + $DiscountRate
        $explicitPV += $ownerCash / $factor
        $cumulativeOwnerCash += $ownerCash
        $peakOwnerFunding = [math]::Max($peakOwnerFunding, (-$cumulativeOwnerCash))
        $forecast.Add([pscustomobject]@{
            Year = $year; End = $valuationDate.AddYears($year); Revenue = $revenue
            Access = $parameters.Access; Hardware = $parameters.Hardware; Software = $parameters.Software
            Gross = $grossProfit; Research = $parameters.Research; Selling = $parameters.Selling
            Admin = $parameters.Admin; SBC = $parameters.SBC; EBIT = $operatingIncome
            OperatingMargin = $operatingIncome / $revenue; Interest = $interest; Tax = $cashTax
            NI = $netIncome; DA = $da; Capex = $capex; WCI = $workingCapitalInvestment
            Other = $parameters.OtherInvestment; NetInvestment = $investment
            Borrowing = $borrowing; OCF = $ownerCash; NWC = $workingCapital; WCRatio = $wcRatio
            NetAssets = $netAssets; Capital = $capital; Debt = $debt; Equity = $ownerEquity
            USLosses = $usLosses; UKLosses = $ukLosses
        })
    }

    $returnOnNewCapital = $DiscountRate
    if ($Id -eq 'U') {
        $returnOnNewCapital = $protectedReturn
    }
    $growth = $scenario.Growth
    $last = $forecast[9]
    $nextRevenue = $last.Revenue * ([decimal]1 + $growth)
    $nextEbit = $nextRevenue * $last.OperatingMargin
    $nextNopat = $nextEbit * ([decimal]1 - $statutoryTax)
    $nextInterest = $debt * $debtRate
    $nextNetIncome = $nextNopat - $nextInterest * ([decimal]1 - $usTaxRate)
    $reinvestmentShare = $growth / $returnOnNewCapital
    $nextInvestment = $reinvestmentShare * $nextNopat
    $nextBorrowing = $DebtShare * $nextInvestment
    $nextDA = $last.DA * ([decimal]1 + $growth)
    $nextOther = $last.Other * ([decimal]1 + $growth)
    $nextWCI = $last.NWC * $growth
    $nextCapex = $nextInvestment + $nextDA - $nextOther - $nextWCI
    $nextCash = $nextNetIncome - $nextInvestment + $nextBorrowing
    $terminal = $nextCash / ($DiscountRate - $growth)
    $terminalPV = $terminal / $factor
    $taxAsset = Get-TaxAssetValue -USProfit ($nextEbit * $usProfitShare - $nextInterest) `
        -UKProfit ($nextEbit * ([decimal]1 - $usProfitShare)) -USLosses $usLosses -UKLosses $ukLosses `
        -Growth $growth -DiscountRate $DiscountRate -DiscountFactor $factor
    $unfloored = ($explicitPV + $terminalPV + $excessCash + $taxAsset) / $shares
    return [pscustomobject]@{
        Id = $Id; Growth = $growth; Return = $returnOnNewCapital; ReinvestShare = $reinvestmentShare
        Forecast = $forecast; ExplicitPV = $explicitPV; Terminal = $terminal; TerminalPV = $terminalPV
        TaxAsset = $taxAsset; WithoutTaxAsset = ($explicitPV + $terminalPV + $excessCash) / $shares
        NextRevenue = $nextRevenue; NextEbit = $nextEbit; NextNopat = $nextNopat
        NextInterest = $nextInterest; NextNetIncome = $nextNetIncome; NextInvestment = $nextInvestment
        NextBorrowing = $nextBorrowing; NextCash = $nextCash; Unfloored = $unfloored
        NextCapex = $nextCapex; NextDA = $nextDA; NextOther = $nextOther; NextWCI = $nextWCI
        PeakOwnerFunding = $peakOwnerFunding
        Floored = [math]::Max([decimal]0, $unfloored)
        Growth10 = $last.Revenue / $forecast[8].Revenue - [decimal]1
        Gap5 = $forecast[4].Revenue / $scenario.Weigh5 - [decimal]1
        Gap10 = $last.Revenue / $scenario.Weigh10 - [decimal]1
    }
}

function Format-Line {
    param([object[]]$Values, [string]$Format = '0.0')

    $columns = foreach ($value in $Values) {
        if ($value -is [decimal]) {
            $value.ToString($Format, [Globalization.CultureInfo]::InvariantCulture)
        } else {
            [string]$value
        }
    }
    return '| ' + ($columns -join ' | ') + ' |'
}

Write-Output "r=$rate, L=$leverage, September invested capital=$septemberCapital, fixed net operating assets=$fixedOperatingCapital"
Write-Output "Oct--Nov cash use=$(($thirdQuarterCashUse + $thirdQuarterCapex)*$elapsedQuarter), valuation cash=$cashAtValuation, excess cash=$excessCash"
Write-Output "Opening depreciable assets=$initialDepreciableAssets, NWC=$initialWorkingCapital, operating capital=$initialCapital, debt=$initialDebt, equity=$initialEquity"
Write-Output "Q4 revenue=$quarter4Revenue, US/UK blended statutory tax=$statutoryTax"
$licensePaymentFactor = [decimal]1
$licensePaymentPV = [decimal]0
foreach ($year in 1..$remainingLicensePayments) {
    $licensePaymentFactor *= [decimal]1 + $debtRate
    $licensePaymentPV += $annualLicensePayment / $licensePaymentFactor
}
Write-Output "PV at the financing rate of the remaining scheduled license payments=$licensePaymentPV"
foreach ($period in $history) {
    $invested = $period.Equity + $period.Debt - ($period.Cash - $minimumCash)
    Write-Output "$($period.Period) invested capital=$invested, NOPAT/ending capital=$($period.EBIT/$invested)"
}
Write-Output "TTM normalized ROIC=$(($ttmGaapEbit + $ipoStockCompensation)/$septemberCapital), GAAP ROIC=$($ttmGaapEbit/$septemberCapital)"
$cadenceCapital = $cadence2025.Equity + $cadence2025.Debt - $cadence2025.Cash
Write-Output "Cadence FY25 invested capital=$cadenceCapital, statutory-rate NOPAT/ending capital=$($cadence2025.EBIT*([decimal]1-$statutoryTax)/$cadenceCapital)"
$totalProbability = $failure.Probability
$weightedValue = [decimal]0
foreach ($id in $scenarios.Keys) {
    $base = Get-Valuation -Id $id -DiscountRate $rate -DebtShare $leverage
    $lowerRate = Get-Valuation -Id $id -DiscountRate ($rate - $rateSensitivity) -DebtShare $leverage
    $higherRate = Get-Valuation -Id $id -DiscountRate ($rate + $rateSensitivity) -DebtShare $leverage
    $noBorrowing = Get-Valuation -Id $id -DiscountRate $rate -DebtShare 0
    $frozen = Get-Valuation -Id $id -DiscountRate $rate -DebtShare $leverage -Freeze
    $totalProbability += $scenarios[$id].Probability
    $weightedValue += $scenarios[$id].Probability * $base.Floored
    Write-Output ""
    Write-Output "Outcome $id $($scenarios[$id].Name)"
    Write-Output (Format-Line @('Model P5, P10 and gaps (%)', $base.Forecast[4].Revenue, $base.Forecast[9].Revenue, ($base.Gap5*100), ($base.Gap10*100)))
    Write-Output (Format-Line @('Operating margin P8, P10; growth P10, g, R, reinvested (%)', ($base.Forecast[7].OperatingMargin*100), ($base.Forecast[9].OperatingMargin*100), ($base.Growth10*100), ($base.Growth*100), ($base.Return*100), ($base.ReinvestShare*100)) '0.00')
    Write-Output (Format-Line @('P11 revenue, EBIT, NOPAT, interest, NI, net investment, borrowing, owner cash', $base.NextRevenue, $base.NextEbit, $base.NextNopat, $base.NextInterest, $base.NextNetIncome, $base.NextInvestment, $base.NextBorrowing, $base.NextCash) '0.00')
    Write-Output (Format-Line @('P11 DA, implied capex, WC investment, other; peak cumulative owner funding', $base.NextDA, $base.NextCapex, $base.NextWCI, $base.NextOther, $base.PeakOwnerFunding) '0.00')
    Write-Output (Format-Line @('Explicit PV, terminal, terminal PV, unfloored/share, floored/share', $base.ExplicitPV, $base.Terminal, $base.TerminalPV, $base.Unfloored, $base.Floored) '0.000')
    Write-Output (Format-Line @('Finite tax asset PV and raw value/share without asset', $base.TaxAsset, $base.WithoutTaxAsset) '0.000')
    Write-Output (Format-Line @('Floored sensitivities: lower, higher, zero borrowing, P8 ratios', $lowerRate.Floored, $higherRate.Floored, $noBorrowing.Floored, $frozen.Floored) '0.000')
    Write-Output (Format-Line @('Raw sensitivities: lower, higher, zero borrowing, P8 ratios', $lowerRate.Unfloored, $higherRate.Unfloored, $noBorrowing.Unfloored, $frozen.Unfloored) '0.000')
    Write-Output (Format-Line @('P10 unused US and UK losses', $base.Forecast[9].USLosses, $base.Forecast[9].UKLosses))
    if (-not $Compact) {
        Write-Output '| P | Access | Systems | Software | Revenue | Gross | R&D | Sales | G&A | SBC in costs | EBIT | EBIT % | Interest | Tax | NI |'
        foreach ($row in $base.Forecast) {
            Write-Output (Format-Line @($row.Year, $row.Access, $row.Hardware, $row.Software, $row.Revenue, $row.Gross, $row.Research, $row.Selling, $row.Admin, $row.SBC, $row.EBIT, ($row.OperatingMargin*100), $row.Interest, $row.Tax, $row.NI))
        }
        Write-Output '| P | D&A | Capex | WC investment | Other | Net investment | Borrowing | Owner cash | NWC | Net depreciable assets | Capital | Debt | Operating equity |'
        foreach ($row in $base.Forecast) {
            Write-Output (Format-Line @($row.Year, $row.DA, $row.Capex, $row.WCI, $row.Other, $row.NetInvestment, $row.Borrowing, $row.OCF, $row.NWC, $row.NetAssets, $row.Capital, $row.Debt, $row.Equity))
        }
    }
}

$unflooredRecovery = $failure.Cash + $failure.OtherProceeds - $failure.FinancingClaims - $failure.OperatingClaimsAndCosts
$failureFactor = [decimal]1
foreach ($year in 1..$failure.Year) {
    $failureFactor *= [decimal]1 + $rate
}
$failureBeforeFloor = $unflooredRecovery / $failureFactor / $shares
$failureValue = [math]::Max([decimal]0, $failureBeforeFloor)
$weightedValue += $failure.Probability * $failureValue
if ($totalProbability -ne [decimal]1) {
    throw "Probabilities sum to $totalProbability."
}
Write-Output "F recovery pool=$unflooredRecovery, before floor/share=$failureBeforeFloor, floored/share=$failureValue"
Write-Output "Probabilities sum to $totalProbability. Weighed per share=$weightedValue"
