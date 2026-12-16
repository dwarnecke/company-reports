$ErrorActionPreference = 'Stop'

# Set before obtaining the quote. The starting reference is Ladder's 7.6% yield on
# new senior loans. Common equity carries the residual volatility of ordinary
# funding, loan spreads and rent. The 11.5% judgment adds no separate default or moat premium.
$marketReturn = .115d
$outcomes = @(@(.55d,.24d),@(.20d,1.35d),@(.20d,0d),@(.05d,.21d))
$grossRevenue = 385.913d
$segmentData = [ordered]@{
    Loans=@(165.879d,269.135d,151.206d)
    Securities=@(105.758d,42.414d,93.959d)
    'Real estate'=@(99.638d,99.085d,.257d)
}
$known = 100d / (1.10d * 1.10d)
if ([math]::Abs($known - 82.64462809917355371900826446d) -gt .000000001d) { throw 'Known calculation failed' }

$fair = 0d
$totalProbability = 0d
foreach ($row in $outcomes) {
    $fair += $row[0] * $row[1]
    $totalProbability += $row[0]
}
if ($totalProbability -ne 1d) { throw 'Probabilities must add to one' }
Write-Output ('Market return {0:P1}; weighted value before display rounding {1:0.0000}; displayed value {2:0.00}' -f $marketReturn,$fair,$fair)
foreach ($name in $segmentData.Keys) {
    $numbers = $segmentData[$name]
    Write-Output ('{0}: revenue share {1:P1}; revenue growth {2:P1}; operating margin {3:P1}' -f $name,($numbers[0]/$grossRevenue),($numbers[0]/$numbers[1]-1d),($numbers[2]/$numbers[0]))
}
