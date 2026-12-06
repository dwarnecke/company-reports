Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: unconditional outcome probabilities as of 2026-11-24.
[decimal]$ProgramRenewal = 0.60
[decimal]$BuyerSqueeze = 0.35
[decimal]$FinancialRestructuring = 0.05
[decimal]$PreferredStep = 0.05

# Small known calculation check before the task calculation.
[decimal]$KnownQuarter = 0.25
[decimal]$KnownTotal = $KnownQuarter + $KnownQuarter + $KnownQuarter + $KnownQuarter
if ($KnownTotal -ne [decimal]1.00) {
    throw "Known decimal check failed: expected 1.00, got $KnownTotal"
}

$Probabilities = [ordered]@{
    A_ProgramRenewal = $ProgramRenewal
    B_BuyerSqueeze = $BuyerSqueeze
    C_FinancialRestructuring = $FinancialRestructuring
}

foreach ($Entry in $Probabilities.GetEnumerator()) {
    if (($Entry.Value % $PreferredStep) -ne [decimal]0.00) {
        throw "$($Entry.Key) is not in a 0.05 probability step: $($Entry.Value)"
    }
}

[decimal]$ProbabilityTotal = [decimal]0.00
foreach ($Probability in $Probabilities.Values) {
    $ProbabilityTotal += $Probability
}

if ($ProbabilityTotal -ne [decimal]1.00) {
    throw "Probability total must equal 1.00; got $ProbabilityTotal"
}

"Known decimal check: {0:N2}" -f $KnownTotal
foreach ($Entry in $Probabilities.GetEnumerator()) {
    "{0}: {1:N2}" -f $Entry.Key, $Entry.Value
}
"Probability total: {0:N2}" -f $ProbabilityTotal
