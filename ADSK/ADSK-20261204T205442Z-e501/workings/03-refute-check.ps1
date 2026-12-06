$ErrorActionPreference = 'Stop'
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$outcomes=@(((Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-json.txt')) | ConvertFrom-Json) | ForEach-Object { $_ })
$log = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv'))
if ($values.Count -ne 4 -or $outcomes.Count -ne $values.Count -or $log.Count -ne 3){throw 'Count mismatch'}
$sum=[decimal]0
$weighted=[decimal]0
$before=[decimal]0
foreach($i in 0..($values.Count-1)){
    $value=$values[$i]
    $outcome=$outcomes[$i]
    if (($outcome.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'JSON keys'}
    if ($outcome.name -cne $value.Name -or [decimal]$outcome.probability -ne [decimal]$value.Probability -or [decimal]$outcome.fair_value -ne [decimal]$value.Final){throw 'JSON mismatch'}
    $p=[decimal]$value.Probability
    if ($p -le 0 -or $p -gt 1 -or ($p %[decimal]0.01) -ne 0){throw 'Probability precision'}
    if (($p %[decimal]0.05) -ne 0 -and $p -ge [decimal]0.10 -and $value.ID -cne 'A'){throw 'Five-point increments except largest residual'}
    $sum+=$p
    $weighted+=$p*[decimal]$value.Final
    $before+=$p*[decimal]$value.Previous
    $revisions=@($log | Where-Object ID -eq $value.ID)
    if ([decimal]$value.Final -ne [decimal]$value.Previous){
        if ($revisions.Count -ne 1 -or $revisions[0].Finding -cne 'F1' -or [decimal]$revisions[0].Before -ne [decimal]$value.Previous -or [decimal]$revisions[0].After -ne [decimal]$value.Final -or [decimal]$revisions[0].ProbabilityBefore -ne $p -or [decimal]$revisions[0].ProbabilityAfter -ne $p){throw 'Change log mismatch'}
    } elseif ($revisions.Count) {throw 'Logged change to an unchanged case'}
}
if ([Math]::Abs($sum-1) -gt [decimal]0.000000001){throw 'Probabilities do not sum to one'}
if ($weighted -ne [decimal]184.2727 -or $before -ne [decimal]188.8272){throw 'Weighted value mismatch'}
"Final checks passed. Probability=$sum, weighted=${weighted}, previous=${before}, applied effect=$($weighted-$before)."
