$Probabilities = [ordered]@{
    A = [decimal]'0.30'
    B = [decimal]'0.40'
    C = [decimal]'0.25'
    D = [decimal]'0.04'
    E = [decimal]'0.01'
}

$Total = [decimal]'0.00'
foreach ($Probability in $Probabilities.Values) {
    $Total += $Probability
}

$Probabilities.GetEnumerator() | ForEach-Object {
    "{0}: {1:N2}" -f $_.Key, $_.Value
}
"Total: {0:N2}" -f $Total

if ($Total -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00."
}
