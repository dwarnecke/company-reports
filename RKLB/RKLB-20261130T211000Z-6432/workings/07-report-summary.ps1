$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Reviewed probabilities and cent-level values, in the displayed outcome order.
[decimal[]]$probabilities = @(0.30,0.35,0.10,0.10,0.10,0.04,0.01)
[decimal[]]$values = @(5.20,3.05,1.28,7.28,6.90,5.59,0.00)
# Rocket Lab FY2025 Form 10-K, Note 20, USD millions.
[decimal]$totalSales = '601.799'
$segments = [ordered]@{
    'Launch Services' = @{ Latest = [decimal]'199.042'; Prior = [decimal]'125.376' }
    'Space Systems' = @{ Latest = [decimal]'402.757'; Prior = [decimal]'310.838' }
}
[decimal]$existingDebt = '16.407'
[decimal]$investedCapital = '1197.603'
[decimal]$check = 1
for ($i=0; $i -lt 2; $i++) { $check *= [decimal]'1.1' }
if (121/$check -ne 100) { throw 'Known decimal check failed.' }

[decimal]$weighted = 0
[decimal]$totalProbability = 0
for ($i=0; $i -lt $values.Length; $i++) {
    $weighted += $probabilities[$i]*$values[$i]
    $totalProbability += $probabilities[$i]
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities must sum to one.' }
'Reviewed products sum to {0:F4}; report value {0:F2}.' -f $weighted
foreach ($name in $segments.Keys) {
    $inputs = $segments[$name]
    '{0} revenue share {1:P1}; growth {2:P1}.' -f $name,($inputs.Latest/$totalSales),($inputs.Latest/$inputs.Prior-1)
}
'Financing debt share {0:P1}.' -f ($existingDebt/$investedCapital)
'Reviewed per-share range {0:F2} to {1:F2}.' -f (($values | Measure-Object -Minimum).Minimum),(($values | Measure-Object -Maximum).Maximum)
