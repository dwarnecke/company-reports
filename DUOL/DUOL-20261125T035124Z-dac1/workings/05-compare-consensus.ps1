$ErrorActionPreference = 'Stop'

# DUOL compare-stage calculations. USD millions except EPS/per-share amounts.
# Valuation date: 2026-11-24. Forecast periods end each November 24.
# The corrected outcome DCF and drivers are reused from 04-refute-recompute.ps1.

# Known-value decimal check.
[decimal]$checkA = '1.1'
[decimal]$checkB = '2.2'
[decimal]$checkExpected = '3.3'

# Current consensus observed on 2026-11-24. Revenue and EPS are the FMP series
# relayed by TGMCharts/Stockoscope; net income is MarketScreener's analyst series.
# The 2026 nine-month actual is from DUOL's 2026 Q3 Form 10-Q.
[decimal]$consensusQ42026Revenue = '322.44'
[decimal]$consensusQ42026EPS = '0.65'
[decimal]$consensusFY2026NetIncome = '137.30'
[decimal]$actualNineMonth2026NetIncome = '103.783'
[decimal]$consensusFY2027Revenue = '1400.00'
[decimal]$consensusFY2027EPS = '3.40'
[decimal]$consensusFY2027NetIncome = '175.70'
[decimal]$consensusQ42027Revenue = '368.39'
[decimal]$consensusQ42027EPS = '0.94'
[decimal]$consensusFY2028Revenue = '1620.00'
[decimal]$consensusFY2028EPS = '4.44'
[decimal]$consensusFY2028NetIncome = '233.30'

# Net-income gap basis item: Q3 2026 interest income annualized and taxed at
# the model's normalized rate. This is a diagnostic estimate, not a DCF input.
[decimal]$q3InterestIncome = '12.426'

# MCH outside-method bridge inputs, published 2026-11-07 (inputs set 2026-07-21).
[decimal]$mchDiscountRate = '0.10'
[int]$mchExplicitYears = 5
[decimal]$mchExitMultiple = '26.0'
[decimal]$mchNetCash = '1050.0'

# ValuEdge automated DCF stated discount rate; other driver details are not usable.
[decimal]$valueEdgeDiscountRate = '0.0828'

if (($checkA + $checkB) -ne $checkExpected) { throw 'Known-value decimal check failed.' }

# Reuse the independently rebuilt, corrected model and its stated inputs.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-RebasedPeriod([decimal]$stubQuarter, [decimal]$nextFiscalYear) {
    return ($stubQuarter * $daysQ4AfterValuation / $daysInQuarter) + ($nextFiscalYear * $days2027BeforePeriodEnd / $daysInYear)
}

function Get-RebasedLeapPeriod([decimal]$stubQuarter, [decimal]$nextFiscalYear) {
    [decimal]$days2028BeforePeriodEnd = '329'
    [decimal]$daysInLeapYear = '366'
    return ($stubQuarter * $daysQ4AfterValuation / $daysInQuarter) + ($nextFiscalYear * $days2028BeforePeriodEnd / $daysInLeapYear)
}

function Get-WeightedModelPeriod([int]$rowIndex) {
    [decimal]$revenue = '0'
    [decimal]$netIncome = '0'
    foreach ($entry in $scenarios.GetEnumerator()) {
        $row = $results[$entry.Key].Corrected.Rows[$rowIndex]
        $revenue += $entry.Value.Probability * $row.Revenue
        $netIncome += $entry.Value.Probability * $row.NetIncome
    }
    return [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares }
}

[decimal]$consensusP1Revenue = Get-RebasedPeriod $consensusQ42026Revenue $consensusFY2027Revenue
[decimal]$consensusQ42026NetIncome = $consensusFY2026NetIncome - $actualNineMonth2026NetIncome
[decimal]$consensusP1NetIncome = Get-RebasedPeriod $consensusQ42026NetIncome $consensusFY2027NetIncome
[decimal]$consensusP1EPS = $consensusP1NetIncome / $shares
[decimal]$consensusP2Revenue = Get-RebasedLeapPeriod $consensusQ42027Revenue $consensusFY2028Revenue
# No source publishes a Q4 2027 net-income consensus. Allocate FY2027 net
# income by Q4's share of FY2027 EPS, then rebase the resulting period total.
[decimal]$consensusQ42027NetIncome = $consensusFY2027NetIncome * $consensusQ42027EPS / $consensusFY2027EPS
[decimal]$consensusP2NetIncome = Get-RebasedLeapPeriod $consensusQ42027NetIncome $consensusFY2028NetIncome
[decimal]$consensusP2EPS = $consensusP2NetIncome / $shares

$weightedP1 = Get-WeightedModelPeriod 0
$weightedP2 = Get-WeightedModelPeriod 1
$o2P1 = $results.O2.Corrected.Rows[0]
$o2P2 = $results.O2.Corrected.Rows[1]

[decimal]$annualizedAfterTaxInterest = $q3InterestIncome * [decimal]'4' * ([decimal]'1' - $taxRate)

function Get-GapParts([decimal]$consensusRevenue,[decimal]$consensusNetIncome,$modelRow) {
    [decimal]$gap = $consensusNetIncome - $modelRow.NetIncome
    [decimal]$modelNetMargin = $modelRow.NetIncome / $modelRow.Revenue
    [decimal]$scale = ($consensusRevenue - $modelRow.Revenue) * $modelNetMargin
    [decimal]$margin = $gap - $annualizedAfterTaxInterest - $scale
    return [pscustomobject]@{ Gap=$gap; Basis=$annualizedAfterTaxInterest; Scale=$scale; Margin=$margin }
}

$gapP1 = Get-GapParts $consensusP1Revenue $consensusP1NetIncome $o2P1
$gapP2 = Get-GapParts $consensusP2Revenue $consensusP2NetIncome $o2P2

function Get-WeightedDCFAtRate([decimal]$rate,[decimal]$excess,[decimal]$shareCount) {
    [decimal]$equity = '0'
    foreach ($entry in $scenarios.GetEnumerator()) {
        $value = Invoke-IndependentDCF $entry.Value $rate $false $excess
        $equity += $entry.Value.Probability * ($value.PerShare * $shares)
    }
    return $equity / $shareCount
}

function Get-WeightedFiveYearExit([decimal]$rate,[decimal]$excess,[decimal]$shareCount) {
    [decimal]$weightedEquity = '0'
    foreach ($entry in $scenarios.GetEnumerator()) {
        $forecast = Invoke-IndependentDCF $entry.Value $rate $false $excess
        [decimal]$pvExplicit = '0'
        for ($i=0; $i -lt $mchExplicitYears; $i++) { $pvExplicit += $forecast.Rows[$i].PV }
        [decimal]$terminal = $forecast.Rows[$mchExplicitYears-1].OwnerCashFlow * $mchExitMultiple
        [decimal]$pvTerminal = $terminal * $forecast.Rows[$mchExplicitYears-1].DiscountFactor
        [decimal]$equity = $pvExplicit + $pvTerminal + $excess
        $weightedEquity += $entry.Value.Probability * $equity
    }
    return $weightedEquity / $shareCount
}

[decimal]$baseWeightedValue = '0'
foreach ($entry in $scenarios.GetEnumerator()) {
    $baseWeightedValue += $entry.Value.Probability * $results[$entry.Key].Corrected.PerShare
}
[decimal]$bridgeRateOnly = Get-WeightedDCFAtRate $mchDiscountRate $correctedExcessAssets $shares
[decimal]$bridgeFiveYearExit = Get-WeightedFiveYearExit $mchDiscountRate $correctedExcessAssets $shares
[decimal]$bridgeMchCash = Get-WeightedFiveYearExit $mchDiscountRate $mchNetCash $shares
[decimal]$bridgeValueEdgeRate = Get-WeightedDCFAtRate $valueEdgeDiscountRate $correctedExcessAssets $shares

Write-Output ("Decimal check: {0:N1} + {1:N1} = {2:N1} (PASS)" -f $checkA,$checkB,($checkA+$checkB))
Write-Output ("Run shares: {0:N3}m; annualized after-tax interest basis: {1:N6}" -f $shares,$annualizedAfterTaxInterest)
Write-Output ''
Write-Output 'Consensus and model periods:'
Write-Output ("P1 consensus|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1EPS)
Write-Output ("P1 weighted model|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $weightedP1.Revenue,$weightedP1.NetIncome,$weightedP1.EPS)
Write-Output ("P1 O2|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $o2P1.Revenue,$o2P1.NetIncome,($o2P1.NetIncome/$shares))
Write-Output ("P2 consensus|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2EPS)
Write-Output ("P2 weighted model|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $weightedP2.Revenue,$weightedP2.NetIncome,$weightedP2.EPS)
Write-Output ("P2 O2|Revenue={0:N6}|NI={1:N6}|EPS={2:N6}" -f $o2P2.Revenue,$o2P2.NetIncome,($o2P2.NetIncome/$shares))
Write-Output ''
Write-Output ("P1 NI gap consensus-O2={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|Check={4:N6}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,($gapP1.Basis+$gapP1.Scale+$gapP1.Margin))
Write-Output ("P2 NI gap consensus-O2={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|Check={4:N6}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,($gapP2.Basis+$gapP2.Scale+$gapP2.Margin))
Write-Output ''
Write-Output 'MCH convention bridge, sequential values:'
Write-Output ("Run base={0:N6}" -f $baseWeightedValue)
Write-Output ("10.0% discount rate={0:N6}|Effect={1:N6}" -f $bridgeRateOnly,($bridgeRateOnly-$baseWeightedValue))
Write-Output ("5-year + 26x P5 owner-CF exit={0:N6}|Incremental effect={1:N6}" -f $bridgeFiveYearExit,($bridgeFiveYearExit-$bridgeRateOnly))
Write-Output ("USD 1.050bn net cash={0:N6}|Incremental effect={1:N6}" -f $bridgeMchCash,($bridgeMchCash-$bridgeFiveYearExit))
Write-Output ''
Write-Output ("ValuEdge 8.28% discount rate={0:N6}|Effect from run base={1:N6}" -f $bridgeValueEdgeRate,($bridgeValueEdgeRate-$baseWeightedValue))
