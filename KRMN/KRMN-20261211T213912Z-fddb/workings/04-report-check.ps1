$ErrorActionPreference = 'Stop'
$known = 0.6d*80d + 0.4d*12.5d
if ($known -ne 53d) { throw 'Weighted-value check failed' }

$marketStartingYield = 6.4d
$equityPremium = 4.5d
$quote = 34.22d
$valuationOutcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Raw | ConvertFrom-Json
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
$caseIds = 'A','B','C','E','D'

function Format-PerShare([decimal]$Value) {
    if ([math]::Abs($Value) -lt 5d) { return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero).ToString('F2') }
    [decimal]::Round($Value,0,[MidpointRounding]::AwayFromZero).ToString('F0')
}

$weight = 0d
$fairValue = 0d
$maxValue = 0d
for ($i = 0; $i -lt $valuationOutcomes.Count; $i++) {
    $outcome = $valuationOutcomes[$i]
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $weight += $probability
    $fairValue += $probability*$value
    $maxValue = [math]::Max($maxValue,$value)
    $stress = $sensitivities | Where-Object Id -eq $caseIds[$i]
    Write-Output ('{0} {1:P0}: {2}; {3}/{4}/{5}/{6}' -f $outcome.name,$probability,(Format-PerShare $value),(Format-PerShare $stress.Minus),(Format-PerShare $stress.Plus),(Format-PerShare $stress.NoNewDebt),(Format-PerShare $stress.PreFade))
}
if ($weight -ne 1d) { throw 'Outcome probabilities failed to sum to one' }
$marketRate = [decimal]::Round(($marketStartingYield+$equityPremium)*2d,0,[MidpointRounding]::AwayFromZero)/2d
Write-Output ('Fair value {0}, printed {1}; quote {2}, printed {3}, above range {4}; market rate {5:F1}%' -f $fairValue,(Format-PerShare $fairValue),$quote,(Format-PerShare $quote),($quote -gt $maxValue),$marketRate)
