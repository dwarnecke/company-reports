Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Scenario probabilities.  Keep as decimals and change only these inputs.
[decimal]$durableCore = 0.55
[decimal]$dataPlatform = 0.20
[decimal]$moatErosion = 0.20
[decimal]$trustFracture = 0.04
[decimal]$restructuring = 0.01

# Small known decimal-arithmetic check.
[decimal]$check = [decimal]'0.10' + [decimal]'0.20'
if ($check -ne [decimal]'0.30') {
    throw "Decimal arithmetic check failed: $check"
}

[decimal]$total = $durableCore + $dataPlatform + $moatErosion + $trustFracture + $restructuring
if ($total -ne [decimal]'1.00') {
    throw "Outcome probabilities must total 1.00; actual total is $total"
}

[pscustomobject]@{
    DurableCore = $durableCore
    DataPlatform = $dataPlatform
    MoatErosion = $moatErosion
    TrustFracture = $trustFracture
    Restructuring = $restructuring
    Total = $total
} | Format-List
