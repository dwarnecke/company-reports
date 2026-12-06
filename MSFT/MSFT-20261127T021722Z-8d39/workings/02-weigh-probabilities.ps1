$ErrorActionPreference = 'Stop'

# Inputs: scenario probabilities. Operating-model figures belong in Stage 03, not here.
[decimal]$stackCompounds = 0.40
[decimal]$computeUtility = 0.30
[decimal]$agentDisplacement = 0.15
[decimal]$regulatedAccess = 0.15

# Small known calculation required by the run policy.
[decimal]$known = [decimal]1.25 + [decimal]0.75
if ($known -ne [decimal]2.00) {
    throw "Known decimal-arithmetic check failed: $known"
}

[decimal]$total = $stackCompounds + $computeUtility + $agentDisplacement + $regulatedAccess
if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities do not sum to 1.00: $total"
}

[pscustomobject]@{
    KnownCheck       = $known.ToString('0.00')
    StackCompounds   = $stackCompounds.ToString('0.00')
    ComputeUtility   = $computeUtility.ToString('0.00')
    AgentDisplacement = $agentDisplacement.ToString('0.00')
    RegulatedAccess  = $regulatedAccess.ToString('0.00')
    ProbabilityTotal = $total.ToString('0.00')
} | Format-List
