# Alibaba outcome probabilities for the 2026-11-24 weigh stage.
# Probabilities are judgments, not outputs of a valuation model.

$IntegratedAiPlatform = [decimal]'0.20'
$DurableDualEngine = [decimal]'0.40'
$CommerceDisplacement = [decimal]'0.15'
$AiCapitalTrap = [decimal]'0.20'
$ClaimFracture = [decimal]'0.05'
$ProbabilityStep = [decimal]'0.05'

function Test-ProbabilityStep([decimal]$Value, [decimal]$Step) {
    $units = $Value / $Step
    return $units -eq [decimal]::Truncate($units)
}

$probabilities = @(
    $IntegratedAiPlatform,
    $DurableDualEngine,
    $CommerceDisplacement,
    $AiCapitalTrap,
    $ClaimFracture
)

$sum = [decimal]'0'
$allOnStep = $true
foreach ($probability in $probabilities) {
    $sum += $probability
    if (-not (Test-ProbabilityStep $probability $ProbabilityStep)) {
        $allOnStep = $false
    }
}

Write-Output "Integrated AI platform: $IntegratedAiPlatform"
Write-Output "Durable dual engine: $DurableDualEngine"
Write-Output "Commerce displacement: $CommerceDisplacement"
Write-Output "AI capital trap: $AiCapitalTrap"
Write-Output "Claim fracture: $ClaimFracture"
Write-Output "Probability sum: $sum"
Write-Output "All probabilities on $ProbabilityStep step: $allOnStep"

if ($sum -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00."
}
if (-not $allOnStep) {
    throw "Outcome probabilities must use the selected step."
}
