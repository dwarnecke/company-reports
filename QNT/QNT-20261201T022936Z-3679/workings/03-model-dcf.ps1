$ErrorActionPreference = 'Stop'

# USD millions unless indicated. Published Treasury 2026-11-30 and Damodaran 2026-12-01.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0462
$previousEquityPremium = [decimal]0.0441
$shares = [decimal]269.220709

# Quantinuum September and June 2026 Forms 10-Q: balance sheets, cash flows, Notes 7 and 9.
$reportedCash = [decimal]1936.114
$cashMinimum = [decimal]100
$cashTrapped = [decimal]0
$sepYtdCfoUse = [decimal]229.912
$junYtdCfoUse = [decimal]129.085
$sepYtdCapex = [decimal]64.705
$junYtdCapex = [decimal]39.177
$sepYtdDA = [decimal]27.868
$junYtdDA = [decimal]18.460
$elapsedQuarterMonths = [decimal]2
$monthsPerQuarter = [decimal]3
$monthsPerYear = [decimal]12
$accountsReceivable = [decimal]3.254
$dueFromRelated = [decimal]0.336
$inventory = [decimal]8.057
$otherCurrentAssets = [decimal]39.894
$otherNoncurrentAssets = [decimal]20.373
$operatingCurrentLiabilitiesReported = [decimal]79.953
$operatingOtherLiabilities = [decimal]0.605
$licenseCurrent = [decimal]4.607
$licenseNoncurrent = [decimal]55.345
$accruedFinancingInterest = [decimal]3.974
$operatingLeaseCurrent = [decimal]2.858
$operatingLeaseNoncurrent = [decimal]29.137
$operatingLeaseROU = [decimal]30.171
$ppAndE = [decimal]162.598
$finiteIntangibles = [decimal]101.027
$goodwill = [decimal]771.506
$legacyReceivable = [decimal]11.546
$legacyCollections = @(5.774, 5.772, 0, 0, 0, 0, 0, 0, 0, 0)
$forecastGrossOperatingPayablesShare = [decimal]0.12
$forecastExpenseAccrualShare = [decimal]0.14
$minimumCashIntensity = [decimal]0.06

# Period one includes December 2026 plus January-November 2027. Calendar 2027
# quantities/prices are the first entries; all subsequent entries are anniversary years.
$fy26GuidanceLow = [decimal]31
$fy26GuidanceHigh = [decimal]34
$nineMonthRevenue = [decimal]22.285
$q4OtherRevenue = [decimal]0.216
$q4AccessShare = [decimal]0.75
$periodOne2027OtherRevenue = [decimal]0.400
$periodTwoOtherRevenue = [decimal]0.1

# Historical accounts and tax attributes: 424B4 pp. F-6 to F-10 and annual Income Taxes note.
$fy24Assets = [decimal]1070.357
$fy25Assets = [decimal]1845.625
$fy24Cash = [decimal]172.343
$fy25Cash = [decimal]762.642
$fy24NondebtCurrentLiab = [decimal]30.850
$fy25CurrentLiab = [decimal]56.251
$fy25LicenseCurrent = [decimal]4.607
$fy24OtherOpLiab = [decimal]5.374
$fy25OtherOpLiab = [decimal]8.036
$fy24EBIT = [decimal]-152.754
$fy25EBIT = [decimal]-199.295
$ttmEBIT = [decimal]-830.446
$ttmIpoCatchup = [decimal]431.651
$openingLossDTA = [decimal]54.546
$domesticOtherTax = [decimal]0.24
$ukTax = [decimal]0.25
$ukShareOfLossDTA = [decimal]0.90
$ukLossLimit = [decimal]0.50
$usLossLimit = [decimal]0.80
$parentEligibleFraction = [decimal]0.16
$taxLeakage = [decimal]0.25
$vendorInstallment = [decimal]10
$vendorInstallmentsRemainingAtInception = 9
$refinancingRate = [decimal]0.09

# NVIDIA FY2026 10-K, consolidated statements; same 24% benchmark tax normalization.
$peerEBIT = [decimal]130387
$peerAssetsEnd = [decimal]206803
$peerAssetsStart = [decimal]111601
$protectedPlatformR = [decimal]0.15

# W5: no owner contributions, unpaid obligations are settled at the exit date.
$distressAnnualCashUse = @(340, 360, 355, 330, 280, 120)
$distressEquipmentBasis = [decimal]190
$distressEquipmentRecoveryRate = [decimal]0.35
$distressReceivablesRecovery = [decimal]23
$distressIPRecovery = [decimal]25
$distressLeaseExit = [decimal]28
$distressOtherOperatingClaims = [decimal]52
$distressProfessionalCosts = [decimal]25
$distressOtherContingencies = [decimal]5

# Product volumes are delivery equivalents, annual access billing equivalents and
# software contracting equivalents; they are not published customer or unit counts.
# GP percentages and functional operating expenses include stock compensation and D&A.
# PreFade is the last year before the final glide to sustained productivity and mix.
$scenarios = [ordered]@{
    W1 = @{
        Name = 'Protected Platform'; Probability = [decimal]0.15; G = [decimal]0.03; UK = [decimal]0.20; PreFade = 7
        Units = @(1, 2, 4, 8, 15, 25, 38, 49, 53, 54)
        ASP = @(16, 20, 23, 25, 25, 24, 23, 22, 21, 21)
        Access = @(125, 200, 330, 550, 880, 1260, 1680, 2050, 2260, 2360)
        Yield = @(.43, .55, .65, .80, .95, 1.05, 1.08, 1.08, 1.08, 1.085)
        Research = @(18, 25, 40, 65, 90, 125, 155, 175, 190, 195)
        HardwareGM = @(-2, 5, 12, 18, 23, 27, 29, 31, 32, 33)
        AccessGM = @(37, 46, 54, 60, 64, 67, 69, 70, 70, 70)
        ResearchGM = @(25, 30, 33, 36, 37, 38, 39, 40, 40, 40)
        RD = @(328, 366, 426, 490, 555, 615, 670, 700, 720, 735)
        Sales = @(55, 68, 81, 107, 150, 204, 267, 329, 365, 385)
        Admin = @(68, 69, 82, 99, 119, 146, 161, 172, 178, 183)
        SBC = @(95, 91, 84, 81, 89, 106, 127, 142, 152, 160)
        Capex = @(122, 165, 230, 310, 415, 500, 520, 500, 480, 474)
        DA = @(42, 60, 82, 112, 155, 210, 268, 320, 350, 380)
        Other = @(10, 20, 30, 45, 50, 45, 40, 38, 36, 35)
        Working = @(15, 16, 15, 14, 13, 13, 12, 12, 12, 12)
        CashFloor = @(100, 100, 100, 100, 100, 100, 100, 100, 100, 100)
    }
    W2 = @{
        Name = 'Competitive Compute'; Probability = [decimal]0.25; G = [decimal]0.025; UK = [decimal]0.20; PreFade = 7
        Units = @(1, 2, 3, 5, 8, 12, 17, 22, 24, 25)
        ASP = @(15, 17, 18, 19, 19, 18, 17, 16, 16, 16)
        Access = @(120, 177, 273, 400, 570, 740, 885, 990, 1050, 1080)
        Yield = @(.40, .46, .51, .60, .66, .70, .72, .73, .73, .73)
        Research = @(16, 24, 33, 46, 57, 66, 76, 84, 88, 92)
        HardwareGM = @(0, 5, 10, 13, 16, 19, 21, 23, 24, 25)
        AccessGM = @(35, 42, 48, 53, 57, 60, 62, 63, 64, 65)
        ResearchGM = @(25, 27, 29, 30, 32, 33, 34, 35, 35, 35)
        RD = @(315, 335, 360, 382, 384, 369, 345, 309, 283, 265)
        Sales = @(52, 57, 66, 77, 92, 107, 116, 119, 122, 125)
        Admin = @(66, 64, 70, 77, 83, 90, 93, 96, 100, 104)
        SBC = @(90, 83, 71, 64, 59, 55, 51, 49, 48, 48)
        Capex = @(107, 131, 158, 185, 207, 215, 205, 185, 170, 166)
        DA = @(40, 53, 69, 84, 102, 119, 135, 144, 147, 151)
        Other = @(8, 15, 20, 25, 20, 18, 15, 13, 12, 11)
        Working = @(17, 17, 16, 16, 15, 15, 15, 15, 15, 15)
        CashFloor = @(100, 100, 100, 100, 100, 100, 100, 100, 100, 100)
    }
    W3 = @{
        Name = 'Research Franchise'; Probability = [decimal]0.40; G = [decimal]0.02; UK = [decimal]0.15; PreFade = 7
        Units = @(1, 2, 2, 3, 3, 4, 4, 4, 4, 4)
        ASP = @(15, 14, 15, 14, 15, 14, 14.5, 15, 15.5, 16)
        Access = @(90, 110, 125, 144, 165, 180, 190, 200, 206, 209)
        Yield = @(.35, .37, .38, .39, .40, .41, .42, .43, .44, .45)
        Research = @(26, 30, 36, 42, 48, 55, 60, 62, 64, 66)
        HardwareGM = @(0, 8, 14, 18, 23, 28, 31, 32, 33, 34)
        AccessGM = @(36, 41, 46, 50, 54, 56, 58, 59, 60, 60)
        ResearchGM = @(27, 31, 35, 39, 43, 45, 46, 47, 47, 47)
        RD = @(277, 234, 167, 112, 80, 64, 58, 56, 54, 53)
        Sales = @(43, 39, 30, 24, 20, 18, 16, 15, 14, 14)
        Admin = @(52, 49, 41, 34, 29, 27, 25, 24, 23, 23)
        SBC = @(80, 59, 38, 24, 18, 14, 12, 11, 10, 10)
        Capex = @(93, 75, 56, 40, 32, 31, 31, 32, 32, 32)
        DA = @(38, 45, 49, 49, 44, 39, 34, 32, 31, 32)
        Other = @(4, 5, 5, 4, 4, 3, 3, 3, 3, 3)
        Working = @(18, 17, 16, 15, 15, 14, 14, 14, 14, 14)
        CashFloor = @(100, 90, 85, 75, 60, 55, 50, 50, 50, 50)
    }
    W4 = @{
        Name = 'Software Pivot'; Probability = [decimal]0.10; G = [decimal]0.025; UK = [decimal]0.35; PreFade = 7
        Units = @(.6, .4, .2, 0, 0, 0, 0, 0, 0, 0)
        ASP = @(15, 12, 10, 0, 0, 0, 0, 0, 0, 0)
        Access = @(110, 100, 80, 55, 43, 35, 30, 30, 30, 30)
        Yield = @(.28, .27, .26, .25, .25, .25, .25, .25, .25, .25)
        Research = @(18, 16, 13, 11, 10, 10, 10, 10, 10, 10)
        Software = @(60, 95, 140, 225, 315, 410, 495, 555, 580, 595)
        SoftwareYield = @(.15, .17, .19, .21, .23, .25, .26, .27, .28, .285)
        SoftwareGM = @(70, 74, 76, 79, 81, 82, 82, 82, 82, 82)
        HardwareGM = @(-6, -3, 0, 0, 0, 0, 0, 0, 0, 0)
        AccessGM = @(32, 40, 45, 51, 55, 57, 59, 60, 60, 60)
        ResearchGM = @(26, 29, 31, 33, 35, 35, 35, 35, 35, 35)
        RD = @(266, 168, 91, 62, 53, 48, 46, 46, 47, 48)
        Sales = @(43, 33, 25, 23, 24, 26, 28, 29, 30, 31)
        Admin = @(53, 47, 34, 29, 25, 24, 23, 24, 25, 26)
        SBC = @(73, 47, 29, 18, 13, 11, 10, 10, 10, 10)
        Capex = @(70, 40, 22, 13, 10, 11, 12, 14, 15, 16)
        DA = @(37, 41, 40, 36, 31, 26, 22, 19, 17, 16)
        Other = @(3, 6, 9, 10, 9, 8, 8, 8, 8, 8)
        Working = @(12, 12, 10, 10, 9, 9, 9, 9, 9, 9)
        CashFloor = @(100, 90, 75, 65, 55, 45, 40, 40, 40, 40)
    }
}
$distressProbability = [decimal]0.10

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($step = 0; $step -lt $Periods; $step++) { $factor *= 1 + $Rate }
    return $factor
}

if ([decimal]121 / (Get-DiscountFactor -Rate ([decimal]0.10) -Periods 2) -ne [decimal]100) {
    throw 'Known decimal discount calculation failed.'
}

$discountRate = $treasury + $equityPremium
$q3CfoUse = $sepYtdCfoUse - $junYtdCfoUse
$q3Capex = $sepYtdCapex - $junYtdCapex
$q3DA = $sepYtdDA - $junYtdDA
$elapsedQuarter = $elapsedQuarterMonths / $monthsPerQuarter
$elapsedCashUse = ($q3CfoUse + $q3Capex) * $elapsedQuarter
$valuationCash = $reportedCash - $elapsedCashUse
$excessAssets = $valuationCash - $cashMinimum - $cashTrapped
$openingDebt = $licenseCurrent + $licenseNoncurrent + $accruedFinancingInterest
$leaseLiability = $operatingLeaseCurrent + $operatingLeaseNoncurrent
$coreOperatingLiability = $operatingCurrentLiabilitiesReported - $licenseCurrent - $accruedFinancingInterest - $operatingLeaseCurrent + $operatingOtherLiabilities
$coreOperatingAssets = $accountsReceivable + $dueFromRelated + $inventory + $otherCurrentAssets + $otherNoncurrentAssets
$openingCoreWorking = $coreOperatingAssets - $coreOperatingLiability
$reportedDepreciableAssets = $ppAndE + $finiteIntangibles
$openingDepreciableAssets = $reportedDepreciableAssets + ($q3Capex - $q3DA) * $elapsedQuarter
$netLeaseAssets = $operatingLeaseROU - $leaseLiability
$reportedIC = $cashMinimum + $openingCoreWorking + $legacyReceivable + $reportedDepreciableAssets + $goodwill + $netLeaseAssets
$openingIC = $reportedIC + $openingDepreciableAssets - $reportedDepreciableAssets
$leverage = $openingDebt / $reportedIC
$openingUKLoss = $openingLossDTA * $ukShareOfLossDTA / $ukTax
$q4Revenue = ($fy26GuidanceLow + $fy26GuidanceHigh) / 2 - $nineMonthRevenue
$fy24IC = $fy24Assets - $fy24Cash + $cashMinimum - $fy24NondebtCurrentLiab - $fy24OtherOpLiab
$fy25IC = $fy25Assets - $fy25Cash + $cashMinimum - ($fy25CurrentLiab - $fy25LicenseCurrent) - $fy25OtherOpLiab
$peerAfterTaxReturnOnAssets = $peerEBIT * (1 - $domesticOtherTax) / (($peerAssetsEnd + $peerAssetsStart) / 2)
$licensePV = $vendorInstallment
for ($i = 1; $i -le $vendorInstallmentsRemainingAtInception; $i++) {
    $licensePV += $vendorInstallment / (Get-DiscountFactor $refinancingRate $i)
}

function Get-ScenarioValue {
    param([string]$Id, [hashtable]$InputPath, [decimal]$Rate, [bool]$NewBorrowing = $true, [bool]$HoldRatios = $false)

    $annual = [System.Collections.Generic.List[object]]::new()
    $cash = $cashMinimum
    $leaseReceivable = $legacyReceivable
    $coreWorking = $openingCoreWorking
    $fixed = $openingDepreciableAssets
    $debt = $openingDebt
    $equity = $openingIC - $debt
    $ukNOL = $openingUKLoss
    $usNOL = [decimal]0
    $pv = [decimal]0
    $discount = [decimal]1
    $normalTax = (1 - $InputPath.UK) * $domesticOtherTax + $InputPath.UK * $ukTax
    $peakDeficit = [decimal]0
    $accumulatedOwnerFlow = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $hardware = [decimal]$InputPath.Units[$i] * [decimal]$InputPath.ASP[$i]
        $access = [decimal]$InputPath.Access[$i] * [decimal]$InputPath.Yield[$i]
        $research = [decimal]$InputPath.Research[$i]
        $software = [decimal]0
        $softwareGross = [decimal]0
        if ($InputPath.ContainsKey('Software')) {
            $software = [decimal]$InputPath.Software[$i] * [decimal]$InputPath.SoftwareYield[$i]
        }
        $misc = [decimal]0
        if ($i -eq 0) {
            $monthShare = ($monthsPerYear - 1) / $monthsPerYear
            $hardware *= $monthShare
            $access = $access * $monthShare + ($q4Revenue - $q4OtherRevenue) * $q4AccessShare / $monthsPerQuarter
            $research = $research * $monthShare + ($q4Revenue - $q4OtherRevenue) * (1 - $q4AccessShare) / $monthsPerQuarter
            $software *= $monthShare
            $misc = $periodOne2027OtherRevenue * $monthShare + $q4OtherRevenue / $monthsPerQuarter
        }
        if ($i -eq 1) { $misc = $periodTwoOtherRevenue }
        if ($InputPath.ContainsKey('Software')) {
            $softwareGross = $software * [decimal]$InputPath.SoftwareGM[$i] / 100
        }
        $revenue = $hardware + $access + $research + $software + $misc
        $grossProfit = ($hardware * [decimal]$InputPath.HardwareGM[$i] + $access * [decimal]$InputPath.AccessGM[$i] + $research * [decimal]$InputPath.ResearchGM[$i]) / 100 + $softwareGross
        $rd = [decimal]$InputPath.RD[$i]
        $sales = [decimal]$InputPath.Sales[$i]
        $admin = [decimal]$InputPath.Admin[$i]
        $sbc = [decimal]$InputPath.SBC[$i]
        $capex = [decimal]$InputPath.Capex[$i]
        $da = [decimal]$InputPath.DA[$i]
        $other = [decimal]$InputPath.Other[$i]
        $workingRatio = [decimal]$InputPath.Working[$i] / 100
        $nextCash = [math]::Max([decimal]$InputPath.CashFloor[$i], $minimumCashIntensity * $revenue)

        if ($HoldRatios -and $i -ge $InputPath.PreFade) {
            $anchor = $annual[$InputPath.PreFade - 1]
            $scale = $revenue / $anchor.Revenue
            $grossProfit = $anchor.GrossProfit * $scale
            $rd = $anchor.RD * $scale
            $sales = $anchor.Sales * $scale
            $admin = $anchor.Admin * $scale
            $sbc = $anchor.SBC * $scale
            $capex = $anchor.Capex * $scale
            $da = $anchor.DA * $scale
            $workingRatio = $anchor.CoreWorking / $anchor.Revenue
            $nextCash = $anchor.Cash * $scale
        }

        $ebit = $grossProfit - $rd - $sales - $admin
        $interest = $debt * $refinancingRate
        $pretax = $ebit - $interest
        $ukIncome = $pretax * $InputPath.UK
        $usIncome = $pretax - $ukIncome
        $ukUsed = [decimal]0
        $usUsed = [decimal]0
        if ($pretax -lt 0) {
            $ukNOL -= $ukIncome
            $usNOL -= $usIncome * $parentEligibleFraction
            $tax = $taxLeakage
        } else {
            $ukUsed = [math]::Min($ukNOL, $ukIncome * $ukLossLimit)
            $usUsed = [math]::Min($usNOL, $usIncome * $parentEligibleFraction * $usLossLimit)
            $ukNOL -= $ukUsed
            $usNOL -= $usUsed
            $tax = [math]::Max($taxLeakage, ($ukIncome - $ukUsed) * $ukTax + ($usIncome - $usUsed) * $domesticOtherTax)
        }
        $netIncome = $pretax - $tax
        $nextCoreWorking = $workingRatio * $revenue
        $nextLeaseReceivable = $leaseReceivable - [decimal]$legacyCollections[$i]
        $deltaWC = $nextCoreWorking - $coreWorking + $nextLeaseReceivable - $leaseReceivable + $nextCash - $cash
        $netInvestment = $capex - $da + $deltaWC + $other
        $borrow = [decimal]0
        if ($NewBorrowing) { $borrow = [math]::Max(-$debt, $leverage * $netInvestment) }
        $ownerFlow = $netIncome - $netInvestment + $borrow
        $accumulatedOwnerFlow += $ownerFlow
        $peakDeficit = [math]::Max($peakDeficit, -$accumulatedOwnerFlow)
        $discount *= 1 + $Rate
        $periodPV = $ownerFlow / $discount
        $pv += $periodPV

        $fixed += $capex + $other - $da
        $debt += $borrow
        $equity += $netIncome - $ownerFlow
        $cash = $nextCash
        $coreWorking = $nextCoreWorking
        $leaseReceivable = $nextLeaseReceivable
        $coreLiabilities = $forecastGrossOperatingPayablesShare * $revenue + $forecastExpenseAccrualShare * ($rd + $sales + $admin)
        $coreAssets = $coreWorking + $coreLiabilities
        $operatingAssets = $cash + $coreAssets + $leaseReceivable + $fixed + $goodwill + $operatingLeaseROU
        $operatingLiabilities = $coreLiabilities + $leaseLiability
        $invested = $operatingAssets - $operatingLiabilities
        if ([math]::Abs($invested - $debt - $equity) -gt [decimal]0.000000001 -or $fixed -lt 0 -or $leaseReceivable -lt 0) {
            throw "Invalid balance sheet for $Id period $($i + 1)."
        }

        $annual.Add([pscustomobject]@{
            P = $i + 1; End = $valuationDate.AddYears($i + 1); Hardware = $hardware; Access = $access
            Research = $research; Software = $software; Misc = $misc; Revenue = $revenue
            GrossProfit = $grossProfit; RD = $rd; Sales = $sales; Admin = $admin; SBC = $sbc
            EBIT = $ebit; MarginPct = $ebit / $revenue * 100; Interest = $interest; Tax = $tax; NI = $netIncome
            UKUsed = $ukUsed; USUsed = $usUsed; UKNOL = $ukNOL; USNOL = $usNOL
            Capex = $capex; DA = $da; DeltaWC = $deltaWC; Other = $other; Invest = $netInvestment
            Borrow = $borrow; FCF = $ownerFlow; Factor = 1 / $discount; PV = $periodPV
            Cash = $cash; CoreWorking = $coreWorking; LeaseReceivable = $leaseReceivable; Fixed = $fixed
            OpAssets = $operatingAssets; OpLiab = $operatingLiabilities; IC = $invested; Debt = $debt; Equity = $equity
        })
    }

    $g = $InputPath.G
    $last = $annual[9]
    $growth10 = $last.Revenue / $annual[8].Revenue - 1
    if ([math]::Abs($growth10 - $g) -gt [decimal]0.02 -or $g -ge $Rate) {
        throw "Long-run growth failed validation for $Id."
    }
    $returnOnCapital = $Rate
    if ($Id -eq 'W1') { $returnOnCapital = $protectedPlatformR }
    $ebit11 = $last.EBIT * (1 + $g)
    $revenue11 = $last.Revenue * (1 + $g)
    $interest11 = $last.Debt * $refinancingRate
    $nopat11 = $ebit11 * (1 - $normalTax)
    $pretax11 = $ebit11 - $interest11
    $ni11 = $pretax11 - [math]::Max($taxLeakage, [math]::Max([decimal]0, $pretax11) * $normalTax)
    $reinvest11 = $nopat11 * $g / $returnOnCapital
    $da11 = $last.DA * (1 + $g)
    $other11 = $last.Other * (1 + $g)
    $deltaWC11 = ($last.CoreWorking + $last.Cash) * $g
    $capex11 = $reinvest11 + $da11 - $deltaWC11 - $other11
    $borrow11 = [decimal]0
    if ($NewBorrowing) { $borrow11 = [math]::Max(-$last.Debt, $leverage * $reinvest11) }
    $flow11 = $ni11 - $reinvest11 + $borrow11
    $terminal = $flow11 / ($Rate - $g)
    $pvTerminal = $terminal / $discount
    $unfloored = ($pv + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        Id = $Id; Name = $InputPath.Name; Probability = $InputPath.Probability; Annual = $annual; Rate = $Rate
        GPct = $g * 100; RPct = $returnOnCapital * 100; ReinvestPct = $g / $returnOnCapital * 100; Growth10Pct = $growth10 * 100
        Revenue11 = $revenue11; EBIT11 = $ebit11; NOPAT11 = $nopat11; Interest11 = $interest11; NI11 = $ni11
        Reinvest11 = $reinvest11; DA11 = $da11; Other11 = $other11; DeltaWC11 = $deltaWC11; Capex11 = $capex11
        Borrow11 = $borrow11; Flow11 = $flow11; Terminal = $terminal
        PVYears = $pv; PVTerminal = $pvTerminal; EquityTotal = $pv + $pvTerminal + $excessAssets; PeakDeficit = $peakDeficit
        Unfloored = $unfloored; PerShare = [math]::Max([decimal]0, $unfloored)
    }
}

function Get-DistressValue([decimal]$Rate) {
    $cash = $valuationCash - $cashTrapped
    $schedule = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt $distressAnnualCashUse.Count; $i++) {
        $burn = [decimal]$distressAnnualCashUse[$i]
        $cash -= $burn
        $schedule.Add([pscustomobject]@{ P = $i + 1; Burn = $burn; Cash = $cash })
    }
    $equipment = $distressEquipmentBasis * $distressEquipmentRecoveryRate
    $gross = $cash + $equipment + $distressReceivablesRecovery + $distressIPRecovery
    $claims = $openingDebt + $distressLeaseExit + $distressOtherOperatingClaims + $distressProfessionalCosts + $distressOtherContingencies
    $residual = $gross - $claims
    $present = $residual / (Get-DiscountFactor $Rate $distressAnnualCashUse.Count)
    return [pscustomobject]@{
        Id = 'W5'; Name = 'Capital Failure'; Probability = $distressProbability; Annual = $schedule; CashAtExit = $cash
        Equipment = $equipment; Gross = $gross; Claims = $claims; Residual = $residual; PVRecovery = $present
        Unfloored = $present / $shares; PerShare = [math]::Max([decimal]0, $present / $shares)
    }
}

function Write-Schedule($Rows, [string[]]$Fields, [string]$Title) {
    $Title
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $values = foreach ($field in $Fields) {
            $value = $row.$field
            if ($value -is [decimal]) {
                if ($field -in @('Unfloored','PerShare','Base','Minus100','Plus100','NoNewDebt','HoldPreFade','PriorERP','Factor')) {
                    $value.ToString('0.0000')
                } else {
                    $value.ToString('0.00')
                }
            } else { [string]$value }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}

'Known calculation: $121 in two years at 10% discounts to $100.'
[pscustomobject]@{
    Rate = $discountRate; PreviousMonthlyPrintRate = $treasury + $previousEquityPremium; SharesMillions = $shares
    Q3CfoUse = $q3CfoUse; Q3Capex = $q3Capex; Q3DA = $q3DA; ElapsedCashUse = $elapsedCashUse
    ValuationCash = $valuationCash; ExcessAssets = $excessAssets; SepIC = $reportedIC; OpeningIC = $openingIC
    OpeningCash = $cashMinimum; OpeningOpAssets = $cashMinimum + $coreOperatingAssets + $legacyReceivable + $openingDepreciableAssets + $goodwill + $operatingLeaseROU
    OpeningOpLiab = $coreOperatingLiability + $leaseLiability
    OpeningDepreciable = $openingDepreciableAssets; OpeningCoreNWC = $openingCoreWorking; OpeningDebt = $openingDebt
    OpeningOpEquity = $openingIC - $openingDebt; L = $leverage; LicensePVAtRefinancingRate = $licensePV
    FY24IC = $fy24IC; FY25IC = $fy25IC; FY24ROIC = $fy24EBIT / $fy24IC
    FY25ROIC = $fy25EBIT / (($fy24IC + $fy25IC) / 2)
    TTMROIC = $ttmEBIT / (($fy25IC + $reportedIC) / 2)
    TTMROICExIpoCatchup = ($ttmEBIT + $ttmIpoCatchup) / (($fy25IC + $reportedIC) / 2)
    PeerAfterTaxEBITOverAverageAssets = $peerAfterTaxReturnOnAssets; OpeningUsableUkLoss = $openingUKLoss
    Q4Revenue = $q4Revenue; December2026Revenue = $q4Revenue / $monthsPerQuarter
} | Format-List | Out-String

$probabilityTotal = $distressProbability
$weighted = [decimal]0
$sensitivities = [System.Collections.Generic.List[object]]::new()
foreach ($entry in $scenarios.GetEnumerator()) {
    $id = $entry.Key
    $path = $entry.Value
    $base = Get-ScenarioValue $id $path $discountRate
    $minus = Get-ScenarioValue $id $path ($discountRate - [decimal]0.01)
    $plus = Get-ScenarioValue $id $path ($discountRate + [decimal]0.01)
    $unlevered = Get-ScenarioValue $id $path $discountRate $false
    $held = Get-ScenarioValue $id $path $discountRate $true $true
    $previousERP = Get-ScenarioValue $id $path ($treasury + $previousEquityPremium)
    $probabilityTotal += $base.Probability
    $weighted += $base.Probability * $base.PerShare
    Write-Schedule $base.Annual @('P','Hardware','Access','Research','Software','Misc','Revenue','GrossProfit','RD','Sales','Admin','SBC','EBIT','MarginPct','Interest','Tax','NI') "$id income statement"
    Write-Schedule $base.Annual @('P','DA','Capex','DeltaWC','Other','Invest','Borrow','FCF','Factor','PV') "$id owner cash flow"
    Write-Schedule $base.Annual @('P','Cash','CoreWorking','LeaseReceivable','Fixed','OpAssets','OpLiab','IC','Debt','Equity','UKNOL','USNOL') "$id operating balance sheet"
    Write-Schedule @($base) @('Id','GPct','RPct','ReinvestPct','Growth10Pct','Revenue11','EBIT11','NOPAT11','Interest11','NI11','DA11','Capex11','DeltaWC11','Other11','Reinvest11','Borrow11','Flow11','Terminal','PVYears','PVTerminal','EquityTotal','PeakDeficit','Unfloored','PerShare') "$id terminal and value"
    $sensitivities.Add([pscustomobject]@{ Id = $id; Probability = $base.Probability; Base = $base.PerShare; Unfloored = $base.Unfloored
        Minus100 = $minus.PerShare; Plus100 = $plus.PerShare; NoNewDebt = $unlevered.PerShare; HoldPreFade = $held.PerShare; PriorERP = $previousERP.PerShare })
}
$failure = Get-DistressValue $discountRate
$weighted += $failure.Probability * $failure.PerShare
Write-Schedule $failure.Annual @('P','Burn','Cash') 'W5 cash to distress'
Write-Schedule @($failure) @('Id','CashAtExit','Equipment','Gross','Claims','Residual','PVRecovery','Unfloored','PerShare') 'W5 recovery'
$sensitivities.Add([pscustomobject]@{ Id = 'W5'; Probability = $failure.Probability; Base = $failure.PerShare; Unfloored = $failure.Unfloored
    Minus100 = (Get-DistressValue ($discountRate - [decimal]0.01)).PerShare; Plus100 = (Get-DistressValue ($discountRate + [decimal]0.01)).PerShare
    NoNewDebt = $failure.PerShare; HoldPreFade = 'N/A'; PriorERP = (Get-DistressValue ($treasury + $previousEquityPremium)).PerShare })
Write-Schedule $sensitivities @('Id','Probability','Base','Unfloored','Minus100','Plus100','NoNewDebt','HoldPreFade','PriorERP') 'Sensitivity and outcome values'
if ($probabilityTotal -ne [decimal]1) { throw 'Scenario probabilities must sum to one.' }
'Probability-weighted per share: {0:F6}' -f $weighted
