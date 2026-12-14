$ErrorActionPreference = 'Stop'
# USD millions, shares in millions. MarketScreener annual and quarterly tables, December 11 retrieval.
$marketInputs = [ordered]@{
    FY26Sales=3503d; FY27Sales=3506d; FY28Sales=3583d
    Q426Sales=892.2d; Q427Sales=903.5d; Q128Sales=867.4d; Q228Sales=897.2d; Q328Sales=852.4d
    FY26NI=47.07d; FY27NI=65.6d; FY28NI=66.24d; Q426NI=25.35d; Q427NI=32.4d
}
$shares = 199.153678d
$tail = 20d/92d
$cases = [ordered]@{A='Workflow Recovery';B='Competitive Erosion';C='Wellspect Divestiture';D='Financial Restructuring'}
$path = $PSScriptRoot
$rows = Import-Csv -LiteralPath (Join-Path $path '03-refute-schedules.csv')
$vals = Import-Csv -LiteralPath (Join-Path $path '03-refute-values.csv') | Where-Object Stage -eq '4'
$changes = Import-Csv -LiteralPath (Join-Path $path '03-refute-changes.csv')
$consensus28Q4Sales = $marketInputs.FY28Sales-$marketInputs.Q128Sales-$marketInputs.Q228Sales-$marketInputs.Q328Sales
$consensus28Q4NI = $marketInputs.FY28NI*$marketInputs.Q427NI/$marketInputs.FY27NI
$benchmarks = @(
    @{Sales=$marketInputs.FY27Sales+$tail*($marketInputs.Q426Sales-$marketInputs.Q427Sales)
      NI=$marketInputs.FY27NI+$tail*($marketInputs.Q426NI-$marketInputs.Q427NI)},
    @{Sales=$marketInputs.FY28Sales+$tail*($marketInputs.Q427Sales-$consensus28Q4Sales)
      NI=$marketInputs.FY28NI+$tail*($marketInputs.Q427NI-$consensus28Q4NI)}
)
$working = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
for ($p=1; $p -le 2; $p++) {
    $point = $benchmarks[$p-1]
    $working.Add([pscustomobject]@{Period=$p;Series='Rebased consensus';Revenue=$point.Sales;NI=$point.NI;EPS=$point.NI/$shares})
    $b = $rows | Where-Object { $_.ID -eq 'B' -and [int]$_.P -eq $p }
    $probD = [decimal](($vals | Where-Object ID -eq 'D').Probability)
    $weightedSales = 0d
    $weightedNI = 0d
    foreach ($id in @('A','B','C')) {
        $entry = $rows | Where-Object { $_.ID -eq $id -and [int]$_.P -eq $p }
        $probability = [decimal](($vals | Where-Object ID -eq $id).Probability)
        $caseSales = [decimal]$entry.Revenue
        $caseNI = [decimal]$entry.NetIncome
        $weightedSales += $probability*$caseSales
        $weightedNI += $probability*$caseNI
        if ($id -in @('A','B')) {
            $working.Add([pscustomobject]@{Period=$p;Series=$cases[$id];Revenue=$caseSales;NI=$caseNI;EPS=$caseNI/$shares})
            $gap = $point.NI-$caseNI
            $scale = ($point.Sales-$caseSales)*$caseNI/$caseSales
            $gaps.Add([pscustomobject]@{Period=$p;ID=$id;Gap=$gap;Scale=$scale;BasisPlusMargin=$gap-$scale})
        }
    }
    $illustrativeSales = $weightedSales+$probD*[decimal]$b.Revenue
    $illustrativeNI = $weightedNI+$probD*[decimal]$b.NetIncome
    $working.Add([pscustomobject]@{Period=$p;Series='Weighted with B proxy before default';Revenue=$illustrativeSales;NI=$illustrativeNI;EPS=$illustrativeNI/$shares})
    $working.Add([pscustomobject]@{Period=$p;Series='Weighted conditional on going concern';Revenue=$weightedSales/(1d-$probD);NI=$weightedNI/(1d-$probD);EPS=$weightedNI/(1d-$probD)/$shares})
}
$working | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-gaps.csv')
$working | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
'Implied FY2028 Q4 revenue {0:0.00} and net income proxy {1:0.00}.' -f $consensus28Q4Sales,$consensus28Q4NI

# Convert numbers to invariant-culture strings for exact Markdown and JSON cent presentation.
$inv = [System.Globalization.CultureInfo]::InvariantCulture
$nl = [Environment]::NewLine
$table = [System.Collections.Generic.List[string]]::new()
$objects = [System.Collections.Generic.List[string]]::new()
$table.Add('| ID | Name | Probability | Per-share value |')
$table.Add('|---|---|---:|---:|')
$probTotal = 0d
$weightedFromTable = 0d
foreach ($result in $vals) {
    $probability = [decimal]$result.Probability
    $value = [decimal]::Round([decimal]$result.Value,2,[MidpointRounding]::AwayFromZero)
    if ($probability -ge 0.10d -and $probability % 0.05d -ne 0d) { throw 'Probability step failure.' }
    if ($probability -lt 0.10d -and $probability % 0.01d -ne 0d) { throw 'Probability step failure.' }
    $probTotal += $probability
    $weightedFromTable += $probability*$value
    $probPrinted = $probability.ToString('0.00',$inv)
    $valuePrinted = $value.ToString('0.00',$inv)
    $table.Add(('| {0} | {1} | {2} | {3}{4} |' -f $result.ID,$cases[$result.ID],$probPrinted,[char]36,$valuePrinted))
    $objects.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $cases[$result.ID],$probPrinted,$valuePrinted))
    $lastChange = $changes | Where-Object ID -eq $result.ID | Select-Object -Last 1
    if (-not $lastChange -or [math]::Abs([decimal]$lastChange.To-[decimal]$result.Value) -gt 0.000000001d) { throw 'Change log does not match corrected values.' }
}
if ([math]::Abs($probTotal-1d) -gt 0.000000001d) { throw 'Total probability failure.' }
$payload = '['+$nl+($objects -join (','+$nl))+$nl+']'
$roundTrip = $payload | ConvertFrom-Json
if ($roundTrip.Count -ne $cases.Count) { throw 'Unexpected outcome count.' }
$jsonWeighted = 0d
for ($n=0; $n -lt $roundTrip.Count; $n++) {
    $parsed = $roundTrip[$n]
    $expected = $vals[$n]
    $printedCells = $table[$n+2].Split('|').Trim()
    if (($parsed.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $printedCells[1] -ne $expected.ID -or
        $printedCells[2] -ne $parsed.name -or
        [decimal]$printedCells[3] -ne [decimal]$parsed.probability -or
        [decimal]$printedCells[4].Substring(1) -ne [decimal]$parsed.fair_value -or
        $parsed.name -ne $cases[$expected.ID] -or [decimal]$parsed.probability -ne [decimal]$expected.Probability -or
        [decimal]$parsed.fair_value -ne [decimal]::Round([decimal]$expected.Value,2,[MidpointRounding]::AwayFromZero)) {
        throw 'JSON and outcome table differ.'
    }
    $jsonWeighted += [decimal]$parsed.probability*[decimal]$parsed.fair_value
}
if ($jsonWeighted -ne $weightedFromTable) { throw 'JSON weighted value does not tie.' }
$weightedPrinted = ([decimal]::Round($weightedFromTable,2,[MidpointRounding]::AwayFromZero)).ToString('0.00',$inv)
$report = ($table -join $nl)+$nl+$nl+'**Weighted fair value** $'+$weightedPrinted+$nl+$nl+'~~~json'+$nl+$payload+$nl+'~~~'
$report | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-verified-outcomes.md')
'Probabilities {0:0.00}. Weighted recomputation from cent values {1:0.0000}, or {2} at presentation precision.' -f $probTotal,$weightedFromTable,$weightedPrinted
$report
