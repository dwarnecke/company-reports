# SNDK weigh-stage outcome probabilities
# No operating or valuation forecasts are set in this stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal check required by the run policy.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }

# Inputs. Probabilities are judgments informed by the evidence in 02-weigh.
$outcomes = [ordered]@{
    ContractedPlatform = [decimal]'0.25'
    CycleNormalizes    = [decimal]'0.45'
    HBFPlatform        = [decimal]'0.10'
    MoatErosion        = [decimal]'0.15'
    FinancialDistress  = [decimal]'0.05'
}

[decimal]$total = [decimal]'0'
foreach ($probability in $outcomes.Values) {
    $total += $probability
}

if ($total -ne [decimal]'1.00') {
    throw ("Outcome probabilities sum to {0}; expected 1.00." -f $total)
}

Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
foreach ($entry in $outcomes.GetEnumerator()) {
    Write-Output ('{0} | {1:P0}' -f $entry.Key, $entry.Value)
}
Write-Output ('Total | {0:P0}' -f $total)
