# Salesforce (CRM) weigh-stage probability check
# Valuation date: 2026-11-24
# This stage intentionally contains no operating-model assumptions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-engine check.
[decimal]$check = [decimal]0.25 + [decimal]0.40 + [decimal]0.25 + [decimal]0.08 + [decimal]0.02
if ($check -ne [decimal]1.00) { throw "Decimal arithmetic check failed." }

# Probabilities are judgments, assigned directly rather than rescaled.
$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Agentic control plane'; Probability = [decimal]0.25 }
    [pscustomobject]@{ ID = 'O2'; Name = 'Durable incumbent'; Probability = [decimal]0.40 }
    [pscustomobject]@{ ID = 'O3'; Name = 'Interface erosion'; Probability = [decimal]0.25 }
    [pscustomobject]@{ ID = 'O4'; Name = 'Acquisition drag'; Probability = [decimal]0.08 }
    [pscustomobject]@{ ID = 'O5'; Name = 'Severe impairment'; Probability = [decimal]0.02 }
)

[decimal]$total = [decimal]0
foreach ($outcome in $outcomes) {
    $total += [decimal]$outcome.Probability
    '{0} | {1,-22} | {2:P0}' -f $outcome.ID, $outcome.Name, $outcome.Probability
}

if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities sum to $total rather than 1.00."
}

"Probability total: {0:P0}" -f $total
