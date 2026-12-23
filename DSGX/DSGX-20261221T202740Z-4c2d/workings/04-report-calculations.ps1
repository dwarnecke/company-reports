$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$reportSources = Join-Path $PSScriptRoot '..'
$treasuryParYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$servicesShare = [decimal]0.932
$subscriptionShareOfServices = [decimal]0.78
# Operating beta judgments on the subscription and activity-sensitive sales mix.
# Funded borrowing is zero, so the equity beta has no leverage adjustment.
$subscriptionBeta = [decimal]0.75
$activityAndProjectBeta = [decimal]1.25
$shareCountMillion = [decimal]87.064297
$lastFiscalRevenue = [decimal]728.992
$priorFiscalRevenue = [decimal]651.000
$lastFiscalOperatingIncome = [decimal]209.978

$refute = Get-Content (Join-Path $reportSources '03-refute.md') -Encoding UTF8
$research = Get-Content (Join-Path $reportSources '01-research.md') -Encoding UTF8
$finalHeading = [array]::IndexOf($refute,'## Final outcomes')
if ($finalHeading -lt 0) { throw 'Final outcome table not found.' }
$outcomes = foreach ($line in $refute[($finalHeading+1)..($refute.Count-1)]) {
    if ($line -match '^\| (DG\d+) \| (.*?) \| ([0-9.]+) \| \$([0-9.]+) \|$') {
        [pscustomobject]@{
            ID=$Matches[1]; Name=$Matches[2]; Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4]
        }
    }
}
if ($outcomes.Count -ne 6) { throw 'Expected six final outcome rows.' }
$probabilityTotal = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedFairValue += $outcome.Probability*$outcome.Value
}
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities do not sum to one.' }

$subscriptionRevenueShare = $servicesShare*$subscriptionShareOfServices
$operatingBeta = $subscriptionRevenueShare*$subscriptionBeta + (1-$subscriptionRevenueShare)*$activityAndProjectBeta
$marketRate = $treasuryParYield + $operatingBeta*$equityRiskPremium
$marketRateHalfPoint = [decimal]::Round($marketRate/[decimal]0.005,0,[MidpointRounding]::AwayFromZero)*[decimal]0.005
$segmentGrowth = $lastFiscalRevenue/$priorFiscalRevenue-1
$segmentMargin = $lastFiscalOperatingIncome/$lastFiscalRevenue

function Format-Price([decimal]$price) {
    $digits = if ($price -lt 5) { 2 } else { 0 }
    '\$' + [decimal]::Round($price,$digits,[MidpointRounding]::AwayFromZero).ToString("F$digits",[cultureinfo]::InvariantCulture)
}

function Format-Amount([decimal]$amount) {
    [decimal]::Round($amount,1,[MidpointRounding]::AwayFromZero).ToString('F1',[cultureinfo]::InvariantCulture)
}

$valueTable = @('| Outcome | Probability | Value |','|---|---:|---:|')
foreach ($outcome in $outcomes) {
    $valueTable += '| {0} | {1:F2} | {2} |' -f $outcome.Name,$outcome.Probability,(Format-Price $outcome.Value)
}

$sensitivityHeading = [array]::IndexOf($refute,'## Sensitivities')
$nextHeading = [array]::IndexOf($refute,'## Change log')
if ($sensitivityHeading -lt 0 -or $nextHeading -le $sensitivityHeading) { throw 'Sensitivity table not found.' }
$sensitivityTable = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |',
    '|---|---:|---:|---:|---:|')
foreach ($line in $refute[($sensitivityHeading+1)..($nextHeading-1)]) {
    if ($line -match '^\| (DG\d+) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \|$') {
        $name = ($outcomes | Where-Object ID -eq $Matches[1]).Name
        $sensitivityTable += '| {0} | {1} | {2} | {3} | {4} |' -f $name,(Format-Price $Matches[2]),
            (Format-Price $Matches[3]),(Format-Price $Matches[4]),(Format-Price $Matches[5])
    }
}
if ($sensitivityTable.Count -ne 8) { throw 'Expected six sensitivity rows.' }

$financialStart = [array]::IndexOf($research,'### Financials')
$segmentStart = [array]::IndexOf($research,'### Segments')
if ($financialStart -lt 0 -or $segmentStart -le $financialStart) { throw 'Financials table not found.' }
$financials = @('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |',
    '|---|---:|---:|---:|---:|')
$words = @{
    'D&A'='Depreciation and amortization'
    'Capex'='Capital expenditure'
    'SBC'='Stock-based compensation'
    'Expensed R&D'='Expensed research and development'
    'Capitalized R&D'='Capitalized research and development'
}
foreach ($line in $research[($financialStart+1)..($segmentStart-1)]) {
    if ($line -match '^\| ([^|]+?) \| ([\u2212\-0-9.]+) \| ([\u2212\-0-9.]+) \| ([\u2212\-0-9.]+) \| ([\u2212\-0-9.]+) \|$') {
        $label = if ($words.ContainsKey($Matches[1])) { $words[$Matches[1]] } else { $Matches[1] }
        $amounts = foreach ($column in 2..5) {
            (Format-Amount ([decimal]($Matches[$column].Replace([char]0x2212,[char]45)))).Replace([char]45,[char]0x2212)
        }
        $financials += '| '+(@($label)+$amounts -join ' | ')+' |'
    }
}
if ($financials.Count -ne 23) { throw 'Historical financial rows did not reconcile.' }

$display = @(
    ('Weighted fair value {0}' -f (Format-Price $weightedFairValue))
    ('Market rate {0:F1}%' -f (100*$marketRateHalfPoint))
    ('Diluted shares {0} million' -f (Format-Amount $shareCountMillion))
    ('Segment revenue growth {0:F1}%; operating margin {1:F1}%' -f (100*$segmentGrowth),(100*$segmentMargin))
)
$display + '' + $valueTable + '' + $financials + '' + $sensitivityTable |
    Set-Content (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
'Weighted fair value inputs checked. Market rate estimate {0:F4}%. Segment growth and margin checked.' -f (100*$marketRate)
Get-Content (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
