$ErrorActionPreference = 'Stop'

# Published source rows, USD millions, in chronological order within the TTM.
$edaQuarters = [decimal[]]@(1135.4, 1098.8, 1162.4, 1282.5)
$ansysQuarters = [decimal[]]@(667.7, 885.6, 652.4, 711.1)
$reportedQ2ChannelGrossUp = [decimal]12.5
$reportedQ2MatchingExpense = [decimal]12.5
$expectedWeightedCents = [decimal]270.77
$probabilityTolerance = [decimal]'0.000000001'
$calculationTolerance = [decimal]'0.0000001'
$sourceFindingIds = @('R1','R2','R3','R4','C1','C2')
$caseFiles = @('03-model.md', '04-refute.md', '05-compare.md')
$invariant = [Globalization.CultureInfo]::InvariantCulture
$outputRows = [Collections.Generic.List[object]]::new()

# Known four-period discount and rounding checks before use.
$knownFactor = [decimal]1
foreach ($period in 1..4) { $knownFactor *= [decimal]1.10 }
if ([decimal]146.41 / $knownFactor -ne [decimal]100) { throw 'Decimal discount check failed.' }
if ([decimal]0.6 * [decimal]80 + [decimal]0.4 * [decimal]12.5 -ne [decimal]53) { throw 'Known weighted calculation failed.' }

$edaTotal = [decimal]0
$ansysTotal = [decimal]0
foreach ($value in $edaQuarters) { $edaTotal += $value }
foreach ($value in $ansysQuarters) { $ansysTotal += $value }
if ($edaTotal -ne [decimal]4679.1 -or $ansysTotal -ne [decimal]2916.8) { throw 'R1 quarterly product totals disagree.' }
if ($reportedQ2ChannelGrossUp - $reportedQ2MatchingExpense -ne [decimal]0) { throw 'C1 changes EBIT.' }
Write-Output ('R1 product TTM EDA {0:F1}, Ansys {1:F1}; C1 Q2 gross-up EBIT effect {2:F1}' -f $edaTotal,$ansysTotal,($reportedQ2ChannelGrossUp-$reportedQ2MatchingExpense))

# Recompute each case from the independently transcribed drivers in Refute.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$unrounded = [ordered]@{}
foreach ($case in $cases) {
    $forecast = Measure-IndependentCase $case $r
    $discountDivisor = [decimal]1
    $explicitPv = [decimal]0
    foreach ($annual in $forecast.Rows) {
        $discountDivisor *= (1 + $r)
        $ownerCash = $annual.NI + $annual.DA - $annual.Capex - $annual.WcFlow - $annual.Other + $annual.DebtFlow
        if ([Math]::Abs($ownerCash - $annual.CashFlow) -gt $calculationTolerance) { throw "Owner cash flow mismatch in $($case.ID)." }
        $explicitPv += $ownerCash / $discountDivisor
    }
    $last = $forecast.Rows[9]
    $newCapitalReturn = $r
    if ($null -ne $case.R) { $newCapitalReturn = $case.R }
    $nextNopat = $last.EBIT * (1 + $case.G) * (1 - $last.BookTaxRate)
    $terminalNetInvestment = $nextNopat * $case.G / $newCapitalReturn
    $nextIncome = $nextNopat - ($last.Debt * $last.DebtRate) * (1 - $last.BookTaxRate)
    $terminalValue = ($nextIncome - $terminalNetInvestment * (1 - $l)) / ($r - $case.G)
    $perShare = [Math]::Max([decimal]0, ($explicitPv + $terminalValue / $discountDivisor + $excess) / $shares)
    if ([Math]::Abs($terminalValue - $forecast.TV) -gt $calculationTolerance -or
        [Math]::Abs($forecast.Value - $perShare) -gt $calculationTolerance) { throw "Terminal or equity mismatch in $($case.ID)." }
    $unrounded[$case.ID] = $perShare
    Write-Output ('{0} P1 sales {1:F3}; P1 owner cash {2:F3}; P11 net investment {3:F3}; terminal value {4:F3}; value/share {5:F8}' -f $case.ID,$forecast.Rows[0].Sales,$forecast.Rows[0].CashFlow,$terminalNetInvestment,$terminalValue,$perShare)
}
$stressedCashFlow = [decimal]6500 * [decimal]0.12 * ([decimal]1 - [decimal]0.23) - [decimal]50
$estate = $stressedCashFlow / $r + [decimal]400 - $openDebt - [decimal]450
$unrounded['F'] = [Math]::Max([decimal]0, $estate / (1 + $r) / $shares)
Write-Output ('F estate residual {0:F3}; floored value/share {1:F8}' -f $estate,$unrounded['F'])

function Read-OutcomeTable([string]$path) {
    $document = Get-Content -LiteralPath $path -Encoding UTF8 -Raw
    $section = ($document -split '(?m)^#{2,3} Outcome table\s*$', 2)[1]
    if (-not $section) { throw "Outcome heading missing in $path." }
    $pattern = '(?m)^\|\s*(?<Id>[A-Z])\s*\|\s*(?<Name>[^|]+?)\s*\|\s*(?<Probability>\d+\.\d{2})\s*\|\s*\$(?<Value>\d+\.\d{2})\s*\|'
    foreach ($match in [regex]::Matches($section, $pattern)) {
        [pscustomobject]@{
            Id = $match.Groups['Id'].Value
            Name = $match.Groups['Name'].Value
            Probability = [decimal]$match.Groups['Probability'].Value
            Value = [decimal]$match.Groups['Value'].Value
        }
    }
}

$probabilities = @{}
foreach ($case in $cases) { $probabilities[$case.ID] = $case.Weight }
$probabilities['F'] = $fWeight
$runFolder = Split-Path -Parent $PSScriptRoot

$stages = @{}
foreach ($file in $caseFiles) {
    $path = Join-Path $runFolder $file
    $rowsFound = @(Read-OutcomeTable $path)
    if ($rowsFound.Count -ne $unrounded.Count) { throw "Missing or additional outcome in $file." }
    $uniqueIds = @($rowsFound.Id | Select-Object -Unique)
    if ($rowsFound.Count -ne $uniqueIds.Count) { throw "Duplicate ID in $file." }
    $stages[$file] = $rowsFound
    foreach ($row in $rowsFound) {
        if (!$unrounded.Contains($row.Id) -or $row.Probability -ne $probabilities[$row.Id] -or
            $row.Value -ne [Math]::Round($unrounded[$row.Id],2,[MidpointRounding]::AwayFromZero)) { throw "Outcome $($row.Id) mismatch in $file." }
    }
}

$latestRows = $stages[$caseFiles[2]]
$weigh = Get-Content -LiteralPath (Join-Path $runFolder '02-weigh.md') -Encoding UTF8 -Raw
$weighTable = ($weigh -split '(?m)^## Assumptions\s*$',2)[0]
$weighPattern = '(?m)^\|\s*(?<Id>[A-Z])\s*\|\s*(?<Name>[^|]+?)\s*\|[^|]*\|\s*(?<Probability>\d+\.\d{2})\s*\|'
$weighRows = [regex]::Matches($weighTable,$weighPattern)
if ($weighRows.Count -ne $latestRows.Count) { throw 'Weigh outcome count mismatch.' }
for ($index = 0; $index -lt $latestRows.Count; $index++) {
    $row = $latestRows[$index]
    $weighRow = $weighRows[$index]
    if ($weighRow.Groups['Id'].Value -cne $row.Id -or $weighRow.Groups['Name'].Value -cne $row.Name -or
        [decimal]$weighRow.Groups['Probability'].Value -ne $row.Probability) { throw "Weigh outcome $($row.Id) mismatch." }
    foreach ($file in $caseFiles[0..1]) {
        $prior = $stages[$file][$index]
        if ($row.Id -ne $prior.Id -or $row.Name -cne $prior.Name) { throw "Outcome identity mismatch in $file." }
    }
    if ($row.Name.Split(' ').Count -notin 2,3 -or $row.Probability -lt 0 -or $row.Probability -gt 1) { throw 'An invalid outcome name or probability was found.' }
    $step = [decimal]0.05
    if ($row.Probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($row.Probability % $step -ne 0) { throw "Probability step mismatch in $($row.Id)." }
    $outputRows.Add($row)
}

$appliedIds = [Collections.Generic.List[string]]::new()
foreach ($file in $caseFiles[1..2]) {
    $path = Join-Path $runFolder $file
    $document = Get-Content -LiteralPath $path -Encoding UTF8 -Raw
    $pattern = '(?m)^\|\s*(?<Id>[RC]\d+)\s*\|[^\r\n]*?\|\s*Confirmed\s*\|\s*\+\$(?<Value>\d+\.\d{2})\s*\|'
    foreach ($match in [regex]::Matches($document, $pattern)) {
        $appliedIds.Add($match.Groups['Id'].Value)
        if ([decimal]$match.Groups['Value'].Value -ne 0) { throw 'Applied finding has an unverified effect.' }
    }
}
if (($appliedIds -join ',') -ne ($sourceFindingIds -join ',')) { throw 'Applied findings list differed from the source audit.' }

$logScope = @{ C1 = $outputRows[0..4]; C2 = $outputRows[0..1] }
$logSection = ($document -split '(?m)^## Change log\s*$',2)[1]
$logPattern = '(?m)^\|\s*(?<Id>C\d+)\s*\|[^|]+\|\s*(?<Probability>[^|]+?)\s*\u2192 same\s*\|\s*(?<Value>[^|]+?)\s*\u2192 same\s*\|'
$logged = [regex]::Matches($logSection,$logPattern)
if ($logged.Count -ne $logScope.Count) { throw 'Compare change-log count mismatch.' }
foreach ($entry in $logged) {
    $covered = $logScope[$entry.Groups['Id'].Value]
    $expectedProbabilities = ($covered | ForEach-Object { $_.Probability.ToString('F2',$invariant) }) -join ' / '
    $expectedValues = ($covered | ForEach-Object { '$' + $_.Value.ToString('F2',$invariant) }) -join ' / '
    if ($expectedProbabilities -cne $entry.Groups['Probability'].Value -or $expectedValues -cne $entry.Groups['Value'].Value) { throw 'Compare change-log numbers mismatch.' }
}

$sumPrinted = [decimal]0
$sumFullPrecision = [decimal]0
$sumProbabilities = [decimal]0
$jsonLines = foreach ($row in $outputRows) {
    $sumProbabilities += $row.Probability
    $sumPrinted += $row.Probability * $row.Value
    $sumFullPrecision += $row.Probability * $unrounded[$row.Id]
    $escapedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $escapedName,$row.Probability.ToString('F2',$invariant),$row.Value.ToString('F2',$invariant)
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
if ([Math]::Abs($sumProbabilities - 1) -gt $probabilityTolerance -or
    [Math]::Round($sumPrinted,2) -ne $expectedWeightedCents -or
    [Math]::Round($sumFullPrecision,2) -ne $expectedWeightedCents) { throw 'Final weighted value did not reconcile.' }
$readBack = ConvertFrom-Json -InputObject $json
if ($readBack.Count -ne $outputRows.Count) { throw 'JSON row count mismatch.' }
for ($index = 0; $index -lt $outputRows.Count; $index++) {
    $item = $readBack[$index]
    $row = $outputRows[$index]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $row.Name -or $item.probability -is [string] -or $item.fair_value -is [string] -or
        [decimal]$item.probability -ne $row.Probability -or [decimal]$item.fair_value -ne $row.Value) { throw "JSON mismatch in outcome $($row.Id)." }
}

Write-Output ('Applied findings checked: ' + ($appliedIds -join ', '))
Write-Output ('Probability sum {0:F10}; weighted from printed inputs {1:F4}; weighted from unrounded inputs {2:F8}' -f $sumProbabilities,$sumPrinted,$sumFullPrecision)
foreach ($row in $outputRows) { Write-Output ('| {0} | {1} | {2:F2} | ${3:F2} |' -f $row.Id,$row.Name,$row.Probability,$row.Value) }
Write-Output $json
