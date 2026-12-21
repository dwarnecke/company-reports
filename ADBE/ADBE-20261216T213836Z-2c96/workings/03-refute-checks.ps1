$ErrorActionPreference = 'Stop'
$original = Import-Csv -LiteralPath '02-model-valuation-Final.csv'
$replication = Import-Csv -LiteralPath '03-refute-values-Original.csv'
$latest = Import-Csv -LiteralPath '03-refute-values-Corrected.csv'
$forecast = Import-Csv -LiteralPath '03-refute-schedules-Corrected.csv'
$sensitivities = Import-Csv -LiteralPath '03-refute-sensitivities-Corrected.csv'
$longGrowth = [decimal]0.0325
$shareBillions = [decimal]0.385
$names = [ordered]@{A='Professional Workflow Retention';B='Adobe Workflow Automation';C='External Workflow Substitution'}
$size = @{A=@(35,48);B=@(43,70);C=@(25,29)}
$freezeAt = @{A=7;B=10;C=7}
$expectedWeighted = [decimal]369.60
$json = @'
[
  {"name": "Professional Workflow Retention", "probability": 0.50, "fair_value": 363.24},
  {"name": "Adobe Workflow Automation", "probability": 0.25, "fair_value": 559.39},
  {"name": "External Workflow Substitution", "probability": 0.25, "fair_value": 192.51}
]
'@

function Cell($values) { ($values | ForEach-Object { '{0:F2}' -f [decimal]$_ }) -join ' / ' }

[decimal]$printedWeighted = 0
[decimal]$originalPrintedWeighted = 0
[decimal]$unroundedDelta = 0
[decimal]$probability = 0
$objects = ConvertFrom-Json -InputObject $json
if ($objects.Count -ne $latest.Count) { throw 'JSON row count' }
for ($i=0; $i -lt $latest.Count; $i++) {
    $row = $latest[$i]
    $id = $row.ID
    $v0 = [decimal]$original[$i].Value
    $v1 = [decimal]$row.Value
    if ([math]::Abs($v0-[decimal]$replication[$i].Value) -gt [decimal]0.000000001) { throw 'Original not reproduced' }
    if ([math]::Abs(([decimal]$row.TerminalNOPAT*$longGrowth/[decimal]$row.R)-[decimal]$row.TerminalInvestment) -gt [decimal]0.000000001) { throw 'Terminal reinvestment mismatch' }
    $p = [decimal]$row.Probability
    if (($p % [decimal]0.05) -ne 0) { throw 'Probability step mismatch' }
    $before = [math]::Round($v0,2)
    $after = [math]::Round($v1,2)
    if (($objects[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $objects[$i].name -ne $names[$id] -or [decimal]$objects[$i].probability -ne $p -or [decimal]$objects[$i].fair_value -ne $after) { throw 'JSON and model mismatch' }
    $printedWeighted += $p*$after
    $originalPrintedWeighted += $p*$before
    $unroundedDelta += $p*($v1-$v0)
    $probability += $p
    $periods = @($forecast | Where-Object ID -eq $id)
    foreach ($f in $periods) {
        $difference = [decimal]$f.OperatingAssets-[decimal]$f.OperatingLiabilities-[decimal]$f.Debt-[decimal]$f.Equity
        if ([math]::Abs($difference) -gt [decimal]0.000000001) { throw "Balance mismatch in $id P$($f.Period)" }
        $owner = [decimal]$f.NI+[decimal]$f.DA-[decimal]$f.Capex-[decimal]$f.WCI-[decimal]$f.OtherInvestment+[decimal]$f.Borrowing
        if ([math]::Abs($owner-[decimal]$f.Owner) -gt [decimal]0.000000001) { throw "Owner cash flow mismatch in $id P$($f.Period)" }
    }
    $p5Gap = ([decimal]$periods[4].Revenue/[decimal]$size[$id][0])-1
    $p10Gap = ([decimal]$periods[9].Revenue/[decimal]$size[$id][1])-1
    $prefade = $periods[$freezeAt[$id]-1]
    $last = $periods[-1]
    $incrementalMargin = ([decimal]$last.EBIT-[decimal]$periods[0].EBIT)/([decimal]$last.Revenue-[decimal]$periods[0].Revenue)
    '{0} {1:F2} -> {2:F2}, P5/P10 gaps {3:P2}/{4:P2}, P{5} margin {6:P2}, last growth {7:P2}, incremental operating margin {8:P2}' -f $id,$before,$after,$p5Gap,$p10Gap,$prefade.Period,[decimal]$prefade.Margin,([decimal]$last.Revenue/[decimal]$periods[-2].Revenue-1),$incrementalMargin
}
if ([math]::Abs($probability-1) -gt [decimal]0.000000001 -or [math]::Round($printedWeighted,2) -ne $expectedWeighted) { throw 'Final totals' }
"Weighted from printed rows $([math]::Round($printedWeighted,2)), from original rows $([math]::Round($originalPrintedWeighted,2)), unrounded correction $unroundedDelta"

$table = foreach ($f in ($forecast | Where-Object Period -ne '1')) {
    $netInvestment = [decimal]$f.Capex - [decimal]$f.DA + [decimal]$f.WCI + [decimal]$f.OtherInvestment
    '| {0} / {1} | {2} | {3:F2} | {4:P2} | {5:F2} | {6} | {7} | {8} |' -f
        $f.ID,$f.Period,(Cell @($f.Creative,$f.Productivity,$f.CXO,$f.Other)),[decimal]$f.Revenue,[decimal]$f.Margin,[decimal]$f.NI,
        (Cell @($netInvestment,$f.Borrowing)),(Cell @($f.Owner,$f.PV)),(Cell @($f.OperatingAssets,$f.OperatingLiabilities,$f.Debt,$f.Equity))
}
$header = @(
    '| ID / P | Creative / Docs / CXO / Other | Revenue | EBIT margin | Net income | Net investment / Net borrowing | Owner cash / PV | Assets / Op. liabilities / Debt / Equity |',
    '|---|---:|---:|---:|---:|---:|---:|---:|'
)
$header + $table | Set-Content -Encoding utf8 -LiteralPath '03-refute-annual-schedules.md'
$header + $table
$sensitivities | ForEach-Object { $_.ID + ' ' + (Cell @($_.LowerRate,$_.HigherRate,$_.NoNewDebt,$_.Frozen)) }

