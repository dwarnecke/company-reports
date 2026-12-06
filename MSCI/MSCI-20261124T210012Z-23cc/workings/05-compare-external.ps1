# Compare-stage external-view diagnostics for MSCI.
# Units: USD millions, except per-share values, shares and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs --------------------------------------
# The compare-stage retrieval occurred after Treasury posted the valuation-date
# curve. This supersedes the model/refute stage's 2026-11-23 4.92% observation.
[decimal]$CompareTreasury10Y = 0.0491d
[decimal]$CompareEquityRiskPremium = 0.0441d
[decimal]$CompareRate = $CompareTreasury10Y + $CompareEquityRiskPremium

# Consensus snapshot from QDD Research/S&P Global-style aggregation, 2026-11-23.
[decimal]$ConsensusRevenue2026 = 3526d
[decimal]$ConsensusRevenue2027 = 3842d
[decimal]$ConsensusRevenue2028 = 4172d
[decimal]$ConsensusAdjustedEPS2026 = 19.68d
[decimal]$ConsensusAdjustedEPS2027 = 22.39d
[decimal]$ConsensusAdjustedEPS2028 = 25.75d

# Valuation-period calendar rebase. Period 1 is 2026-11-25 through 2027-11-24;
# period 2 is 2027-11-25 through 2028-11-24 (2028 is a leap year).
[decimal]$Days2026InPeriod1 = 37d
[decimal]$Days2027InPeriod1 = 328d
[decimal]$DaysIn2026 = 365d
[decimal]$DaysIn2027 = 365d
[decimal]$Days2027InPeriod2 = 37d
[decimal]$Days2028InPeriod2 = 329d
[decimal]$DaysIn2028 = 366d

# Latest clean quarterly adjusted-to-GAAP basis proxy: Q3 2026 adjusted net
# income $369m less GAAP net income $351m. It is annualized for both periods.
[decimal]$QuarterlyAdjustedBasis = 18d
[decimal]$AnnualizedAdjustedBasis = $QuarterlyAdjustedBasis * 4d

# Fundamentalytics' disclosed DCF conventions, dated 2026-11-11.
[decimal]$OutsideFirmDiscountRate = 0.085d
[decimal]$OutsideTerminalGrowth = 0.025d
[decimal]$OutsideFairValue = 610d
[int]$OutsideExplicitYears = 5

# TTM cash-flow basis diagnostics from FY2025 plus YTD 2026 less YTD 2025.
[decimal]$TTMCashFromOperations = 1614.846d
[decimal]$TTMPPECapex = 39.619d
[decimal]$TTMCapitalizedSoftware = 120.542d
[decimal]$TTMAcquisitions = 174.700d
[decimal]$TTMInterestExpense = 278.489d
[decimal]$NormalizedCashTaxRate = 0.1875d

# Load the independently reconstructed and corrected outcome model.
. (Join-Path $PSScriptRoot '04-refute-audit.ps1')

function Get-RebasedAnnualFigure {
    param(
        [decimal]$FirstYear,
        [decimal]$SecondYear,
        [decimal]$FirstYearDays,
        [decimal]$FirstYearLength,
        [decimal]$SecondYearDays,
        [decimal]$SecondYearLength
    )
    return ($FirstYear * $FirstYearDays / $FirstYearLength) +
        ($SecondYear * $SecondYearDays / $SecondYearLength)
}

function Get-FiveYearValue {
    param([pscustomobject]$Case,[pscustomobject]$TenYearResult,[decimal]$Rate)

    [decimal]$pvFive = 0d
    foreach ($row in $TenYearResult.Rows[0..4]) { $pvFive += [decimal]$row.PV }
    $p5 = $TenYearResult.Rows[4]
    [decimal]$revenue6 = [decimal]$p5.Revenue * (1d + $TerminalGrowth)
    [decimal]$operatingIncome6 = $revenue6 * [decimal]$p5.OperatingMargin
    [decimal]$nopat6 = $operatingIncome6 * (1d - [decimal]$Case.Tax)
    [decimal]$returnOnNewCapital = [decimal]$Case.R
    if (-not [bool]$Case.TerminalMoat) { $returnOnNewCapital = $Rate }
    [decimal]$netInvestment6 = ($TerminalGrowth / $returnOnNewCapital) * $nopat6
    [decimal]$interest6 = [decimal]$p5.Debt * [decimal]$Case.Interest[4]
    [decimal]$pretax6 = $operatingIncome6 - $interest6
    [decimal]$tax6 = 0d
    if ($pretax6 -gt 0d) { $tax6 = $pretax6 * [decimal]$Case.Tax }
    [decimal]$netIncome6 = $pretax6 - $tax6
    [decimal]$ownerCashFlow6 = $netIncome6 - $netInvestment6 + ($DebtShare * $netInvestment6)
    [decimal]$terminalValue5 = $ownerCashFlow6 / ($Rate - $TerminalGrowth)
    [decimal]$equityValue5 = $pvFive + ($terminalValue5 * [decimal]$p5.Discount)
    return $equityValue5 / $CorrectedShares
}

# Decimal/repeated-multiplication check required by the common policy.
[decimal]$known = 100d
foreach ($period in 1..2) { $known = $known / 1.10d }
if ([decimal]::Round($known,6) -ne 82.644628d) { throw 'Known decimal discount check failed.' }

[decimal]$consensusRevenueP1 = Get-RebasedAnnualFigure `
    -FirstYear $ConsensusRevenue2026 -SecondYear $ConsensusRevenue2027 `
    -FirstYearDays $Days2026InPeriod1 -FirstYearLength $DaysIn2026 `
    -SecondYearDays $Days2027InPeriod1 -SecondYearLength $DaysIn2027
[decimal]$consensusRevenueP2 = Get-RebasedAnnualFigure `
    -FirstYear $ConsensusRevenue2027 -SecondYear $ConsensusRevenue2028 `
    -FirstYearDays $Days2027InPeriod2 -FirstYearLength $DaysIn2027 `
    -SecondYearDays $Days2028InPeriod2 -SecondYearLength $DaysIn2028
[decimal]$consensusEPSP1 = Get-RebasedAnnualFigure `
    -FirstYear $ConsensusAdjustedEPS2026 -SecondYear $ConsensusAdjustedEPS2027 `
    -FirstYearDays $Days2026InPeriod1 -FirstYearLength $DaysIn2026 `
    -SecondYearDays $Days2027InPeriod1 -SecondYearLength $DaysIn2027
[decimal]$consensusEPSP2 = Get-RebasedAnnualFigure `
    -FirstYear $ConsensusAdjustedEPS2027 -SecondYear $ConsensusAdjustedEPS2028 `
    -FirstYearDays $Days2027InPeriod2 -FirstYearLength $DaysIn2027 `
    -SecondYearDays $Days2028InPeriod2 -SecondYearLength $DaysIn2028
[decimal]$consensusNetIncomeP1 = $consensusEPSP1 * $CorrectedShares
[decimal]$consensusNetIncomeP2 = $consensusEPSP2 * $CorrectedShares

[decimal]$weightedValue = 0d
[decimal]$weightedRevenueP1 = 0d
[decimal]$weightedRevenueP2 = 0d
[decimal]$weightedNetIncomeP1 = 0d
[decimal]$weightedNetIncomeP2 = 0d
[decimal]$weightedAtOutsideRate = 0d
[decimal]$weightedFiveYear = 0d
[decimal]$weightedValueBeforeRateCorrection = 0d
$baseResults = [ordered]@{}
$correctedOutputs = @()

foreach ($case in $Cases) {
    $beforeRateCorrection = Invoke-AuditDCF -Case $case -Rate $BaseRate -Shares $CorrectedShares
    $base = Invoke-AuditDCF -Case $case -Rate $CompareRate -Shares $CorrectedShares
    $outsideRate = Invoke-AuditDCF -Case $case -Rate $OutsideFirmDiscountRate -Shares $CorrectedShares
    $minus = Invoke-AuditDCF -Case $case -Rate ($CompareRate - 0.01d) -Shares $CorrectedShares
    $plus = Invoke-AuditDCF -Case $case -Rate ($CompareRate + 0.01d) -Shares $CorrectedShares
    $noBorrow = Invoke-AuditDCF -Case $case -Rate $CompareRate -Shares $CorrectedShares -NoNewBorrowing
    $hold = Invoke-AuditDCF -Case $case -Rate $CompareRate -Shares $CorrectedShares -HoldRequiredRatios
    $baseResults[$case.Id] = $base
    $weightedValueBeforeRateCorrection += [decimal]$case.Probability * [decimal]$beforeRateCorrection.PerShare
    $weightedValue += [decimal]$case.Probability * [decimal]$base.PerShare
    $weightedRevenueP1 += [decimal]$case.Probability * [decimal]$base.Rows[0].Revenue
    $weightedRevenueP2 += [decimal]$case.Probability * [decimal]$base.Rows[1].Revenue
    $weightedNetIncomeP1 += [decimal]$case.Probability * [decimal]$base.Rows[0].NetIncome
    $weightedNetIncomeP2 += [decimal]$case.Probability * [decimal]$base.Rows[1].NetIncome
    $weightedAtOutsideRate += [decimal]$case.Probability * [decimal]$outsideRate.PerShare
    $weightedFiveYear += [decimal]$case.Probability * (Get-FiveYearValue -Case $case -TenYearResult $base -Rate $CompareRate)
    $correctedOutputs += [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Probability
        Before=$beforeRateCorrection.PerShare; Base=$base.PerShare
        Minus100=$minus.PerShare; Plus100=$plus.PerShare
        NoNewBorrowing=$noBorrow.PerShare; HoldRatios=$hold.PerShare
    }
}
# O5 has a 1% probability and contributes zero to value and to its unscheduled
# restructuring-period operating figures; the weighted figures are not rescaled.

$o1 = $baseResults['O1']
[decimal]$o1RevenueP1 = [decimal]$o1.Rows[0].Revenue
[decimal]$o1RevenueP2 = [decimal]$o1.Rows[1].Revenue
[decimal]$o1NetIncomeP1 = [decimal]$o1.Rows[0].NetIncome
[decimal]$o1NetIncomeP2 = [decimal]$o1.Rows[1].NetIncome
[decimal]$o1EPSP1 = $o1NetIncomeP1 / $CorrectedShares
[decimal]$o1EPSP2 = $o1NetIncomeP2 / $CorrectedShares
[decimal]$weightedEPSP1 = $weightedNetIncomeP1 / $CorrectedShares
[decimal]$weightedEPSP2 = $weightedNetIncomeP2 / $CorrectedShares

[decimal]$gapP1 = $consensusNetIncomeP1 - $o1NetIncomeP1
[decimal]$gapP2 = $consensusNetIncomeP2 - $o1NetIncomeP2
[decimal]$scaleP1 = ($consensusRevenueP1 - $o1RevenueP1) * ($o1NetIncomeP1 / $o1RevenueP1)
[decimal]$scaleP2 = ($consensusRevenueP2 - $o1RevenueP2) * ($o1NetIncomeP2 / $o1RevenueP2)
[decimal]$marginP1 = $gapP1 - $AnnualizedAdjustedBasis - $scaleP1
[decimal]$marginP2 = $gapP2 - $AnnualizedAdjustedBasis - $scaleP2

[decimal]$savedTerminalGrowth = $TerminalGrowth
$TerminalGrowth = $OutsideTerminalGrowth
[decimal]$weightedAtOutsideGrowth = 0d
foreach ($case in $Cases) {
    $outsideGrowth = Invoke-AuditDCF -Case $case -Rate $CompareRate -Shares $CorrectedShares
    $weightedAtOutsideGrowth += [decimal]$case.Probability * [decimal]$outsideGrowth.PerShare
}
$TerminalGrowth = $savedTerminalGrowth

[decimal]$companyDefinedFCF = $TTMCashFromOperations - $TTMPPECapex - $TTMCapitalizedSoftware
[decimal]$outsideStyleFCFF = $companyDefinedFCF + ($TTMInterestExpense * (1d - $NormalizedCashTaxRate))
[decimal]$outsideStyleFCFFAfterAcquisitions = $outsideStyleFCFF - $TTMAcquisitions

if ([decimal]::Round($gapP1,6) -ne [decimal]::Round(($AnnualizedAdjustedBasis + $scaleP1 + $marginP1),6)) {
    throw 'Period-1 gap bridge does not add.'
}
if ([decimal]::Round($gapP2,6) -ne [decimal]::Round(($AnnualizedAdjustedBasis + $scaleP2 + $marginP2),6)) {
    throw 'Period-2 gap bridge does not add.'
}

Write-Output ('COMPARE CHECK two-year discount={0:N6}; r={1:P4}; corrected weighted value={2:N6}' -f $known,$CompareRate,$weightedValue)
Write-Output ('CONSENSUS P1 revenue={0:N3}; adjustedNI={1:N3}; rebasedEPS={2:N4}' -f $consensusRevenueP1,$consensusNetIncomeP1,$consensusEPSP1)
Write-Output ('CONSENSUS P2 revenue={0:N3}; adjustedNI={1:N3}; rebasedEPS={2:N4}' -f $consensusRevenueP2,$consensusNetIncomeP2,$consensusEPSP2)
Write-Output ('WEIGHTED MODEL P1 revenue={0:N3}; GAAPNI={1:N3}; EPS={2:N4}' -f $weightedRevenueP1,$weightedNetIncomeP1,$weightedEPSP1)
Write-Output ('WEIGHTED MODEL P2 revenue={0:N3}; GAAPNI={1:N3}; EPS={2:N4}' -f $weightedRevenueP2,$weightedNetIncomeP2,$weightedEPSP2)
Write-Output ('O1 P1 revenue={0:N3}; GAAPNI={1:N3}; EPS={2:N4}; netMargin={3:P4}' -f $o1RevenueP1,$o1NetIncomeP1,$o1EPSP1,($o1NetIncomeP1/$o1RevenueP1))
Write-Output ('O1 P2 revenue={0:N3}; GAAPNI={1:N3}; EPS={2:N4}; netMargin={3:P4}' -f $o1RevenueP2,$o1NetIncomeP2,$o1EPSP2,($o1NetIncomeP2/$o1RevenueP2))
Write-Output ('GAP P1 total={0:N3}; basis={1:N3}; scale={2:N3}; margin={3:N3}' -f $gapP1,$AnnualizedAdjustedBasis,$scaleP1,$marginP1)
Write-Output ('GAP P2 total={0:N3}; basis={1:N3}; scale={2:N3}; margin={3:N3}' -f $gapP2,$AnnualizedAdjustedBasis,$scaleP2,$marginP2)
Write-Output ('CASH BASIS companyFCF={0:N3}; afterTaxInterestFCFF={1:N3}; afterAcquisitions={2:N3}; modelPreFinancingOwnerCF={3:N3}' -f $companyDefinedFCF,$outsideStyleFCFF,$outsideStyleFCFFAfterAcquisitions,$ttmPreFinancingOwnerCashFlow)
Write-Output ('BRIDGE outsideFairValue={0:N2}; rate8.5 value={1:N6} effect={2:N6}' -f $OutsideFairValue,$weightedAtOutsideRate,($weightedAtOutsideRate-$weightedValue))
Write-Output ('BRIDGE g2.5 value={0:N6} effect={1:N6}' -f $weightedAtOutsideGrowth,($weightedAtOutsideGrowth-$weightedValue))
Write-Output ('BRIDGE five-year horizon value={0:N6} effect={1:N6}' -f $weightedFiveYear,($weightedFiveYear-$weightedValue))
Write-Output ('RATE CORRECTION weighted before={0:N6}; after={1:N6}; effect={2:N6}' -f $weightedValueBeforeRateCorrection,$weightedValue,($weightedValue-$weightedValueBeforeRateCorrection))
$correctedOutputs | Format-Table Id,Name,Probability,Before,Base,Minus100,Plus100,NoNewBorrowing,HoldRatios -AutoSize | Out-String -Width 400 | Write-Output
