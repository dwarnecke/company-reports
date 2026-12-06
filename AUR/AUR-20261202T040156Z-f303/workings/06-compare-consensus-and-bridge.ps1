$ErrorActionPreference = 'Stop'

# USD millions unless described as a rate or USD per share.
# MarketScreener, December 1, 2026 display, Financials > Projected Income Statement.
$annual = @{
    2026 = @{ Sales=9.115D; EBIT=-1004D; EBT=-977.3D; NI=-976.9D; EPS=-.4883D }
    2027 = @{ Sales=150D; EBIT=-1024D; EBT=-1018D; NI=-1018D; EPS=-.4825D }
    2028 = @{ Sales=803.5D; EBIT=-771.1D; EBT=-773.1D; NI=-772.9D; EPS=-.3482D }
}
$fourthQuarter = @{
    2026 = @{ Sales=3.161D; EBIT=-251.5D; EBT=-253.8D; NI=-253.8D }
    2027 = @{ Sales=70.6D; EBIT=-276.2D; EBT=-272.2D; NI=-272.2D }
    2028 = @{}
}
$firstThree2028 = @(
    @{ Sales=100D; EBIT=-232D; EBT=-217D; NI=-217D }
    @{ Sales=122D; EBIT=-215D; EBT=-200D; NI=-200D }
    @{ Sales=197.9D; EBIT=-170D; EBT=-155D; NI=-155D }
)
# Simply Wall St, December 1 stock valuation, DCF section.
$sws = @{ Discount=.0861D; GrowthApprox=.0391D; LastCashFlow=10100D; TerminalValue=223600D; Equity=118100D; PerShare=58.46D }
$narrativeRate = .086D  # Simply Wall St, November 24 article, analyst-consensus narrative.
$capitalConviction = @{ Discount=.145D; Growth=.025D; ExplicitYears=9; Shares=3370D; FairValue=.74D }
$macroaxis = @{ Wacc=.1713D; Growth=.02D }
$lastFiledBasic = (1730329427D + 290118430D) / 1000000D

# Load the audited Refute drivers and engine. Its production calculations stay intact.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '05-refute-independent-dcf.ps1') -Raw
$reportStart = $source.IndexOf('$ltm = @{}')
$rateAnchor = '$returnTerminal = $Rate'
$carryAnchor = 'Period=$year; End=$asOf.AddYears($year); Sales=$sales'
if ($reportStart -lt 0 -or !$source.Contains($rateAnchor) -or !$source.Contains($carryAnchor)) { throw 'Refute definitions or diagnostic anchors are missing.' }
$definitions = $source.Substring(0,$reportStart).Replace($rateAnchor,'$returnTerminal = $terminalReturnForCompare')
$definitions = $definitions.Replace($carryAnchor, $carryAnchor + '; NewNolRemaining=$taxCarry.New')
. ([scriptblock]::Create($definitions))
if (121D / (Get-DiscountFactor .10D 2) -ne 100D) { throw 'Decimal PV check failed.' }

$fields = @('Sales','EBIT','EBT','NI')
foreach ($field in $fields) {
    $firstThree = 0D
    foreach ($quarter in $firstThree2028) { $firstThree += $quarter[$field] }
    $fourthQuarter[2028][$field] = $annual[2028][$field] - $firstThree
}

function Measure-WeightedDiagnostic([decimal]$Rate, [decimal]$TerminalReturn, [decimal]$G, [decimal]$ShareCount, [int]$Years=10) {
    # A diagnostic rate move leaves the numeric terminal R intact unless changed in a separate row.
    $terminalReturnForCompare = $TerminalReturn
    $growth = $G
    $shares = $ShareCount
    $weighted = 0D
    foreach ($plan in $scenarios) {
        $outcome = Measure-Concern $plan $Rate $false $true $false $false
        $value = $outcome.Floored
        if ($Years -ne 10) {
            # Shortcut only when one-off amortization is fully run off at the proposed horizon.
            $last = $outcome.Rows[$Years-1]
            if ($last.IP -ne 0D) { throw "The legacy technology is still held at P$Years." }
            $periodValue = 0D
            foreach ($row in $outcome.Rows) { if ($row.Period -le $Years) { $periodValue += $row.PV } }
            $terminalEbit = ($last.EBIT + $last.LegacyDa) * (1D + $G)
            $nopat = $terminalEbit * (1D-$benchmarkNetOperatingTax)
            $terminalCash = $nopat * (1D-$G/$TerminalReturn)
            $terminalPv = $terminalCash / ($Rate-$G) / (Get-DiscountFactor $Rate $Years)
            $futureCarry = @{ Filed=0D; New=$last.NewNolRemaining; Credit=0D }
            $taxPv = 0D
            $annualEbit = $terminalEbit
            for ($year=$Years+1; $futureCarry.New -gt 0D -and $year -le 210; $year++) {
                $taxPv += ($annualEbit*$benchmarkNetOperatingTax - (Measure-Tax $annualEbit $futureCarry $true)) / (Get-DiscountFactor $Rate $year)
                $annualEbit *= 1D+$G
            }
            if ($futureCarry.New -gt 0D) { throw 'Diagnostic tax carryforward did not run off.' }
            $value = [math]::Max(0D, $periodValue+$terminalPv+$taxPv+$surplusAssets) / $ShareCount
        }
        $weighted += $plan.Probability * $value
    }
    return $weighted + $distress.Probability * (Measure-Distress $Rate).Floored
}

$terminalReturnForCompare = $discount
$model = foreach ($plan in $scenarios) { Measure-Concern $plan $discount $false $true $false $false }
$mode = $model | Sort-Object Probability -Descending | Select-Object -First 1
$fourthQuarterFraction = 30D / 92D
$basisTolerance = .000000001D
'Annual vendor date inputs and September-to-December stubs, in USDm'
foreach ($fiscalYear in 2026..2028) {
    '{0}: annual revenue {1}; EBIT {2}; EBT {3}; NI {4}; native EPS {5}; Q4 revenue {6}; EBIT {7}; EBT {8}; NI {9}' -f $fiscalYear,$annual[$fiscalYear].Sales,$annual[$fiscalYear].EBIT,$annual[$fiscalYear].EBT,$annual[$fiscalYear].NI,$annual[$fiscalYear].EPS,$fourthQuarter[$fiscalYear].Sales,$fourthQuarter[$fiscalYear].EBIT,$fourthQuarter[$fiscalYear].EBT,$fourthQuarter[$fiscalYear].NI
}

'Consensus rebasing and gap (consensus less most-likely outcome)'
foreach ($period in 1..2) {
    $year = 2026 + $period
    $consensus = @{}
    foreach ($field in $fields) {
        $consensus[$field] = $annual[$year][$field] + $fourthQuarterFraction * ($fourthQuarter[$year-1][$field] - $fourthQuarter[$year][$field])
    }
    $b = $mode.Rows[$period-1]
    $weightedSales = 0D
    $weightedIncome = 0D
    foreach ($outcome in $model) {
        $weightedSales += $outcome.Probability * $outcome.Rows[$period-1].Sales
        $weightedIncome += $outcome.Probability * $outcome.Rows[$period-1].NI
    }
    $nonOp = $consensus.EBT - $consensus.EBIT
    $taxLine = $consensus.NI - $consensus.EBT
    $modelBasis = $b.NI - $b.EBIT
    $basis = $nonOp + $taxLine - $modelBasis
    $scale = ($consensus.Sales - $b.Sales) * ($b.NI / $b.Sales)
    $gap = $consensus.NI - $b.NI
    $remainingMargin = $consensus.EBIT - $b.EBIT - $scale
    if ([math]::Abs([decimal]($gap-$basis-$scale-$remainingMargin)) -gt $basisTolerance) { throw "The P$period gap does not reconcile." }
    'P{0}: consensus sales {1:F6}; net income {2:F6}; EPS {3:F8}; EBIT {4:F6}; EBT {5:F6}' -f $period,$consensus.Sales,$consensus.NI,($consensus.NI/$shares),$consensus.EBIT,$consensus.EBT
    'P{0}: weighted operating contribution sales {1:F6}; NI {2:F6}; EPS {3:F8}; most-likely {4} sales {5:F6}; NI {6:F6}; EPS {7:F8}' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$shares),$mode.Id,$b.Sales,$b.NI,($b.NI/$shares)
    'P{0}: gap {1:F6}; basis proxy {2:F6} (pre-tax nonop {3:F6}; NI less EBT {4:F6}; modeled NI less EBIT {5:F6}); scale {6:F6}; margin residual {7:F6}; bare scale-excluded residual {8:F6}' -f $period,$gap,$basis,$nonOp,$taxLine,$modelBasis,$scale,$remainingMargin,($gap-$scale)
}

$base = Measure-WeightedDiagnostic $discount $discount $growth $shares
if ([math]::Abs([decimal]($base-1.2874655565D)) -gt .000000001D) { throw 'The Compare base does not match Refute.' }
$discountOnly = Measure-WeightedDiagnostic $sws.Discount $discount $growth $shares
$growthStep = Measure-WeightedDiagnostic $sws.Discount $discount $sws.GrowthApprox $shares
$impliedBasic = $sws.Equity / $sws.PerShare
$sharesStep = Measure-WeightedDiagnostic $sws.Discount $discount $sws.GrowthApprox $impliedBasic
$narrativeStep = Measure-WeightedDiagnostic $narrativeRate $discount $growth $shares
$impliedGrowth = ($sws.Discount * $sws.TerminalValue - $sws.LastCashFlow) / ($sws.TerminalValue + $sws.LastCashFlow)
'Base {0:F10}; model shares {1:F6}; latest legal basic {2:F6}' -f $base,$shares,$lastFiledBasic
'SWS bridge rate {0:P4} value {1:F8} change {2:+0.00000000;-0.00000000;0.00000000}; growth {3:P4} value {4:F8} change {5:+0.00000000;-0.00000000;0.00000000}; basic {6:F6} value {7:F8} change {8:+0.00000000;-0.00000000;0.00000000}' -f $sws.Discount,$discountOnly,($discountOnly-$base),$sws.GrowthApprox,$growthStep,($growthStep-$discountOnly),$impliedBasic,$sharesStep,($sharesStep-$growthStep)
'SWS rounded Gordon inputs imply g {0:P5}; externally reported value minus bridged value {1:F8}' -f $impliedGrowth,($sws.PerShare-$sharesStep)
'SWS consensus narrative rate {0:P4} value {1:F8} change {2:+0.00000000;-0.00000000;0.00000000}' -f $narrativeRate,$narrativeStep,($narrativeStep-$base)
'Morningstar FCFF at the same rate, horizon and R: value {0:F8}; change +0.00000000 with no interest or funded debt.' -f $base

$ccRate = Measure-WeightedDiagnostic $capitalConviction.Discount $discount $growth $shares
$ccGrowth = Measure-WeightedDiagnostic $capitalConviction.Discount $discount $capitalConviction.Growth $shares
$ccHorizon = Measure-WeightedDiagnostic $capitalConviction.Discount $discount $capitalConviction.Growth $shares $capitalConviction.ExplicitYears
$ccShares = Measure-WeightedDiagnostic $capitalConviction.Discount $discount $capitalConviction.Growth $capitalConviction.Shares $capitalConviction.ExplicitYears
'C&C bridge rate {0:F8}, effect {1:F8}; growth {2:F8}, effect {3:F8}; horizon {4:F8}, effect {5:F8}; shares {6:F8}, effect {7:F8}; reported less bridged {8:F8}' -f $ccRate,($ccRate-$base),$ccGrowth,($ccGrowth-$ccRate),$ccHorizon,($ccHorizon-$ccGrowth),$ccShares,($ccShares-$ccHorizon),($capitalConviction.FairValue-$ccShares)

$macroRate = Measure-WeightedDiagnostic $macroaxis.Wacc $discount $growth $shares
$macroGrowth = Measure-WeightedDiagnostic $macroaxis.Wacc $discount $macroaxis.Growth $shares
'Macroaxis disclosed WACC only {0:F8}, effect {1:F8}; then growth {2:F8}, effect {3:F8}' -f $macroRate,($macroRate-$base),$macroGrowth,($macroGrowth-$macroRate)
