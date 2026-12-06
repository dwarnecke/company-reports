# FMC weigh-stage outcome probabilities
# Probabilities are judgments based on evidence reviewed through 2026-11-26.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------- Inputs ----------------
$outcomes = [ordered]@{
    'O1 Channel reset'         = [decimal]0.40
    'O2 Portfolio renewal'     = [decimal]0.20
    'O3 Generic decline'       = [decimal]0.30
    'O4 Capital restructuring' = [decimal]0.10
}

# ---------------- Known arithmetic check ----------------
$known = [decimal]0.40 + [decimal]0.60
if ($known -ne [decimal]1.00) {
    throw "Known decimal check failed: expected 1.00, received $known"
}
Write-Output "CHECK PASS: known decimal sum = $known"

# ---------------- Probability check ----------------
$sum = [decimal]0
foreach ($entry in $outcomes.GetEnumerator()) {
    if ($entry.Value -lt [decimal]0 -or $entry.Value -gt [decimal]1) {
        throw "Probability outside [0,1]: $($entry.Key) = $($entry.Value)"
    }
    $sum += $entry.Value
    Write-Output ("{0}={1:P0}" -f $entry.Key, $entry.Value)
}

if ($sum -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00; received $sum"
}
Write-Output "CHECK PASS: outcome probability sum = $sum"
