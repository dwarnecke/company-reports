param([string]$Directory = $PSScriptRoot)

$ErrorActionPreference = 'Stop'
$shareCount = [decimal]516.470244
$decemberRemaining = [decimal]27
$q4Days = [decimal]92
$fy2027Days = [decimal]365
$fy2028Days = [decimal]366
$annualRevenue = @([decimal]13471, [decimal]13528, [decimal]13905)
$annualIncome = @([decimal]3007, [decimal]1384, [decimal]1802)
$actualNineMonthRevenue = [decimal]10126
$actualNineMonthIncome = [decimal]2954
# MarketScreener projected quarterly income statement in order, 2026 Q4 through 2028 Q3.
$quarterRevenue = @([decimal]3344, [decimal]3290, [decimal]3375, [decimal]3484, [decimal]3417, [decimal]3363, [decimal]3458, [decimal]3574)
$quarterNet = @([decimal]317, [decimal]249.2, [decimal]307.3, [decimal]386, [decimal]388.4, [decimal]316.6, [decimal]366.8, [decimal]436.5)
$endingRevenue = Import-Csv (Join-Path $Directory '03-refute-diagnostics.csv')
$probabilities = Import-Csv (Join-Path $Directory '03-refute-F3-values.csv')

function Format-Number([decimal]$Number, [int]$Decimals = 2) {
    $Number.ToString("F$Decimals", [Globalization.CultureInfo]::InvariantCulture)
}

$startQuarterFraction = $decemberRemaining / $q4Days
$endQuarterFraction = 1 - $startQuarterFraction
if ([decimal]::Round($startQuarterFraction * $q4Days, 12) -ne 27 -or
    [decimal]::Round($endQuarterFraction * $q4Days, 12) -ne 65) {
    throw 'Quarter timing check failed.'
}

function Rebase-QuarterPath([decimal[]]$Quarter, [decimal]$FinalAnnual) {
    $firstThree2027 = $Quarter[1] + $Quarter[2] + $Quarter[3]
    $firstThree2028 = $Quarter[5] + $Quarter[6] + $Quarter[7]
    $lastQuarter2028 = $FinalAnnual - $firstThree2028
    @(
        ($Quarter[0] * $startQuarterFraction + $firstThree2027 + $Quarter[4] * $endQuarterFraction)
        ($Quarter[4] * $startQuarterFraction + $firstThree2028 + $lastQuarter2028 * $endQuarterFraction)
    )
}

function Rebase-AnnualPath([decimal[]]$Annual, [decimal]$ActualNineMonths) {
    @(
        (($Annual[0] - $ActualNineMonths) * $startQuarterFraction + $Annual[1] * (1 - $decemberRemaining / $fy2027Days))
        ($Annual[1] * $decemberRemaining / $fy2027Days + $Annual[2] * (1 - $decemberRemaining / $fy2028Days))
    )
}

$consensusRevenue = Rebase-QuarterPath $quarterRevenue $annualRevenue[2]
$consensusIncome = Rebase-QuarterPath $quarterNet $annualIncome[2]
$annualPathRevenue = Rebase-AnnualPath $annualRevenue $actualNineMonthRevenue
$annualPathIncome = Rebase-AnnualPath $annualIncome $actualNineMonthIncome

$comparison = foreach ($period in 1..2) {
    $index = $period - 1
    $parent = $endingRevenue | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $period }
    $parentRevenue = [decimal]$parent.Revenue
    $parentIncome = [decimal]$parent.Net
    $mass = [decimal]0
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($outcome in $endingRevenue | Where-Object { [int]$_.Period -eq $period }) {
        $probability = [decimal]($probabilities | Where-Object ID -eq $outcome.ID).Probability
        $mass += $probability
        $weightedRevenue += $probability * [decimal]$outcome.Revenue
        $weightedIncome += $probability * [decimal]$outcome.Net
    }
    if ($mass -ne [decimal]0.98) { throw "Going-concern probability sums to $mass in period $period." }
    $incomeGap = $consensusIncome[$index] - $parentIncome
    $scale = ($consensusRevenue[$index] - $parentRevenue) * ($parentIncome / $parentRevenue)
    [pscustomobject]@{
        Period = $period
        ConsensusRevenue = $consensusRevenue[$index]
        ConsensusNI = $consensusIncome[$index]
        ConsensusEPS = $consensusIncome[$index] / $shareCount
        AnnualOnlyRevenue = $annualPathRevenue[$index]
        AnnualOnlyNI = $annualPathIncome[$index]
        WeightedRevenue = $weightedRevenue / $mass
        WeightedNI = $weightedIncome / $mass
        WeightedEPS = $weightedIncome / $mass / $shareCount
        IncumbentRevenue = $parentRevenue
        IncumbentNI = $parentIncome
        IncumbentEPS = $parentIncome / $shareCount
        NIGap = $incomeGap
        Scale = $scale
        UnallocatedBasisAndMargin = $incomeGap - $scale
    }
}
$comparison | Export-Csv (Join-Path $Directory '03-refute-consensus.csv') -NoTypeInformation
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
foreach ($row in $comparison) {
    "| P$($row.Period) | Consensus | $(Format-Number $row.ConsensusRevenue) | $(Format-Number $row.ConsensusNI) | $(Format-Number $row.ConsensusEPS) |"
    "| P$($row.Period) | Conditional probability-weighted model | $(Format-Number $row.WeightedRevenue) | $(Format-Number $row.WeightedNI) | $(Format-Number $row.WeightedEPS) |"
    "| P$($row.Period) | A | $(Format-Number $row.IncumbentRevenue) | $(Format-Number $row.IncumbentNI) | $(Format-Number $row.IncumbentEPS) |"
}
foreach ($row in $comparison) {
    "P$($row.Period) annual only revenue/NI = $(Format-Number $row.AnnualOnlyRevenue)/$(Format-Number $row.AnnualOnlyNI)"
    "P$($row.Period) gap / scale / residual = $(Format-Number $row.NIGap) / $(Format-Number $row.Scale) / $(Format-Number $row.UnallocatedBasisAndMargin)"
}
