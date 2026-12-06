$ErrorActionPreference = 'Stop'

# Albemarle (ALB) weigh-stage reproducibility script.
# Monetary inputs are USD millions. Probabilities and margins are decimals.
# Sources for historical inputs: Albemarle 2025 Form 10-K and Q3 2026 Form 10-Q.

Write-Output 'DECIMAL TEST'
$decimalTest = [decimal]'0.1' + [decimal]'0.2'
Write-Output ("0.1 + 0.2 = {0}" -f $decimalTest)
if ($decimalTest -ne [decimal]'0.3') { throw 'Decimal arithmetic test failed.' }

$valuationDate = [datetime]'2026-11-09'
Write-Output ''
Write-Output 'FORECAST PERIOD ENDS'
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    Write-Output ("P{0} ends {1:yyyy-MM-dd}" -f $_,$periodEnd)
}

# Outcomes are mechanisms, not lithium-price bands. The partition tests them in
# this order: financial restructuring, portfolio transaction, successful
# resource expansion, conversion retreat, and then the residual core harvest.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Resource expansion'; Probability=[decimal]'0.29'; EarlyOwnerCashLow=[decimal]'0.02'; EarlyOwnerCashHigh=[decimal]'0.10'; MatureOwnerCashLow=[decimal]'0.12'; MatureOwnerCashHigh=[decimal]'0.18' },
    [pscustomobject]@{ ID='O2'; Name='Core harvest'; Probability=[decimal]'0.43'; EarlyOwnerCashLow=[decimal]'0.06'; EarlyOwnerCashHigh=[decimal]'0.13'; MatureOwnerCashLow=[decimal]'0.08'; MatureOwnerCashHigh=[decimal]'0.13' },
    [pscustomobject]@{ ID='O3'; Name='Conversion retreat'; Probability=[decimal]'0.18'; EarlyOwnerCashLow=[decimal]'-0.08'; EarlyOwnerCashHigh=[decimal]'0.00'; MatureOwnerCashLow=[decimal]'0.00'; MatureOwnerCashHigh=[decimal]'0.06' },
    [pscustomobject]@{ ID='O4'; Name='Portfolio transaction'; Probability=[decimal]'0.08'; EarlyOwnerCashLow=[decimal]'0.05'; EarlyOwnerCashHigh=[decimal]'0.12'; MatureOwnerCashLow=$null; MatureOwnerCashHigh=$null },
    [pscustomobject]@{ ID='O5'; Name='Financial restructuring'; Probability=[decimal]'0.02'; EarlyOwnerCashLow=[decimal]'-0.15'; EarlyOwnerCashHigh=[decimal]'-0.05'; MatureOwnerCashLow=[decimal]'-0.02'; MatureOwnerCashHigh=[decimal]'0.05' }
)

$probabilitySum = [decimal]'0'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $matureRange = if ($null -eq $outcome.MatureOwnerCashLow) {
        'transaction-specific'
    } else {
        ('{0:P0} to {1:P0}' -f $outcome.MatureOwnerCashLow,$outcome.MatureOwnerCashHigh)
    }
    Write-Output ("{0} {1}: probability={2:N2}; early pre-financing owner-cash margin={3:P0} to {4:P0}; mature={5}" -f $outcome.ID,$outcome.Name,$outcome.Probability,$outcome.EarlyOwnerCashLow,$outcome.EarlyOwnerCashHigh,$matureRange)
}
Write-Output ("Probability sum = {0:N10}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]'1')) -gt 0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}

# Historical owner cash before other identified reinvestment and net borrowing:
# common net income + D&A - capex - working-capital investment.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]'3327.957'; CommonNI=[decimal]'123.672'; DA=[decimal]'254.000'; Capex=[decimal]'953.667'; WCInvestment=[decimal]'-111.722' },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]'7320.104'; CommonNI=[decimal]'2689.816'; DA=[decimal]'300.841'; Capex=[decimal]'1261.646'; WCInvestment=[decimal]'1414.702' },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]'9617.203'; CommonNI=[decimal]'1573.476'; DA=[decimal]'429.944'; Capex=[decimal]'2154.542'; WCInvestment=[decimal]'905.982' },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]'5377.526'; CommonNI=[decimal]'-1316.096'; DA=[decimal]'588.638'; Capex=[decimal]'1680.529'; WCInvestment=[decimal]'-852.905' },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]'5142.733'; CommonNI=[decimal]'-677.378'; DA=[decimal]'658.678'; Capex=[decimal]'589.801'; WCInvestment=[decimal]'-355.085' },
    [pscustomobject]@{ Year='TTM'; Revenue=[decimal]'6153.172'; CommonNI=[decimal]'514.881'; DA=[decimal]'645.720'; Capex=[decimal]'406.166'; WCInvestment=[decimal]'-172.748' }
)

Write-Output ''
Write-Output 'REPORTED OWNER-CASH MARGINS BEFORE OTHER REINVESTMENT AND NET BORROWING'
foreach ($row in $history) {
    $ownerCash = $row.CommonNI + $row.DA - $row.Capex - $row.WCInvestment
    $margin = $ownerCash / $row.Revenue
    Write-Output ("{0}: NI {1:N3} + D&A {2:N3} - capex {3:N3} - WC investment {4:N3} = {5:N3}; margin={6:P2}" -f $row.Year,$row.CommonNI,$row.DA,$row.Capex,$row.WCInvestment,$ownerCash,$margin)
}

Write-Output ''
Write-Output 'TTM FINANCING BRIDGE'
$ttmOwnerCashBeforeFinancing = [decimal]'927.183'
$ttmNetBorrowing = [decimal]'-1732.949'
$ttmOwnerCashAfterFinancing = $ttmOwnerCashBeforeFinancing + $ttmNetBorrowing
$ttmRevenue = [decimal]'6153.172'
Write-Output ("Before financing={0:N3} ({1:P2} of revenue); net borrowing={2:N3}; after financing={3:N3} ({4:P2} of revenue)" -f $ttmOwnerCashBeforeFinancing,($ttmOwnerCashBeforeFinancing/$ttmRevenue),$ttmNetBorrowing,$ttmOwnerCashAfterFinancing,($ttmOwnerCashAfterFinancing/$ttmRevenue))

# Midpoints of management's Q3 2026 full-company scenario ranges. These are
# sensitivity evidence only, not adopted forecasts or probability anchors.
$scenarioLowPrice = [decimal]'10'
$scenarioMidPrice = [decimal]'20'
$scenarioHighPrice = [decimal]'30'
$scenarioLowEbitda = ([decimal]'900' + [decimal]'1000') / [decimal]'2'
$scenarioMidEbitda = ([decimal]'2400' + [decimal]'2600') / [decimal]'2'
$scenarioHighEbitda = ([decimal]'4200' + [decimal]'4400') / [decimal]'2'
$slopeLowToMid = ($scenarioMidEbitda - $scenarioLowEbitda) / ($scenarioMidPrice - $scenarioLowPrice)
$slopeMidToHigh = ($scenarioHighEbitda - $scenarioMidEbitda) / ($scenarioHighPrice - $scenarioMidPrice)
$slopeOverall = ($scenarioHighEbitda - $scenarioLowEbitda) / ($scenarioHighPrice - $scenarioLowPrice)
Write-Output ''
Write-Output 'MANAGEMENT SCENARIO SENSITIVITY (NOT AN ADOPTED FORECAST)'
Write-Output ("EBITDA midpoint sensitivity: USD {0:N1}m per USD 1/kg from 10 to 20; USD {1:N1}m from 20 to 30; USD {2:N1}m overall" -f $slopeLowToMid,$slopeMidToHigh,$slopeOverall)
