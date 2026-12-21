$ErrorActionPreference = 'Stop'
$res = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-results.csv'))
$terminal = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-terminals.csv'))
$original = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-original-terminal-check.csv'))
$consensus = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv'))
$basis = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus-basis.csv'))
$invariant = [cultureinfo]::InvariantCulture
$items = @(foreach($row in $res) {
    $prob = ([decimal]$row.Probability).ToString('F2',$invariant)
    $value = ([decimal]$row.Corrected).ToString('F2',$invariant)
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,$prob,$value
})
$json = '[' + [Environment]::NewLine + ($items -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$check = $json | ConvertFrom-Json
if ($check.Count -ne $res.Count) { throw 'Outcome count differs' }
[decimal]$sum = 0
[decimal]$weighted = 0
for ($i=0; $i -lt $check.Count; $i++) {
    $item = $check[$i]
    $row = $res[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -cne $row.Name -or [decimal]$item.probability -ne [decimal]$row.Probability -or [decimal]$item.fair_value -ne [math]::Round([decimal]$row.Corrected,2)) { throw 'Outcome JSON differs from the table' }
    $sum += [decimal]$item.probability
    $weighted += [decimal]$item.fair_value * [decimal]$item.probability
    if ([decimal]$item.probability -ge [decimal]0.10 -and [decimal]$item.probability % [decimal]0.05 -ne 0) { throw 'Probability step mismatch' }
}
if ($sum -ne 1 -or [math]::Round($weighted,2) -ne [decimal]25.77) { throw 'Total or weighted value differs' }

$tables = @(
    '# IONS refute valuation tables'
    ''
    '| Outcome | Prior model | Independent reproduction | After F1 | Final per share |'
    '|---|---:|---:|---:|---:|'
    foreach ($item in $res) {
        '| {0} | {1:F2} | {1:F2} | {2:F2} | {3:F2} |' -f $item.Id,[decimal]$item.Original,[decimal]$item.AfterDebt,[decimal]$item.Corrected
    }
    ''
    '| ID | Terminal NOPAT | Terminal investment | Terminal borrowing | Base Gordon PV | Interest adjustment PV | Change in finite tax PV | Restricted listed equity PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    for ($i=0; $i -lt $terminal.Count; $i++) {
        $x=$terminal[$i]; $y=$original[$i]
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $x.Id,[decimal]$x.Nopat,[decimal]$x.Investment,[decimal]$x.NewDebt,[decimal]$x.TVPV,[decimal]$x.InterestAdjustment,([decimal]$x.TaxPV-[decimal]$y.TaxPV),[decimal]$x.RestrictedPV
    }
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    for ($i=0; $i -lt $consensus.Count; $i++) {
        $c=$consensus[$i];$b=$basis[$i]
        '| {0} | MarketScreener, rebased | {1:F2} | {2:F2} | {3:F2} |' -f $c.Period,[decimal]$c.ConsensusSales,[decimal]$c.ConsensusNI,[decimal]$c.ConsensusEPS
        '| {0} | Going-concern conditional weighted | {1:F2} | {2:F2} | {3:F2} |' -f $c.Period,[decimal]$c.SolventWeightedSales,[decimal]$c.SolventWeightedNi,[decimal]$c.SolventWeightedEps
        '| {0} | Model A | {1:F2} | {2:F2} | {3:F2} |' -f $c.Period,[decimal]$b.ASales,[decimal]$b.ANI,[decimal]$b.AEPS
    }
    ''
    '| ID | Lower r | Higher r | No new borrowing | P7 ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($item in $res) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $item.Id,[decimal]$item.Down,[decimal]$item.Up,[decimal]$item.NoBorrow,[decimal]$item.HoldRatios
    }
    ''
    '| ID | Name | Probability | Fair value |'
    '|---|---|---:|---:|'
    foreach ($item in $res) {
        '| {0} | {1} | {2:F2} | {3:F2} |' -f $item.Id,$item.Name,[decimal]$item.Probability,[decimal]$item.Corrected
    }
    ''
    'Weighted printed value {0:F6} and probability {1:F2}.' -f $weighted,$sum
    ''
    '| Finding | ID | Probability before to after | Value before to after |'
    '|---|---|---:|---:|'
    foreach ($item in $res[0..7]) {
        '| F1 | {0} | {1:F2} to {1:F2} | {2:F2} to {3:F2} |' -f $item.Id,[decimal]$item.Probability,[decimal]$item.Original,[decimal]$item.AfterDebt
    }
    foreach ($item in $res) {
        '| F2 | {0} | {1:F2} to {1:F2} | {2:F2} to {3:F2} |' -f $item.Id,[decimal]$item.Probability,[decimal]$item.AfterDebt,[decimal]$item.Corrected
    }
    ''
    '```json'
    $json
    '```'
)
$tables | Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$tables
