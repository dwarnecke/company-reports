$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Analyst consensus displayed by ChartMill and retrieved December 16, 2026.
$calendar = @{
    Q426 = @{ Revenue = 346.57d; NetIncome = -146.589d - (-122.9d); Days = 92d }
    FY27 = @{ Revenue = 1688d; NetIncome = -91.65d; Days = 365d }
    FY28 = @{ Revenue = 2194d; NetIncome = 34.035d; Days = 366d }
}
# Only the observable convention for excess liquidity is identifiable. No other analyst adjustments are imputed.
$openingExcess = 81.91956521739130434782608696d
$portfolioYield = .037d
$scenarios = @{}
foreach ($caseId in @('A','B','C','E')) { $scenarios[$caseId] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$caseId.csv")) }
$periods = @(@{Prior = 'Q426'; Current = 'FY27'}, @{Prior = 'FY27'; Current = 'FY28'})
$series = @(); $gaps = @()
for ($index=0; $index -lt $periods.Count; $index++) {
    $period = $periods[$index]
    $previous = $calendar[$period.Prior]
    $current = $calendar[$period.Current]
    $priorFraction = 15d / $previous.Days
    $currentFraction = ($current.Days - 15d) / $current.Days
    $consensusRev = $previous.Revenue * $priorFraction + $current.Revenue * $currentFraction
    $consensusNI = $previous.NetIncome * $priorFraction + $current.NetIncome * $currentFraction
    $weightedRev = 0d; $weightedNI = 0d
    foreach ($caseId in @('A','B','C','E')) {
        $path = $scenarios[$caseId][$index]
        $weightedRev += [decimal]$path.Revenue * $cases[$caseId].Prob
        $weightedNI += [decimal]$path.NetIncome * $cases[$caseId].Prob
    }
    $a = $scenarios.A[$index]
    $basis = $openingExcess * $portfolioYield
    if ($index -eq 0) { $basis *= $currentFraction + 15d / 365d }
    if ($index -eq 1) { $basis *= 366d / 365d }
    $scale = ($consensusRev - [decimal]$a.Revenue) * [decimal]$a.NetIncome / [decimal]$a.Revenue
    $gap = $consensusNI - [decimal]$a.NetIncome
    $margin = $gap - $basis - $scale
    foreach ($record in @(
        @{ Name = 'ChartMill rebased'; Revenue = $consensusRev; Net = $consensusNI },
        @{ Name = 'Probability-weighted contribution, 95% coverage'; Revenue = $weightedRev; Net = $weightedNI },
        @{ Name = 'A Broadline Challenger'; Revenue = [decimal]$a.Revenue; Net = [decimal]$a.NetIncome }
    )) {
        $series += [pscustomobject]@{ Period = $index + 1; Series = $record.Name; Revenue = $record.Revenue; NetIncome = $record.Net; EPS = $record.Net / $shares }
    }
    $gaps += [pscustomobject]@{ Period = $index + 1; Gap = $gap; IdentifiableBasis = $basis; Scale = $scale; MarginAndUnidentifiedBasis = $margin }
}
$series | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv')
$series | Format-Table -AutoSize
$gaps | Format-Table -AutoSize

# Different provider and contributor sets, used only as a revenue cross-check.
'Fintel diagnostic revenue P1 {0:F1}, P2 {1:F1}' -f (1700d + (353d - 448d) * 15d / 92d),(2199d + (448d - 621d) * 15d / 92d)
