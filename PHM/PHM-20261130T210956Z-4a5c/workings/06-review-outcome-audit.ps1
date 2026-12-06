$ErrorActionPreference = 'Stop'

# Use the same reported inputs and published driver vectors. Rebuild the cash model below.
$refuteInputFile = Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1'
$modelReport = Join-Path $PSScriptRoot '..\03-model.md'
$refuteReport = Join-Path $PSScriptRoot '..\04-refute.md'
$compareReport = Join-Path $PSScriptRoot '..\05-compare.md'
$cashFlowTarget = [decimal]1000
$expectedCapitalReturns = @{ A = [decimal]0.12; B = [decimal]0.0934; C = [decimal]0.0934 }
$holdPeriod = @{ A = 5; B = 7; C = 9 }
$rateStep = [decimal]0.01
$probabilityTolerance = [decimal]0.000000001
$arithmeticTolerance = [decimal]0.000001
$culture = [System.Globalization.CultureInfo]::InvariantCulture

# A $121 payment after two years at 10% has a $100 present value.
$testAccumulation = [decimal]1
foreach ($year in 1..2) { $testAccumulation *= [decimal]1.10 }
if ([decimal]121 / $testAccumulation -ne [decimal]100) { throw 'Known discount check failed.' }

$refuteOutput = . $refuteInputFile
$auditShares = [decimal]184.086754 + [decimal]1.205
$auditRate = [decimal]0.0493 + [decimal]0.0441
$auditTrailing = @{}
foreach ($sourceLine in $actual) {
    $auditTrailing[$sourceLine.Line] = [decimal]$sourceLine.FY25 - [decimal]$sourceLine.Interim25 + [decimal]$sourceLine.Interim26
}
$auditTrailing.OperatingProxy = $auditTrailing.Sales - $auditTrailing.HomeCosts - $auditTrailing.OtherHomeCosts - $auditTrailing.MortgageSegmentExpenses - $auditTrailing.Sga
$auditTrailing.WorkingCapital = $auditTrailing.InventoryUse + $auditTrailing.OtherAssetUse + $auditTrailing.OperatingLiabilityUse + $auditTrailing.MortgageUse
$auditTrailing.AdjustedPretax = $auditTrailing.Pretax - $auditTrailing.InsuranceRelease - $auditTrailing.ManufacturingGain + $auditTrailing.GoodwillWriteDown + $auditTrailing.PropertyWriteDown + $auditTrailing.DebtRetirementLoss
foreach ($inputLine in $auditTrailing.Keys) {
    if ($baseline[$inputLine] -ne $auditTrailing[$inputLine]) { throw "Refute trailing mismatch: $inputLine." }
}

# September opening capital from book equity and net financing, then roll the October–November stub.
$capitalSeptember = $bookEquity + $debtOpen - $closingCash + $minimumCash + $octDividend
$auditL = $debtOpen / $capitalSeptember
$q4HomeSales = $quarterCloses * $quarterPrice
$q4FinanceRevenue = $q4HomeSales * ($quarterFinanced * $quarterCapture * $loanToPrice * $quarterYield + $quarterFee)
$q4Revenue = $q4HomeSales * (1 + $otherRevenueRate) + $q4FinanceRevenue
$q4OperatingIncome = $q4HomeSales * ($homeMargin - $quarterSga - $quarterLoss + $otherRevenueRate * $otherProfitRate) + $q4FinanceRevenue * $quarterFinancialMargin + $jvStart * $jvYield / [decimal]4
$priorPeriodIncome = ($q4OperatingIncome * $preValuationFraction - $debtOpen * $debtCost / [decimal]6) * (1 - $tax)
$priorPeriodRevenue = $q4Revenue * $preValuationFraction
$priorPeriodDa = $priorPeriodRevenue * [decimal]0.0071
$priorPeriodCapex = $priorPeriodRevenue * [decimal]0.0070
$priorPeriodSbc = $priorPeriodRevenue * $sbcRatio
$interimCfo = [decimal]($actual | Where-Object Line -eq Cfo).Interim26
$priorPeriodCfo = ($cashFlowTarget - $interimCfo) * $preValuationFraction
$priorPeriodWc = $priorPeriodIncome + $priorPeriodDa + $priorPeriodSbc - $priorPeriodCfo
$auditCash = $closingCash + $priorPeriodCfo - $priorPeriodCapex - $preValuationJvNet - $repurchaseCash - $octDividend - $minimumCash
$auditOpeningPpe = $ppeStart + $priorPeriodCapex - $priorPeriodDa
$auditOpeningJv = $jvStart + $preValuationJvNet
$auditOpeningWc = $capitalSeptember - $ppeStart - $jvStart + $priorPeriodWc
$auditOpeningEquity = $auditOpeningWc + $auditOpeningPpe + $auditOpeningJv - $debtOpen
if ([math]::Abs($auditCash - $excessCash) -gt $arithmeticTolerance) { throw 'Opening excess cash differs from Refute.' }

# Allocate guided Q4 closings using an average of the prior Q4 and current nine-month unit mixes.
$priorQ4Closings = [decimal]0
$latestYtdClosings = [decimal]0
foreach ($region in $regions) {
    $priorQ4Closings += [decimal]$region.LastYear - [decimal]$region.LastNine
    $latestYtdClosings += [decimal]$region.RecentUnits
}
$allocations = foreach ($region in $regions) {
    $historicalShare = ([decimal]$region.LastYear - [decimal]$region.LastNine) / $priorQ4Closings
    $recentShare = [decimal]$region.RecentUnits / $latestYtdClosings
    $q4Units = $quarterCloses * ($historicalShare + $recentShare) / [decimal]2
    [pscustomobject]@{ Units = $q4Units; RawSales = $q4Units * [decimal]$region.QuarterRevenue / [decimal]$region.QuarterUnits }
}
$rawSalesTotal = [decimal]0
foreach ($piece in $allocations) { $rawSalesTotal += $piece.RawSales }

function Read-DriverVector([string]$Values, [decimal]$Unit) {
    foreach ($part in ($Values.Trim() -split '\s+')) { [decimal]::Parse($part, $culture) / $Unit }
}

function New-ReviewPeriods($Case, $InputDrivers) {
    $volumeSequence = @(Read-DriverVector $InputDrivers.Vol 100)
    $priceSequence = @(Read-DriverVector $InputDrivers.ASP 100)
    $firstVolume = @(Read-DriverVector $Case.FirstUnits 100)
    $firstPrice = @(Read-DriverVector $Case.FirstASP 100)
    $regionalVolume = @(Read-DriverVector $Case.GeoUnits 10000)
    $regionalPrice = @(Read-DriverVector $Case.GeoASP 10000)
    $priceBridge = @(Read-DriverVector $InputDrivers.PriceBridge 10000)
    $buildBridge = @(Read-DriverVector $InputDrivers.BuildBridge 10000)
    $landBridge = @(Read-DriverVector $InputDrivers.LandBridge 10000)
    $sellingRatio = @(Read-DriverVector $InputDrivers.Sga 10000)
    $optionRatio = @(Read-DriverVector $InputDrivers.OptionLoss 10000)
    $capexRatio = @(Read-DriverVector $InputDrivers.Capex 10000)
    $daRatio = @(Read-DriverVector $InputDrivers.DA 10000)
    $inventoryRatio = @(Read-DriverVector $InputDrivers.Inv 100)
    $otherRatio = @(Read-DriverVector $InputDrivers.Other 100)
    $jvRatio = @(Read-DriverVector $InputDrivers.JV 100)
    $units = [decimal[]]::new($regions.Count)
    $price = [decimal[]]::new($regions.Count)
    $previousJv = $auditOpeningJv
    $deferredTaxAsset = $dtaStart
    for ($year = 0; $year -lt 10; $year++) {
        $homes = [decimal]0
        $homeRevenue = [decimal]0
        for ($index = 0; $index -lt $regions.Count; $index++) {
            if ($year -eq 0) {
                $region = $regions[$index]
                $q4Units = $allocations[$index].Units
                $q4Sales = $q4HomeSales * $allocations[$index].RawSales / $rawSalesTotal
                $fyUnits = [decimal]$region.RecentUnits + $q4Units
                $janNovUnits = $fyUnits * $nextFiscalJanNov * (1 + $firstVolume[$index])
                $janNovPrice = ([decimal]$region.RecentRevenue + $q4Sales) / $fyUnits * (1 + $firstPrice[$index])
                $decemberWeight = 1 - $preValuationFraction
                $units[$index] = $janNovUnits + $q4Units * $decemberWeight
                $price[$index] = ($janNovUnits * $janNovPrice + $q4Sales * $decemberWeight) / $units[$index]
            } else {
                $step = $year - 1
                $units[$index] *= 1 + $volumeSequence[$step] + $regionalVolume[$index] * $geoTaper[$step]
                $price[$index] *= 1 + $priceSequence[$step] + $regionalPrice[$index] * $geoTaper[$step]
            }
            $homes += $units[$index]
            $homeRevenue += $units[$index] * $price[$index]
        }
        $decemberSales = [decimal]0
        if ($year -eq 0) { $decemberSales = $q4HomeSales * (1 - $preValuationFraction) }
        $scenarioSales = $homeRevenue - $decemberSales
        $decemberLoans = $decemberSales * $loanToPrice * $quarterFinanced * $quarterCapture
        $caseLoans = $scenarioSales * $loanToPrice * [decimal]$Case.Financed * [decimal]$Case.Capture
        $decemberFinancialSales = $decemberLoans * $quarterYield + $decemberSales * $quarterFee
        $caseFinancialSales = $caseLoans * [decimal]$Case.LoanYield + $scenarioSales * [decimal]$Case.Fee
        $otherSales = $homeRevenue * $otherRevenueRate
        $revenue = $homeRevenue + $otherSales + $decemberFinancialSales + $caseFinancialSales
        $homeOperatingContribution = $homeMargin + $priceBridge[$year] + $buildBridge[$year] + $landBridge[$year] - $sellingRatio[$year] - $optionRatio[$year]
        $ebit = $scenarioSales * $homeOperatingContribution + $decemberSales * ($homeMargin - $quarterSga - $quarterLoss)
        $ebit += $otherSales * $otherProfitRate + $decemberFinancialSales * $quarterFinancialMargin + $caseFinancialSales * [decimal]$Case.FinanceMargin + $previousJv * $jvYield
        $deferredTaxAsset -= $stateTaxRelease[$year]
        $previousJv = $homeRevenue * $jvRatio[$year]
        [pscustomobject]@{
            Homes = $homes; Revenue = $revenue; HomeSales = $homeRevenue; EBIT = $ebit
            JV = $previousJv; DTA = $deferredTaxAsset; Loans = $decemberLoans + $caseLoans
            CapexRatio = $capexRatio[$year]; DepreciationRatio = $daRatio[$year]
            NetHomeWcRatio = $restrictedRatio + $inventoryRatio[$year] + $otherRatio[$year]
        }
    }
}

function Measure-ReviewDcf {
    param(
        $Periods, [decimal]$Discount, [decimal]$Growth, [decimal]$CapitalReturn,
        [ValidateSet('Normal','RepayOnly','Fixed')][string]$Financing = 'Normal', [int]$Hold = 0
    )
    $priorWorkingCapital = $auditOpeningWc
    $priorJv = $auditOpeningJv
    $netPpe = $auditOpeningPpe
    $debt = $debtOpen
    $equity = $auditOpeningEquity
    $accumulation = [decimal]1
    $pvExplicit = [decimal]0
    for ($i = 0; $i -lt $Periods.Count; $i++) {
        $period = $Periods[$i]
        $ratios = $period
        $ebit = $period.EBIT
        if ($Hold -gt 0 -and ($i + 1) -gt $Hold) {
            $ratios = $Periods[$Hold - 1]
            $ebit = $period.Revenue * ($ratios.EBIT / $ratios.Revenue)
        }
        $workingCapital = $period.Revenue * $cashRatio + $period.HomeSales * $ratios.NetHomeWcRatio + $period.Loans * $mortgageNetRatio + $period.DTA
        $netCapex = $period.Revenue * ($ratios.CapexRatio - $ratios.DepreciationRatio)
        $netInvestment = $netCapex + $workingCapital - $priorWorkingCapital + $period.JV - $priorJv
        $incrementalDebt = [math]::Max(-$debt, $netInvestment * $auditL)
        if ($Financing -eq 'RepayOnly') { $incrementalDebt = [math]::Min([decimal]0, $incrementalDebt) }
        if ($Financing -eq 'Fixed') { $incrementalDebt = [decimal]0 }
        $income = ($ebit - $debt * $debtCost) * (1 - $tax)
        $ownerCash = $income - $netInvestment + $incrementalDebt
        $debt += $incrementalDebt
        $equity += $income - $ownerCash
        $netPpe += $netCapex
        $priorWorkingCapital = $workingCapital
        $priorJv = $period.JV
        $assetGap = ($workingCapital + $netPpe + $period.JV) - ($debt + $equity)
        if ([math]::Abs($assetGap) -gt $arithmeticTolerance) { throw "Balance-sheet mismatch in period $($i + 1)." }
        $accumulation *= 1 + $Discount
        $pvExplicit += $ownerCash / $accumulation
        if ($i -eq 0) { $firstCash = $ownerCash; $firstDebtChange = $incrementalDebt }
        $lastEbit = $ebit
    }
    $nopat = $lastEbit * (1 - $tax) * (1 + $Growth)
    $terminalInvestment = $Growth * $nopat / $CapitalReturn
    $terminalIncome = $nopat - $debt * $debtCost * (1 - $tax)
    $terminalDebt = [decimal]0
    if ($Financing -eq 'Normal') { $terminalDebt = $auditL * $terminalInvestment }
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalDebt
    $terminalValue = $terminalCash / ($Discount - $Growth)
    $pvTerminal = $terminalValue / $accumulation
    $raw = ($pvExplicit + $pvTerminal + $auditCash) / $auditShares
    [pscustomobject]@{
        Price = [math]::Max([decimal]0, $raw); Raw = $raw; FirstCash = $firstCash
        FirstDebt = $firstDebtChange; ExplicitPv = $pvExplicit; TerminalPv = $pvTerminal
        Terminal = $terminalValue; Nopat = $nopat; TerminalInvestment = $terminalInvestment
        TerminalCash = $terminalCash
    }
}

function Get-OutcomeRows([string]$File) {
    foreach ($line in (Get-Content -LiteralPath $File -Encoding UTF8)) {
        if ($line -match '^\| ([A-D]) \| ([^|]+) \| ([0-9]+\.[0-9]+) \| \$([0-9]+\.[0-9]+) \|$') {
            [pscustomobject]@{ ID = $Matches[1]; Name = $Matches[2]; Probability = [decimal]$Matches[3]; Price = [decimal]$Matches[4] }
        }
    }
}

function Get-SensitivityRows([string]$File) {
    $rows = @{}
    foreach ($line in (Get-Content -LiteralPath $File -Encoding UTF8)) {
        if ($line -match '^\| ([ABC]) \| \$?([0-9]+\.[0-9]+) \| \$?([0-9]+\.[0-9]+) \| \$?([0-9]+\.[0-9]+) \| \$?([0-9]+\.[0-9]+) \|$') {
            $rows[$Matches[1]] = [decimal[]]@($Matches[2], $Matches[3], $Matches[4], $Matches[5])
        }
    }
    return $rows
}

function Test-ChangeLogRow([string]$File, [string]$Finding, [string]$ID, [decimal]$Probability, [decimal]$Old, [decimal]$New) {
    $line = @(Get-Content -LiteralPath $File -Encoding UTF8 | Where-Object { $_.StartsWith("| $Finding | $ID |") })
    if ($line.Count -ne 1) { throw "Missing or duplicate $Finding change log entry for $ID." }
    $numbers = [regex]::Matches($line[0], '\d+\.\d+')
    if ($numbers.Count -ne 4 -or [decimal]$numbers[0].Value -ne $Probability -or [decimal]$numbers[1].Value -ne $Probability -or [decimal]$numbers[2].Value -ne [math]::Round($Old, 2) -or [decimal]$numbers[3].Value -ne [math]::Round($New, 2)) {
        throw "Before and after mismatch in $Finding change log entry for $ID."
    }
}

$modelRows = @(Get-OutcomeRows $modelReport)
$refuteRows = @(Get-OutcomeRows $refuteReport)
$compareRows = @(Get-OutcomeRows $compareReport)
$modelSensitivity = Get-SensitivityRows $modelReport
$refuteSensitivity = Get-SensitivityRows $refuteReport
$compareSensitivity = Get-SensitivityRows $compareReport
$verified = @{}
foreach ($case in $drivers) {
    $id = $case.ID
    $inputs = $annual | Where-Object ID -eq $id
    $periods = @(New-ReviewPeriods $case $inputs)
    $growth = [decimal]$case.Growth
    $returnAtBase = $expectedCapitalReturns[$id]
    $base = Measure-ReviewDcf $periods $auditRate $growth $returnAtBase
    $rateDown = $auditRate - $rateStep
    $rateUp = $auditRate + $rateStep
    $returnDown = $rateDown
    $returnUp = $rateUp
    if ($case.Return) { $returnDown = $returnAtBase; $returnUp = $returnAtBase }
    $low = Measure-ReviewDcf $periods $rateDown $growth $returnDown
    $high = Measure-ReviewDcf $periods $rateUp $growth $returnUp
    $fixed = Measure-ReviewDcf $periods $auditRate $growth $returnAtBase -Financing Fixed
    $repay = Measure-ReviewDcf $periods $auditRate $growth $returnAtBase -Financing RepayOnly
    $oldHold = Measure-ReviewDcf $periods $auditRate $growth $returnAtBase -Hold 5
    $newHold = Measure-ReviewDcf $periods $auditRate $growth $returnAtBase -Hold $holdPeriod[$id]
    $oldChecks = @($low.Price, $high.Price, $fixed.Price, $oldHold.Price)
    $newChecks = @($low.Price, $high.Price, $repay.Price, $newHold.Price)
    foreach ($i in 0..3) {
        if ([math]::Round($oldChecks[$i], 2) -ne $modelSensitivity[$id][$i]) { throw "Original sensitivity mismatch for $id, column $i." }
        $cent = [math]::Round($newChecks[$i], 2)
        if ($cent -ne $refuteSensitivity[$id][$i] -or $cent -ne $compareSensitivity[$id][$i]) { throw "Corrected sensitivity mismatch for $id, column $i." }
    }
    $probability = [decimal]$case.Prob
    Test-ChangeLogRow $refuteReport R1 $id $probability $fixed.Price $repay.Price
    if ($id -ne 'A') { Test-ChangeLogRow $refuteReport R2 $id $probability $oldHold.Price $newHold.Price }
    if ($id -in 'A','B') { Test-ChangeLogRow $compareReport C1 $id $probability $base.Price $base.Price }
    $verified[$id] = [pscustomobject]@{ Probability = $probability; Price = $base.Price }
    '{0}: P1 homes {1:F3}, revenue {2:F3}, owner cash {3:F3}; P11 NOPAT {4:F3}, investment {5:F3}, owner cash {6:F3}; PV periods {7:F3}, TV {8:F3}, PV TV {9:F3}, price {10:F6}' -f $id,$periods[0].Homes,$periods[0].Revenue,$base.FirstCash,$base.Nopat,$base.TerminalInvestment,$base.TerminalCash,$base.ExplicitPv,$base.Terminal,$base.TerminalPv,$base.Price
    '{0}: repay-only P1 debt change {1:F3}, sensitivity {2:F6} -> {3:F6}; ratio hold P{4} sensitivity {5:F6} -> {6:F6}' -f $id,$repay.FirstDebt,$fixed.Price,$repay.Price,$holdPeriod[$id],$oldHold.Price,$newHold.Price
}

$recoveryAssets = $distressResidualCash + $restrictedCash + $houseAndLand * $distressInventoryRecovery + $loanAsset * $distressLoans - $warehouseDraw + $jvStart * $distressJv + $grossOther * $distressOther
$recoveryClaims = $payables + $buyerDeposits + ($accruals - $octDividend) + $landNote + $seniorFace + $windDown
$unflooredRecovery = ($recoveryAssets - $recoveryClaims) / $auditShares
$verified.D = [pscustomobject]@{ Probability = $probD; Price = [math]::Max([decimal]0, $unflooredRecovery) }
'D: recovery assets {0:F3}, claims {1:F3}, gross per share {2:F6}, floored price {3:F6}' -f $recoveryAssets,$recoveryClaims,$unflooredRecovery,$verified.D.Price

foreach ($report in @($modelRows, $refuteRows, $compareRows)) {
    if ($report.Count -ne 4 -or (@($report.ID | Sort-Object -Unique) -join '') -ne 'ABCD') { throw 'Outcome table does not contain exactly the four expected IDs.' }
    foreach ($entry in $report) {
        $check = $verified[$entry.ID]
        if ([string]::IsNullOrWhiteSpace($entry.Name) -or $entry.Probability -ne $check.Probability -or $entry.Price -ne [math]::Round($check.Price, 2)) { throw "Outcome table does not reconcile for $($entry.ID)." }
        if ($entry.Name -cne ($modelRows | Where-Object ID -eq $entry.ID).Name) { throw "Outcome name differs for $($entry.ID)." }
    }
}
$probabilitySum = [decimal]0
$weightedFromPrint = [decimal]0
$weightedFromCalculation = [decimal]0
$jsonObjects = foreach ($entry in $compareRows) {
    $probability = $entry.Probability
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($probability -le 0 -or $probability % $step -ne 0) { throw "Probability step fails for $($entry.ID)." }
    $probabilitySum += $probability
    $weightedFromPrint += $probability * $entry.Price
    $weightedFromCalculation += $probability * $verified[$entry.ID].Price
    $name = ConvertTo-Json -InputObject $entry.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$probability.ToString('F2', $culture),$entry.Price.ToString('F2', $culture)
}
if ([math]::Abs($probabilitySum - 1) -gt $probabilityTolerance) { throw 'Probabilities do not sum to 1.' }
$outputValue = [math]::Round($weightedFromPrint, 2)
if ($outputValue -ne [math]::Round($weightedFromCalculation, 2) -or [math]::Abs($weightedFromCalculation - $weighted) -gt $arithmeticTolerance) { throw 'Weighted value does not reconcile.' }
foreach ($reportFile in $modelReport, $refuteReport, $compareReport) {
    $weightedLine = Get-Content -LiteralPath $reportFile -Encoding UTF8 | Where-Object { $_ -match '^\| \| \*\*Probability-weighted (model )?value\*\*' }
    $weightMatch = [regex]::Match("$weightedLine", '\$([0-9]+\.[0-9]{2})\*\* \|$')
    if (-not $weightMatch.Success -or [decimal]$weightMatch.Groups[1].Value -ne $outputValue) { throw "Published weighted value does not reconcile in $reportFile." }
}

$candidate = "[`n" + ($jsonObjects -join ",`n") + "`n]"
$readBack = ConvertFrom-Json -InputObject $candidate
if ($readBack.Count -ne $compareRows.Count -or -not $candidate.StartsWith('[') -or -not $candidate.EndsWith(']')) { throw 'JSON must be a bare array.' }
for ($i = 0; $i -lt $compareRows.Count; $i++) {
    $item = $readBack[$i]
    $row = $compareRows[$i]
    if ((@($item.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $row.Name -or [decimal]$item.probability -ne $row.Probability -or [decimal]$item.fair_value -ne $row.Price) { throw "JSON mismatch for $($row.ID)." }
}
'Trailing: sales {0:F3}, EBIT {1:F3}, net income {2:F3}, working capital use {3:F3}, adjusted pretax {4:F3}' -f $auditTrailing.Sales,$auditTrailing.OperatingProxy,$auditTrailing.NetIncome,$auditTrailing.WorkingCapital,$auditTrailing.AdjustedPretax
'Opening: September operating capital {0:F3}, November operating capital {1:F3}, excess cash {2:F3}, December closings {3:F0}, December home sales {4:F3}' -f $capitalSeptember,($auditOpeningWc + $auditOpeningPpe + $auditOpeningJv),$auditCash,($quarterCloses * (1 - $preValuationFraction)),($q4HomeSales * (1 - $preValuationFraction))
'Weights {0:F9}; weighted from printed outcomes {1:F6}; weighted from rebuilt cash flows {2:F6}; delivery fair value {3:F2}' -f $probabilitySum,$weightedFromPrint,$weightedFromCalculation,$outputValue
$candidate
