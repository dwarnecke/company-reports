$ErrorActionPreference = 'Stop'

# Inputs from the final outcome table and the confirmed regular-session quote.
$outcomes = @(
    @{ Name = 'Checkout Franchise'; Probability = [decimal]0.50; Value = [decimal]36.90 }
    @{ Name = 'Everyday Network'; Probability = [decimal]0.25; Value = [decimal]49.24 }
    @{ Name = 'Gatekeeper Squeeze'; Probability = [decimal]0.20; Value = [decimal]3.26 }
    @{ Name = 'Funding Restructuring'; Probability = [decimal]0.05; Value = [decimal]0.00 }
)
$closingPrice = [decimal]14.23
$equityMarketReturn = [decimal]0.12

function Get-WeightedValue($rows) {
    $sum = [decimal]0
    foreach ($row in $rows) { $sum += $row.Probability * $row.Value }
    $sum
}

function Format-PerShare([decimal]$amount) {
    $digits = if ([Math]::Abs($amount) -lt 5) { 2 } else { 0 }
    [decimal]::Round($amount, $digits, [MidpointRounding]::AwayFromZero).ToString("F$digits")
}

$test = @(
    @{ Probability = [decimal]0.25; Value = [decimal]20 }
    @{ Probability = [decimal]0.75; Value = [decimal]40 }
)
if ((Get-WeightedValue $test) -ne 35) { throw 'Weighted value check failed.' }

$probabilitySum = [decimal]0
foreach ($row in $outcomes) {
    $probabilitySum += $row.Probability
    "$($row.Name): $(Format-PerShare $row.Value)"
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities must sum to one.' }

$weighted = Get-WeightedValue $outcomes
"Weighted value: $weighted; report display: $(Format-PerShare $weighted)"
"Regular-session close report display: $(Format-PerShare $closingPrice)"
"Equity market return: $($equityMarketReturn.ToString('P1'))"
