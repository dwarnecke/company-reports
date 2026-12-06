$ErrorActionPreference = 'Stop'

# Report-only presentation calculations from the recorded analysis.
# USD millions except per-share values and ratios.

Write-Output "Arithmetic control: $([decimal]2 + [decimal]3)"

[decimal]$totalRevenue = 11102.600
$segments = @(
    [pscustomobject]@{ Name='Americas'; Revenue=[decimal]7847.044; PriorRevenue=[decimal]7928.156; OperatingIncome=[decimal]2560.658 }
    [pscustomobject]@{ Name='China Mainland'; Revenue=[decimal]1754.799; PriorRevenue=[decimal]1361.337; OperatingIncome=[decimal]701.123 }
    [pscustomobject]@{ Name='Rest of World'; Revenue=[decimal]1500.757; PriorRevenue=[decimal]1298.633; OperatingIncome=[decimal]345.901 }
)

Write-Output 'Segment presentation ratios'
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment=$segment.Name
        RevenueShare=$segment.Revenue/$totalRevenue
        RevenueGrowth=$segment.Revenue/$segment.PriorRevenue-1
        OperatingMargin=$segment.OperatingIncome/$segment.Revenue
    } | Format-List
}

$outcomes = @(
    [pscustomobject]@{ Name='Product Renewal'; Probability=[decimal]0.24; Value=[decimal]196.92968525838872930877988337 }
    [pscustomobject]@{ Name='Global Rebalance'; Probability=[decimal]0.36; Value=[decimal]130.12355423693027642244924678 }
    [pscustomobject]@{ Name='Managed Contraction'; Probability=[decimal]0.28; Value=[decimal]79.55051302894502019971059466 }
    [pscustomobject]@{ Name='Brand Unwind'; Probability=[decimal]0.12; Value=[decimal]22.227123382865309156129953906 }
)
[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Value
}
if ($probabilitySum -ne [decimal]1) { throw "Probability sum failed: $probabilitySum" }

[decimal]$regularClose = 104.46
Write-Output 'Valuation controls'
[pscustomobject]@{
    ProbabilitySum=$probabilitySum
    WeightedValue=$weightedValue
    RoundedWeightedValue=[math]::Round($weightedValue,0,[MidpointRounding]::AwayFromZero)
    OutcomeLow=($outcomes | Measure-Object Value -Minimum).Minimum
    OutcomeHigh=($outcomes | Measure-Object Value -Maximum).Maximum
    RegularSessionClose=$regularClose
    CloseLessWeighted=$regularClose-$weightedValue
} | Format-List
