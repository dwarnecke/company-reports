$ErrorActionPreference = 'Stop'

# USD millions, millions of shares, and millions of vaccine indication-dose equivalents.
# Intismeran courses are in thousands. Prices are in USD.
$valuationDate = [datetime]'2026-12-01'
$treasury = [decimal]0.0506
$equityRiskPremium = [decimal]0.0462
$discountRate = $treasury + $equityRiskPremium
$terminalGrowth = [decimal]0.025
$shares = [decimal]428.620975
$operatingCash = [decimal]600
$federalRate = [decimal]0.21
$otherTaxRate = [decimal]0.04
$lossCreationShare = [decimal]0.75
$nolUseLimit = [decimal]0.80
$startNol = [decimal]5200
$startFederalCredits = [decimal]75
$lastCreditPeriod = 7
$referenceTermRate = [decimal]0.0848
$leaseInterest = [decimal]1
$firstDrawLimit = [decimal]400
$secondDrawLimit = [decimal]500
$commitmentRates = @(0.005, 0.010, 0.015)
$termMaturityPeriod = 5
$convertMaturityPeriod = 6
$convertRefinanceYearFraction = [decimal]0.75
$refinanceFeeRate = [decimal]0.01
$preFadePeriod = 8

# Q3 2026 10-Q balance sheet and notes 8-11.
$reportedEquity = [decimal]6837
$reportedCashAndInvestments = [decimal]7976
$carryingTermAndNotes = [decimal]3549
$termPrincipal = [decimal]600
$convertPrincipal = [decimal]3000
$septemberFinanceLeases = [decimal]27
$interestReceivable = [decimal]45
$quotedEquityInvestments = [decimal]2
$netLegacyTaxClaim = [decimal]258 - 161 - 40
$deferredTaxAsset = [decimal]82
$restrictedCash = [decimal]1
$septemberWorkingAssets = [decimal]1367 + 313 + 408 + 69 + 87
$septemberWorkingLiabilities = [decimal]259 + 1395 + 268 + 56 + 139
$septemberDepreciableAssets = [decimal]2036 + 102
$otherNetFixedOperatingAssets = [decimal]52 + (687 - 653) + (43 - 2 - 1 - 27)

# FY2026 guidance midpoint rounded to USD millions, Q3 YTD actuals, and stub assumptions.
$fiscal2026Revenue = [decimal]2333
$fiscal2026CostOfSales = [decimal]1700
$fiscal2026RD = [decimal]2700
$fiscal2026SGA = [decimal]1000
$fiscal2026Capex = [decimal]200
$nineMonthRevenue = [decimal]1847
$nineMonthCostOfSales = [decimal]1366
$nineMonthRD = [decimal]1883
$nineMonthSGA = [decimal]671
$nineMonthCapex = [decimal]146
$decemberProductRevenue = [decimal]125
$decemberOtherRevenue = [decimal]12
$decemberCostOfSales = [decimal]110
$decemberDA = [decimal]23
$decemberSBC = [decimal]40
$decemberCashTaxes = [decimal]4
$decemberInterestPaid = [decimal]4
$decemberInterestReceived = [decimal]21
$decemberLeasePaydown = [decimal]4
$decemberWorkingCapitalRelease = [decimal]381
$priorStubDA = [decimal]45
$priorStubTaxes = [decimal]8
$priorStubInterestPaid = [decimal]10
$priorStubInterestReceived = [decimal]42
$priorStubLeasePaydown = [decimal]5
$priorStubWorkingCapitalRelease = [decimal]795

# Operating inputs for January-November 2027, plus estimated early launch courses.
$firstElevenMonthsVaccineDoses = [decimal]42.5
$firstElevenMonthsVaccinePrice = [decimal]56
$firstElevenMonthsOtherRevenue = [decimal]175
$firstElevenMonthsVaccineCost = [decimal]885
$firstElevenMonthsRD = [decimal]2525
$firstElevenMonthsSGA = [decimal]950
$firstElevenMonthsDA = [decimal]217
$firstElevenMonthsSBC = [decimal]430
$firstElevenMonthsCapex = [decimal]205
$firstElevenMonthsCashTaxes = [decimal]31
$earlyOncologyCapex = [decimal]25
$intismeranNetPrice = [decimal]170000
$revenueAttribution = [decimal]0.50
$oncologyNetWorkingCapitalRate = [decimal]0.12

# Index zero is period 1. Period 1 ratios and operating costs are derived from stubs below.
$core = @{
    Doses = @(0, 47, 49, 50, 51, 50, 48, 45.3, 44, 45)
    Price = @(56, 56, 56, 56, 56, 56, 55, 55, 55, 55)
    OtherRevenue = @(0, 190, 190, 190, 190, 170, 168, 167.5, 167.5, 175)
    GM = @(0, 0.650, 0.660, 0.665, 0.660, 0.650, 0.640, 0.625, 0.615, 0.605)
    Nwc = @(-0.270,-0.270,-0.260,-0.250,-0.240,-0.230,-0.210,-0.200,-0.200,-0.200)
}
$erosion = @{
    Doses = @(0, 42.5, 40, 36.7, 33, 31, 25, 22.5, 22.5, 23)
    Price = @(56, 55, 55, 55, 55, 55, 55, 55, 55, 55)
    OtherRevenue = @(0, 165, 150, 155, 150, 115, 130, 110, 100, 100)
    GM = @(0, 0.605, 0.580, 0.560, 0.545, 0.525, 0.500, 0.510, 0.520, 0.520)
    Nwc = @(-0.270,-0.250,-0.220,-0.180,-0.150,-0.120,-0.080,-0.060,-0.057,-0.055)
}
$melanomaCourses = @(0.4, 3.8, 9, 13.5, 17.5, 19.5, 21.5, 22.5, 23.4, 24)
$lungCourses = @(0, 0, 0, 0, 8.5, 19, 31, 39, 42.2, 44)
$melanomaMargin = @(0.31, 0.46, 0.54, 0.59, 0.62, 0.63, 0.63, 0.615, 0.605, 0.60)
$lungMargin = @(0, 0, 0, 0, 0.48, 0.55, 0.60, 0.63, 0.63, 0.625)
$noCourses = @(0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
$cases = [ordered]@{
    A = @{
        Probability = 0.30; Respiratory = $core; Melanoma = $melanomaCourses; Lung = $lungCourses
        RD = @(0, 2800, 2780, 2750, 2640, 2375, 2160, 2070, 2120, 2200)
        SGA = @(0, 1080, 1120, 1150, 1210, 1300, 1350, 1320, 1450, 1500)
        SBC = @(0, 480, 485, 490, 500, 510, 520, 535, 550, 565)
        DA = @(0, 245, 265, 285, 310, 335, 350, 360, 370, 380)
        Capex = @(0, 310, 390, 450, 525, 600, 660, 690, 665, 625)
        OtherInvestment = @(10, 20, 25, 35, 55, 40, 35, 25, 25, 20)
        TaxFloor = @(35, 32, 28, 26, 24, 22, 20, 20, 20, 20)
        RefiTermRate = 0.080; RefiNoteRate = 0.0725; TermPaydown = 0; NotePaydown = 0; Claim = 0; CanDraw = $true
    }
    B = @{
        Probability = 0.35; Respiratory = $core; Melanoma = $melanomaCourses; Lung = $noCourses
        RD = @(0, 2420, 2120, 1850, 1530, 1340, 1280, 1130, 1160, 1190)
        SGA = @(0, 1080, 1090, 1050, 1000, 970, 950, 910, 925, 945)
        SBC = @(0, 450, 420, 390, 360, 330, 320, 310, 315, 320)
        DA = @(0, 243, 250, 255, 255, 245, 231, 220, 215, 215)
        Capex = @(0, 285, 320, 360, 365, 355, 345, 350, 345, 340)
        OtherInvestment = @(10, 15, 25, 30, 25, 20, 15, 15, 10, 10)
        TaxFloor = @(35, 32, 28, 26, 24, 22, 20, 20, 20, 20)
        RefiTermRate = 0.085; RefiNoteRate = 0.0775; TermPaydown = 0; NotePaydown = 0; Claim = 0; CanDraw = $true
    }
    C = @{
        Probability = 0.20; Respiratory = $core; Melanoma = $noCourses; Lung = $noCourses
        RD = @(0, 1820, 1200, 840, 750, 685, 640, 600, 625, 650)
        SGA = @(0, 910, 770, 670, 625, 600, 560, 535, 540, 555)
        SBC = @(0, 380, 305, 250, 225, 210, 200, 195, 195, 195)
        DA = @(0, 220, 205, 185, 175, 160, 150, 145, 142, 140)
        Capex = @(0, 175, 175, 185, 195, 200, 205, 210, 212, 215)
        OtherInvestment = @(5, 5, 10, 12, 10, 8, 8, 6, 6, 5)
        TaxFloor = @(35, 30, 25, 20, 17, 15, 15, 15, 15, 15)
        RefiTermRate = 0.090; RefiNoteRate = 0.0825; TermPaydown = 0; NotePaydown = 1500; Claim = 0; CanDraw = $true
    }
    D = @{
        Probability = 0.10; Respiratory = $erosion; Melanoma = $noCourses; Lung = $noCourses
        RD = @(0, 1800, 1150, 700, 520, 455, 420, 345, 365, 370)
        SGA = @(0, 905, 715, 545, 460, 400, 325, 260, 265, 270)
        SBC = @(0, 350, 270, 200, 170, 145, 130, 120, 120, 120)
        DA = @(0, 218, 190, 150, 115, 90, 68, 58, 51, 50)
        Capex = @(0, 160, 110, 88, 80, 70, 60, 60, 62, 65)
        OtherInvestment = @(0, 0, -120, 0, -90, 0, -70, 0, 0, 0)
        TaxFloor = @(35, 27, 20, 16, 12, 10, 10, 10, 10, 10)
        RefiTermRate = 0.095; RefiNoteRate = 0.10; TermPaydown = 200; NotePaydown = 3000; Claim = 1300; CanDraw = $false
    }
}

# Recovery assumptions in the period-5 distressed asset realization.
$recovery = @{
    Probability = [decimal]0.05; Period = 5; Cash = [decimal]600; SaleableAssets = [decimal]900
    NetWorkingRealizations = [decimal]200; PriorityAndWindDownClaims = [decimal]250; LitigationClaim = [decimal]1300
}

# Historical operating return comparison. Debt is carrying debt plus finance leases.
$history = [ordered]@{
    '2021' = @{ Equity = 14145; Borrowing = 764; FinancialAssets = 17570; EBIT = 13296 }
    '2022' = @{ Equity = 19123; Borrowing = 1073; FinancialAssets = 18220; EBIT = 9420 }
    '2023' = @{ Equity = 13854; Borrowing = 575; FinancialAssets = 13281; EBIT = -4239 }
    '2024' = @{ Equity = 10901; Borrowing = 62; FinancialAssets = 9519; EBIT = -3945 }
    '2025' = @{ Equity = 8650; Borrowing = 635; FinancialAssets = 8135; EBIT = -3074 }
}

function Get-DiscountDenominator([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Periods; $year++) { $factor *= [decimal]1 + $Rate }
    return $factor
}

if ([decimal]121 / (Get-DiscountDenominator 0.10 2) -ne [decimal]100) {
    throw 'Discounting test failed.'
}

$q4Revenue = $fiscal2026Revenue - $nineMonthRevenue
$q4CostOfSales = $fiscal2026CostOfSales - $nineMonthCostOfSales
$q4RD = $fiscal2026RD - $nineMonthRD
$q4SGA = $fiscal2026SGA - $nineMonthSGA
$q4Capex = $fiscal2026Capex - $nineMonthCapex
$decemberRevenue = $decemberProductRevenue + $decemberOtherRevenue
$decemberRD = $q4RD / 3
$decemberSGA = $q4SGA / 3
$decemberCapex = $q4Capex / 3
$decemberEBIT = $decemberRevenue - $decemberCostOfSales - $decemberRD - $decemberSGA
$priorStubEBIT = $q4Revenue - $q4CostOfSales - $q4RD - $q4SGA - $decemberEBIT
$priorStubCapex = $q4Capex - $decemberCapex
$priorStubCashMovement = $priorStubEBIT + $priorStubDA - $priorStubCapex - $priorStubTaxes - $priorStubInterestPaid +
    $priorStubInterestReceived + $priorStubWorkingCapitalRelease - $priorStubLeasePaydown
$decemberCashMovement = $decemberEBIT + $decemberDA - $decemberCapex - $decemberCashTaxes - $decemberInterestPaid +
    $decemberInterestReceived + $decemberWorkingCapitalRelease - $decemberLeasePaydown
$valuationCashAndInvestments = $reportedCashAndInvestments + $priorStubCashMovement
$septemberExcessAssets = $reportedCashAndInvestments - $operatingCash + $interestReceivable + $quotedEquityInvestments - $netLegacyTaxClaim
$excessAssets = $septemberExcessAssets + $priorStubCashMovement
$septemberInvestedCapital = $reportedEquity + $carryingTermAndNotes + $septemberFinanceLeases - $septemberExcessAssets - $deferredTaxAsset - $restrictedCash
$septemberNwc = $septemberWorkingAssets - $septemberWorkingLiabilities
if ($septemberInvestedCapital -ne ($operatingCash + $septemberNwc + $septemberDepreciableAssets + $otherNetFixedOperatingAssets)) {
    throw 'Reported and reclassified invested capital differ.'
}
$rawDebtShare = ($termPrincipal + $convertPrincipal + $septemberFinanceLeases) / $septemberInvestedCapital
$openingLease = $septemberFinanceLeases - $priorStubLeasePaydown
$startNwc = $septemberNwc - $priorStubWorkingCapitalRelease
$startDepreciableAssets = $septemberDepreciableAssets + $priorStubCapex - $priorStubDA
$startCapital = $operatingCash + $startNwc + $startDepreciableAssets + $otherNetFixedOperatingAssets
$startCommonCapital = $startCapital - $termPrincipal - $convertPrincipal - $openingLease
$p1VaccineRevenue = $decemberRevenue + $firstElevenMonthsVaccineDoses * $firstElevenMonthsVaccinePrice + $firstElevenMonthsOtherRevenue
$p1VaccineCost = $decemberCostOfSales + $firstElevenMonthsVaccineCost
$p1RD = $decemberRD + $firstElevenMonthsRD
$p1SGA = $decemberSGA + $firstElevenMonthsSGA
$p1DA = $decemberDA + $firstElevenMonthsDA
$p1SBC = $decemberSBC + $firstElevenMonthsSBC
$p1Capex = $decemberCapex + $firstElevenMonthsCapex

function Get-FederalTax([decimal]$Pretax, [decimal]$Nol, [decimal]$Credit) {
    $taxable = [math]::Max([decimal]0, $Pretax)
    $used = [math]::Min($Nol, $taxable * $nolUseLimit)
    $federal = ($taxable - $used) * $federalRate
    $creditUsed = [math]::Min($Credit, $federal * [decimal]0.50)
    return @{
        Tax = $federal - $creditUsed
        Nol = $Nol - $used + [math]::Max([decimal]0, -$Pretax) * $lossCreationShare
        Credit = $Credit - $creditUsed
    }
}

function Get-CaseValue([string]$Id, [decimal]$Rate, [bool]$NoNewBorrowing, [bool]$HoldPreFade) {
    $case = $cases[$Id]
    $respiratory = $case.Respiratory
    $term = $termPrincipal
    $note = $convertPrincipal
    $lease = $openingLease
    $nwc = $startNwc
    $fixed = $startDepreciableAssets
    $common = $startCommonCapital
    $nol = $startNol
    $credit = $startFederalCredits
    $drawn = [decimal]0
    $pv = [decimal]0
    $discount = [decimal]1
    $cumulativeFunds = $excessAssets
    $fundingTrough = $excessAssets
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $melanomaRevenue = [decimal]$case.Melanoma[$index] * $intismeranNetPrice * $revenueAttribution / 1000
        $lungRevenue = [decimal]$case.Lung[$index] * $intismeranNetPrice * $revenueAttribution / 1000
        $rd = [decimal]$case.RD[$index]
        $sga = [decimal]$case.SGA[$index]
        $da = [decimal]$case.DA[$index]
        $sbc = [decimal]$case.SBC[$index]
        $capex = [decimal]$case.Capex[$index]
        $other = [decimal]$case.OtherInvestment[$index]
        $productSales = [decimal]$respiratory.Doses[$index] * [decimal]$respiratory.Price[$index]
        $otherRevenue = [decimal]$respiratory.OtherRevenue[$index]
        $respRevenue = $productSales + $otherRevenue
        $respProfit = $respRevenue * [decimal]$respiratory.GM[$index]
        if ($period -eq 1) {
            $productSales = $decemberProductRevenue + $firstElevenMonthsVaccineDoses * $firstElevenMonthsVaccinePrice
            $otherRevenue = $decemberOtherRevenue + $firstElevenMonthsOtherRevenue
            $respRevenue = $p1VaccineRevenue
            $respProfit = $p1VaccineRevenue - $p1VaccineCost
            $rd = $p1RD
            $sga = $p1SGA
            $da = $p1DA
            $sbc = $p1SBC
            $capex = $p1Capex
            if ($melanomaRevenue -gt 0) { $capex += $earlyOncologyCapex }
        }
        $oncologyRevenue = $melanomaRevenue + $lungRevenue
        $revenue = $respRevenue + $oncologyRevenue
        $gross = $respProfit + $melanomaRevenue * [decimal]$melanomaMargin[$index] + $lungRevenue * [decimal]$lungMargin[$index]
        $ebit = $gross - $rd - $sga
        $newNwc = $respRevenue * [decimal]$respiratory.Nwc[$index] + $oncologyRevenue * $oncologyNetWorkingCapitalRate
        if ($HoldPreFade -and $period -gt $preFadePeriod) {
            $anchor = $rows[$preFadePeriod - 1]
            $ebit = $revenue * $anchor.Margin
            $capex = $revenue * $anchor.Capex / $anchor.Revenue
            $da = $revenue * $anchor.DA / $anchor.Revenue
            $newNwc = $revenue * $anchor.Nwc / $anchor.Revenue
        }
        $nwcInvestment = $newNwc - $nwc
        $netInvestment = $capex - $da + $nwcInvestment + $other

        $fee = [decimal]0
        if ($period -le $commitmentRates.Count) {
            $fee = ($firstDrawLimit + $secondDrawLimit - $drawn) * [decimal]$commitmentRates[$index]
        }
        $termRate = $referenceTermRate
        if ($period -gt $termMaturityPeriod) { $termRate = [decimal]$case.RefiTermRate }
        $interest = $term * $termRate + $fee
        if ($period -eq $termMaturityPeriod) {
            $interest += ($term - $case.TermPaydown) * $refinanceFeeRate
        }
        if ($period -eq $convertMaturityPeriod) {
            $interest += ($note - $case.NotePaydown) * ([decimal]$case.RefiNoteRate * $convertRefinanceYearFraction + $refinanceFeeRate)
        }
        if ($period -gt $convertMaturityPeriod) { $interest += $note * [decimal]$case.RefiNoteRate }
        if ($period -eq 1) { $interest += $leaseInterest }
        $pretax = $ebit - $interest
        if ($period -gt $lastCreditPeriod) { $credit = [decimal]0 }
        $federal = Get-FederalTax $pretax $nol $credit
        $nol = $federal.Nol
        $credit = $federal.Credit
        $otherTaxes = [math]::Max([decimal]$case.TaxFloor[$index], $pretax * $otherTaxRate)
        if ($period -eq 1) { $otherTaxes = $decemberCashTaxes + $firstElevenMonthsCashTaxes }
        $tax = $federal.Tax + $otherTaxes
        $netIncome = $pretax - $tax

        $draw = [decimal]0
        if ($case.CanDraw -and -not $NoNewBorrowing -and $period -le $commitmentRates.Count) {
            $draw = [math]::Min($firstDrawLimit - $drawn, [math]::Max([decimal]0, $rawDebtShare * $netInvestment))
        }
        $drawn += $draw
        $termAmortization = [decimal]0
        $noteAmortization = [decimal]0
        if ($period -eq $termMaturityPeriod) { $termAmortization = [decimal]$case.TermPaydown }
        if ($period -eq $convertMaturityPeriod) { $noteAmortization = [decimal]$case.NotePaydown }
        $leaseAmortization = $lease
        $netBorrowing = $draw - $termAmortization - $noteAmortization - $leaseAmortization
        $term += $draw - $termAmortization
        $note -= $noteAmortization
        $lease -= $leaseAmortization
        $debt = $term + $note + $lease
        $claim = [decimal]0
        if ($period -eq 1) { $claim = [decimal]$case.Claim }
        $ownerCash = $netIncome - $netInvestment + $netBorrowing - $claim
        $discount *= [decimal]1 + $Rate
        $pvCash = $ownerCash / $discount
        $pv += $pvCash
        $cumulativeFunds += $ownerCash
        $fundingTrough = [math]::Min($fundingTrough, $cumulativeFunds)

        $fixed += $capex - $da + $other
        $nwc = $newNwc
        $operatingFixed = $fixed + $otherNetFixedOperatingAssets
        $common += $netIncome - $claim - $ownerCash
        $operatingCapital = $operatingCash + $operatingFixed + $nwc
        if ([math]::Abs($operatingCapital - $debt - $common) -gt [decimal]0.000001 -or $fixed -lt 0) {
            throw "Invalid operating balance sheet in outcome $Id period $period."
        }
        $rows.Add([pscustomobject][ordered]@{
            Period = $period; Product = $productSales; OtherRevenue = $otherRevenue; Melanoma = $melanomaRevenue; Lung = $lungRevenue
            Revenue = $revenue; Gross = $gross; RD = $rd; SGA = $sga; SBC = $sbc; EBIT = $ebit; Margin = $ebit / $revenue
            Interest = $interest; Taxes = $tax; NetIncome = $netIncome; DA = $da; Capex = $capex; NwcInvestment = $nwcInvestment
            OtherInvestment = $other; NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; Claim = $claim
            OwnerCash = $ownerCash; PvCash = $pvCash; Nwc = $nwc; Fixed = $operatingFixed; Debt = $debt; Common = $common
            OperatingCapital = $operatingCapital; Nol = $nol; Credit = $credit
        })
    }

    $last = $rows[$rows.Count - 1]
    $returnOnNewCapital = $Rate
    $reinvestmentShare = $terminalGrowth / $returnOnNewCapital
    $terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    $terminalEbit = $last.EBIT * (1 + $terminalGrowth)
    $terminalInterest = $term * [decimal]$case.RefiTermRate + $note * [decimal]$case.RefiNoteRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalOtherTax = [math]::Max([decimal]$case.TaxFloor[9] * (1 + $terminalGrowth), $terminalPretax * $otherTaxRate)
    $terminalTax = [math]::Max([decimal]0, $terminalPretax) * $federalRate + $terminalOtherTax
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalNopat = $terminalEbit * (1 - $federalRate - $otherTaxRate)
    $terminalInvestment = $terminalNopat * $reinvestmentShare
    $terminalNwcInvestment = $last.Nwc * $terminalGrowth
    $terminalDA = $last.DA * (1 + $terminalGrowth)
    $terminalOtherInvestment = $last.OtherInvestment * (1 + $terminalGrowth)
    $terminalCapex = $terminalInvestment + $terminalDA - $terminalNwcInvestment - $terminalOtherInvestment
    $terminalCash = $terminalNetIncome - $terminalInvestment
    $terminalValue = $terminalCash / ($Rate - $terminalGrowth)

    # Value the remaining finite NOL shield in the terminal outlook using the same rate.
    $shieldAtEnd = [decimal]0
    $taxDiscount = [decimal]1
    $shieldPretax = $terminalPretax
    $tailYears = 0
    while ($nol -gt 0 -and $shieldPretax -gt 0 -and $tailYears -lt 200) {
        $federal = Get-FederalTax $shieldPretax $nol 0
        $taxDiscount *= (1 + $Rate)
        $shieldAtEnd += ($shieldPretax * $federalRate - $federal.Tax) / $taxDiscount
        $nol = $federal.Nol
        $shieldPretax *= (1 + $terminalGrowth)
        $tailYears++
    }

    $pvTerminal = $terminalValue / $discount
    $pvShield = $shieldAtEnd / $discount
    $unfloored = ($pv + $pvTerminal + $pvShield + $excessAssets) / $shares
    return [pscustomobject][ordered]@{
        Id = $Id; Rows = $rows; PvYears = $pv; TermRevenue = $terminalRevenue; TermEbit = $terminalEbit
        TermInterest = $terminalInterest; TermTax = $terminalTax; TermIncome = $terminalNetIncome; TermNopat = $terminalNopat
        R = $returnOnNewCapital; ReinvestmentShare = $reinvestmentShare; TermInvestment = $terminalInvestment
        TermDA = $terminalDA; TermCapex = $terminalCapex; TermNwcInvestment = $terminalNwcInvestment; TermCash = $terminalCash
        TerminalValue = $terminalValue; PvTerminal = $pvTerminal; PvShield = $pvShield; TailYears = $tailYears
        Unfloored = $unfloored; Value = [math]::Max([decimal]0, $unfloored); TotalDrawn = $drawn; FundingTrough = $fundingTrough
    }
}

function Format-Cell([decimal]$Value, [int]$Digits = 0) {
    return $Value.ToString("F$Digits", [cultureinfo]::InvariantCulture)
}

function Write-ModelRow([object[]]$Values) {
    '| ' + ($Values -join ' | ') + ' |'
}

[pscustomobject][ordered]@{
    DiscountRate = $discountRate; TerminalGrowth = $terminalGrowth; SharesMillions = $shares
    SeptemberInvestedCapital = $septemberInvestedCapital; SeptemberGrossDebt = $termPrincipal + $convertPrincipal + $septemberFinanceLeases
    RawDebtShare = $rawDebtShare; SeptemberExcessAssets = $septemberExcessAssets
    PriorStubEBIT = $priorStubEBIT; PriorStubCashMovement = $priorStubCashMovement; ValuationCashAndInvestments = $valuationCashAndInvestments
    DecemberEBIT = $decemberEBIT; DecemberCashMovement = $decemberCashMovement
    DecemberEndCashAndInvestments = $valuationCashAndInvestments + $decemberCashMovement
    ExcessAssets = $excessAssets; OpeningWorkingCapital = $startNwc; OpeningNetFixed = $startDepreciableAssets + $otherNetFixedOperatingAssets
    OpeningInvestedCapital = $startCapital; OpeningDebt = $termPrincipal + $convertPrincipal + $openingLease; OpeningCommonCapital = $startCommonCapital
} | Format-List

$priorCapital = $null
foreach ($year in $history.Keys) {
    $historical = $history[$year]
    $capital = [decimal]$historical.Equity + $historical.Borrowing - $historical.FinancialAssets + $operatingCash
    $normNopat = [decimal]$historical.EBIT - [math]::Max([decimal]0, [decimal]$historical.EBIT) * ($federalRate + $otherTaxRate)
    if ($null -ne $priorCapital -and $priorCapital -gt 0) {
        $return = Format-Cell (100 * $normNopat / (($priorCapital + $capital) / 2)) 1
    } else { $return = 'N/M' }
    Write-ModelRow @($year, $capital, $normNopat, $return)
    $priorCapital = $capital
}

$totalProbability = $recovery.Probability
$weightedValue = [decimal]0
$sensitivityRows = @()
foreach ($id in $cases.Keys) {
    $base = Get-CaseValue $id $discountRate $false $false
    $downRate = Get-CaseValue $id ($discountRate - [decimal]0.01) $false $false
    $upRate = Get-CaseValue $id ($discountRate + [decimal]0.01) $false $false
    $noNew = Get-CaseValue $id $discountRate $true $false
    $hold = Get-CaseValue $id $discountRate $false $true
    $totalProbability += [decimal]$cases[$id].Probability
    $weightedValue += [decimal]$cases[$id].Probability * $base.Value

    "Outcome $id - operations"
    foreach ($row in $base.Rows) {
        Write-ModelRow @($row.Period, (Format-Cell $row.Product), (Format-Cell $row.OtherRevenue),
            (Format-Cell $row.Melanoma), (Format-Cell $row.Lung), (Format-Cell $row.Revenue), (Format-Cell $row.Gross),
            (Format-Cell $row.RD), (Format-Cell $row.SGA), (Format-Cell $row.SBC), (Format-Cell $row.EBIT),
            (Format-Cell (100 * $row.Margin) 1), (Format-Cell $row.Interest), (Format-Cell $row.Taxes), (Format-Cell $row.NetIncome))
    }
    "Outcome $id - investment, funding and operating balance sheet"
    foreach ($row in $base.Rows) {
        Write-ModelRow @($row.Period, (Format-Cell $row.DA), (Format-Cell $row.Capex), (Format-Cell $row.NwcInvestment),
            (Format-Cell $row.OtherInvestment), (Format-Cell $row.NetBorrowing), (Format-Cell $row.Claim),
            (Format-Cell $row.OwnerCash), (Format-Cell $row.PvCash), (Format-Cell $row.Nwc), (Format-Cell $row.Fixed),
            (Format-Cell $row.Debt), (Format-Cell $row.Common))
    }
    "Outcome $id - terminal and valuation"
    Write-ModelRow @($id, (Format-Cell $base.TermRevenue), (Format-Cell $base.TermEbit), (Format-Cell $base.TermInterest),
        (Format-Cell $base.TermTax), (Format-Cell $base.TermIncome), (Format-Cell $base.TermNopat), (Format-Cell $base.TermInvestment),
        (Format-Cell $base.TermDA), (Format-Cell $base.TermCapex), (Format-Cell $base.TermNwcInvestment), (Format-Cell $base.TermCash),
        (Format-Cell $base.TerminalValue), (Format-Cell $base.PvYears), (Format-Cell $base.PvTerminal), (Format-Cell $base.PvShield),
        (Format-Cell $base.Unfloored 2), (Format-Cell $base.Value 2), (Format-Cell $base.TotalDrawn),
        (Format-Cell $base.FundingTrough), (Format-Cell $base.Rows[9].Nol), $base.TailYears)
    $sensitivityRows += Write-ModelRow @($id, (Format-Cell $downRate.Value 2), (Format-Cell $upRate.Value 2),
        (Format-Cell $noNew.Value 2), (Format-Cell $hold.Value 2))
}

if ($totalProbability -ne [decimal]1) { throw 'Scenario probabilities must sum to one.' }
$recoveryAssets = $recovery.Cash + $recovery.SaleableAssets + $recovery.NetWorkingRealizations
$recoveryClaims = $termPrincipal + $convertPrincipal + $recovery.PriorityAndWindDownClaims + $recovery.LitigationClaim
$recoveryUnfloored = ($recoveryAssets - $recoveryClaims) / (Get-DiscountDenominator $discountRate $recovery.Period) / $shares
$recoveryValue = [math]::Max([decimal]0, $recoveryUnfloored)
$weightedValue += $recovery.Probability * $recoveryValue
"E assets $recoveryAssets claims $recoveryClaims, unfloored per share $(Format-Cell $recoveryUnfloored 2), floored $(Format-Cell $recoveryValue 2)."
$sensitivityRows
"Probability-weighted value per share $(Format-Cell $weightedValue 2)."
