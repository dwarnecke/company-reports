$ErrorActionPreference = 'Stop'
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$segments = @(
    @('Value-Added Services',369281,319168,222296),
    @('Marketing Services',144973,121374,83389),
    @('FinTech and Business Services',229435,211956,116616),
    @('Others',8077,7759,292)
)
$totalRevenue = [decimal]751766
if (([decimal]0.5*[decimal]10+[decimal]0.5*[decimal]20) -ne 15) { throw 'Known weighted value failed.' }
$sum = [decimal]0
$weight = [decimal]0
foreach ($item in $outcomes) {
    $sum += [decimal]$item.P*[decimal]$item.Published
    $weight += [decimal]$item.P
    '{0}: {1:F2} / {2:F0}; sensitivities {3:F0} / {4:F0} / {5:F0} / {6:F0}; year ten {7:F2}' -f $item.Name,
        [decimal]$item.P,[decimal]$item.Published,[decimal]$item.Minus,[decimal]$item.Plus,
        [decimal]$item.NoBorrow,[decimal]$item.Held,[decimal]$item.P10
}
if ($weight -ne 1 -or [math]::Round($sum,2) -ne [decimal]62.28) { throw 'Final outcome table mismatch.' }
'Fair value {0:F4}' -f $sum
foreach ($item in $segments) {
    '{0}: share {1:P1}; growth {2:P1}; gross margin {3:P1}' -f $item[0],([decimal]$item[1]/$totalRevenue),
        ([decimal]$item[1]/[decimal]$item[2]-1),([decimal]$item[3]/[decimal]$item[1])
}
