$ErrorActionPreference = 'Stop'

$quote = [decimal]47.96
$marketRatePercent = [decimal]13.0
$sourcePath = Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'
$sensitivityPath = Join-Path (Split-Path -Parent $PSScriptRoot) '05-compare.md'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$dollar = '$'
$minus = [string][char]0x2212

$check = [decimal]1
foreach ($year in 1,2) { $check *= 1 + [decimal]0.10 }
if (121 / $check -ne 100) { throw 'Known decimal calculation failed.' }

function Display-Price([decimal]$Amount) {
    $sign = ''
    if ($Amount -lt 0) { $sign = $minus }
    $absolute = [math]::Abs($Amount)
    $digits = 0
    if ($absolute -lt 5) { $digits = 2 }
    return $sign + '\' + $dollar + ([math]::Round($absolute,$digits,[System.MidpointRounding]::AwayFromZero)).ToString("F$digits",$culture)
}

$weighted = [decimal]0
$totalProbability = [decimal]0
$baseValues = @()
foreach ($line in Get-Content -Encoding UTF8 $sourcePath) {
    if ($line -notmatch '^\| W[1-5] \| ([^|]+) \| (0\.\d{2}) \| \$([\d.]+) \|$') { continue }
    $name = $Matches[1].Trim()
    $probability = [decimal]::Parse($Matches[2],$culture)
    $perShare = [decimal]::Parse($Matches[3],$culture)
    $weighted += $probability * $perShare
    $totalProbability += $probability
    $baseValues += $perShare
    '{0} | {1:F2} | {2}' -f $name,$probability,(Display-Price $perShare)
}
if ($baseValues.Count -ne 5 -or $totalProbability -ne 1) { throw 'Final outcome table failed to reconcile.' }
$range = $baseValues | Measure-Object -Minimum -Maximum
('Weighted fair value {0} at record precision, {1} as displayed' -f $weighted,(Display-Price $weighted))
('Regular-session close {0}; displayed range {1} to {2}; market rate {3:F1}%' -f (Display-Price $quote),(Display-Price ([decimal]$range.Minimum)),(Display-Price ([decimal]$range.Maximum)),$marketRatePercent)

foreach ($line in Get-Content -Encoding UTF8 $sensitivityPath) {
    if ($line -notmatch '^\| W[1-5] \| \$[^|]+ \| \$[^|]+ \| \$[^|]+ \| \$[^|]+ \|$') { continue }
    [regex]::Replace($line,'(\u2212?)\$(\d+\.\d+)',{
        param($match)
        $amount = [decimal]::Parse($match.Groups[2].Value,$culture)
        if ($match.Groups[1].Value -eq $minus) { $amount = -$amount }
        Display-Price $amount
    })
}
