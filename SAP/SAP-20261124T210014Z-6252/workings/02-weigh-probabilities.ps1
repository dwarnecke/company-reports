# Inputs: scenario probabilities are judgments from the weigh stage.
[decimal]$integratedSuite = 0.30
[decimal]$migrationUtility = 0.45
[decimal]$openInterface = 0.20
[decimal]$trustReset = 0.05

# Decimal-arithmetic control: a known sum must equal one exactly.
[decimal]$controlLeft = 0.40
[decimal]$controlRight = 0.60
[decimal]$controlResult = $controlLeft + $controlRight
if ($controlResult -ne [decimal]1.00) {
    throw "Decimal control failed: expected 1.00, got $controlResult"
}

[decimal]$probabilitySum = $integratedSuite + $migrationUtility + $openInterface + $trustReset
if ($probabilitySum -ne [decimal]1.00) {
    throw "Probability sum failed: expected 1.00, got $probabilitySum"
}

Write-Output ("Decimal control: {0:N2} + {1:N2} = {2:N2}" -f $controlLeft, $controlRight, $controlResult)
Write-Output ("Integrated Suite: {0:N2}" -f $integratedSuite)
Write-Output ("Migration Utility: {0:N2}" -f $migrationUtility)
Write-Output ("Open Interface: {0:N2}" -f $openInterface)
Write-Output ("Trust Reset: {0:N2}" -f $trustReset)
Write-Output ("Probability sum: {0:N2}" -f $probabilitySum)
