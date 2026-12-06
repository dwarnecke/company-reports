# BBW compare-stage calculations
# All monetary amounts are USD millions except per-share values. Percent inputs
# are decimals. This script reuses the model-stage schedules without changing
# them and computes consensus date rebasing, gap attribution, and one-at-a-time
# outside-method diagnostics.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Recreate the refute-stage model schedules and inputs. Refute did not change
# outcome probabilities or per-share values; it corrected comparison checks.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Consensus inputs: Simply Wall St, last updated 2026-10-28. Its table reports
# rounded mean revenue and earnings from three analysts for fiscal years ending
# January 2027 and January 2028. QDD and StockAnalysis provide alternate EPS
# series below to expose the outside-source disagreement.
$consensusFY2027Revenue = [decimal]509
$consensusFY2027NetIncome = [decimal]47
$consensusFY2028Revenue = [decimal]531
$consensusFY2028NetIncome = [decimal]47

# Two-year reported Q4 seasonality from the FY2024/FY2025 10-Ks and Q3 10-Qs.
$fy2024Revenue = [decimal]496.404
$fy2024Revenue39Weeks = [decimal]345.958
$fy2025Revenue = [decimal]529.832
$fy2025Revenue39Weeks = [decimal]375.321
$fy2024NetIncome = [decimal]51.785
$fy2024NetIncome39Weeks = [decimal]30.107
$fy2025NetIncome = [decimal]52.203
$fy2025NetIncome39Weeks = [decimal]35.808
$remainingCurrentQ4 = [decimal]78 / [decimal]91

# Alternate aggregator EPS inputs for the same fiscal years.
$qddFY2027EPS = [decimal]3.67
$qddFY2028EPS = [decimal]3.76
$stockAnalysisFY2027Revenue = [decimal]508.95
$stockAnalysisFY2028Revenue = [decimal]530.98
$stockAnalysisFY2027EPS = [decimal]3.39
$stockAnalysisFY2028EPS = [decimal]3.95

# Outside DCF conventions: Fundamentalytics model v1.6, 2026-11-01.
$outsideDiscountRate = [decimal]0.085
$outsideTerminalGrowth = [decimal]0.025
$outsideCashAdded = [decimal]13.601
$outsideReportedDCF = [decimal]42.88

function Get-RebasedPeriod1 {
    param(
        [decimal]$CurrentFiscal,
        [decimal]$NextFiscal,
        [decimal]$Q4Share
    )
    return $NextFiscal + $remainingCurrentQ4 * $Q4Share * ($CurrentFiscal - $NextFiscal)
}

function Get-OutsideConventionValue {
    param(
        [pscustomobject]$Outcome,
        [object[]]$Schedule,
        [decimal]$DiscountRate,
        [decimal]$TerminalGrowth,
        [int]$Horizon
    )

    if (($Horizon -lt 1) -or ($Horizon -gt $Schedule.Count)) { throw "Invalid horizon: $Horizon" }
    $last = $Schedule[$Horizon - 1]
    $terminalDTC = [decimal]$last.DTCRevenue * ([decimal]1 + $TerminalGrowth)
    $terminalThird = [decimal]$last.ThirdRevenue * ([decimal]1 + $TerminalGrowth)
    $terminalRevenue = $terminalDTC + $terminalThird

    # The horizon diagnostic terminalizes the ratios actually reached in the
    # last explicit year. For the ten-year base this exactly reproduces the
    # original model's terminal calculation.
    $terminalPretax = $terminalDTC * [decimal]$last.DTCCM +
        $terminalThird * [decimal]$last.ThirdCM -
        $terminalRevenue * [decimal]$last.OverheadRatio
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $fy2026TaxGuide } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * [decimal]$last.DARatio
    $terminalCapex = $terminalRevenue * [decimal]$last.CapexRatio
    $terminalOWC = $terminalRevenue * [decimal]$last.OWCRatio
    $terminalWCInvestment = $terminalOWC - [decimal]$last.OWC
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment

    $factor = [decimal]1
    $pvExplicit = [decimal]0
    for ($i = 0; $i -lt $Horizon; $i++) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $pvExplicit += [decimal]$Schedule[$i].OwnerCash / $factor
    }
    $terminalAtHorizon = $terminalOwnerCash / ($DiscountRate - $TerminalGrowth)
    $pvTerminal = $terminalAtHorizon / $factor
    $equity = $pvExplicit + $pvTerminal + $excessAssets
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $shares
}

# Known-value arithmetic and input checks.
$decimalCheck = [decimal]1 / [decimal]8
if ($decimalCheck -ne [decimal]0.125) { throw 'Decimal arithmetic check failed' }
if ($weightedValue -lt [decimal]41.24 -or $weightedValue -gt [decimal]41.26) { throw "Unexpected model value: $weightedValue" }

$revQ4Share2024 = ($fy2024Revenue - $fy2024Revenue39Weeks) / $fy2024Revenue
$revQ4Share2025 = ($fy2025Revenue - $fy2025Revenue39Weeks) / $fy2025Revenue
$averageRevenueQ4Share = ($revQ4Share2024 + $revQ4Share2025) / [decimal]2
$niQ4Share2024 = ($fy2024NetIncome - $fy2024NetIncome39Weeks) / $fy2024NetIncome
$niQ4Share2025 = ($fy2025NetIncome - $fy2025NetIncome39Weeks) / $fy2025NetIncome
$averageNetIncomeQ4Share = ($niQ4Share2024 + $niQ4Share2025) / [decimal]2

$consensusP1Revenue = Get-RebasedPeriod1 $consensusFY2027Revenue $consensusFY2028Revenue $averageRevenueQ4Share
$consensusP1NetIncome = Get-RebasedPeriod1 $consensusFY2027NetIncome $consensusFY2028NetIncome $averageNetIncomeQ4Share
$consensusP1EPS = $consensusP1NetIncome / $shares

$qddFY2027NIOnRunShares = $qddFY2027EPS * $shares
$qddFY2028NIOnRunShares = $qddFY2028EPS * $shares
$qddP1NI = Get-RebasedPeriod1 $qddFY2027NIOnRunShares $qddFY2028NIOnRunShares $averageNetIncomeQ4Share
$qddP1EPS = $qddP1NI / $shares
$stockAnalysisP1Revenue = Get-RebasedPeriod1 $stockAnalysisFY2027Revenue $stockAnalysisFY2028Revenue $averageRevenueQ4Share
$stockAnalysisFY2027NIOnRunShares = $stockAnalysisFY2027EPS * $shares
$stockAnalysisFY2028NIOnRunShares = $stockAnalysisFY2028EPS * $shares
$stockAnalysisP1NI = Get-RebasedPeriod1 $stockAnalysisFY2027NIOnRunShares $stockAnalysisFY2028NIOnRunShares $averageNetIncomeQ4Share
$stockAnalysisP1EPS = $stockAnalysisP1NI / $shares

$weightedP1Revenue = [decimal]0
$weightedP1NetIncome = [decimal]0
$weightedP2Revenue = [decimal]0
$weightedP2NetIncome = [decimal]0
foreach ($result in $modelResults) {
    $weightedP1Revenue += [decimal]$result.Probability * [decimal]$result.Schedule[0].Revenue
    $weightedP1NetIncome += [decimal]$result.Probability * [decimal]$result.Schedule[0].NetIncome
    $weightedP2Revenue += [decimal]$result.Probability * [decimal]$result.Schedule[1].Revenue
    $weightedP2NetIncome += [decimal]$result.Probability * [decimal]$result.Schedule[1].NetIncome
}
$o3Result = $modelResults | Where-Object ID -eq 'O3'
$o3P1 = $o3Result.Schedule[0]
$o3P2 = $o3Result.Schedule[1]

# Gap is consensus minus O3. No consensus methodology supports a separately
# quantified basis item, so the quantified basis is zero and margin is the
# residual; the final report flags the unquantified basis limitation.
$p1NetIncomeGap = $consensusP1NetIncome - [decimal]$o3P1.NetIncome
$p1Basis = [decimal]0
$o3P1NetMargin = [decimal]$o3P1.NetIncome / [decimal]$o3P1.Revenue
$p1Scale = ($consensusP1Revenue - [decimal]$o3P1.Revenue) * $o3P1NetMargin
$p1Margin = $p1NetIncomeGap - $p1Basis - $p1Scale
$gapCheck = $p1Basis + $p1Scale + $p1Margin
if ([math]::Abs([decimal]($gapCheck - $p1NetIncomeGap)) -gt [decimal]0.000000001) { throw 'Gap attribution failed' }

$bridgeRows = [System.Collections.Generic.List[object]]::new()
$weightedRateValue = [decimal]0
$weightedHorizonValue = [decimal]0
$weightedGrowthValue = [decimal]0
foreach ($result in $modelResults) {
    $outcome = $outcomes | Where-Object ID -eq $result.ID
    $baseReproduced = Get-OutsideConventionValue $outcome $result.Schedule $r ([decimal]$outcome.TerminalGrowth) 10
    if ([math]::Abs([decimal]($baseReproduced - [decimal]$result.Valuation.PerShare)) -gt [decimal]0.00000001) {
        throw "Bridge base did not reproduce for $($result.ID): $baseReproduced vs $($result.Valuation.PerShare)"
    }
    $rateValue = Get-OutsideConventionValue $outcome $result.Schedule $outsideDiscountRate ([decimal]$outcome.TerminalGrowth) 10
    $horizonValue = Get-OutsideConventionValue $outcome $result.Schedule $r ([decimal]$outcome.TerminalGrowth) 5
    $growthValue = Get-OutsideConventionValue $outcome $result.Schedule $r $outsideTerminalGrowth 10
    $weightedRateValue += [decimal]$result.Probability * $rateValue
    $weightedHorizonValue += [decimal]$result.Probability * $horizonValue
    $weightedGrowthValue += [decimal]$result.Probability * $growthValue
    $bridgeRows.Add([pscustomobject]@{
        ID=$result.ID
        Base=[decimal]$result.Valuation.PerShare
        RateValue=$rateValue
        RateEffect=$rateValue-[decimal]$result.Valuation.PerShare
        HorizonValue=$horizonValue
        HorizonEffect=$horizonValue-[decimal]$result.Valuation.PerShare
        GrowthValue=$growthValue
        GrowthEffect=$growthValue-[decimal]$result.Valuation.PerShare
        CashEffect=$outsideCashAdded/$shares
    })
}
$weightedCashEffect = $outsideCashAdded / $shares

"Decimal test: 1 / 8 = {0}" -f $decimalCheck
"Q4 revenue shares: FY2024 {0:P4}; FY2025 {1:P4}; average {2:P4}" -f $revQ4Share2024,$revQ4Share2025,$averageRevenueQ4Share
"Q4 net-income shares: FY2024 {0:P4}; FY2025 {1:P4}; average {2:P4}" -f $niQ4Share2024,$niQ4Share2025,$averageNetIncomeQ4Share
"Consensus P1: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1EPS
"Alternate QDD P1: net income {0:N6}; EPS {1:N6}" -f $qddP1NI,$qddP1EPS
"Alternate StockAnalysis P1: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $stockAnalysisP1Revenue,$stockAnalysisP1NI,$stockAnalysisP1EPS
"Weighted model P1: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$shares)
"O3 model P1: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $o3P1.Revenue,$o3P1.NetIncome,([decimal]$o3P1.NetIncome/$shares)
"Weighted model P2: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$shares)
"O3 model P2: revenue {0:N6}; net income {1:N6}; EPS {2:N6}" -f $o3P2.Revenue,$o3P2.NetIncome,([decimal]$o3P2.NetIncome/$shares)
"P1 gap consensus minus O3: total {0:N6}; basis {1:N6}; scale {2:N6}; margin {3:N6}; check {4:N6}" -f $p1NetIncomeGap,$p1Basis,$p1Scale,$p1Margin,$gapCheck

"`nOutside-method convention bridge by outcome:"
foreach ($bridgeRow in $bridgeRows) {
    "BRIDGE|{0}|base={1:N6}|r8.5={2:N6}|rEffect={3:+0.000000;-0.000000;0.000000}|horizon5={4:N6}|horizonEffect={5:+0.000000;-0.000000;0.000000}|g2.5={6:N6}|gEffect={7:+0.000000;-0.000000;0.000000}|cashEffect={8:+0.000000;-0.000000;0.000000}" -f $bridgeRow.ID,$bridgeRow.Base,$bridgeRow.RateValue,$bridgeRow.RateEffect,$bridgeRow.HorizonValue,$bridgeRow.HorizonEffect,$bridgeRow.GrowthValue,$bridgeRow.GrowthEffect,$bridgeRow.CashEffect
}
"Base weighted value {0:N6}; outside reported DCF {1:N2}; reported difference {2:+0.00;-0.00;0.00}" -f $weightedValue,$outsideReportedDCF,($outsideReportedDCF-$weightedValue)
"Change r only to 8.5%: value {0:N6}; effect {1:+0.00;-0.00;0.00}" -f $weightedRateValue,($weightedRateValue-$weightedValue)
"Change explicit horizon only to 5 years: value {0:N6}; effect {1:+0.00;-0.00;0.00}" -f $weightedHorizonValue,($weightedHorizonValue-$weightedValue)
"Change terminal growth only to 2.5%: value {0:N6}; effect {1:+0.00;-0.00;0.00}" -f $weightedGrowthValue,($weightedGrowthValue-$weightedValue)
"Add all latest cash as excess only: effect {0:+0.00;-0.00;0.00}" -f $weightedCashEffect
