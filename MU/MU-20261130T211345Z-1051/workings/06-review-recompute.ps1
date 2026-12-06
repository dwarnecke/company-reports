$ErrorActionPreference = 'Stop'

# Source-backed review inputs. Amounts and shares are in billions.
$tenYearNov30 = [decimal]0.0493
$erpNov1 = [decimal]0.0441
$netlistOctoberCash = [decimal]0.001
$kioxiaFy24Roic = [decimal]0.18
$epsilon = [decimal]0.000000001

function Review-Close([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $epsilon) {
        throw "$Label mismatch. Rebuilt $Actual, expected $Expected."
    }
}

function Review-Decimal([string]$Number) {
    [decimal]::Parse(($Number -replace '[,$]', '' -replace '\u2212', '-'), [Globalization.CultureInfo]::InvariantCulture)
}

function Review-Section([string]$Document, [string]$Section) {
    $pattern = '(?ms)^## ' + [regex]::Escape($Section) + '\r?\n(.*?)(?=^## |\z)'
    $match = [regex]::Match($Document, $pattern)
    if (-not $match.Success) { throw "Missing heading $Section." }
    foreach ($line in ($match.Groups[1].Value -split '\r?\n')) {
        if ($line.StartsWith('| ')) {
            ,@($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        }
    }
}

function Review-Weighted($Values) {
    $result = $restructuringProbability * $Values.F
    foreach ($id in $cases.Keys) { $result += $cases[$id].Probability * $Values[$id] }
    $result
}

function Review-Value($Case, $Forecast) {
    $factor = [decimal]1
    $presentCash = [decimal]0
    $balanceEquity = $valuationBalance.Equity
    $openingDebt = $valuationState.Debt
    $openingWorkingCapital = $valuationBalance.WorkingCapital
    foreach ($row in $Forecast.Schedule) {
        $factor *= 1 + $reviewRate
        $investment = ($row.ClosingOpWC - $openingWorkingCapital) + $row.Capex - $row.DandA + $row.Other
        $borrowing = [math]::Max(-$openingDebt, $investment * $debtShare)
        Review-Close $row.Interest ($openingDebt * $borrowingCost) "P$($row.Year) interest"
        Review-Close $row.Debt ($openingDebt + $borrowing) "P$($row.Year) debt"
        $cash = $row.NetIncome - $investment + $borrowing
        $balanceEquity += $row.NetIncome - $cash
        Review-Close $balanceEquity ($row.Assets - $row.OpLiabilities - $row.Debt) "P$($row.Year) balance"
        Review-Close $cash $row.OwnerCash "P$($row.Year) cash"
        Review-Close ($cash / $factor) $row.DiscountedCash "P$($row.Year) discounting"
        $presentCash += $cash / $factor
        $openingDebt = $row.Debt
        $openingWorkingCapital = $row.ClosingOpWC
    }
    $last = $Forecast.Schedule[9]
    $terminalReturn = $reviewRate
    if ($null -ne $Case.Return) { $terminalReturn = $Case.Return }
    $nopat = $last.EBIT * (1 + $Case.G) * (1 - $last.TaxRate)
    $investment = $Case.G * $nopat / $terminalReturn
    $ratioInvestment = $last.ClosingOpWC * $Case.G + (1 + $Case.G) * ($last.Capex - $last.DandA + $last.Other)
    Review-Close $investment $ratioInvestment 'Terminal investment implied by P10'
    $afterTaxInterest = $last.Debt * $borrowingCost * (1 - $last.TaxRate)
    $ownerCash = $nopat - $afterTaxInterest - $investment * (1 - $debtShare)
    $terminalPv = $ownerCash / ($reviewRate - $Case.G) / $factor
    $value = [math]::Max([decimal]0, $reviewExcess + $presentCash + $terminalPv) / $dilutedShares
    Review-Close $Forecast.ValuePerShare $value "DCF for $($Case.Name)"
    [pscustomobject]@{
        P1Revenue = $Forecast.Schedule[0].Revenue
        P1OwnerCash = $Forecast.Schedule[0].OwnerCash
        PvPeriodCash = $presentCash; P10Capex = $last.Capex
        P11Nopat = $nopat; P11Investment = $investment; P11OwnerCash = $ownerCash
        PVTerminal = $terminalPv; Value = $value; Return = $terminalReturn
    }
}

# Reload only the original driver engine. Refute and Compare are read as published results.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$reviewRate = $tenYearNov30 + $erpNov1
$factor = (1 + [decimal]0.10) * (1 + [decimal]0.10)
Review-Close ([decimal]121 / $factor) 100 'Decimal arithmetic control'
Review-Close $rate $reviewRate 'Source discount rate'
Review-Close $remainingQuarterFraction ([decimal]3 / 91) 'P1 FY27 stub'
Review-Close $nextQuarterFraction ([decimal]89 / 91) 'P1 FY28 stub'

$unadjustedExcess = $filedCashAndMarketable - $filedOperatingCash + $stubIncome +
    $preValuationDepreciation - $preValuationCapex -
    ($valuationBalance.WorkingCapital - $filedBalance.WorkingCapital) +
    $stubBorrowing - $dividend - $foreignLiquidityReserve + $privateInvestments
Review-Close $unadjustedExcess $excessAssets 'Opening excess before Netlist'
$reviewExcess = $unadjustedExcess - $netlistOctoberCash
"Opening excess from $unadjustedExcess to $reviewExcess"

$original = [ordered]@{}
foreach ($id in $cases.Keys) { $original[$id] = $baseValuations[$id].ValuePerShare }
$original.F = $restructuringValue
$correctedCases = [ordered]@{}
foreach ($id in $cases.Keys) { $correctedCases[$id] = $cases[$id].Clone() }
$correctedCases.A.Return = $null
$correctedCases.B.Return = $null

$afterR1 = [ordered]@{}
foreach ($id in $original.Keys) { $afterR1[$id] = $original[$id] }
$afterR1.A = (Forecast $correctedCases.A $reviewRate).ValuePerShare
$afterR2 = [ordered]@{}
foreach ($id in $afterR1.Keys) { $afterR2[$id] = $afterR1[$id] }
$afterR2.B = (Forecast $correctedCases.B $reviewRate).ValuePerShare

$tenB = $baseValuations.B.Schedule[9]
$requiredB = (1 / $reviewRate - 1 / $cases.B.Return) / (1 / $reviewRate - 1 / $kioxiaFy24Roic)
$boundB = $tenB.SegmentSales[0] * (@(NumberSeries $cases.B.NormalGM)[0] / 100) / $tenB.EBIT
"B required NOPAT share $requiredB, upper bound $boundB"

$refute = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Encoding UTF8 -Raw
$compare = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Encoding UTF8 -Raw
$refuteRows = @(Review-Section $refute 'Outcome table' | Where-Object { $_[0] -match '^[A-F]$' })
$compareRows = @(Review-Section $compare 'Outcome table' | Where-Object { $_[0] -match '^[A-F]$' })
$refuteSens = @(Review-Section $refute 'Sensitivities' | Where-Object { $_[0] -match '^[A-E]$' })
$refuteLog = @(Review-Section $refute 'Change log' | Where-Object { $_[0] -match '^R[1-3]$' })
$refuteSchedule = @(Review-Section $refute 'Corrections' | Where-Object { $_[0] -match '^[A-E]$' })
$compareLog = @(Review-Section $compare 'Change log' | Where-Object { $_[0] -match '^C[0-9]+$' })
if ($refuteRows.Count -ne 6 -or $compareRows.Count -ne 6 -or $refuteSens.Count -ne 5 -or
    $refuteLog.Count -ne 7 -or $refuteSchedule.Count -ne 5 -or $compareLog.Count -ne 0) {
    throw 'An expected published row is missing.'
}

$excessAssets = $reviewExcess
$final = [ordered]@{}
foreach ($id in $cases.Keys) {
    $case = $correctedCases[$id]
    $path = Forecast $case $reviewRate
    $timeWeights = [decimal[]]@(([decimal]3 / 91), 1, 1, 1, ([decimal]89 / 91))
    $spanRevenue = [decimal]0
    for ($q = 0; $q -lt 5; $q++) { $spanRevenue += $path.Quarter.TwelveMonthQuarters[$q] * $timeWeights[$q] }
    Review-Close $path.Schedule[0].Revenue $spanRevenue "P1 calendar for $id"
    $checks = Review-Value $case $path
    $final[$id] = $checks.Value
    $checks | Add-Member -NotePropertyName ID -NotePropertyValue $id -PassThru | Format-List
    $publishedSchedule = @($refuteSchedule | Where-Object { $_[0] -eq $id })[0]
    $scheduleValues = @($checks.P11Nopat, $checks.P11Investment, $checks.P11OwnerCash, $checks.PvPeriodCash, $checks.PVTerminal)
    for ($i = 0; $i -lt $scheduleValues.Count; $i++) {
        Review-Close ([math]::Round($scheduleValues[$i], 3)) (Review-Decimal $publishedSchedule[$i + 1]) "Published schedule column $i for $id"
    }

    $minus = (Forecast $case ($reviewRate - [decimal]0.01)).ValuePerShare
    $plus = (Forecast $case ($reviewRate + [decimal]0.01)).ValuePerShare
    $noDebt = (Forecast $case $reviewRate -NoBorrowing).ValuePerShare
    $hold = (Forecast $case $reviewRate -HoldRatios).ValuePerShare
    $rerun = @($minus, $plus, $noDebt, $hold)
    $published = @($refuteSens | Where-Object { $_[0] -eq $id })[0]
    for ($i = 0; $i -lt $rerun.Count; $i++) {
        Review-Close ([math]::Round($rerun[$i], 2)) (Review-Decimal $published[$i + 1]) "Sensitivity $i for $id"
    }
}
$final.F = $restructuringValue

$stages = @{
    R1 = @($original, $afterR1); R2 = @($afterR1, $afterR2); R3 = @($afterR2, $final)
}
$findingRows = @(Review-Section $refute 'Findings' | Where-Object { $_[0] -match '^R[1-3]$' })
foreach ($finding in 'R1','R2','R3') {
    $before, $after = $stages[$finding]
    $effect = (Review-Weighted $after) - (Review-Weighted $before)
    $published = @($findingRows | Where-Object { $_[0] -eq $finding })[0]
    $places = 2
    if ($finding -eq 'R3') { $places = 5 }
    $reportedEffect = Review-Decimal $published[4]
    Review-Close ([math]::Round($effect, $places)) $reportedEffect "Weighted effect $finding"
    "$finding effect $effect"
    foreach ($id in $before.Keys) {
        $entries = @($refuteLog | Where-Object { $_[0] -eq $finding -and $_[1] -eq $id })
        if ([math]::Abs($after[$id] - $before[$id]) -le $epsilon) {
            if ($entries.Count -ne 0) { throw "Spurious log entry $finding $id." }
            continue
        }
        if ($entries.Count -ne 1) { throw "Missing change log entry $finding $id." }
        $old, $new = $entries[0][3] -split ' \u2192 '
        $probBefore, $probAfter = $entries[0][2] -split ' \u2192 '
        Review-Close (Review-Decimal $old) ([math]::Round($before[$id], 2)) "$finding $id before"
        Review-Close (Review-Decimal $new) ([math]::Round($after[$id], 2)) "$finding $id after"
        Review-Close (Review-Decimal $probBefore) $cases[$id].Probability "$finding $id prior probability"
        Review-Close (Review-Decimal $probAfter) $cases[$id].Probability "$finding $id final probability"
    }
}

$names = @{}
$seen = @{}
$printedTotal = [decimal]0
$probabilitySum = [decimal]0
$jsonRows = foreach ($row in $compareRows) {
    $id, $name, $pText, $vText = $row
    if ($seen.ContainsKey($id)) { throw "Duplicate outcome $id." }
    $seen[$id] = $true
    $old = @($refuteRows | Where-Object { $_[0] -eq $id })[0]
    if ($name -ne $old[1] -or $pText -ne $old[2] -or $vText -ne $old[3] -or $name -eq '') {
        throw "Compare and Refute differ for $id."
    }
    $probability = Review-Decimal $pText
    $printed = Review-Decimal $vText
    if ($id -eq 'F') {
        $expectedName = 'Financial restructuring'
        $expectedProbability = $restructuringProbability
    } else {
        $expectedName = $cases[$id].Name
        $expectedProbability = $cases[$id].Probability
    }
    if ($name -cne $expectedName -or $names.ContainsKey($name)) { throw "Invalid outcome name $name." }
    $names[$name] = $true
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($probability % $step -ne 0) { throw "Invalid probability step for $id." }
    Review-Close $probability $expectedProbability "Probability for $id"
    Review-Close $printed ([math]::Round($final[$id], 2)) "Printed value for $id"
    $probabilitySum += $probability
    $printedTotal += $probability * $printed
    $encodedName = ConvertTo-Json $name -Compress
    '  {"name": ' + $encodedName + ', "probability": ' + (Format-Number $probability) +
        ', "fair_value": ' + (Format-Number $printed) + '}'
}
Review-Close $probabilitySum 1 'Probability sum'
$weighted = Review-Weighted $final
Review-Close ([math]::Round($printedTotal, 2)) ([math]::Round($weighted, 2)) 'Weighted printed table'
foreach ($document in @($refute, $compare)) {
    $weightedRow = @(Review-Section $document 'Outcome table' | Where-Object { $_[0] -match 'Weighted' -or $_[1] -match 'Probability-weighted' })[0]
    Review-Close (Review-Decimal ($weightedRow[2] -replace '\*','')) 1 'Published probability sum'
    Review-Close (Review-Decimal ($weightedRow[3] -replace '\*','')) ([math]::Round($printedTotal, 2)) 'Published weighted value'
}

$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $compareRows.Count) { throw 'JSON row count differs.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $row = $compareRows[$i]
    $entry = $parsed[$i]
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $entry.name -cne $row[1]) {
        throw 'JSON schema or name differs.'
    }
    Review-Close $entry.probability (Review-Decimal $row[2]) 'JSON probability'
    Review-Close $entry.fair_value (Review-Decimal $row[3]) 'JSON value'
}
"Printed weighted sum $printedTotal, unrounded model $weighted, probability sum $probabilitySum"
$json
