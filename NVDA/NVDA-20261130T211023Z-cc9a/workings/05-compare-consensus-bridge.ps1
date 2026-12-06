$ErrorActionPreference = 'Stop'

# MarketScreener projected income statement, USD billions, retrieved 2026-11-30.
# Columns are FY27 Q4, FY28 Q1-Q4, and FY29 Q1-Q2.
$streetSales = 130.826d,147.592d,168.825d,192.532d,215.044d,216.202d,224.169d
$streetIncome = 68.864d,79.199d,91.705d,104.621d,118.522d,115.812d,120.847d
$streetYear29Sales = 922.573d
$streetYear29Income = 491.622d
$fy29Q2End = [datetime]'2028-07-30'
$fy29Q3End = [datetime]'2028-10-29'
$fy29End = [datetime]'2029-01-28'

# Morningstar, August 26 model in analyst report dated November 9, p. 16.
$publishedAugustWacc = 0.098d
$publishedAugustPerpetuityYear = 20
$publishedAugustStageGrowth = 0.09d
$publishedAugustStageInvestment = 0.30d

# Other published methods, diagnostics only. FPI specifies a 10-year DCF and
# gives an illustrative Gordon formula plus its target sleeve weight.
$fpiTargetWeight = 0.20d
$fpiReportedMeanTarget = 311.16d
$octCashAndMarketableDebt = 29.089d+20.952d+3.471d
# Beating The Bull, November 25 report, p. 4, central valuation convention.
$publishedForwardMultiple = 11.5d
$publishedForwardShares = 24.1d
$publishedForwardOpex = 50d
$publishedForwardOtherIncome = 6d
$publishedForwardTax = 0.165d

# Known check before loading or running any valuation calculations.
$knownDiscount = 1d
for ($year=0;$year -lt 2;$year++) { $knownDiscount *= 1d+0.10d }
if (121d/$knownDiscount -ne 100d) { throw 'Two-period decimal discount check failed.' }

. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

$corrected = $allRuns.R4
$goingConcernWeight = Sum-Values ($cases.Keys | ForEach-Object { $odds[$_] })
Assert-Close (Sum-Values ($odds.Values)) 1d 'Probability total'
$compareBase = Sum-Values ($odds.Keys | ForEach-Object { $odds[$_]*$corrected[$_].Value })
Assert-Close ([math]::Round($compareBase,9)) 286.141637065d 'Refute value as printed'
$compareExcess = $baseExcess-$placementPaid*$nonmarketHaircut

function Move-ToNovember($Quarter,[decimal]$FY29) {
    $firstEnd = $valuation.AddYears(1)
    $secondEnd = $valuation.AddYears(2)
    $fy27Q4Weight = [decimal]($fy27End-$valuation).Days/[decimal]($fy27End-$october).Days
    $fy28Q4First = [decimal]($firstEnd-$fy28Q4Begins).Days/[decimal]($fy28End-$fy28Q4Begins).Days
    $fy29SecondHalfWeight = [decimal]($secondEnd-$fy29Q2End).Days/[decimal]($fy29End-$fy29Q2End).Days
    $fy29SecondHalf = $FY29-$Quarter[5]-$Quarter[6]
    $first = $fy27Q4Weight*$Quarter[0]+(Sum-Values ($Quarter[1..3]))+$fy28Q4First*$Quarter[4]
    $second = (1d-$fy28Q4First)*$Quarter[4]+$Quarter[5]+$Quarter[6]+$fy29SecondHalfWeight*$fy29SecondHalf
    $q3Weight = [decimal]($secondEnd-$fy29Q3End).Days/[decimal]($fy29End-$fy29Q3End).Days
    $splitEffect = ($fy29SecondHalf*0.05d)*(1d-$q3Weight)
    Assert-Close ($fy28Q4First+(1d-$fy28Q4First)) 1d 'FY28 Q4 allocation'
    return @{ P1=$first; P2=$second; H2=$fy29SecondHalf; Shift=$splitEffect }
}

$rebasedSales = Move-ToNovember $streetSales $streetYear29Sales
$rebasedIncome = Move-ToNovember $streetIncome $streetYear29Income
'Consensus source residual FY29 H2 sales {0:F6}, net income {1:F6}' -f $rebasedSales.H2,$rebasedIncome.H2
'P2 impact of shifting 5 percentage points of the H2 total from Q4 to Q3: sales {0:F6}, income {1:F6}' -f $rebasedSales.Shift,$rebasedIncome.Shift
'Period | Series | Revenue | NI | EPS'
for ($i=0;$i -lt 2;$i++) {
    $period = 'P'+($i+1)
    $consensusRevenue = $rebasedSales[$period]
    $consensusIncome = $rebasedIncome[$period]
    $mode = $corrected.A.Rows[$i]
    $weightedSales = Sum-Values ($cases.Keys | ForEach-Object { $odds[$_]*$corrected[$_].Rows[$i].Revenue })
    $weightedIncome = Sum-Values ($cases.Keys | ForEach-Object { $odds[$_]*$corrected[$_].Rows[$i].NI })
    '{0} | Consensus | {1:F6} | {2:F6} | {3:F6}' -f $period,$consensusRevenue,$consensusIncome,($consensusIncome/$diluted)
    '{0} | Model known contribution | {1:F6} | {2:F6} | {3:F6}' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$diluted)
    '{0} | Model conditional on A-E | {1:F6} | {2:F6} | {3:F6}' -f $period,($weightedSales/$goingConcernWeight),($weightedIncome/$goingConcernWeight),($weightedIncome/$goingConcernWeight/$diluted)
    '{0} | Model A | {1:F6} | {2:F6} | {3:F6}' -f $period,$mode.Revenue,$mode.NI,($mode.NI/$diluted)
    $gap = $consensusIncome-$mode.NI
    $scale = ($consensusRevenue-$mode.Revenue)*$mode.NI/$mode.Revenue
    $unallocated = $gap-$scale
    '{0} | Gap {1:F6} | Scale {2:F6} | Basis plus margin {3:F6} | A net margin {4:P6} | Consensus net margin {5:P6}' -f $period,$gap,$scale,$unallocated,($mode.NI/$mode.Revenue),($consensusIncome/$consensusRevenue)
}

function Get-MorningstarDiagnostic(
    [decimal]$Rate,[bool]$ResetTerminal,[int]$FadeYears,$GrowthInFade,$InvestmentInFade,
    [switch]$FromLastFCFF,[decimal]$ExcessAssets=$compareExcess
) {
    [decimal]$weightedValue = 0d
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $rows = $corrected[$id].Rows
        $lastRow = $rows[-1]
        $factor = 1d
        $firmPV = 0d
        foreach ($line in $rows) {
            $factor *= (1d+$Rate)
            $nopat = $line.EBIT*(1d-$line.TaxRate)
            if ($line.Period -eq 1) {
                # R3 allocates first-period pretax income and interest by fiscal tax basis.
                $stubFraction = [decimal]($fy27End-$valuation).Days/[decimal]($valuation.AddYears(1)-$valuation).Days
                $afterTaxInterest = $line.Interest*($stubFraction*(1d-$q4.Tax)+(1d-$stubFraction)*(1d-$case.Tax[0]))
                $nopat = $line.NI+$line.SpecifiedLoss+$afterTaxInterest
            }
            $firmCF = $nopat-$line.SpecifiedLoss-$line.NetInvestment
            $firmPV += $firmCF/$factor
        }
        $ebitAfterTax = $lastRow.EBIT*(1d-$lastRow.TaxRate)
        $startingReturn = $Rate
        if ($case.R) { $startingReturn = $case.R }
        $terminalReturn = $startingReturn
        if ($ResetTerminal) { $terminalReturn = $Rate }
        for ($extraYear=1;$extraYear -le $FadeYears;$extraYear++) {
            $growth = $case.G
            if ($null -ne $GrowthInFade) { $growth = [decimal]$GrowthInFade }
            $ebitAfterTax *= 1d+$growth
            $returnInFade = $startingReturn+($terminalReturn-$startingReturn)*$extraYear/[decimal]$FadeYears
            $investRate = $growth/$returnInFade
            if ($null -ne $InvestmentInFade) { $investRate = [decimal]$InvestmentInFade }
            $factor *= 1d+$Rate
            $firmPV += $ebitAfterTax*(1d-$investRate)/$factor
        }
        $terminalFCFF = $ebitAfterTax*(1d+$case.G)*(1d-$case.G/$terminalReturn)
        if ($FromLastFCFF) { $terminalFCFF = ($ebitAfterTax-$lastRow.NetInvestment-$lastRow.SpecifiedLoss)*(1d+$case.G) }
        $firmPV += $terminalFCFF/($Rate-$case.G)/$factor
        $equityPerShare = ($firmPV+$ExcessAssets-$originalDebt)/$diluted
        $weightedValue += $odds[$id]*[math]::Max(0d,$equityPerShare)
    }
    return $weightedValue
}

$bridgeMorningstar = [ordered]@{
    'Refute FCFE' = $compareBase
    'FCFF and deduct opening debt' = (Get-MorningstarDiagnostic $discount $false 0 $null $null)
    'Terminal R becomes the discount rate at year 11' = (Get-MorningstarDiagnostic $discount $true 0 $null $null)
    'Move that reset to Year 20 end with a linear fade' = (Get-MorningstarDiagnostic $discount $true ($publishedAugustPerpetuityYear-10) $null $null)
    'Use August WACC' = (Get-MorningstarDiagnostic $publishedAugustWacc $true ($publishedAugustPerpetuityYear-10) $null $null)
    'Use August Stage II EBI growth' = (Get-MorningstarDiagnostic $publishedAugustWacc $true ($publishedAugustPerpetuityYear-10) $publishedAugustStageGrowth $null)
    'Use August Stage II investment share' = (Get-MorningstarDiagnostic $publishedAugustWacc $true ($publishedAugustPerpetuityYear-10) $publishedAugustStageGrowth $publishedAugustStageInvestment)
}

$priorDiagnostic = $compareBase
foreach ($diagnostic in $bridgeMorningstar.GetEnumerator()) {
    'Morningstar | {0} | {1:F8} | cumulative value {2:F8}' -f $diagnostic.Key,($diagnostic.Value-$priorDiagnostic),$diagnostic.Value
    $priorDiagnostic = $diagnostic.Value
}

$fpiCashBasis = Get-MorningstarDiagnostic $discount $false 0 $null $null
$fpiTerminal = Get-MorningstarDiagnostic $discount $false 0 $null $null -FromLastFCFF
$fpiNetDebtBasis = Get-MorningstarDiagnostic $discount $false 0 $null $null -FromLastFCFF -ExcessAssets $octCashAndMarketableDebt
# The target sleeve is a separate arithmetic blend after the FCFF diagnostic.
# Leave the remainder in the preceding diagnostic because FPI's relative value is undisclosed.
$fpiPartialBlend = (1d-$fpiTargetWeight)*$fpiNetDebtBasis+$fpiTargetWeight*$fpiReportedMeanTarget
$bridgeFpi = [ordered]@{
    'Refute FCFE' = $compareBase
    'FCFF and deduct debt' = $fpiCashBasis
    'Grow last annual FCFF into perpetuity' = $fpiTerminal
    'Use the October cash and marketable debt securities for net debt' = $fpiNetDebtBasis
    'Blend in the 20 percent target sleeve after calculating present value' = $fpiPartialBlend
}
$priorDiagnostic = $compareBase
foreach ($diagnostic in $bridgeFpi.GetEnumerator()) {
    'FPI | {0} | {1:F8} | cumulative value {2:F8}' -f $diagnostic.Key,($diagnostic.Value-$priorDiagnostic),$diagnostic.Value
    $priorDiagnostic = $diagnostic.Value
}

[decimal]$weightedFy28Income = 0d
[decimal]$weightedAtOutsideOpex = 0d
[decimal]$weightedAtOutsideOtherIncome = 0d
[decimal]$weightedAtOutsideTax = 0d
$fiscal28Tail = $fy28End-$valuation.AddYears(1)
$secondPeriodDays = [decimal]($valuation.AddYears(2)-$valuation.AddYears(1)).Days
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $fy28CN = Sum-Values $case.C28
    $fy28Graphics = Sum-Values $case.G28
    $fy28Revenue = $fy28CN+$fy28Graphics
    $fy28Gross = $fy28CN*$case.ComputeGM[0]+$fy28Graphics*$fixedRatios.GraphicsGM
    $retentionExpense = $hfExpectedRetention*7d/$hfTermMonths
    $fy28Ebit = $fy28Gross-$fy28Revenue*($case.RD[0]+$case.SGA[0])-$retentionExpense
    $fy28Interest = (Get-AnnualCoupon $originalDebt $fy27End ($valuation.AddYears(1)) $true)*$earlyFY28Days/365d
    $fy28Interest += (Get-AnnualCoupon $corrected[$id].Rows[0].Debt ($valuation.AddYears(1)) $fy28End $true)*[decimal]$fiscal28Tail.Days/365d
    $loss = $case.Loss[0]+$case.Loss[1]*[decimal]$fiscal28Tail.Days/$secondPeriodDays
    $fy28Income = ($fy28Ebit-$fy28Interest)*(1d-$case.Tax[0])-$loss
    $weightedFy28Income += $odds[$id]*$fy28Income
    $outsideOpexPretax = $fy28Gross-$publishedForwardOpex-$fy28Interest
    $outsideOtherPretax = $fy28Gross-$publishedForwardOpex+$publishedForwardOtherIncome
    $weightedAtOutsideOpex += $odds[$id]*($outsideOpexPretax*(1d-$case.Tax[0])-$loss)
    $weightedAtOutsideOtherIncome += $odds[$id]*($outsideOtherPretax*(1d-$case.Tax[0])-$loss)
    $weightedAtOutsideTax += $odds[$id]*($outsideOtherPretax*(1d-$publishedForwardTax)-$loss)
    'FY28 bridge | {0} | sales {1:F6} | NI {2:F6} | EPS {3:F6}' -f $id,$fy28Revenue,$fy28Income,($fy28Income/$diluted)
}
$forwardMultipleDiagnostic = $weightedFy28Income/$diluted*$publishedForwardMultiple
$forwardSharesDiagnostic = $weightedFy28Income/$publishedForwardShares*$publishedForwardMultiple
$bridgeForwardMultiple = [ordered]@{
    'Forward EPS times central multiple' = $forwardMultipleDiagnostic
    'Published diluted share assumption' = $forwardSharesDiagnostic
    'Published operating expense input' = $weightedAtOutsideOpex/$publishedForwardShares*$publishedForwardMultiple
    'Published other income input in place of modeled net interest' = $weightedAtOutsideOtherIncome/$publishedForwardShares*$publishedForwardMultiple
    'Published tax input' = $weightedAtOutsideTax/$publishedForwardShares*$publishedForwardMultiple
}
$priorDiagnostic = $compareBase
foreach ($diagnostic in $bridgeForwardMultiple.GetEnumerator()) {
    'Beating The Bull | {0} | {1:F8} | cumulative value {2:F8}' -f $diagnostic.Key,($diagnostic.Value-$priorDiagnostic),$diagnostic.Value
    $priorDiagnostic = $diagnostic.Value
}
