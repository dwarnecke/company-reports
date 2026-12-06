# Inputs
[decimal]$contractedDurability = 0.30
[decimal]$managedReversion = 0.45
[decimal]$contractFracture = 0.15
[decimal]$technologyDisplacement = 0.08
[decimal]$supplyRestructuring = 0.02

# Small known calculation check
[decimal]$known = [decimal]0.10 + [decimal]0.20
if ($known -ne [decimal]0.30) {
    throw "Decimal arithmetic check failed: expected 0.30, got $known"
}

[decimal]$total = $contractedDurability + $managedReversion + $contractFracture + $technologyDisplacement + $supplyRestructuring

Write-Output ("Known decimal check: {0:N2}" -f $known)
Write-Output ("Contracted durability: {0:N2}" -f $contractedDurability)
Write-Output ("Managed reversion: {0:N2}" -f $managedReversion)
Write-Output ("Contract fracture: {0:N2}" -f $contractFracture)
Write-Output ("Technology displacement: {0:N2}" -f $technologyDisplacement)
Write-Output ("Supply restructuring: {0:N2}" -f $supplyRestructuring)
Write-Output ("Probability total: {0:N2}" -f $total)

if ($total -ne [decimal]1.00) {
    throw "Probabilities must sum to 1.00; got $total"
}
