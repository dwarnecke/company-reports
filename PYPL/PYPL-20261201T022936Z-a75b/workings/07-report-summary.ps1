$ErrorActionPreference = 'Stop'

# Company bond coupon from the Q3 2026 Form 10-Q, Note 12. The equity-claim premium is a judgment.
$companyCoupon = .0555d
$commonClaimPremium = .04d
$marketRateStep = .005d
$consolidatedOperatingDebt = 13483d
$investedCapital = 23401d
$close = 59.16d # Charles Schwab, November 30, 2026 U.S. regular-session close.
$periods = 'TTM','FY2025','FY2024','FY2023'
$rounding = [MidpointRounding]::AwayFromZero
$culture = [cultureinfo]::InvariantCulture

function Format-Dollars([decimal]$Amount) {
    $digits = 0
    if ([math]::Abs($Amount) -lt 5d -and $Amount -ne 0d) { $digits = 2 }
    [decimal]::Round($Amount,$digits,$rounding).ToString(('F{0}' -f $digits),$culture)
}

if ((Format-Dollars 78.50d) -ne '79' -or (Format-Dollars 4.321d) -ne '4.32') { throw 'Rounding check failed.' }
$marketRate = $marketRateStep * [decimal]::Round(($companyCoupon + $commonClaimPremium) / $marketRateStep,0,$rounding)
$review = Get-Content (Join-Path $PSScriptRoot '..\06-review.md') -Raw -Encoding UTF8
$json = [regex]::Match($review, '(?s)```json\s*(\[.*?\])\s*```\s*$')
if (!$json.Success) { throw 'The reviewed outcome array is missing.' }
$outcomes = $json.Groups[1].Value | ConvertFrom-Json
$runningProbability = 0d
$fairValue = 0d
$minimum = [decimal]$outcomes[0].fair_value
$maximum = $minimum
$presentation = foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $runningProbability += $probability
    $fairValue += $probability * $value
    $minimum = [math]::Min($minimum,$value)
    $maximum = [math]::Max($maximum,$value)
    [pscustomobject]@{ Outcome=$outcome.name; Probability=$probability.ToString('F2',$culture); Value=(Format-Dollars $value) }
}
if ($runningProbability -ne 1d) { throw 'Reviewed probabilities do not sum to one.' }

$research = Get-Content (Join-Path $PSScriptRoot '..\01-research.md') -Raw -Encoding UTF8
$financials = foreach ($row in [regex]::Matches($research, '(?m)^\| (?<name>[^|]+?) \| (?<values>[^\r\n]+)$')) {
    $firstFour = $row.Groups['values'].Value -split '\|' | Select-Object -First 4
    if ($firstFour.Count -ne 4 -or $firstFour[0].Trim() -notmatch '^(?:\(?[\d,]+\)?|[\d.]+%) [DS]$') { continue }
    $figures = [ordered]@{ Item=$row.Groups['name'].Value }
    for ($i=0; $i -lt $periods.Count; $i++) {
        $cell = $firstFour[$i].Trim()
        if ($cell -match '^([\d.]+%) [DS]$') { $figures[$periods[$i]] = $Matches[1] }
        if ($cell -match '^\(?[\d,]+\)? [DS]$') {
            $negative = $cell.StartsWith('(')
            $amount = [decimal]($cell -replace '[^0-9]','') / 1000d
            if ($negative) { $amount = -$amount }
            if ($figures.Item -eq 'Total payment volume') { $amount /= 1000d }
            if ($figures.Item -eq 'Basic common shares at period end, millions') { $amount *= 1000d }
            $figures[$periods[$i]] = [decimal]::Round($amount,2,$rounding).ToString('F2',$culture)
        }
    }
    if ($figures.Count -eq 5) { [pscustomobject]$figures }
}

$sensitivitySources = '03-model','04-refute','05-compare','06-review'
$sensitivity = [ordered]@{}
foreach ($document in $sensitivitySources) {
    $prior = Get-Content (Join-Path $PSScriptRoot "..\$document.md") -Raw -Encoding UTF8
    foreach ($record in [regex]::Matches($prior,'(?m)^\| ([A-F]) \| \$(\d+\.\d{2}) \| \$(\d+\.\d{2}) \| \$(\d+\.\d{2}) \| (.*?) \|\r?$')) {
        $held = $record.Groups[5].Value
        if ($held.StartsWith('$')) { $held = Format-Dollars ([decimal]$held.Substring(1)) }
        $sensitivity[$record.Groups[1].Value] = [pscustomobject]@{
            Lower=(Format-Dollars ([decimal]$record.Groups[2].Value)); Higher=(Format-Dollars ([decimal]$record.Groups[3].Value))
            WithoutBorrowing=(Format-Dollars ([decimal]$record.Groups[4].Value)); HoldRatios=$held
        }
    }
}
if ($sensitivity.Count -ne $outcomes.Count) { throw 'A sensitivity row is missing.' }

[pscustomobject]@{
    MarketRate=$marketRate; DebtShare=[decimal]::Round(100d*$consolidatedOperatingDebt/$investedCapital,1,$rounding)
    Close=(Format-Dollars $close); WeightedUnrounded=$fairValue; WeightedFairValue=(Format-Dollars $fairValue)
    RangeLow=(Format-Dollars $minimum); RangeHigh=(Format-Dollars $maximum); Outcomes=$presentation
    Financials=$financials; Sensitivities=$sensitivity
} | ConvertTo-Json -Depth 5
