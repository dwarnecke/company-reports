$ErrorActionPreference = 'Stop'

# Inputs copied from the reviewed analysis. Monetary inputs are USD millions.
[decimal]$managedRevenue2025 = 185581
$segments = @(
    [pscustomobject]@{ Name = 'Consumer & Community Banking'; Revenue2025 = [decimal]76029; Revenue2024 = [decimal]71507; NetIncome2025 = [decimal]18245 },
    [pscustomobject]@{ Name = 'Commercial & Investment Bank'; Revenue2025 = [decimal]78454; Revenue2024 = [decimal]70114; NetIncome2025 = [decimal]27761 },
    [pscustomobject]@{ Name = 'Asset & Wealth Management'; Revenue2025 = [decimal]24073; Revenue2024 = [decimal]21578; NetIncome2025 = [decimal]6522 }
)

[decimal]$weightedFairValueExact = 291.038316
[decimal]$quote = 346.19

# Small known calculation test required before the report calculations.
[decimal]$known = ([decimal]2 + [decimal]3) / [decimal]5
if ($known -ne [decimal]1) { throw 'Decimal arithmetic test failed.' }

'SEGMENT PRESENTATION CALCULATIONS'
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue2025 / $managedRevenue2025
    [decimal]$growth = ($segment.Revenue2025 / $segment.Revenue2024) - [decimal]1
    [decimal]$margin = $segment.NetIncome2025 / $segment.Revenue2025
    '{0}: revenue share={1:P4}; revenue growth={2:P4}; net-income margin={3:P4}' -f $segment.Name, $share, $growth, $margin
}

''
'QUOTE COMPARISON'
[decimal]$quotePremium = ($quote / $weightedFairValueExact) - [decimal]1
'Quote={0:C2}; weighted fair value={1:C6}; quote premium={2:P4}' -f $quote, $weightedFairValueExact, $quotePremium

''
'DISPLAYED OUTCOME WEIGHTING CHECK'
$outcomes = @(
    [pscustomobject]@{ Probability = [decimal]0.23; Value = [decimal]362.31 },
    [pscustomobject]@{ Probability = [decimal]0.50; Value = [decimal]302.60 },
    [pscustomobject]@{ Probability = [decimal]0.10; Value = [decimal]228.23 },
    [pscustomobject]@{ Probability = [decimal]0.075; Value = [decimal]200.91 },
    [pscustomobject]@{ Probability = [decimal]0.02; Value = [decimal]187.26 },
    [pscustomobject]@{ Probability = [decimal]0.07; Value = [decimal]210.99 },
    [pscustomobject]@{ Probability = [decimal]0.005; Value = [decimal]0 }
)
[decimal]$probabilityTotal = 0
[decimal]$displayedWeighted = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $displayedWeighted += $outcome.Probability * $outcome.Value
}
'Probability total={0}; displayed-cent weighted value={1:C6}; rounded={2:C2}' -f $probabilityTotal, $displayedWeighted, $displayedWeighted
