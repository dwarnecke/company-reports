$ErrorActionPreference = 'Stop'

# SPCX stage 6 final review.
# Units are USD billions except per-share amounts, ratios, and operating drivers.
# Stage 3 supplies only the registered raw drivers and constants. All schedules,
# discount factors, terminal values, corrections, and integrity checks are rebuilt here.

$decimalControl = [decimal]10 / [decimal]4
if ($decimalControl -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }
Write-Output ("DECIMAL CONTROL|10 / 4={0}" -f $decimalControl)

. .\03-model-dcf.ps1 | Out-Null

function Review-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($j = 1; $j -le $period; $j++) {
        $factor = $factor * ([decimal]1 + $rate)
    }
    return $factor
}

function Review-Outcome {
    param(
        $InputOutcome,
        [decimal]$InputL,
        [decimal]$InputExcessAssets,
        [bool]$ApplyComputeTerminalCorrection
    )

    $rows = @()
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $periodCount = if ($InputOutcome.EventPeriod -gt 0) { $InputOutcome.EventPeriod } else { 10 }
    $maximumIdentityError = [decimal]0

    for ($i = 0; $i -lt $periodCount; $i++) {
        $spaceRevenue = $InputOutcome.Launches[$i] * $InputOutcome.RevenuePerLaunch[$i] + $InputOutcome.OtherSpace[$i]
        $connectivityRevenue = $InputOutcome.Subscribers[$i] * $InputOutcome.Arpu[$i] * [decimal]12 / [decimal]1000 + $InputOutcome.EnterpriseConnectivity[$i]
        $computeRevenue = $InputOutcome.AverageGw[$i] * $InputOutcome.RevenuePerGw[$i]
        $siRevenue = $computeRevenue + $InputOutcome.Applications[$i]
        $revenue = $spaceRevenue + $connectivityRevenue + $siRevenue
        $operatingIncome = $spaceRevenue * $InputOutcome.SpaceMargin[$i] +
            $connectivityRevenue * $InputOutcome.ConnectivityMargin[$i] +
            $siRevenue * $InputOutcome.SiMargin[$i]
        $interest = $debt * $InputOutcome.InterestRate[$i]
        $pretaxIncome = $operatingIncome - $interest
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $InputOutcome.TaxRate[$i] } else { [decimal]0 }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $InputOutcome.DaRatio[$i]
        $capex = $revenue * $InputOutcome.CapexRatio[$i]
        $workingCapitalInvestment = $revenue * $InputOutcome.WcRatio[$i]
        $otherReinvestment = $InputOutcome.OtherReinvestment[$i]
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $lenderShare = if ($InputOutcome.Id -eq 'O5' -and $i -ge 2) { [decimal]0 } else { $InputL }
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $discountFactor = Review-DiscountFactor $r ($i + 1)

        $openingDebtForPeriod = $debt
        $openingIcForPeriod = $investedCapital
        $debt = $debt + $netBorrowing
        $investedCapital = $investedCapital + $netInvestment
        $identityChecks = @(
            ($debt - $openingDebtForPeriod - $netBorrowing)
            ($investedCapital - $openingIcForPeriod - $netInvestment)
            ($ownerCash - ($netIncome - $netInvestment + $netBorrowing))
        )
        foreach ($identityCheck in $identityChecks) {
            $absoluteCheck = if ($identityCheck -lt 0) { -$identityCheck } else { $identityCheck }
            if ($absoluteCheck -gt $maximumIdentityError) { $maximumIdentityError = $absoluteCheck }
        }

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = ([datetime]'2026-11-11').AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $revenue
            ComputeRevenue = $computeRevenue
            OperatingIncome = $operatingIncome
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            DiscountFactor = $discountFactor
            PvOwnerCash = $ownerCash / $discountFactor
            ClosingDebt = $debt
            ClosingInvestedCapital = $investedCapital
        }
    }

    $pvFlows = [decimal]0
    foreach ($row in $rows) { $pvFlows = $pvFlows + $row.PvOwnerCash }

    $terminal = $null
    $pvTerminal = [decimal]0
    if ($InputOutcome.EventPeriod -eq 0) {
        $last = $rows[-1]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        $terminalOperatingIncome = $last.OperatingIncome * ([decimal]1 + $g)
        $terminalInterest = $last.ClosingDebt * $InputOutcome.InterestRate[9]
        $terminalPretaxIncome = $terminalOperatingIncome - $terminalInterest
        $terminalTax = if ($terminalPretaxIncome -gt 0) { $terminalPretaxIncome * [decimal]0.21 } else { [decimal]0 }
        $terminalNetIncome = $terminalPretaxIncome - $terminalTax
        $terminalDa = $terminalRevenue * ($last.DA / $last.Revenue)
        $terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
        $terminalWorkingCapitalInvestment = $terminalRevenue * ($last.WorkingCapitalInvestment / $last.Revenue)
        $terminalOtherReinvestment = $terminalRevenue * ($last.OtherReinvestment / $last.Revenue)
        $baseTerminalNetInvestment = $terminalCapex - $terminalDa + $terminalWorkingCapitalInvestment + $terminalOtherReinvestment
        $baseTerminalNetBorrowing = $InputL * $baseTerminalNetInvestment
        $baseTerminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWorkingCapitalInvestment - $terminalOtherReinvestment + $baseTerminalNetBorrowing

        $additionalComputeInvestment = [decimal]0
        if ($ApplyComputeTerminalCorrection -and $InputOutcome.Id -in @('O1','O2')) {
            $incrementalComputeNopat = $last.ComputeRevenue * $g * $InputOutcome.SiMargin[9] * ([decimal]1 - [decimal]0.21)
            $requiredComputeInvestment = $incrementalComputeNopat / $r
            $allocatedBaseInvestment = $baseTerminalNetInvestment * ($last.ComputeRevenue / $last.Revenue)
            $additionalComputeInvestment = $requiredComputeInvestment - $allocatedBaseInvestment
            if ($additionalComputeInvestment -lt 0) { $additionalComputeInvestment = [decimal]0 }
        }

        $correctedTerminalNetInvestment = $baseTerminalNetInvestment + $additionalComputeInvestment
        $correctedTerminalNetBorrowing = $InputL * $correctedTerminalNetInvestment
        $correctedTerminalOwnerCash = $baseTerminalOwnerCash - ([decimal]1 - $InputL) * $additionalComputeInvestment
        $terminalValue = $correctedTerminalOwnerCash / ($r - $g)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $terminal = [pscustomobject]@{
            Revenue = $terminalRevenue
            OperatingIncome = $terminalOperatingIncome
            NOPAT = $terminalOperatingIncome * ([decimal]1 - [decimal]0.21)
            NetIncome = $terminalNetIncome
            DA = $terminalDa
            Capex = $terminalCapex
            WorkingCapitalInvestment = $terminalWorkingCapitalInvestment
            OtherReinvestment = $terminalOtherReinvestment
            BaseNetInvestment = $baseTerminalNetInvestment
            AdditionalComputeInvestment = $additionalComputeInvestment
            CorrectedNetInvestment = $correctedTerminalNetInvestment
            CorrectedNetBorrowing = $correctedTerminalNetBorrowing
            OwnerCash = $correctedTerminalOwnerCash
            Value = $terminalValue
        }
    }

    $unflooredEquity = $pvFlows + $pvTerminal + $InputExcessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{
        Rows = $rows
        Terminal = $terminal
        PvFlows = $pvFlows
        PvTerminal = $pvTerminal
        UnflooredPerShare = $unflooredEquity / $shares
        PerShare = $equity / $shares
        MaximumIdentityError = $maximumIdentityError
    }
}

function Review-RoundCents([decimal]$amount) {
    return [decimal]::Round($amount, 2, [MidpointRounding]::AwayFromZero)
}

# Recheck the reported TTM baseline from the three filed columns.
$ttmLines = [ordered]@{
    Revenue = @([decimal]18.674, [decimal]27.083, [decimal]13.714)
    NetIncomeCommon = @([decimal]-4.937, [decimal]-1.084, [decimal]-2.590)
    DA = @([decimal]6.701, [decimal]8.934, [decimal]4.784)
    Capex = @([decimal]20.737, [decimal]48.069, [decimal]13.846)
    WorkingCapitalInvestment = @([decimal]-2.089, [decimal]-0.375, [decimal]-0.455)
}
Write-Output 'TTM BASELINE'
foreach ($line in $ttmLines.GetEnumerator()) {
    $ttm = $line.Value[0] + $line.Value[1] - $line.Value[2]
    Write-Output ('{0}|FY25={1:N3}|9M26={2:N3}|9M25={3:N3}|TTM={4:N3}' -f $line.Key,$line.Value[0],$line.Value[1],$line.Value[2],$ttm)
}

# Rebuild both the corrected balance-sheet constants and every sequential correction.
$oldOperatingReserve = [decimal]25
$q3CashOperatingCost = [decimal]11.784 - [decimal]3.644 - [decimal]2.363
$q4CapexMidpoint = ([decimal]35 + [decimal]40) / [decimal]2
$finalOperatingReserve = $q3CashOperatingCost + $q4CapexMidpoint
$finalExcessAssets = $excessAssets - ($finalOperatingReserve - $oldOperatingReserve)
$lOriginal = $openingDebt / $openingInvestedCapital
$lAfterR2 = $openingDebt / ($openingInvestedCapital + $oldOperatingReserve)
$lFinal = $openingDebt / ($openingInvestedCapital + $finalOperatingReserve)
Write-Output ('BALANCE BASELINE|debt={0:N6}|IC excluding operating cash={1:N6}|reserve={2:N6}|final IC={3:N6}|excess assets={4:N6}|L={5:N10}' -f $openingDebt,$openingInvestedCapital,$finalOperatingReserve,($openingInvestedCapital+$finalOperatingReserve),$finalExcessAssets,$lFinal)

$expectedUnrounded = [ordered]@{
    O1 = [decimal]84.57909478
    O2 = [decimal]49.22862496
    O3 = [decimal]20.42569623
    O4 = [decimal]0
    O5 = [decimal]0
}
$expectedUnfloored = [ordered]@{
    O4 = [decimal]-4.01784774
    O5 = [decimal]-6.33788032
}

$baseResults = [ordered]@{}
$afterR2Results = [ordered]@{}
$afterR3Results = [ordered]@{}
$finalResults = [ordered]@{}
$weightedUnrounded = [decimal]0
$maximumValueDifference = [decimal]0

Write-Output 'FINAL DRIVER-LEVEL RECOMPUTATION'
foreach ($outcome in $outcomes) {
    $baseResults[$outcome.Id] = Review-Outcome $outcome $lOriginal $excessAssets $false
    $afterR2Results[$outcome.Id] = Review-Outcome $outcome $lAfterR2 $excessAssets $false
    $afterR3Results[$outcome.Id] = Review-Outcome $outcome $lAfterR2 $excessAssets $true
    $finalResults[$outcome.Id] = Review-Outcome $outcome $lFinal $finalExcessAssets $true
    $result = $finalResults[$outcome.Id]
    $difference = $result.PerShare - $expectedUnrounded[$outcome.Id]
    $absoluteDifference = if ($difference -lt 0) { -$difference } else { $difference }
    if ($absoluteDifference -gt $maximumValueDifference) { $maximumValueDifference = $absoluteDifference }
    $weightedUnrounded = $weightedUnrounded + $probabilities[$outcome.Id] * $result.PerShare
    Write-Output ('{0}|periods={1}|end={2}|PV flows={3:N8}|PV terminal={4:N8}|unfloored={5:N8}|value={6:N8}|earlier={7:N8}|difference={8:N12}|identity max={9}' -f $outcome.Id,$result.Rows.Count,$result.Rows[-1].EndDate,$result.PvFlows,$result.PvTerminal,$result.UnflooredPerShare,$result.PerShare,$expectedUnrounded[$outcome.Id],$difference,$result.MaximumIdentityError)
    if ($result.Terminal) {
        Write-Output ('{0} TERMINAL|revenue={1:N8}|NI={2:N8}|DA={3:N8}|capex={4:N8}|WC={5:N8}|other={6:N8}|net investment={7:N8}|net borrowing={8:N8}|owner cash={9:N8}|TV={10:N8}' -f $outcome.Id,$result.Terminal.Revenue,$result.Terminal.NetIncome,$result.Terminal.DA,$result.Terminal.Capex,$result.Terminal.WorkingCapitalInvestment,$result.Terminal.OtherReinvestment,$result.Terminal.CorrectedNetInvestment,$result.Terminal.CorrectedNetBorrowing,$result.Terminal.OwnerCash,$result.Terminal.Value)
    }
}

Write-Output 'SEQUENTIAL CHANGE REPRODUCTION'
$changeIdsByOutcome = [ordered]@{
    O1 = @('R2','R3','R4')
    O2 = @('R2','R3','R4')
    O3 = @('R2','R4')
    O4 = @('R2','R4')
    O5 = @('R2','R4')
}
$weightedBase = [decimal]0
$weightedR2 = [decimal]0
$weightedR3 = [decimal]0
$weightedFinal = [decimal]0
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    $weightedBase += $probabilities[$id] * $baseResults[$id].PerShare
    $weightedR2 += $probabilities[$id] * $afterR2Results[$id].PerShare
    $weightedR3 += $probabilities[$id] * $afterR3Results[$id].PerShare
    $weightedFinal += $probabilities[$id] * $finalResults[$id].PerShare
    Write-Output ('{0}|base={1:N8}|R2={2:N8}|R3={3:N8}|R4/final={4:N8}|change IDs={5}' -f $id,$baseResults[$id].PerShare,$afterR2Results[$id].PerShare,$afterR3Results[$id].PerShare,$finalResults[$id].PerShare,($changeIdsByOutcome[$id] -join ','))
}
Write-Output ('WEIGHTED CHANGES|base={0:N8}|after R2={1:N8}|after R3={2:N8}|final={3:N8}|R2 effect={4:N8}|R3 effect={5:N8}|R4 effect={6:N8}' -f $weightedBase,$weightedR2,$weightedR3,$weightedFinal,($weightedR2-$weightedBase),($weightedR3-$weightedR2),($weightedFinal-$weightedR3))

Write-Output 'R1 NOPAT DIAGNOSTIC REPRODUCTION'
foreach ($id in @('O1','O2','O3','O4')) {
    $audit = $baseResults[$id]
    $last = $audit.Rows[-1]
    $terminal = $audit.Terminal
    $period10Nopat = $last.OperatingIncome * ([decimal]1 - [decimal]0.21)
    $reinvestmentRate = $terminal.BaseNetInvestment / $terminal.NOPAT
    $growthOverReinvestment = $g / $reinvestmentRate
    $incrementalNopatReturn = ($terminal.NOPAT - $period10Nopat) / $terminal.BaseNetInvestment
    Write-Output ('{0}|g/reinvestment on NOPAT={1:P8}|incremental NOPAT return={2:P8}|value effect=0.00' -f $id,$growthOverReinvestment,$incrementalNopatReturn)
}

$probabilitySum = [decimal]0
$ids = @()
$roundedWeightedFromTable = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $probabilities[$outcome.Id]
    $ids += $outcome.Id
    $roundedWeightedFromTable += $probabilities[$outcome.Id] * (Review-RoundCents $finalResults[$outcome.Id].PerShare)
}
$uniqueIds = @($ids | Sort-Object -Unique)
if ($probabilitySum -ne [decimal]1) { throw "Probability sum failed: $probabilitySum" }
if ($uniqueIds.Count -ne $ids.Count) { throw 'Outcome IDs are not unique.' }
if ($maximumValueDifference -gt [decimal]0.00000001) { throw "Earlier-stage value mismatch: $maximumValueDifference" }
if ((Review-RoundCents $weightedUnrounded) -ne [decimal]38.18) { throw "Unrounded weighted value failed: $weightedUnrounded" }
if ((Review-RoundCents $roundedWeightedFromTable) -ne [decimal]38.18) { throw "Rounded-table weighted value failed: $roundedWeightedFromTable" }
$o4UnflooredDifference = $finalResults.O4.UnflooredPerShare - $expectedUnfloored.O4
if ($o4UnflooredDifference -lt 0) { $o4UnflooredDifference = -$o4UnflooredDifference }
$o5UnflooredDifference = $finalResults.O5.UnflooredPerShare - $expectedUnfloored.O5
if ($o5UnflooredDifference -lt 0) { $o5UnflooredDifference = -$o5UnflooredDifference }
if ($o4UnflooredDifference -gt [decimal]0.00000001) { throw "O4 unfloored value mismatch: $o4UnflooredDifference" }
if ($o5UnflooredDifference -gt [decimal]0.00000001) { throw "O5 unfloored value mismatch: $o5UnflooredDifference" }

$jsonText = @'
[
  {"id": "O1", "name": "Integrated flywheel", "description": "Starship achieves repeatable full reuse and high cadence while Connectivity and SI scale together into positive owner cash flow.", "probability": 0.28, "fair_value": 84.58},
  {"id": "O2", "name": "Compute pivot", "description": "Terrestrial compute and applications scale successfully while Starship remains development-bound and Connectivity stays largely Falcon-dependent.", "probability": 0.17, "fair_value": 49.23},
  {"id": "O3", "name": "Connectivity anchor", "description": "SI scarcity pricing normalizes and investment is curtailed while launch, broadband, aviation, government, and selective V3 deployment remain durable.", "probability": 0.30, "fair_value": 20.43},
  {"id": "O4", "name": "Capital overbuild", "description": "Large compute and space programs continue absorbing capital without adequate returns while ordinary financing remains available.", "probability": 0.20, "fair_value": 0.00},
  {"id": "O5", "name": "Balance-sheet break", "description": "Refinancing fails after continued cash burn, forcing restructuring and leaving common equity with no supported recovery.", "probability": 0.05, "fair_value": 0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
if (@($json).Count -ne $outcomes.Count) { throw 'JSON outcome count mismatch.' }
$jsonIds = @()
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $item = @($json)[$i]
    $outcome = $outcomes[$i]
    $propertyNames = @($item.PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'id,name,description,probability,fair_value') { throw "JSON property mismatch for $($item.id)." }
    if ($item.id -ne $outcome.Id -or $item.name -ne $outcome.Name) { throw "JSON identity mismatch for period $i." }
    if ([decimal]$item.probability -ne $probabilities[$outcome.Id]) { throw "JSON probability mismatch for $($item.id)." }
    if ([decimal]$item.fair_value -ne (Review-RoundCents $finalResults[$outcome.Id].PerShare)) { throw "JSON fair value mismatch for $($item.id)." }
    if (-not $item.description.EndsWith('.')) { throw "JSON description is not a sentence for $($item.id)." }
    $jsonIds += $item.id
}
if (@($jsonIds | Sort-Object -Unique).Count -ne $jsonIds.Count) { throw 'JSON IDs are not unique.' }

Write-Output ('FINAL INTEGRITY|probability sum={0}|unique IDs={1}|unrounded weighted={2:N8}|rounded-table weighted={3:N8}|reported={4:N2}|JSON=parse/pass; exact fields/pass; table match/pass' -f $probabilitySum,$uniqueIds.Count,$weightedUnrounded,$roundedWeightedFromTable,(Review-RoundCents $weightedUnrounded))
