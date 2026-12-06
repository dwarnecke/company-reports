param([decimal]$ClosingPrice = 0)

$ErrorActionPreference = 'Stop'
$reviewDocument = Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'
$marketRate = [decimal]0.10

$knownValue = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([math]::Round($knownValue,2) -ne [decimal]82.64) { throw 'Decimal check failed.' }

$lines = Get-Content -LiteralPath $reviewDocument -Encoding UTF8
$inOutcomes = $false
$probability = [decimal]0
$weightedValue = [decimal]0
$scenarioValues = [Collections.Generic.List[decimal]]::new()
foreach ($line in $lines) {
    if ($line -eq '## Outcome table') {
        $inOutcomes = $true
        continue
    }
    if ($inOutcomes -and $line.StartsWith('## ')) { break }
    if (!$inOutcomes -or $line -notmatch '^\| [A-D] \| ([^|]+?) \| (0[.][0-9]+) \| \$([0-9]+[.][0-9]{2}) \|$') { continue }
    $outcomeName = $Matches[1]
    $outcomeProbability = [decimal]$Matches[2]
    $outcomeValue = [decimal]$Matches[3]
    $probability += $outcomeProbability
    $weightedValue += $outcomeProbability*$outcomeValue
    $scenarioValues.Add($outcomeValue)
    '{0}: probability {1:F2}; audited value {2:F2}' -f $outcomeName,$outcomeProbability,$outcomeValue
}
if ($scenarioValues.Count -ne 4 -or $probability -ne 1) { throw 'The review outcome table is incomplete.' }

$range = $scenarioValues | Measure-Object -Minimum -Maximum
'Annual market rate: {0:P1}' -f $marketRate
'Weighted fair value: {0:F4}; report value: {1:F0}' -f $weightedValue,[math]::Round($weightedValue,0)
'Range: {0:F2} to {1:F2}' -f $range.Minimum,$range.Maximum
if ($ClosingPrice -gt 0) {
    'Regular-session close: {0:F2}; above fair value: {1}' -f $ClosingPrice,($ClosingPrice -gt $weightedValue)
}
