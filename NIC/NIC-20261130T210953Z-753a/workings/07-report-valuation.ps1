# The final Review outcome table supplies the probabilities and values.
$ErrorActionPreference = 'Stop'
$culture = [cultureinfo]::InvariantCulture
$rounding = [MidpointRounding]::AwayFromZero
$outcomes = @(
    [pscustomobject]@{ Name = 'Relationships Retained'; Probability = .60d; Value = 164.03d }
    [pscustomobject]@{ Name = 'Deposit Advantage Erodes'; Probability = .30d; Value = 92.82d }
    [pscustomobject]@{ Name = 'Acquired Credit Repair'; Probability = .08d; Value = 88.08d }
    [pscustomobject]@{ Name = 'Distressed Resolution'; Probability = .02d; Value = .35d }
)
$sensitivities = [ordered]@{
    'Relationships Retained' = @(192.80d,142.81d,162.73d,162.91d)
    'Deposit Advantage Erodes' = @(104.41d,83.55d,92.21d,96.54d)
    'Acquired Credit Repair' = @(103.68d,76.42d,87.37d,67.71d)
    'Distressed Resolution' = @(.35d,.35d,.35d,$null)
}
$debt = 92.750d
$equity = 2234.240d
$close = 167.58d # November 30, 2026 regular-session close.

function Format-PerShare([decimal]$Amount) {
    if ([math]::Abs($Amount) -lt 5d) {
        return [math]::Round($Amount, 2, $rounding).ToString('0.00', $culture)
    }
    [math]::Round($Amount, 0, $rounding).ToString('0', $culture)
}

if ((Format-PerShare .35d) -ne '0.35' -or (Format-PerShare 92.82d) -ne '93') {
    throw 'Known rounding check failed.'
}

$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Value * $outcome.Probability
    $probability += $outcome.Probability
    '{0} | {1} | {2}' -f $outcome.Name, $outcome.Probability.ToString('0.00', $culture), (Format-PerShare $outcome.Value)
}
if ($probability -ne 1d -or [math]::Round($weighted, 2, $rounding) -ne 133.32d) {
    throw 'The report does not reconcile with Review.'
}
'Fair value before presentation rounding | {0}' -f $weighted.ToString('0.0000', $culture)
'Report fair value | {0}' -f (Format-PerShare $weighted)
'Regular-session close | {0}' -f (Format-PerShare $close)
'Debt share, percent | {0}' -f [math]::Round(100d * $debt / ($debt + $equity), 1, $rounding).ToString('0.0', $culture)
foreach ($row in $sensitivities.GetEnumerator()) {
    $cells = foreach ($amount in $row.Value) {
        if ($null -eq $amount) { 'Inapplicable' } else { Format-PerShare $amount }
    }
    ($row.Key, ($cells -join ' | ')) -join ' | '
}

# Round the researched historical baseline without using it to reweight the valuation.
$research = Get-Content (Join-Path $PSScriptRoot '..\01-research.md') -Raw -Encoding UTF8
$section = [regex]::Match($research, '(?ms)^## Baseline\s+(.*?)^## Segments').Groups[1].Value
if (-not $section) { throw 'Historical baseline is missing.' }
foreach ($line in ($section -split '\r?\n' | Where-Object { $_ -match '^\| .*\|$' -and $_ -notmatch '^\| Line \|' })) {
    $parts = $line.Split('|').Trim()
    $label = $parts[1] -replace '\*', ''
    $showBillions = $label -match 'Assets at period end|Gross loans at period end|Deposits at period end|Common equity at period end|Business combinations'
    $cells = foreach ($cell in $parts[2..5]) {
        $inputText = ($cell -replace '\*', '' -replace ([string][char]0x2212), '-' -replace ',', '').Trim()
        if ($inputText -match '^(\d+) stock$') {
            $amount = [decimal]::Parse($Matches[1], $culture)
            ([math]::Round($amount / 1000d, 2, $rounding).ToString('0.00', $culture)) + ' stock'
            continue
        }
        if ($inputText -match '^-?[0-9.]+$') {
            $amount = [decimal]::Parse($inputText, $culture)
            if ($showBillions) { [math]::Round($amount / 1000d, 2, $rounding).ToString('0.00', $culture) }
            else { [math]::Round($amount, 1, $rounding).ToString('0.0', $culture) }
        } else { $inputText }
    }
    ($label, ($cells -join ' | ')) -join ' | '
}
