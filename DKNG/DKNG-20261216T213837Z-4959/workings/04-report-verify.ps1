$ErrorActionPreference = 'Stop'
$Culture = [Globalization.CultureInfo]::InvariantCulture
$SourcePath = Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'
$ExpectedWeightedValue = [decimal]'32.4794'
$ClosingQuote = [decimal]'15.70'

if (([decimal]'0.5' * [decimal]'4') -ne [decimal]'2') {
    throw 'Decimal calculation check failed.'
}

function Format-PerShare([decimal]$Amount) {
    $Places = if ([math]::Abs($Amount) -lt 5) { 2 } else { 0 }
    $Rounded = [decimal]::Round($Amount, $Places, [MidpointRounding]::AwayFromZero)
    return '\$' + $Rounded.ToString("F$Places", $Culture)
}

$WeightedValue = [decimal]0
$ProbabilitySum = [decimal]0
$Rows = Select-String -LiteralPath $SourcePath -Pattern '"name": "([^"]+)", "probability": (\d+\.\d+), "fair_value": (\d+\.\d+)'
if ($Rows.Count -ne 5) { throw 'Unexpected number of outcomes.' }

foreach ($Row in $Rows) {
    $Fields = $Row.Matches[0].Groups
    $Probability = [decimal]::Parse($Fields[2].Value, $Culture)
    $FairValue = [decimal]::Parse($Fields[3].Value, $Culture)
    $ProbabilitySum += $Probability
    $WeightedValue += $Probability * $FairValue
    '{0} | {1:P0} | {2}' -f $Fields[1].Value, $Probability, (Format-PerShare $FairValue)
}

if ($WeightedValue -ne $ExpectedWeightedValue -or $ProbabilitySum -ne 1) {
    throw 'The published values or probabilities failed to reconcile.'
}

'Unrounded weighted fair value: {0}' -f $WeightedValue
'Report weighted fair value: {0}' -f (Format-PerShare $WeightedValue)
'Report market quote: {0}' -f (Format-PerShare $ClosingQuote)
