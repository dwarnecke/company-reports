Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# MarketScreener Financial Calendar, USD billions, read November 30, 2026.
# Columns: FY27 Q3/Q4, FY28 Q1/Q2/Q3/Q4, FY29 Q1. FY29 Q2 is missing.
$consensusRevenue = @(23.367,26.427,27.584,30.984,34.660,39.429,41.131)
$consensusNetCommon = @(5.064,6.001,6.131,6.666,7.560,8.660,10.229)
$consensusPublishedEPS = @(1.67,1.96,1.95,2.10,2.48,2.86,3.33)
$consensusFY29Revenue = [decimal]183.985
$consensusFY29NetCommon = [decimal]44.720

# Outside conventions. These inputs are isolated from all approved DCF paths.
$vertexShares = [decimal]3.109942897
$vertexDiscount = [decimal]0.05
$vertexTerminalMultiple = [decimal]25
$vertexTax = [decimal]0.19
$augSeniorCarrying = [decimal]125
$augSeniorFair = [decimal]105.7
$bridgePreferredBook = [decimal]4.954
$morningstarOct25WACC = [decimal]0.086
$morningstarOct25TerminalYear = 20
$morningstarMarch26TerminalYear = 15
$morningstarMarch26ReportedReturn = [decimal]0.27
$sikuliBasicShares = [decimal]3.110
$sikuliReferenceMultiple = [decimal]13
$beatingReferenceMultiple = [decimal]12

# C1 is a probability judgment based on transmission and permit records.
$probabilityTransfer = [decimal]0.05

# Load the approved Refute inputs, functions, and corrected outcomes.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$refuteExcess = $openingExcess + $q2SbcCashAdjustment
$baseValue = Add-Decimals @(foreach ($path in $current.Keys) { $weights[$path] * $current[$path].Floor })
$bridgeCases = $scenarios.Keys
$goingWeight = Add-Decimals @(foreach ($path in $bridgeCases) { $weights[$path] })
$revisedWeights = [ordered]@{}
foreach ($path in $current.Keys) { $revisedWeights[$path] = $weights[$path] }
$revisedWeights['B'] -= $probabilityTransfer
$revisedWeights['C'] += $probabilityTransfer

function Get-RebasedConsensus($quarterly, [decimal]$fy29) {
    $p1 = Add-Decimals $quarterly[0..3]
    $priorRemaining = Add-Decimals $quarterly[3..5]
    $imputed = ($fy29 - [decimal]$quarterly[6]) * [decimal]$quarterly[3] / $priorRemaining
    $p2 = (Add-Decimals $quarterly[4..6]) + $imputed
    [pscustomobject]@{ P1 = $p1; P2 = $p2; Imputed = $imputed }
}

function Print-ConsensusPeriod([int]$period, [decimal]$outsideSales, [decimal]$outsideNI) {
    $rowIndex = $period - 1
    $sales = Add-Decimals @(foreach ($path in $bridgeCases) { $weights[$path] * $current[$path].Rows[$rowIndex].Revenue })
    $net = Add-Decimals @(foreach ($path in $bridgeCases) { $weights[$path] * $current[$path].Rows[$rowIndex].NI })
    $revisedSales = Add-Decimals @(foreach ($path in $bridgeCases) { $revisedWeights[$path] * $current[$path].Rows[$rowIndex].Revenue })
    $revisedNet = Add-Decimals @(foreach ($path in $bridgeCases) { $revisedWeights[$path] * $current[$path].Rows[$rowIndex].NI })
    $likely = $current['B'].Rows[$rowIndex]
    $gap = $outsideNI - $likely.NI
    $scale = ($outsideSales - $likely.Revenue) * $likely.NI / $likely.Revenue
    $combined = $gap - $scale
    Check-Tie ($scale + $combined) $gap "P$period earnings gap"
    'P{0} outside revenue={1:F6} NI={2:F6} EPS={3:F6} margin={4:P6}' -f $period,$outsideSales,$outsideNI,($outsideNI/$shares),($outsideNI/$outsideSales)
    'P{0} weighted (E=0) revenue={1:F6} NI={2:F6} EPS={3:F6}' -f $period,$sales,$net,($net/$shares)
    'P{0} revised weighted (E=0) revenue={1:F6} NI={2:F6} EPS={3:F6}' -f $period,$revisedSales,$revisedNet,($revisedNet/$shares)
    'P{0} conditional revenue={1:F6} NI={2:F6} EPS={3:F6}' -f $period,($sales/$goingWeight),($net/$goingWeight),($net/$goingWeight/$shares)
    'P{0} B revenue={1:F6} NI={2:F6} EPS={3:F6} margin={4:P6}' -f $period,$likely.Revenue,$likely.NI,($likely.NI/$shares),($likely.NI/$likely.Revenue)
    'P{0} gap={1:F6} scale={2:F6} margin plus unreported basis={3:F6}' -f $period,$gap,$scale,$combined
}

function Get-EnterpriseBridge(
    [decimal]$discount, [decimal]$denominator, [decimal]$openingClaims,
    [bool]$hurdleReturn, [decimal]$terminalMultiple,
    [int]$terminalYear, [decimal]$taxOverride, [decimal]$fadeStartingReturn = 0
) {
    $values = foreach ($path in $bridgeCases) {
        $case = $current[$path]
        $growth = [decimal]$scenarios[$path].g
        $factor = [decimal]1
        $pv = [decimal]0
        $cash = [decimal]0
        foreach ($row in $case.Rows) {
            $taxRate = [decimal]$fundedTaxRates[$row.Period - 1]
            if ($taxOverride -gt 0) { $taxRate = $taxOverride }
            $operatingTax = [math]::Max([decimal]0,$row.EBIT) * $taxRate
            $cash = $row.EBIT - $operatingTax - $row.Minority - $row.Investment
            $factor *= 1 + $discount
            $pv += $cash / $factor
        }

        $normalizedTax = [decimal]0.21
        if ($taxOverride -gt 0) { $normalizedTax = $taxOverride }
        $returnOnInvestment = $case.Return
        if ($hurdleReturn) { $returnOnInvestment = $discount }
        $terminalNOPAT = $case.TerminalEBIT * (1 - $normalizedTax)
        $terminalMinority = $case.Rows[-1].Minority * (1 + $growth)

        for ($year = 11; $year -le $terminalYear; $year++) {
            $yearReturn = $returnOnInvestment
            if ($fadeStartingReturn -gt 0) {
                $remaining = [decimal]($terminalYear - $year + 1) / ($terminalYear - 10)
                $yearReturn += ($fadeStartingReturn - $returnOnInvestment) * $remaining
            }
            $yearCash = $terminalNOPAT * (1 - $growth / $yearReturn) - $terminalMinority
            $factor *= 1 + $discount
            $pv += $yearCash / $factor
            $terminalNOPAT *= 1 + $growth
            $terminalMinority *= 1 + $growth
        }

        $terminalCash = $terminalNOPAT * (1 - $growth / $returnOnInvestment) - $terminalMinority
        $terminal = $terminalCash / ($discount - $growth)
        if ($terminalMultiple -gt 0) { $terminal = $terminalMultiple * $cash }
        $equityPerShare = ($pv + $terminal / $factor + $refuteExcess - $openingClaims) / $denominator
        $weights[$path] * [math]::Max([decimal]0, $equityPerShare)
    }
    (Add-Decimals $values) + $weights['E'] * $current['E'].Floor
}

function Get-EarningsMultiple([decimal]$multiple, [decimal]$denominator, [bool]$fiscalYear) {
    $values = foreach ($path in $bridgeCases) {
        $income = $current[$path].Rows[0].NI
        if ($fiscalYear) {
            # Equal six-month date overlap; no monthly case earnings statements exist.
            $income = ($income + $current[$path].Rows[1].NI) / 2
        }
        $weights[$path] * [math]::Max([decimal]0, $multiple * $income / $denominator)
    }
    (Add-Decimals $values) + $weights['E'] * $current['E'].Floor
}

function Print-BridgeStep([string]$label, [decimal]$value, [decimal]$previousValue) {
    '{0} value={1:F6} step={2:+0.000000;-0.000000;0.000000}' -f $label,$value,($value-$previousValue)
}

$factorCheck = [decimal]1
foreach ($i in 1..2) { $factorCheck *= [decimal]1.10 }
Check-Tie ([decimal]121 / $factorCheck) 100 'Decimal discount check'
Check-Tie (Add-Decimals $weights.Values) 1 'Weights check'
Check-Tie $baseValue ([decimal]96.917281120) 'Approved Refute value'
'Base weighted value={0:F9}; share denominator={1}; conditional continuing weight={2:F2}' -f $baseValue,$shares,$goingWeight

$salesConsensus = Get-RebasedConsensus $consensusRevenue $consensusFY29Revenue
$incomeConsensus = Get-RebasedConsensus $consensusNetCommon $consensusFY29NetCommon
'FY29 Q2 imputed revenue={0:F6} net common={1:F6}; four published P1 EPS estimates sum to {2:F6}' -f $salesConsensus.Imputed,$incomeConsensus.Imputed,(Add-Decimals $consensusPublishedEPS[0..3])
Print-ConsensusPeriod 1 $salesConsensus.P1 $incomeConsensus.P1
Print-ConsensusPeriod 2 $salesConsensus.P2 $incomeConsensus.P2

$claims = $openingDebt + $bridgePreferredBook
$vertexShareValue = $baseValue * $shares / $vertexShares
$vertexEnterprise = Get-EnterpriseBridge $rate $vertexShares $claims $false 0 10 0
$vertexRateValue = Get-EnterpriseBridge $vertexDiscount $vertexShares $claims $false 0 10 0
$vertexExit = Get-EnterpriseBridge $vertexDiscount $vertexShares $claims $false $vertexTerminalMultiple 10 0
$vertexDebtMark = Get-EnterpriseBridge $vertexDiscount $vertexShares ($claims - ($augSeniorCarrying - $augSeniorFair)) $false $vertexTerminalMultiple 10 0
$vertexTaxValue = Get-EnterpriseBridge $vertexDiscount $vertexShares ($claims - ($augSeniorCarrying - $augSeniorFair)) $false $vertexTerminalMultiple 10 $vertexTax
Print-BridgeStep 'Vertex shares' $vertexShareValue $baseValue
Print-BridgeStep 'Vertex enterprise basis' $vertexEnterprise $vertexShareValue
Print-BridgeStep 'Vertex 5% rate' $vertexRateValue $vertexEnterprise
Print-BridgeStep 'Vertex 25x year-ten cash' $vertexExit $vertexRateValue
Print-BridgeStep 'Vertex August debt mark' $vertexDebtMark $vertexExit
Print-BridgeStep 'Vertex 19% tax' $vertexTaxValue $vertexDebtMark

$morningstarEnterprise = Get-EnterpriseBridge $rate $shares $claims $false 0 10 0
$morningstarHurdle = Get-EnterpriseBridge $rate $shares $claims $true 0 10 0
$morningstarHistoricalRate = Get-EnterpriseBridge $morningstarOct25WACC $shares $claims $true 0 10 0
$morningstarLaterTerminal = Get-EnterpriseBridge $morningstarOct25WACC $shares $claims $true 0 $morningstarOct25TerminalYear 0
$morningstarMarchTiming = Get-EnterpriseBridge $rate $shares $claims $true 0 $morningstarMarch26TerminalYear 0
$morningstarMarchFade = Get-EnterpriseBridge $rate $shares $claims $true 0 $morningstarMarch26TerminalYear 0 $morningstarMarch26ReportedReturn
Check-Tie $morningstarHistoricalRate $morningstarLaterTerminal 'Gordon timing equivalence'
Check-Tie $morningstarHurdle $morningstarMarchTiming 'March timing equivalence'
Print-BridgeStep 'Morningstar enterprise basis' $morningstarEnterprise $baseValue
Print-BridgeStep 'Morningstar perpetual hurdle R' $morningstarHurdle $morningstarEnterprise
Print-BridgeStep 'Morningstar historical-only 8.6% rate' $morningstarHistoricalRate $morningstarHurdle
Print-BridgeStep 'Morningstar historical-only terminal year 20, same normalized flow' $morningstarLaterTerminal $morningstarHistoricalRate
Print-BridgeStep 'Morningstar March terminal year 15, same normalized flow' $morningstarMarchTiming $morningstarHurdle
Print-BridgeStep 'Morningstar March 27% return fades through year 15' $morningstarMarchFade $morningstarMarchTiming

$sikuliP1MultipleValue = Get-EarningsMultiple $sikuliReferenceMultiple $shares $false
$sikuliMultipleValue = Get-EarningsMultiple $sikuliReferenceMultiple $shares $true
$sikuliSharesValue = Get-EarningsMultiple $sikuliReferenceMultiple $sikuliBasicShares $true
$beatingP1MultipleValue = Get-EarningsMultiple $beatingReferenceMultiple $shares $false
$beatingValue = Get-EarningsMultiple $beatingReferenceMultiple $shares $true
Print-BridgeStep 'Sikuli 13x P1 EPS' $sikuliP1MultipleValue $baseValue
Print-BridgeStep 'Sikuli 13x FY28 GAAP-proxy EPS' $sikuliMultipleValue $sikuliP1MultipleValue
Print-BridgeStep 'Sikuli ~3.11bn shares' $sikuliSharesValue $sikuliMultipleValue
Print-BridgeStep 'Beating The Bull 12x P1 EPS' $beatingP1MultipleValue $baseValue
Print-BridgeStep 'Beating The Bull 12x FY28 GAAP-proxy EPS' $beatingValue $beatingP1MultipleValue

foreach ($path in $current.Keys) {
    'Approved {0} probability={1:F2} to {2:F2} value={3:F9}' -f $path,$weights[$path],$revisedWeights[$path],$current[$path].Floor
}
Check-Tie (Add-Decimals $revisedWeights.Values) 1 'Revised weights check'
$revisedValue = Add-Decimals @(foreach ($path in $current.Keys) { $revisedWeights[$path] * $current[$path].Floor })
Check-Tie ($revisedValue-$baseValue) ($probabilityTransfer * ($current['C'].Floor-$current['B'].Floor)) 'C1 value impact'
Print-BridgeStep 'C1 adopted probability adjustment' $revisedValue $baseValue
foreach ($path in @('B','C')) {
    $case = $scenarios[$path]
    $low = Measure-GoingConcern $case ($rate-[decimal]0.01) 6 $false $false
    $high = Measure-GoingConcern $case ($rate+[decimal]0.01) 6 $false $false
    $noBorrow = Measure-GoingConcern $case $rate 6 $true $false
    $held = Measure-GoingConcern $case $rate 6 $false $true
    'Updated sensitivity {0} low={1:F6} high={2:F6} noBorrow={3:F6} held={4:F6}; raw noBorrow={5:F6} raw held={6:F6}' -f $path,$low.Floor,$high.Floor,$noBorrow.Floor,$held.Floor,$noBorrow.Raw,$held.Raw
}
