$ErrorActionPreference = 'Stop'

# Valuation conclusions and fiscal 2025 / 2024 external segment sales, USDm.
$outcomeProbabilities = [decimal[]]('0.50','0.20','0.20','0.08','0.02')
$outcomeValues = [decimal[]]('172.41','251.20','9.95','35.04','0.00')
$fiscal2025Sales = [decimal]45426
$segment2025 = [decimal[]](32240,6235,4487,177)
$segment2024 = [decimal[]](30579,5542,2506,81)
$segmentNames = @('Medicaid','Medicare','Marketplace','Other')
$afterTaxOperatingReturn = [decimal]'0.0747'
$ordinaryRefinancingRate = [decimal]'0.0625'
$normalCashTax = [decimal]'0.25'
$fundedDebt = [decimal]3975
$investedCapital = [decimal]8022

if ([decimal]121/([decimal]'1.1'*[decimal]'1.1') -ne 100) { throw 'Decimal arithmetic check' }
$checkedOutcomes = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-verified-table.json') | ConvertFrom-Json
$weighted = [decimal]0
$probabilityTotal = [decimal]0
for ($i=0;$i -lt $outcomeValues.Count;$i++) {
    if ([decimal]$checkedOutcomes[$i].probability -ne $outcomeProbabilities[$i] -or
        [decimal]$checkedOutcomes[$i].fair_value -ne $outcomeValues[$i]) { throw 'Outcome differs from valuation conclusion' }
    $weighted += $outcomeProbabilities[$i]*$outcomeValues[$i]
    $probabilityTotal += $outcomeProbabilities[$i]
}
if ($probabilityTotal -ne 1 -or [math]::Round($weighted,2) -ne [decimal]'141.24') { throw 'Weighted valuation check' }
$debtShare = $fundedDebt/$investedCapital
$afterTaxFinancing = $ordinaryRefinancingRate*(1-$normalCashTax)
$marketRate = ($afterTaxOperatingReturn-$debtShare*$afterTaxFinancing)/(1-$debtShare)
$marketRateRounded = [math]::Round($marketRate/[decimal]'0.005')*[decimal]'0.005'
'Weighted value {0:F4}, displayed {1:F0}. Market return {2:P4}, displayed {3:P1}.' -f $weighted,$weighted,$marketRate,$marketRateRounded
for ($i=0;$i -lt $segmentNames.Count;$i++) {
    '{0}: share {1:P1}, growth {2:P1}' -f $segmentNames[$i],($segment2025[$i]/$fiscal2025Sales),($segment2025[$i]/$segment2024[$i]-1)
}
