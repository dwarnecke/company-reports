$ErrorActionPreference = 'Stop'

[decimal]$consolidatedRevenue = 89463
$segments = @(
    [pscustomobject]@{ Name = 'BCA'; Revenue = [decimal]39545; PriorRevenue = [decimal]22861; OperatingIncome = [decimal]-6753 },
    [pscustomobject]@{ Name = 'BDS'; Revenue = [decimal]29454; PriorRevenue = [decimal]23933; OperatingIncome = [decimal]-149 },
    [pscustomobject]@{ Name = 'BGS'; Revenue = [decimal]20538; PriorRevenue = [decimal]19850; OperatingIncome = [decimal]13229 }
)

$segments | ForEach-Object {
    [pscustomobject]@{
        Segment = $_.Name
        RevenueSharePct = $_.Revenue / $consolidatedRevenue * 100
        RevenueGrowthPct = ($_.Revenue / $_.PriorRevenue - 1) * 100
        OperatingMarginPct = $_.OperatingIncome / $_.Revenue * 100
    }
} | Format-Table -AutoSize

$outcomes = @(
    [pscustomobject]@{ Probability = [decimal]0.33; Value = [decimal]125.80 },
    [pscustomobject]@{ Probability = [decimal]0.22; Value = [decimal]91.05 },
    [pscustomobject]@{ Probability = [decimal]0.30; Value = [decimal]38.74 },
    [pscustomobject]@{ Probability = [decimal]0.11; Value = [decimal]13.51 },
    [pscustomobject]@{ Probability = [decimal]0.04; Value = [decimal]0.00 }
)
$weighted = ($outcomes | ForEach-Object { $_.Probability * $_.Value } | Measure-Object -Sum).Sum
[decimal]$quote = 171.50
[decimal]$top = 125.80
Write-Output ('Probability sum: {0}' -f (($outcomes.Probability | Measure-Object -Sum).Sum))
Write-Output ('Weighted value from displayed outcomes: {0}' -f $weighted)
Write-Output ('Quote minus weighted value: {0}' -f ($quote - $weighted))
Write-Output ('Quote minus top outcome: {0}' -f ($quote - $top))
