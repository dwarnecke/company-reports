$ErrorActionPreference = 'Stop'

# USD millions, apart from rates, periods, share prices and EPS.
# MarketScreener, Quarterly Income Statement and annual Income Statement, 2026-11-30.
$vendorQuarter = [ordered]@{
    FY27Q4 = @(2229, 578)
    FY28Q1 = @(2160, 459.6); FY28Q2 = @(2267, 501.4)
    FY28Q3 = @(2363, 526.4); FY28Q4 = @(2446, 563.9)
    FY29Q1 = @(2376, 552.1); FY29Q2 = @(2492, 598.6); FY29Q3 = @(2588, 619.6)
}
$vendorAnnualFY28 = @(9266, 2059)
$vendorAnnualFY29 = @(10171, 2428)
$announcedQ4TaxRelease = [decimal]163
# Q3 FY27 10-Q Item 2, Q4 guidance reconciliation, and Q3 diluted shares.
$saleProceeds = [decimal]286
$guidedQ4InvestmentGainPerShare = [decimal]0.12
$quarterlyDilutedShares = [decimal]210
$quartersInWindow = @(
    @{ First = 'FY27Q4'; Full = 'FY28Q1','FY28Q2','FY28Q3'; Final = 'FY28Q4' },
    @{ First = 'FY28Q4'; Full = 'FY29Q1','FY29Q2','FY29Q3'; Final = 'FY29Q4' }
)

# Outside conventions are for diagnostics only.
$swsRate = [decimal]0.0881
$swsTerminalValue = [decimal]115000
$swsFinalCashFlow = [decimal]5400
$slateRate = [decimal]0.092
$morningstarMayWacc = [decimal]0.092
$morningstarMayPerpetuityYear = 20
$morningstarMayShares = [decimal]211
$factorsRate = [decimal]0.095
$factorsGrowth = [decimal]0.03
$factorsShares = [decimal]210
$aardvarkPe = [decimal]19
$aardvarkShares = [decimal]205.5
$thesisTerminalMultiple = [decimal]24
$thesisDistribution = [decimal]0.40
$thesisHorizon = 5

# Verify $100 received in two years at 10% before running the valuation.
$knownFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $knownFactor *= [decimal]1.10 }
$knownResult = [decimal]::Round([decimal]100 / $knownFactor, 6)
if ($knownResult -ne [decimal]82.644628) { throw 'Known discounting check failed' }
Write-Output "Known check: $knownResult"

# Reuse the schedules whose drivers and values Refute independently reproduced.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$refuteDistress = Get-Distress $rate
$oldExcess = $excessAssets
$proxySaleGain = $guidedQ4InvestmentGainPerShare * $quarterlyDilutedShares
$proxySoldBook = $saleProceeds - $proxySaleGain
$estimatedSaleTax = $proxySaleGain * $q4TaxRate
$netSaleCash = $saleProceeds - $estimatedSaleTax
$excessAssets += $netSaleCash - $proxySoldBook * $privateRealization
$revisedRecoveryAssets = $refuteDistress.Assets + $netSaleCash * $distress.Cash - $proxySoldBook * $distress.Private
$revisedRecoveryResidual = $revisedRecoveryAssets - $refuteDistress.Claims
$revisedRecovery = [math]::Max([decimal]0, $revisedRecoveryResidual) / ((1+$rate)*(1+$rate)) / $shares
Write-Output ('Sale: proceeds {0:F3}; proxy book {1:F3}; estimated tax {2:F3}; excess before {3:F3} after {4:F3}' -f $saleProceeds, $proxySoldBook, $estimatedSaleTax, $oldExcess, $excessAssets)
Write-Output ('Revised distress assets {0:F6}; claims {1:F6}; residual {2:F6}; discounted raw {3:F6}; floored {4:F6}' -f $revisedRecoveryAssets, $refuteDistress.Claims, $revisedRecoveryResidual, ($revisedRecoveryResidual/((1+$rate)*(1+$rate))/$shares), $revisedRecovery)
$compareScenarios = [ordered]@{}
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $compareScenarios[$id] = Get-Scenario $case $rate
    $lo = Get-Scenario $case ($rate-[decimal]0.01)
    $hi = Get-Scenario $case ($rate+[decimal]0.01)
    $noBorrow = Get-Scenario $case $rate $true
    $preFade = Get-Scenario $case $rate $false $true
    Write-Output ('{0} base {1:F6}; minus 100 bp {2:F6}; plus 100 bp {3:F6}; no borrow {4:F6}; pre-fade {5:F6}' -f $id, $compareScenarios[$id].PerShare, $lo.PerShare, $hi.PerShare, $noBorrow.PerShare, $preFade.PerShare)
}
$compareBase = Sum-Decimal $(foreach ($id in $cases.Keys) {
    $cases[$id].Probability * $compareScenarios[$id].PerShare
})
$compareBase += $distress.Probability * $revisedRecovery
Assert-Near ($compareBase - $weighted) ((1-$distress.Probability) * ($excessAssets-$oldExcess) / $shares) 'Weighted change does not tie to the asset correction'
Write-Output ('Refute model base: {0:F8}; Compare base: {1:F8}; change: {2:F8}' -f $weighted, $compareBase, ($compareBase-$weighted))

$vendorQuarter.FY29Q4 = @(for ($column = 0; $column -lt 2; $column++) {
    [decimal]$vendorAnnualFY29[$column] - (Sum-Decimal $(foreach ($month in 1..3) {
        [decimal]$vendorQuarter["FY29Q$month"][$column]
    }))
})
$vendorQuarterFY28 = @(for ($column = 0; $column -lt 2; $column++) {
    Sum-Decimal $(foreach ($month in 1..4) { [decimal]$vendorQuarter["FY28Q$month"][$column] })
})
Write-Output "Implied MarketScreener FY29 Q4 revenue and NI: $($vendorQuarter.FY29Q4 -join ', ')"
Write-Output "MarketScreener FY28 annual revenue and NI: $($vendorAnnualFY28 -join ', '); quarterly sum: $($vendorQuarterFY28 -join ', ')"
for ($i = 0; $i -lt $quartersInWindow.Count; $i++) {
    $window = $quartersInWindow[$i]
    $rebased = @(for ($column = 0; $column -lt 2; $column++) {
        $firstQuarter = [decimal]$vendorQuarter[$window.First][$column]
        $finalQuarter = [decimal]$vendorQuarter[$window.Final][$column]
        $wholeQuarters = Sum-Decimal $(foreach ($quarter in $window.Full) { [decimal]$vendorQuarter[$quarter][$column] })
        $firstQuarter * 2 / 3 + $wholeQuarters + $finalQuarter / 3
    })
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($id in $cases.Keys) {
        $yearRow = $compareScenarios[$id].Rows[$i]
        $weightedSales += $cases[$id].Probability * $yearRow.Revenue
        $weightedNI += $cases[$id].Probability * $yearRow.NI
        Write-Output ('P{0} {1}: sales {2:F6}; NI {3:F6}; EPS {4:F6}' -f ($i+1), $id, $yearRow.Revenue, $yearRow.NI, ($yearRow.NI/$shares))
    }
    $franchise = $compareScenarios.A.Rows[$i]
    $naiveNI = $rebased[1]
    $knownBasis = [decimal]0
    if ($i -eq 0) {
        $knownBasis = $announcedQ4TaxRelease * 2 / 3 + $proxySaleGain * (1-$q4TaxRate) * 2 / 3
    }
    $rebased[1] -= $knownBasis
    $gap = $naiveNI - $franchise.NI
    $scale = ($rebased[0] - $franchise.Revenue) * ($franchise.NI / $franchise.Revenue)
    $unallocated = $gap - $knownBasis - $scale
    Assert-Near ($knownBasis + $scale + $unallocated) $gap 'Net-income gap must add up'
    Write-Output ('P{0} weighted (E contributes zero): sales {1:F6}; NI {2:F6}; EPS {3:F6}' -f ($i+1), $weightedSales, $weightedNI, ($weightedNI/$shares))
    Write-Output ('P{0} consensus: sales {1:F6}; NI {2:F6}; EPS {3:F6}; raw quarter allocation NI {4:F6} EPS {5:F6}' -f ($i+1), $rebased[0], $rebased[1], ($rebased[1]/$shares), $naiveNI, ($naiveNI/$shares))
    Write-Output ('P{0} gap {1:F6}; known basis {2:F6}; scale {3:F6}; unallocated {4:F6}' -f ($i+1), $gap, $knownBasis, $scale, $unallocated)
}

function Get-DiscountedPath([decimal[]]$Flows, [decimal]$Rate, [decimal]$Terminal) {
    $factor = [decimal]1
    $present = [decimal]0
    foreach ($flow in $Flows) {
        $factor *= 1 + $Rate
        $present += $flow / $factor
    }
    $present + $Terminal / $factor
}

function Write-Bridge([string]$Label, [decimal]$Before, [decimal]$After) {
    Write-Output ('{0}: base {1:F6}; level {2:F6}; change {3:F6}' -f $Label, $Before, $After, ($After-$Before))
}

function Get-TerminalOwnerCash($Path, $Case, [decimal]$Growth, [decimal]$BorrowingShare) {
    $nextNopat = $Path.Rows[-1].EBIT * (1 + $Growth) * (1 - $Case.Tax)
    $nextInvestment = $Growth / $Path.R * $nextNopat
    $nextNopat - $Path.TermInterest * (1 - $Case.Tax) - (1 - $BorrowingShare) * $nextInvestment
}

$swsImpliedGrowth = ($swsTerminalValue * $swsRate - $swsFinalCashFlow) / ($swsTerminalValue + $swsFinalCashFlow)
Write-Output ('Simply Wall St approximate terminal growth, derived from rounded table: {0:P6}' -f $swsImpliedGrowth)
$swsRateStep = [decimal]0
$swsGrowthStep = [decimal]0
$swsAssetsStep = [decimal]0
$slateRateStep = [decimal]0
$morningstarFlowStep = [decimal]0
$morningstarRateStep = [decimal]0
$morningstarFiniteStep = [decimal]0
$morningstarFadeStep = [decimal]0
$factorsRateStep = [decimal]0
$factorsGrowthStep = [decimal]0
$factorsBorrowStep = [decimal]0
$weightedFY28NI = [decimal]0
$thesisHorizonStep = [decimal]0
$thesisExitStep = [decimal]0
$thesisPayoutStep = [decimal]0
foreach ($id in $cases.Keys) {
    $scenario = $compareScenarios[$id]
    $case = $cases[$id]
    $probability = [decimal]$case.Probability
    $equityFlows = [decimal[]]$scenario.Rows.FCFE

    # Rate step holds the original operating forecasts, including R, fixed.
    $swsPV = Get-DiscountedPath $equityFlows $swsRate ($scenario.TermCF / ($swsRate - $scenario.g))
    $swsRateStep += $probability * ($swsPV + $excessAssets) / $shares
    # Reset perpetual growth and the required terminal investment together.
    $newTermCash = Get-TerminalOwnerCash $scenario $case $swsImpliedGrowth $L
    $swsNewPV = Get-DiscountedPath $equityFlows $swsRate ($newTermCash / ($swsRate - $swsImpliedGrowth))
    $swsGrowthStep += $probability * ($swsNewPV + $excessAssets) / $shares
    $swsAssetsStep += $probability * $swsNewPV / $shares

    $slatePV = Get-DiscountedPath $equityFlows $slateRate ($scenario.TermCF / ($slateRate - $scenario.g))
    $slateRateStep += $probability * ($slatePV + $excessAssets) / $shares

    # Operating taxes give back the interest shield using the stub's two tax rates.
    $unleveredFlows = foreach ($row in $scenario.Rows) {
        $afterTaxInterest = $row.Interest * (1 - $case.Tax)
        if ($row.Year -eq 1) { $afterTaxInterest += $row.Interest / 6 * ($case.Tax - $q4TaxRate) }
        $row.FCFE - $row.Borrow + $afterTaxInterest
    }
    $unleveredTerm = ($scenario.NOPAT - $scenario.TermInvest) / ($rate - $scenario.g)
    $enterprise = Get-DiscountedPath $unleveredFlows $rate $unleveredTerm
    $enterpriseEquity = [math]::Max([decimal]0, $enterprise - $baseDebt + $excessAssets)
    $morningstarFlowStep += $probability * $enterpriseEquity / $shares
    $wacc = $morningstarMayWacc
    $unleveredWaccTerm = ($scenario.NOPAT - $scenario.TermInvest) / ($wacc - $scenario.g)
    $enterpriseAtWacc = Get-DiscountedPath $unleveredFlows $wacc $unleveredWaccTerm
    $morningstarRateStep += $probability * [math]::Max([decimal]0, $enterpriseAtWacc - $baseDebt + $excessAssets) / $shares

    # Preserve our g and margin. First cap excess returns at the disclosed end year,
    # then interpolate R over the extra years to illustrate the separate fade convention.
    $explicitYears = $scenario.Rows.Count
    $perpetuityYear = $explicitYears + 1
    if ($case.Moat) { $perpetuityYear = $morningstarMayPerpetuityYear }
    $levelFlows = [System.Collections.Generic.List[decimal]]::new()
    $fadeFlows = [System.Collections.Generic.List[decimal]]::new()
    foreach ($flow in $unleveredFlows) { $levelFlows.Add($flow); $fadeFlows.Add($flow) }
    $bridgeNopat = $scenario.Rows[-1].EBIT * (1 - $case.Tax)
    for ($year = $explicitYears + 1; $year -lt $perpetuityYear; $year++) {
        $bridgeNopat *= 1 + $scenario.g
        $bridgeFadeR = $scenario.R + ($wacc - $scenario.R) * ($year - $explicitYears) / ($perpetuityYear - $explicitYears)
        $levelFlows.Add($bridgeNopat * (1 - $scenario.g / $scenario.R))
        $fadeFlows.Add($bridgeNopat * (1 - $scenario.g / $bridgeFadeR))
    }
    $bridgeNopat *= 1 + $scenario.g
    $convergedTerm = $bridgeNopat * (1 - $scenario.g / $wacc) / ($wacc - $scenario.g)
    $enterpriseFinite = Get-DiscountedPath $levelFlows.ToArray() $wacc $convergedTerm
    $enterpriseFade = Get-DiscountedPath $fadeFlows.ToArray() $wacc $convergedTerm
    $morningstarFiniteStep += $probability * [math]::Max([decimal]0, $enterpriseFinite - $baseDebt + $excessAssets) / $shares
    $morningstarFadeStep += $probability * [math]::Max([decimal]0, $enterpriseFade - $baseDebt + $excessAssets) / $shares

    $factorsPV = Get-DiscountedPath $equityFlows $factorsRate ($scenario.TermCF / ($factorsRate - $scenario.g))
    $factorsRateStep += $probability * ($factorsPV + $excessAssets) / $shares
    $factorsTerm = (Get-TerminalOwnerCash $scenario $case $factorsGrowth $L) / ($factorsRate - $factorsGrowth)
    $factorsPV = Get-DiscountedPath $equityFlows $factorsRate $factorsTerm
    $factorsGrowthStep += $probability * ($factorsPV + $excessAssets) / $shares
    $factorsNoDebt = Get-Scenario $case $rate $true
    $factorsTerm = (Get-TerminalOwnerCash $factorsNoDebt $case $factorsGrowth 0) / ($factorsRate - $factorsGrowth)
    $factorsPV = Get-DiscountedPath ([decimal[]]$factorsNoDebt.Rows.FCFE) $factorsRate $factorsTerm
    $factorsBorrowStep += $probability * ($factorsPV + $excessAssets) / $shares

    # The outside one-year price target quotes a FY28 EPS multiple.
    $fiscalSales = Sum-Decimal $(for ($j = 0; $j -lt $families.Count; $j++) {
        ([decimal]$ytdFY27[$j] + [decimal]$q4Family[$j]) * (1 + (Get-Ratio $case FY28 $j))
    })
    $fiscalMargin = (Get-Ratio $case Gross 0) - (Get-Ratio $case Sales 0) - (Get-Ratio $case RD 0) - (Get-Ratio $case Overhead 0)
    $fiscalInterest = Get-Interest $baseDebt ([datetime]'2027-02-01') $case.Refi
    $weightedFY28NI += $probability * ($fiscalSales * $fiscalMargin - $fiscalInterest) * (1 - $case.Tax)

    $fiveFlows = $equityFlows[0..($thesisHorizon - 1)]
    $horizonRow = $scenario.Rows[$thesisHorizon - 1]
    $p6Nopat = $horizonRow.EBIT * (1 + $scenario.g) * (1 - $case.Tax)
    $p6Interest = Get-Interest $horizonRow.Debt ($asOf.AddYears($thesisHorizon)) $case.Refi
    $p6Reinvestment = $scenario.g / $scenario.R * $p6Nopat
    $p6OwnerCash = $p6Nopat - $p6Interest * (1 - $case.Tax) - (1 - $L) * $p6Reinvestment
    $fivePV = Get-DiscountedPath $fiveFlows $rate ($p6OwnerCash / ($rate - $scenario.g))
    $thesisHorizonStep += $probability * ($fivePV + $excessAssets) / $shares
    $exit = $fiveFlows[-1] * $thesisTerminalMultiple
    $fivePV = Get-DiscountedPath $fiveFlows $rate $exit
    $thesisExitStep += $probability * ($fivePV + $excessAssets) / $shares
    $payoutFlows = foreach ($flow in $fiveFlows) { $flow * $thesisDistribution }
    $payoutPV = Get-DiscountedPath $payoutFlows $rate $exit
    $thesisPayoutStep += $probability * ($payoutPV + $excessAssets) / $shares
}
$aardvarkMultipleStep = $aardvarkPe * $weightedFY28NI / $shares / (1 + $rate)
$aardvarkSharesStep = $aardvarkPe * $weightedFY28NI / $aardvarkShares / (1 + $rate)
Write-Output ('Weighted FY28 model earnings for multiple diagnostic: {0:F6}' -f $weightedFY28NI)
Write-Bridge 'Simply Wall St rate only' $compareBase $swsRateStep
Write-Bridge 'Simply Wall St implied terminal growth' $swsRateStep $swsGrowthStep
Write-Bridge 'Simply Wall St no separate excess assets' $swsGrowthStep $swsAssetsStep
Write-Bridge 'Slate Finch rate only' $compareBase $slateRateStep
Write-Bridge 'Morningstar enterprise cash flows' $compareBase $morningstarFlowStep
Write-Bridge 'Morningstar May WACC' $morningstarFlowStep $morningstarRateStep
Write-Bridge 'Morningstar May end year for excess returns' $morningstarRateStep $morningstarFiniteStep
Write-Bridge 'Morningstar May gradual fade with straight-line diagnostic' $morningstarFiniteStep $morningstarFadeStep
Write-Bridge 'Morningstar May share count' $morningstarFadeStep ($morningstarFadeStep * $shares / $morningstarMayShares)
Write-Bridge 'FactorsToday equity discount rate' $compareBase $factorsRateStep
Write-Bridge 'FactorsToday terminal growth' $factorsRateStep $factorsGrowthStep
Write-Bridge 'FactorsToday no new borrowing and corresponding interest' $factorsGrowthStep $factorsBorrowStep
Write-Bridge 'FactorsToday share count' $factorsBorrowStep ($factorsBorrowStep * $shares / $factorsShares)
Write-Bridge 'Aardvark FY28 multiple and exit timing' $compareBase $aardvarkMultipleStep
Write-Bridge 'Aardvark share count' $aardvarkMultipleStep $aardvarkSharesStep
Write-Bridge 'The Long Thesis five-year explicit horizon' $compareBase $thesisHorizonStep
Write-Bridge 'The Long Thesis exit multiple' $thesisHorizonStep $thesisExitStep
Write-Bridge 'The Long Thesis explicit distributions' $thesisExitStep $thesisPayoutStep
