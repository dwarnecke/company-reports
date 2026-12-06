# Klarna compare-stage consensus rebase, PriceRunner correction, and outside-method bridges.
# Inputs are USD millions except rates, EPS, probabilities, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Outside consensus inputs available on 2026-11-24.
[decimal]$consensusQ42026Revenue = 1100
[decimal]$consensusFy2026NetIncome = -21.7
[decimal]$reportedNineMonth2026CommonNetIncome = -72
[decimal]$consensusFy2027Revenue = 4775
[decimal]$consensusFy2027NetIncome = 180.5
[decimal]$consensusFy2028Revenue = 5500
[decimal]$consensusFy2028NetIncome = 355.4

# PriceRunner/Google contingent recovery inputs.
[decimal]$priceRunnerCourtAward = 1970
[decimal]$probabilityOfNonzeroRecovery = 0.50
[decimal]$netReceiptFractionIfSuccessful = 0.50
[int]$recoveryYears = 3

# Outside method inputs.
[decimal]$morningstarFairValue = 38.30
[decimal]$morningstarOperatingMargin2034 = 0.30
[decimal]$morganStanley2028AdjustedEps = 1.11
[decimal]$morganStanleyTargetMultiple = 13

# Reuse the independently rebuilt model and its decimal functions.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

[decimal]$known = 100 / (1 + [decimal]0.10)
if ([decimal]::Round($known, 6) -ne [decimal]90.909091) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Known decimal check: 100 / 1.10 = 90.909091 (PASS)'

function Get-PresentValue {
    param([decimal]$Amount, [decimal]$Rate, [int]$Years)
    [decimal]$Value = $Amount
    for ($Year=1; $Year -le $Years; $Year++) { $Value /= 1 + $Rate }
    $Value
}

function Get-LegalPerShare {
    param([decimal]$Rate)
    [decimal]$ExpectedFutureReceipt = $priceRunnerCourtAward * $probabilityOfNonzeroRecovery * $netReceiptFractionIfSuccessful
    (Get-PresentValue -Amount $ExpectedFutureReceipt -Rate $Rate -Years $recoveryYears) / $shares
}

function Get-ResolutionWithLegal {
    param([decimal]$Rate)
    [decimal]$ExpectedFutureReceipt = $priceRunnerCourtAward * $probabilityOfNonzeroRecovery * $netReceiptFractionIfSuccessful
    [decimal]$LegalPv = Get-PresentValue -Amount $ExpectedFutureReceipt -Rate $Rate -Years $recoveryYears
    [decimal]$ResolutionBeforeClaim = $resolutionUnfloored * $shares
    MaxD 0 (($ResolutionBeforeClaim + $LegalPv) / $shares)
}

[decimal]$legalExpectedFutureReceipt = $priceRunnerCourtAward * $probabilityOfNonzeroRecovery * $netReceiptFractionIfSuccessful
[decimal]$legalPvBase = Get-PresentValue -Amount $legalExpectedFutureReceipt -Rate $rCorrected -Years $recoveryYears
[decimal]$legalPerShareBase = $legalPvBase / $shares
[decimal]$resolutionWithLegalBase = Get-ResolutionWithLegal -Rate $rCorrected

$adjustedValues = @{
    O1 = $runs.O1.Base.PerShare + $legalPerShareBase
    O2 = $runs.O2.Base.PerShare + $legalPerShareBase
    O3 = $runs.O3.Base.PerShare + $legalPerShareBase
    O4 = $resolutionWithLegalBase
}

[decimal]$weightedBeforeCompare = (D '0.30')*$runs.O1.Base.PerShare + (D '0.45')*$runs.O2.Base.PerShare + (D '0.20')*$runs.O3.Base.PerShare
[decimal]$weightedAfterCompare = (D '0.30')*$adjustedValues.O1 + (D '0.45')*$adjustedValues.O2 + (D '0.20')*$adjustedValues.O3 + (D '0.05')*$adjustedValues.O4

# Model period-one and period-two probability-weighted and most-likely figures.
$probabilities = @{ O1=(D '0.30'); O2=(D '0.45'); O3=(D '0.20') }
[decimal]$modelP1Revenue = 0
[decimal]$modelP1NetIncome = 0
[decimal]$modelP2Revenue = 0
[decimal]$modelP2NetIncome = 0
foreach ($Id in @('O1','O2','O3')) {
    $modelP1Revenue += $probabilities[$Id] * $runs[$Id].Base.Rows[0].Revenue
    $modelP1NetIncome += $probabilities[$Id] * $runs[$Id].Base.Rows[0].NetIncome
    $modelP2Revenue += $probabilities[$Id] * $runs[$Id].Base.Rows[1].Revenue
    $modelP2NetIncome += $probabilities[$Id] * $runs[$Id].Base.Rows[1].NetIncome
}

[decimal]$consensusQ42026NetIncome = $consensusFy2026NetIncome - $reportedNineMonth2026CommonNetIncome
[decimal]$periodOneConsensusRevenue = ($consensusQ42026Revenue*$q4Fraction) + ($consensusFy2027Revenue*$fy2027Fraction)
[decimal]$periodOneConsensusNetIncome = ($consensusQ42026NetIncome*$q4Fraction) + ($consensusFy2027NetIncome*$fy2027Fraction)

# No published Q4 2027 consensus was found. Use one-fourth of FY2027 solely as a timing proxy.
[decimal]$periodTwoConsensusRevenue = (($consensusFy2027Revenue/4)*$q4Fraction) + ($consensusFy2028Revenue*$fy2027Fraction)
[decimal]$periodTwoConsensusNetIncome = (($consensusFy2027NetIncome/4)*$q4Fraction) + ($consensusFy2028NetIncome*$fy2027Fraction)

[decimal]$o2P1Revenue = $runs.O2.Base.Rows[0].Revenue
[decimal]$o2P1NetIncome = $runs.O2.Base.Rows[0].NetIncome
[decimal]$o2P2Revenue = $runs.O2.Base.Rows[1].Revenue
[decimal]$o2P2NetIncome = $runs.O2.Base.Rows[1].NetIncome
[decimal]$p1NetIncomeGap = $periodOneConsensusNetIncome - $o2P1NetIncome
[decimal]$p2NetIncomeGap = $periodTwoConsensusNetIncome - $o2P2NetIncome
[decimal]$p1ScaleGap = ($periodOneConsensusRevenue-$o2P1Revenue) * ($o2P1NetIncome/$o2P1Revenue)
[decimal]$p2ScaleGap = ($periodTwoConsensusRevenue-$o2P2Revenue) * ($o2P2NetIncome/$o2P2Revenue)
[decimal]$p1MarginGap = $p1NetIncomeGap - $p1ScaleGap
[decimal]$p2MarginGap = $p2NetIncomeGap - $p2ScaleGap

# Corrected sensitivities including the legal prospect. The legal claim is discounted at the rate in each rate sensitivity.
$sensitivity = @{}
foreach ($Id in @('O1','O2','O3')) {
    $sensitivity[$Id] = [pscustomobject]@{
        Minus = $runs[$Id].Minus.PerShare + (Get-LegalPerShare -Rate ($rCorrected-0.01))
        Plus = $runs[$Id].Plus.PerShare + (Get-LegalPerShare -Rate ($rCorrected+0.01))
        NoBorrow = $runs[$Id].NoBorrow.PerShare + $legalPerShareBase
        Held = $runs[$Id].Held.PerShare + $legalPerShareBase
    }
}
$sensitivity.O4 = [pscustomobject]@{
    Minus = Get-ResolutionWithLegal -Rate ($rCorrected-0.01)
    Plus = Get-ResolutionWithLegal -Rate ($rCorrected+0.01)
    NoBorrow = $resolutionWithLegalBase
    Held = $resolutionWithLegalBase
}

# Morningstar bridge: replace the weighted cases with O1, then mechanically reach a 30% margin by period 8 (2034).
$morningstarCase = $cases | Where-Object Id -eq 'O1'
$morningstarCase = $morningstarCase.PSObject.Copy()
[decimal[]]$cashOpexRatios = @()
[decimal]$startingMargin = $morningstarCase.ContributionRatio[0] - $morningstarCase.CashOpexRatio[0] - $morningstarCase.DaRatio[0] - $morningstarCase.SbcRatio[0]
for ($i=0; $i -lt 10; $i++) {
    [decimal]$targetMargin = $morningstarOperatingMargin2034
    if ($i -lt 8) { $targetMargin = $startingMargin + (($morningstarOperatingMargin2034-$startingMargin) * $i / 7) }
    $cashOpexRatios += $morningstarCase.ContributionRatio[$i] - $morningstarCase.DaRatio[$i] - $morningstarCase.SbcRatio[$i] - $targetMargin
}
$morningstarCase.CashOpexRatio = $cashOpexRatios
$morningstarCase.TerminalMoat = $false
$morningstarMarginRun = Invoke-IndependentDcf -Case $morningstarCase -DiscountRate $rCorrected -NoNewBorrowing $false -HoldPreFade $false
[decimal]$morningstarScenarioValue = $adjustedValues.O1
[decimal]$morningstarMarginValue = $morningstarMarginRun.PerShare + $legalPerShareBase
[decimal]$morganStanleyMechanicalValue = $morganStanley2028AdjustedEps * $morganStanleyTargetMultiple

Write-Output ''
Write-Output 'PRICE RUNNER CORRECTION'
Write-Output ("Award={0:F3}|Probability={1:P2}|NetFractionIfSuccessful={2:P2}|ExpectedFutureReceipt={3:F3}|Years={4}|PV={5:F6}|PerShare={6:F6}|O4WithClaim={7:F6}|WeightedBefore={8:F6}|WeightedAfter={9:F6}|Effect={10:F6}" -f `
    $priceRunnerCourtAward,$probabilityOfNonzeroRecovery,$netReceiptFractionIfSuccessful,$legalExpectedFutureReceipt,$recoveryYears,$legalPvBase,$legalPerShareBase,$resolutionWithLegalBase,$weightedBeforeCompare,$weightedAfterCompare,($weightedAfterCompare-$weightedBeforeCompare))

Write-Output ''
Write-Output 'ADJUSTED OUTCOME VALUES'
foreach ($Id in @('O1','O2','O3','O4')) { Write-Output ("{0}|{1:F6}" -f $Id,$adjustedValues[$Id]) }

Write-Output ''
Write-Output 'CONSENSUS REBASE'
Write-Output 'Period|Series|Revenue|NetIncome|EPS'
Write-Output ("P1|ProbabilityWeighted|{0:F6}|{1:F6}|{2:F6}" -f $modelP1Revenue,$modelP1NetIncome,($modelP1NetIncome/$shares))
Write-Output ("P1|O2|{0:F6}|{1:F6}|{2:F6}" -f $o2P1Revenue,$o2P1NetIncome,($o2P1NetIncome/$shares))
Write-Output ("P1|Consensus|{0:F6}|{1:F6}|{2:F6}" -f $periodOneConsensusRevenue,$periodOneConsensusNetIncome,($periodOneConsensusNetIncome/$shares))
Write-Output ("P2|ProbabilityWeighted|{0:F6}|{1:F6}|{2:F6}" -f $modelP2Revenue,$modelP2NetIncome,($modelP2NetIncome/$shares))
Write-Output ("P2|O2|{0:F6}|{1:F6}|{2:F6}" -f $o2P2Revenue,$o2P2NetIncome,($o2P2NetIncome/$shares))
Write-Output ("P2|Consensus|{0:F6}|{1:F6}|{2:F6}" -f $periodTwoConsensusRevenue,$periodTwoConsensusNetIncome,($periodTwoConsensusNetIncome/$shares))

Write-Output ''
Write-Output 'GAPS VERSUS O2'
Write-Output ("P1|NetIncomeGap={0:F6}|Basis=0|Scale={1:F6}|Margin={2:F6}|Check={3:F6}" -f $p1NetIncomeGap,$p1ScaleGap,$p1MarginGap,($p1ScaleGap+$p1MarginGap))
Write-Output ("P2|NetIncomeGap={0:F6}|Basis=0|Scale={1:F6}|Margin={2:F6}|Check={3:F6}" -f $p2NetIncomeGap,$p2ScaleGap,$p2MarginGap,($p2ScaleGap+$p2MarginGap))

Write-Output ''
Write-Output 'SENSITIVITIES AFTER COMPARE'
foreach ($Id in @('O1','O2','O3','O4')) {
    $S=$sensitivity[$Id]
    Write-Output ("{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}" -f $Id,$S.Minus,$S.Plus,$S.NoBorrow,$S.Held)
}

Write-Output ''
Write-Output 'OUTSIDE METHOD BRIDGES'
Write-Output ("Morningstar|StartWeighted={0:F6}|O1Scenario={1:F6}|ScenarioEffect={2:F6}|Margin30={3:F6}|MarginEffect={4:F6}|OutsideFV={5:F6}|Unexplained={6:F6}" -f `
    $weightedAfterCompare,$morningstarScenarioValue,($morningstarScenarioValue-$weightedAfterCompare),$morningstarMarginValue,($morningstarMarginValue-$morningstarScenarioValue),$morningstarFairValue,($morningstarFairValue-$morningstarMarginValue))
Write-Output ("MorganStanley|StartWeighted={0:F6}|13xEPS={1:F6}|Effect={2:F6}" -f $weightedAfterCompare,$morganStanleyMechanicalValue,($morganStanleyMechanicalValue-$weightedAfterCompare))
