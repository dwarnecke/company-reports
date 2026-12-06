# Stage 06 review: independently recompute the only changed outcome (O4),
# reconcile the final table and weighted value, and validate the final JSON.

# Inputs recorded by the Refute and Compare stages.
[decimal]$r = 0.0939
[decimal]$declaredDividendPerBasicShare = 0.40
[decimal]$estimatedDividendEligibleBasicSharesMm = 317.0
[decimal]$dilutedSharesMm = 317.7
[decimal]$daysToReceipt = 24
[decimal]$commonRecoveryMm = 0

[decimal]$o1Exact = 210.525566
[decimal]$o2Exact = 143.146512
[decimal]$o3Exact = 42.784644
[decimal]$o4PriorExact = 0.396770
[decimal]$weightedPriorExact = 145.450953

[decimal]$p1 = 0.30
[decimal]$p2 = 0.53
[decimal]$p3 = 0.15
[decimal]$p4 = 0.02

# Required known-answer test using repeated decimal multiplication.
[decimal]$knownFactor = 1
1..2 | ForEach-Object { $knownFactor = $knownFactor * 1.10 }
if ($knownFactor -ne 1.21) { throw "Decimal arithmetic known-answer test failed." }

# O4: one declared pre-event dividend plus a zero common recovery.
[decimal]$dividendTotalMm = $declaredDividendPerBasicShare * $estimatedDividendEligibleBasicSharesMm
[decimal]$grossDividendPerDilutedShare = $dividendTotalMm / $dilutedSharesMm
[decimal]$fractionalYear = $daysToReceipt / 365
[decimal]$discountFactor = [decimal][math]::Pow([double](1 + $r), [double]$fractionalYear)
[decimal]$o4Recomputed = ($grossDividendPerDilutedShare / $discountFactor) + ($commonRecoveryMm / $dilutedSharesMm)

[decimal]$probabilityTotal = $p1 + $p2 + $p3 + $p4
[decimal]$weightedRecomputed = ($p1 * $o1Exact) + ($p2 * $o2Exact) + ($p3 * $o3Exact) + ($p4 * $o4Recomputed)
[decimal]$r1O4Effect = $o4Recomputed
[decimal]$r1WeightedEffect = $p4 * $r1O4Effect

[decimal]$tolerance = 0.000001
if ([math]::Abs([double]($o4Recomputed - $o4PriorExact)) -gt [double]$tolerance) {
    throw "O4 differs from Refute-stage value by more than tolerance."
}
if ([math]::Abs([double]($weightedRecomputed - $weightedPriorExact)) -gt [double]$tolerance) {
    throw "Weighted value differs from Compare-stage value by more than tolerance."
}
if ([math]::Abs([double]($probabilityTotal - 1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one."
}

# The final JSON intentionally carries the displayed two-decimal per-share values.
$outcomes = @(
    [pscustomobject]@{
        id = "O1"
        name = "Installed-base unlock"
        description = "Specific supplier remedies become productive in P2-P3, output recouples to orders, aftermarket and defense demand convert, and the 2030 target architecture is achieved."
        probability = [decimal]0.30
        fair_value = [decimal]210.53
    },
    [pscustomobject]@{
        id = "O2"
        name = "Costly capacity"
        description = "Supply improves, but allocation constraints, redundancy, vertical integration, stand-alone costs, working capital and capex prevent full target conversion."
        probability = [decimal]0.53
        fair_value = [decimal]143.15
    },
    [pscustomobject]@{
        id = "O3"
        name = "Franchise erosion"
        description = "Repeated delivery or quality failure causes penalties, dual-sourcing, design-outs or customer termination across material programs, while installed-base cash delays but does not prevent impairment."
        probability = [decimal]0.15
        fair_value = [decimal]42.78
    },
    [pscustomobject]@{
        id = "O4"
        name = "Restructuring"
        description = "Operating or contingent-liability stress combines with leverage and refinancing needs to cause default, coercive exchange, rescue recapitalization, bankruptcy or insolvency-driven liquidation."
        probability = [decimal]0.02
        fair_value = [decimal]0.40
    }
)

$json = $outcomes | ConvertTo-Json -Depth 4 -Compress
$parsed = $json | ConvertFrom-Json

if ($parsed.Count -ne 4) { throw "JSON outcome count is wrong." }
if ((@($parsed.id | Select-Object -Unique)).Count -ne $parsed.Count) { throw "JSON IDs are not unique." }
foreach ($row in $parsed) {
    if ($row.probability -is [string] -or $row.fair_value -is [string]) {
        throw "JSON probability or fair_value is not numeric."
    }
}
[decimal]$jsonProbabilityTotal = ($parsed | Measure-Object -Property probability -Sum).Sum
if ([math]::Abs([double]($jsonProbabilityTotal - 1)) -gt 0.000000001) {
    throw "JSON probabilities do not sum to one."
}

[decimal]$roundedTableWeighted = 0
foreach ($row in $parsed) {
    $roundedTableWeighted += [decimal]$row.probability * [decimal]$row.fair_value
}
[decimal]$displayWeighted = [math]::Round($weightedRecomputed, 2, [MidpointRounding]::AwayFromZero)
if ([math]::Round($roundedTableWeighted, 2, [MidpointRounding]::AwayFromZero) -ne $displayWeighted) {
    throw "Rounded JSON table does not reproduce the displayed weighted value."
}

Write-Output ("Known-answer test: 100 compounded at 10% for two periods = {0:N2}" -f (100 * $knownFactor))
Write-Output ("O4 dividend total (USD mm): {0:N6}" -f $dividendTotalMm)
Write-Output ("O4 gross dividend per diluted share: {0:N12}" -f $grossDividendPerDilutedShare)
Write-Output ("O4 fraction of year: {0:N12}" -f $fractionalYear)
Write-Output ("O4 discount factor: {0:N12}" -f $discountFactor)
Write-Output ("O4 recomputed value: {0:N12}" -f $o4Recomputed)
Write-Output ("O4 prior exact value: {0:N12}" -f $o4PriorExact)
Write-Output ("R1 O4 effect: {0:N12}" -f $r1O4Effect)
Write-Output ("R1 weighted effect: {0:N12}" -f $r1WeightedEffect)
Write-Output ("Probability total: {0:N12}" -f $probabilityTotal)
Write-Output ("Weighted recomputed exact value: {0:N12}" -f $weightedRecomputed)
Write-Output ("Weighted prior exact value: {0:N12}" -f $weightedPriorExact)
Write-Output ("Weighted from rounded table: {0:N12}" -f $roundedTableWeighted)
Write-Output ("Displayed weighted value: {0:N2}" -f $displayWeighted)
Write-Output ("JSON parsed rows: {0}; unique IDs: {1}; probability total: {2:N12}" -f $parsed.Count, (@($parsed.id | Select-Object -Unique)).Count, $jsonProbabilityTotal)
Write-Output "JSON:"
Write-Output $json
