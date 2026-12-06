# Reddit weigh-stage outcome probabilities.
# These are judgment inputs, not outputs of a valuation model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic self-check.
$Known = [decimal]0.25 + [decimal]0.75
if ($Known -ne [decimal]1.00) { throw 'Decimal arithmetic self-check failed.' }

$Outcomes = [ordered]@{
    'O1 Direct Community'      = [decimal]0.35
    'O2 Hybrid Open Utility'   = [decimal]0.25
    'O3 Paid Data Gateway'     = [decimal]0.15
    'O4 AI Extraction'         = [decimal]0.15
    'O5 Community Fracture'    = [decimal]0.05
    'O6 Regulatory Enclosure'  = [decimal]0.04
    'O7 Financial Failure'     = [decimal]0.01
}

$Total = [decimal]0
foreach ($Entry in $Outcomes.GetEnumerator()) {
    $Total += [decimal]$Entry.Value
    Write-Output ('{0}: {1:P0}' -f $Entry.Key, $Entry.Value)
}

Write-Output ('Probability total: {0:N2}' -f $Total)
if ($Total -ne [decimal]1.00) { throw 'Outcome probabilities do not sum to 1.00.' }
