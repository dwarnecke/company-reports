param(
    [decimal]$PrivacyFineEuro = .824990d,
    [int]$PrivacyPaymentPeriod = 3,
    [decimal]$ContingentForwardLiability = .134d
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions and billions of shares, except per-share amounts.
$fx = 1.0894d
$privacyFine = $PrivacyFineEuro*$fx
$vertexShares = 2.0433d
$vertexDiscount = .05d
$vertexStrongMultiple = 25d
$vertexWeakMultiple = 20d
$morningstarShares = 2.104d
$morningstarWacc = .087d
$morningstarPhaseGrowth = .05d
$morningstarInvestmentRate = .35d
$morningstarLongRunTax = .21d
$deepcellWacc = .101d
$deepcellGrowth = .030d
$spiderDiscount = .11d
$spiderGrowth = .03d
$spiderBasicShares = 2.038d

# Tenet November 27 averages: FY2027 and FY2028. Tradytics quarter rows supply
# the December 2026, 2027 quarterly distribution and a second P1 check.
$annualRevenue = 67d,76.4d
$annualIncome = 8.9d,11d
$annualStreetEPS = 4.38d,5.56d
$qRevenue = 15.65d,15.54d,16.59d,17.18d,18.21d,16.41d
$qIncome = 1.99d,1.95d,2.14d,2.25d,2.54d,2.38d
$qStreetEPS = .97d,.95d,1.04d,1.10d,1.24d,1.16d

# Load the Refute schedules and calculation functions, suppressing its report.
$null = . (Join-Path $PSScriptRoot '04-refute-dcf.ps1')
$noBorrowPaths = [ordered]@{}
foreach ($id in $drivers.Keys) {
    $noBorrowPaths[$id] = Get-AuditValue $id $rate $Refund $auditTender $auditIssued $TargetOwnership -NoDebt
}

function Get-DiscountFactor([decimal]$DiscountRate, [int]$PeriodCount) {
    $factor = 1d
    for ($period = 1; $period -le $PeriodCount; $period++) { $factor *= 1d+$DiscountRate }
    return $factor
}

function Get-Claim([decimal]$DiscountRate) {
    return $privacyFine/(Get-DiscountFactor $DiscountRate $PrivacyPaymentPeriod)
}

if ((Get-DiscountFactor .10d 2) -ne 1.21d -or (Get-DiscountFactor .25d 1) -ne 1.25d) {
    throw 'Compounding reference check failed.'
}

function Get-ValuationDiagnostic {
    param(
        [decimal]$DiscountRate=$rate,
        [decimal]$Denominator=$commonShares,
        [switch]$Firm,
        [switch]$NoBorrow,
        [switch]$VertexMultiple,
        [int]$DetailedYears=10,
        [int]$PerpetuityAfter=10,
        [decimal]$TerminalGrowth=-1d,
        [decimal]$StageGrowth=-1d,
        [decimal]$StartingInvestment=-1d,
        [decimal]$TerminalReturn=-1d,
        [decimal]$LongRunTax=$taxRate
    )
    if ($DetailedYears -gt $PerpetuityAfter -or $DetailedYears -lt 1 -or $DetailedYears -gt 10) {
        throw 'The diagnostic horizon is invalid.'
    }
    $allValue = 0d
    $assetPV = $excess + (Get-ReleaseValue $DiscountRate).Total - (Get-Claim $DiscountRate) -
        $ContingentForwardLiability
    $pool = if ($NoBorrow) { $noBorrowPaths } else { $details }
    foreach ($path in $pool.Values) {
        $discount = 1d
        $present = 0d
        for ($period = 1; $period -le $DetailedYears; $period++) {
            $year = $path.Rows[$period-1]
            $forecastCash = $year.FCFE
            if ($Firm) {
                # Firm cash after minority claims includes the interest tax shield reversal.
                $forecastCash += $year.Interest*(1d-$taxRate)-$year.Borrow
            }
            $discount *= 1d+$DiscountRate
            $present += $forecastCash/$discount
        }
        $end = $path.Rows[$DetailedYears-1]
        $g = if ($TerminalGrowth -lt 0d) { $path.G } else { $TerminalGrowth }
        $phaseGrowth = if ($StageGrowth -lt 0d) { $path.G } else { $StageGrowth }
        $endReturn = if ($TerminalReturn -lt 0d) { $path.R } else { $TerminalReturn }
        $ebit = $end.EBIT
        $collateralIncomeAfterTax = $end.Collateral*$insuranceYield*(1d-$LongRunTax)
        $minorityEarnings = $end.NCI
        if (!$Firm -and $DetailedYears -ne 10) {
            throw 'A shortened equity-cash-flow bridge needs a fresh debt path.'
        }
        $phaseCount = $PerpetuityAfter-$DetailedYears
        for ($period = 1; $period -le $phaseCount; $period++) {
            if (!$Firm) { throw 'An extended equity-cash-flow bridge needs a fresh debt path.' }
            $stageProgress = [decimal]$period/$phaseCount
            $stageReturn = $path.R+($endReturn-$path.R)*$stageProgress
            $ebit *= 1d+$phaseGrowth
            $minorityEarnings *= 1d+$phaseGrowth
            $nopat = $ebit*(1d-$LongRunTax)
            $rateOfInvestment = $phaseGrowth/$stageReturn
            if ($StartingInvestment -ge 0d) {
                $remainingFade = if ($phaseCount -gt 1) { [decimal]($period-1)/($phaseCount-1) } else { 0d }
                $rateOfInvestment = $StartingInvestment+($g/$endReturn-$StartingInvestment)*$remainingFade
            }
            $phaseCash = $nopat+$collateralIncomeAfterTax-$minorityEarnings-$rateOfInvestment*$nopat
            $collateralIncomeAfterTax *= 1d+$phaseGrowth
            $discount *= 1d+$DiscountRate
            $present += $phaseCash/$discount
        }
        $nextNOPAT = $ebit*(1d+$g)*(1d-$LongRunTax)
        $nextInvestment = $g/$endReturn*$nextNOPAT
        $nextCommon = $nextNOPAT+$collateralIncomeAfterTax-$minorityEarnings*(1d+$g)
        $terminalCash = $nextCommon-$nextInvestment
        if (!$Firm) {
            $afterTaxInterest = $path.P11NOPAT+$collateralIncomeAfterTax-$end.NCI*(1d+$path.G)-$path.P11NI
            $terminalCash -= $afterTaxInterest
            if (!$NoBorrow) { $terminalCash += $nextInvestment*$leverage }
        }
        $terminalValue = $terminalCash/($DiscountRate-$g)
        if ($VertexMultiple) {
            # Multiple is applied to P10 after-tax operating cash profit before growth investment.
            $multiple = if ($path.ID -in 'A','B') { $vertexStrongMultiple } else { $vertexWeakMultiple }
            $p10CashEarnings = $end.EBIT*(1d-$taxRate)+$collateralIncomeAfterTax-$end.NCI+$end.DA-$end.Capex
            $terminalValue = $multiple*$p10CashEarnings
        }
        $equityPV = $present+$terminalValue/$discount+$assetPV
        if ($Firm) { $equityPV -= $funded0 }
        $allValue += $path.Probability*[math]::Max(0d,$equityPV/$Denominator)
    }
    return $allValue
}

function Get-QuarterRebased([decimal[]]$Annual,[decimal[]]$Quarter) {
    $q4Share = $Quarter[4]/(Sum-Decimal $Quarter[1..4])
    $stub26 = $Quarter[0]/3d
    $stub27 = $Annual[0]*$q4Share/3d
    $stub28 = $Annual[1]*$q4Share/3d
    return @($Annual[0]-$stub27+$stub26; $Annual[1]-$stub28+$stub27)
}

$consensusRevenue = Get-QuarterRebased $annualRevenue $qRevenue
$consensusIncome = Get-QuarterRebased $annualIncome $qIncome
$consensusPanelEPS = Get-QuarterRebased $annualStreetEPS $qStreetEPS
$p1CheckRevenue = $qRevenue[0]/3d+(Sum-Decimal $qRevenue[1..3])+$qRevenue[4]*2d/3d
$p1CheckIncome = $qIncome[0]/3d+(Sum-Decimal $qIncome[1..3])+$qIncome[4]*2d/3d
$p1CheckEPS = $qStreetEPS[0]/3d+(Sum-Decimal $qStreetEPS[1..3])+$qStreetEPS[4]*2d/3d
for ($index = 0; $index -lt 2; $index++) {
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($path in $details.Values) {
        $weightedRevenue += $path.Probability*$path.Rows[$index].Revenue
        $weightedIncome += $path.Probability*$path.Rows[$index].NI
    }
    $mostLikely = $details.A.Rows[$index]
    $gap = $consensusIncome[$index]-$mostLikely.NI
    $scale = ($consensusRevenue[$index]-$mostLikely.Revenue)*$mostLikely.NI/$mostLikely.Revenue
    'P{0} rebased consensus {1:F6} / {2:F6} / {3:F6}, unadjusted panel EPS {4:F6}' -f
        ($index+1),$consensusRevenue[$index],$consensusIncome[$index],($consensusIncome[$index]/$commonShares),$consensusPanelEPS[$index]
    'P{0} weighted {1:F6} / {2:F6} / {3:F6}, A {4:F6} / {5:F6} / {6:F6}' -f
        ($index+1),$weightedRevenue,$weightedIncome,($weightedIncome/$commonShares),
        $mostLikely.Revenue,$mostLikely.NI,($mostLikely.NI/$commonShares)
    'P{0} gap {1:F6}, scale {2:F6}, unexplained margin and basis {3:F6}, model restricted interest income {4:F6}' -f
        ($index+1),$gap,$scale,($gap-$scale),$mostLikely.CollateralIncome
}
'P1 quarter panel check {0:F6} / {1:F6} / {2:F6}; panel EPS {3:F6}' -f
    $p1CheckRevenue,$p1CheckIncome,($p1CheckIncome/$commonShares),$p1CheckEPS

$base = Get-ValuationDiagnostic
$claimPV = Get-Claim $rate
$baseDelta = -(.98d*$claimPV/$commonShares)
$forwardDelta = -(.98d*$ContingentForwardLiability/$commonShares)
if ([math]::Abs($weighted+$baseDelta+$forwardDelta-$base) -gt .00000001d) {
    throw 'Compare value does not reconcile to Refute.'
}
'Fine {0:F9}; PV {1:F9}; per going concern {2:F9}; weighted delta {3:F9}' -f
    $privacyFine,$claimPV,(-$claimPV/$commonShares),$baseDelta
'Forward fair value {0:F9}; per going concern {1:F9}; weighted delta {2:F9}' -f
    $ContingentForwardLiability,(-$ContingentForwardLiability/$commonShares),$forwardDelta
'Refute {0:F9}; corrected {1:F9}' -f $weighted,$base
$lowerRateClaims = (Get-Claim ($rate-.01d))+$ContingentForwardLiability
$upperRateClaims = (Get-Claim ($rate+.01d))+$ContingentForwardLiability
$baseClaims = $claimPV+$ContingentForwardLiability
foreach ($row in $endValues) {
    'Corrected {0} {1:F6} | after fine only {2:F6} | down {3:F6} | up {4:F6} | no debt {5:F6} | hold {6:F6}' -f
        $row.ID,($row.Value-$baseClaims/$commonShares),($row.Value-$claimPV/$commonShares),
        ($row.Minus100-$lowerRateClaims/$commonShares),($row.Plus100-$upperRateClaims/$commonShares),
        ($row.NoDebt-$baseClaims/$commonShares),($row.Freeze-$baseClaims/$commonShares)
}

function Show-Diagnostic([string]$Step, [decimal]$From, [decimal]$To) {
    '{0}: {1:F6} -> {2:F6} ({3:+0.000000;-0.000000;0.000000})' -f $Step,$From,$To,($To-$From)
}

$firmCash = Get-ValuationDiagnostic -Firm
$vShares = Get-ValuationDiagnostic -Firm -Denominator $vertexShares
$vDiscount = Get-ValuationDiagnostic -Firm -Denominator $vertexShares -DiscountRate $vertexDiscount
$vMultiple = Get-ValuationDiagnostic -Firm -Denominator $vertexShares -DiscountRate $vertexDiscount -VertexMultiple
Show-Diagnostic 'Firm-cash-and-debt bridge' $base $firmCash
Show-Diagnostic 'Vertex shares' $firmCash $vShares
Show-Diagnostic 'Vertex 5% discount' $vShares $vDiscount
Show-Diagnostic 'Vertex terminal cash profit multiple' $vDiscount $vMultiple

$mWacc = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc
$mPhase = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15
$mGrowth = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15 -StageGrowth $morningstarPhaseGrowth
$mFade = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15 -StageGrowth $morningstarPhaseGrowth -TerminalReturn $morningstarWacc
$mInvest = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15 -StageGrowth $morningstarPhaseGrowth -TerminalReturn $morningstarWacc -StartingInvestment $morningstarInvestmentRate
$mShares = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15 -StageGrowth $morningstarPhaseGrowth -TerminalReturn $morningstarWacc -StartingInvestment $morningstarInvestmentRate -Denominator $morningstarShares
$mTax = Get-ValuationDiagnostic -Firm -DiscountRate $morningstarWacc -DetailedYears 5 -PerpetuityAfter 15 -StageGrowth $morningstarPhaseGrowth -TerminalReturn $morningstarWacc -StartingInvestment $morningstarInvestmentRate -Denominator $morningstarShares -LongRunTax $morningstarLongRunTax
Show-Diagnostic 'Morningstar February WACC' $firmCash $mWacc
Show-Diagnostic 'Morningstar February 5 detailed and 10 fade years' $mWacc $mPhase
Show-Diagnostic 'Morningstar February phase growth 5%' $mPhase $mGrowth
Show-Diagnostic 'Morningstar February finite returns' $mGrowth $mFade
Show-Diagnostic 'Morningstar February 35% stage reinvestment' $mFade $mInvest
Show-Diagnostic 'Morningstar February shares' $mInvest $mShares
Show-Diagnostic 'Morningstar February long-run tax 21%' $mShares $mTax

$dWacc = Get-ValuationDiagnostic -Firm -DiscountRate $deepcellWacc
$dGrowth = Get-ValuationDiagnostic -Firm -DiscountRate $deepcellWacc -TerminalGrowth $deepcellGrowth
$dYears = Get-ValuationDiagnostic -Firm -DiscountRate $deepcellWacc -TerminalGrowth $deepcellGrowth -DetailedYears 5 -PerpetuityAfter 5
Show-Diagnostic 'DeepCell WACC' $firmCash $dWacc
Show-Diagnostic 'DeepCell terminal growth' $dWacc $dGrowth
Show-Diagnostic 'DeepCell five-year horizon' $dGrowth $dYears

$spiderOne = Get-ValuationDiagnostic -NoBorrow
$spiderTwo = Get-ValuationDiagnostic -NoBorrow -Denominator $spiderBasicShares
$spiderThree = Get-ValuationDiagnostic -NoBorrow -Denominator $spiderBasicShares -DiscountRate $spiderDiscount
$spiderFour = Get-ValuationDiagnostic -NoBorrow -Denominator $spiderBasicShares -DiscountRate $spiderDiscount -TerminalGrowth $spiderGrowth
Show-Diagnostic 'Spider Eyes owner cash with no incremental financing' $base $spiderOne
Show-Diagnostic 'Spider Eyes basic shares' $spiderOne $spiderTwo
Show-Diagnostic 'Spider Eyes discount' $spiderTwo $spiderThree
Show-Diagnostic 'Spider Eyes terminal growth' $spiderThree $spiderFour
