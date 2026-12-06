Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities. Going-concern outcomes use 0.05 steps;
# low-probability outcomes use 0.01 steps as permitted by the stage rules.
[decimal]$EcosystemCompounds = 0.30
[decimal]$RetailSteady       = 0.45
[decimal]$NetworkBurden      = 0.20
[decimal]$RegulatoryFracture = 0.04
[decimal]$BalanceRestructure = 0.01

# Small known calculation check before the substantive arithmetic.
[decimal]$KnownCheck = [decimal]2 + [decimal]2
if ($KnownCheck -ne [decimal]4) {
    throw "Decimal arithmetic check failed."
}

[decimal]$ProbabilitySum =
    $EcosystemCompounds +
    $RetailSteady +
    $NetworkBurden +
    $RegulatoryFracture +
    $BalanceRestructure

if ($ProbabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; actual sum: $ProbabilitySum"
}

$Results = [ordered]@{
    'O1 Ecosystem compounds' = $EcosystemCompounds
    'O2 Retail steady'       = $RetailSteady
    'O3 Network burden'      = $NetworkBurden
    'O4 Regulatory fracture' = $RegulatoryFracture
    'O5 Balance restructure' = $BalanceRestructure
    'Probability sum'        = $ProbabilitySum
}

$Results.GetEnumerator() | ForEach-Object {
    '{0}: {1:N2}' -f $_.Key, $_.Value
}
