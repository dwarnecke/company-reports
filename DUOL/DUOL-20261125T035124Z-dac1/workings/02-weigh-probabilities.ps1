$ErrorActionPreference = 'Stop'

# Inputs: stage probabilities. Operating assumptions intentionally remain qualitative.
$outcomes = [ordered]@{
    O1_LearningPlatform  = [decimal]'0.30'
    O2_LanguageIncumbent = [decimal]'0.50'
    O3_AIUnbundling      = [decimal]'0.20'
}

# Required known-value check before the stage calculation.
$check = [decimal]'1.1' + [decimal]'2.2'
if ($check -ne [decimal]'3.3') {
    throw "Decimal arithmetic check failed: expected 3.3, received $check"
}
Write-Output "Decimal arithmetic check: 1.1 + 2.2 = $check (PASS)"

$total = [decimal]'0'
foreach ($entry in $outcomes.GetEnumerator()) {
    $total += [decimal]$entry.Value
    Write-Output ("{0}: {1:P0}" -f $entry.Key, $entry.Value)
}

Write-Output ("Probability total: {0:N2}" -f $total)
if ($total -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00; received $total"
}
Write-Output 'Probability total check: PASS'
