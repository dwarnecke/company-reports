$ErrorActionPreference = 'Stop'
$amountTolerance = 0.050001d
$ratioTolerance = 0.005001d
$factorTolerance = 0.000001d

# Model index to independently rebuilt trace index. These are output columns only.
$mappings = @{
    'P&L' = [ordered]@{2=3; 3=4; 4=5; 6=6; 7=24; 8=25; 9=26; 10=27; 11=28; 12=29; 13=7; 15=8; 16=39; 17=9; 18=10}
    'FCFE' = [ordered]@{2=10; 3=11; 4=12; 5=13; 6=14; 7=41; 8=15; 9=16; 10=42; 11=17; 12=40}
    'BS' = [ordered]@{2=30; 3=31; 4=32; 5=33; 6=34; 7=35; 8=36; 9=37; 10=18; 11=38; 12=19; 13=20; 14=21; 15=22; 17=23}
}

if ([decimal]'0.1' + [decimal]'0.2' -ne [decimal]'0.3') { throw 'Decimal test failed.' }
$audit = & (Join-Path $PSScriptRoot '04-refute-valuation.ps1')
$model = & (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$trace = @{}
foreach ($line in $audit) {
    $cells = $line.Split('|')
    if ($cells[0] -eq 'TRACE' -and $cells[1] -in @('A','B','C')) {
        $period = [int][decimal]($cells[2])
        $trace["$($cells[1])-$period"] = $cells
    }
}

$id = ''
$rows = 0
$comparisons = 0
$mismatches = @()
foreach ($line in $model) {
    if ($line -isnot [string]) { continue }
    $cells = $line.Split('|')
    $kind = $cells[0]
    if ($kind -eq 'CASE') { $id = $cells[1] }
    if ($kind -notin $mappings.Keys -or $cells[1] -notmatch '^\d+$') { continue }
    $period = [int]($cells[1])
    $independent = $trace["$id-$period"]
    $mapping = $mappings[$kind]
    ++$rows
    foreach ($entry in $mapping.GetEnumerator()) {
        $column = $entry.Key
        $source = [decimal]($cells[$column])
        $rebuilt = [decimal]($independent[$entry.Value])
        $tolerance = $amountTolerance
        if ($kind -eq 'FCFE' -and $column -eq 10) { $tolerance = $factorTolerance }
        if ($kind -eq 'BS' -and $column -eq 17) { $tolerance = $ratioTolerance }
        ++$comparisons
        if ([math]::Abs($source-$rebuilt) -gt $tolerance) {
            $mismatches += "$id|P$period|$kind|column $column|model $source|recomputed $rebuilt"
        }
    }
    if ($kind -eq 'BS' -and [decimal]($cells[16]) -ne 0d) {
        $mismatches += "$id|P$period|BS|published balance check $($cells[16])"
    }
}

if ($rows -ne 90 -or $trace.Count -ne 30) { throw "Incomplete comparison. Model $rows, independent $($trace.Count)." }
if ($mismatches.Count) {
    $mismatches
    throw "$($mismatches.Count) mismatches exceed printed precision."
}
"PASS|$($trace.Count) periods|$rows model schedule rows|$comparisons matched values and ratios|zero balance check exceptions"

$publishedMappings = @{
    Income = @(3,4,5,6,24,29,7,-1,8,9,10,11,12,13,14,15,16,17)
    Balance = @(30,32,33,34,35,36,37,18,19,20,21,22)
}
$id = ''
$publishedRows = 0
foreach ($line in Get-Content -Encoding UTF8 (Join-Path $PSScriptRoot '..\03-model.md')) {
    if ($line -match '^### ([ABC])\s') { $id = $Matches[1] }
    if ($line -notmatch '^\|\s*(\d+|[ABC])\s*\|') { continue }
    $cells = @($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    if ($cells.Count -eq 19 -and $cells[0] -match '^\d+$') {
        $kind = 'Income'
        $period = [int]($cells[0])
        $first = 1
    } elseif ($cells.Count -eq 14 -and $cells[0] -in @('A','B','C') -and $cells[1] -match '^\d+$') {
        $kind = 'Balance'
        $id = $cells[0]
        $period = [int]($cells[1])
        $first = 2
    } else {
        continue
    }
    $independent = $trace["$id-$period"]
    $order = $publishedMappings[$kind]
    ++$publishedRows
    for ($i=0; $i -lt $order.Count; $i++) {
        $source = [decimal]($cells[$first+$i].Replace([char]0x2212,'-').Replace(',',''))
        $tolerance = $amountTolerance
        if ($order[$i] -eq -1) {
            $rebuilt = 100d*[decimal]($independent[7])/[decimal]($independent[5])
            $tolerance = $ratioTolerance
        } else {
            $rebuilt = [decimal]($independent[$order[$i]])
        }
        if ([math]::Abs($source-$rebuilt) -gt $tolerance) {
            $mismatches += "$id|P$period|$kind|column $($first+$i)|published $source|recomputed $rebuilt"
        }
    }
}
if ($publishedRows -ne 60) { throw "Expected 60 published annual rows; checked $publishedRows." }
if ($mismatches.Count) {
    $mismatches
    throw "$($mismatches.Count) published figures exceed printed precision."
}
"PASS|$publishedRows Markdown schedule rows matched within printed precision"
