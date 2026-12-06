$ErrorActionPreference = 'Stop'

# Inputs copied from the final review and the research segment table.
$outcomes = @(
    [pscustomobject]@{ Name = 'Core delivery'; Probability = [decimal]0.44; Value = [decimal]'146.170422740311' }
    [pscustomobject]@{ Name = 'Technology breakout'; Probability = [decimal]0.12; Value = [decimal]'238.755818150718' }
    [pscustomobject]@{ Name = 'Mature harvest'; Probability = [decimal]0.27; Value = [decimal]'98.567076107187' }
    [pscustomobject]@{ Name = 'Execution drag'; Probability = [decimal]0.13; Value = [decimal]'57.161488936841' }
    [pscustomobject]@{ Name = 'Demand reset'; Probability = [decimal]0.04; Value = [decimal]'30.838206566607' }
)

$segments = @(
    [pscustomobject]@{ Name = 'Upstream'; Revenue2025 = [decimal]107151; Revenue2024 = [decimal]110746; Income2025 = [decimal]21354 }
    [pscustomobject]@{ Name = 'Energy Products'; Revenue2025 = [decimal]291616; Revenue2024 = [decimal]311034; Income2025 = [decimal]7423 }
    [pscustomobject]@{ Name = 'Chemical Products'; Revenue2025 = [decimal]32982; Revenue2024 = [decimal]34911; Income2025 = [decimal]800 }
    [pscustomobject]@{ Name = 'Specialty Products'; Revenue2025 = [decimal]20460; Revenue2024 = [decimal]21400; Income2025 = [decimal]2857 }
)

$quote = [decimal]'170.59'
$weighted = [decimal]0
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probabilityTotal += $outcome.Probability
}

$segmentRevenueTotal = [decimal]0
foreach ($segment in $segments) { $segmentRevenueTotal += $segment.Revenue2025 }

Write-Output 'VALUATION PRESENTATION'
Write-Output ("Probability total={0:N12}" -f $probabilityTotal)
Write-Output ("Weighted value exact={0:N12}; report rounded={1:N0}" -f $weighted, $weighted)
Write-Output ("Modeled range={0:N2} to {1:N2}; report rounded={2:N0} to {3:N0}" -f (($outcomes.Value | Measure-Object -Minimum).Minimum), (($outcomes.Value | Measure-Object -Maximum).Maximum), (($outcomes.Value | Measure-Object -Minimum).Minimum), (($outcomes.Value | Measure-Object -Maximum).Maximum))
Write-Output ("Quote={0:N2}; premium to weighted={1:N2}; premium percent={2:N2}%" -f $quote, ($quote - $weighted), ((($quote / $weighted) - 1) * 100))

Write-Output 'SEGMENT PRESENTATION'
foreach ($segment in $segments) {
    $share = $segment.Revenue2025 / $segmentRevenueTotal
    $growth = ($segment.Revenue2025 / $segment.Revenue2024) - 1
    $margin = $segment.Income2025 / $segment.Revenue2025
    Write-Output ("{0}: revenue share={1:P2}; growth={2:P2}; operating margin={3:P2}" -f $segment.Name, $share, $growth, $margin)
}

Write-Output 'ROUNDED OUTCOMES'
foreach ($outcome in $outcomes) {
    Write-Output ("{0}: probability={1:P0}; exact={2:N6}; report={3:N0}" -f $outcome.Name, $outcome.Probability, $outcome.Value, $outcome.Value)
}
