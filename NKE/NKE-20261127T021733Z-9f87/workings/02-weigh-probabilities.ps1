# NIKE weigh-stage outcome probability check
# Inputs are probabilities only; no operating or valuation figures are set here.
# All arithmetic uses [decimal].

[decimal]$controlA = 0.1
[decimal]$controlB = 0.2
[decimal]$controlExpected = 0.3

$probabilities = [ordered]@{
    'O1 Performance renewal' = [decimal]0.40
    'O2 Managed maturity'    = [decimal]0.35
    'O3 Brand erosion'       = [decimal]0.20
    'O4 Forced reset'        = [decimal]0.05
}

[decimal]$controlActual = $controlA + $controlB
if ($controlActual -ne $controlExpected) { throw 'Decimal arithmetic control failed.' }

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $total += $entry.Value
    Write-Output ("{0}: {1:P0}" -f $entry.Key, $entry.Value)
}

Write-Output ("CONTROL 0.1 + 0.2 = {0} (expected {1})" -f $controlActual, $controlExpected)
Write-Output ("TOTAL: {0:P0}" -f $total)
if ($total -ne [decimal]1.00) { throw 'Outcome probabilities do not sum to 1.00.' }
