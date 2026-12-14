$ErrorActionPreference = 'Stop'
$stages = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-change-stages.csv'))
$ids = @('A','B','C','R','L','D')
$culture = [Globalization.CultureInfo]::InvariantCulture
'## Change log'
''
'| Finding | ID | Probability before -> after | Value before -> after |'
'|---|---|---|---|'
for ($i = 1; $i -le 8; $i++) {
    foreach ($id in $ids) {
        $before = $stages | Where-Object { [int]$_.Finding -eq ($i-1) -and $_.ID -eq $id }
        $after = $stages | Where-Object { [int]$_.Finding -eq $i -and $_.ID -eq $id }
        if ([Math]::Abs([decimal]$before.Raw-[decimal]$after.Raw) -le 0.000000001d -and $before.Probability -eq $after.Probability) { continue }
        $beforeValue = ([decimal]$before.Value).ToString('0.00',$culture)
        $afterValue = ([decimal]$after.Value).ToString('0.00',$culture)
        $raw = ''
        if ([decimal]$before.Raw -lt 0d -or [decimal]$after.Raw -lt 0d) {
            $raw = ' (unfloored {0:0.00} -> {1:0.00})' -f [decimal]$before.Raw,[decimal]$after.Raw
        }
        '| F{0} | {1} | {2} -> {3} | {4} -> {5}{6} |' -f $i,$id,$before.Probability,$after.Probability,$beforeValue,$afterValue,$raw
    }
}

