$ErrorActionPreference = 'Stop'

# SPCX final-report sensitivities using the corrected schedules.
# Units are USD billions except per-share values and ratios.

$control = [decimal]10 / [decimal]4
if ($control -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }

. .\05-compare-consensus-bridge.ps1 | Out-Null
. .\06-review-final-check.ps1 | Out-Null

$baseRate = [decimal]0.0939
$minus100Rate = $baseRate - [decimal]0.01
$plus100Rate = $baseRate + [decimal]0.01
$minus100 = Get-CorrectedValuesAtRate $minus100Rate
$plus100 = Get-CorrectedValuesAtRate $plus100Rate
$script:r = $baseRate

Write-Output ('RATES|base={0:P2}|minus100={1:P2}|plus100={2:P2}' -f $baseRate,$minus100Rate,$plus100Rate)
foreach ($outcome in $outcomes) {
    # L=0 implements the model's zero-new-borrowing convention while retaining
    # opening debt and its interest cost. The terminal compute correction, where
    # applicable, is recomputed at the same zero lender share.
    $zeroBorrowing = Review-Outcome $outcome ([decimal]0) $correctedExcessAssets $true
    Write-Output ('{0}|minus100={1:N8}|plus100={2:N8}|zero new borrowing={3:N8}|zero-borrowing unfloored={4:N8}' -f $outcome.Name,$minus100.Values[$outcome.Id],$plus100.Values[$outcome.Id],$zeroBorrowing.PerShare,$zeroBorrowing.UnflooredPerShare)
}
Write-Output ('WEIGHTED RATE CHECK|minus100={0:N8}|plus100={1:N8}' -f $minus100.Weighted,$plus100.Weighted)

