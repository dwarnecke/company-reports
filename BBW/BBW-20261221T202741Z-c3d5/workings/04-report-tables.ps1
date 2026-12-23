$ErrorActionPreference = 'Stop'
$research = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\01-research.md')
$model = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\02-model.md')
$review = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md')

function Format-ShareValue([decimal]$number) {
    $decimals = if ([Math]::Abs($number) -lt 5) { 'F2' } else { 'F0' }
    '\$' + $number.ToString($decimals,[Globalization.CultureInfo]::InvariantCulture)
}

$weightedValue = [decimal]0
$probabilityTotal = [decimal]0
$outcomeRows = foreach ($line in $review.Split("`n")) {
    if ($line -match '^\| ([A-G]) \| ([A-Za-z][^|]+) \| (0\.\d+) \| (\d+\.\d{2}) \|\s*$') {
        $weight = [decimal]$Matches[3]
        $price = [decimal]$Matches[4]
        $weightedValue += $weight * $price
        $probabilityTotal += $weight
        '| {0} | {1:P0} | {2} |' -f $Matches[2],$weight,(Format-ShareValue $price)
    }
}
if ($probabilityTotal -ne 1 -or $outcomeRows.Count -ne 7) { throw 'Final outcome table incomplete' }
$outcomeRows
'Weighted value (full input precision): {0:F4}. Display: {1}' -f $weightedValue,(Format-ShareValue $weightedValue)

$segments = [regex]::Matches($research,'(?m)^\| (Direct-to-consumer|Commercial|International franchising) \| [^|]+ \| (\d+\.\d+) \| (\d+\.\d+) \| (\d+\.\d+) contribution \|')
$fullRevenue = [decimal]529.832
if ($segments.Count -ne 3) { throw 'Segment inputs incomplete' }
$segmentRows = foreach ($line in $segments) {
    $latest = [decimal]$line.Groups[2].Value
    $prior = [decimal]$line.Groups[3].Value
    $segmentIncome = [decimal]$line.Groups[4].Value
    '| {0} | {1:P1} | {2:P1} | {3:F1} | {4:P1} |' -f $line.Groups[1].Value,($latest/$fullRevenue),($latest/$prior-1),$segmentIncome,($segmentIncome/$latest)
}
$segmentRows

$sensText = [regex]::Match($review,'(?ms)^## Sensitivities\s+(.*?)^## Change log').Groups[1].Value
$sensText.Split("`n") | Where-Object { $_ -match '^\| [A-G] ' } | ForEach-Object {
    $cols = $_.Split('|').Trim()
    $peak = $cols[5].Split(' ')[0]
    $fields = @($cols[2],$cols[3],$cols[4],$peak) | ForEach-Object { Format-ShareValue ([decimal]$_) }
    '| {0} | {1} |' -f $cols[1],($fields -join ' | ')
}
$model.Split("`n") | Where-Object { $_ -match '^\| F \| \$0\.00 \| \$0\.00 \| \$0\.00 \| —' }

'Latest repurchase price implied by filed cost and shares, used for the directional comparison only: {0:F4}' -f (6000000/250748)
$outcomeCount = $outcomeRows.Count
'Checks: {0} outcomes and total probability {1:P0}.' -f $outcomeCount,$probabilityTotal

