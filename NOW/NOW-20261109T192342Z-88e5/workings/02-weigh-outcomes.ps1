$ErrorActionPreference = 'Stop'

# ServiceNow (NYSE: NOW) Stage 02 outcome-sizing calculations.
# USD inputs are millions. Growth and margin inputs are analytical ranges, not DCF schedules.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function Show-Pct([decimal]$Value) {
    return ('{0:N2}%' -f $Value)
}

function Compound([decimal]$Start, [decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    1..$Periods | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $Start * $factor
}

$decimalTest = [decimal]1 / [decimal]3
Write-Output ('Decimal test 1 / 3 = {0}' -f $decimalTest)

# Research-stage baseline.
$ttmRevenue = [decimal]15431
$ttmSubscriptionRevenue = [decimal]15002
$ownerCashBeforeOtherReinvestmentAndFinancing = [decimal]2386
$allInOwnerCash = [decimal]-1898
$grossDebt = [decimal]7600
$cashAndMarketableSecurities = [decimal]6961
$ttmOperatingIncome = [decimal]1493
$ttmInterestExpense = [decimal]23 + [decimal]153 - [decimal]18

Write-Output "`nBaseline ratios"
Write-Output ('Owner-cash margin before acquisitions and financing = {0}' -f (Show-Pct (Pct $ownerCashBeforeOtherReinvestmentAndFinancing $ttmRevenue)))
Write-Output ('All-in TTM owner-cash margin = {0}' -f (Show-Pct (Pct $allInOwnerCash $ttmRevenue)))
Write-Output ('Gross debt / pre-acquisition owner cash = {0:N2}x' -f ($grossDebt / $ownerCashBeforeOtherReinvestmentAndFinancing))
Write-Output ('Cash and marketable securities / gross debt = {0}' -f (Show-Pct (Pct $cashAndMarketableSecurities $grossDebt)))
Write-Output ('TTM operating income / interest expense = {0:N2}x' -f ($ttmOperatingIncome / $ttmInterestExpense))

# Management's FY2030 targets, used only as evidence for sizing candidate paths.
$fy2026SubscriptionGuideMidpoint = ([decimal]15780 + [decimal]15790) / [decimal]2
$fy2030BaseTarget = [decimal]30000
$fy2030UpsideTarget = [decimal]32000
$baseTargetCagr = [decimal]([math]::Pow([double]($fy2030BaseTarget / $fy2026SubscriptionGuideMidpoint), [double]([decimal]1 / [decimal]4)) - [double]1)
$upsideTargetCagr = [decimal]([math]::Pow([double]($fy2030UpsideTarget / $fy2026SubscriptionGuideMidpoint), [double]([decimal]1 / [decimal]4)) - [double]1)

$armisPurchasePrice = [decimal]7750
$armisArrAtAnnouncement = [decimal]340

Write-Output "`nPrimary-evidence reference calculations"
Write-Output ('FY2026 subscription guidance midpoint to $30bn FY2030 target CAGR = {0}' -f (Show-Pct ([decimal]100 * $baseTargetCagr)))
Write-Output ('FY2026 subscription guidance midpoint to $32bn FY2030 opportunity CAGR = {0}' -f (Show-Pct ([decimal]100 * $upsideTargetCagr)))
Write-Output ('Armis announced purchase price / disclosed ARR floor = {0:N2}x; because ARR was stated as above $340m, the exact multiple is below this ceiling' -f ($armisPurchasePrice / $armisArrAtAnnouncement))

# Outcome ranges. Periods are consecutive twelve-month periods from the valuation date.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='AI Orchestrator'; Probability=[decimal]0.29; Growth1Low=[decimal]0.16; Growth1High=[decimal]0.20; Growth2Low=[decimal]0.10; Growth2High=[decimal]0.14; OwnerMarginP5Low=[decimal]0.18; OwnerMarginP5High=[decimal]0.22; OwnerMarginP10Low=[decimal]0.22; OwnerMarginP10High=[decimal]0.26 }
    [pscustomobject]@{ ID='O2'; Name='Workflow Compounder'; Probability=[decimal]0.40; Growth1Low=[decimal]0.10; Growth1High=[decimal]0.14; Growth2Low=[decimal]0.06; Growth2High=[decimal]0.09; OwnerMarginP5Low=[decimal]0.16; OwnerMarginP5High=[decimal]0.20; OwnerMarginP10Low=[decimal]0.18; OwnerMarginP10High=[decimal]0.22 }
    [pscustomobject]@{ ID='O3'; Name='Acquisition Overreach'; Probability=[decimal]0.17; Growth1Low=[decimal]0.07; Growth1High=[decimal]0.11; Growth2Low=[decimal]0.04; Growth2High=[decimal]0.07; OwnerMarginP5Low=[decimal]0.09; OwnerMarginP5High=[decimal]0.14; OwnerMarginP10Low=[decimal]0.13; OwnerMarginP10High=[decimal]0.17 }
    [pscustomobject]@{ ID='O4'; Name='Platform Displacement'; Probability=[decimal]0.13; Growth1Low=[decimal]-0.02; Growth1High=[decimal]0.05; Growth2Low=[decimal]-0.03; Growth2High=[decimal]0.03; OwnerMarginP5Low=[decimal]-0.02; OwnerMarginP5High=[decimal]0.06; OwnerMarginP10Low=[decimal]0.00; OwnerMarginP10High=[decimal]0.08 }
    [pscustomobject]@{ ID='O5'; Name='Capital Distress'; Probability=[decimal]0.01; Growth1Low=$null; Growth1High=$null; Growth2Low=$null; Growth2High=$null; OwnerMarginP5Low=$null; OwnerMarginP5High=$null; OwnerMarginP10Low=$null; OwnerMarginP10High=$null }
)

Write-Output "`nOutcome sizing"
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Growth1Low) {
        Write-Output ('{0} {1}: formal restructuring path; revenue CAGR and owner margin are not continuous operating assumptions' -f $outcome.ID, $outcome.Name)
        continue
    }
    $p5Low = Compound $ttmSubscriptionRevenue $outcome.Growth1Low 5
    $p5High = Compound $ttmSubscriptionRevenue $outcome.Growth1High 5
    $p10Low = Compound $p5Low $outcome.Growth2Low 5
    $p10High = Compound $p5High $outcome.Growth2High 5
    Write-Output ('{0} {1}: P5 subscription revenue ${2:N0}-${3:N0}; P10 ${4:N0}-${5:N0}; P5 owner-cash margin {6}-{7}; P10 {8}-{9}' -f `
        $outcome.ID, $outcome.Name, $p5Low, $p5High, $p10Low, $p10High, `
        (Show-Pct ([decimal]100 * $outcome.OwnerMarginP5Low)), (Show-Pct ([decimal]100 * $outcome.OwnerMarginP5High)), `
        (Show-Pct ([decimal]100 * $outcome.OwnerMarginP10Low)), (Show-Pct ([decimal]100 * $outcome.OwnerMarginP10High)))
}

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
Write-Output "`nProbability check"
Write-Output ('Probability sum = {0}; difference from 1 = {1}' -f $probabilitySum, ($probabilitySum - [decimal]1))
