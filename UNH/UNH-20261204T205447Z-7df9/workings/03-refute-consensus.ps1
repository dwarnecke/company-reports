param([switch]$Export)

$ErrorActionPreference = 'Stop'
$shares = [decimal]0.901022611
$daysRemaining2026 = [decimal]27
$daysInQ4 = [decimal]92
$q4Weight2027 = [decimal]0.255
$actual9MRevenue = [decimal]336.447
$actual9MIncome = [decimal]15.874
# Simply Wall St / S&P Global Market Intelligence, forecast table as of 2026-12-03.
$revenue = @{ 2026 = [decimal]449.0; 2027 = [decimal]463.2; 2028 = [decimal]489.0 }
$income = @{ 2026 = [decimal]17.5; 2027 = [decimal]20.1; 2028 = [decimal]22.7 }

$q4ThroughDecember31 = $daysRemaining2026 / $daysInQ4
$fyStub = $q4ThroughDecember31 * $q4Weight2027
if (([decimal]27 / [decimal]90) * [decimal]0.30 -ne [decimal]0.09) {
    throw 'Calendar stub arithmetic check failed.'
}

$operating = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-operating-checks.csv')
$outcomes = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$mostLikely = $outcomes | Sort-Object {[decimal]$_.Probability} -Descending | Select-Object -First 1
$goingConcernProbability = [decimal]0
foreach ($item in $operating) {
    $goingConcernProbability += [decimal]($outcomes | Where-Object ID -eq $item.ID).Probability
}
$consensusRevenue = @(
    ($revenue[2026] - $actual9MRevenue) * $q4ThroughDecember31 + $revenue[2027] * (1 - $fyStub)
    $revenue[2027] * $fyStub + $revenue[2028] * (1 - $fyStub)
)
$consensusIncome = @(
    ($income[2026] - $actual9MIncome) * $q4ThroughDecember31 + $income[2027] * (1 - $fyStub)
    $income[2027] * $fyStub + $income[2028] * (1 - $fyStub)
)

$comparison = @()
$gaps = for ($period = 1; $period -le 2; $period++) {
    $revColumn = "P${period}Sales"
    $incColumn = "P${period}Income"
    $revWeighted = [decimal]0
    $incWeighted = [decimal]0
    foreach ($item in $operating) {
        $probability = [decimal]($outcomes | Where-Object ID -eq $item.ID).Probability
        $revWeighted += $probability * [decimal]$item.$revColumn
        $incWeighted += $probability * [decimal]$item.$incColumn
    }
    $case = $operating | Where-Object ID -eq $mostLikely.ID
    $revCase = [decimal]$case.$revColumn
    $incCase = [decimal]$case.$incColumn
    $revConsensus = $consensusRevenue[$period - 1]
    $incConsensus = $consensusIncome[$period - 1]
    $comparison += [pscustomobject]@{Period=$period; Series='Rebased consensus'; Revenue=$revConsensus; NetIncome=$incConsensus; EPS=$incConsensus/$shares}
    $comparison += [pscustomobject]@{Period=$period; Series='Probability-weighted modeled subtotal'; Revenue=$revWeighted; NetIncome=$incWeighted; EPS=$incWeighted/$shares}
    $comparison += [pscustomobject]@{Period=$period; Series='Conditional on going concern'; Revenue=$revWeighted/$goingConcernProbability; NetIncome=$incWeighted/$goingConcernProbability; EPS=$incWeighted/($shares*$goingConcernProbability)}
    $comparison += [pscustomobject]@{Period=$period; Series=$mostLikely.Name; Revenue=$revCase; NetIncome=$incCase; EPS=$incCase/$shares}
    $netGap = $incConsensus - $incCase
    $scale = ($revConsensus - $revCase) * $incCase / $revCase
    $marginAndBasis = $netGap - $scale
    if ($scale + $marginAndBasis -ne $netGap) { throw 'Gap bridge does not balance.' }
    [pscustomobject]@{Period=$period; NetIncomeGap=$netGap; Basis='Not computable'; Scale=$scale; Margin='Not computable'; MarginAndUnresolvedBasis=$marginAndBasis}
}

"Remaining calendar stub weight of the following full fiscal year $($fyStub.ToString('P5'))"
$comparison | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
if ($Export) {
    $comparison | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv')
}
