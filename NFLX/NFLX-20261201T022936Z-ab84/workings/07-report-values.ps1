$ErrorActionPreference = 'Stop'

# Final reviewed outcomes, report source figures, and November 30 market close.
$review = Join-Path $PSScriptRoot '..\06-review.md'
$research = Join-Path $PSScriptRoot '..\01-research.md'
$refute = Join-Path $PSScriptRoot '..\04-refute.md'
$close = [decimal]61.54
$netflixNoteCoupon = [decimal]0.0525
$equityPremiumJudgment = [decimal]0.0375
$marketRateStep = [decimal]0.005
$culture = [cultureinfo]::InvariantCulture

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Known calculation failed.' }

function Format-Dollars([decimal]$Amount, [int]$Digits) {
    $rounded = [decimal]::Round($Amount, $Digits, [MidpointRounding]::AwayFromZero)
    $sign = ''
    if ($rounded -lt 0) { $sign = [string][char]8722 }
    $sign + '\$' + [math]::Abs($rounded).ToString("F$Digits", $culture)
}

function Format-PerShare([decimal]$Amount) {
    $digits = 0
    if ([math]::Abs($Amount) -lt 5) { $digits = 2 }
    Format-Dollars $Amount $digits
}

$reviewText = Get-Content -LiteralPath $review -Raw -Encoding UTF8
$outcomePattern = '(?m)^\| [A-D] \| (?<name>[^|]+?) \| (?<weight>\d\.\d+) \| \$(?<value>\d+\.\d{2}) \|'
$outcomes = [regex]::Matches($reviewText, $outcomePattern)
if ($outcomes.Count -ne 4) { throw 'Expected four outcomes in the reviewed table.' }
$weightSum = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weight = [decimal]$outcome.Groups['weight'].Value
    $value = [decimal]$outcome.Groups['value'].Value
    $weightSum += $weight
    $weightedFairValue += $weight * $value
    '{0} | {1} | {2}' -f $outcome.Groups['name'].Value, $weight, (Format-PerShare $value)
}
if ($weightSum -ne 1) { throw 'The reviewed probabilities must sum to one.' }

$fairValueCheck = [regex]::Match($reviewText, '\*\*\$(?<value>\d+\.\d{2}) per diluted share\*\*')
if (!$fairValueCheck.Success -or [decimal]::Round($weightedFairValue, 2) -ne [decimal]$fairValueCheck.Groups['value'].Value) {
    throw 'The recomputed fair value differs from the reviewed fair value.'
}
$marketRate = [decimal]::Round(($netflixNoteCoupon + $equityPremiumJudgment) / $marketRateStep, 0,
    [MidpointRounding]::AwayFromZero) * $marketRateStep
"Weighted fair value from the printed outcomes: $(Format-PerShare $weightedFairValue)"
"November 30 regular-session close: $(Format-PerShare $close)"
"Annual market rate: $($marketRate.ToString('P1', $culture))"

'Baseline, USD billions'
$inBaseline = $false
foreach ($line in Get-Content -LiteralPath $research -Encoding UTF8) {
    if ($line -eq '## Baseline') { $inBaseline = $true }
    if ($line -eq '## Segments') { break }
    if (!$inBaseline -or $line -notmatch '^\| [^|]+ \| [^|]+ \| [^|]+ \| [^|]+ \| [^|]+ \|$' -or $line -match '^\| Line \|') { continue }
    $cells = $line.Trim('|').Split('|').Trim()
    for ($i = 1; $i -lt $cells.Count; $i++) {
        $inputAmount = $cells[$i].Replace([char]8722, '-').Replace(',', '')
        if ($inputAmount -match '^-?\d+(\.\d+)?$') {
            $cells[$i] = Format-Dollars ([decimal]::Parse($inputAmount, $culture) / 1000) 2
        }
    }
    '| ' + ($cells -join ' | ') + ' |'
}

'Corrected sensitivities'
$refuteText = Get-Content -LiteralPath $refute -Raw -Encoding UTF8
foreach ($line in [regex]::Matches($refuteText, '(?m)^\| (?<id>[ABC])(?: \| \$\d+\.\d{2}){4} \|$')) {
    $cells = $line.Value.Trim('|').Split('|').Trim()
    $name = $outcomes[[int][char]$cells[0] - [int][char]'A'].Groups['name'].Value
    $formatted = foreach ($number in $cells[1..4]) { Format-PerShare ([decimal]$number.TrimStart('$')) }
    '| ' + $name + ' | ' + ($formatted -join ' | ') + ' |'
}
