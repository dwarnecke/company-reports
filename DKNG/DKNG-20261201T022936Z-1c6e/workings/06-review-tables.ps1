$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '06-review-recompute.ps1') > $null

function Section-Lines([string]$file,[string]$heading) {
    $started = $false
    foreach ($line in Get-Content -LiteralPath $file -Encoding UTF8) {
        if ($line -eq "### $heading") { $started = $true; continue }
        if ($started -and $line.StartsWith('#')) { break }
        if ($started -and $line.StartsWith('|')) { $line }
    }
}

function Get-OutcomeRows([string]$file) {
    foreach ($line in Section-Lines $file 'Outcome table') {
        if ($line -match '^\|\s*([A-E])\s*\|\s*([^|]+?)\s*\|\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|') {
            [pscustomobject]@{ ID=$Matches[1]; Name=$Matches[2]; Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4] }
        }
    }
}

function Get-ChangeRows([string]$file) {
    foreach ($line in Section-Lines $file 'Change log') {
        $cells = $line.Trim('|').Split('|').Trim()
        if ($cells[0] -notmatch '^[RC][0-9]+$') { continue }
        $odds = $cells[2].Split([char]0x2192).Trim()
        $prices = $cells[3].Replace('$','').Split([char]0x2192).Trim()
        [pscustomobject]@{ Finding=$cells[0]; ID=$cells[1]; BeforeP=[decimal]$odds[0]; AfterP=[decimal]$odds[1]; Before=[decimal]$prices[0]; After=[decimal]$prices[1] }
    }
}

function Get-ReportedEffects([string]$file) {
    foreach ($line in Section-Lines $file 'Findings') {
        $cells = $line.Trim('|').Split('|').Trim()
        if ($cells[0] -notmatch '^[RC][0-9]+$' -or $cells[3] -notmatch '^(Partly )?Confirmed') { continue }
        $number = $cells[-1].Replace('$','').Replace([char]0x2212, [char]'-')
        [pscustomobject]@{ Finding=$cells[0]; Effect=[decimal]$number }
    }
}

function Cents([decimal]$amount) { [math]::Round($amount,2) }
function Decimal-Text([decimal]$amount) { $amount.ToString('F2',[cultureinfo]::InvariantCulture) }

function Check-Sensitivities([string]$file,[int]$step) {
    $checked = 0
    foreach ($line in Section-Lines $file 'Sensitivities') {
        $cells = $line.Trim('|').Split('|').Trim()
        if ($cells[0] -notmatch '^[A-D]$') { continue }
        $caseId = $cells[0]
        $actual = @(
            (Evaluate $caseId $step ($r-[decimal]0.01)).Price
            (Evaluate $caseId $step ($r+[decimal]0.01)).Price
            (Evaluate $caseId $step $r $true).Price
            (Evaluate $caseId $step $r $false $true).Price
        )
        for ($j = 0; $j -lt $actual.Count; $j++) {
            Assert-Near ([decimal]$cells[$j+1].Replace('$','')) (Cents $actual[$j]) "$caseId sensitivity $($j+1), step $step" 0
        }
        $checked++
    }
    if ($checked -ne 4) { throw 'Sensitivity table incomplete' }
}

$refuteFile = Join-Path (Split-Path $PSScriptRoot) '04-refute.md'
$compareFile = Join-Path (Split-Path $PSScriptRoot) '05-compare.md'
$steps = @{R1=1;R2=2;R3=3;R4=4;R5=5;R6=6;R7=7;C1=8}
$outcomes = @(Get-OutcomeRows $compareFile)
$orig = @(Get-OutcomeRows $refuteFile)
if ($orig.Count -ne $scenarios.Count -or $outcomes.Count -ne $scenarios.Count) { throw 'Outcome table incomplete' }
$logs = @((Get-ChangeRows $refuteFile); (Get-ChangeRows $compareFile))
$expectedIds = [string[]]$scenarios.Keys
$totalProbability = [decimal]0; $printedValue = [decimal]0
$jsRows = for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $row = $outcomes[$i]; $earlier = $orig[$i]
    $case = $scenarios[$row.ID]
    if ($row.ID -ne $expectedIds[$i] -or $row.Name -ne $case.Name -or $row.ID -ne $earlier.ID -or $earlier.Name -ne $row.Name) { throw 'Outcome names or order differ' }
    Assert-Near $row.Probability $case.Probability "$($row.ID) expected probability" 0
    Assert-Near $row.Probability $earlier.Probability "$($row.ID) unchanged probability" 0
    $stepSize = [decimal]0.05
    if ($row.Probability -lt [decimal]0.10) { $stepSize = [decimal]0.01 }
    if ($row.Probability -lt 0 -or $row.Probability -gt 1 -or $row.Probability % $stepSize -ne 0) { throw 'Invalid probability step' }
    if ($row.ID -eq 'E') {
        Assert-Near $row.Value (Cents $recoveryValue) 'E Compare value' 0
        Assert-Near $earlier.Value (Cents $recoveryValue) 'E Refute value' 0
    } else {
        Assert-Near $row.Value (Cents $values["$($row.ID)8"].Price) "$($row.ID) Compare value" 0
        Assert-Near $earlier.Value (Cents $values["$($row.ID)7"].Price) "$($row.ID) Refute value" 0
        foreach ($stepKey in $steps.Keys) {
            $step = $steps[$stepKey]; $prior = $step-1
            $before = $values["$($row.ID)$prior"].Price; $after = $values["$($row.ID)$step"].Price
            if ([math]::Abs($before-$after) -le [decimal]0.000000000001) { continue }
            $record = @($logs | Where-Object { $_.ID -eq $row.ID -and $_.Finding -eq $stepKey })
            if ($record.Count -ne 1) { throw "Missing before/after for $stepKey $($row.ID)" }
            Assert-Near $record[0].Before (Cents $before) "$stepKey $($row.ID) before" 0
            Assert-Near $record[0].After (Cents $after) "$stepKey $($row.ID) after" 0
            Assert-Near $record[0].BeforeP $row.Probability "$stepKey $($row.ID) old probability" 0
            Assert-Near $record[0].AfterP $row.Probability "$stepKey $($row.ID) new probability" 0
        }
    }
    $totalProbability += $row.Probability
    $printedValue += $row.Probability*$row.Value
    '  {"name": ' + (ConvertTo-Json -InputObject $row.Name -Compress) + ', "probability": ' + (Decimal-Text $row.Probability) + ', "fair_value": ' + (Decimal-Text $row.Value) + '}'
}
Assert-Near $totalProbability 1 'Total probability'
Assert-Near (Cents $printedValue) (Cents $weighted[8]) 'Rounded weighted value' 0

foreach ($record in @((Get-ReportedEffects $refuteFile); (Get-ReportedEffects $compareFile))) {
    $effect = [decimal]0
    if ($steps.ContainsKey($record.Finding)) { $effect = $weighted[$steps[$record.Finding]]-$weighted[$steps[$record.Finding]-1] }
    Assert-Near $record.Effect ([math]::Round($effect,5)) "$($record.Finding) weighted effect as printed" 0
}
foreach ($record in $logs | Where-Object Finding -eq 'C2') {
    Assert-Near $record.Before $record.After 'C2 unchanged value' 0
    Assert-Near $record.BeforeP $record.AfterP 'C2 unchanged probability' 0
}
Check-Sensitivities $refuteFile 7
Check-Sensitivities $compareFile 8

# Review the published annual Refute values after the independent valuation.
$refuteAnnual = Join-Path $PSScriptRoot '04-refute-attempt-1\calculation-output.txt'
$annualCase = ''; $annualCount = 0
foreach ($line in Get-Content -LiteralPath $refuteAnnual -Encoding UTF8) {
    if ($line -match '^Outcome ([A-D])\.') { $annualCase = $Matches[1]; continue }
    if ($line -notmatch '^\|\s*(\d+)\s*\|') { continue }
    $periodIndex = [int]$Matches[1]-1; $cells = $line.Trim('|').Split('|').Trim()
    $item = $values["${annualCase}7"].Annual[$periodIndex]
    $fieldColumns = @{ Sales=1; EBIT=6; NI=11; Owner=19; Discount=20; PV=21 }
    foreach ($field in $fieldColumns.Keys) {
        Assert-Near ([decimal]$cells[$fieldColumns[$field]]) ([math]::Round([decimal]$item.$field,4)) "Refute $annualCase P$($periodIndex+1) $field" 0
    }
    $annualCount++
}
if ($annualCount -ne 40) { throw "Expected 40 Refute annual rows, reviewed $annualCount" }

$compareAnnual = Join-Path $PSScriptRoot '05-compare-attempt-1\going-concern.csv'
$compareLines = @(Import-Csv -LiteralPath $compareAnnual)
if ($compareLines.Count -ne 8) { throw 'Compare period 1 and 2 schedules incomplete' }
foreach ($item in $compareLines) {
    $row = $values["$($item.ID)8"].Annual[([int]$item.Period-1)]
    Assert-Near ([decimal]$item.Sales) $row.Sales 'Compare annual sales'
    Assert-Near ([decimal]$item.EBIT) $row.EBIT 'Compare annual operating income'
    Assert-Near ([decimal]$item.NetIncome) $row.NI 'Compare annual net income'
}

$jsonText = "[`n" + ($jsRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $jsonText
if ($decoded.Count -ne $outcomes.Count -or -not $jsonText.StartsWith('[')) { throw 'JSON is not a bare outcome array' }
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $entry = $decoded[$i]; $row = $outcomes[$i]
    $fields = ($entry.PSObject.Properties.Name | Sort-Object) -join ','
    if ($fields -ne 'fair_value,name,probability' -or $entry.name -ne $row.Name -or $entry.probability -is [string] -or $entry.fair_value -is [string]) { throw 'Incorrect JSON schema or order' }
    Assert-Near ([decimal]$entry.probability) $row.Probability 'JSON probability' 0
    Assert-Near ([decimal]$entry.fair_value) $row.Value 'JSON value' 0
}

# V1. Amounts carried at three decimal places for display; underlying values are unrounded.
$diagnosticSales = [decimal[]](7404,8373.2)
$diagnosticIncome = [decimal[]](90.564,597.8848)
foreach ($i in 0,1) {
    $licensed = $values.C8.Annual[$i]
    $gap = $diagnosticIncome[$i] - $licensed.NI
    $scale = ($diagnosticSales[$i]-$licensed.Sales)*$licensed.NI/$licensed.Sales
    $joint = $gap-$scale
    Assert-Near ([math]::Round($gap,3)) ([math]::Round($scale,3)+[math]::Round($joint,3)) 'Printed diagnostic gap' 0
    'V1 P{0}: gap {1:F3}, scale {2:F3}, combined basis and margin {3:F3}' -f ($i+1),$gap,$scale,$joint
}

'Probability {0:F12}; weighted from displayed inputs {1:F6}; rounded weighted value {2:F2}; full precision {3:F8}' -f $totalProbability,$printedValue,(Cents $printedValue),$weighted[8]
$jsonText
