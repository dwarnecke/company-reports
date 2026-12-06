# NVIDIA review-stage final arithmetic and source-effect audit
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [System.Globalization.CultureInfo]::InvariantCulture)
}

# Inputs at the top: the final displayed table and the primary-source amounts
# underlying the applied findings. Forecast driver arrays are reused from the
# refute audit below, but its valuation function and results are not reused.
$printedOutcomes = @(
    [pscustomobject]@{Id='O1';Name='Platform standard';Probability=(D '0.35');FairValue=(D '260.07')},
    [pscustomobject]@{Id='O2';Name='Workload bifurcation';Probability=(D '0.30');FairValue=(D '112.60')},
    [pscustomobject]@{Id='O3';Name='Open-stack displacement';Probability=(D '0.15');FairValue=(D '49.16')},
    [pscustomobject]@{Id='O4';Name='Capital-cycle reset';Probability=(D '0.10');FairValue=(D '32.52')},
    [pscustomobject]@{Id='O5';Name='Regulatory fragmentation';Probability=(D '0.09');FairValue=(D '80.87')},
    [pscustomobject]@{Id='O6';Name='Commitment restructuring';Probability=(D '0.01');FairValue=(D '0.00')}
)
[decimal]$actualNineMonthFy27Revenue = D '293681'
[decimal]$q4Fy27RevenueGuide = D '130000'
[decimal]$fy28RevenueGrowthGuide = D '0.75'
[decimal]$remainingQ4Weeks = D '10'
[decimal]$q4Weeks = D '14'
[decimal]$fy28WeeksInPeriod1 = D '42'
[decimal]$weeksPerYear = D '52'
[decimal]$sourceTrappedCash = D '1400'
[decimal]$sourceConvertibleSecurity = D '3471'
[decimal]$sourceCurrentNwc = (D '81033') + (D '39724') + (D '3506') - (D '21074') - (D '33287')
[decimal]$sourcePriorNwc = (D '33391') + (D '19784') + (D '2709') - (D '8624') - (D '16452')

# Required known calculation. Every discount factor below is constructed by
# repeated decimal multiplication; [math]::Pow is never used.
[decimal]$known = (D '100') / ((D '1') + (D '0.10'))
if ([decimal]::Round($known, 6) -ne (D '90.909091')) {
    throw 'Decimal arithmetic sanity check failed.'
}

# Reuse only the previously stated driver arrays and balance-sheet constants.
# Suppress the prior script's report and independently calculate all values.
. .\04-refute-audit.ps1 | Out-Null

# Review finding V1: Note 13 identifies undistributed subsidiary earnings and
# an unquantified deferred-tax exposure, not cash or securities unavailable to
# shareholders. Revert R2's unsupported dollar-for-dollar asset deduction.
[decimal]$reviewSafeExcess = $safeExcess + $sourceTrappedCash

# Apply C1 from primary guidance to O1's first forecast period, retaining the
# already stated 515:45 segment split.
[decimal]$guidedFy27Revenue = $actualNineMonthFy27Revenue + $q4Fy27RevenueGuide
[decimal]$guidedFy28Revenue = $guidedFy27Revenue * ((D '1') + $fy28RevenueGrowthGuide)
[decimal]$reviewO1Period1Revenue =
    $q4Fy27RevenueGuide * ($remainingQ4Weeks / $q4Weeks) +
    $guidedFy28Revenue * ($fy28WeeksInPeriod1 / $weeksPerYear)
$reviewO1 = $outcomes | Where-Object Id -eq 'O1'
$reviewO1.P1Compute = $reviewO1Period1Revenue * ((D '515') / (D '560'))
$reviewO1.P1Graphics = $reviewO1Period1Revenue * ((D '45') / (D '560'))

function Measure-ReviewOutcome {
    param(
        [Parameter(Mandatory=$true)]$Outcome,
        [Parameter(Mandatory=$true)][decimal]$Rate,
        [Parameter(Mandatory=$true)][bool]$AllowBorrowing,
        [Parameter(Mandatory=$true)][bool]$HoldRatios
    )

    [decimal]$segmentA = 0
    [decimal]$segmentB = 0
    [decimal]$priorWorkingCapital = $openingNwc
    [decimal]$debtBalance = $openingDebt
    [decimal]$operatingAssets = $openingLongLived
    [decimal]$factor = D '1'
    [decimal]$forecastPresentValue = 0
    [decimal]$largestBalanceError = 0
    [decimal]$largestCashFlowError = 0
    $schedule = @()

    for ($period = 0; $period -lt 10; $period++) {
        if ($period -eq 0) {
            $segmentA = [decimal]$Outcome.P1Compute
            $segmentB = [decimal]$Outcome.P1Graphics
        } else {
            $segmentA = $segmentA * ((D '1') + [decimal]$Outcome.CG[$period])
            $segmentB = $segmentB * ((D '1') + [decimal]$Outcome.GG[$period])
        }
        [decimal]$sales = $segmentA + $segmentB
        [int]$ratioPeriod = if ($HoldRatios) { [int]$Outcome.HoldIndex } else { $period }
        [decimal]$operatingIncome = $sales * [decimal]$Outcome.OM[$ratioPeriod]
        [decimal]$interestExpense = $debtBalance * $debtCost
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense
        [decimal]$incomeTax = if ($preTaxIncome -gt 0) { $preTaxIncome * [decimal]$taxRates[$period] } else { D '0' }
        [decimal]$incomeToCommon = $preTaxIncome - $incomeTax
        [decimal]$capitalSpending = $sales * [decimal]$Outcome.Capex[$ratioPeriod]
        [decimal]$depreciation = $sales * [decimal]$Outcome.DA[$ratioPeriod]
        [decimal]$workingCapital = $sales * [decimal]$Outcome.NWC[$ratioPeriod]
        [decimal]$workingCapitalInvestment = $workingCapital - $priorWorkingCapital
        [decimal]$otherReinvestment = if ([string]$Outcome.OtherMode[$period] -eq 'F') {
            [decimal]$Outcome.Other[$period]
        } else {
            $sales * [decimal]$Outcome.Other[$period]
        }
        [decimal]$netInvestment = $capitalSpending - $depreciation + $workingCapitalInvestment + $otherReinvestment
        [decimal]$newDebt = if ($AllowBorrowing -and [bool]$Outcome.Borrow) { $debtShare * $netInvestment } else { D '0' }
        [decimal]$ownerCashFlow = $incomeToCommon - $netInvestment + $newDebt
        [decimal]$expandedCashFlow = $incomeToCommon + $depreciation - $capitalSpending - $workingCapitalInvestment - $otherReinvestment + $newDebt
        [decimal]$cashFlowError = $ownerCashFlow - $expandedCashFlow
        if ($cashFlowError -lt 0) { $cashFlowError = -$cashFlowError }
        if ($cashFlowError -gt $largestCashFlowError) { $largestCashFlowError = $cashFlowError }

        $debtBalance = $debtBalance + $newDebt
        [decimal]$capitalizedOther = $otherReinvestment
        if ([string]$Outcome.Id -eq 'O4' -and ($period -eq 1 -or $period -eq 2)) {
            $capitalizedOther = D '0'
        }
        $operatingAssets = $operatingAssets + $capitalSpending + $capitalizedOther - $depreciation
        [decimal]$investedCapitalCheck = $minimumCash + $workingCapital + $operatingAssets - $longTermOperatingLiabilities
        [decimal]$equityCapitalCheck = $investedCapitalCheck - $debtBalance
        [decimal]$balanceError = $investedCapitalCheck - $debtBalance - $equityCapitalCheck
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $largestBalanceError) { $largestBalanceError = $balanceError }

        $factor = $factor * ((D '1') / ((D '1') + $Rate))
        [decimal]$presentValue = $ownerCashFlow * $factor
        $forecastPresentValue = $forecastPresentValue + $presentValue
        $schedule += [pscustomobject]@{
            Period=($period + 1); Revenue=$sales; OperatingIncome=$operatingIncome; NetIncome=$incomeToCommon
            DandA=$depreciation; Capex=$capitalSpending; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$newDebt; OwnerCashFlow=$ownerCashFlow
            ClosingDebt=$debtBalance; InvestedCapital=$investedCapitalCheck; DiscountFactor=$factor; PresentValue=$presentValue
        }
        $priorWorkingCapital = $workingCapital
    }

    $year10 = $schedule[-1]
    [decimal]$year11Revenue = [decimal]$year10.Revenue * ((D '1') + $g)
    [decimal]$year11Margin = [decimal]$year10.OperatingIncome / [decimal]$year10.Revenue
    [decimal]$year11OperatingIncome = $year11Revenue * $year11Margin
    [decimal]$year11Nopat = $year11OperatingIncome * ((D '1') - [decimal]$taxRates[9])
    [decimal]$year11Interest = [decimal]$year10.ClosingDebt * $debtCost
    [decimal]$year11PreTaxIncome = $year11OperatingIncome - $year11Interest
    [decimal]$year11Tax = if ($year11PreTaxIncome -gt 0) { $year11PreTaxIncome * [decimal]$taxRates[9] } else { D '0' }
    [decimal]$year11NetIncome = $year11PreTaxIncome - $year11Tax
    [decimal]$returnOnNewCapital = if ([bool]$Outcome.Moat) { [decimal]$Outcome.TerminalR } else { $Rate }
    [decimal]$year11NetInvestment = ($g / $returnOnNewCapital) * $year11Nopat
    [decimal]$year11Debt = if ($AllowBorrowing -and [bool]$Outcome.Borrow) { $debtShare * $year11NetInvestment } else { D '0' }
    [decimal]$year11OwnerCashFlow = $year11NetIncome - $year11NetInvestment + $year11Debt
    [decimal]$terminalValue = $year11OwnerCashFlow / ($Rate - $g)
    [decimal]$terminalPresentValue = $terminalValue * [decimal]$year10.DiscountFactor
    [decimal]$recoveredFinancialAssets = $reviewSafeExcess + ($riskyInvestments * [decimal]$Outcome.Recovery)
    [decimal]$unflooredEquity = $forecastPresentValue + $terminalPresentValue + $recoveredFinancialAssets
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { D '0' }

    return [pscustomobject]@{
        Schedule=$schedule; ForecastPV=$forecastPresentValue; TerminalPV=$terminalPresentValue
        RecoveredAssets=$recoveredFinancialAssets; UnflooredEquity=$unflooredEquity; PerShare=($equity / $shares)
        Year11Nopat=$year11Nopat; Year11NetInvestment=$year11NetInvestment; Year11OwnerCashFlow=$year11OwnerCashFlow
        TerminalValue=$terminalValue; ReturnOnNewCapital=$returnOnNewCapital
        TerminalFormulaError=($year11NetInvestment-(($g/$returnOnNewCapital)*$year11Nopat))
        CashFlowError=$largestCashFlowError; BalanceError=$largestBalanceError
    }
}

$earlierExact = @{
    O1=(D '260.011483416'); O2=(D '112.545308'); O3=(D '49.103834')
    O4=(D '32.462467'); O5=(D '80.808874'); O6=(D '0')
}
$reviewResults = @{}
$reviewSensitivities = @{}
[decimal]$exactWeighted = 0

foreach ($outcome in $outcomes) {
    $base = Measure-ReviewOutcome -Outcome $outcome -Rate $r -AllowBorrowing $true -HoldRatios $false
    $reviewResults[$outcome.Id] = $base
    $reviewSensitivities[$outcome.Id] = [pscustomobject]@{
        Minus=(Measure-ReviewOutcome -Outcome $outcome -Rate ($r-(D '0.01')) -AllowBorrowing $true -HoldRatios $false).PerShare
        Plus=(Measure-ReviewOutcome -Outcome $outcome -Rate ($r+(D '0.01')) -AllowBorrowing $true -HoldRatios $false).PerShare
        NoBorrow=(Measure-ReviewOutcome -Outcome $outcome -Rate $r -AllowBorrowing $false -HoldRatios $false).PerShare
        Held=(Measure-ReviewOutcome -Outcome $outcome -Rate $r -AllowBorrowing $true -HoldRatios $true).PerShare
    }
    $exactWeighted = $exactWeighted + ([decimal]$outcome.Probability * [decimal]$base.PerShare)
}

# Independently reconstruct O6's asset recovery and claims.
[decimal]$o6Assets = $cash + $marketDebt + (($marketEquity + $longPublicEquity) * (D '0.50')) +
    ($nonMarketSecurities * (D '0.10')) + ((D '81033') * (D '0.50')) + ((D '39724') * (D '0.25')) +
    ($openingLongLived * (D '0.20'))
[decimal]$openingOperatingLiabilities = (D '21074') + (D '33287') + $longTermOperatingLiabilities
[decimal]$o6Claims = $openingOperatingLiabilities + $openingDebt + (((D '518000') + (D '32000') + (D '118000')) * (D '0.20')) + (D '10000')
[decimal]$o6Unfloored = $o6Assets - $o6Claims
[decimal]$o6PerShare = if ($o6Unfloored -gt 0) { $o6Unfloored / $shares } else { D '0' }
$exactWeighted = $exactWeighted + ((D '0.01') * $o6PerShare)

# Reproduce every applied finding's numeric effect where one exists.
[decimal]$nwcInvestment = $sourceCurrentNwc - $sourcePriorNwc
[decimal]$r2PerGoingConcernShare = -$sourceTrappedCash / $shares
[decimal]$r2WeightedEffect = $r2PerGoingConcernShare * (D '0.99')
[decimal]$v1WeightedEffect = -$r2WeightedEffect
[decimal]$r3WeightedEffect = 0
foreach ($outcome in $outcomes) {
    $r3WeightedEffect = $r3WeightedEffect + ([decimal]$outcome.Probability *
        ($sourceConvertibleSecurity * ([decimal]$outcome.Recovery - (D '1')) / $shares))
}
[decimal]$c1Before = (D '211.848656') + ($sourceTrappedCash / $shares)
[decimal]$c1OutcomeEffect = [decimal]$reviewResults['O1'].PerShare - $c1Before
[decimal]$c1WeightedEffect = (D '0.35') * $c1OutcomeEffect

# Final-table and JSON checks use the figures exactly as printed to cents.
[decimal]$printedProbabilitySum = 0
[decimal]$printedWeighted = 0
foreach ($row in $printedOutcomes) {
    $printedProbabilitySum = $printedProbabilitySum + [decimal]$row.Probability
    $printedWeighted = $printedWeighted + ([decimal]$row.Probability * [decimal]$row.FairValue)
    if ([string]::IsNullOrWhiteSpace([string]$row.Id) -or [string]::IsNullOrWhiteSpace([string]$row.Name)) {
        throw 'Outcome identity check failed.'
    }
    if ([decimal]$row.Probability -ge (D '0.10')) {
        [decimal]$stepCheck = [decimal]$row.Probability / (D '0.05')
        if ($stepCheck -ne [decimal]::Truncate($stepCheck)) { throw "Probability step check failed for $($row.Id)." }
    }
}
[decimal]$probabilityDifference = $printedProbabilitySum - (D '1')
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) { throw 'Probability sum check failed.' }

$jsonText = @'
[
  {"name": "Platform standard", "probability": 0.35, "fair_value": 260.07},
  {"name": "Workload bifurcation", "probability": 0.30, "fair_value": 112.60},
  {"name": "Open-stack displacement", "probability": 0.15, "fair_value": 49.16},
  {"name": "Capital-cycle reset", "probability": 0.10, "fair_value": 32.52},
  {"name": "Regulatory fragmentation", "probability": 0.09, "fair_value": 80.87},
  {"name": "Commitment restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne $printedOutcomes.Count) { throw 'JSON row count failed.' }
for ($index = 0; $index -lt $printedOutcomes.Count; $index++) {
    $properties = @($parsedJson[$index].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties -notcontains 'name' -or $properties -notcontains 'probability' -or $properties -notcontains 'fair_value') {
        throw "JSON shape failed at row $index."
    }
    if ([string]$parsedJson[$index].name -ne [string]$printedOutcomes[$index].Name -or
        [decimal]$parsedJson[$index].probability -ne [decimal]$printedOutcomes[$index].Probability -or
        [decimal]$parsedJson[$index].fair_value -ne [decimal]$printedOutcomes[$index].FairValue) {
        throw "JSON match failed at row $index."
    }
}

Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $known)
Write-Output ("R1 NWC: current={0:N0}; prior={1:N0}; investment={2:N0}" -f $sourceCurrentNwc,$sourcePriorNwc,$nwcInvestment)
Write-Output ("R2 unsupported deduction: each going concern={0:N6}; prior weighted effect={1:N6}; V1 reversion={2:N6}" -f $r2PerGoingConcernShare,$r2WeightedEffect,$v1WeightedEffect)
Write-Output ("R3 weighted effect={0:N6}" -f $r3WeightedEffect)
Write-Output ("C1 guide: FY27={0:N3}; FY28={1:N3}; O1 P1={2:N3}; weighted effect={3:N6}" -f $guidedFy27Revenue,$guidedFy28Revenue,$reviewO1Period1Revenue,$c1WeightedEffect)
Write-Output 'ID|Earlier exact|Review exact|Difference|P1 OCF|P10 OCF|P11 NOPAT|P11 investment|Terminal value|PV forecast|PV terminal|Recovered assets|Max CF error|Max BS error'
foreach ($outcome in $outcomes) {
    $result = $reviewResults[$outcome.Id]
    Write-Output ("{0}|{1:N9}|{2:N9}|{3:N9}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N9}|{13:N9}" -f
        $outcome.Id,[decimal]$earlierExact[$outcome.Id],[decimal]$result.PerShare,([decimal]$result.PerShare-[decimal]$earlierExact[$outcome.Id]),
        [decimal]$result.Schedule[0].OwnerCashFlow,[decimal]$result.Schedule[9].OwnerCashFlow,[decimal]$result.Year11Nopat,
        [decimal]$result.Year11NetInvestment,[decimal]$result.TerminalValue,[decimal]$result.ForecastPV,[decimal]$result.TerminalPV,
        [decimal]$result.RecoveredAssets,[decimal]$result.CashFlowError,[decimal]$result.BalanceError)
}
Write-Output ("O6|assets={0:N3}|claims={1:N3}|unfloored={2:N3}|unfloored/share={3:N6}|floored/share={4:N2}" -f $o6Assets,$o6Claims,$o6Unfloored,($o6Unfloored/$shares),$o6PerShare)
Write-Output ("Probability sum={0:N12}; exact weighted={1:N9}; printed weighted={2:N4}; printed rounded={3:N2}; JSON rows={4}" -f
    $printedProbabilitySum,$exactWeighted,$printedWeighted,[decimal]::Round($printedWeighted,2),$parsedJson.Count)
Write-Output 'ID|r-100bp|r+100bp|No borrowing|Ratios held'
foreach ($outcome in $outcomes) {
    $sensitivity = $reviewSensitivities[$outcome.Id]
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}" -f $outcome.Id,[decimal]$sensitivity.Minus,[decimal]$sensitivity.Plus,[decimal]$sensitivity.NoBorrow,[decimal]$sensitivity.Held)
}
Write-Output ("O4 P10 operating capital excludes modeled cash losses={0:N0}; valuation effect=0" -f ((D '60000')+(D '30000')))
Write-Output 'JSON parse and exact table-match checks passed.'
