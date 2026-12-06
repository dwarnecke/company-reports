$ErrorActionPreference='Stop'
$results=Import-Csv ./03-refute-outcomes.csv
$annual=Import-Csv ./03-refute-schedules.csv
$legacy=Import-Csv ./03-refute-original-rebuild.csv
$term=Import-Csv ./03-refute-terminal.csv
function SumOf($vals) { $v=0d; foreach($x in $vals) { $v += [decimal]$x }; $v }
function IndexForecast($id,$period) { $annual | Where-Object { $_.ID -eq $id -and $_.Period -eq $period } }
if ($annual.Count -ne 60) { throw 'Expected 60 operating schedules' }
$largestBalance=0d
foreach($a in $annual) {
    $cash=[decimal]$a.NI+[decimal]$a.DA-[decimal]$a.Capex-[decimal]$a.WcInvestment-
        [decimal]$a.OtherInvestment+[decimal]$a.SalesProceeds+[decimal]$a.NetBorrow
    if ([math]::Abs($cash-[decimal]$a.FCFE) -gt .000000001d) { throw 'Owner cash error' }
    $assets=[decimal]$a.FixedCapital+[decimal]$a.WorkingCapital+[decimal]$a.OpCash+[decimal]$a.OtherCapital
    $funding=[decimal]$a.Debt+[decimal]$a.Equity
    $largestBalance=[math]::Max($largestBalance,[math]::Abs($assets-$funding))
}
if ($largestBalance -gt .000000001d) { throw 'Operating balance error' }
foreach($a in $term | Where-Object ID -ne F) {
    if ([math]::Abs(.02d/[decimal]$a.Return*[decimal]$a.NOPAT-[decimal]$a.TerminalInvestment) -gt .000000001d){throw 'Terminal reinvestment'}
}
$payload=@(foreach($row in $results) {
    $p=[decimal]$row.Probability
    if ($p -le 0d -or ($p -ge .10d -and $p % .05d -ne 0d) -or $p % .01d -ne 0d) { throw 'Probability step'}
    [pscustomobject]@{name=$row.Name;probability=$p;fair_value=[decimal]$row.Printed}
})
$encoded='['+[environment]::NewLine+(@(foreach($row in $payload) {
    '  {"name": '+(ConvertTo-Json $row.name -Compress)+', "probability": '+$row.probability.ToString('0.00',[cultureinfo]::InvariantCulture)+
        ', "fair_value": '+$row.fair_value.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
}) -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$parsed=ConvertFrom-Json $encoded
$expectedQuebecor = 'Qu' + [char]0xE9 + 'becor Combination'
if ($parsed[4].name -cne $expectedQuebecor) { throw 'Accented outcome name changed in export' }
if ($parsed.Count -ne $results.Count -or [math]::Abs((SumOf $parsed.probability)-1d) -gt .000000001d) {throw 'Probability total or rows'}
for($j=0;$j -lt $parsed.Count;$j++){
    if (($parsed[$j].psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$j].name -cne $results[$j].Name -or [decimal]$parsed[$j].probability -ne [decimal]$results[$j].Probability -or
        [decimal]$parsed[$j].fair_value -ne [decimal]$results[$j].Printed) { throw 'JSON mismatch' }
}
$weighted=SumOf ($parsed | ForEach-Object { [decimal]$_.probability * [decimal]$_.fair_value })
$encoded | Set-Content ./03-refute-verified-outcomes.json -Encoding utf8
"Balance rows $($annual.Count); largest residual $largestBalance; probabilities $((SumOf $parsed.probability)); printed weighted $weighted"
'P1 amounts and timing changes'
foreach($row in $results | Where-Object ID -ne F){
    $a=IndexForecast $row.ID 1
    $o=$legacy | Where-Object { $_.ID -eq $row.ID -and $_.Period -eq '1'}
    '{0} | {1:N6} to {2:N6} | {3:N6} to {4:N6} | {5:N6} to {6:N6} | {7:N6} to {8:N6}' -f $row.ID,[decimal]$o.Interest,[decimal]$a.Interest,[decimal]$o.Tax,[decimal]$a.Tax,[decimal]$o.NI,[decimal]$a.NI,[decimal]$o.FCFE,[decimal]$a.FCFE
}
'E attributable post-close'
foreach($a in $annual | Where-Object { $_.ID -eq 'E' -and [int]$_.Period -ge 3 }) {
    $newShare=.17d*1.615d/(.229243481d+.17d*1.615d)
    '{0} | {1:N6} | {2:N6} | {3:N6}' -f $a.Period,[decimal]$a.FCFE,([decimal]$a.FCFE*$newShare),[decimal]$a.PV
}
'E terminal present values'
$term | Where-Object ID -eq E | Format-List
'Sensitivities'
foreach($row in $results) {
    '{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $row.ID,[decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.Frozen
}
'Going-concern weighted earnings and revenue'
foreach($year in @(1,2)) {
    $sales,$ni=0d,0d
    foreach($row in $results | Where-Object ID -ne F){
        $period=IndexForecast $row.ID $year
        $p=[decimal]$row.Probability
        $sales += $p*[decimal]$period.Revenue
        $ni += $p*[decimal]$period.NI
    }
    $a=IndexForecast A $year
    '{0} | Conditional Revenue {1:N6} NI {2:N6} EPS {3:N6} | A Revenue {4:N6} NI {5:N6} EPS {6:N6} | known contribution {7:N6} {8:N6}' -f $year,($sales/.98d),($ni/.98d),($ni/.98d/1.615d),[decimal]$a.Revenue,[decimal]$a.NI,([decimal]$a.NI/1.615d),$sales,$ni
}

$changeLog=@(foreach($row in $results){
    $p=[decimal]$row.Probability
    $old=[decimal]$row.Prior
    $mid=[decimal]$row.InterestOnly
    $final=[decimal]$row.Corrected
    if ($old -ne $mid) {
        [pscustomobject]@{Finding='F1'; ID=$row.ID; ProbabilityBefore=$p; ProbabilityAfter=$p;
            ValueBefore=[decimal]::Round($old,2); ValueAfter=[decimal]::Round($mid,2); WeightedEffect=($mid-$old)*$p}
    }
    if ($mid -ne $final) {
        [pscustomobject]@{Finding='F2'; ID=$row.ID; ProbabilityBefore=$p; ProbabilityAfter=$p;
            ValueBefore=[decimal]::Round($mid,2); ValueAfter=[decimal]::Round($final,2); WeightedEffect=($final-$mid)*$p}
    }
})
foreach($row in $results){
    $edits=@($changeLog | Where-Object ID -eq $row.ID)
    if ([decimal]$row.Prior -ne [decimal]$row.Corrected -and $edits.Count -eq 0) { throw 'Missing change row' }
    if ($edits.Count -gt 0 -and $edits[-1].ValueAfter -ne [decimal]$row.Printed) { throw 'Change log value mismatch' }
}
$changeLog | Export-Csv ./03-refute-change-log.csv -NoTypeInformation -Encoding utf8
$changeLog | Format-Table -AutoSize | Out-String -Width 140

