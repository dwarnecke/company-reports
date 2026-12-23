[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$model = & {
    . (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
    @{ Results=$results; Prior=$reported; Json=$json; Weighted=$total; First=$interestTotal }
}
$expected = @{}
foreach ($id in $model.Prior.Keys) {
    if ($id -eq 'E') { continue }
    $v=$model.Results[$id]
    $expected["F1/$id"] = @($model.Prior[$id][0], [math]::Round($v.AfterInterest,2), $model.Prior[$id][1])
    $expected["F2/$id"] = @([math]::Round($v.AfterInterest,2), [math]::Round($v.After,2), $model.Prior[$id][1])
}
$review = Get-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-review.md')
$matchLog = '^\| (F[12]) \| ([A-F]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+) \|$'
foreach ($line in $review) {
    if ($line -notmatch $matchLog) { continue }
    $key = "$($Matches[1])/$($Matches[2])"
    $row = $expected[$key]
    if (-not $row -or [decimal]$Matches[3] -ne [decimal]$row[2] -or [decimal]$Matches[4] -ne [decimal]$row[2] -or
        [decimal]$Matches[5] -ne [decimal]$row[0] -or [decimal]$Matches[6] -ne [decimal]$row[1]) {
        throw "Change log mismatch for $key"
    }
    $expected.Remove($key)
}
if ($expected.Count -ne 0) { throw 'Missing change log rows.' }

'| ID | Name | Probability | Per-share value |'
'|---|---|---:|---:|'
$i=0; $weighted=[decimal]0; $sumProbability=[decimal]0
$entries=$model.Json | ConvertFrom-Json
foreach ($id in $model.Prior.Keys) {
    $entry=$entries[$i]
    $probability=[decimal]$entry.probability
    $value=[decimal]$entry.fair_value
    if ($entry.name -ne $model.Prior[$id][2] -or $probability -ne [decimal]$model.Prior[$id][1] -or
        $value -ne [decimal][math]::Round($model.Results[$id].After,2)) { throw "Outcome mismatch for $id" }
    $weighted+=$probability*$value
    $sumProbability+=$probability
    '| {0} | {1} | {2:F2} | {3:F2} |' -f $id,$entry.name,$probability,$value
    $i++
}
if ($sumProbability -ne 1 -or $weighted -ne $model.Weighted) { throw 'Weighted total mismatch.' }

'Weighted fair value ${0:F2}, total probability {1:F2}.' -f $weighted,$sumProbability
$model.Json
