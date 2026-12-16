$ErrorActionPreference='Stop'
$culture=[cultureinfo]::InvariantCulture
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-outcome-recheck.csv')
$annual=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$geography=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-geographies.csv')
$diagnostic=Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv')
function F([decimal]$value,[int]$digits=2) { $value.ToString("F$digits",$culture) }
function Row($fields) { '| ' + ($fields -join ' | ') + ' |' }
$rows=foreach($x in $annual) {
    if ([int]$x.P -eq 1 -and $x.ID -ne 'A') { continue }
    $id=$x.ID
    if ([int]$x.P -eq 1) { $id='All' }
    $regions=@($geography | Where-Object {$_.ID -eq $x.ID -and $_.Period -eq $x.P})
    $cells=@($regions | ForEach-Object {(F $_.Consult)+'/'+(F $_.Manage)+'/'+(F $_.EBIT)})
    Row (@($id,$x.P)+$cells+@(
        (F $x.Sales),(F $x.Pay),(F $x.Other),(F $x.DA),(F $x.EBIT),
        ((F $x.Interest)+'/'+(F $x.Tax)+'/'+(F $x.NCI)),(F $x.Income),
        ((F $x.Capex)+'/'+(F $x.WC)+'/'+(F $x.Transition)+'/'+(F $x.Acq)),(F $x.Borrow),(F $x.Owner),(F $x.PV),
        ((F $x.Assets)+'/'+(F $x.Liab)+'/'+(F $x.Debt)+'/'+(F $x.Common))
    ))
}
@(
    '| ID | P | Americas | EMEA | Asia Pacific | Sales | Payroll | Other | D&A | EBIT | I/T/NCI | Net income | C/W/T/A | Borrow | Owner | PV | Assets/Liabs/Debt/Common |'
    '|---|--:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
) + $rows | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.md')
$tables=@(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($x in $values) { Row @($x.ID,$x.Name,(F $x.Probability),(F $x.Corrected)) }
    ''
    '| ID | Minus 100 bp | Plus 100 bp | No borrowing | P7 ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($x in $values | Where-Object ID -ne 'D') { Row @($x.ID,(F $x.Minus100),(F $x.Plus100),(F $x.NoBorrow),(F $x.Freeze)) }
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($x in $diagnostic) {
        Row @($x.Period,'Tenet re-based',(F $x.ConsensusRevenue),(F $x.ConsensusIncome),(F $x.ConsensusEPS))
        Row @($x.Period,'Model weighted contribution',(F $x.WeightedRevenue),(F $x.WeightedIncome),(F $x.WeightedEPS))
        Row @($x.Period,'Conditional going concerns',(F $x.ConditionalRevenue),(F $x.ConditionalIncome),(F $x.ConditionalEPS))
        Row @($x.Period,'A',(F $x.ModalRevenue),(F $x.ModalIncome),(F $x.ModalEPS))
    }
)
$tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-tables.md')
$weighted=0d
$p=0d
$jsonRows=foreach($x in $values) {
    $p+=[decimal]$x.Probability
    $printed=F $x.Corrected
    $weighted+=[decimal]$x.Probability*[decimal]$printed
    $name=$x.Name | ConvertTo-Json -Compress
    '  {"name": '+$name+', "probability": '+(F $x.Probability)+', "fair_value": '+$printed+'}'
}
$json='['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 5 -or [math]::Abs($p-1d) -gt .000000001d) { throw 'JSON or probability validation failed' }
$weightedFromJson=0d
for($i=0;$i -lt $parsed.Count;$i++) {
    $row=$parsed[$i]
    $ref=$values[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON field mismatch' }
    if ($row.name -cne $ref.Name -or [decimal]$row.probability -ne [decimal]$ref.Probability -or [decimal]$row.fair_value -ne [decimal](F $ref.Corrected)) { throw 'JSON value mismatch' }
    $weightedFromJson+=([decimal]$row.probability)*([decimal]$row.fair_value)
}
if ($weightedFromJson -ne $weighted) { throw 'Weighted totals disagree' }
$relativeFile=Join-Path $PSScriptRoot '03-refute-outcomes.json'
[System.IO.File]::WriteAllText($relativeFile,$json,[Text.UTF8Encoding]::new($false))
$tables
'Probability total {0:F12}; exact product sum from printed figures {1:F6}; displayed weight {2:F2}.' -f $p,$weighted,$weighted
$json

