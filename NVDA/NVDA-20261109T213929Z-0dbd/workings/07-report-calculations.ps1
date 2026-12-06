# NVIDIA final-report calculations. USD millions except per-share values.
# Reuses the independently rebuilt valuation schedules reviewed in stage 06.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. .\04-refute-recompute.ps1 | Out-Null

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return ($Numerator / $Denominator) * 100
}

# Required decimal known-answer test.
[decimal]$Known = [decimal]100 / [decimal]1.10
if ($Known -ne [decimal]'90.90909090909090909090909091') {
    throw 'Decimal known-answer test failed.'
}

foreach ($Id in @('O1','O2','O3','O4')) {
    $Result = $Results[$Id]
    foreach ($Period in @(1,5,10)) {
        $Row = $Result.Rows | Where-Object { $_.P -eq $Period }
        "KEY|$Id|P$Period|Revenue=$($Row.Revenue)|OwnerCash=$($Row.Owner)|Margin=$(Pct $Row.Owner $Row.Revenue)|PV=$($Row.PV)"
    }
    [decimal]$TerminalRevenue = $Result.TerminalRevenue
    [decimal]$TerminalOwnerCash = $Result.TerminalOwner
    "KEY|$Id|Terminal|Revenue=$TerminalRevenue|OwnerCash=$TerminalOwnerCash|Margin=$(Pct $TerminalOwnerCash $TerminalRevenue)|PV=$($Result.TVPV)"
}

[decimal]$ProbabilityTotal = 0
[decimal]$WeightedValue = 0
foreach ($Id in @('O1','O2','O3','O4','O5')) {
    $ProbabilityTotal += $Probabilities[$Id]
    [decimal]$Value = if ($Id -eq 'O5') { 0 } else { $Results[$Id].PerShare }
    $WeightedValue += $Probabilities[$Id] * $Value
}

"CHECK|Known=$Known|ProbabilityTotal=$ProbabilityTotal|WeightedValue=$WeightedValue"
