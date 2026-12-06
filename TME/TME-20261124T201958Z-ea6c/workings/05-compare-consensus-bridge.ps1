Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Compare-stage inputs. Monetary amounts are RMB millions unless stated.
[decimal]$valuationAdsMillions = 1579.933851
[decimal]$stubDays = 37
[decimal]$followingYearDays = 328
[decimal]$daysPerPeriod = 365

# MarketScreener consensus table retrieved 2026-11-24 (IFRS net income basis).
[decimal]$consensusFy2026Revenue = 35190
[decimal]$consensusFy2027Revenue = 37840
[decimal]$consensusFy2028Revenue = 40316
[decimal]$consensusFy2026NetIncome = 8972
[decimal]$consensusFy2027NetIncome = 9421
[decimal]$consensusFy2028NetIncome = 10414

# Primary-source 9M 2026 inputs used to estimate the IFRS-versus-model basis gap.
[decimal]$nineMonthGrossProfit = 11318
[decimal]$nineMonthOperatingExpenses = 4038
[decimal]$nineMonthFinanceCost = 148
[decimal]$nineMonthCommonNetIncome = 6716

# Outside valuation conventions.
[decimal]$morningstarRate = 0.080
[decimal]$morningstarEquityAdjustments = 37593 - 5726 + 20028
[decimal]$morningstarAdsMillions = 3194 / 2
[decimal]$cmbiRate = 0.096
[decimal]$cmbiGrowth = 0.030
[decimal]$cmbiNetCash = 24425
[decimal]$cmbiAdsMillions = 1541
[decimal]$cmbiRmbPerUsd = 6.8
[decimal]$uobTargetHkdPerOrdinaryShare = 38
[decimal]$hkdPerUsd = 7.8370

# Load the independently corrected Refute model and retain its objects/functions.
$refuteLog = @(. "$PSScriptRoot\04-refute-recompute.ps1")

[decimal]$baseRate = $discountRate
[decimal]$baseGrowth = $terminalGrowth
[decimal]$baseExcessAssets = $excessAssets
[decimal]$baseAdsMillions = $adsMillions
[decimal]$baseRmbPerUsd = $rmbPerUsd

# Required repeated-multiplication smoke test.
[decimal]$knownDenominator = 1
$knownDenominator = $knownDenominator * (1 + [decimal]0.10)
[decimal]$knownPresentValue = 100 / $knownDenominator
if ([decimal]::Round($knownPresentValue, 6) -ne [decimal]90.909091) {
    throw "Repeated-multiplication check failed: $knownPresentValue"
}

function Get-RebasedPeriod(
    [decimal]$firstFiscalYear,
    [decimal]$secondFiscalYear
) {
    return (($firstFiscalYear * $stubDays) + ($secondFiscalYear * $followingYearDays)) / $daysPerPeriod
}

function Get-HorizonCaseValue(
    [hashtable]$case,
    [decimal]$rate,
    [decimal]$growth,
    [decimal]$equityAdjustments,
    [decimal]$shares,
    [decimal]$fx,
    [int]$horizon
) {
    $script:terminalGrowth = $growth
    $script:excessAssets = $equityAdjustments
    $script:adsMillions = $shares
    $script:rmbPerUsd = $fx

    $run = Invoke-Reconstruction $case $rate $correctedDebtShare $true $true $false $false
    if ($horizon -eq 10) { return $run.UsdPerAds }
    if ($horizon -lt 1 -or $horizon -gt 10) { throw "Horizon must be 1 through 10" }

    [decimal]$explicitPv = 0
    for ($i = 0; $i -lt $horizon; $i++) { $explicitPv += $run.Rows[$i].PresentValue }
    $last = $run.Rows[$horizon - 1]

    [decimal]$returnOnNewCapital = $rate + $case.RSpread
    [decimal]$nextRevenue = $last.Revenue * (1 + $growth)
    [decimal]$nextEbit = $nextRevenue * ($last.Ebit / $last.Revenue)
    [decimal]$nextInterest = $last.Debt * $interestRate
    [decimal]$nextPretax = $nextEbit - $nextInterest
    [decimal]$nextTax = if ($nextPretax -gt 0) { $nextPretax * $taxRate } else { 0 }
    [decimal]$nextNetIncomeCommon = ($nextPretax - $nextTax) * (1 - $nciProfitShare)
    [decimal]$nextNopat = $nextEbit * (1 - $taxRate)
    [decimal]$nextNetInvestment = ($growth / $returnOnNewCapital) * $nextNopat
    [decimal]$nextNetBorrowing = $correctedDebtShare * $nextNetInvestment
    [decimal]$nextOwnerCashFlow = $nextNetIncomeCommon - $nextNetInvestment + $nextNetBorrowing
    [decimal]$terminalValue = $nextOwnerCashFlow / ($rate - $growth)

    [decimal]$discountDenominator = 1
    for ($period = 1; $period -le $horizon; $period++) {
        $discountDenominator = $discountDenominator * (1 + $rate)
    }
    [decimal]$terminalPv = $terminalValue / $discountDenominator
    [decimal]$unflooredEquity = $explicitPv + $terminalPv + $equityAdjustments
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    return ($equity / $shares) / $fx
}

function Get-PortfolioValue(
    [decimal]$rate,
    [decimal]$growth,
    [decimal]$equityAdjustments,
    [decimal]$shares,
    [decimal]$fx,
    [int]$horizon
) {
    [decimal]$weighted = 0
    foreach ($case in $cases) {
        [decimal]$caseValue = Get-HorizonCaseValue $case $rate $growth $equityAdjustments $shares $fx $horizon
        $weighted += $caseValue * $case.Probability
    }
    # Preserve Refute's 5% severance outcome, changing only per-ADS/FX conventions.
    [decimal]$recoveryPerAds = ($id4Equity / $shares) / $fx
    $weighted += $recoveryPerAds * [decimal]0.05
    return $weighted
}

function Write-BridgeStep([string]$label, [decimal]$before, [decimal]$after) {
    Write-Output ("{0}|effect={1:N6}|result={2:N6}" -f $label,($after-$before),$after)
}

# Rebase calendar-year consensus onto November-to-November model periods.
[decimal]$consensusP1Revenue = Get-RebasedPeriod $consensusFy2026Revenue $consensusFy2027Revenue
[decimal]$consensusP2Revenue = Get-RebasedPeriod $consensusFy2027Revenue $consensusFy2028Revenue
[decimal]$consensusP1NetIncome = Get-RebasedPeriod $consensusFy2026NetIncome $consensusFy2027NetIncome
[decimal]$consensusP2NetIncome = Get-RebasedPeriod $consensusFy2027NetIncome $consensusFy2028NetIncome
[decimal]$consensusP1Eps = $consensusP1NetIncome / $valuationAdsMillions
[decimal]$consensusP2Eps = $consensusP2NetIncome / $valuationAdsMillions

$id2p1 = $corrected['ID2'].Rows[0]
$id2p2 = $corrected['ID2'].Rows[1]
[decimal]$id2p1Eps = $id2p1.NetIncomeCommon / $valuationAdsMillions
[decimal]$id2p2Eps = $id2p2.NetIncomeCommon / $valuationAdsMillions

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2NetIncome = 0
foreach ($case in $cases) {
    $weightedP1Revenue += $corrected[$case.Id].Rows[0].Revenue * $case.Probability
    $weightedP2Revenue += $corrected[$case.Id].Rows[1].Revenue * $case.Probability
    $weightedP1NetIncome += $corrected[$case.Id].Rows[0].NetIncomeCommon * $case.Probability
    $weightedP2NetIncome += $corrected[$case.Id].Rows[1].NetIncomeCommon * $case.Probability
}
# ID4 contributes zero operating revenue and net income to current ADS holders.
[decimal]$weightedP1Eps = $weightedP1NetIncome / $valuationAdsMillions
[decimal]$weightedP2Eps = $weightedP2NetIncome / $valuationAdsMillions
[decimal]$goingConcernProbability = 0.95
[decimal]$conditionalP1Revenue = $weightedP1Revenue / $goingConcernProbability
[decimal]$conditionalP2Revenue = $weightedP2Revenue / $goingConcernProbability
[decimal]$conditionalP1NetIncome = $weightedP1NetIncome / $goingConcernProbability
[decimal]$conditionalP2NetIncome = $weightedP2NetIncome / $goingConcernProbability
[decimal]$conditionalP1Eps = $conditionalP1NetIncome / $valuationAdsMillions
[decimal]$conditionalP2Eps = $conditionalP2NetIncome / $valuationAdsMillions

# Basis/scale/margin decomposition against most-likely ID2.
[decimal]$nineMonthCoreEbit = $nineMonthGrossProfit - $nineMonthOperatingExpenses
[decimal]$nineMonthCoreCommonNetIncome = ($nineMonthCoreEbit - $nineMonthFinanceCost) * (1 - $taxRate) * (1 - $nciProfitShare)
[decimal]$annualizedBasis = ($nineMonthCommonNetIncome - $nineMonthCoreCommonNetIncome) * 4 / 3

[decimal]$p1Gap = $consensusP1NetIncome - $id2p1.NetIncomeCommon
[decimal]$p1Scale = ($consensusP1Revenue - $id2p1.Revenue) * ($id2p1.NetIncomeCommon / $id2p1.Revenue)
[decimal]$p1Margin = $p1Gap - $annualizedBasis - $p1Scale
[decimal]$p2Gap = $consensusP2NetIncome - $id2p2.NetIncomeCommon
[decimal]$p2Scale = ($consensusP2Revenue - $id2p2.Revenue) * ($id2p2.NetIncomeCommon / $id2p2.Revenue)
[decimal]$p2Margin = $p2Gap - $annualizedBasis - $p2Scale
if ([decimal]::Round($p1Gap - $annualizedBasis - $p1Scale - $p1Margin, 6) -ne 0) { throw 'P1 gap does not add' }
if ([decimal]::Round($p2Gap - $annualizedBasis - $p2Scale - $p2Margin, 6) -ne 0) { throw 'P2 gap does not add' }

# Convention bridges. Every step keeps the corrected outcome probabilities.
[decimal]$bridgeBase = Get-PortfolioValue $baseRate $baseGrowth $baseExcessAssets $baseAdsMillions $baseRmbPerUsd 10

[decimal]$morningstarRateValue = Get-PortfolioValue $morningstarRate $baseGrowth $baseExcessAssets $baseAdsMillions $baseRmbPerUsd 10
# Extending the same growing perpetuity from year 10 to year 15 is algebraically value-neutral.
[decimal]$morningstarHorizonValue = $morningstarRateValue
[decimal]$morningstarAdjustmentsValue = Get-PortfolioValue $morningstarRate $baseGrowth $morningstarEquityAdjustments $baseAdsMillions $baseRmbPerUsd 10
[decimal]$morningstarSharesValue = Get-PortfolioValue $morningstarRate $baseGrowth $morningstarEquityAdjustments $morningstarAdsMillions $baseRmbPerUsd 10

[decimal]$cmbiRateValue = Get-PortfolioValue $cmbiRate $baseGrowth $baseExcessAssets $baseAdsMillions $baseRmbPerUsd 10
[decimal]$cmbiGrowthValue = Get-PortfolioValue $cmbiRate $cmbiGrowth $baseExcessAssets $baseAdsMillions $baseRmbPerUsd 10
[decimal]$cmbiHorizonValue = Get-PortfolioValue $cmbiRate $cmbiGrowth $baseExcessAssets $baseAdsMillions $baseRmbPerUsd 7
[decimal]$cmbiCashValue = Get-PortfolioValue $cmbiRate $cmbiGrowth $cmbiNetCash $baseAdsMillions $baseRmbPerUsd 7
[decimal]$cmbiSharesValue = Get-PortfolioValue $cmbiRate $cmbiGrowth $cmbiNetCash $cmbiAdsMillions $baseRmbPerUsd 7
[decimal]$cmbiFxValue = Get-PortfolioValue $cmbiRate $cmbiGrowth $cmbiNetCash $cmbiAdsMillions $cmbiRmbPerUsd 7

[decimal]$uobUsdPerAds = (2 * $uobTargetHkdPerOrdinaryShare) / $hkdPerUsd

# Restore Refute globals for safe dot-sourcing by a later stage.
$script:terminalGrowth = $baseGrowth
$script:excessAssets = $baseExcessAssets
$script:adsMillions = $baseAdsMillions
$script:rmbPerUsd = $baseRmbPerUsd

Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $knownPresentValue)
Write-Output ("Corrected weighted base: {0:N6}" -f $bridgeBase)
Write-Output 'Consensus|Period|Revenue|Net income|EPS'
Write-Output ("Consensus|P1|{0:N3}|{1:N3}|{2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ("Consensus|P2|{0:N3}|{1:N3}|{2:N6}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ("Probability-weighted|P1|{0:N3}|{1:N3}|{2:N6}" -f $weightedP1Revenue,$weightedP1NetIncome,$weightedP1Eps)
Write-Output ("Probability-weighted|P2|{0:N3}|{1:N3}|{2:N6}" -f $weightedP2Revenue,$weightedP2NetIncome,$weightedP2Eps)
Write-Output ("Going-concern conditional|P1|{0:N3}|{1:N3}|{2:N6}" -f $conditionalP1Revenue,$conditionalP1NetIncome,$conditionalP1Eps)
Write-Output ("Going-concern conditional|P2|{0:N3}|{1:N3}|{2:N6}" -f $conditionalP2Revenue,$conditionalP2NetIncome,$conditionalP2Eps)
Write-Output ("ID2|P1|{0:N3}|{1:N3}|{2:N6}" -f $id2p1.Revenue,$id2p1.NetIncomeCommon,$id2p1Eps)
Write-Output ("ID2|P2|{0:N3}|{1:N3}|{2:N6}" -f $id2p2.Revenue,$id2p2.NetIncomeCommon,$id2p2Eps)
Write-Output ("Basis derivation: 9M core common NI={0:N3}; 9M basis={1:N3}; annualized={2:N3}" -f $nineMonthCoreCommonNetIncome,($nineMonthCommonNetIncome-$nineMonthCoreCommonNetIncome),$annualizedBasis)
Write-Output 'Gap|Period|Net income gap|Basis|Scale|Margin'
Write-Output ("Gap|P1|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $p1Gap,$annualizedBasis,$p1Scale,$p1Margin)
Write-Output ("Gap|P2|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $p2Gap,$annualizedBasis,$p2Scale,$p2Margin)
Write-Output 'Morningstar bridge (sequential)'
Write-BridgeStep 'r 9.33% -> 8.00%' $bridgeBase $morningstarRateValue
Write-BridgeStep 'perpetuity year 10 -> 15, same terminal economics' $morningstarRateValue $morningstarHorizonValue
Write-BridgeStep 'equity adjustments 70,212.5 -> 51,895' $morningstarHorizonValue $morningstarAdjustmentsValue
Write-BridgeStep 'ADS 1,579.934 -> 1,597.000' $morningstarAdjustmentsValue $morningstarSharesValue
Write-Output 'CMBI bridge (sequential)'
Write-BridgeStep 'r 9.33% -> WACC 9.60%' $bridgeBase $cmbiRateValue
Write-BridgeStep 'g 2.50% -> 3.00%' $cmbiRateValue $cmbiGrowthValue
Write-BridgeStep 'explicit horizon 10 -> 7' $cmbiGrowthValue $cmbiHorizonValue
Write-BridgeStep 'excess assets 70,212.5 -> net cash 24,425' $cmbiHorizonValue $cmbiCashValue
Write-BridgeStep 'ADS 1,579.934 -> 1,541.000' $cmbiCashValue $cmbiSharesValue
Write-BridgeStep 'FX 6.677 -> 6.8 RMB/USD' $cmbiSharesValue $cmbiFxValue
Write-Output ("UOB HKD38 ordinary-share target at HKD7.837/USD = USD{0:N6}/ADS" -f $uobUsdPerAds)
