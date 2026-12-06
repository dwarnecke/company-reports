param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture
[decimal]$expectedWeighted = 202.48
[decimal]$probTolerance = 0.000000001
$issuerName = [ordered]@{A='Custom Silicon Compounds'; B='Rack Platform Wins'; C='Design Wins Erode'; D='VMware Renewals Break'; E='Lease Credit Breaks'; F='Broadcom Restructures'; G='Compute Payback Fails'}
$publishedCents = [ordered]@{A=[decimal]231.12; B=[decimal]292.46; C=[decimal]115.03; D=[decimal]203.60; E=[decimal]145.49; F=[decimal]0.00; G=[decimal]136.70}
$publishedProbs = [ordered]@{A=[decimal]0.35; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.10; E=[decimal]0.10; F=[decimal]0.02; G=[decimal]0.08}
[decimal]$outsideStart = 33.089
[decimal[]]$outsideEnd = @(35.6,75.6,143.6)
[decimal[]]$outsideWeights = @(0.35,0.45,0.20)
[decimal]$outsideReportedValue = 315.02
[decimal]$outsideDebt = 35.444
[decimal]$outsideShares = 4.887
[decimal]$outsideTerminalMultiple = 25
[decimal]$shareBasis = 4.894629865
[decimal]$referenceTax = 0.18
$referencePeriods = 10
$caseOrder = @('A','B','C','D','E','F','G')
$rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv'))
$original = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv'))
if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal check failed' }
if ($rows.Count -ne 7 -or ($rows.ID -join ',') -ne ($caseOrder -join ',')) { throw 'Invalid outcome IDs' }
[decimal]$prob = 0
[decimal]$weighted = 0
$details = foreach ($row in $rows) {
    $id = $row.ID
    [decimal]$p = $row.Probability
    [decimal]$v = $row.Value
    if ($issuerName[$id] -cne $row.Name -or $v -ne $publishedCents[$id] -or $p -ne $publishedProbs[$id]) { throw "Table mismatch $id" }
    if ($p -lt 0 -or $p -gt 1 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) -or $p % [decimal]0.01 -ne 0) {
        throw "Invalid probability $id"
    }
    [decimal]$oldValue = ($original | Where-Object ID -EQ $id).Value
    if ([decimal]::Round($oldValue,2) -ne $v) { throw "Change log missing $id" }
    $prob += $p
    $weighted += $p*$v
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$p.ToString('0.00',$invariant),$v.ToString('0.00',$invariant)
}
if ([math]::Abs($prob-1) -gt $probTolerance) { throw 'Probability total failed' }
if ([decimal]::Round($weighted,2) -ne $expectedWeighted) { throw 'Weighted value mismatch' }
$json = "[`r`n" + ($details -join ",`r`n") + "`r`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 7) { throw 'JSON must be a seven-object array' }
for ($i = 0; $i -lt 7; $i++) {
    $unit = $parsed[$i]
    $caseId = $caseOrder[$i]
    if (($unit.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $unit.name -cne $issuerName[$caseId] -or [decimal]$unit.fair_value -ne $publishedCents[$caseId] -or
        [decimal]$unit.probability -ne $publishedProbs[$caseId]) { throw "Invalid JSON content $caseId" }
}
"Probability $prob and table-weighted value $weighted"

foreach ($testRate in @([decimal]0.05,[decimal]0.097)) {
    [decimal]$amount = 0
    if ($testRate -eq [decimal]0.05) { $denom = $outsideShares } else { $denom = $shareBasis }
    for ($i = 0; $i -lt $outsideEnd.Count; $i++) {
        [decimal]$futureCash = $outsideEnd[$i]
        [decimal]$factor = 1
        [decimal]$pv = 0
        foreach ($p in 1..$referencePeriods) {
            $factor *= 1+$testRate
            $pv += ($outsideStart+($futureCash-$outsideStart)*$p/$referencePeriods)/$factor
        }
        $amount += $outsideWeights[$i]*($pv+$outsideTerminalMultiple*$futureCash/$factor-$outsideDebt)/$denom
    }
    "Outside DCF using rounded inputs at rate $testRate and shares ${denom} = $amount"
}
"Share-only rebase " + ($outsideReportedValue*$outsideShares/$shareBasis)
$json
if ($WriteFiles) {
    Set-Content -Value $json -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
}

