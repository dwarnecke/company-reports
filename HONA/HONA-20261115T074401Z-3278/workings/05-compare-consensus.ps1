# HONA Stage 05 comparison calculations. USD millions except EPS and per-share values.
# Valuation date: 2026-11-15. Period 1 ends 2027-11-15; period 2 ends 2028-11-15.
# Outside consensus inputs are the S&P Global Market Intelligence series exposed by
# Simply Wall St on 2026-11-13. The model inputs are the independently rebuilt Stage 04 set.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$selfTest = [decimal]7 / [decimal]4
if ($selfTest -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

# Suppress Stage 04's report output while retaining its functions, scenario definitions,
# corrected schedules, and constants for reproducible cross-stage comparison.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

# Calendar-year outside consensus and actual YTD inputs.
[decimal]$consRevenue2026 = 18451
[decimal]$consRevenue2027 = 19768
[decimal]$consRevenue2028 = 21289
[decimal]$consNetIncome2026 = 2372
[decimal]$consNetIncome2027 = 2727
[decimal]$consNetIncome2028 = 3125
[decimal]$actualYtdRevenue2026 = 13518
[decimal]$actualYtdNetIncome2026 = 1606
[decimal]$remainingQ4Fraction = [decimal]46 / [decimal]92
[decimal]$followingYearFraction = [decimal]319 / [decimal]365
[decimal]$stubFraction = [decimal]46 / [decimal]365

function Weighted-Row([int]$index, [string]$field) {
    [decimal]$answer = 0
    foreach ($scenario in $scenarios) {
        $answer += $scenario.Probability * [decimal]$corrected[$scenario.Id].Rows[$index].$field
    }
    # Stage 03 gives O5 only a two-period restructuring schedule. Its revenue and normalized
    # net-income proxy are included here at 1%; it has no periods after P2.
    if ($field -eq 'Revenue') {
        [decimal[]]$o5Revenue = @([decimal]17500,[decimal]15000)
        $answer += [decimal]0.01 * $o5Revenue[$index]
    }
    elseif ($field -eq 'NetIncomeCommon') {
        [decimal[]]$o5NetIncome = @([decimal]-1400,[decimal]-1200)
        $answer += [decimal]0.01 * $o5NetIncome[$index]
    }
    return $answer
}

[decimal]$consP1Revenue = $remainingQ4Fraction * ($consRevenue2026 - $actualYtdRevenue2026) + $followingYearFraction * $consRevenue2027
[decimal]$consP1NetIncome = $remainingQ4Fraction * ($consNetIncome2026 - $actualYtdNetIncome2026) + $followingYearFraction * $consNetIncome2027
[decimal]$consP2Revenue = $stubFraction * $consRevenue2027 + $followingYearFraction * $consRevenue2028
[decimal]$consP2NetIncome = $stubFraction * $consNetIncome2027 + $followingYearFraction * $consNetIncome2028

$comparisonRows = @()
foreach ($p in 1..2) {
    [int]$i = $p - 1
    [decimal]$consRevenue = if ($p -eq 1) { $consP1Revenue } else { $consP2Revenue }
    [decimal]$consNI = if ($p -eq 1) { $consP1NetIncome } else { $consP2NetIncome }
    [decimal]$weightedRevenue = Weighted-Row $i 'Revenue'
    [decimal]$weightedNI = Weighted-Row $i 'NetIncomeCommon'
    [decimal]$o2Revenue = [decimal]$corrected['O2'].Rows[$i].Revenue
    [decimal]$o2NI = [decimal]$corrected['O2'].Rows[$i].NetIncomeCommon
    $comparisonRows += [pscustomobject]@{Period="P$p"; Series='Consensus'; Revenue=$consRevenue; NetIncome=$consNI; EPS=$consNI/$sharesDiluted}
    $comparisonRows += [pscustomobject]@{Period="P$p"; Series='Probability-weighted model'; Revenue=$weightedRevenue; NetIncome=$weightedNI; EPS=$weightedNI/$sharesDiluted}
    $comparisonRows += [pscustomobject]@{Period="P$p"; Series='O2 highest-probability'; Revenue=$o2Revenue; NetIncome=$o2NI; EPS=$o2NI/$sharesDiluted}
}

# Gap decomposition. Both sides use net income attributable to common and the same share count.
# The consensus series is GAAP earnings (its historical amounts reproduce filed GAAP net income),
# while the model deliberately removes pension-asset income. The only quantifiable basis item is
# the latest post-spin quarterly pension income annualized and taxed at the modeled period rate.
# This is an estimate because the provider does not publish its line-item forecast. Scale is the
# revenue difference at O2's modeled net margin; margin is the arithmetic remainder.
$gapRows = @()
foreach ($p in 1..2) {
    [int]$i = $p - 1
    $cons = $comparisonRows | Where-Object { $_.Period -eq "P$p" -and $_.Series -eq 'Consensus' }
    [decimal]$o2Revenue = [decimal]$corrected['O2'].Rows[$i].Revenue
    [decimal]$o2NI = [decimal]$corrected['O2'].Rows[$i].NetIncomeCommon
    [decimal]$o2Margin = $o2NI / $o2Revenue
    [decimal]$gap = [decimal]$cons.NetIncome - $o2NI
    [decimal]$taxRate = if ($p -eq 1) { [decimal]0.19 } else { [decimal]0.195 }
    [decimal]$basis = [decimal]77 * [decimal]4 * (1 - $taxRate)
    [decimal]$scale = ([decimal]$cons.Revenue - $o2Revenue) * $o2Margin
    [decimal]$margin = $gap - $basis - $scale
    if ([math]::Abs([double]($basis + $scale + $margin - $gap)) -gt 1e-9) { throw 'Gap decomposition failed.' }
    $gapRows += [pscustomobject]@{Period="P$p"; NetIncomeGap=$gap; PensionBasisEstimate=$basis; Scale=$scale; MarginResidual=$margin; O2NetMargin=$o2Margin}
}

# Diagnostic bridge toward StockHub's dated 2026-10-16 base method. Each convention is changed
# separately from the corrected probability-weighted model; none is applied to the valuation.
function Weighted-Set([hashtable]$set) {
    [decimal]$answer = 0
    foreach ($scenario in $scenarios) { $answer += $scenario.Probability * $set[$scenario.Id].PerShare }
    return $answer + [decimal]0.01 * $o5
}

[decimal]$baseWeighted = Weighted-Set $corrected
$rateSet = @{}
foreach ($scenario in $scenarios) {
    $rateSet[$scenario.Id] = Audit-Dcf $scenario $correctedL $operatingInvestedCapital $correctedExcessCash $correctTrademark ([decimal]0.09)
}
[decimal]$rateWeighted = Weighted-Set $rateSet

[decimal]$savedTerminalGrowth = $terminalGrowth
$terminalGrowth = [decimal]0.025
$terminalGrowthSet = Run-Set $correctedL $operatingInvestedCapital $correctedExcessCash $correctTrademark
[decimal]$terminalGrowthWeighted = Weighted-Set $terminalGrowthSet
$terminalGrowth = $savedTerminalGrowth
[decimal]$stockHubShareCount = [decimal]317.031836
[decimal]$stockHubShareCountValue = $baseWeighted * $sharesDiluted / $stockHubShareCount
[decimal]$primaryTtmNetIncome = [decimal]2028
[decimal]$primaryTtmEps = $primaryTtmNetIncome / $sharesDiluted
[decimal]$stockHubPublishedFairValue = [decimal]58.8
[decimal]$stockHubPublishedDifference = $stockHubPublishedFairValue - $baseWeighted
$noExcessAssetSet = Run-Set $correctedL $operatingInvestedCapital ([decimal]0) $correctTrademark
[decimal]$noExcessAssetValue = Weighted-Set $noExcessAssetSet

Write-Output 'CONSENSUS DATE REBASING'
[pscustomobject]@{Q4RemainingFraction=$remainingQ4Fraction; NextYearFraction=$followingYearFraction; StubFraction=$stubFraction; Shares=$sharesDiluted} | Format-List
$comparisonRows | ForEach-Object {
    '{0}|{1}|{2:N6}|{3:N6}|{4:N6}' -f $_.Period,$_.Series,$_.Revenue,$_.NetIncome,$_.EPS
}

Write-Output 'NET INCOME GAP DECOMPOSITION'
$gapRows | ForEach-Object {
    '{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:P6}' -f $_.Period,$_.NetIncomeGap,$_.PensionBasisEstimate,$_.Scale,$_.MarginResidual,$_.O2NetMargin
}

Write-Output 'OUTSIDE-METHOD DIAGNOSTIC BRIDGE'
[pscustomobject]@{ModelWeighted=$baseWeighted; RateNinePercentValue=$rateWeighted; RateEffect=$rateWeighted-$baseWeighted
    TerminalGrowthTwoPointFiveValue=$terminalGrowthWeighted; TerminalGrowthEffect=$terminalGrowthWeighted-$baseWeighted
    StockHubShareCountValue=$stockHubShareCountValue; StockHubShareCountEffect=$stockHubShareCountValue-$baseWeighted
    NoExcessAssetValue=$noExcessAssetValue; NoExcessAssetEffect=$noExcessAssetValue-$baseWeighted
    PrimaryTtmEps=$primaryTtmEps; StockHubPublishedFairValue=$stockHubPublishedFairValue
    StockHubPublishedDifference=$stockHubPublishedDifference} | Format-List

Write-Output 'RATE AND TERMINAL-GROWTH OUTCOME DETAIL'
foreach ($scenario in $scenarios) {
    [pscustomobject]@{ID=$scenario.Id; Corrected=$corrected[$scenario.Id].PerShare; RateNine=$rateSet[$scenario.Id].PerShare
        RateEffect=$rateSet[$scenario.Id].PerShare-$corrected[$scenario.Id].PerShare
        TerminalGrowthTwoPointFive=$terminalGrowthSet[$scenario.Id].PerShare
        TerminalGrowthEffect=$terminalGrowthSet[$scenario.Id].PerShare-$corrected[$scenario.Id].PerShare} | Format-List
}
