$ErrorActionPreference = 'Stop'
$treasuryNominalTenYearPar = [decimal]0.0498
$impliedAdjustedPayoutUSPremium = [decimal]0.0462
# S&P Global Market Intelligence, via Stock Analysis's BBW page, Stock Price Statistics, Dec. 21, 2026.
$equityBetaFiveYear = [decimal]1.07
$reportStep = [decimal]0.005

$annualReturn = $treasuryNominalTenYearPar + $equityBetaFiveYear * $impliedAdjustedPayoutUSPremium
$reportedAnnualReturn = [Math]::Round($annualReturn/$reportStep,0,[MidpointRounding]::AwayFromZero) * $reportStep
'BBW equity market rate before display rounding: {0:P4}' -f $annualReturn
'BBW equity market rate: {0:P1}' -f $reportedAnnualReturn
