[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs. Probabilities are judgments in the weigh stage, not model outputs.
[decimal]$coreCompounding = 0.35
[decimal]$exchangeBreakout = 0.20
[decimal]$promotionalTreadmill = 0.20
[decimal]$regulatoryReset = 0.20
[decimal]$restructuring = 0.05

# Small known arithmetic check required by the common policy.
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) {
    throw "Decimal arithmetic check failed: expected 5, got $known"
}

[decimal]$total =
    $coreCompounding +
    $exchangeBreakout +
    $promotionalTreadmill +
    $regulatoryReset +
    $restructuring

if ($total -ne [decimal]1) {
    throw "Outcome probabilities must sum to 1.00; got $total"
}

[pscustomobject]@{
    CoreCompounding       = $coreCompounding
    ExchangeBreakout      = $exchangeBreakout
    PromotionalTreadmill  = $promotionalTreadmill
    RegulatoryReset       = $regulatoryReset
    Restructuring         = $restructuring
    Total                 = $total
} | Format-List
