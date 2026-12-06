$ErrorActionPreference = 'Stop'

# The required return is a judgment about capital committed through the
# company's development and deployment cycles before owner distributions.
$marketRate = [decimal]0.125
$regularClose = [decimal]36.95
$session = [datetime]'2026-11-30'
$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '07-review.md'

# Known decimal present-value calculation.
$controlDiscount = [decimal]1
foreach ($year in 1..2) { $controlDiscount *= [decimal]1.25 }
if ([decimal]100 / $controlDiscount -ne 64) { throw 'Decimal control failed.' }

$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$outcomeBlock = [regex]::Match($review,'(?ms)^## Outcome table\s*$.*?(?=^## |\z)')
if (!$outcomeBlock.Success) { throw 'Missing final outcome table.' }
$pattern = '(?m)^\|\s*([RCUPF])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$([0-9.]+)\s*\|'
$rows = [regex]::Matches($outcomeBlock.Value,$pattern)
if ($rows.Count -ne 5) { throw 'Expected five named outcomes.' }

$weight = [decimal]0
$fairValue = [decimal]0
$minimum = [decimal]::MaxValue
$maximum = [decimal]0
foreach ($row in $rows) {
    $probability = [decimal]$row.Groups[3].Value
    $value = [decimal]$row.Groups[4].Value
    $weight += $probability
    $fairValue += $probability * $value
    $minimum = [math]::Min($minimum,$value)
    $maximum = [math]::Max($maximum,$value)
}
if ($weight -ne 1) { throw 'Probability total did not reconcile.' }
Write-Output "Raw weighted fair value from review table=$fairValue; printed=$([math]::Round($fairValue,2))."
Write-Output "Range=$minimum through $maximum; session=$($session.ToString('yyyy-MM-dd')); USD close=$regularClose; printed quote=$([math]::Round($regularClose,0)); market rate=$($marketRate*100)%."
