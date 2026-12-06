$ErrorActionPreference = 'Stop'
$outcomes = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json') | ConvertFrom-Json
$current = [decimal[]]@(1786.8,714.4,353.9,279.3)
$prior = [decimal[]]@(1596.1,675.1,326.6,258.3)
$consolidated = [decimal]3134.5
if (([decimal]12/[decimal]10-1) -ne [decimal]0.2) {throw 'Decimal check failed'}
$weighted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability*[decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
}
if ($probability -ne 1 -or [math]::Round($weighted,2) -ne [decimal]423.32) {
    throw 'Outcome reconciliation failed'
}
'Weighted fair value {0:F4}, report value {0:F0}' -f $weighted
for ($index=0; $index -lt $current.Length; $index++) {
    'Segment {0}: FY2025 revenue share {1:P1}; revenue growth {2:P1}' -f ($index+1),($current[$index]/$consolidated),($current[$index]/$prior[$index]-1)
}
Get-Date -Format 'yyyy-MM-dd HH:mm:ss K'

