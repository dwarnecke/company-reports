$ErrorActionPreference = 'Stop'

# Inputs: USD millions except per-share amounts.
[decimal]$totalRevenue = 303154
$segments = @(
    [pscustomobject]@{ Name = 'United States'; Revenue = [decimal]219823; PriorRevenue = [decimal]200046; OperatingIncome = [decimal]7647 },
    [pscustomobject]@{ Name = 'Canada'; Revenue = [decimal]40561; PriorRevenue = [decimal]36923; OperatingIncome = [decimal]2107 },
    [pscustomobject]@{ Name = 'Other International'; Revenue = [decimal]42770; PriorRevenue = [decimal]38266; OperatingIncome = [decimal]1931 }
)
$outcomes = @(
    [pscustomobject]@{ Name = 'Flywheel Extension'; Probability = [decimal]0.30; FairValue = [decimal]402.09 },
    [pscustomobject]@{ Name = 'Durable Maturity'; Probability = [decimal]0.50; FairValue = [decimal]319.48 },
    [pscustomobject]@{ Name = 'Moat Erosion'; Probability = [decimal]0.15; FairValue = [decimal]128.13 },
    [pscustomobject]@{ Name = 'Franchise Shock'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)
[decimal]$quote = 1086.81
[decimal]$discountRate = 0.092600

# Small known check and repeated-multiplication discount-factor check.
[decimal]$known = [decimal]1.10 * [decimal]1.10
[decimal]$discountFactor = 1 / (1 + $discountRate)
[decimal]$periodTwoDiscountFactor = $discountFactor * $discountFactor
Write-Output ('Known check 1.10 x 1.10 = {0:F2}' -f $known)
Write-Output ('Period-two discount factor by repeated multiplication = {0:F12}' -f $periodTwoDiscountFactor)

foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $totalRevenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - 1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    Write-Output ('{0}: revenue share {1:P4}; growth {2:P4}; operating margin {3:P4}' -f $segment.Name, $share, $growth, $margin)
}

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.FairValue
}
Write-Output ('Probability sum = {0:F12}' -f $probabilitySum)
Write-Output ('Weighted value from printed values = {0:F4}' -f $weightedValue)
Write-Output ('Rounded weighted value = ${0:F0}' -f $weightedValue)
Write-Output ('Quote minus weighted value = ${0:F2}' -f ($quote - $weightedValue))
Write-Output ('Quote / weighted value = {0:F2}x' -f ($quote / $weightedValue))
