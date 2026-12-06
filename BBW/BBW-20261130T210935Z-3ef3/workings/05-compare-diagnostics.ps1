$ErrorActionPreference = 'Stop'

# USD millions except per share, rates and multiples. These are diagnostic inputs only.
# MarketScreener, Projected Income Statement. January end-year labels are one
# higher than BBW's fiscal-year labels. No January 2029 dollar income is public.
$consensusQ4Sales = [decimal]151
$consensusQ4Net = [decimal]14.25
$consensusFy27Sales = [decimal]531
$consensusFy27Net = [decimal]46.87
# Intrinsic Alpha, annual revenue, fiscal years using company labels.
$secondSourceFy27Sales = [decimal]530.48
$secondSourceFy28Sales = [decimal]549.40
# FY2025 10-K and August 1 comparative 10-Q balance-sheet column.
$fiscalYearEndLease = [decimal]28.651+[decimal]98.647
$fiscalYearEndEquity = [decimal]155.028

# Published methods only. Keep all scenario operating forecasts independent.
$argusMultiple = [decimal]16
$argusShares = [decimal]13
$slateRate = [decimal]0.0494+[decimal]0.05
$slateCashMargin = [decimal]0.081
$slateShares = [decimal]13.083436
$slatePlantPerDollar = [decimal]0.13
$slateWorkingPerDollar = [decimal]0.09
$fundamentalyticsRate = [decimal]0.085
$fundamentalyticsGrowth = [decimal]0.025
$valueInvestingRate = [decimal]0.069
$valueInvestingGrowth = [decimal]0.005
$valueInvestingYears = 5
$alphaSpreadRate = [decimal]0.082
$alphaSpreadYears = 5
$alphaSpreadSalesMultiple = [decimal]0.90
$alphaSpreadCashConversion = [decimal]1.08
$glsDividendRate = [decimal]0.10
$glsDividendGrowth = [decimal]0.03
$declaredQuarterlyDividend = [decimal]0.23

$previousStageOutput = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
if ([decimal]121/(Factor ([decimal]0.10) 2) -ne [decimal]100) { throw 'Known PV check failed.' }

$goingConcernIds = @('A','B','C','D')
$comparePaths = @{}
foreach ($goingConcernId in $goingConcernIds) {
    $comparePaths[$goingConcernId] = Run-Path $cases[$goingConcernId] $rate $correctedCash $openingStockWc $false $false
}
$survivalWeight = Sum-Decimal ($goingConcernIds | ForEach-Object { $probabilities[$_] })
$derivedFy26Ebit = ([decimal]$h126.Gross-[decimal]$h126.Sga-$refund)+$q3Ebit+$q4Ebit
$postNovemberFraction = 1-$novShare
$salesTailShare = $postNovemberFraction*$q4total/$fy26Total
$earningsTailShare = $postNovemberFraction*$q4Ebit/$derivedFy26Ebit

$calendarizedP1Sales = $postNovemberFraction*$consensusQ4Sales+(1-$salesTailShare)*$consensusFy27Sales
$calendarizedP1Net = $postNovemberFraction*$consensusQ4Net+(1-$earningsTailShare)*$consensusFy27Net
$calendarizedP2Sales = $salesTailShare*$secondSourceFy27Sales+(1-$salesTailShare)*$secondSourceFy28Sales

'Filed FY25 operating lease / equity | TTM CFO less total capex | same less refund principal and SBC'
Display @(($fiscalYearEndLease/$fiscalYearEndEquity),($ttm.Cfo-$ttm.Capex),($ttm.Cfo-$ttm.Capex-$refund-$ttm.Sbc))
'Seasonality | Q4 post-Nov share | annual revenue tail | annual earnings tail | FY26 normalized EBIT | FY26 normalized NI'
Display @('Inputs',$postNovemberFraction,$salesTailShare,$earningsTailShare,$derivedFy26Ebit,($derivedFy26Ebit*(1-$tax)))
'P | Series | Revenue | Net income | EPS'
Display @(1,'MarketScreener rebased',$calendarizedP1Sales,$calendarizedP1Net,($calendarizedP1Net/$shares))
Display @(2,'Intrinsic Alpha rebased',$calendarizedP2Sales,'NC','NC')
for ($periodIndex=0; $periodIndex -lt 2; $periodIndex++) {
    $conditionalSales = [decimal]0
    $conditionalNet = [decimal]0
    foreach ($goingConcernId in $goingConcernIds) {
        $forecastRow = $comparePaths[$goingConcernId].Rows[$periodIndex]
        $conditionalSales += $probabilities[$goingConcernId]*$forecastRow.Revenue/$survivalWeight
        $conditionalNet += $probabilities[$goingConcernId]*$forecastRow.NI/$survivalWeight
    }
    $coreForecast = $comparePaths.A.Rows[$periodIndex]
    Display @(($periodIndex+1),'Conditional weighted',$conditionalSales,$conditionalNet,($conditionalNet/$shares))
    Display @(($periodIndex+1),'Workshop Core',$coreForecast.Revenue,$coreForecast.NI,($coreForecast.NI/$shares))
}
$corePeriodOne = $comparePaths.A.Rows[0]
$corePeriodTwo = $comparePaths.A.Rows[1]
$periodOneGap = $calendarizedP1Net-$corePeriodOne.NI
$periodOneScale = ($calendarizedP1Sales-$corePeriodOne.Revenue)*($corePeriodOne.NI/$corePeriodOne.Revenue)
$periodTwoScale = ($calendarizedP2Sales-$corePeriodTwo.Revenue)*($corePeriodTwo.NI/$corePeriodTwo.Revenue)
'P1 net gap | P1 scale | P1 margin plus unobserved basis | P2 scale'
Display @($periodOneGap,$periodOneScale,($periodOneGap-$periodOneScale),$periodTwoScale)

function Get-DiagnosticEquity(
    [decimal]$RequiredReturn,
    [int]$Years = 10,
    [decimal]$TerminalGrowth = -1,
    [string]$TerminalBasis = 'Reinvestment',
    [decimal]$Multiple = 0,
    [decimal]$ShareCount = $shares,
    [decimal]$OpeningCashAdjustment = ($correctedCash-$operatingCash0),
    [string]$CashBasis = 'Owner',
    [bool]$ReturnNewCapitalAtDiscount = $false
) {
    $weightedEquity = [decimal]0
    foreach ($pathId in $goingConcernIds) {
        $path = $comparePaths[$pathId]
        $perpetuityGrowth = [decimal]$cases[$pathId].G
        if ($TerminalGrowth -ge 0) { $perpetuityGrowth = $TerminalGrowth }
        if ($RequiredReturn -le $perpetuityGrowth) { throw 'Invalid perpetuity assumptions.' }
        $valueOfYears = [decimal]0
        $lastCash = [decimal]0
        $lastSales = [decimal]$ttm.Revenue
        foreach ($forecast in ($path.Rows | Select-Object -First $Years)) {
            $lastCash = [decimal]$forecast.Owner
            switch ($CashBasis) {
                'Cash earnings' {
                    # Use a full-year TTM starting base in the first explicit year.
                    $requiredCapital = ($slatePlantPerDollar+$slateWorkingPerDollar)*
                        [Math]::Max([decimal]0,($forecast.Revenue-$lastSales))
                    $lastCash = $slateCashMargin*$forecast.Revenue-$requiredCapital
                }
                'Alpha conversion' { $lastCash = $alphaSpreadCashConversion*$forecast.NI }
            }
            $valueOfYears += $lastCash/(Factor $RequiredReturn $forecast.Period)
            $lastSales = $forecast.Revenue
        }
        $lastPeriod = $path.Rows[$Years-1]
        $endValue = [decimal]0
        switch ($TerminalBasis) {
            'Reinvestment' {
                # Keep each case's R at the Refute value to isolate the discount-rate step.
                $nextNopat = $lastPeriod.Ebit*(1+$perpetuityGrowth)*(1-$tax)
                $nextNet = ($lastPeriod.Ebit*(1+$perpetuityGrowth)-$lastPeriod.Debt*[decimal]0.065)*(1-$tax)
                $prospectiveReturn = $path.R
                if ($ReturnNewCapitalAtDiscount) { $prospectiveReturn = $RequiredReturn }
                $nextInvestment = $perpetuityGrowth*$nextNopat/$prospectiveReturn
                $endValue = ($nextNet-$nextInvestment*(1-$lev))/($RequiredReturn-$perpetuityGrowth)
            }
            'Cash perpetuity' { $endValue = $lastCash*(1+$perpetuityGrowth)/($RequiredReturn-$perpetuityGrowth) }
            'Cash earnings' {
                $nextCash = $slateCashMargin*$lastPeriod.Revenue*(1+$perpetuityGrowth)
                $endValue = $nextCash/$RequiredReturn
            }
            'Earnings multiple' { $endValue = $Multiple*$lastPeriod.NI*(1+$perpetuityGrowth) }
            'Sales multiple' { $endValue = $Multiple*$lastPeriod.Revenue }
        }
        $perShare = ($valueOfYears+$endValue/(Factor $RequiredReturn $Years)+$OpeningCashAdjustment)/$ShareCount
        $weightedEquity += $probabilities[$pathId]*[Math]::Max([decimal]0,$perShare)
    }
    return $weightedEquity
}

$compareBase = Get-DiagnosticEquity $rate
if ([Math]::Abs($compareBase-$weightedBoth) -gt [decimal]0.00000001) { throw 'Refute value failed to reproduce.' }
'Bridge | Step | Weighted value | Increment since previous step for method'
Display @('Refute','Baseline',$compareBase,[decimal]0)

$argusExit = Get-DiagnosticEquity $rate -TerminalBasis 'Earnings multiple' -Multiple $argusMultiple
$argusHorizon = $survivalWeight*$argusMultiple*$derivedFy26Ebit*(1-$tax)/$shares
$argusDenominator = $argusHorizon*$shares/$argusShares
Display @('Argus','16x forward earnings terminal',$argusExit,($argusExit-$compareBase))
Display @('Argus','Spot 16x normalized FY26 net',$argusHorizon,($argusHorizon-$argusExit))
Display @('Argus','March basic shares',$argusDenominator,($argusDenominator-$argusHorizon))

$slateDiscount = Get-DiagnosticEquity $slateRate
$slateTerminalReturn = Get-DiagnosticEquity $slateRate -ReturnNewCapitalAtDiscount $true
$slateCash = Get-DiagnosticEquity $slateRate -CashBasis 'Cash earnings' -TerminalBasis 'Cash earnings'
$slateDenominator = Get-DiagnosticEquity $slateRate -CashBasis 'Cash earnings' -TerminalBasis 'Cash earnings' -ShareCount $slateShares
Display @('Slate Finch','Discount',$slateDiscount,($slateDiscount-$compareBase))
Display @('Slate Finch','Return on new terminal capital equals rate',$slateTerminalReturn,($slateTerminalReturn-$slateDiscount))
Display @('Slate Finch','Cash basis proxy',$slateCash,($slateCash-$slateTerminalReturn))
Display @('Slate Finch','Dated share count proxy',$slateDenominator,($slateDenominator-$slateCash))

$fundamentalyticsDiscount = Get-DiagnosticEquity $fundamentalyticsRate
$fundamentalyticsTerminal = Get-DiagnosticEquity $fundamentalyticsRate -TerminalGrowth $fundamentalyticsGrowth
$fundamentalyticsCash = Get-DiagnosticEquity $fundamentalyticsRate -TerminalGrowth $fundamentalyticsGrowth -TerminalBasis 'Cash perpetuity'
$fundamentalyticsNetCash = Get-DiagnosticEquity $fundamentalyticsRate -TerminalGrowth $fundamentalyticsGrowth -TerminalBasis 'Cash perpetuity' -OpeningCashAdjustment $cashAug
Display @('Fundamentalytics','Discount',$fundamentalyticsDiscount,($fundamentalyticsDiscount-$compareBase))
Display @('Fundamentalytics','Terminal growth',$fundamentalyticsTerminal,($fundamentalyticsTerminal-$fundamentalyticsDiscount))
Display @('Fundamentalytics','Cash perpetuity',$fundamentalyticsCash,($fundamentalyticsCash-$fundamentalyticsTerminal))
Display @('Fundamentalytics','Filed unrestricted net cash',$fundamentalyticsNetCash,($fundamentalyticsNetCash-$fundamentalyticsCash))

$valueInvestingDiscount = Get-DiagnosticEquity $valueInvestingRate
$valueInvestingHorizon = Get-DiagnosticEquity $valueInvestingRate -Years $valueInvestingYears
$valueInvestingTerminal = Get-DiagnosticEquity $valueInvestingRate -Years $valueInvestingYears -TerminalGrowth $valueInvestingGrowth
Display @('ValueInvesting.io','Discount',$valueInvestingDiscount,($valueInvestingDiscount-$compareBase))
Display @('ValueInvesting.io','Five annual periods',$valueInvestingHorizon,($valueInvestingHorizon-$valueInvestingDiscount))
Display @('ValueInvesting.io','Terminal growth',$valueInvestingTerminal,($valueInvestingTerminal-$valueInvestingHorizon))

$alphaDiscount = Get-DiagnosticEquity $alphaSpreadRate
$alphaHorizon = Get-DiagnosticEquity $alphaSpreadRate -Years $alphaSpreadYears
$alphaTerminal = Get-DiagnosticEquity $alphaSpreadRate -Years $alphaSpreadYears -TerminalBasis 'Sales multiple' -Multiple $alphaSpreadSalesMultiple
$alphaCash = Get-DiagnosticEquity $alphaSpreadRate -Years $alphaSpreadYears -TerminalBasis 'Sales multiple' -Multiple $alphaSpreadSalesMultiple -CashBasis 'Alpha conversion'
Display @('Alpha Spread','Discount',$alphaDiscount,($alphaDiscount-$compareBase))
Display @('Alpha Spread','Five annual periods',$alphaHorizon,($alphaHorizon-$alphaDiscount))
Display @('Alpha Spread','0.9x P/S exit',$alphaTerminal,($alphaTerminal-$alphaHorizon))
Display @('Alpha Spread','NI to FCFE conversion',$alphaCash,($alphaCash-$alphaTerminal))

$simplyTerminal = Get-DiagnosticEquity $rate -TerminalBasis 'Cash perpetuity'
$simplyCash = Get-DiagnosticEquity $rate -TerminalBasis 'Cash perpetuity' -OpeningCashAdjustment 0
$simplyDenominator = Get-DiagnosticEquity $rate -TerminalBasis 'Cash perpetuity' -OpeningCashAdjustment 0 -ShareCount $normalizedSbcShares
Display @('Simply Wall St','Cash perpetuity',$simplyTerminal,($simplyTerminal-$compareBase))
Display @('Simply Wall St','No separate opening cash item',$simplyCash,($simplyCash-$simplyTerminal))
Display @('Simply Wall St','Latest filed basic shares proxy',$simplyDenominator,($simplyDenominator-$simplyCash))

$glsDividendDiscount = Get-DiagnosticEquity $glsDividendRate
$glsDividendTerminal = Get-DiagnosticEquity $glsDividendRate -TerminalGrowth $glsDividendGrowth
$glsDividendPayout = $survivalWeight*4*$declaredQuarterlyDividend*(1+$glsDividendGrowth)/($glsDividendRate-$glsDividendGrowth)
Display @('GLS DDM','Discount',$glsDividendDiscount,($glsDividendDiscount-$compareBase))
Display @('GLS DDM','Perpetual growth',$glsDividendTerminal,($glsDividendTerminal-$glsDividendDiscount))
Display @('GLS DDM','Dividend basis',$glsDividendPayout,($glsDividendPayout-$glsDividendTerminal))

'Outcome | Probability | USD per share'
foreach ($goingConcernId in $goingConcernIds) {
    Display @($goingConcernId,$probabilities[$goingConcernId],$comparePaths[$goingConcernId].Value)
}
Display @('E',$probabilities.E,[decimal]0)
Display @('Weighted',([decimal]1),$compareBase)
