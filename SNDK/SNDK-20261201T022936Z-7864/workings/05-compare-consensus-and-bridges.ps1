# USD millions and split-adjusted shares in millions. Outside inputs are diagnostics only.
$ErrorActionPreference = 'Stop'
[decimal]$baselineRate = '.0955'
[decimal]$modelShares = '1202.314920'
$refuteWeights = [ordered]@{ A=[decimal]'.40'; B=[decimal]'.45'; C=[decimal]'.10'; D=[decimal]'.04'; E=[decimal]'.01' }
[decimal]$competitiveProbabilityShift = '.05' # Scale judgment for independently documented YMTC expansion.
$compareWeights = [ordered]@{}
foreach ($id in $refuteWeights.Keys) { $compareWeights[$id] = $refuteWeights[$id] }
$compareWeights.A -= $competitiveProbabilityShift
$compareWeights.B += $competitiveProbabilityShift

# Tenet, November 27, 2026 snapshot, fiscal FY2027/FY2028/FY2029.
[decimal[]]$consSales = @(49800,61200,62200)
[decimal[]]$consNI = @(34200,41100,38100)
[decimal[]]$consEPS = @(28.39,36.10,36.81)
[decimal]$fy27Q1Revenue = 11031 # Sandisk October 2 Form 10-Q and October 29 Form 8-K, exhibit 99.1.
[decimal]$fy27Q1AdjustedNI = 7624
[decimal]$fy27Q1GAAPNI = 8101
$valuation = [datetime]'2026-11-30'
$q1End = [datetime]'2026-10-02'
$fy27End = [datetime]'2027-07-02'
$fy28End = [datetime]'2028-06-30'
$fy29End = [datetime]'2029-06-29'

# Disclosed outside conventions used only for method tests.
[decimal]$split = 8
[decimal]$morningstarRate = '.107'
[decimal]$morningstarFadeGrowth = '.03'
[decimal]$morningstarFadeReinvestment = '.50'
[int]$morningstarFirstPerpetuityYear = 15
[decimal]$morningstarShares = 141 * $split
[decimal]$morningstarJulyCash = 4762
[decimal]$morningstarFV = 870 / $split
[decimal]$morningstarEquityTable = 118763
[decimal]$vertexRate = '.05'
[decimal]$vertexMultiple = 20
[decimal]$vertexShares = [decimal]'150.3' * $split
[decimal]$vertexFV = [decimal]'1139.73' / $split
[decimal]$vertexNetCash = 5136 + 70 + 2289 - 1597 - 1529 - 1947
[decimal]$pulseRate = '.139'
[int]$pulseHorizon = 5
[decimal]$pulseGrowth = '.03'
[decimal]$pulseMultiple = 8
[decimal]$pulseShares = [decimal]'146.42' * $split
[decimal]$pulseNetCash = 4560
[decimal]$pulsePeerMultiple = '4.42'
[decimal]$pulseFair = 1128 / $split
[decimal]$pulseDcfOnly = 1229 / $split
[decimal]$pulseExitWeight = '.50'
[decimal]$pulsePeerWeight = '.50'
[decimal]$pulseBaseReinvestment = '.03'
[decimal]$pulseRevenueReinvestment = '.15'
[decimal]$ltsRevenue = 20248 + 11031 - 2308
[decimal[]]$refuteTaxRates = @(.15,.17,.18,.19,.20,.215,.22,.22,.22,.22)
[decimal]$refuteConventionalSbc = '.009'
[decimal]$refuteHbfSbc = '.012'
[decimal]$reportedOctCash = 5136
[decimal]$reportedShortTermInvestments = 70
[decimal]$ltsOcf = 11671 + 6363 - 488
[decimal]$ltsCapex = 177 + 54 - 50
[decimal]$ltsNetJv = (462-187) + (151-3) - (87-97)
[decimal]$ltsVestRemittances = 630 + 755 - 15
[decimal]$vertexWorkingCapitalAddback = 1385
[decimal]$vertexDeferredTaxSubtraction = 97
[decimal]$vertexNetInterestSubtraction = 31

function Compound([decimal]$interest, [int]$years) {
    [decimal]$divisor = 1
    for ($year = 0; $year -lt $years; $year++) { $divisor *= (1 + $interest) }
    return $divisor
}

if ([decimal]121 / (Compound ([decimal]'.10') 2) -ne [decimal]100) { throw 'Decimal check failed.' }

# Load the completed refute run. The consensus never enters this call or the revised weights.
$audit = @( & "$PSScriptRoot\04-refute-recalculation.ps1" )
$auditOpening = $audit | Where-Object Record -eq 'Opening'
$auditWeighted = $audit | Where-Object Record -eq 'Weighted'
$rows = @{}
$values = @{}
foreach ($id in @('A','B','C','D')) {
    $rows[$id] = @($audit | Where-Object { $_.Record -eq 'Year' -and $_.ID -eq $id } | Sort-Object Year)
    $values[$id] = $audit | Where-Object { $_.Record -eq 'Valuation' -and $_.ID -eq $id }
}
$distress = $audit | Where-Object Record -eq 'Distress'
function TotalValue($weights) {
    [decimal]$p = 0
    [decimal]$worth = 0
    foreach ($id in $weights.Keys) {
        $p += $weights[$id]
        if ($id -eq 'E') { $worth += $weights[$id] * $distress.Corrected }
        else { $worth += $weights[$id] * $values[$id].Value }
    }
    if ($p -ne 1) { throw 'Probabilities do not sum to one.' }
    return $worth
}

$refuteWorth = TotalValue $refuteWeights
$compareWorth = TotalValue $compareWeights
if ([math]::Abs($refuteWorth-$auditWeighted.Corrected) -gt [decimal]'.0000001') { throw 'Refute total does not reconcile.' }
[pscustomobject]@{ Record='OutcomeChange'; Starting=$refuteWorth; Ending=$compareWorth; Effect=$compareWorth-$refuteWorth }

$p1End = $valuation.AddYears(1)
$p2End = $valuation.AddYears(2)
$q1ToFy27 = ($fy27End-$q1End).Days
$fy28Days = ($fy28End-$fy27End).Days
$fy29Days = ($fy29End-$fy28End).Days
$p1Days27 = ($fy27End-$valuation).Days
$p1Days28 = ($p1End-$fy27End).Days
$p2Days28 = ($fy28End-$p1End).Days
$p2Days29 = ($p2End-$fy28End).Days
if ($p1Days27+$p1Days28 -ne ($p1End-$valuation).Days -or $p2Days28+$p2Days29 -ne ($p2End-$p1End).Days) { throw 'Period overlap does not reconcile.' }

function Rebase($annual, [decimal]$actualQuarter) {
    $period1 = ($annual[0]-$actualQuarter)*$p1Days27/$q1ToFy27 + $annual[1]*$p1Days28/$fy28Days
    $period2 = $annual[1]*$p2Days28/$fy28Days + $annual[2]*$p2Days29/$fy29Days
    return @($period1,$period2)
}
$rebasedSales = Rebase $consSales $fy27Q1Revenue
$rebasedNI = Rebase $consNI $fy27Q1AdjustedNI
$gaapCutNI = Rebase $consNI $fy27Q1GAAPNI
for ($i = 0; $i -lt $consEPS.Count; $i++) {
    [pscustomobject]@{ Record='ConsensusFiscal'; Year=2027+$i; Sales=$consSales[$i]; NI=$consNI[$i]; StreetEPS=$consEPS[$i]
        StreetImpliedShares=$consNI[$i]/$consEPS[$i]; EPSRunDenominator=$consNI[$i]/$modelShares }
}
for ($i = 0; $i -lt 2; $i++) {
    [decimal]$weightedSales = 0
    [decimal]$weightedNI = 0
    [decimal]$revisedSales = 0
    [decimal]$revisedNI = 0
    foreach ($id in $rows.Keys) {
        $weightedSales += $rows[$id][$i].Sales * $refuteWeights[$id]
        $weightedNI += $rows[$id][$i].NI * $refuteWeights[$id]
        $revisedSales += $rows[$id][$i].Sales * $compareWeights[$id]
        $revisedNI += $rows[$id][$i].NI * $compareWeights[$id]
    }
    $operatingMiddle = $rows.B[$i]
    $gap = $rebasedNI[$i] - $operatingMiddle.NI
    $scale = ($rebasedSales[$i]-$operatingMiddle.Sales) * $operatingMiddle.NI / $operatingMiddle.Sales
    [pscustomobject]@{ Record='ConsensusPeriod'; Period=$i+1; StreetSales=$rebasedSales[$i]; StreetNI=$rebasedNI[$i]; EPS=$rebasedNI[$i]/$modelShares
        GAAPQuarterProxyNI=$gaapCutNI[$i]; QuarterCutDifference=$rebasedNI[$i]-$gaapCutNI[$i]
        RefuteSales=$weightedSales; RefuteNI=$weightedNI; RefuteEPS=$weightedNI/$modelShares
        CompareSales=$revisedSales; CompareNI=$revisedNI; CompareEPS=$revisedNI/$modelShares
        BSales=$operatingMiddle.Sales; BNI=$operatingMiddle.NI; BEPS=$operatingMiddle.NI/$modelShares
        BMargin=$operatingMiddle.NI/$operatingMiddle.Sales; Gap=$gap; Scale=$scale; UnseparatedBasisAndMargin=$gap-$scale }
}
[pscustomobject]@{ Record='FiscalDayWeights'; P1FY27Days=$p1Days27; FY27UnreportedDays=$q1ToFy27; P1FY28Days=$p1Days28
    FY28Days=$fy28Days; P2FY28Days=$p2Days28; P2FY29Days=$p2Days29; FY29Days=$fy29Days }

function ExcessAt([decimal]$interest) {
    $adjustedLiquid = $auditOpening.LiquidAssets + $auditOpening.CapacityStubAmort - 1200
    [decimal]$sale = 0
    foreach ($year in 1..3) { $sale += ([decimal]113/3) / (Compound $interest $year) }
    return $adjustedLiquid + $auditOpening.NanyaAfterTax/(Compound $interest 3) + $sale
}

function QuarterYearFactor([decimal]$r) {
    # Newton iteration for the fourth root; a nine-month first flow moves each payment forward a quarter.
    [decimal]$estimate = 1
    for ($i = 0; $i -lt 12; $i++) {
        $estimate = (3*$estimate + (1+$r)/($estimate*$estimate*$estimate))/4
    }
    if ([math]::Abs($estimate*$estimate*$estimate*$estimate-(1+$r)) -gt [decimal]'.000000001') { throw 'Fractional timing check failed.' }
    return $estimate
}

function MethodCash($row, $settings, [decimal]$priorSales) {
    $cash = $row.Owner
    $tax = $refuteTaxRates[$row.Year-1]
    if ($settings.FirmCash) { $cash += $row.CreditFee*(1-$tax) }
    if ($settings.RemoveWorkingCapital) { $cash += $row.WC }
    if ($settings.TerminalSbcOnly -and $row.Year -lt 10) {
        $sbc = ($row.Sales-$row.HBF)*$refuteConventionalSbc+$row.HBF*$refuteHbfSbc
        $cash += $sbc*(1-$tax)
    }
    if ($settings.PulseReinvestment) {
        $cash += $row.Investment - $row.Sales*$pulseBaseReinvestment - ($row.Sales-$priorSales)*$pulseRevenueReinvestment
    }
    return $cash
}

function MethodValue($settings) {
    [decimal]$worth = 0
    $r = $settings.Rate
    $shareBase = $settings.Shares
    $horizon = $settings.Horizon
    foreach ($id in $rows.Keys) {
        $case = $values[$id]
        $sequence = $rows[$id]
        $g = $case.G
        if ($settings.ContainsKey('Growth')) { $g = $settings.Growth }
        $terminalReturn = $case.R
        if ($settings.UseRateForReturn) { $terminalReturn = $r }
        [decimal]$npv = 0
        $priorSales = $ltsRevenue
        $firstCash = MethodCash $sequence[0] $settings $ltsRevenue
        $lastCash = MethodCash $sequence[$horizon-1] $settings $sequence[$horizon-2].Sales
        foreach ($year in 1..$horizon) {
            $row = $sequence[$year-1]
            $cf = MethodCash $row $settings $priorSales
            if ($settings.Linearity) {
                $cf = $firstCash + ($lastCash-$firstCash)*($year-1)/($horizon-1)
            }
            $npv += $cf/(Compound $r $year)
            $priorSales = $row.Sales
        }
        $terminalYear = $horizon
        $anchor = $sequence[$horizon-1]
        $nopat = $anchor.EBIT * [decimal]'.78'
        if ($settings.ContainsKey('FirstPerpetuity')) {
            $stageGrowth = $g
            $investRate = $g/$terminalReturn
            if ($settings.ContainsKey('StageGrowth')) { $stageGrowth = $settings.StageGrowth }
            if ($settings.ContainsKey('StageInvestment')) { $investRate = $settings.StageInvestment }
            for ($year = $horizon+1; $year -lt $settings.FirstPerpetuity; $year++) {
                $nopat *= 1+$stageGrowth
                $npv += $nopat*(1-$investRate)/(Compound $r $year)
                $terminalYear = $year
            }
        }
        $perpetuity = $nopat*(1+$g)*(1-$g/$terminalReturn)/($r-$g)
        if ($settings.ContainsKey('OwnerMultiple')) { $perpetuity = $settings.OwnerMultiple*$lastCash }
        if ($settings.ContainsKey('EbitdaMultiple')) {
            $terminalViaMultiple = $settings.EbitdaMultiple * ($anchor.EBIT+$anchor.DA)
            $perpetuity = $perpetuity*(1-$pulseExitWeight) + $terminalViaMultiple*$pulseExitWeight
        }
        $cash = ExcessAt $r
        if ($settings.ContainsKey('CashOnly')) { $cash = $settings.CashOnly }
        $totalPV = $npv+$perpetuity/(Compound $r $terminalYear)
        if ($settings.QuarterEarlier) { $totalPV *= QuarterYearFactor $r }
        $fair = [math]::Max([decimal]0,($totalPV+$cash)/$shareBase)
        $worth += $fair*$refuteWeights[$id]
    }
    return $worth + $refuteWeights.E*$distress.Corrected
}

function BridgeLine($title, $step, [decimal]$before, [decimal]$after) {
    return [pscustomobject]@{ Record='Bridge'; Method=$title; Convention=$step; Before=$before; After=$after; Effect=$after-$before }
}

$bridgeStart = @{ Rate = $baselineRate; Shares = $modelShares; Horizon = 10 }
$base = MethodValue $bridgeStart
if ([math]::Abs($base-$refuteWorth) -gt [decimal]'.0000001') { throw 'Bridge does not start at the corrected Refute value.' }

$m = $bridgeStart.Clone()
$prior = $base
$morningstarCashAtValuation = $auditOpening.LiquidAssets + $auditOpening.CapacityStubAmort - $reportedShortTermInvestments
foreach ($step in @(
    @{ Label='Firm cash flow: remove net financing fees'; Key='FirmCash'; Value=$true },
    @{ Label='Discount rate to 10.70%'; Key='Rate'; Value=$morningstarRate },
    @{ Label='Terminal return equal to WACC'; Key='UseRateForReturn'; Value=$true },
    @{ Label='Perpetuity starts in year 15 with unchanged steady drivers'; Key='FirstPerpetuity'; Value=$morningstarFirstPerpetuityYear },
    @{ Label='Intermediate EBI growth 3%'; Key='StageGrowth'; Value=$morningstarFadeGrowth },
    @{ Label='Intermediate reinvestment 50% of EBI'; Key='StageInvestment'; Value=$morningstarFadeReinvestment },
    @{ Label='Use estimated valuation-date cash and equivalents only'; Key='CashOnly'; Value=$morningstarCashAtValuation },
    @{ Label='Use their July cash and equivalents'; Key='CashOnly'; Value=$morningstarJulyCash },
    @{ Label='Use 141 million pre-split projected shares'; Key='Shares'; Value=$morningstarShares }
)) {
    $m[$step.Key] = $step.Value
    $now = MethodValue $m
    BridgeLine 'Morningstar' $step.Label $prior $now
    $prior = $now
}
[pscustomobject]@{ Record='OutsideFair'; Method='Morningstar'; Published=$morningstarFV; ProForma=$prior; EquityTablePerShare=$morningstarEquityTable/$morningstarShares }

$v = $bridgeStart.Clone()
$prior = $base
foreach ($step in @(
    @{ Label='Discount rate to 5.00%'; Key='Rate'; Value=$vertexRate },
    @{ Label='Remove working-capital movements from forecast cash flows'; Key='RemoveWorkingCapital'; Value=$true },
    @{ Label='Charge SBC in P10 only'; Key='TerminalSbcOnly'; Value=$true },
    @{ Label='Linear cash flow fade between transformed P1 and P10'; Key='Linearity'; Value=$true },
    @{ Label='Replace perpetuity with 20 times transformed P10 cash flow'; Key='OwnerMultiple'; Value=$vertexMultiple },
    @{ Label='Use October net cash on outside treatment'; Key='CashOnly'; Value=$vertexNetCash },
    @{ Label='Use 150.3 million pre-split shares'; Key='Shares'; Value=$vertexShares }
)) {
    $v[$step.Key] = $step.Value
    $now = MethodValue $v
    BridgeLine 'VertexUno' $step.Label $prior $now
    $prior = $now
}
[pscustomobject]@{ Record='OutsideFair'; Method='VertexUno'; Published=$vertexFV; ProForma=$prior }

$e = $bridgeStart.Clone()
$prior = $base
foreach ($step in @(
    @{ Label='Firm cash flow: remove net financing fees'; Key='FirmCash'; Value=$true },
    @{ Label='Discount rate to 13.90%'; Key='Rate'; Value=$pulseRate },
    @{ Label='Five explicit years'; Key='Horizon'; Value=$pulseHorizon },
    @{ Label='Explicit reinvestment as 3% of sales plus 15% of sales change'; Key='PulseReinvestment'; Value=$true },
    @{ Label='Perpetuity growth of 3.00%'; Key='Growth'; Value=$pulseGrowth },
    @{ Label='Move first operating cash date to 0.75 years'; Key='QuarterEarlier'; Value=$true },
    @{ Label='Half perpetuity and half 8 times P5 EBITDA'; Key='EbitdaMultiple'; Value=$pulseMultiple },
    @{ Label='Use stated net cash'; Key='CashOnly'; Value=$pulseNetCash },
    @{ Label='Use 146.42 million pre-split shares'; Key='Shares'; Value=$pulseShares }
)) {
    $e[$step.Key] = $step.Value
    $now = MethodValue $e
    BridgeLine 'Equity Pulse' $step.Label $prior $now
    $prior = $now
}
[decimal]$modelPeerValue = 0
foreach ($id in $rows.Keys) {
    $modelPeerValue += $refuteWeights[$id]*$rows[$id][1].NI*$pulsePeerMultiple/$pulseShares/(1+$pulseRate)
}
$blend = $prior*(1-$pulsePeerWeight) + $modelPeerValue*$pulsePeerWeight
BridgeLine 'Equity Pulse' 'Weight the peer P/E leg 50%, applied to model P2 earnings' $prior $blend
[pscustomobject]@{ Record='OutsideFair'; Method='Equity Pulse'; Published=$pulseFair; PublishedDcf=$pulseDcfOnly; ProForma=$blend; ModelPeerLeg=$modelPeerValue }

[pscustomobject]@{ Record='CashBasis'; ReportedCFO=$ltsOcf; DirectCapex=$ltsCapex; NetLoans=$ltsNetJv
    CFOAfterDirectCapexAndLoans=$ltsOcf-$ltsCapex-$ltsNetJv; VestTaxRemittance=$ltsVestRemittances
    VertexConventions=$ltsOcf+$vertexWorkingCapitalAddback-$vertexDeferredTaxSubtraction-$ltsCapex-$ltsNetJv-$vertexNetInterestSubtraction
    VertexNetCash=$vertexNetCash; ValuationDateCashOnly=$morningstarCashAtValuation; OctCash=$reportedOctCash }

foreach ($id in $compareWeights.Keys) {
    $case = $audit | Where-Object Record -eq 'Comparison' | Where-Object ID -eq $id
    if ($id -eq 'E') { $case = $distress }
    [pscustomobject]@{ Record='Outcome'; ID=$id; RefuteWeight=$refuteWeights[$id]; CompareWeight=$compareWeights[$id]
        Value=$case.Corrected; Minus100=$case.Minus100; Plus100=$case.Plus100; NoNewBorrowing=$case.NoBorrowing; PreFade=$case.PreFade }
}
