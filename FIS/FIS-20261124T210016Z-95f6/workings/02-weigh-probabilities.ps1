$ErrorActionPreference = 'Stop'

# Inputs: judgmental outcome probabilities as of 2026-11-24.
$probabilities = [ordered]@{
    O1_IntegratedPlatform = [decimal]'0.30'
    O2_CaptiveRepair      = [decimal]'0.40'
    O3_ModularErosion     = [decimal]'0.15'
    O4_PortfolioSeparation = [decimal]'0.10'
    O5_FinancialRestructuring = [decimal]'0.05'
}

# Small known calculation check required by the common policy.
$known = [decimal]'0.20' + [decimal]'0.30'
if ($known -ne [decimal]'0.50') {
    throw "Decimal arithmetic check failed: expected 0.50, got $known"
}

$sum = [decimal]'0.00'
foreach ($entry in $probabilities.GetEnumerator()) {
    $sum += [decimal]$entry.Value
    '{0} = {1:N2}' -f $entry.Key, $entry.Value
}

'Known decimal check = {0:N2}' -f $known
'Probability sum = {0:N2}' -f $sum

if ($sum -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00, got $sum"
}
