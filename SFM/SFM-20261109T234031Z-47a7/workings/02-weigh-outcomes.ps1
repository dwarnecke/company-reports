# Sprouts Farmers Market (SFM) weigh-stage calculations and partition checks
# Monetary inputs are USD millions. This file deliberately stops before DCF valuation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known decimal-arithmetic check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Research-stage baseline.
$valuationDate = [datetime]'2026-11-09'
$ttmRevenue = [decimal]9108.394
$ttmNetIncome = [decimal]496.165
$ttmDandA = [decimal]179.390
$ttmCapex = [decimal]356.396
$ttmWorkingCapitalInvestment = [decimal]48.000
$ttmNetBorrowing = [decimal]-0.822
$ttmOwnerCash = $ttmNetIncome + $ttmDandA - $ttmCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing

# Guidance progression and unit-growth evidence from the 2026 company releases.
$q1EbitGuideMidpoint = ([decimal]675 + [decimal]695) / [decimal]2
$q2EbitGuideMidpoint = ([decimal]675 + [decimal]685) / [decimal]2
$q3EbitGuide = [decimal]605
$q2ToQ3EbitReduction = $q2EbitGuideMidpoint - $q3EbitGuide
$q1ToQ3EbitReduction = $q1EbitGuideMidpoint - $q3EbitGuide
$yearEnd2025Stores = [decimal]477
$plannedNetOpenings2026 = [decimal]42
$planned2026UnitGrowth = $plannedNetOpenings2026 / $yearEnd2025Stores
$q3NewStoreSales = [decimal]128.8
$q3TotalSalesIncrease = [decimal]104.290
$ytdNewStoreSales = [decimal]403.6
$ytdTotalSalesIncrease = [decimal]302.235
$partitionBaselineStores = [decimal]504
$materialClosureThreshold = [math]::Ceiling([double]($partitionBaselineStores * [decimal]0.10))

# Historic operating owner cash before net borrowing. Working-capital investment is
# positive for a cash use and negative for a cash release. Historic finance-lease
# repayments are omitted here because the annual comparison is only a calibration.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]6099.869; NetIncome=[decimal]244.157; DandA=[decimal]125.541; Capex=[decimal]102.378; WCInvestment=[decimal]13.2 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]6404.223; NetIncome=[decimal]261.164; DandA=[decimal]127.067; Capex=[decimal]124.010; WCInvestment=[decimal]28.6 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6837.384; NetIncome=[decimal]258.856; DandA=[decimal]137.811; Capex=[decimal]225.310; WCInvestment=[decimal]-31.4 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]7719.290; NetIncome=[decimal]380.601; DandA=[decimal]140.164; Capex=[decimal]230.375; WCInvestment=[decimal]-112.3 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]8806.159; NetIncome=[decimal]523.670; DandA=[decimal]157.722; Capex=[decimal]248.267; WCInvestment=[decimal]-14.6 }
)

# Subjective unconditional probabilities, chosen from the evidence rather than rescaled.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Engagement flywheel'; Probability=[decimal]0.20; OwnerCashMarginP5Low=[decimal]0.045; OwnerCashMarginP5High=[decimal]0.055; OwnerCashMarginP10Low=[decimal]0.050; OwnerCashMarginP10High=[decimal]0.060 },
    [pscustomobject]@{ ID='O2'; Name='Price-led repair'; Probability=[decimal]0.50; OwnerCashMarginP5Low=[decimal]0.035; OwnerCashMarginP5High=[decimal]0.045; OwnerCashMarginP10Low=[decimal]0.035; OwnerCashMarginP10High=[decimal]0.045 },
    [pscustomobject]@{ ID='O3'; Name='Expansion retrenchment'; Probability=[decimal]0.28; OwnerCashMarginP5Low=[decimal]0.000; OwnerCashMarginP5High=[decimal]0.020; OwnerCashMarginP10Low=[decimal]0.000; OwnerCashMarginP10High=[decimal]0.020 },
    [pscustomobject]@{ ID='O4'; Name='Financing failure'; Probability=[decimal]0.02; OwnerCashMarginP5Low=[decimal]-0.100; OwnerCashMarginP5High=[decimal]0.000; OwnerCashMarginP10Low=[decimal]-0.100; OwnerCashMarginP10High=[decimal]0.000 }
)

function Pct([decimal]$value) { return [decimal]100 * $value }

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$tolerance = [decimal]0.000000001
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$tolerance) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

# Mechanical partition proof. The predicates are evaluated in this order at P10
# using observations collected at every period end:
# 1. financing failure; 2. operating retrenchment; 3. flywheel; 4. residual repair.
function Assign-Outcome([bool]$FinancingFailure, [bool]$Retrenchment, [bool]$Flywheel) {
    if ($FinancingFailure) { return 'O4' }
    if ($Retrenchment) { return 'O3' }
    if ($Flywheel) { return 'O1' }
    return 'O2'
}

# Enumerate every Boolean combination and verify exactly one result is returned.
$partitionRows = @()
foreach ($failure in @($false,$true)) {
    foreach ($retrenchment in @($false,$true)) {
        foreach ($flywheel in @($false,$true)) {
            $assigned = Assign-Outcome $failure $retrenchment $flywheel
            if ($assigned -notin @('O1','O2','O3','O4')) { throw 'Partition returned no valid outcome' }
            $partitionRows += [pscustomobject]@{
                FinancingFailure=$failure
                Retrenchment=$retrenchment
                Flywheel=$flywheel
                Assigned=$assigned
            }
        }
    }
}

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output ""
Write-Output "Research baseline owner cash flow"
"TTM owner cash: {0:N3}" -f $ttmOwnerCash
"TTM owner-cash margin: {0:N3}%" -f (Pct ($ttmOwnerCash / $ttmRevenue))

Write-Output ""
Write-Output "2026 guidance and unit-growth diagnostics"
"Q1 EBIT guidance midpoint {0:N1}; Q2 midpoint {1:N1}; Q3 guidance {2:N1}" -f $q1EbitGuideMidpoint,$q2EbitGuideMidpoint,$q3EbitGuide
"Q2-to-Q3 EBIT guide reduction: {0:N1}; Q1-to-Q3 reduction: {1:N1}" -f $q2ToQ3EbitReduction,$q1ToQ3EbitReduction
"Planned 2026 net unit growth: {0:N3}% ({1:N0} net openings / {2:N0} year-end 2025 stores)" -f (Pct $planned2026UnitGrowth),$plannedNetOpenings2026,$yearEnd2025Stores
"Q3 new-store sales / total sales increase: {0:N1}%" -f (Pct ($q3NewStoreSales / $q3TotalSalesIncrease))
"YTD new-store sales / total sales increase: {0:N1}%" -f (Pct ($ytdNewStoreSales / $ytdTotalSalesIncrease))
"Ten-percent cumulative closure/impairment threshold: {0:N0} stores (10% of {1:N0}, rounded up)" -f $materialClosureThreshold,$partitionBaselineStores

Write-Output ""
Write-Output "Historic owner-cash calibration before net borrowing"
$history | ForEach-Object {
    $ownerCash = $_.NetIncome + $_.DandA - $_.Capex - $_.WCInvestment
    [pscustomobject]@{
        Year=$_.Year
        OwnerCash_m=[math]::Round($ownerCash,3)
        OwnerCashMargin_pct=[math]::Round([double](Pct ($ownerCash / $_.Revenue)),3)
    }
} | Format-Table -AutoSize

Write-Output "Outcome probabilities and owner-cash-margin sizing"
$outcomes | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID
        Name=$_.Name
        Probability=[math]::Round([double]$_.Probability,2)
        P5_OCF_Margin=("{0:N1}% to {1:N1}%" -f (Pct $_.OwnerCashMarginP5Low),(Pct $_.OwnerCashMarginP5High))
        P10_OCF_Margin=("{0:N1}% to {1:N1}%" -f (Pct $_.OwnerCashMarginP10Low),(Pct $_.OwnerCashMarginP10High))
    }
} | Format-Table -AutoSize
"Probability sum: {0:N9}" -f $probabilitySum

Write-Output ""
Write-Output "Twelve-month period ends from the valuation date"
1..10 | ForEach-Object {
    [pscustomobject]@{
        Period=('P' + $_)
        Start=$valuationDate.AddYears($_-1).ToString('yyyy-MM-dd')
        End=$valuationDate.AddYears($_).ToString('yyyy-MM-dd')
    }
} | Format-Table -AutoSize

Write-Output "Partition truth table (precedence makes overlapping raw signals exclusive)"
$partitionRows | Format-Table -AutoSize
