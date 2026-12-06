Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic control failed.' }

$totalRevenue2025 = [decimal]716924
$segments = @(
    [pscustomobject]@{ Name='North America'; Revenue2025=[decimal]426305; Revenue2024=[decimal]387497; OperatingIncome=[decimal]29619 },
    [pscustomobject]@{ Name='International'; Revenue2025=[decimal]161894; Revenue2024=[decimal]142906; OperatingIncome=[decimal]4750 },
    [pscustomobject]@{ Name='AWS'; Revenue2025=[decimal]128725; Revenue2024=[decimal]107556; OperatingIncome=[decimal]45606 }
)

foreach ($segment in $segments) {
    $share = $segment.Revenue2025 / $totalRevenue2025
    $growth = $segment.Revenue2025 / $segment.Revenue2024 - [decimal]1
    $margin = $segment.OperatingIncome / $segment.Revenue2025
    Write-Output ("SEGMENT|{0}|Share={1:P4}|Growth={2:P4}|Margin={3:P4}" -f $segment.Name,$share,$growth,$margin)
}

$outcomes = @(
    [pscustomobject]@{ Name='AI platform scale'; Probability=[decimal]0.30; Value=[decimal]348.26 },
    [pscustomobject]@{ Name='Capacity digestion'; Probability=[decimal]0.35; Value=[decimal]243.05 },
    [pscustomobject]@{ Name='Cloud commoditization'; Probability=[decimal]0.15; Value=[decimal]135.73 },
    [pscustomobject]@{ Name='Regulatory unbundling'; Probability=[decimal]0.12; Value=[decimal]124.57 },
    [pscustomobject]@{ Name='Counterparty rupture'; Probability=[decimal]0.08; Value=[decimal]96.14 }
)

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
Write-Output ("VALUATION|Probability={0}|WeightedFromDisplayed={1}|RoundedWhole={2}" -f $probabilityTotal,$weightedValue,[decimal]::Round($weightedValue,0,[MidpointRounding]::AwayFromZero))

