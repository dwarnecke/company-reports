[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$previous = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-Final.csv')
$cases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$json = @'
[
  {"name": "Broad Platform", "probability": 0.40, "fair_value": 39.50},
  {"name": "Trading Destination", "probability": 0.20, "fair_value": 29.30},
  {"name": "Wealth Migration", "probability": 0.20, "fair_value": 26.47},
  {"name": "Secondary Brokerage", "probability": 0.15, "fair_value": 18.53},
  {"name": "Routing Reset", "probability": 0.04, "fair_value": 16.86},
  {"name": "Capital Failure", "probability": 0.01, "fair_value": 0.00}
]
'@
$output = ConvertFrom-Json -InputObject $json
if ($output.Count -ne $cases.Count) { throw 'Outcome count mismatch' }
if (@($output.name | Select-Object -Unique).Count -ne $output.Count) { throw 'Duplicate outcome name' }
[decimal]$sum=0
[decimal]$weighted=0
[decimal]$cashImpact=0
[decimal]$refinanceImpact=0
[decimal]$q4Impact=0
[decimal]$probabilityImpact=0
for ($i=0; $i -lt $output.Count; $i++) {
    $published=$output[$i]
    $case=$cases[$i]
    $original=$previous | Where-Object ID -eq $case.ID
    [decimal]$recovered=[decimal]$case.Initial
    [decimal]$corrected=[decimal]$case.Final
    [decimal]$probability=[decimal]$published.probability
    [decimal]$originalProbability=[decimal]$case.OriginalProbability
    if (($published.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong JSON fields' }
    if ([string]::IsNullOrWhiteSpace($case.ID) -or $published.name -ne $case.Name) { throw 'Outcome identity mismatch' }
    if ([decimal]$published.fair_value -ne [decimal]::Round($corrected,2)) { throw "Fair value mismatch in $($case.ID)" }
    if ($probability -ne [decimal]$case.Probability -or $probability % [decimal]0.01 -ne 0) { throw 'Invalid probability' }
    if ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) { throw 'Off-grid ordinary probability' }
    if ([Math]::Abs($recovered-[decimal]$original.PerShare) -gt [decimal]0.00000001) { throw 'Independent base mismatch' }
    $sum += $probability
    $weighted += $probability*[decimal]$published.fair_value
    $cashImpact += $originalProbability*([decimal]$case.AfterCash-$recovered)
    $refinanceImpact += $originalProbability*([decimal]$case.AfterRefinance-[decimal]$case.AfterCash)
    $q4Impact += $originalProbability*($corrected-[decimal]$case.AfterRefinance)
    $probabilityImpact += ($probability-$originalProbability)*$corrected
}
if ([Math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'Probability total is not 1' }
if ([decimal]::Round($weighted,2) -ne [decimal]30.41) { throw 'Printed weighted value does not reproduce' }
Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $json -Encoding ascii
[pscustomobject]@{
    Probability=$sum; WeightedFromPrinted=$weighted; WeightedRounded=[decimal]::Round($weighted,2)
    CashInterestEffect=$cashImpact; RefinanceReserveEffect=$refinanceImpact; OctoberVolumeEffect=$q4Impact
    ProbabilityGridEffect=$probabilityImpact
} | Format-List
