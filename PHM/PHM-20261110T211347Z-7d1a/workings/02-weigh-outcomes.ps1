# PulteGroup (PHM) weigh-stage calculations
# Valuation date: 2026-11-10. Monetary inputs are USD millions.
# Sources: PulteGroup Q3 2026 Form 10-Q and the research-stage TTM bridge.

$ErrorActionPreference = 'Stop'

# Required decimal arithmetic sanity test.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic sanity test failed.' }
Write-Output "Decimal test: 2 + 2 = $known"

# Research-stage TTM baseline.
$revenue = [decimal]15976.123
$reportedInputOwnerCashFlow = [decimal]1206.372
$baselineOwnerCashMargin = $reportedInputOwnerCashFlow / $revenue

# September 30, 2026 balance-sheet and risk-scale inputs.
$inventory = [decimal]14090.509
$equity = [decimal]13095.961
$cash = [decimal]1369.902
$revolverAvailability = [decimal]1400.000
$homebuildingDebt = [decimal]1808.896
$ttmLandCharges = [decimal]122.133
$optionDeposits = [decimal]686.300
$refundableOptionDeposits = [decimal]15.100
$claimsReserve = [decimal]259.810

$atRiskOptionDeposits = $optionDeposits - $refundableOptionDeposits
$liquidity = $cash + $revolverAvailability
$claimsEscalationThreshold = $equity * [decimal]0.05
$landResetChargeThreshold = $inventory * [decimal]0.05

Write-Output "`nStarting-scale checks:"
Write-Output ('Reported-input TTM owner-cash margin = {0:N3} / {1:N3} = {2:N2}%' -f $reportedInputOwnerCashFlow,$revenue,($baselineOwnerCashMargin*100))
Write-Output ('TTM land charges / inventory = {0:N3} / {1:N3} = {2:N2}%' -f $ttmLandCharges,$inventory,($ttmLandCharges/$inventory*100))
Write-Output ('Option deposits at risk = {0:N3} - {1:N3} = {2:N3}, or {3:N2}% of inventory' -f $optionDeposits,$refundableOptionDeposits,$atRiskOptionDeposits,($atRiskOptionDeposits/$inventory*100))
Write-Output ('Cash + revolver availability = {0:N3} + {1:N3} = {2:N3}, or {3:N2}% of inventory' -f $cash,$revolverAvailability,$liquidity,($liquidity/$inventory*100))
Write-Output ('Homebuilding debt / equity = {0:N3} / {1:N3} = {2:N2}%' -f $homebuildingDebt,$equity,($homebuildingDebt/$equity*100))
Write-Output ('Claims reserve / equity = {0:N3} / {1:N3} = {2:N2}%' -f $claimsReserve,$equity,($claimsReserve/$equity*100))
Write-Output ('Observable claims-escalation threshold (5% of starting equity) = {0:N3}' -f $claimsEscalationThreshold)
Write-Output ('Observable land-reset charge threshold (5% of starting inventory) = {0:N3}' -f $landResetChargeThreshold)

# Unconditional subjective probabilities fixed from evidence, not valuation.
$outcomes = @(
    [pscustomobject]@{Id='O1';Name='Adaptive through-cycle operation';Probability=[decimal]0.49;MarginLabel='5%-9% normalized owner-cash margin across P2-P10'},
    [pscustomobject]@{Id='O2';Name='Active-adult share capture';Probability=[decimal]0.20;MarginLabel='8%-12% normalized owner-cash margin once projects mature'},
    [pscustomobject]@{Id='O3';Name='High-cost land reset';Probability=[decimal]0.24;MarginLabel='-3%-4% in stress years; 3%-6% after reinvestment resets'},
    [pscustomobject]@{Id='O4';Name='Construction-claims disruption';Probability=[decimal]0.05;MarginLabel='-2%-5% during event; 3%-7% after remediation'},
    [pscustomobject]@{Id='O5';Name='Capital restructuring';Probability=[decimal]0.02;MarginLabel='Negative before event; not meaningful after restructuring'}
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}
if (($outcomes.Id | Sort-Object -Unique).Count -ne $outcomes.Count) {
    throw 'Outcome IDs are not unique.'
}

Write-Output "`nUnconditional subjective outcomes:"
foreach ($outcome in $outcomes) {
    Write-Output ('{0} {1}: {2:N2}% -- {3}' -f $outcome.Id,$outcome.Name,($outcome.Probability*100),$outcome.MarginLabel)
}
Write-Output ('Probability sum = {0:N12}' -f $probabilitySum)

# Named twelve-month periods from the valuation date, not fiscal years.
$valuationDate = [datetime]'2026-11-10'
Write-Output "`nPartition test dates:"
1..10 | ForEach-Object {
    $endDate = $valuationDate.AddYears($_)
    Write-Output ('P{0} ends {1:yyyy-MM-dd}' -f $_,$endDate)
}

Write-Output "`nPriority assignment: O5 restructuring; then O4 claims disruption; then O3 land reset; then O2 active-adult share capture; residual O1."
