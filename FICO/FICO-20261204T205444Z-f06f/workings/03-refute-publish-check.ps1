$ErrorActionPreference = 'Stop'

# Copy of the final published table, independently compared with the rebuilt book.
$published = @'
[
  {"name": "Premium Persists", "probability": 0.30, "fair_value": 877.15},
  {"name": "Price Convergence", "probability": 0.40, "fair_value": 554.38},
  {"name": "Rival Standard", "probability": 0.20, "fair_value": 199.60},
  {"name": "Platform Breakout", "probability": 0.08, "fair_value": 770.85},
  {"name": "Debt Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@

$outcomes = $published | ConvertFrom-Json
$ledger = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$total = [decimal]0
$weighted = [decimal]0
$before = [decimal]0
$afterInterest = [decimal]0
for ($i=0;$i -lt $outcomes.Count;$i++) {
    $row = $outcomes[$i]
    $fields = @($row.PSObject.Properties.Name)
    $weight = [decimal]$row.probability
    if ($fields.Count -ne 3 -or @($fields | Where-Object { $_ -notin 'name','probability','fair_value' }).Count -ne 0) { throw 'Invalid JSON schema' }
    if ($row.name -ne $ledger[$i].Name -or $weight -ne [decimal]$ledger[$i].Probability -or [decimal]$row.fair_value -ne [decimal]::Round([decimal]$ledger[$i].Value,2)) { throw 'Published list does not match computed list' }
    if ($weight -ge [decimal]0.10 -and $weight % [decimal]0.05 -ne 0) { throw 'Probability increment invalid' }
    if ($weight % [decimal]0.01 -ne 0) { throw 'Probability precision invalid' }
    $total += $weight
    $weighted += $weight*[decimal]$row.fair_value
    $before += $weight*[decimal]::Round([decimal]$ledger[$i].Recomputed,2)
    $afterInterest += $weight*[decimal]::Round([decimal]$ledger[$i].InterestOnly,2)
}
if ($outcomes.Count -ne $ledger.Count -or [math]::Abs($total-1) -gt [decimal]0.000000001 -or [decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne [decimal]586.49) { throw 'Final totals mismatch' }
'Validated final JSON, probability total {0:N9}, printed weighted {1:N4}; F1 {2:+0.0000;-0.0000}; F2 {3:+0.0000;-0.0000}.' -f $total,$weighted,($afterInterest-$before),($weighted-$afterInterest)
