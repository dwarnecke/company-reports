[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'

$ExpectedJson = @'
[
  {"name": "Subscription Maturation", "probability": 0.50, "fair_value": 16.52},
  {"name": "Artist Commerce", "probability": 0.20, "fair_value": 19.35},
  {"name": "Discovery Migration", "probability": 0.25, "fair_value": 8.82},
  {"name": "Contractual Control Loss", "probability": 0.04, "fair_value": 0.49},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$Ids = @('A','B','C','D','E')
[decimal]$ExpectedWeighted = 14.35
[decimal]$BalanceTolerance = 0.000000001

# Regenerate the business paths, sensitivities and recovery values from the drivers.
& (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') -Save | Out-Null
$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$periods = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$states = ConvertFrom-Json -InputObject $ExpectedJson
if ($states.Count -ne 5 -or $cases.Count -ne 5 -or $periods.Count -ne 30) { throw 'Unexpected number of cases or periods' }

[decimal]$weight = 0
[decimal]$pv = 0
for ($i=0; $i -lt $states.Count; $i++) {
    $state = $states[$i]
    $case = $cases[$i]
    $keys = ($state.PSObject.Properties.Name | Sort-Object) -join ','
    if ($keys -ne 'fair_value,name,probability') { throw 'JSON fields differ from the requested schema' }
    if ($state.name -ne $case.Name -or $case.ID -ne $Ids[$i]) { throw 'Outcome name or identity differs from the rebuild' }
    [decimal]$prob = $state.probability
    [decimal]$printed = $state.fair_value
    if ($prob -ne [decimal]$case.Probability -or $prob % [decimal]0.01 -ne 0) { throw 'Probability precision or agreement failed' }
    if ($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) { throw 'Probability increment failed' }
    if ($printed -ne [decimal]::Round([decimal]$case.Value,2,[MidpointRounding]::AwayFromZero)) { throw 'Printed outcome value differs from independent rebuild' }
    $weight += $prob
    $pv += $prob*$printed
    '{0} {1} {2:F2} {3:F2}' -f $case.ID,$case.Name,$prob,$printed
}

foreach ($period in $periods) {
    [decimal]$expectedCash = [decimal]$period.CommonNI + [decimal]$period.DA - [decimal]$period.Capex - [decimal]$period.WCI - [decimal]$period.Other + [decimal]$period.NetBorrowing
    if ([math]::Abs([decimal]$period.Assets - [decimal]$period.Funding) -gt $BalanceTolerance) { throw 'Operating balance sheet failed' }
    if ([math]::Abs($expectedCash - [decimal]$period.OwnerCash) -gt $BalanceTolerance) { throw 'Owner cash flow failed' }
}
if ([math]::Abs($weight - 1) -gt $BalanceTolerance) { throw 'Probability sum failed' }
if ([decimal]::Round($pv,2,[MidpointRounding]::AwayFromZero) -ne $ExpectedWeighted) { throw 'Weighted fair value failed' }
'30 operating balance sheets and owner cash totals verified. Sum of probabilities = {0:F9}; weighted printed inputs = {1:F4}; published value = {2:F2}.' -f $weight,$pv,$ExpectedWeighted
