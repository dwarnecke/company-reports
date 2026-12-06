$ErrorActionPreference = 'Stop'

# MarketScreener projected income statement, retrieved 2026-11-30. USD millions.
$fiscal27Sales = [decimal]15603
$fiscal27Income = [decimal]1692
$fiscal28Sales = [decimal]16544
$fiscal28Income = [decimal]1963
$q4_26Sales = [decimal]4162
$q4_26Income = [decimal]468.8
$q4_27Sales = [decimal]4103
$q4_27Income = [decimal]480.7
$decemberQuarterShare = [decimal]0.40
$decemberAnnualShare = [decimal]0.11

# Outside method parameters and SEC common-share proxy. Neither changes the DCF.
$simplyRate = [decimal]0.0873
$simplyGrowthProxy = [decimal]0.0391
$basicShares = [decimal]184.086754
$nambaseMethods = @'
Name,Rate,Growth
Base,0.093,0.025
Bear,0.103,0.015
Bull,0.088,0.030
'@ | ConvertFrom-Csv
$fundamentalyticsRate = [decimal]0.085
$fundamentalyticsEquityRate = [decimal]0.086
$fundamentalyticsGrowth = [decimal]0.025
$fundamentalyticsYears = 5
$grahamConstant = [decimal]22.5
$marketFairValueRate = [decimal]0.103
$marketFairValueAnnualGrowth = [decimal]0.02
$marketFairValueTerminalGrowth = [decimal]0.025
$marketFairValueHaircut = [decimal]0.15
$marketFairValueDividendRate = [decimal]0.11
$marketFairValueDividendGrowth = [decimal]0.02
$declaredQuarterlyDividend = [decimal]0.27
$marketFairValueComponents = @'
Method,Value,Weight
DCF,92.41,0.35
Graham,121.84,0.25
PEG,93.14,0.25
DDM,12.26,0.15
'@ | ConvertFrom-Csv
$tolerance = [decimal]0.000001

# Check known period-end and midyear factors before rebuilding the run.
function Get-DecimalSquareRoot([decimal]$Number) {
    $root = [decimal]1
    for ($iteration = 0; $iteration -lt 20; $iteration++) {
        $root = ($root + $Number / $root) / [decimal]2
    }
    return $root
}

$testDiscount = [decimal]1
foreach ($year in 1..2) { $testDiscount /= [decimal]1.10 }
if ([math]::Abs($testDiscount * [decimal]121 - [decimal]100) -gt $tolerance) { throw 'Known period-end PV failed.' }
$testMidyear = [decimal]110 / [decimal]1.21 * (Get-DecimalSquareRoot 1.21)
if ([math]::Abs($testMidyear - [decimal]100) -gt $tolerance) { throw 'Known midyear PV failed.' }

$refuteTranscript = . (Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1')
$cases = foreach ($caseDriver in $drivers) {
    $inputVector = $annual | Where-Object ID -eq $caseDriver.ID
    $regionalPath = New-RevenuePath $inputVector $caseDriver
    $baseCase = Measure-Value $inputVector $caseDriver $regionalPath $rate 'Normal' 0
    $terminalReturn = $rate
    if ($caseDriver.Return) { $terminalReturn = [decimal]$caseDriver.Return }
    [pscustomobject]@{
        ID = $caseDriver.ID
        Probability = [decimal]$caseDriver.Prob
        Growth = [decimal]$caseDriver.Growth
        Return = $terminalReturn
        Periods = $baseCase.Periods
        Value = $baseCase.Value
    }
}

# These are the provider's reported annual and quarterly net incomes, prior to calendarization.
$consensus = @(
    [pscustomobject]@{
        Revenue = $fiscal27Sales + $decemberQuarterShare * ($q4_26Sales - $q4_27Sales)
        Income = $fiscal27Income + $decemberQuarterShare * ($q4_26Income - $q4_27Income)
    }
    [pscustomobject]@{
        Revenue = $fiscal28Sales + $decemberQuarterShare * $q4_27Sales - $decemberAnnualShare * $fiscal28Sales
        Income = $fiscal28Income + $decemberQuarterShare * $q4_27Income - $decemberAnnualShare * $fiscal28Income
    }
)
$modalCase = $cases | Sort-Object Probability -Descending | Select-Object -First 1
foreach ($index in 0..1) {
    $periodLabel = $index + 1
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($scenario in $cases) {
        $weightedRevenue += $scenario.Probability * $scenario.Periods[$index].Sales
        $weightedIncome += $scenario.Probability * $scenario.Periods[$index].NI
    }
    $modal = $modalCase.Periods[$index]
    $outside = $consensus[$index]
    'P{0} | Consensus | {1:F3} | {2:F3} | {3:F6}' -f $periodLabel,$outside.Revenue,$outside.Income,($outside.Income / $shares)
    'P{0} | Weighted | {1:F3} | {2:F3} | {3:F6}' -f $periodLabel,$weightedRevenue,$weightedIncome,($weightedIncome / $shares)
    'P{0} | Modal {1} | {2:F3} | {3:F3} | {4:F6}' -f $periodLabel,$modalCase.ID,$modal.Sales,$modal.NI,($modal.NI / $shares)
    $gap = $outside.Income - $modal.NI
    $scale = ($outside.Revenue - $modal.Sales) * ($modal.NI / $modal.Sales)
    $unallocated = $gap - $scale
    'P{0} | Gap {1:F6} | Scale {2:F6} at {3:P5} | Basis + margin {4:F6}' -f $periodLabel,$gap,$scale,($modal.NI / $modal.Sales),$unallocated
}

function Get-BridgeValue {
    param(
        [decimal]$Discount = $rate,
        [int]$Years = 10,
        [ValidateSet('Owner','Firm')][string]$CashBasis = 'Owner',
        [ValidateSet('Reinvestment','GrowCash')][string]$TerminalRule = 'Reinvestment',
        [decimal]$Growth = 0,
        [decimal]$CashAdd = $excessCash,
        [decimal]$ShareCount = $shares,
        [decimal]$ValueFactor = 1,
        [decimal]$ExplicitCashGrowth = 0,
        [switch]$ResidualIncome,
        [switch]$Midyear
    )
    $bridgeValue = $probD * $creditValue
    $explicitTimingFactor = [decimal]1
    if ($Midyear) { $explicitTimingFactor = Get-DecimalSquareRoot (1 + $Discount) }
    foreach ($scenario in $cases) {
        $g = $scenario.Growth
        if ($Growth -gt 0) { $g = $Growth }
        if ($Discount -le $g) { throw 'Discount rate must exceed terminal growth.' }
        $factor = [decimal]1
        $pvExplicit = [decimal]0
        $cashFlow = [decimal]0
        $previousCash = [decimal]0
        $openingBook = $startingEquity
        $pvResidual = [decimal]0
        for ($index = 0; $index -lt $Years; $index++) {
            $item = $scenario.Periods[$index]
            $cashFlow = $item.FCFE
            if ($CashBasis -eq 'Firm') {
                $cashFlow = $item.EBIT * (1 - $tax) + $item.DA - $item.Capex - $item.WC - $item.JV
            }
            if ($index -gt 0 -and $ExplicitCashGrowth -gt 0) {
                $cashFlow = $previousCash * (1 + $ExplicitCashGrowth)
            }
            $previousCash = $cashFlow
            $factor /= 1 + $Discount
            $pvExplicit += $cashFlow * $factor * $explicitTimingFactor
            if ($ResidualIncome) {
                $pvResidual += ($item.NI - $Discount * $openingBook) * $factor
                $openingBook = $item.Equity
            }
        }
        $lastPeriod = $scenario.Periods[$Years - 1]
        $terminalCash = $cashFlow * (1 + $g)
        if ($TerminalRule -eq 'Reinvestment') {
            $nextNopat = $lastPeriod.EBIT * (1 + $g) * (1 - $tax)
            $nextInvestment = $nextNopat * $g / $scenario.Return
            $terminalCash = $nextNopat - $nextInvestment
            if ($CashBasis -eq 'Owner') {
                $terminalCash += $financingShare * $nextInvestment - $lastPeriod.Debt * $debtCost * (1 - $tax)
            }
        }
        $adjustment = $CashAdd
        if ($CashBasis -eq 'Firm') { $adjustment -= $debtOpen }
        $pvTerminal = $terminalCash / ($Discount - $g) * $factor
        $price = ($pvExplicit + $pvTerminal + $adjustment) / $ShareCount
        if ($ResidualIncome) {
            $pvTerminalResidual = $pvTerminal - $lastPeriod.Equity * $factor
            $price = ($startingEquity + $pvResidual + $pvTerminalResidual + $adjustment) / $ShareCount
        }
        $bridgeValue += $scenario.Probability * [math]::Max($price, [decimal]0) * $ValueFactor
    }
    return $bridgeValue
}

function Write-BridgeStep([string]$Label, [decimal]$Previous, [decimal]$Current) {
    '{0,-42} | Delta {1,12:+0.000000;-0.000000;0.000000} | Endpoint {2,12:F6}' -f $Label,($Current - $Previous),$Current
}

$start = Get-BridgeValue
if ([math]::Abs($start - $weighted) -gt $tolerance) { throw 'Bridge starting value does not match Refute.' }
Write-BridgeStep 'Refute checkpoint' $start $start
$simplyOne = Get-BridgeValue -Discount $simplyRate
$simplyTwo = Get-BridgeValue -Discount $simplyRate -Growth $simplyGrowthProxy
$simplyThree = Get-BridgeValue -Discount $simplyRate -Growth $simplyGrowthProxy -TerminalRule GrowCash
$simplyFour = Get-BridgeValue -Discount $simplyRate -Growth $simplyGrowthProxy -TerminalRule GrowCash -CashAdd 0
$simplyFive = Get-BridgeValue -Discount $simplyRate -Growth $simplyGrowthProxy -TerminalRule GrowCash -CashAdd 0 -ShareCount $basicShares
Write-BridgeStep 'Simply rate' $start $simplyOne
Write-BridgeStep 'Simply terminal growth proxy' $simplyOne $simplyTwo
Write-BridgeStep 'Simply terminal cash extrapolation' $simplyTwo $simplyThree
Write-BridgeStep 'Simply omit separate excess assets' $simplyThree $simplyFour
Write-BridgeStep 'Simply basic shares proxy' $simplyFour $simplyFive

$firmCheckpoint = Get-BridgeValue -CashBasis Firm
$nambaseOptions = @{ CashBasis = 'Firm' }
$nambaseOptions.Midyear = $true
$nambaseTwo = Get-BridgeValue @nambaseOptions
$nambaseOptions.TerminalRule = 'GrowCash'
$nambaseThree = Get-BridgeValue @nambaseOptions
$nambaseOptions.CashAdd = $closingCash
$nambaseFour = Get-BridgeValue @nambaseOptions
$nambaseOptions.ShareCount = $basicShares
$nambaseFive = Get-BridgeValue @nambaseOptions
Write-BridgeStep 'Nambase owner to firm cash basis' $start $firmCheckpoint
Write-BridgeStep 'Nambase explicit midyear timing' $firmCheckpoint $nambaseTwo
Write-BridgeStep 'Nambase terminal cash extrapolation' $nambaseTwo $nambaseThree
Write-BridgeStep 'Nambase latest filed unrestricted cash' $nambaseThree $nambaseFour
Write-BridgeStep 'Nambase latest basic shares' $nambaseFour $nambaseFive
foreach ($outsideMethod in $nambaseMethods) {
    $afterRate = Get-BridgeValue @nambaseOptions -Discount ([decimal]$outsideMethod.Rate)
    $afterGrowth = Get-BridgeValue @nambaseOptions -Discount ([decimal]$outsideMethod.Rate) -Growth ([decimal]$outsideMethod.Growth)
    Write-BridgeStep "Nambase $($outsideMethod.Name) rate" $nambaseFive $afterRate
    Write-BridgeStep "Nambase $($outsideMethod.Name) terminal growth" $afterRate $afterGrowth
}

$fundamentalRate = Get-BridgeValue -CashBasis Firm -Discount $fundamentalyticsRate
$fundamentalHorizon = Get-BridgeValue -CashBasis Firm -Discount $fundamentalyticsRate -Years $fundamentalyticsYears
$fundamentalGrowth = Get-BridgeValue -CashBasis Firm -Discount $fundamentalyticsRate -Years $fundamentalyticsYears -Growth $fundamentalyticsGrowth
$fundamentalTerminal = Get-BridgeValue -CashBasis Firm -Discount $fundamentalyticsRate -Years $fundamentalyticsYears -Growth $fundamentalyticsGrowth -TerminalRule GrowCash
$fundamentalCash = Get-BridgeValue -CashBasis Firm -Discount $fundamentalyticsRate -Years $fundamentalyticsYears -Growth $fundamentalyticsGrowth -TerminalRule GrowCash -CashAdd $closingCash
Write-BridgeStep 'Fundamentalytics owner to firm cash basis' $start $firmCheckpoint
Write-BridgeStep 'Fundamentalytics rate' $firmCheckpoint $fundamentalRate
Write-BridgeStep 'Fundamentalytics five-year horizon' $fundamentalRate $fundamentalHorizon
Write-BridgeStep 'Fundamentalytics terminal growth' $fundamentalHorizon $fundamentalGrowth
Write-BridgeStep 'Fundamentalytics P5 cash extrapolation' $fundamentalGrowth $fundamentalTerminal
Write-BridgeStep 'Fundamentalytics filed cash proxy' $fundamentalTerminal $fundamentalCash

$residualStarting = Get-BridgeValue -ResidualIncome
if ([math]::Abs($residualStarting - $start) -gt $tolerance) { throw 'Clean surplus residual income does not reconcile.' }
$residualRate = Get-BridgeValue -ResidualIncome -Discount $fundamentalyticsEquityRate
Write-BridgeStep 'Fundamentalytics residual income identity' $start $residualStarting
Write-BridgeStep 'Fundamentalytics equity rate' $residualStarting $residualRate

function Get-PriceToBookBridge([decimal]$Discount) {
    $value = $probD * $creditValue
    foreach ($scenario in $cases) {
        $g = $scenario.Growth
        $previous = $scenario.Periods[8]
        $last = $scenario.Periods[9]
        $terminalRoeProxy = $last.NI / $previous.Equity
        $impliedBookMultiple = ($terminalRoeProxy - $g) / ($Discount - $g)
        $price = ($startingEquity * $impliedBookMultiple + $excessCash) / $shares
        $value += $scenario.Probability * [math]::Max($price,[decimal]0)
    }
    return $value
}
$priceToBook = Get-PriceToBookBridge $rate
$priceToBookRate = Get-PriceToBookBridge $fundamentalyticsEquityRate
Write-BridgeStep 'Fundamentalytics steady-state equity to book' $start $priceToBook
Write-BridgeStep 'Fundamentalytics price-to-book equity rate' $priceToBook $priceToBookRate

$marketRate = Get-BridgeValue -Discount $marketFairValueRate
$marketOptions = @{ Discount = $marketFairValueRate; Growth = $marketFairValueTerminalGrowth }
$marketTerminalGrowth = Get-BridgeValue @marketOptions
$marketOptions.TerminalRule = 'GrowCash'
$marketTerminalCash = Get-BridgeValue @marketOptions
$marketOptions.ExplicitCashGrowth = $marketFairValueAnnualGrowth
$marketPath = Get-BridgeValue @marketOptions
$marketOptions.CashAdd = [decimal]0
$marketCash = Get-BridgeValue @marketOptions
$marketHaircut = Get-BridgeValue @marketOptions -ValueFactor (1 - $marketFairValueHaircut)
Write-BridgeStep 'MarketFairValue detailed DCF rate' $start $marketRate
Write-BridgeStep 'MarketFairValue terminal growth' $marketRate $marketTerminalGrowth
Write-BridgeStep 'MarketFairValue terminal cash extrapolation' $marketTerminalGrowth $marketTerminalCash
Write-BridgeStep 'MarketFairValue 2% cash growth from model P1' $marketTerminalCash $marketPath
Write-BridgeStep 'MarketFairValue omit separate excess assets' $marketPath $marketCash
Write-BridgeStep 'MarketFairValue safety overlay' $marketCash $marketHaircut

function Get-DividendBridge([decimal]$Discount, [decimal]$CashAdd, [decimal]$Growth = 0) {
    $annualDividend = [decimal]4 * $declaredQuarterlyDividend
    $value = $probD * $creditValue
    foreach ($scenario in $cases) {
        $g = $scenario.Growth
        if ($Growth -gt 0) { $g = $Growth }
        $value += $scenario.Probability * ($annualDividend * (1 + $g) / ($Discount - $g) + $CashAdd / $shares)
    }
    return $value
}

$dividendBasis = Get-DividendBridge $rate $excessCash
$dividendCash = Get-DividendBridge $rate 0
$dividendGrowth = Get-DividendBridge $rate 0 $marketFairValueDividendGrowth
$dividendRate = Get-DividendBridge $marketFairValueDividendRate 0 $marketFairValueDividendGrowth
Write-BridgeStep 'MarketFairValue dividend-only basis' $start $dividendBasis
Write-BridgeStep 'MarketFairValue DDM omit separate cash' $dividendBasis $dividendCash
Write-BridgeStep 'MarketFairValue dividend growth' $dividendCash $dividendGrowth
Write-BridgeStep 'MarketFairValue dividend required return' $dividendGrowth $dividendRate
$graham = (1 - $probD) * (Get-DecimalSquareRoot ($grahamConstant * ($baseline.NetIncome / $shares) * ($bookEquity / $shares)))
Write-BridgeStep 'MarketFairValue Graham formula' $start $graham
$outsideComposite = [decimal]0
foreach ($component in $marketFairValueComponents) { $outsideComposite += [decimal]$component.Value * [decimal]$component.Weight }
'MarketFairValue listed component sum {0:F6}' -f $outsideComposite
