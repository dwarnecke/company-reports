$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$labels = [ordered]@{A='Embedded Incumbent'; B='Multi-Plant Conversion'; C='Portable Procurement'; D='Liquidity Restructuring'}
$weights = [ordered]@{A=.55d; B=.25d; C=.15d; D=.05d}
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-summary.csv')
$steps = Import-Csv (Join-Path $PSScriptRoot '03-refute-steps.csv')
$lines = [collections.generic.list[string]]::new()

function Add-Table([string[]]$Headings, [object[]]$Rows) {
    $lines.Add('| ' + ($Headings -join ' | ') + ' |')
    $lines.Add('| ' + (($Headings | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($row in $Rows) { $lines.Add('| ' + ($row -join ' | ') + ' |') }
    $lines.Add('')
}

function Format-Detail($Amount) { ([decimal]$Amount).ToString('F1',$culture) }
function Format-Share($Amount) { ([decimal]$Amount).ToString('F2',$culture) }

$lines.Add('### Corrected annual schedules')
$lines.Add('')
$annual = foreach ($r in $schedules) {
    ,(@("$($r.ID)$($r.Period)") + @('Sales','EBIT','NI','DA','Capex','WCInvestment','ExtraInvestment','NetBorrow','OwnerCF','PV','OperatingAssets','OperatingLiab','Debt','Equity' | ForEach-Object { Format-Detail $r.$_ }))
}
Add-Table @('ID/P','Sales','EBIT','NI','D&A','Capex','Change in WC','Other investment','Net borrow','Owner CF','PV of CF','Op. assets','Op. liabilities','Debt','Equity') $annual
$lines.Add('### Corrected terminal schedules')
$lines.Add('')
$terminal = foreach ($r in ($values | Where-Object ID -ne D)) {
    ,(@($r.ID) + @('TerminalRevenue','TerminalEBIT','NOPAT','TerminalNI','TerminalInvestment','TerminalBorrow','TerminalCF','TerminalValue','PVExplicit','PVTerminal' | ForEach-Object { Format-Detail $r.$_ }))
}
Add-Table @('ID','Sales','EBIT','NOPAT','NI','Net investment','Net borrow','Owner CF','Terminal value','PV explicit','PV terminal') $terminal
$lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-corrected-schedules.md')
$lines.Clear()

$lines.Add('### Workings')
$lines.Add('')
$workings = foreach ($id in $labels.Keys) {
    ,@($id,(Format-Share $steps[0].$id),(Format-Share $steps[0].$id),(Format-Share $steps[-1].$id))
}
Add-Table @('Outcome','Published modeled value','Independent original value','Corrected recomputation') $workings
$lines.Add('### Consensus')
$lines.Add('')
$consensus = foreach ($r in (Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv'))) {
    ,@($r.Period,$r.Series,(Format-Detail $r.Revenue),(Format-Share $r.NetIncome),(Format-Share $r.EPS))
}
Add-Table @('Period','Series','Revenue','Net income','EPS') $consensus
$lines.Add('### Gaps')
$lines.Add('')
$consensusGaps = foreach ($r in (Import-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv'))) {
    ,@($r.Period,(Format-Share $r.NIGap),'Not computable',(Format-Share $r.Scale),('Not computable separately. Basis plus margin is ' + (Format-Share $r.BasisPlusMargin)))
}
Add-Table @('Period','Net income gap','Basis','Scale','Margin') $consensusGaps
$lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-comparison-tables.md')
$lines.Clear()

[decimal]$totalProbability = 0d
[decimal]$weighted = 0d
$jsonMembers = [collections.generic.list[string]]::new()
$outcomeTable = foreach ($r in $values) {
    $id = $r.ID
    $p = [decimal]$weights[$id]
    if (($p -ge .10d -and ($p % .05d) -ne 0d) -or ($p % .01d) -ne 0d) { throw "Probability step is invalid for $id" }
    $printed = [decimal]::Round([decimal]$r.Value,2)
    $totalProbability += $p
    $weighted += $p * $printed
    $jsonName = ConvertTo-Json -Compress -InputObject $labels[$id]
    $jsonMembers.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName, (Format-Share $p), (Format-Share $printed)))
    ,@($id,$labels[$id],(Format-Share $p),(Format-Share $printed))
}
if ([math]::Abs($totalProbability - 1d) -gt .000000001d) { throw 'Printed probabilities do not sum to one.' }
$json = "[`n" + ($jsonMembers -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $outcomeTable.Count) { throw 'JSON count mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $entry = $parsed[$i]
    $row = $outcomeTable[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $entry.name -ne $row[1] -or (Format-Share $entry.probability) -ne $row[2] -or (Format-Share $entry.fair_value) -ne $row[3]) { throw 'JSON differs from the table.' }
}
$lines.Add('### Sensitivities')
$lines.Add('')
$sensitivityTable = foreach ($r in (Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv'))) {
    ,(@($r.ID) + @('Minus100','Plus100','NoBorrow','HoldRatios' | ForEach-Object { Format-Share $r.$_ }))
}
Add-Table @('ID','Base minus 100 bp','Base plus 100 bp','Without new borrowing','Ratios held at the pre-fade year') $sensitivityTable
$lines.Add('### Outcome table')
$lines.Add('')
Add-Table @('ID','Name','Probability','Per-share value') $outcomeTable
$lines.Add(('**Weighted fair value $' + (Format-Share $weighted) + '**'))
$lines.Add('')
$lines.Add('### Change log')
$lines.Add('')
$findingForStage = @{Calendar='F1'; Contract='F2'; Principal='F3'; Final='F4'}
$changeTable = for ($i = 1; $i -lt $steps.Count; $i++) {
    $first = $steps[$i-1]; $after = $steps[$i]
    foreach ($id in $weights.Keys) {
        if ($first.$id -ne $after.$id) {
            $p = Format-Share $weights[$id]
            ,@($findingForStage[$after.Stage],$id,"$p -> $p",((Format-Share $first.$id) + ' -> ' + (Format-Share $after.$id)))
        }
    }
}
Add-Table @('Finding','ID','Probability before -> after','Value before -> after') $changeTable
$lines.Add('```json')
$lines.Add($json)
$lines.Add('```')
$lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-final-tables.md')
"Verified printed weighted value $weighted, which rounds to $(Format-Share $weighted), and the outcomes JSON."
