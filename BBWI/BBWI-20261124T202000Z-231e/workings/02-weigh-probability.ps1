$ErrorActionPreference = 'Stop'

# Inputs: scenario probabilities. This stage sets no operating or valuation figures.
[decimal]$relevanceRenewal = 0.30
[decimal]$managedMaturity = 0.40
[decimal]$promotionSpiral = 0.25
[decimal]$restructuring = 0.05

# Small known decimal calculation required by the common calculation policy.
[decimal]$knownCheck = [decimal]0.25 + [decimal]0.75
Write-Output "Known decimal check: 0.25 + 0.75 = $knownCheck"
if ($knownCheck -ne [decimal]1.00) {
    throw 'Known decimal check failed.'
}

[decimal]$total = $relevanceRenewal + $managedMaturity + $promotionSpiral + $restructuring
Write-Output "Relevance Renewal probability: $relevanceRenewal"
Write-Output "Managed Maturity probability: $managedMaturity"
Write-Output "Promotion Spiral probability: $promotionSpiral"
Write-Output "Restructuring probability: $restructuring"
Write-Output "Total probability: $total"

if ($total -ne [decimal]1.00) {
    throw "Probabilities must sum to 1.00; calculated $total."
}
