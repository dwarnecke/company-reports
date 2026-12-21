$ErrorActionPreference='Stop'
$engine="$PSScriptRoot/03-refute-independent.ps1"
$folder=$PSScriptRoot
$stages=@(0..3 | ForEach-Object { ,@(& $engine -Through $_ -Mode SummaryObjects) })
$names=[ordered]@{ A='Replacement Supply'; B='Demand Substitution'; C='Constrained Supply'; D='Stabroek Reset'; E='Contracted Power'; F='Balance Sheet Failure'; G='Producer Competition' }
$filedModelValues=@{ A=[decimal]97.66; B=[decimal]46.29; C=[decimal]143.19; D=[decimal]86.91; E=[decimal]98.18; F=[decimal]0 }
$stages | ForEach-Object { $_[-1] | Format-List Stage,Debt,Cash,Excess,Weighted,RoundedFromRows }
$initial=@($stages[0] | Where-Object {$_.PSObject.Properties['Value']})
$final=@($stages[3] | Where-Object {$_.PSObject.Properties['Value']})
$sens=@($stages[3] | Where-Object {$_.PSObject.Properties['Minus']})
$detail=@(& $engine -Through 3 -Mode Objects)
$constants=$stages[3][-1]
$gRate=[decimal]0.02
$one=[decimal]1
foreach($case in ($final | Where-Object ID -ne 'F')){
    $annual=@($detail | Where-Object ID -eq $case.ID)
    if($annual.Count -ne 10){throw "Annual row count for $($case.ID)"}
    $pv=[decimal]0; $discount=$one
    foreach($row in $annual){
        $discount=$discount/($one+$constants.Rate)
        $ownerCash=$row.NI+$row.DD-$row.Capex-$row.WCInv-$row.OtherInv+$row.Borrow
        $balance=$row.PPE+$row.NWC+$row.Other-$row.Debt-$row.Equity
        if([math]::Abs($ownerCash-$row.OCF) -gt [decimal]0.000000001 -or [math]::Abs($balance) -gt [decimal]0.000000001){throw "Cash or balance $($case.ID), $($row.Period)"}
        $pv+=$ownerCash*$discount
    }
    $terminalInvestment=$gRate/$case.R*$case.TermNOPAT
    $terminalOwnerCash=$case.TermNI-(1-$constants.L)*$terminalInvestment
    $pv+=$terminalOwnerCash/($constants.Rate-$gRate)*$discount
    $perShare=($pv+$constants.Excess)/$constants.Shares
    if([math]::Abs($case.Value-$perShare) -gt [decimal]0.000000001){throw "Valuation recheck $($case.ID)"}
}
$detail | Export-Csv -LiteralPath "$folder/03-refute-final-annual.csv" -NoTypeInformation -Encoding utf8
$tables=[Collections.Generic.List[string]]::new()
function AddTable([string]$header,[string]$alignment,[string[]]$body) {
    $tables.Add($header); $tables.Add($alignment)
    foreach($line in $body){$tables.Add($line)}
    $tables.Add('')
}
AddTable '| P | A | B | C | D | E |' '|---:|---|---|---|---|---|' @(foreach($p in 1..10){
    $rows=$detail | Where-Object {$_.Period -eq $p -and $_.ID -in @('A','B','C','D','E')}
    $cells=@($rows | ForEach-Object {'{0:F2} / {1:F2} / {2:F2} / {3:F2} / {4:F2}' -f $_.NI,$_.OCF,$_.PV,$_.Debt,$_.Equity})
    "| $p | $($cells -join ' | ') |"
})
AddTable '| ID | P1 Energy EBIT | P1 interest | P1 tax | P1 NCI |' '|---|---:|---:|---:|---:|' @($detail | Where-Object Period -eq 1 | ForEach-Object {
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} |' -f $_.ID,$_.FuelEbit,$_.Interest,$_.Tax,$_.NCI
})
$g=$detail | Where-Object ID -eq 'G'
AddTable '| P | Brent / boe/d | Upstream | Energy | Chemical | Specialty | Corporate EBIT | Sales | EBIT / margin % |' '|---:|---:|---:|---:|---:|---:|---:|---:|---:|' @($g | ForEach-Object {
    '| {0} | {1:F1} / {2:F2} | {3:F1} / {4:F1} | {5:F1} / {6:F1} | {7:F1} / {8:F1} | {9:F1} / {10:F1} | {11:F1} | {12:F1} | {13:F1} / {14:F1} |' -f $_.Period,$_.Oil,$_.Boe,$_.UpRev,$_.UpEbit,$_.FuelRev,$_.FuelEbit,$_.ChemRev,$_.ChemEbit,$_.SpecRev,$_.SpecEbit,$_.CorpEbit,$_.Sales,$_.EBIT,($_.Margin*100)
})
AddTable '| P | Interest / tax / NCI | NI | D&A | Capex | NWC investment | Other investment | Borrowing | Owner cash | Discounted cash |' '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|' @($g | ForEach-Object {
    '| {0} | {1:F2} / {2:F2} / {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $_.Period,$_.Interest,$_.Tax,$_.NCI,$_.NI,$_.DD,$_.Capex,$_.WCInv,$_.OtherInv,$_.Borrow,$_.OCF,$_.PV
})
AddTable '| P | PP&E | NWC | Other net operating assets | Invested capital | Debt | Common equity |' '|---:|---:|---:|---:|---:|---:|---:|' @($g | ForEach-Object {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} |' -f $_.Period,$_.PPE,$_.NWC,$_.Other,$_.Capital,$_.Debt,$_.Equity
})
AddTable '| ID | R % | Terminal NOPAT | Terminal NI | Terminal net investment | Terminal borrowing | Terminal owner cash | PV explicit | PV terminal |' '|---|---:|---:|---:|---:|---:|---:|---:|---:|' @($final | Where-Object ID -ne 'F' | ForEach-Object {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} |' -f $_.ID,($_.R*100),$_.TermNOPAT,$_.TermNI,$_.TermInvest,$_.TermBorrow,$_.TermCF,$_.Explicit,$_.Tail
})
$tables | Set-Content -LiteralPath "$folder/03-refute-changed-schedules.md" -Encoding utf8
$tables.Clear()
AddTable '| Outcome | Modeled value | Your recomputed value |' '|---|---:|---:|' @($initial | ForEach-Object {
    $original=$filedModelValues[$_.ID]
    if ($original -ne [decimal]::Round($_.Value,2)){throw "Prior model reproduction mismatch $($_.ID)"}
    '| {0} | {1:F2} | {2:F2} |' -f $_.ID,$original,$_.Value
})
AddTable '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |' '|---|---:|---:|---:|---:|' @($sens | Where-Object ID -ne 'F' | ForEach-Object {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $_.ID,$_.Minus,$_.Plus,$_.NoBorrow,$_.Freeze
})
AddTable '| ID | Name | Probability | Per-share value |' '|---|---|---:|---:|' @($final | ForEach-Object {
    '| {0} | {1} | {2:F2} | {3:F2} |' -f $_.ID,$names[$_.ID],$_.P,$_.Value
})
AddTable '| Finding | ID | Probability before -> after | Value before -> after |' '|---|---|---|---|' @(foreach($stage in 1..3){
    $before=@($stages[$stage-1] | Where-Object {$_.PSObject.Properties['Value']})
    $after=@($stages[$stage] | Where-Object {$_.PSObject.Properties['Value']})
    foreach($item in $after){
        $old=$before | Where-Object ID -eq $item.ID
        if(-not $old){'| F{0} | {1} | 0.00 -> {2:F2} | New -> {3:F2} |' -f $stage,$item.ID,$item.P,$item.Value; continue}
        if($old.P -ne $item.P -or $old.Value -ne $item.Value){
            '| F{0} | {1} | {2:F2} -> {3:F2} | {4:F2} -> {5:F2} |' -f $stage,$item.ID,$old.P,$item.P,$old.Value,$item.Value
        }
    }
})
$culture=[Globalization.CultureInfo]::InvariantCulture
$jsonRows=@($final | ForEach-Object {
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$_.ID],([decimal]$_.P).ToString('0.00',$culture),([decimal]$_.Value).ToString('0.00',$culture)
})
$json="[`n"+($jsonRows -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $final.Count){throw 'JSON row count'}
$sum=[decimal]0; $weighted=[decimal]0
for($i=0;$i -lt $parsed.Count;$i++){
    $line=$parsed[$i]; $case=$final[$i]; $p=[decimal]$line.probability
    if(($line.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'JSON schema'}
    if ($line.name -ne $names[$case.ID] -or $p -ne [decimal]$case.P -or [decimal]$line.fair_value -ne [decimal]::Round($case.Value,2)){throw 'JSON table mismatch'}
    if($p -ge [decimal]0.10 -and $p%[decimal]0.05 -ne 0){throw 'Probability increment'}
    if($p%[decimal]0.01 -ne 0){throw 'Probability increment'}
    $sum+=$p; $weighted+=$p*[decimal]$line.fair_value
}
if([math]::Abs($sum-1) -gt [decimal]0.000000001 -or [decimal]::Round($weighted,2) -ne $stages[-1][-1].RoundedFromRows){throw 'Final weighted value check'}
$tables.Add(('Weighted value from printed shares: {0:F4}, or {1:F2}; probability: {2:F2}.' -f $weighted,$weighted,$sum))
$tables.Add(''); $tables.Add('```json'); $tables.Add($json); $tables.Add('```')
$tables | Set-Content -LiteralPath "$folder/03-refute-final-tables.md" -Encoding utf8
$tables
