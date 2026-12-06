$ErrorActionPreference = 'Stop'

# Outcome probabilities. These are judgments, not outputs of a valuation model.
[decimal]$platformFlywheel = 0.35
[decimal]$processorEquilibrium = 0.40
[decimal]$rollupRetrenchment = 0.20
[decimal]$financialRestructuring = 0.05

# Required arithmetic sanity check using decimal multiplication.
[decimal]$check = 100
$check *= [decimal]1.10
$check *= [decimal]1.10
if ($check -ne [decimal]121) { throw "Decimal arithmetic check failed: $check" }

[decimal]$total = $platformFlywheel + $processorEquilibrium + $rollupRetrenchment + $financialRestructuring
if ($total -ne [decimal]1.00) { throw "Probabilities do not sum to 1.00: $total" }

Write-Output "Decimal check (100 x 1.10 x 1.10): $check"
Write-Output "Platform Flywheel: $platformFlywheel"
Write-Output "Processor Equilibrium: $processorEquilibrium"
Write-Output "Roll-up Retrenchment: $rollupRetrenchment"
Write-Output "Financial Restructuring: $financialRestructuring"
Write-Output "Total probability: $total"
