# Veeva Compare diagnostics. USD millions except per-share values. Decimal rates.
# None of the inputs in this section are applied to the corrected valuation.

# MarketScreener, Projected Income Statement (annual and quarterly), retrieved 2026-11-30.
$consensusFiscal = @{
    FY27 = @{ Revenue=[decimal]3690; EBT=[decimal]1373; Income=[decimal]1067; EPS=[decimal]6.433 }
    FY28 = @{ Revenue=[decimal]4144; EBT=[decimal]1534; Income=[decimal]1204; EPS=[decimal]7.239 }
    FY29 = @{ Revenue=[decimal]4653; EBT=[decimal]1745; Income=[decimal]1390; EPS=[decimal]8.252 }
}
$consensusQuarter = @{
    FY27 = @{ Revenue=[decimal]944.1; EBT=[decimal]349.4; Income=[decimal]268.8 }
    FY28 = @{ Revenue=[decimal]1067; EBT=[decimal]400.7; Income=[decimal]314.4 }
}
$yearEndQuarterShare = [decimal]2 / [decimal]3
$undisclosedQuarterAnnualShare = [decimal]1 / [decimal]4

# Morningstar's generic wide-moat fade range begins at ten years.
$morningstarFadeYears = 10

# Henry Fund, VEEV-S26, appendix p. 20 and cover date April 20, 2026.
$henryWacc = [decimal]0.0977
$henryGrowth = [decimal]0.025
$henryExcessCash = [decimal]1357.3
$henryShortTermInvestments = [decimal]5139.6
$henryGoodwill = [decimal]439.9
$henryShares = [decimal]163.7
$henryFyeGaap = [decimal]182.41
$henryFyeAdjusted = [decimal]223.67
$henryReportGaap = [decimal]186.13
$henryReportAdjusted = [decimal]228.23
$henryP10Cash = [decimal[]]@(2410.2,3029.7)
$henryTerminalValue = [decimal[]]@(33981.6,42715.2)
$henryDcfWeight = [decimal]0.75
$henryEarningsWeight = [decimal]0.15
$henryFreeCashWeight = [decimal]0.10
$henryGaapMultiple = [decimal]30.8
$henryGaapEarningsValue = [decimal]199.27
$henryAdjustedEarningsValue = [decimal]175.65
$henryFreeCashValue = [decimal]260.23

# First check a discount and a simple off-calendar fiscal stub with exact results.
function Get-DiscountDivisor([decimal] $Rate, [int] $Years) {
    $divisor = [decimal]1
    for ($year = 1; $year -le $Years; $year++) { $divisor *= (1 + $Rate) }
    return $divisor
}

function Join-FiscalPeriods([decimal] $OpeningQuarter, [decimal] $FiscalYear, [decimal] $ClosingQuarter) {
    return $FiscalYear + ($OpeningQuarter - $ClosingQuarter) * $yearEndQuarterShare
}

if ((Get-DiscountDivisor ([decimal]0.10) 2) -ne [decimal]1.21 -or
    (Join-FiscalPeriods 30 120 60) -ne [decimal]100) {
    throw 'Known-input comparison tests failed.'
}

# Import the independently reconstructed refute drivers and preserve that script's output.
$refuteOutput = . (Join-Path $PSScriptRoot '04-refute-dcf.ps1')
$correctedInputs = $alternatives[-1]
$currentExcess = $excess + $correctedInputs.CashAdjustment
$failureProbability = [decimal]0.01
$forecasts = [ordered]@{}
$correctedWeighted = [decimal]0
$totalProbability = $failureProbability
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $forecasts[$id] = Audit-Outcome $case $correctedInputs $baseRate $debtShare $null
    $correctedWeighted += $case.P * $forecasts[$id].Price
    $totalProbability += $case.P
}
$expectedRefuteRow = 'R1+R2|Weighted|{0:0.000000}|ProbabilityTotal|1.000000' -f $correctedWeighted
if ($totalProbability -ne [decimal]1 -or $refuteOutput -notcontains $expectedRefuteRow) {
    throw 'The imported outcome weights or weighted value failed reconciliation.'
}

Print-Row @('Baseline','Weighted value',$correctedWeighted,'shares',$shares,'excess',$currentExcess,'rate',$baseRate)
$modelPeriodOneBookIncome = [decimal]0
foreach ($period in 1..2) {
    $opening = if ($period -eq 1) { 'FY27' } else { 'FY28' }
    $ending = if ($period -eq 1) { 'FY28' } else { 'FY29' }
    $aligned = @{}
    foreach ($field in @('Revenue','EBT','Income')) {
        $closingQuarter = if ($consensusQuarter.ContainsKey($ending)) {
            $consensusQuarter[$ending][$field]
        } else {
            $consensusFiscal[$ending][$field] * $undisclosedQuarterAnnualShare
        }
        $aligned[$field] = Join-FiscalPeriods $consensusQuarter[$opening][$field] $consensusFiscal[$ending][$field] $closingQuarter
    }
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in $cases.Keys) {
        $row = $forecasts[$id].Rows[$period-1]
        $weightedRevenue += $cases[$id].P * $row.Sales
        $weightedIncome += $cases[$id].P * $row.NetIncome
    }
    if ($period -eq 1) {
        $modelPeriodOneBookIncome = $weightedIncome - (1 - $failureProbability) * $correctedInputs.Credits[0]
    }
    $likely = $forecasts.A.Rows[$period-1]
    Print-Row @('Consensus',$period,'MarketScreener',$aligned.Revenue,$aligned.Income,($aligned.Income/$shares))
    Print-Row @('Consensus',$period,'Weighted model',$weightedRevenue,$weightedIncome,($weightedIncome/$shares))
    Print-Row @('Consensus',$period,'A Suite Expansion',$likely.Sales,$likely.NetIncome,($likely.NetIncome/$shares))
    $gap = $aligned.Income - $likely.NetIncome
    $creditBasis = -$correctedInputs.Credits[$period-1]
    $scale = ($aligned.Revenue - $likely.Sales) * ($likely.NetIncome / $likely.Sales)
    $remaining = $gap - $creditBasis - $scale
    Print-Row @('Gap',$period,$gap,$creditBasis,$scale,$remaining,($aligned.EBT-$aligned.Income),($likely.NetIncome/$likely.Sales))
}
foreach ($fiscal in @('FY27','FY28','FY29')) {
    $outside = $consensusFiscal[$fiscal]
    Print-Row @('Fiscal EPS implied denominator',$fiscal,($outside.Income/$outside.EPS))
}

function Get-MethodValue([hashtable] $Convention) {
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $forecast = $forecasts[$id]
        $discount = $Convention.Rate
        $growth = if ($Convention.ContainsKey('Growth')) { $Convention.Growth } else { $case.G }
        $beginningReturn = if ($case.Moat) { $moatReturn } else { $baseRate }
        $finalReturn = if ($Convention.TerminalRAtDiscount) { $discount } else { $beginningReturn }
        $pv = [decimal]0
        foreach ($row in $forecast.Rows) {
            $pv += $row.Owner / (Get-DiscountDivisor $discount $row.P)
        }
        $nopat = $forecast.Rows[-1].EBIT * (1 - $normalizedTaxPct[-1]/100)
        for ($year = 1; $year -le $Convention.FadeYears; $year++) {
            $nopat *= (1 + $growth)
            $newReturn = $beginningReturn + ($finalReturn - $beginningReturn) * $year / [decimal]$Convention.FadeYears
            $cash = $nopat * (1 - (1 - $debtShare) * $growth / $newReturn)
            $pv += $cash / (Get-DiscountDivisor $discount (10 + $year))
        }
        $terminalCash = if ($Convention.RollFinalCash) {
            $forecast.Rows[-1].Owner * (1 + $growth)
        } else {
            $nopat * (1 + $growth) * (1 - (1 - $debtShare) * $growth / $finalReturn)
        }
        $pv += $terminalCash / ($discount - $growth) / (Get-DiscountDivisor $discount (10 + $Convention.FadeYears))
        $value = [math]::Max([decimal]0,[decimal](($pv+$Convention.Excess)/$Convention.Shares))
        $weighted += $case.P * $value
    }
    return $weighted
}

function Write-BridgeStep([string] $Method, [string] $Step, [hashtable] $Convention, [decimal] $Prior) {
    $value = Get-MethodValue $Convention
    Print-Row @('Method',$Method,$Step,($value-$Prior),$value) | Write-Host
    return $value
}

$conventions = @{Rate=$baseRate; Excess=$currentExcess; Shares=$shares; FadeYears=0
    TerminalRAtDiscount=$false; RollFinalCash=$false}
$bridgeBaseline = Get-MethodValue $conventions
if ([math]::Abs($bridgeBaseline - $correctedWeighted) -gt [decimal]0.000001 -or $debtShare -ne 0) {
    throw 'The bridge base or zero-leverage FCFF mapping failed.'
}
$method = $conventions.Clone()
$prior = Write-BridgeStep 'Morningstar' 'FCFF with initial discount held' $method $bridgeBaseline
$method.TerminalRAtDiscount = $true
$prior = Write-BridgeStep 'Morningstar' 'Immediate WACC return on terminal new capital' $method $prior
$method.FadeYears = $morningstarFadeYears
$prior = Write-BridgeStep 'Morningstar' 'Ten-year transition to WACC return' $method $prior

$method = $conventions.Clone()
$prior = Write-BridgeStep 'Henry Fund' 'FCFF with initial discount held' $method $bridgeBaseline
$method.Rate = $henryWacc
$prior = Write-BridgeStep 'Henry Fund' 'Discount rate only' $method $prior
$method.Growth = $henryGrowth
$prior = Write-BridgeStep 'Henry Fund' 'Perpetuity growth only' $method $prior
$method.RollFinalCash = $true
$prior = Write-BridgeStep 'Henry Fund' 'Terminal cash flow from final explicit cash flow' $method $prior
$method.Excess = $henryExcessCash + $henryShortTermInvestments
$prior = Write-BridgeStep 'Henry Fund' 'January financial assets' $method $prior
$method.Excess += $henryGoodwill
$prior = Write-BridgeStep 'Henry Fund' 'Goodwill add-on' $method $prior
$method.Shares = $henryShares
$prior = Write-BridgeStep 'Henry Fund' 'Share denominator only' $method $prior

for ($i = 0; $i -lt $henryP10Cash.Count; $i++) {
    $publishedNextCash = $henryTerminalValue[$i] * ($henryWacc - $henryGrowth)
    $derivedNextCash = $henryP10Cash[$i] * (1 + $henryGrowth)
    Print-Row @('Henry terminal convention test',$i,$publishedNextCash,$derivedNextCash,($publishedNextCash-$derivedNextCash))
}
Print-Row @('Henry residuals','GAAP FYE',($henryFyeGaap-$prior),'GAAP report date',($henryReportGaap-$prior),
    'Outside adjusted minus GAAP FYE',($henryFyeAdjusted-$henryFyeGaap),'Outside adjusted minus GAAP report date',($henryReportAdjusted-$henryReportGaap))

# Isolate the source's 15% GAAP P/E leg with model earnings as a diagnostic.
# The EV/FCF denominator and the adjusted P/E numerator are not exposed by the run.
$modelEarningsIndication = $henryGaapMultiple * $modelPeriodOneBookIncome / $henryShares
$earningsMixEffect = $henryEarningsWeight * ($modelEarningsIndication - $prior)
Print-Row @('Method','Henry GAAP composite','Reweight 15% to P/E on normalized model income',
    $earningsMixEffect,($prior+$earningsMixEffect),$modelEarningsIndication)
$publishedGaapComposite = $henryDcfWeight*$henryReportGaap + $henryEarningsWeight*$henryGaapEarningsValue + $henryFreeCashWeight*$henryFreeCashValue
$publishedAdjustedComposite = $henryDcfWeight*$henryReportAdjusted + $henryEarningsWeight*$henryAdjustedEarningsValue + $henryFreeCashWeight*$henryFreeCashValue
Print-Row @('Henry published components independently blended',$publishedGaapComposite,$publishedAdjustedComposite)
