$ErrorActionPreference = 'Stop'

# USD billions. Run-rate revenue and future sizes are judgments. Loan balances
# and household plus nonfinancial business debt are 2026 Q3 observations.
$startingRevenue = [decimal]5.00
$startingLoans = [decimal]89.808
$startingMarket = [decimal]45500
$marketGrowth = [decimal]0.04
$stressYear = 3
$stressDecline = [decimal]0.035
$legacy2023Revenue = [decimal]1.695371
$legacy2025Revenue = [decimal]2.054851
$wintrust2019Revenue = [decimal]1.462091
$wintrust2025Revenue = [decimal]2.725992
$outcomes = @(
    [pscustomobject]@{ ID='A'; Revenue5=[decimal]6.7; Revenue10=[decimal]8.7; Loans10=[decimal]165; Probability=[decimal]0.65 }
    [pscustomobject]@{ ID='B'; Revenue5=[decimal]5.5; Revenue10=[decimal]6.7; Loans10=[decimal]126; Probability=[decimal]0.25 }
    [pscustomobject]@{ ID='C'; Revenue5=[decimal]6.5; Revenue10=[decimal]8.45; Loans10=[decimal]165; Probability=[decimal]0.09 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.01 }
)

function Get-Factor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $years; $i++) { $factor *= (1 + $rate) }
    $factor
}

function Get-Growth([decimal]$starting, [decimal]$ending, [int]$years) {
    $low = [decimal]-0.99
    $high = [decimal]1
    for ($i = 0; $i -lt 55; $i++) {
        $middle = ($low + $high) / 2
        if (($starting * (Get-Factor $middle $years)) -lt $ending) { $low = $middle }
        else { $high = $middle }
    }
    ($low + $high) / 2
}

if ((Get-Factor 0.10 2) -ne [decimal]1.21) { throw 'Compound arithmetic check failed' }
if ([math]::Abs([decimal]((Get-Growth 100 121 2) - [decimal]0.1)) -gt [decimal]0.000001) { throw 'Annual growth check failed' }
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one' }

$market10 = $startingMarket * (Get-Factor $marketGrowth 10)
'Starting market: {0:N1}bn, P10 market: {1:N1}bn, starting share proxy: {2:P3}' -f $startingMarket,$market10,($startingLoans/$startingMarket)
'Legacy 2023–25 revenue CAGR: {0:P2}, Wintrust 2019–25 revenue CAGR: {1:P2}' -f (Get-Growth $legacy2023Revenue $legacy2025Revenue 2),(Get-Growth $wintrust2019Revenue $wintrust2025Revenue 6)
'ID | P5 revenue | P10 revenue | CAGR 0–5 | CAGR 0–10 | CAGR 5–10 | P10 loan share | Pre-trough revenue | Trough revenue | First year above pre-trough'
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Revenue5) { continue }
    $growth = Get-Growth $startingRevenue ($outcome.Revenue5 / (1 - $stressDecline)) 4
    $peak = $startingRevenue * (Get-Factor $growth ($stressYear - 1))
    $trough = $peak * (1 - $stressDecline)
    $recovery = $trough
    $recoverYear = $stressYear
    while ($recovery -le $peak -and $recoverYear -lt 5) {
        $recovery *= (1 + $growth)
        $recoverYear++
    }
    '{0} | {1:F2} | {2:F2} | {3:P2} | {4:P2} | {5:P2} | {6:P3} | {7:F3} | {8:F3} | P{9}' -f
        $outcome.ID,$outcome.Revenue5,$outcome.Revenue10,
        (Get-Growth $startingRevenue $outcome.Revenue5 5),
        (Get-Growth $startingRevenue $outcome.Revenue10 10),
        (Get-Growth $outcome.Revenue5 $outcome.Revenue10 5),
        ($outcome.Loans10 / $market10),$peak,$trough,$recoverYear
}
