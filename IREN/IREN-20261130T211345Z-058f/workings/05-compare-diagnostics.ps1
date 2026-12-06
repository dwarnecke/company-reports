param()

$ErrorActionPreference = 'Stop'
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# USD billions, June fiscal years. MarketScreener, New York IREN listing, November 30 snapshot,
# Projected Income Statement annual and quarterly tables. FY29 Q2 is not published.
$vendorAnnualSales = [decimal[]](2.363, 7.106, 13.998)
$vendorAnnualNet = [decimal[]](-0.9127, -0.4999, 0.9973)
$vendorQuarterSales = [decimal[]](0.228, 0.2897, 0.7258, 1.075, 1.315, 1.507, 1.823, 2.064, 2.312)
$vendorQuarterNet = [decimal[]](-0.263, -0.3092, -0.1508, -0.1043, -0.1463, -0.1185, -0.03282, 0.009321, -0.4398)
$vendorQuarterEbit = [decimal[]](-0.2784, -0.05517, 0.01969, 0.2433, 0.2519)
$vendorQuarterInterestCharge = [decimal[]](-0.1018, -0.1473, -0.2010, -0.2517, -0.2825)
# Independent aggregator, ChartMill yearly analyst estimates as displayed November 30.
$chartAnnualSales = [decimal[]](2.484, 7.283, 14.244)
$chartAnnualNet = [decimal[]](-0.721221, -0.155576, 0.061411)

# Conventions as published in the outside source. No outside target or estimate enters any value.
$jpmRate = [decimal]0.09
$jpmGrowth = [decimal]0.04
$jpmPublicHaircut = [decimal]0.10
$dilikogluBasicShares = [decimal]0.424357381
$roboRate = [decimal]0.09
$roboGrowth = [decimal]0.03
$roboShares = [decimal]0.450

# IREN November 5 call, management's December-quarter prepared remarks. The monthly split is only illustrative.
$decQuarterAiGuide = [decimal]0.250
$decQuarterCashOpexIncrease = [decimal[]](0.050, 0.060)

# Check fractional-month and discount arithmetic before using the inputs.
if (([decimal]300 / 3 + [decimal]600 * 2 / 3) -ne 500) { throw 'Fractional-quarter test failed' }
$testFactor = [decimal]1
foreach ($p in 1..2) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne 100) { throw 'Discount test failed' }

function Convert-QuarterView([decimal[]]$Quarter, [decimal]$Fy29) {
    # Start dates are December 1. Include Dec only of the first Q2 and Oct-Nov of the last Q2.
    $p1 = $Quarter[1] / 3 + $Quarter[2] + $Quarter[3] + $Quarter[4] + $Quarter[5] * 2 / 3
    $p2 = $Quarter[5] / 3 + $Quarter[6] + $Quarter[7] + $Quarter[8] + ($Fy29 - $Quarter[8]) * 2 / 9
    @($p1, $p2)
}

function Convert-FiscalView([decimal[]]$Fy) {
    @(($Fy[0] * 7 / 12 + $Fy[1] * 5 / 12), ($Fy[1] * 7 / 12 + $Fy[2] * 5 / 12))
}

function Get-CheckedDifference([decimal]$First, [decimal]$Second, [decimal]$Expected) {
    $result = $First + $Second
    if ([math]::Abs($result - $Expected) -gt [decimal]0.000000000001) { throw 'Diagnostic gap does not reconcile' }
}

$corrected = [ordered]@{}
foreach ($key in $Paths.Keys) { $corrected[$key] = Get-RefuteForecast $Paths[$key] $r $true $true }
$consensusSales = Convert-QuarterView $vendorQuarterSales $vendorAnnualSales[2]
$consensusNet = Convert-QuarterView $vendorQuarterNet $vendorAnnualNet[2]
$simpleVendorSales = Convert-FiscalView $vendorAnnualSales
$simpleVendorNet = Convert-FiscalView $vendorAnnualNet
$simpleChartSales = Convert-FiscalView $chartAnnualSales
$simpleChartNet = Convert-FiscalView $chartAnnualNet

foreach ($i in 0..1) {
    $modelSales = [decimal]0
    $modelNet = [decimal]0
    foreach ($key in $corrected.Keys) {
        $modelSales += $weights[$key] * $corrected[$key].Annual[$i].Sales
        $modelNet += $weights[$key] * $corrected[$key].Annual[$i].Net
    }
    $caseB = $corrected['B'].Annual[$i]
    $gap = $consensusNet[$i] - $caseB.Net
    $scale = ($consensusSales[$i] - $caseB.Sales) * $caseB.Net / $caseB.Sales
    $jointBasisMargin = $gap - $scale
    Get-CheckedDifference $scale $jointBasisMargin $gap
    [pscustomobject]@{
        Period=$i+1; ConsensusSales=$consensusSales[$i]; ConsensusNet=$consensusNet[$i]; ConsensusEps=$consensusNet[$i]/$shares;
        ModelSales=$modelSales; ModelNet=$modelNet; ModelEps=$modelNet/$shares; BSales=$caseB.Sales; BNet=$caseB.Net; BEps=$caseB.Net/$shares;
        BMargin=$caseB.Net/$caseB.Sales; BInterest=$caseB.Interest; BEbit=$caseB.Ebit; BDa=$caseB.Da; BSbc=$caseB.Sbc;
        Gap=$gap; Scale=$scale; BasisAndMarginUnallocated=$jointBasisMargin;
        UniformMarketScreenerSales=$simpleVendorSales[$i]; UniformMarketScreenerNet=$simpleVendorNet[$i]; UniformMarketScreenerEps=$simpleVendorNet[$i]/$shares;
        UniformChartMillSales=$simpleChartSales[$i]; UniformChartMillNet=$simpleChartNet[$i]; UniformChartMillEps=$simpleChartNet[$i]/$shares
    } | Format-List | Out-String
}

[pscustomobject]@{
    ImputedFY29Q2Sales=($vendorAnnualSales[2]-$vendorQuarterSales[8])/3;
    ImputedFY29Q2Net=($vendorAnnualNet[2]-$vendorQuarterNet[8])/3;
    Fy27QuarterSales=$vendorQuarterSales[0]+$vendorQuarterSales[1]+$vendorQuarterSales[2]+$vendorQuarterSales[3];
    Fy28QuarterSales=$vendorQuarterSales[4]+$vendorQuarterSales[5]+$vendorQuarterSales[6]+$vendorQuarterSales[7];
    Fy27QuarterNet=$vendorQuarterNet[0]+$vendorQuarterNet[1]+$vendorQuarterNet[2]+$vendorQuarterNet[3];
    Fy28QuarterNet=$vendorQuarterNet[4]+$vendorQuarterNet[5]+$vendorQuarterNet[6]+$vendorQuarterNet[7];
    P1VendorOperatingIncome=$vendorQuarterEbit[0]/3+$vendorQuarterEbit[1]+$vendorQuarterEbit[2]+$vendorQuarterEbit[3]+$vendorQuarterEbit[4]*2/3;
    P1VendorInterestCharge=$vendorQuarterInterestCharge[0]/3+$vendorQuarterInterestCharge[1]+$vendorQuarterInterestCharge[2]+$vendorQuarterInterestCharge[3]+$vendorQuarterInterestCharge[4]*2/3
} | Format-List | Out-String

foreach ($key in $corrected.Keys) {
    $path = $Paths[$key]
    $earlyAi = $path.P1Ms[0] + $path.P1Nv[0] + $path.P1Mw[0] * $path.Price[0] / 1000 * 7 / 12
    $decAi = $decQuarterAiGuide / 3
    [pscustomobject]@{ ID=$key; DecIllustrativeAi=$decAi; JanJunImpliedAi=$earlyAi-$decAi; DecJunAi=$earlyAi;
        DecQuarterCashOpexIncreaseLow=$decQuarterCashOpexIncrease[0]; DecQuarterCashOpexIncreaseHigh=$decQuarterCashOpexIncrease[1] }
}

function Get-ConventionValue([decimal]$DiscountRate, [decimal]$ReturnOnNewCapital, [decimal]$ShareCount,
    [decimal]$ReplacementGrowth = -1, [switch]$FirmFlow, [int]$OmitCompleteInterimYears = 0,
    [switch]$SeparateFirstTerminalYear) {
    # Keep the corrected operating paths, probabilities, terminal cost ratios and distress floor.
    $sum = [decimal]0
    foreach ($key in $corrected.Keys) {
        $path = $Paths[$key]
        $annual = $corrected[$key].Annual
        $last = $annual[-1]
        $factor = [decimal]1
        $present = [decimal]0
        $operatingLoss = [decimal]1
        foreach ($period in $annual) {
            $factor *= 1 + $DiscountRate
            $flow = $period.CashFlow
            if ($FirmFlow) {
                # Apply the same loss policy to an unlevered tax base. No interest tax shield in FCFF.
                $cashTax = [decimal]0
                if ($period.Ebit -gt 0) {
                    $used = [math]::Min($operatingLoss, $period.Ebit * [decimal]0.80)
                    $operatingLoss -= $used
                    $cashTax = ($period.Ebit - $used) * [decimal]0.25
                } else { $operatingLoss -= $period.Ebit * [decimal]0.70 }
                $flow = $period.Ebit - $cashTax - $period.Reinvestment
            }
            if ($period.P -gt $OmitCompleteInterimYears) { $present += $flow / $factor }
        }
        $g = $path.Growth
        if ($ReplacementGrowth -ge 0) { $g = $ReplacementGrowth }
        $nextEbit = $last.Ebit * (1 + $g)
        $nextNopat = $nextEbit * [decimal]0.75
        $nextInvestment = $nextNopat * $g / $ReturnOnNewCapital
        $debtClaim = [decimal]0
        if ($FirmFlow) {
            $nextFlow = $nextNopat - $nextInvestment
            $debtClaim = $openingDebt
        } else {
            $nextInterest = $last.Debt * $path.LoanRate
            $nextDeduction = [math]::Min($nextInterest, ($nextEbit + $last.Da * (1 + $g)) * [decimal]0.30)
            $nextTax = [math]::Max([decimal]0, $nextEbit - $nextDeduction) * [decimal]0.25
            $nextNet = $nextEbit - $nextInterest - $nextTax
            $nextFlow = $nextNet - $nextInvestment * (1 - $leverage)
        }
        $terminalPv = $nextFlow / ($DiscountRate - $g) / $factor
        if ($SeparateFirstTerminalYear) {
            $oneYearLater = $factor * (1 + $DiscountRate)
            $terminalPv = $nextFlow / $oneYearLater + $nextFlow * (1 + $g) / ($DiscountRate - $g) / $oneYearLater
        }
        $equity = $present + $terminalPv + $excess - $debtClaim
        $sum += [math]::Max([decimal]0, $equity / $ShareCount) * $weights[$key]
    }
    $sum
}

$base = Get-ConventionValue $r $r $shares
if ([math]::Abs($base - [decimal]7.7643945503939700245) -gt [decimal]0.00000001) { throw 'Refuted weighted value failed bridge reproduction' }
$morningstarBasis = Get-ConventionValue $r $r $shares -FirmFlow
$morningstarStage = Get-ConventionValue $r $r $shares -FirmFlow -SeparateFirstTerminalYear
if ([math]::Abs($morningstarStage-$morningstarBasis) -gt [decimal]0.00000001) { throw 'Terminal timing split failed' }
$jpmDiscount = Get-ConventionValue $jpmRate $r $shares
$jpmTerminal = Get-ConventionValue $jpmRate $r $shares $jpmGrowth
$jpmHaircut = $jpmTerminal * (1 - $jpmPublicHaircut)
$diliShareBasis = Get-ConventionValue $r $r $dilikogluBasicShares
$roboDiscount = Get-ConventionValue $roboRate $r $shares
$roboTerminal = Get-ConventionValue $roboRate $r $shares $roboGrowth
$roboShareBasis = Get-ConventionValue $roboRate $r $roboShares $roboGrowth
$roboOmitYears = Get-ConventionValue $roboRate $r $roboShares $roboGrowth -OmitCompleteInterimYears 2

[pscustomobject]@{
    Base=$base; MorningstarFirmFlow=$morningstarBasis; MorningstarBasisEffect=$morningstarBasis-$base;
    MorningstarStageEffect=$morningstarStage-$morningstarBasis;
    JpmDiscount=$jpmDiscount; JpmDiscountEffect=$jpmDiscount-$base; JpmGrowth=$jpmTerminal; JpmGrowthEffect=$jpmTerminal-$jpmDiscount;
    JpmHaircut=$jpmHaircut; JpmHaircutEffect=$jpmHaircut-$jpmTerminal;
    DilikogluBasicShares=$diliShareBasis; DilikogluShareEffect=$diliShareBasis-$base;
    RoboDiscount=$roboDiscount; RoboDiscountEffect=$roboDiscount-$base; RoboGrowth=$roboTerminal; RoboGrowthEffect=$roboTerminal-$roboDiscount;
    RoboShareCount=$roboShareBasis; RoboShareEffect=$roboShareBasis-$roboTerminal;
    RoboOmitYears=$roboOmitYears; RoboOmitEffect=$roboOmitYears-$roboShareBasis
} | Format-List | Out-String
