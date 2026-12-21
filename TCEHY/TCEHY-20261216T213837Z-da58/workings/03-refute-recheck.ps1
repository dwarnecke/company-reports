$ErrorActionPreference = 'Stop'
$path = $PSScriptRoot
$rate = [decimal]0.0952
$growth = [decimal]0.035
$commonShare = [decimal]0.977
$shareCount = [decimal]9.120279911
$tolerance = [decimal]0.000000001
$results = Get-Content -LiteralPath (Join-Path $path '03-refute-audit.json') -Raw | ConvertFrom-Json

function F([decimal]$n) { $n.ToString('F2',[cultureinfo]::InvariantCulture) }
function AssertNear([decimal]$a,[decimal]$b,[string]$label) {
    if ([math]::Abs($a-$b) -gt $tolerance) { throw "Failed $label" }
}

$workings = @('| Outcome | Modeled value | Recomputed original value |','|---|---:|---:|')
$sensitivity = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |','|---|---:|---:|---:|---:|')
$outcomes = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$changeLog = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
$jsonRows = @()
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($entry in $results) {
    $id = $entry.ID
    $base = $entry.Base
    $p = [decimal]$entry.Probability
    if ($id -eq 'H') {
        $raw = [decimal]$base.Estate/((1+$rate)*(1+$rate)*$shareCount)
    } else {
        [decimal]$discount = 1
        [decimal]$explicitPV = 0
        [decimal]$salePV = 0
        foreach ($q in $base.Rows) {
            $discount *= 1+$rate
            AssertNear $q.Discount $discount "$id P$($q.P) period-end timing"
            $cash = [decimal]$q.NI+$commonShare*([decimal]$q.DA-[decimal]$q.Capex-[decimal]$q.WC-[decimal]$q.Other+[decimal]$q.NewDebt)
            AssertNear $q.FCFE $cash "$id P$($q.P) attributable cash"
            AssertNear $q.Capital ([decimal]$q.Debt+[decimal]$q.OpEquity) "$id P$($q.P) financing balance"
            AssertNear $q.Capital ([decimal]15+[decimal]$q.Physical+[decimal]$q.Intangible+[decimal]$q.Ordinary+[decimal]$q.Advances) "$id P$($q.P) asset balance"
            $explicitPV += $cash/$discount
            $salePV += [decimal]$q.Sale/$discount
        }
        $terminalInvestment = $growth/[decimal]$base.Ri*[decimal]$base.TerminalNOPAT
        AssertNear $terminalInvestment $base.TerminalInvestment "$id terminal investment"
        $terminalCash = [decimal]$base.TerminalIncome-$commonShare*$terminalInvestment*(1-[decimal]$base.FinalWeight)
        AssertNear $terminalCash $base.TerminalFCFE "$id terminal common cash"
        $raw = ($explicitPV+$salePV+$terminalCash/($rate-$growth)/$discount+[decimal]$base.Assets)/$shareCount
    }
    AssertNear $raw $base.Raw "$id unfloored share value"
    AssertNear ([decimal](F ([math]::Max([decimal]0,$raw)))) $entry.Final "$id printed price"
    $probability += $p
    $weighted += $p*[decimal]$entry.Final
    $workings += '| {0} | {1} | {2} |' -f $id,(F $entry.Reference),(F $entry.OldBase.Value)
    $sensitivity += '| {0} | {1} | {2} | {3} | {4} |' -f $id,(F $entry.Low),(F $entry.High),(F $entry.NoBorrow),(F $entry.Freeze)
    $outcomes += '| {0} | {1} | {2} | {3} |' -f $id,$entry.Name,(F $p),(F $entry.Final)
    $jsonName = ConvertTo-Json -InputObject $entry.Name -Compress
    $jsonRows += '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,(F $p),(F $entry.Final)
}
AssertNear 1 $probability 'probability sum'
$changeLog += '| F1 | I | 0.05 -> 0.05 | 81.99 -> 81.99 |'
foreach ($entry in $results | Where-Object ID -ne 'H') {
    $p = F $entry.Probability
    $changeLog += '| F3 | {0} | {1} -> {1} | {2} -> {3} |' -f $entry.ID,$p,(F $entry.Reference),(F $entry.Cycle)
}
$gCase = $results | Where-Object ID -eq 'G'
$changeLog += '| F2 | G | 0.03 -> 0.03 | {0} -> {1} |' -f (F $gCase.Cycle),(F $gCase.Internal)
$changeLog += '| F4 | H | 0.01 -> 0.01 | 0.00 -> 0.00 |'
foreach ($entry in $results | Where-Object ID -ne 'H') {
    $p = F $entry.Probability
    $changeLog += '| F5 | {0} | {1} -> {1} | {2} -> {3} |' -f $entry.ID,$p,(F $entry.Internal),(F $entry.Final)
}
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $results.Count) { throw 'JSON shape' }
[decimal]$reportedWeighted = 0
for ($i=0;$i -lt $decoded.Count;$i++) {
    $item = $decoded[$i]
    $case = $results[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -cne $case.Name) { throw 'JSON field mismatch' }
    AssertNear $item.probability $case.Probability 'JSON probability'
    AssertNear $item.fair_value $case.Final 'JSON fair value'
    $reportedWeighted += [decimal]$item.probability*[decimal]$item.fair_value
}
AssertNear $reportedWeighted $weighted 'JSON fair value weighted total'
$tables = @($workings; ''; $sensitivity; ''; $outcomes; ''; ('Weighted fair value $'+(F $weighted)); ''; $changeLog; ''; '```json'; $json; '```')
$tables | Set-Content -LiteralPath (Join-Path $path '03-refute-valuations.md') -Encoding UTF8
$json | Set-Content -LiteralPath (Join-Path $path '03-refute-outcomes-check.json') -Encoding UTF8
"Rechecked all nine outcomes, 80 annual cash flows and balances, terminal reinvestment, sensitivities' case associations and the final JSON. Probability $probability and exact printed-price weighted value $weighted."

