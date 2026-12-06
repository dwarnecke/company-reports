[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs from the final review and the permitted quotation lookup.
[decimal[]]$Probabilities = @([decimal]0.35, [decimal]0.40, [decimal]0.20, [decimal]0.05)
[decimal[]]$PerShareValues = @([decimal]99.91, [decimal]41.05, [decimal]4.51, [decimal]0.00)
[decimal]$RegularSessionClose = [decimal]41.09

# Small known decimal-arithmetic check.
[decimal]$Known = [decimal]100 * [decimal]1.10 * [decimal]1.10
if ($Known -ne [decimal]121.00) { throw 'Decimal arithmetic check failed.' }

[decimal]$ProbabilityTotal = [decimal]0
[decimal]$WeightedValue = [decimal]0
for ($i = 0; $i -lt $Probabilities.Count; $i++) {
    $ProbabilityTotal += $Probabilities[$i]
    $WeightedValue += $Probabilities[$i] * $PerShareValues[$i]
}

if ($ProbabilityTotal -ne [decimal]1.00) { throw 'Probabilities do not sum to one.' }

[decimal]$QuoteGap = $WeightedValue - $RegularSessionClose

Write-Output ("Known decimal check: {0:N2}" -f $Known)
Write-Output ("Probability total: {0:N2}" -f $ProbabilityTotal)
Write-Output ("Weighted value from printed outcomes: {0:N4}" -f $WeightedValue)
Write-Output ("Regular-session close: {0:N2}" -f $RegularSessionClose)
Write-Output ("Weighted-value less quote: {0:N4}" -f $QuoteGap)
