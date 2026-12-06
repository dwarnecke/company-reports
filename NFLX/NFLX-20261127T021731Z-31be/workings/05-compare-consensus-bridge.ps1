# Netflix compare-stage diagnostics. All monetary values are USD millions unless stated.
# Inputs are grouped here so later stages can change and rerun them.

$consensusAsOf = '2026-11-25'
$consensusQ4Revenue = [decimal]'13400.000'
$consensusQ4EPS = [decimal]'0.68'
$consensusFY27Revenue = [decimal]'56500.000'
$consensusFY27EPS = [decimal]'3.76'
$consensusFY28Revenue = [decimal]'62000.000'
$consensusFY28EPS = [decimal]'4.47'
$q3ReportedInterestIncome = [decimal]'70.000'
$q3ReportedCashAndInvestments = [decimal]'8226.455'

$morningstarFairValue = [decimal]'80.00'
$morningstarGrowthThrough2030 = [decimal]'0.10'
$morningstarLaterGrowth = [decimal]'0.05' # midpoint judgment for "mid-single digit"
$morningstar2026ContentSpend = [decimal]'20000.000'
$morningstarContentGrowth = [decimal]'0.07' # midpoint judgment for "mid-to-high single digit"

$dbsTarget = [decimal]'112.00'
$dbsForwardPE = [decimal]'30.0'
$dbsBlendedNetIncome = [decimal]'16000.000'

$bofaReportedTargetPreSplit = [decimal]'1490.00'
$bofaSplitRatio = [decimal]'10'
$bofaTargetSplitAdjusted = $bofaReportedTargetPreSplit / $bofaSplitRatio
$bofaWACC = [decimal]'0.102'
$bofaTerminalGrowth = [decimal]'0.065'

# Dot-source the corrected refute-stage model while suppressing its printed schedules.
$modelTranscript = . "$PSScriptRoot\03-model-dcf.ps1"

function Copy-Outcome {
    param($Outcome)
    return $Outcome.PSObject.Copy()
}

function Get-ProbabilityWeightedPerShare {
    param($Results)
    $answer = [decimal]0
    foreach ($item in $Results) {
        $answer += [decimal]$item.Probability * [decimal]$item.PerShare
    }
    # O5 has 5% probability and a floored value of zero.
    $answer += [decimal]'0.05' * [decimal]0
    return $answer
}

function Get-ProbabilityWeightedPeriod {
    param($Results, [int]$PeriodIndex)
    $weightedRevenue = [decimal]0
    $weightedNetIncome = [decimal]0
    foreach ($item in $Results) {
        $weightedRevenue += [decimal]$item.Probability * [decimal]$item.Rows[$PeriodIndex].Revenue
        $weightedNetIncome += [decimal]$item.Probability * [decimal]$item.Rows[$PeriodIndex].NetIncome
    }
    # O5 is a recovery outcome, so its period revenue and net income are zero.
    return [pscustomobject]@{
        Revenue=$weightedRevenue
        NetIncome=$weightedNetIncome
        EPS=($weightedNetIncome / $shares)
    }
}

# Rebase calendar-year consensus to the model's 26-November annual periods and
# constant diluted share count. Period 2 uses daily prorating because the source
# does not publish a December-2027 quarter estimate.
$consensusPeriod1Revenue = $consensusQ4Revenue * [decimal]35 / [decimal]92 + $consensusFY27Revenue * [decimal]330 / [decimal]365
$consensusPeriod1NetIncome = $consensusQ4EPS * $shares * [decimal]35 / [decimal]92 + $consensusFY27EPS * $shares * [decimal]330 / [decimal]365
$consensusPeriod1EPS = $consensusPeriod1NetIncome / $shares

$consensusPeriod2Revenue = $consensusFY27Revenue * [decimal]35 / [decimal]365 + $consensusFY28Revenue * [decimal]330 / [decimal]365
$consensusPeriod2NetIncome = $consensusFY27EPS * $shares * [decimal]35 / [decimal]365 + $consensusFY28EPS * $shares * [decimal]330 / [decimal]365
$consensusPeriod2EPS = $consensusPeriod2NetIncome / $shares

$weightedPeriod1 = Get-ProbabilityWeightedPeriod $baseResults 0
$weightedPeriod2 = Get-ProbabilityWeightedPeriod $baseResults 1
$o1Result = $baseResults | Where-Object Id -eq 'O1'
$o1Period1 = $o1Result.Rows[0]
$o1Period2 = $o1Result.Rows[1]

# Decompose consensus less O1 net income. The basis amount is the known model
# convention that removes income on excess assets; other Street-to-GAAP
# adjustments are not disclosed by the aggregator and cannot be isolated.
$period1Gap = $consensusPeriod1NetIncome - [decimal]$o1Period1.NetIncome
$latestCashYield = ($q3ReportedInterestIncome * [decimal]4) / $q3ReportedCashAndInvestments
$period1Basis = $excessAssets * $latestCashYield * ([decimal]1 - $baseTaxRates[0])
$period1Scale = ($consensusPeriod1Revenue - [decimal]$o1Period1.Revenue) * ([decimal]$o1Period1.NetIncome / [decimal]$o1Period1.Revenue)
$period1Margin = $period1Gap - $period1Basis - $period1Scale

$period2Gap = $consensusPeriod2NetIncome - [decimal]$o1Period2.NetIncome
$period2Basis = $excessAssets * $latestCashYield * ([decimal]1 - $baseTaxRates[1])
$period2Scale = ($consensusPeriod2Revenue - [decimal]$o1Period2.Revenue) * ([decimal]$o1Period2.NetIncome / [decimal]$o1Period2.Revenue)
$period2Margin = $period2Gap - $period2Basis - $period2Scale

# Morningstar bridge: use its disclosed revenue cadence but preserve each
# outcome's cost, reinvestment, financing, terminal-growth and R assumptions.
$morningstarResults = @()
$morningstarOutcomeCopies = @()
foreach ($outcome in $outcomes) {
    $copy = Copy-Outcome $outcome
    $copy.FY27Growth = [decimal[]]@($morningstarGrowthThrough2030,$morningstarGrowthThrough2030,$morningstarGrowthThrough2030,$morningstarGrowthThrough2030)
    $growthPath = [decimal[]]@('0','0.10','0.10','0.10','0.05','0.05','0.05','0.05','0.05','0.05')
    $copy.UCANGrowth = $growthPath.Clone()
    $copy.EMEAGrowth = $growthPath.Clone()
    $copy.LATAMGrowth = $growthPath.Clone()
    $copy.APACGrowth = $growthPath.Clone()
    $morningstarOutcomeCopies += $copy
    $morningstarResults += Invoke-OutcomeModel $copy $baseDiscountRate $true $false
}
$baseWeightedValue = Get-ProbabilityWeightedPerShare $baseResults
$morningstarRevenueCadenceValue = Get-ProbabilityWeightedPerShare $morningstarResults

# Add Morningstar's disclosed cash-content cadence. Annual cash content starts at
# approximately $20bn in 2026 and grows at the 7% midpoint of its stated
# mid-to-high-single-digit range. Each model period blends 35 days of one calendar
# year and 330 days of the next.
$annualContentSpend = [decimal[]]::new(11)
$annualContentSpend[0] = $morningstar2026ContentSpend
for ($i = 1; $i -lt 11; $i++) {
    $annualContentSpend[$i] = $annualContentSpend[$i-1] * ([decimal]1 + $morningstarContentGrowth)
}
$periodContentSpend = [decimal[]]::new(10)
for ($i = 0; $i -lt 10; $i++) {
    $periodContentSpend[$i] = $annualContentSpend[$i] * [decimal]35 / [decimal]365 + $annualContentSpend[$i+1] * [decimal]330 / [decimal]365
}
$morningstarContentResults = @()
for ($j = 0; $j -lt $morningstarOutcomeCopies.Count; $j++) {
    $copy = Copy-Outcome $morningstarOutcomeCopies[$j]
    $cashContentRatios = [decimal[]]::new(10)
    for ($i = 0; $i -lt 10; $i++) {
        $cashContentRatios[$i] = $periodContentSpend[$i] / [decimal]$morningstarResults[$j].Rows[$i].Revenue
    }
    $copy.CashContent = $cashContentRatios
    $morningstarContentResults += Invoke-OutcomeModel $copy $baseDiscountRate $true $false
}
$morningstarRevenueAndContentValue = Get-ProbabilityWeightedPerShare $morningstarContentResults

# DBS bridge: replace the DCF with its disclosed 30x forward-EPS convention,
# first on the model's probability-weighted period-1 earnings and then on DBS's
# rounded $16bn blended net-profit input, both at the run's fixed share count.
$dbsOnModelEarnings = $dbsForwardPE * $weightedPeriod1.EPS
$dbsOnDBSEarningsRunShares = $dbsForwardPE * ($dbsBlendedNetIncome / $shares)
$dbsImpliedSharesFromTarget = $dbsForwardPE * $dbsBlendedNetIncome / $dbsTarget

# BofA's 2025 DCF cross-check disclosed WACC and g but not the resulting value.
# Change the rate first, then terminal growth, keeping all other model drivers.
$bofaRateResults = @()
$bofaRateAndGrowthResults = @()
foreach ($outcome in $outcomes) {
    $bofaRateResults += Invoke-OutcomeModel $outcome $bofaWACC $true $false
    $copy = Copy-Outcome $outcome
    $copy.G = $bofaTerminalGrowth
    $bofaRateAndGrowthResults += Invoke-OutcomeModel $copy $bofaWACC $true $false
}
$bofaRateValue = Get-ProbabilityWeightedPerShare $bofaRateResults
$bofaRateAndGrowthValue = Get-ProbabilityWeightedPerShare $bofaRateAndGrowthResults

Write-Output "Known decimal check (100 / 4): $([decimal]100 / [decimal]4)"
Write-Output "Base probability-weighted value: $baseWeightedValue"
Write-Output "Latest annualized cash yield used in basis bridge: $latestCashYield"
Write-Output "Consensus as of: $consensusAsOf"
Write-Output 'CONSENSUS REBASED'
[pscustomobject]@{Period=1; Revenue=$consensusPeriod1Revenue; NetIncome=$consensusPeriod1NetIncome; EPS=$consensusPeriod1EPS} | Format-Table -AutoSize | Out-String | Write-Output
[pscustomobject]@{Period=2; Revenue=$consensusPeriod2Revenue; NetIncome=$consensusPeriod2NetIncome; EPS=$consensusPeriod2EPS} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output 'MODEL COMPARISON'
[pscustomobject]@{Period=1; Series='Probability weighted'; Revenue=$weightedPeriod1.Revenue; NetIncome=$weightedPeriod1.NetIncome; EPS=$weightedPeriod1.EPS},
[pscustomobject]@{Period=1; Series='O1 most likely'; Revenue=$o1Period1.Revenue; NetIncome=$o1Period1.NetIncome; EPS=([decimal]$o1Period1.NetIncome/$shares)},
[pscustomobject]@{Period=2; Series='Probability weighted'; Revenue=$weightedPeriod2.Revenue; NetIncome=$weightedPeriod2.NetIncome; EPS=$weightedPeriod2.EPS},
[pscustomobject]@{Period=2; Series='O1 most likely'; Revenue=$o1Period2.Revenue; NetIncome=$o1Period2.NetIncome; EPS=([decimal]$o1Period2.NetIncome/$shares)} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "PW P1 exact: Revenue=$($weightedPeriod1.Revenue); NetIncome=$($weightedPeriod1.NetIncome); EPS=$($weightedPeriod1.EPS)"
Write-Output "O1 P1 exact: Revenue=$($o1Period1.Revenue); NetIncome=$($o1Period1.NetIncome); EPS=$([decimal]$o1Period1.NetIncome/$shares)"
Write-Output "PW P2 exact: Revenue=$($weightedPeriod2.Revenue); NetIncome=$($weightedPeriod2.NetIncome); EPS=$($weightedPeriod2.EPS)"
Write-Output "O1 P2 exact: Revenue=$($o1Period2.Revenue); NetIncome=$($o1Period2.NetIncome); EPS=$([decimal]$o1Period2.NetIncome/$shares)"
Write-Output 'GAP DECOMPOSITION: CONSENSUS LESS O1'
[pscustomobject]@{Period=1; Gap=$period1Gap; Basis=$period1Basis; Scale=$period1Scale; Margin=$period1Margin; Check=($period1Basis+$period1Scale+$period1Margin-$period1Gap)},
[pscustomobject]@{Period=2; Gap=$period2Gap; Basis=$period2Basis; Scale=$period2Scale; Margin=$period2Margin; Check=($period2Basis+$period2Scale+$period2Margin-$period2Gap)} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Gap P1 exact: Gap=$period1Gap; Basis=$period1Basis; Scale=$period1Scale; Margin=$period1Margin"
Write-Output "Gap P2 exact: Gap=$period2Gap; Basis=$period2Basis; Scale=$period2Scale; Margin=$period2Margin"
Write-Output 'BRIDGES'
[pscustomobject]@{Method='Morningstar'; Step='10-year horizon (same as model)'; Value=$baseWeightedValue; SequentialEffect=[decimal]0},
[pscustomobject]@{Method='Morningstar'; Step='Revenue cadence: 10% through P4, 5% P5-P10'; Value=$morningstarRevenueCadenceValue; SequentialEffect=($morningstarRevenueCadenceValue-$baseWeightedValue)},
[pscustomobject]@{Method='Morningstar'; Step='Then cash content: $20bn in 2026, growing 7%'; Value=$morningstarRevenueAndContentValue; SequentialEffect=($morningstarRevenueAndContentValue-$morningstarRevenueCadenceValue)},
[pscustomobject]@{Method='DBS'; Step='30x probability-weighted P1 model EPS'; Value=$dbsOnModelEarnings; SequentialEffect=($dbsOnModelEarnings-$baseWeightedValue)},
[pscustomobject]@{Method='DBS'; Step='30x DBS $16bn earnings at run shares'; Value=$dbsOnDBSEarningsRunShares; SequentialEffect=($dbsOnDBSEarningsRunShares-$dbsOnModelEarnings)},
[pscustomobject]@{Method='BofA'; Step='WACC 9.26% to 10.2%'; Value=$bofaRateValue; SequentialEffect=($bofaRateValue-$baseWeightedValue)},
[pscustomobject]@{Method='BofA'; Step='Then terminal g to 6.5%'; Value=$bofaRateAndGrowthValue; SequentialEffect=($bofaRateAndGrowthValue-$bofaRateValue)} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Morningstar stated fair value: $morningstarFairValue"
Write-Output "DBS stated target: $dbsTarget"
Write-Output "DBS shares implied by rounded inputs and target: $dbsImpliedSharesFromTarget"
Write-Output "BofA split-adjusted stated target: $bofaTargetSplitAdjusted"
