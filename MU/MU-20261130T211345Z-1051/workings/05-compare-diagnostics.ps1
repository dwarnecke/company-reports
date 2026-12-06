$ErrorActionPreference = 'Stop'

# Pull the exact Refute scenario paths and helpers. The outside inputs below are diagnostics only.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

$finalShares = $dilutedShares
$finalExcess = $auditExcess - [decimal]$allChanges['RestrictedSecurityCashUse']
$finalWeighted = $corrected.Weighted

# USD billions, MarketScreener Nasdaq MU, projected income statements, retrieved 2026-11-30.
$streetAnnualRevenue = [decimal[]]@(275.037, 315.437, 315.332)
$streetAnnualIncome = [decimal[]]@(195.734, 220.315, 219.589)
$streetQ127 = [decimal[]]@(61.758, 43.610)
$streetQ128 = [decimal[]]@(79.355, 54.200)
$streetQ28RemainingRevenue = [decimal[]]@(82.335, 80.909, 81.666)
$streetQ28RemainingIncome = [decimal[]]@(53.144, 52.357, 51.600)
$fy28End = [datetime]'2028-08-31'
$fy29Q1End = [datetime]'2028-11-30'
$fy29End = [datetime]'2029-08-30'

# Published valuation conventions, not inputs to the operating DCF.
$morningstarWacc = [decimal]0.096
$morningstarCash = [decimal]43.434
$morningstarShares = [decimal]1.080
$morningstarExplicitForecastVisible = 5
$morningstarPerpetuityYear = 20
$morningstarStageTwoGrowth = [decimal]0.05
$morningstarStageTwoReinvestment = [decimal]0.50
$morningstarPrintedEquity = [decimal]738.676

$azWacc = [decimal]0.1158
$azGrowth = [decimal]0.025
$azReturn = [decimal]0.25
$azCashAndInvestments = [decimal]74.753
$azShares = [decimal]1.140
$azExitMultiple = [decimal]5

$btbBasePtoE = [decimal]6.5

# FPI publication's reported mean target and consensus weight, used only in its presentation bridge.
$fpiDcfWeight = [decimal]0.50
$fpiConsensusWeight = [decimal]0.20
$fpiPublishedMeanTarget = [decimal]1588.85

function DisplayNumber([decimal]$Value, [string]$Format = '0.00') {
    $Value.ToString($Format, [Globalization.CultureInfo]::InvariantCulture)
}

function Compare-Models([int]$Period) {
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($key in $cases.Keys) {
        $row = $corrected.Cases[$key].Point.Rows[$Period - 1]
        $weightedSales += $cases[$key].Probability * $row.Revenue
        $weightedIncome += $cases[$key].Probability * $row.NI
    }

    $likely = $corrected.Cases.C.Point.Rows[$Period - 1]
    [pscustomobject]@{
        WeightedSales = $weightedSales; WeightedNI = $weightedIncome; WeightedEPS = $weightedIncome / $finalShares
        LikelySales = $likely.Revenue; LikelyNI = $likely.NI; LikelyEPS = $likely.NI / $finalShares
    }
}

function Diagnostic-FirmValue($Conventions) {
    $sum = [decimal]0
    foreach ($key in $cases.Keys) {
        $case = $cases[$key].Clone()
        $point = $corrected.Cases[$key].Point
        $return = $point.R
        if ($Conventions.Return -eq 'WACC') { $return = $Conventions.Rate }
        elseif ($null -ne $Conventions.Return) { $return = [decimal]$Conventions.Return }
        if ($null -ne $Conventions.Growth) { $case.G = [decimal]$Conventions.Growth }
        if ($return -ne $point.R -or $case.G -ne $cases[$key].G) {
            $point = Audit-Path $case $auditRate $return $true $false $finalExcess
        }
        $taxRates = @(ReadNumeric $case.Taxes)
        $discretePv = [decimal]0
        for ($year = 1; $year -le $Conventions.ExplicitPeriods; $year++) {
            $row = $point.Rows[$year - 1]
            $afterTaxOperatingEarnings = $row.Ebit * (1 - $taxRates[$year - 1] / 100) + $modeledCreditUse[$year - 1]
            $fixedCapital = $row.Capex - $row.DA
            $fcff = $afterTaxOperatingEarnings - $fixedCapital - $row.ChangeWC - $row.Other
            $discretePv += $fcff / (Df $Conventions.Rate $year)
        }
        $lastPeriod = $Conventions.ExplicitPeriods
        $lastRow = $point.Rows[$lastPeriod - 1]
        $terminalNopat = $lastRow.Ebit * (1 - $taxRates[$lastPeriod - 1] / 100)
        $steadyInvestmentRate = $case.G / $return
        if ($Conventions.ExitMultiple -gt 0) {
            $terminalValue = $Conventions.ExitMultiple * ($lastRow.Ebit + $lastRow.DA)
        }
        else {
            $fadeGrowth = $case.G
            $fadeInvestmentRate = $steadyInvestmentRate
            if ($null -ne $Conventions.FadeGrowth) { $fadeGrowth = [decimal]$Conventions.FadeGrowth }
            if ($null -ne $Conventions.FadeReinvest) { $fadeInvestmentRate = [decimal]$Conventions.FadeReinvest }
            for ($year = $lastPeriod + 1; $year -lt $Conventions.FirstPerpetuityYear; $year++) {
                $terminalNopat *= (1 + $fadeGrowth)
                $discretePv += $terminalNopat * (1 - $fadeInvestmentRate) / (Df $Conventions.Rate $year)
            }
            $lastPeriod = $Conventions.FirstPerpetuityYear - 1
            $terminalValue = $terminalNopat * (1 + $case.G) * (1 - $steadyInvestmentRate) / ($Conventions.Rate - $case.G)
        }
        $enterprise = $discretePv + $terminalValue / (Df $Conventions.Rate $lastPeriod)
        $equity = $enterprise + $Conventions.Assets - $filedDebt - $stubBorrowing
        $sum += $case.Probability * [math]::Max([decimal]0, $equity) / $Conventions.Shares
    }
    $sum
}

function Fiscal2027Income($Case, $Path) {
    $qMargin = @(ReadNumeric $Case.QuarterGM)
    $qExpenses = @(ReadNumeric $Case.QuarterOpex)
    $fiscalEbit = [decimal]0
    for ($quarter = 0; $quarter -lt 4; $quarter++) {
        $fiscalEbit += $Path.QuarterSales[$quarter] * $qMargin[$quarter] / 100 - $qExpenses[$quarter]
    }
    ($fiscalEbit - ($filedDebt + $stubBorrowing) * $borrowingCost) * (1 - $guidedTax)
}

function Diagnostic-EpsMultiple([bool]$FiscalYear, [bool]$AddExcess) {
    $sum = [decimal]0
    $assets = [decimal]0
    if ($AddExcess) { $assets = $finalExcess }
    foreach ($key in $cases.Keys) {
        $path = $corrected.Cases[$key].Point
        $income = $path.Rows[0].NI
        if ($FiscalYear) { $income = Fiscal2027Income $cases[$key] $path }
        $sum += $cases[$key].Probability * [math]::Max([decimal]0, ($btbBasePtoE * $income + $assets)) / $finalShares
    }
    $sum
}

function SayStep([string]$Name, [decimal]$Value, [decimal]$Previous) {
    "$Name | value $(DisplayNumber $Value) | effect $(DisplayNumber ($Value - $Previous) '+0.00;-0.00;0.00')"
}

if ([decimal]121 / (Df ([decimal]0.10) 2) -ne [decimal]100) { throw 'Discount arithmetic control failed.' }
if ([math]::Round($finalWeighted, 2) -ne [decimal]802.80) { throw 'Refute point does not reconcile.' }

$excludeQ127 = [decimal]($valuationDate - $filedDate).Days / [decimal]($guidedQuarterEnd - $filedDate).Days
$includeQ128 = [decimal]($valuationDate.AddYears(1) - $nextFiscalYearStart).Days / [decimal]($nextQuarterEnd - $nextFiscalYearStart).Days
$fy29FirstQuarterFraction = [decimal]($fy29Q1End - $fy28End).Days / [decimal]($fy29End - $fy28End).Days
$consensusRows = @(
    @{Sales = $streetAnnualRevenue[0] - $streetQ127[0] * $excludeQ127 + $streetQ128[0] * $includeQ128
      NI = $streetAnnualIncome[0] - $streetQ127[1] * $excludeQ127 + $streetQ128[1] * $includeQ128},
    @{Sales = $streetAnnualRevenue[1] - $streetQ128[0] * $includeQ128 + $streetAnnualRevenue[2] * $fy29FirstQuarterFraction
      NI = $streetAnnualIncome[1] - $streetQ128[1] * $includeQ128 + $streetAnnualIncome[2] * $fy29FirstQuarterFraction}
)
for ($period = 1; $period -le 2; $period++) {
    $outside = $consensusRows[$period - 1]
    $internal = Compare-Models $period
    $gap = $outside.NI - $internal.LikelyNI
    $scale = ($outside.Sales - $internal.LikelySales) * $internal.LikelyNI / $internal.LikelySales
    [pscustomobject]@{
        Period = $period
        ConsensusRevenue = $outside.Sales; ConsensusNI = $outside.NI; RebasedEPS = $outside.NI / $finalShares
        WeightedRevenue = $internal.WeightedSales; WeightedNI = $internal.WeightedNI; WeightedEPS = $internal.WeightedEPS
        LikelyRevenue = $internal.LikelySales; LikelyNI = $internal.LikelyNI; LikelyEPS = $internal.LikelyEPS
        NIGap = $gap; Scale = $scale; BasisPlusMargin = $gap - $scale
        ConsensusMargin = $outside.NI / $outside.Sales; LikelyMargin = $internal.LikelyNI / $internal.LikelySales
    } | Format-List
}
$p2QuarterMethodRevenue = $streetQ128[0] * (1 - $includeQ128) + (Total $streetQ28RemainingRevenue) + $streetAnnualRevenue[2] * $fy29FirstQuarterFraction
$p2QuarterMethodIncome = $streetQ128[1] * (1 - $includeQ128) + (Total $streetQ28RemainingIncome) + $streetAnnualIncome[2] * $fy29FirstQuarterFraction
"P2 quarter-based timing diagnostic: revenue $(DisplayNumber $p2QuarterMethodRevenue) | NI $(DisplayNumber $p2QuarterMethodIncome)"
"Morningstar table implied per share $(DisplayNumber ($morningstarPrintedEquity / $morningstarShares))"

$startingMethod = @{
    Rate = $auditRate; Return = $null; Growth = $null; ExplicitPeriods = 10; FirstPerpetuityYear = 11
    FadeGrowth = $null; FadeReinvest = $null; Assets = $finalExcess; Shares = $finalShares; ExitMultiple = [decimal]0
}
$firmBasis = Diagnostic-FirmValue $startingMethod
SayStep 'Common switch FCFE to FCFF' $firmBasis $finalWeighted

$morning = $startingMethod.Clone()
$prior = $firmBasis
$morning.Rate = $morningstarWacc
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar 9.60 WACC' $step $prior
$prior = $step
$morning.Return = 'WACC'
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar terminal R equals WACC' $step $prior
$prior = $step
$morning.ExplicitPeriods = $morningstarExplicitForecastVisible
$morning.FirstPerpetuityYear = $morningstarExplicitForecastVisible + 1
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar use five visible explicit periods as a proxy' $step $prior
$prior = $step
$morning.FirstPerpetuityYear = $morningstarPerpetuityYear
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar move start of perpetuity to P20 holding intervening economics steady' $step $prior
$prior = $step
$morning.FadeGrowth = $morningstarStageTwoGrowth
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar Stage II EBI growth proxy 5 percent' $step $prior
$prior = $step
$morning.FadeReinvest = $morningstarStageTwoReinvestment
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar Stage II reincorporate 50 percent reinvestment proxy' $step $prior
$prior = $step
$morning.Assets = $morningstarCash
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar liquid asset line' $step $prior
$prior = $step
$morning.Shares = $morningstarShares
$step = Diagnostic-FirmValue $morning
SayStep 'Morningstar projected share count' $step $prior

$az = $startingMethod.Clone()
$prior = $firmBasis
$az.Rate = $azWacc
$step = Diagnostic-FirmValue $az
SayStep 'AZ WACC' $step $prior
$prior = $step
$az.Growth = $azGrowth
$step = Diagnostic-FirmValue $az
SayStep 'AZ 2.50 percent perpetual growth' $step $prior
$prior = $step
$az.Return = $azReturn
$step = Diagnostic-FirmValue $az
SayStep 'AZ 25 percent terminal return' $step $prior
$prior = $step
$az.Assets = $azCashAndInvestments
$step = Diagnostic-FirmValue $az
SayStep 'AZ filed-period investment scope' $step $prior
$prior = $step
$az.Shares = $azShares
$step = Diagnostic-FirmValue $az
SayStep 'AZ published share count' $step $prior
$prior = $step
$az.ExitMultiple = $azExitMultiple
$step = Diagnostic-FirmValue $az
SayStep 'AZ exit branch 5 times P10 EBITDA' $step $prior

$step = Diagnostic-EpsMultiple $false $true
SayStep 'Beating the Bull replace DCF operating leg with 6.5 times P1 EPS' $step $finalWeighted
$prior = $step
$step = Diagnostic-EpsMultiple $true $true
SayStep 'Beating the Bull use full FY2027 EPS instead of P1' $step $prior
$prior = $step
$step = Diagnostic-EpsMultiple $true $false
SayStep 'Beating the Bull omit separate excess cash addition' $step $prior

$fpiFirmBasis = $finalWeighted + $fpiDcfWeight * ($firmBasis - $finalWeighted)
SayStep 'FPI switch the 50 percent DCF leg to firm cash flow at the run rate' $fpiFirmBasis $finalWeighted
$fpiTargetLegEffect = $fpiConsensusWeight * ($fpiPublishedMeanTarget - $finalWeighted)
SayStep 'FPI use the reported mean target in the 20 percent consensus leg' ($fpiFirmBasis + $fpiTargetLegEffect) $fpiFirmBasis

"Core valuation unchanged: $(DisplayNumber $finalWeighted)"
