$ErrorActionPreference = 'Stop'

# USD millions, except per-share and rate figures. Annual and quarterly values
# are displayed in MarketScreener Canada's CAT projected income statements.
# 2028 Q4 is the annual estimate less the three published quarters.
$annualRevenue = [decimal[]]@(79365,88577,98376)
$annualIncome = [decimal[]]@(12244,14272,16606)
$q4Revenue = [decimal[]]@(20770,22945,0)
$q4Income = [decimal[]]@(3006,3624,0)
$firstThree2028Revenue = [decimal[]]@(21495,25036,25728)
$firstThree2028Income = [decimal[]]@(3198,4465,4504)
$decemberShare = [decimal]1 / [decimal]3
# CAT Q3 2026 Form 10-Q Notes 1 and 19, and FY2025 Form 10-K Note 5.
$historicInvestmentIncome = [decimal[]]@(416,280,395)
$q3IeepaRecovery = [decimal]128
$q3Shares = [decimal]460.9
$q3AdjustedEps = [decimal]7.20

# C1 gives weight to demonstrated substitution by non-CAT onsite suppliers.
# Values and operating drivers are the Refute-stage revision 3.
$compareWeights = [ordered]@{W1=[decimal]0.60; W2=[decimal]0.30; W3=[decimal]0.08; W4=[decimal]0.02}
$morningstarPriorRate = [decimal]0.086
$morningstarExplicit = 5
$morningstarPerpetual = [decimal]0.03
$morningstarFadeGrowth = [decimal]0.05
$morningstarFadeInvestment = [decimal]0.16
$morningstarIllustrativeFade = 15
$sahotaRate = [decimal]0.095
$sahotaHorizon = 5
$sahotaGrowth = [decimal]0.02
$sahotaShares = [decimal]459.4
$sahotaSecuritiesFilter = [decimal]1572
$slateRate = [decimal]0.088
$slateCashMargin = [decimal]0.157
$slateInitialGrowth = [decimal]0.031
$slateFinalGrowth = [decimal]0.025
$slateRevenueBase = [decimal]67589
$slateGrowthCapital = [decimal]0.23 + [decimal]0.17
$slateAlternateRate = [decimal]0.0494 + [decimal]0.05
$slateProjectedDebt = [decimal]36200
$slateProjectedCash = [decimal]7900
$alRate = [decimal]0.1396
$alHorizon = 5
$alTerminal = [decimal]0.022
$alStageGrowth = [decimal]0.07

if (([decimal]12 + ([decimal]6-[decimal]9)/[decimal]3) -ne [decimal]11) {
    throw 'Known annual rebase failed.'
}

. (Join-Path $PSScriptRoot '04-refute-independent.ps1') | Out-Null
$refuteWeights = [ordered]@{W1=$scenarios.W1.Probability; W2=$scenarios.W2.Probability; W3=$scenarios.W3.Probability; W4=$w4Probability}
$refute = @{}
foreach ($id in $scenarios.Keys) { $refute[$id] = $all["3-$id"] }
$recovery = Rebuild-Recovery 3
Assert-Near (Sum-Decimal ([decimal[]]($compareWeights.Values))) 1 'Compare weights'
$q4Revenue[2] = $annualRevenue[2] - (Sum-Decimal $firstThree2028Revenue)
$q4Income[2] = $annualIncome[2] - (Sum-Decimal $firstThree2028Income)
Print-Line @('Residual FY2028 Q4', $q4Revenue[2],$q4Income[2])
$ttmInvestmentIncome = $historicInvestmentIncome[0]-$historicInvestmentIncome[1]+$historicInvestmentIncome[2]
$q3TariffEps = $q3IeepaRecovery*(1-$tax)/$q3Shares
Print-Line @('BASIS CHECKS',$ttmInvestmentIncome,$q3TariffEps,($q3AdjustedEps-$q3TariffEps))

foreach ($period in 1..2) {
    $j = $period-1
    $outsideRevenue = $annualRevenue[$period]+$decemberShare*($q4Revenue[$j]-$q4Revenue[$period])
    $outsideNet = $annualIncome[$period]+$decemberShare*($q4Income[$j]-$q4Income[$period])
    $w1 = $refute.W1.Rows[$j]
    Print-Line @('CONSENSUS',$period,$outsideRevenue,$outsideNet,($outsideNet/$common))
    Print-Line @('W1',$period,$w1.Revenue,$w1.NI,($w1.NI/$common),($w1.NI/$w1.Revenue))
    foreach ($weightSet in @($refuteWeights,$compareWeights)) {
        $weightedRevenue = [decimal]0
        $weightedNet = [decimal]0
        foreach ($id in $scenarios.Keys) {
            $row = $refute[$id].Rows[$j]
            $weightedRevenue += $row.Revenue*$weightSet[$id]
            $weightedNet += $row.NI*$weightSet[$id]
        }
        Print-Line @('WEIGHTED',$period,$weightSet.W1,$weightedRevenue,$weightedNet,($weightedNet/$common),
            ($weightedRevenue/(1-$weightSet.W4)),($weightedNet/(1-$weightSet.W4)),($weightedNet/(1-$weightSet.W4)/$common))
    }
    $gap = $outsideNet-$w1.NI
    $scale = ($outsideRevenue-$w1.Revenue)*$w1.NI/$w1.Revenue
    Print-Line @('GAP',$period,$gap,$scale,($gap-$scale))
}

$refuteWeighted = $recovery.Value*$w4Probability
$compareWeighted = $recovery.Value*$compareWeights.W4
$opening = Opening-Position 3
foreach ($id in $scenarios.Keys) {
    $view = $refute[$id]
    $refuteWeighted += $view.Value*$refuteWeights[$id]
    $compareWeighted += $view.Value*$compareWeights[$id]
    $ramp = ($view.Rows[9].CapexM/$view.Rows[9].MP) - (Anchor-Ratio $scenarios[$id].Capital[0] 10)
    Print-Line @('OUTCOME',$id,$refuteWeights[$id],$compareWeights[$id],$view.Value,
        ((Rebuild-Outcome $id 3 ($r-[decimal]0.01) $ramp).Value),
        ((Rebuild-Outcome $id 3 ($r+[decimal]0.01) $ramp).Value),
        ((Rebuild-Outcome $id 3 $r $ramp 'unlevered investment').Value),
        ((Rebuild-Outcome $id 3 $r $ramp 'held ratios').Value))
}
Print-Line @('OUTCOME','W4',$refuteWeights.W4,$compareWeights.W4,$recovery.Value)
Print-Line @('VALUATION',$refuteWeighted,$compareWeighted,($compareWeighted-$refuteWeighted))

# Bridge diagnostics. The operating forecast above never references these.
# For enterprise cash flows, reverse ordinary financing in the forecast and
# deduct opening ordinary debt once. Captive program debt stays operating.
function Get-BridgeValue {
    param([hashtable]$Options)
    $weighted = [decimal]0
    $rate = [decimal]$Options.Rate
    $horizon = [int]$Options.Horizon
    $mode = $Options.Basis

    foreach ($id in $scenarios.Keys) {
        $view = $refute[$id]
        $g = [decimal]$scenarios[$id].G
        if ($Options.ContainsKey('G')) { $g = $Options.G }
        $terminalReturn = $view.Return
        if ($Options.RAtCost) { $terminalReturn = $rate }
        $excess = $view.Excess
        $priorM = [decimal]$opening.DebtM
        $priorF = [decimal]$opening.DebtF
        $value = [decimal]0
        $denom = [decimal]1
        $thematicRevenue = [decimal]$trailing.Revenue
        if ($Options.SlateBase) { $thematicRevenue = $slateRevenueBase }
        $previousSales = $thematicRevenue
        $earningsRunRate = $view.Rows[0].NI

        foreach ($year in 1..$horizon) {
            $row = $view.Rows[$year-1]
            $flow = $row.CF
            $sales = $row.Revenue
            if ($Options.SlateGrowth) {
                $nextGrowth = $slateInitialGrowth
                if ($year -gt 5) {
                    $nextGrowth -= ($slateInitialGrowth-$slateFinalGrowth)*[decimal]($year-5)/[decimal]5
                }
                $thematicRevenue *= 1+$nextGrowth
                $sales = $thematicRevenue
            }
            if ($mode -eq 'FCFF') {
                $flow += ($priorM*$row.DebtRateM+$priorF*$row.DebtRateF)*(1-$tax)-$row.NewDebt
            } elseif ($mode -eq 'Earnings') {
                $flow = $row.NI
                if ($Options.AlStageGrowth) {
                    if ($year -gt 1) { $earningsRunRate *= 1+$alStageGrowth }
                    $flow = $earningsRunRate
                }
            } elseif ($mode -eq 'CashMargin') {
                $flow = $sales*$slateCashMargin
                if ($Options.SlateCapital) { $flow -= ($sales-$previousSales)*$slateGrowthCapital }
            }
            $denom /= 1+$rate
            $value += $flow*$denom
            $previousSales = $sales
            $priorM = $row.DebtM
            $priorF = $row.DebtF
        }

        $lastRow = $view.Rows[$horizon-1]
        $grossNopat = $lastRow.EBIT*(1-$tax)
        $otherOperating = $lastRow.MP*($licenseRate*(1-$tax)+$affiliateRate)
        if ($Options.Fade) {
            $fadeYears = [int]$Options.Fade
            if ($id -eq 'W3') { $fadeYears = 1 }
            $fadeGrowth = $g
            if ($Options.ContainsKey('FadeGrowth')) { $fadeGrowth = $Options.FadeGrowth }
            foreach ($step in 1..$fadeYears) {
                $grossNopat *= 1+$fadeGrowth
                $otherOperating *= 1+$fadeGrowth
                $stepReturn = $view.Return + ($terminalReturn-$view.Return)*[decimal]$step/[decimal]$fadeYears
                $reinvest = $fadeGrowth/$stepReturn
                if ($Options.ContainsKey('FadeInvestment')) { $reinvest = $Options.FadeInvestment }
                $denom /= 1+$rate
                $value += ($grossNopat*(1-$reinvest)+$otherOperating)*$denom
            }
        }
        $grossNopat *= 1+$g
        $otherOperating *= 1+$g
        $netInvestment = $grossNopat*$g/$terminalReturn
        $terminal = $grossNopat + $otherOperating - $netInvestment
        if ($mode -eq 'Owner') {
            $terminal += $L*$netInvestment - ($lastRow.DebtM*$lastRow.DebtRateM+$lastRow.DebtF*$lastRow.DebtRateF)*(1-$tax)
        } elseif ($mode -eq 'Earnings') {
            $terminal += $netInvestment - ($lastRow.DebtM*$lastRow.DebtRateM+$lastRow.DebtF*$lastRow.DebtRateF)*(1-$tax)
            if ($Options.AlStageGrowth) { $terminal = $earningsRunRate*(1+$g) }
        } elseif ($mode -eq 'CashMargin') {
            $lastSales = $lastRow.Revenue
            if ($Options.SlateGrowth) { $lastSales = $thematicRevenue }
            $terminal = $lastSales*(1+$g)*$slateCashMargin
            if ($Options.SlateCapital) { $terminal -= $lastSales*$g*$slateGrowthCapital }
        }
        $assetsNet = $excess
        if ($mode -in @('FCFF','CashMargin')) { $assetsNet -= $ordinaryDebt }
        if ($Options.SlateBalance) { $assetsNet = $slateProjectedCash-$slateProjectedDebt }
        $weighted += $compareWeights[$id]*[math]::Max([decimal]0,($value+$terminal*$denom/($rate-$g)+$assetsNet)/$common)
    }
    $weighted
}

# Sahota's diagnostic keeps the model's captive equity stream while moving
# the industrial cash flow to the outside cash-flow basis and discount rate.
function Get-IndustrialBridge {
    param([hashtable]$Options)
    $weighted = [decimal]0
    $rateM = [decimal]$Options.Rate
    $horizonM = [int]$Options.Horizon
    $shares = [decimal]$Options.Shares
    foreach ($id in $scenarios.Keys) {
        $view = $refute[$id]
        $gF = [decimal]$scenarios[$id].G
        $gM = $gF
        if ($Options.ContainsKey('G')) { $gM = $Options.G }
        $openingM = [decimal]$opening.DebtM
        $openingF = [decimal]$opening.DebtF
        $priorCredit = $opening.Credit
        $creditScale = 1-$opening.ProgramRatio
        $industrialPV = [decimal]0
        $financePV = [decimal]0
        $factorM = [decimal]1
        $factorF = [decimal]1
        $elements = [System.Collections.Generic.List[object]]::new()
        foreach ($row in $view.Rows) {
            $programInterest = $priorCredit*$opening.ProgramRatio*$dedicatedRate
            $financeInterest = $openingF*$row.DebtRateF
            $financeEbit = $row.FundingCoverage*($financeInterest+$programInterest)-$programInterest
            $financeNetCapex = $row.FinanceSales*($financeCapexRatio-$financeDaRatio-$financeSaleRatio)
            if ($row.Year -eq 1) {
                $financeNetCapex += ($q4FAssetChange-$q4FinanceSales*($financeCapexRatio-$financeDaRatio-$financeSaleRatio))/$([decimal]3)
            }
            $financeReinvestment = $financeNetCapex+$row.NetCreditAdd
            $financeBorrow = $L*$financeReinvestment
            $financeCF = ($financeEbit-$financeInterest)*(1-$tax)-$financeReinvestment+$financeBorrow
            $industrialFCFF = $row.CF-$financeCF+$openingM*$row.DebtRateM*(1-$tax)-($row.NewDebt-$financeBorrow)
            if ($row.Year -le $horizonM) {
                $factorM /= 1+$rateM
                $industrialPV += $industrialFCFF*$factorM
            }
            $factorF /= 1+$r
            $financePV += $financeCF*$factorF
            $elements.Add(@{FinanceEBIT=$financeEbit; FinanceNetCapex=$financeNetCapex})
            $openingM = $row.DebtM
            $openingF = $row.DebtF
            $priorCredit = $row.Credit/$creditScale
        }
        $last = $view.Rows[9]
        $f = $elements[9]
        $financeTerminalInvestment = $f.FinanceNetCapex*(1+$gF)+$last.Credit*$gF
        $financeTerminalNI = ($f.FinanceEBIT*(1+$gF)-$last.DebtF*$last.DebtRateF)*(1-$tax)
        $financePV += ($financeTerminalNI-(1-$L)*$financeTerminalInvestment)*$factorF/($r-$gF)
        $industrialNopat10 = ($last.EBIT-$f.FinanceEBIT)*(1-$tax)
        $impliedIndustrialReturn = ($industrialNopat10*(1+$gF)*$gF)/($view.Reinvestment-$financeTerminalInvestment)
        $endM = $view.Rows[$horizonM-1]
        $industrialNopat = ($endM.EBIT-$elements[$horizonM-1].FinanceEBIT)*(1-$tax)*(1+$gM)
        $industrialOther = $endM.MP*(1+$gM)*($licenseRate*(1-$tax)+$affiliateRate)
        $industrialInvestment = $industrialNopat*$gM/$impliedIndustrialReturn
        $industrialPV += ($industrialNopat+$industrialOther-$industrialInvestment)*$factorM/($rateM-$gM)
        $securities = [decimal]0
        if ($Options.ExcludeSecurities) { $securities = $sahotaSecuritiesFilter }
        $value = ($industrialPV + $financePV + $view.Excess - $opening.DebtM - $securities)/$shares
        $weighted += $compareWeights[$id]*[math]::Max([decimal]0,$value)
    }
    $weighted
}

function Write-Step {
    param([string]$Method,[string]$Step,[decimal]$Value,[decimal]$Prior)
    Print-Line @('BRIDGE',$Method,$Step,$Value,($Value-$Prior))
}

$starting = @{Rate=$r; Horizon=10; Basis='Owner'}
Assert-Near (Get-BridgeValue $starting) $compareWeighted 'Bridge original valuation'
$current = $starting.Clone()
$previous = $compareWeighted
$current.Basis = 'FCFF'
foreach ($change in @(
    @('FCFF','Basis','FCFF'),
    @('Prior CAT WACC','Rate',$morningstarPriorRate),
    @('Terminal return to cost','RAtCost',$true),
    @('Terminal growth','G',$morningstarPerpetual),
    @('Five explicit years','Horizon',$morningstarExplicit),
    @('Illustrative fade duration','Fade',$morningstarIllustrativeFade),
    @('Fade growth','FadeGrowth',$morningstarFadeGrowth),
    @('Fade reinvestment','FadeInvestment',$morningstarFadeInvestment)
)) {
    $current[$change[1]] = $change[2]
    $step = Get-BridgeValue $current
    Write-Step 'Morningstar' $change[0] $step $previous
    $previous = $step
}
$current = @{Rate=$r; Horizon=10; Shares=$common}
$previous = Get-IndustrialBridge $current
Write-Step 'Sahota' 'Industrial FCFF plus model captive equity' $previous $compareWeighted
foreach ($change in @(
    @('Industrial WACC','Rate',$sahotaRate),
    @('Industrial horizon','Horizon',$sahotaHorizon),
    @('Industrial perpetual growth','G',$sahotaGrowth),
    @('Securities excluded','ExcludeSecurities',$true),
    @('Share count','Shares',$sahotaShares)
)) {
    $current[$change[1]] = $change[2]
    $step = Get-IndustrialBridge $current
    Write-Step 'Sahota' $change[0] $step $previous
    $previous = $step
}
$current = $starting.Clone()
$previous = $compareWeighted
foreach ($change in @(
    @('Rate','Rate',$slateRate),
    @('Enterprise cash flow basis','Basis','FCFF'),
    @('Historic cash earnings margin','Basis','CashMargin'),
    @('Explicit sales growth','SlateGrowth',$true),
    @('Lower historical revenue base','SlateBase',$true),
    @('Growth capital per incremental sales','SlateCapital',$true),
    @('Perpetual growth','G',$slateFinalGrowth),
    @('Reported net debt convention','SlateBalance',$true),
    @('Alternate stated hurdle','Rate',$slateAlternateRate)
)) {
    $current[$change[1]] = $change[2]
    $step = Get-BridgeValue $current
    Write-Step 'Slate Finch' $change[0] $step $previous
    $previous = $step
}
$current = $starting.Clone()
$previous = $compareWeighted
foreach ($change in @(
    @('Published center cost of equity','Rate',$alRate),
    @('Net income replaces owner cash flow','Basis','Earnings'),
    @('Five-year explicit term','Horizon',$alHorizon),
    @('Near-term growth convention','AlStageGrowth',$true),
    @('Perpetual growth','G',$alTerminal)
)) {
    $current[$change[1]] = $change[2]
    $step = Get-BridgeValue $current
    Write-Step 'A.L. Capital' $change[0] $step $previous
    $previous = $step
}

