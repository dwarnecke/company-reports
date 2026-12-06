# Post-spin Corteva, November 30, 2026. USD millions and million shares.
# Inputs from MarketScreener Projected Income Statement and Items per share, retrieved November 30.
[decimal[]]$annualSalesConsensus = 7360,7426,7637
[decimal[]]$annualIncomeConsensus = 422,479.4,586.9
[decimal[]]$annualEPSConsensus = .6662,.7466,.9031
[decimal]$vendorShares = 667.304
[decimal]$consensusSalesQ426 = 2000
[decimal]$consensusIncomeQ426 = 23.3
[decimal[]]$consensusSales2027Q1ToQ3 = 1879,1862,1661
[decimal[]]$consensusIncome2027Q1ToQ3 = 225.2,148.7,43.86
[decimal]$decemberPartOfQuarter = 1 / [decimal]3

# Levin Capital Strategies, November 12 pre-call recap, page 3. Convention-only inputs.
[decimal]$levinRate = .09
[decimal]$levinShares = 667.3
[int]$levinHorizon = 5
[decimal]$levinGrowth = .02
[decimal]$levinMultiple = 8.5
# Independently derived indicative year-end net cash from the Nov. 12 Corteva call, p. 15.
[decimal]$managementDecemberNetCash = 1500 - 1000

# Model runoff schedules re-used only to isolate Levin's claim timing convention.
[decimal[]]$pensionRunoff = 40,35,30,25,25,20,20,15,15,10
[decimal[]]$legacyRunoff = 60,55,45,35,30,25,20,15,10,5
[decimal[]]$taxRunoff = 95,40,25,12,8,7,0,0,0,0
[decimal[]]$restructuringRunoff = 120,40,0,0,0,0,0,0,0,0
[decimal]$DProbability = .05

# Published screen conventions below are applied to the controlling model's inputs only.
# Penny & Moat methodology, The fair value step by step and The starter valuation.
[decimal]$exitMultipleCap = 25
[decimal]$earningsWeight = .50
# Corteva's first post-spin quarterly common dividend, declared October 23, 2026.
[decimal]$quarterDividend = .05
# GLS Equity CTVA fact sheet, Nine valuation models. Dollar basis from filings and Refute.
[decimal]$glsIncomeCapRate = .09
[decimal]$glsCashCapRate = .10
[decimal]$glsDividendRate = .10
[decimal]$glsDividendGrowth = .03
[decimal]$filedTTMIncome = 288
[decimal]$pensionAdjustedTTMCashFromOperations = 633
[decimal]$runAndMaintainCapex = 200

# Load valuation inputs and callable schedules from the independent Refute rebuild.
. "$PSScriptRoot\04-refute-valuation.ps1" | Out-Null

if (121 / ([decimal]1.10 * [decimal]1.10) -ne [decimal]100) {
    throw 'Known decimal discount result does not reconcile.'
}

$originalCases = [ordered]@{}
foreach ($id in $cases.Keys) {
    $originalCases[$id] = Get-RefutedValue $id $r $leverage $false $true $true $true $true
}

function Get-DecemberBoundaries([decimal[]]$annual, [decimal]$q426, [decimal[]]$q127ToQ327) {
    [decimal]$q427 = $annual[1] - ($q127ToQ327[0] + $q127ToQ327[1] + $q127ToQ327[2])
    [decimal]$q428 = $q427 / $annual[1] * $annual[2]
    return ($q426 * $decemberPartOfQuarter), ($q427 * $decemberPartOfQuarter), ($q428 * $decemberPartOfQuarter)
}

$salesDecember = Get-DecemberBoundaries $annualSalesConsensus $consensusSalesQ426 $consensusSales2027Q1ToQ3
$incomeDecember = Get-DecemberBoundaries $annualIncomeConsensus $consensusIncomeQ426 $consensusIncome2027Q1ToQ3
'Dec 2026/2027/2028 revenue {0:F6}, {1:F6}, {2:F6}; net income {3:F6}, {4:F6}, {5:F6}' -f
    $salesDecember[0],$salesDecember[1],$salesDecember[2],$incomeDecember[0],$incomeDecember[1],$incomeDecember[2]
'Outside annual income-implied EPS on vendor reported stock count {0:F6}, {1:F6}, {2:F6}; vendor EPS {3:F6}, {4:F6}, {5:F6}' -f
    ($annualIncomeConsensus[0]/$vendorShares),($annualIncomeConsensus[1]/$vendorShares),($annualIncomeConsensus[2]/$vendorShares),
    $annualEPSConsensus[0],$annualEPSConsensus[1],$annualEPSConsensus[2]

for ($period = 1; $period -le 2; $period++) {
    $index = $period - 1
    [decimal]$rebasedSales = $annualSalesConsensus[$period] + $salesDecember[$index] - $salesDecember[$period]
    [decimal]$rebasedIncome = $annualIncomeConsensus[$period] + $incomeDecember[$index] - $incomeDecember[$period]
    [decimal]$weightedSales = 0
    [decimal]$weightedIncome = 0
    [decimal]$goingConcernProbability = 0
    foreach ($id in $cases.Keys) {
        $row = $originalCases[$id].Schedule[$index]
        $weightedSales += $cases[$id].Probability * $row.Sales
        $weightedIncome += $cases[$id].Probability * $row.NI
        $goingConcernProbability += $cases[$id].Probability
    }
    if ($goingConcernProbability + $DProbability -ne 1) { throw 'Outcome probabilities do not reconcile.' }
    $mostLikely = $originalCases['A'].Schedule[$index]
    [decimal]$gap = $rebasedIncome - $mostLikely.NI
    [decimal]$scale = ($rebasedSales - $mostLikely.Sales) * ($mostLikely.NI / $mostLikely.Sales)
    [decimal]$basisAndMargin = $gap - $scale
    'P{0} MarketScreener {1:F6} {2:F6} {3:F6}; A {4:F6} {5:F6} {6:F6}' -f
        $period,$rebasedSales,$rebasedIncome,($rebasedIncome/$shareCount),$mostLikely.Sales,$mostLikely.NI,
        ($mostLikely.NI/$shareCount)
    'P{0} model ex-D weighted subtotal {1:F6} {2:F6} {3:F6}; conditional model {4:F6} {5:F6} {6:F6}' -f
        $period,$weightedSales,$weightedIncome,($weightedIncome/$shareCount),
        ($weightedSales/$goingConcernProbability),($weightedIncome/$goingConcernProbability),
        ($weightedIncome/$goingConcernProbability/$shareCount)
    'P{0} gap {1:F6}; scale {2:F6}; basis plus margin {3:F6}; A net margin {4:P6}; EPS denominator effect {5:F6}' -f
        $period,$gap,$scale,$basisAndMargin,($mostLikely.NI/$mostLikely.Sales),
        ($rebasedIncome / $shareCount - $rebasedIncome / $vendorShares)
}

function Get-BridgeValue {
    param(
        [decimal]$discountRate, [decimal]$denominator, [int]$horizon,
        [decimal]$growthOverride = -1, [switch]$firmCashFlow, [switch]$chargeAtFace,
        [decimal]$operatingCashFloor = $workingCash, [switch]$markYearEndNetCash,
        [switch]$useEbitdaMultiple
    )
    [decimal]$incrementalReturn = $r
    [decimal]$weightedValue = 0
    foreach ($id in $cases.Keys) {
        $plan = $cases[$id]
        $forecast = $originalCases[$id].Schedule
        $anchor = $forecast[$horizon - 1]
        [decimal]$g = $plan.G
        if ($growthOverride -ge 0) { $g = $growthOverride }
        [decimal]$debtBalance = $anchor.Debt
        [decimal]$pv = 0
        [decimal]$face = 0
        [decimal]$pvOtherOperatingAndRestructuring = 0
        [decimal]$growthFactor = 1
        for ($year = 1; $year -le 10; $year++) {
            $index = $year - 1
            [decimal]$selectedClaims = $pensionRunoff[$index] + $legacyRunoff[$index] +
                $taxRunoff[$index] + $plan.ExtraClaims[$index]
            $face += $selectedClaims
            if ($year -le $horizon) {
                $row = $forecast[$index]
                [decimal]$cashFlow = $row.OwnerCF
                [decimal]$afterTaxInterest = $row.Interest * (1 - $tax)
                [decimal]$borrowing = $row.Borrowing
                [decimal]$otherOperatingCash = $row.OtherOperating
            } else {
                $growthFactor *= 1 + $g
                [decimal]$nopat = $anchor.EBIT * (1 - $tax) * $growthFactor
                [decimal]$otherOperatingCash = $anchor.OtherOperating * $growthFactor
                [decimal]$cashInvestment = ($g / $incrementalReturn) * $nopat + $selectedClaims +
                    $restructuringRunoff[$index] - $plan.Credits[$index]
                [decimal]$afterTaxInterest = (Get-Coupon $debtBalance $year $plan.CreditRate) * (1 - $tax)
                [decimal]$borrowing = $leverage * $cashInvestment
                [decimal]$cashFlow = $nopat - $otherOperatingCash - $cashInvestment +
                    $borrowing - $afterTaxInterest - $preferredCash
                $debtBalance += $borrowing
            }
            if ($firmCashFlow) { $cashFlow += $afterTaxInterest + $preferredCash - $borrowing }
            if ($chargeAtFace) { $cashFlow += $selectedClaims }
            [decimal]$factor = Get-PresentFactor $discountRate $year
            $pv += $cashFlow * $factor
            $pvOtherOperatingAndRestructuring += ($otherOperatingCash + $restructuringRunoff[$index]) * $factor
        }

        $growthFactor *= 1 + $g
        [decimal]$nopat11 = $anchor.EBIT * (1 - $tax) * $growthFactor
        [decimal]$otherOperating11 = $anchor.OtherOperating * $growthFactor
        [decimal]$terminalInvestment = ($g / $incrementalReturn) * $nopat11
        [decimal]$terminalFCFF = $nopat11 - $otherOperating11 - $terminalInvestment
        [decimal]$terminal = $terminalFCFF / ($discountRate - $g)
        [decimal]$financialAdjustment = 0
        if ($firmCashFlow) {
            $financialAdjustment = -$fundingDebt - $preferred
        } else {
            [decimal]$growingDebtInterest = ($leverage * $terminalInvestment / $g) * $plan.CreditRate * (1 - $tax)
            [decimal]$levelInterestAndPreferred = $debtBalance * $plan.CreditRate * (1 - $tax) -
                $growingDebtInterest + $preferredCash
            $terminal = ($terminalFCFF + $leverage * $terminalInvestment - $growingDebtInterest) /
                ($discountRate - $g) - $levelInterestAndPreferred / $discountRate
        }
        [decimal]$yearTenFactor = Get-PresentFactor $discountRate 10
        [decimal]$totalOperating = $pv + $terminal * $yearTenFactor
        if ($useEbitdaMultiple) {
            $early = $forecast[0]
            [decimal]$calendar27Ebitda = ($early.EBIT + $early.DA - $p1Quarter[1] / 3) / (1 - $decemberWeight)
            $totalOperating = $levinMultiple * $calendar27Ebitda - $pvOtherOperatingAndRestructuring -
                $otherOperating11 / ($discountRate - $g) * $yearTenFactor
        }
        [decimal]$assets = $standaloneCash + $cashThroughCutoff + $marketable - $operatingCashFloor
        if ($markYearEndNetCash) { $assets = $managementDecemberNetCash + $fundingDebt }
        [decimal]$equity = $totalOperating + $assets + $financialAdjustment
        if ($chargeAtFace) { $equity -= $face }
        $weightedValue += $plan.Probability * [Math]::Max([decimal]0, $equity / $denominator)
        if ($useEbitdaMultiple) {
            Write-Information ('Standalone FY27 EBITDA for multiples method {0} {1:F6}' -f $id,$calendar27Ebitda) -InformationAction Continue
        }
    }
    $weightedValue += $DProbability * (Get-Distress $discountRate).Value * $shareCount / $denominator
    return $weightedValue
}

function Write-BridgeStep([string]$description, [decimal]$previous, [decimal]$value) {
    '{0,-36} {1:F8} {2:+0.00000000;-0.00000000;0.00000000}' -f $description,$value,($value-$previous)
}
[decimal]$baseline = 0
foreach ($id in $cases.Keys) { $baseline += $cases[$id].Probability * $originalCases[$id].Value }
$baseline += $DProbability * (Get-Distress $r).Value
[decimal]$independentBaseline = Get-BridgeValue $r $shareCount 10
if ([Math]::Abs($independentBaseline - $baseline) -gt [decimal]0.000001) { throw 'Bridge must start at Refute.' }

Write-BridgeStep 'Refute' $baseline $baseline
$morningstarFirm = Get-BridgeValue $r $shareCount 10 -firmCashFlow
Write-BridgeStep 'Morningstar firm cash flow' $baseline $morningstarFirm

$step1 = Get-BridgeValue $levinRate $shareCount 10
Write-BridgeStep 'Levin discount rate' $baseline $step1
$step2 = Get-BridgeValue $levinRate $levinShares 10
Write-BridgeStep 'Levin denominator' $step1 $step2
$step3 = Get-BridgeValue $levinRate $levinShares $levinHorizon
Write-BridgeStep 'Levin explicit horizon' $step2 $step3
$step4 = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth
Write-BridgeStep 'Levin terminal growth' $step3 $step4
$step5 = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth -firmCashFlow
Write-BridgeStep 'Levin firm cash flow' $step4 $step5
$step6 = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth -firmCashFlow -chargeAtFace
Write-BridgeStep 'Levin charge claims at face' $step5 $step6
$step7 = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth -firmCashFlow -chargeAtFace -operatingCashFloor 0
Write-BridgeStep 'Levin all cash in equity bridge' $step6 $step7
$step8 = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth -firmCashFlow -chargeAtFace -operatingCashFloor 0 -markYearEndNetCash
Write-BridgeStep 'Levin year-end cash mark' $step7 $step8
$multipleValue = Get-BridgeValue $levinRate $levinShares $levinHorizon $levinGrowth -firmCashFlow -chargeAtFace -operatingCashFloor 0 -markYearEndNetCash -useEbitdaMultiple
Write-BridgeStep 'Levin EBITDA multiple check' $step8 $multipleValue



[decimal]$annualizedDividend = 4 * $quarterDividend
[decimal]$withDividendOnly = 0
[decimal]$withPennyExitCap = 0
[decimal]$goingConcernWeight = 0
foreach ($id in $cases.Keys) {
    $goingConcernWeight += $cases[$id].Probability
    [decimal]$pvDividend = 0
    $forward = $originalCases[$id]
    foreach ($row in $forward.Schedule) {
        [decimal]$dividendProxy = $annualizedDividend * $row.Sales / $pfYearSales
        $pvDividend += $dividendProxy * (Get-PresentFactor $r $row.Year)
    }
    [decimal]$terminalCap = $exitMultipleCap *
        ($earningsWeight * $forward.Schedule[-1].NI + (1 - $earningsWeight) * $forward.Schedule[-1].OwnerCF)
    $withDividendOnly += $cases[$id].Probability * (($excess + $forward.PVTerminal) / $shareCount + $pvDividend)
    $withPennyExitCap += $cases[$id].Probability *
        (($excess + $terminalCap * (Get-PresentFactor $r 10)) / $shareCount + $pvDividend)
}
Write-BridgeStep 'Penny same ten-year horizon' $baseline $baseline
Write-BridgeStep 'Penny annual dividends only' $baseline $withDividendOnly
Write-BridgeStep 'Penny 25x ceiling on exit' $withDividendOnly $withPennyExitCap
[decimal]$earningsPower = $goingConcernWeight * $filedTTMIncome / $shareCount / $glsIncomeCapRate
[decimal]$cashCap = $goingConcernWeight * ($pensionAdjustedTTMCashFromOperations - $runAndMaintainCapex) /
    $shareCount / $glsCashCapRate
[decimal]$dividendDiscount = $goingConcernWeight * $annualizedDividend * (1 + $glsDividendGrowth) /
    ($glsDividendRate - $glsDividendGrowth)
Write-BridgeStep 'GLS EPV on standalone GAAP' $baseline $earningsPower
Write-BridgeStep 'GLS 10 Cap post-spin scope' $baseline $cashCap
Write-BridgeStep 'GLS DDM annualized dividend' $baseline $dividendDiscount



