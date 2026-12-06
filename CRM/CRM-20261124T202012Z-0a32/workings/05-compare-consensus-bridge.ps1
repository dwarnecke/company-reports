# Salesforce (CRM) outside-consensus rebase and valuation bridge
# Units: USD millions except per-share values. Rates are decimals.
# All financial arithmetic is [decimal]. Valuation discounting is inherited from
# 04-refute-recompute.ps1, which rolls discount factors without [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs ---------------------------------------
[decimal]$comparisonShares = 789.63736263736263736263736264

# MarketScreener GAAP series, retrieved 2026-11-24.
[decimal]$consensusFy27Revenue = 46295
[decimal]$consensusFy28Revenue = 50724
[decimal]$consensusFy29Revenue = 55649
[decimal]$consensusFy27NetIncome = 8757
[decimal]$consensusFy28NetIncome = 8108
[decimal]$consensusFy29NetIncome = 9640

# Calendar-period interpolation: valuation date 2026-11-24.
[decimal]$period1Fy27Weight = [decimal]68 / [decimal]365
[decimal]$period1Fy28Weight = [decimal]297 / [decimal]365
[decimal]$period2Fy28Weight = [decimal]68 / [decimal]366
[decimal]$period2Fy29Weight = [decimal]298 / [decimal]366

# Primary-source estimate of the FY27 strategic-investment-gain basis difference.
[decimal]$fy27StrategicGainPretax = 3171
[decimal]$fy27GuidedGaapTaxRate = 0.223

# Trefis conventions, retrieved 2026-11-24 (page updated 2026-09-17).
[decimal]$trefisDiscountRate = 0.0900
[decimal]$trefisTerminalGrowth = 0.0200

# Morningstar report dated 2026-02-12; valuation inputs dated 2025-12-03.
[decimal]$morningstarWacc = 0.0880
[decimal]$morningstarDilutedShares = 954

# Reuse the independently reproduced and corrected refute-stage valuation engine.
$null = . .\04-refute-recompute.ps1

function Format-2([decimal]$Value) { return $Value.ToString('0.00') }
function Format-1([decimal]$Value) { return $Value.ToString('0.0') }

function Get-CorrectedWeightedValue {
    param(
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [Parameter(Mandatory)][decimal]$TerminalGrowthRate
    )
    [decimal]$savedTerminalGrowth = $script:terminalGrowth
    $script:terminalGrowth = $TerminalGrowthRate
    [decimal]$weightedValue = 0
    foreach ($scenario in $scenarios) {
        $valuation = Invoke-IndependentValuation -Scenario $scenario -DiscountRate $DiscountRate `
            -CorrectTerminalTransition -UseOutcomeConsistentO4R
        $weightedValue += $scenario.Probability * $valuation.PerShare
    }
    # O5 has 2% probability and zero common-equity recovery.
    $script:terminalGrowth = $savedTerminalGrowth
    return $weightedValue
}

# ------------------------- Date-rebased consensus ----------------------------
[decimal]$consensusP1Revenue = ($consensusFy27Revenue * $period1Fy27Weight) +
    ($consensusFy28Revenue * $period1Fy28Weight)
[decimal]$consensusP2Revenue = ($consensusFy28Revenue * $period2Fy28Weight) +
    ($consensusFy29Revenue * $period2Fy29Weight)
[decimal]$consensusP1NetIncome = ($consensusFy27NetIncome * $period1Fy27Weight) +
    ($consensusFy28NetIncome * $period1Fy28Weight)
[decimal]$consensusP2NetIncome = ($consensusFy28NetIncome * $period2Fy28Weight) +
    ($consensusFy29NetIncome * $period2Fy29Weight)

$baseResults = @{}
foreach ($scenario in $scenarios) {
    $baseResults[$scenario.Id] = Invoke-IndependentValuation -Scenario $scenario -DiscountRate $baseR `
        -CorrectTerminalTransition -UseOutcomeConsistentO4R
}

[decimal]$modelP1Revenue = 0
[decimal]$modelP2Revenue = 0
[decimal]$modelP1NetIncome = 0
[decimal]$modelP2NetIncome = 0
foreach ($scenario in $scenarios) {
    $modelP1Revenue += $scenario.Probability * $baseResults[$scenario.Id].Rows[0].Revenue
    $modelP2Revenue += $scenario.Probability * $baseResults[$scenario.Id].Rows[1].Revenue
    $modelP1NetIncome += $scenario.Probability * $baseResults[$scenario.Id].Rows[0].NetIncome
    $modelP2NetIncome += $scenario.Probability * $baseResults[$scenario.Id].Rows[1].NetIncome
}
# O5 is included at zero in the probability-weighted operating series.

$o2P1 = $baseResults['O2'].Rows[0]
$o2P2 = $baseResults['O2'].Rows[1]
[decimal]$o2P1NetMargin = $o2P1.NetIncome / $o2P1.Revenue
[decimal]$o2P2NetMargin = $o2P2.NetIncome / $o2P2.Revenue

[decimal]$gapP1 = $consensusP1NetIncome - $o2P1.NetIncome
[decimal]$gapP2 = $consensusP2NetIncome - $o2P2.NetIncome
[decimal]$basisP1 = $period1Fy27Weight * $fy27StrategicGainPretax * (1 - $fy27GuidedGaapTaxRate)
[decimal]$basisP2 = 0
[decimal]$scaleP1 = ($consensusP1Revenue - $o2P1.Revenue) * $o2P1NetMargin
[decimal]$scaleP2 = ($consensusP2Revenue - $o2P2.Revenue) * $o2P2NetMargin
[decimal]$marginP1 = $gapP1 - $basisP1 - $scaleP1
[decimal]$marginP2 = $gapP2 - $basisP2 - $scaleP2

# ---------------------------- Method bridge ----------------------------------
[decimal]$modelWeightedValue = Get-CorrectedWeightedValue -DiscountRate $baseR -TerminalGrowthRate 0.035
[decimal]$trefisRateStepValue = Get-CorrectedWeightedValue -DiscountRate $trefisDiscountRate -TerminalGrowthRate 0.035
[decimal]$trefisGrowthStepValue = Get-CorrectedWeightedValue -DiscountRate $trefisDiscountRate -TerminalGrowthRate $trefisTerminalGrowth
[decimal]$morningstarRateStepValue = Get-CorrectedWeightedValue -DiscountRate $morningstarWacc -TerminalGrowthRate 0.035
[decimal]$morningstarShareStepValue = $morningstarRateStepValue * $comparisonShares / $morningstarDilutedShares

Write-Output 'KNOWN CHECK|100 / 1.10 / 1.10 = 82.64'
[decimal]$knownCheck = [decimal]100 / [decimal]1.10 / [decimal]1.10
Write-Output ('KNOWN RESULT|' + (Format-2 $knownCheck))

Write-Output ('CONSENSUS P1|Revenue ' + (Format-1 $consensusP1Revenue) + '|NI ' + (Format-1 $consensusP1NetIncome) +
    '|EPS ' + (Format-2 ($consensusP1NetIncome / $comparisonShares)))
Write-Output ('CONSENSUS P2|Revenue ' + (Format-1 $consensusP2Revenue) + '|NI ' + (Format-1 $consensusP2NetIncome) +
    '|EPS ' + (Format-2 ($consensusP2NetIncome / $comparisonShares)))
Write-Output ('MODEL PW P1|Revenue ' + (Format-1 $modelP1Revenue) + '|NI ' + (Format-1 $modelP1NetIncome) +
    '|EPS ' + (Format-2 ($modelP1NetIncome / $comparisonShares)))
Write-Output ('MODEL PW P2|Revenue ' + (Format-1 $modelP2Revenue) + '|NI ' + (Format-1 $modelP2NetIncome) +
    '|EPS ' + (Format-2 ($modelP2NetIncome / $comparisonShares)))
Write-Output ('O2 P1|Revenue ' + (Format-1 $o2P1.Revenue) + '|NI ' + (Format-1 $o2P1.NetIncome) +
    '|EPS ' + (Format-2 ($o2P1.NetIncome / $comparisonShares)))
Write-Output ('O2 P2|Revenue ' + (Format-1 $o2P2.Revenue) + '|NI ' + (Format-1 $o2P2.NetIncome) +
    '|EPS ' + (Format-2 ($o2P2.NetIncome / $comparisonShares)))
Write-Output ('GAP P1|Total ' + (Format-1 $gapP1) + '|Basis ' + (Format-1 $basisP1) +
    '|Scale ' + (Format-1 $scaleP1) + '|Margin ' + (Format-1 $marginP1) +
    '|Check ' + (Format-1 ($basisP1 + $scaleP1 + $marginP1)))
Write-Output ('GAP P2|Total ' + (Format-1 $gapP2) + '|Basis ' + (Format-1 $basisP2) +
    '|Scale ' + (Format-1 $scaleP2) + '|Margin ' + (Format-1 $marginP2) +
    '|Check ' + (Format-1 ($basisP2 + $scaleP2 + $marginP2)))
Write-Output ('BRIDGE|Model ' + (Format-2 $modelWeightedValue) +
    '|r 9.32 to 9.00 ' + (Format-2 $trefisRateStepValue) +
    '|effect ' + (Format-2 ($trefisRateStepValue - $modelWeightedValue)) +
    '|then g 3.50 to 2.00 ' + (Format-2 $trefisGrowthStepValue) +
    '|effect ' + (Format-2 ($trefisGrowthStepValue - $trefisRateStepValue)))
Write-Output ('MORNINGSTAR BRIDGE|Model ' + (Format-2 $modelWeightedValue) +
    '|r 9.32 to WACC 8.80 ' + (Format-2 $morningstarRateStepValue) +
    '|effect ' + (Format-2 ($morningstarRateStepValue - $modelWeightedValue)) +
    '|then shares 789.637 to 954.000 ' + (Format-2 $morningstarShareStepValue) +
    '|effect ' + (Format-2 ($morningstarShareStepValue - $morningstarRateStepValue)))
