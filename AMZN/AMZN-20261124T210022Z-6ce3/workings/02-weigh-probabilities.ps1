# AMZN Stage 02 (Weigh): probability audit
# Valuation date: 2026-11-24
# Inputs are decimal probabilities and are intentionally the only forward
# numerical assumptions in this stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$integratedCompounding = 0.50
[decimal]$cloudOverbuild       = 0.25
[decimal]$commerceFragmentation = 0.15
[decimal]$mandatedUnbundling   = 0.10

# Small known arithmetic check.
[decimal]$check = ([decimal]2 + [decimal]3) * [decimal]4
if ($check -ne [decimal]20) {
    throw "Decimal arithmetic check failed: expected 20, got $check"
}

[decimal]$sum = $integratedCompounding + $cloudOverbuild +
    $commerceFragmentation + $mandatedUnbundling

"Decimal check: $check"
"Integrated compounding: {0:P0}" -f $integratedCompounding
"Cloud overbuild: {0:P0}" -f $cloudOverbuild
"Commerce fragmentation: {0:P0}" -f $commerceFragmentation
"Mandated unbundling: {0:P0}" -f $mandatedUnbundling
"Probability sum: {0:N2}" -f $sum

if ($sum -ne [decimal]1.00) {
    throw "Probabilities must sum to 1.00; got $sum"
}
