$valuationDate = '2026-12-19'
$treasuryYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$draftKingsFiveYearBeta = [decimal]1.64
$marketRateStep = [decimal]0.005
# The beta is from the December 18 close snapshot of Stock Analysis, sourced to S&P Global Market Intelligence.
$refutePath = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

$report = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$outcomeSection = $report -split '(?m)^## Outcome table\s*$', 2
if ($outcomeSection.Count -ne 2) { throw 'The final outcome table is missing.' }
$outcomes = @([regex]::Matches($outcomeSection[1], '(?m)^\| (?<id>[A-Z]) \| (?<name>[^|]+?) \| (?<probability>\d+\.\d+) \| \$(?<value>[\d.]+) \|[\r ]*$') | ForEach-Object {
    [pscustomobject]@{
        Id = $_.Groups['id'].Value
        Name = $_.Groups['name'].Value
        Probability = [decimal]::Parse($_.Groups['probability'].Value, $culture)
        Value = [decimal]::Parse($_.Groups['value'].Value, $culture)
    }
})
$jsonSection = [regex]::Match($outcomeSection[1], '(?s)```json\s*(?<outcomes>\[.*?\])\s*```')
if (-not $jsonSection.Success) { throw 'The final JSON is missing.' }
$jsonOutcomes = ConvertFrom-Json -InputObject $jsonSection.Groups['outcomes'].Value
if ($outcomes.Count -ne $jsonOutcomes.Count -or $outcomes.Count -eq 0) {
    throw "Final outcome counts disagree: table $($outcomes.Count), JSON $($jsonOutcomes.Count)."
}

$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $outcome = $outcomes[$i]
    $jsonOutcome = $jsonOutcomes[$i]
    if ($outcome.Name -cne $jsonOutcome.name -or
        $outcome.Probability -ne [decimal]$jsonOutcome.probability -or
        $outcome.Value -ne [decimal]$jsonOutcome.fair_value) {
        throw "The table and JSON disagree for $($outcome.Name)."
    }
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.Value
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities do not sum to one.' }

$marketRate = $treasuryYield + $draftKingsFiveYearBeta * $equityRiskPremium
$roundedMarketRate = [decimal]::Round($marketRate / $marketRateStep, 0, [MidpointRounding]::AwayFromZero) * $marketRateStep

"Valuation date: $valuationDate"
"Unrounded market rate: $($marketRate.ToString('P4', $culture))"
"Report market rate: $($roundedMarketRate.ToString('P1', $culture))"
"Weighted fair value from final outcomes: $($weightedFairValue.ToString('F4', $culture))"
"Report weighted fair value: $([decimal]::Round($weightedFairValue, 0, [MidpointRounding]::AwayFromZero))"
"Outcome table and JSON agree for all $($outcomes.Count) outcomes."
foreach ($outcome in $outcomes) {
    $digits = if ($outcome.Value -lt 5) { 2 } else { 0 }
    $roundedValue = [decimal]::Round($outcome.Value, $digits, [MidpointRounding]::AwayFromZero)
    '{0} | {1} | \${2}' -f $outcome.Name, $outcome.Probability.ToString('0.##%', $culture), $roundedValue.ToString("F$digits", $culture)
}
