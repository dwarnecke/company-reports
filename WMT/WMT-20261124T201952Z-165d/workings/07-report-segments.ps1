$ErrorActionPreference = 'Stop'

# Inputs: USD millions except prices, shares, rates, and probabilities.
[decimal]$fy2026Revenue = 713163
$segments = @(
    [pscustomobject]@{ Name = 'Walmart U.S.'; Revenue = [decimal]485599; PriorRevenue = [decimal]465009; OperatingIncome = [decimal]25158 },
    [pscustomobject]@{ Name = 'Walmart International'; Revenue = [decimal]131988; PriorRevenue = [decimal]123363; OperatingIncome = [decimal]5103 },
    [pscustomobject]@{ Name = "Sam's Club U.S."; Revenue = [decimal]95540; PriorRevenue = [decimal]92561; OperatingIncome = [decimal]2442 }
)

$outcomes = @(
    [pscustomobject]@{ Name = 'Integrated Flywheel'; Probability = [decimal]0.50; FairValue = [decimal]47.89 },
    [pscustomobject]@{ Name = 'Scale Retailer'; Probability = [decimal]0.30; FairValue = [decimal]36.35 },
    [pscustomobject]@{ Name = 'Channel Erosion'; Probability = [decimal]0.15; FairValue = [decimal]17.81 },
    [pscustomobject]@{ Name = 'Forced Reset'; Probability = [decimal]0.05; FairValue = [decimal]26.41 }
)

[decimal]$regularClose = 132.32
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Known decimal-arithmetic check failed.' }

Write-Output "Known check: 2 + 3 = $known"
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $fy2026Revenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - [decimal]1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    Write-Output ("{0}: share={1:P6}; growth={2:P6}; margin={3:P6}" -f $segment.Name, $share, $growth, $margin)
}

[decimal]$probabilitySum = 0
[decimal]$printedWeightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $printedWeightedValue += $outcome.Probability * $outcome.FairValue
}

[decimal]$quoteToWeighted = $regularClose / $printedWeightedValue
[decimal]$quoteAboveTop = $regularClose - [decimal]47.89
Write-Output "Probability sum: $probabilitySum"
Write-Output "Weighted value from printed outcomes: $printedWeightedValue"
Write-Output "Regular close / printed weighted value: $quoteToWeighted"
Write-Output "Regular close above top outcome: $quoteAboveTop"
