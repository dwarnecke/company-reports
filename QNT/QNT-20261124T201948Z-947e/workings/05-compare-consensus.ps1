[decimal]$knownNumerator = 1.00
[decimal]$knownDenominator = 4.00
[decimal]$knownExpected = 0.25
[decimal]$fy2026RevenueLow = 31.00
[decimal]$fy2026RevenueHigh = 34.00
[decimal]$fy2027GrowthFloor = 1.00
[decimal]$o1CorrectedFy2027Hardware = 20.00
[decimal]$o1CorrectedFy2027Services = 45.00
[decimal]$o2CorrectedFy2027Hardware = 15.00
[decimal]$o2CorrectedFy2027Services = 50.00
[decimal]$consensusFy2026Revenue = 32.87
[decimal]$consensusFy2027Revenue = 66.89
[decimal]$consensusFy2028Revenue = 275.70
[decimal]$consensusFy2026NetIncome = -896.20
[decimal]$consensusFy2027NetIncome = -704.50
[decimal]$consensusFy2028NetIncome = -613.10
[decimal]$q3ActualNineMonthRevenue = 22.285
[decimal]$q3ActualNineMonthNetIncome = -850.964
[decimal]$shares = 271.590237
[decimal]$miraeShares = 265.30
[decimal]$miraeCashAndInvestments = 2340.00
[decimal]$miraeTerminalGrowth = 0.03
[decimal]$bofaFy2030EvSales = 4.00
$miraeDiscountPath = @([decimal]0.171,[decimal]0.171,[decimal]0.171,[decimal]0.161,[decimal]0.151,[decimal]0.141,[decimal]0.139,[decimal]0.137,[decimal]0.135,[decimal]0.133)
[decimal]$period1StubDays = 37.00
[decimal]$period1Fy2027Days = 328.00
[decimal]$period2Fy2027Days = 37.00
[decimal]$period2Fy2028Days = 329.00
[decimal]$days2026 = 92.00
[decimal]$days2027 = 365.00
[decimal]$days2028 = 366.00
[decimal]$interestIncomeBasis = 57.296

$knownResult = $knownNumerator / $knownDenominator
if ($knownResult -ne $knownExpected) { throw "Known decimal check failed" }

. .\04-refute-recompute.ps1 | Out-Null

[decimal]$baseGrowth = $g
$before = @{}
foreach ($id in @('O1','O2','O3','O4','O5')) { $before[$id] = $corrected[$id] }
[decimal]$beforeWeighted = $newWeighted

$scenarioById = @{}
foreach ($scenario in $scenarios) { $scenarioById[$scenario.Id] = $scenario }

$scenarioById['O1'].FyHardware = $o1CorrectedFy2027Hardware
$scenarioById['O1'].FyServices = $o1CorrectedFy2027Services
$scenarioById['O2'].FyHardware = $o2CorrectedFy2027Hardware
$scenarioById['O2'].FyServices = $o2CorrectedFy2027Services

function Get-TerminalReturn([string]$id, [decimal]$rate) {
    if ($id -eq 'O1') { return [decimal]0.12 }
    return $rate
}

function Get-GoingConcernSet([decimal]$rate, [decimal]$terminalGrowth) {
    $script:g = $terminalGrowth
    $set = @{}
    foreach ($id in @('O1','O2','O3','O4')) {
        [decimal]$terminalReturn = Get-TerminalReturn $id $rate
        $set[$id] = Invoke-RecomputedScenario -Scenario $scenarioById[$id] -Rate $rate -TerminalReturn $terminalReturn
    }
    return $set
}

function Get-WeightedValue($set) {
    return [decimal]0.20 * $set['O1'].PerShare +
           [decimal]0.35 * $set['O2'].PerShare +
           [decimal]0.10 * $set['O3'].PerShare +
           [decimal]0.20 * $set['O4'].PerShare
}

$after = Get-GoingConcernSet $baseRate $baseGrowth
[decimal]$afterWeighted = Get-WeightedValue $after

$sens = @{}
foreach ($id in @('O1','O2')) {
    [decimal]$minusRate = $baseRate - [decimal]0.01
    [decimal]$plusRate = $baseRate + [decimal]0.01
    $minusSet = Get-GoingConcernSet $minusRate $baseGrowth
    $plusSet = Get-GoingConcernSet $plusRate $baseGrowth
    [decimal]$terminalReturn = Get-TerminalReturn $id $baseRate
    $noBorrow = Invoke-RecomputedScenario -Scenario $scenarioById[$id] -Rate $baseRate -TerminalReturn $terminalReturn -Borrow:$false
    $preFade = Invoke-RecomputedScenario -Scenario $scenarioById[$id] -Rate $baseRate -TerminalReturn $terminalReturn -Borrow:$true -HoldP7:$true -FreezeTerminalMargin:$true
    $sens[$id] = [pscustomobject]@{
        Minus = $minusSet[$id].PerShare
        Plus = $plusSet[$id].PerShare
        NoBorrow = $noBorrow.PerShare
        PreFade = $preFade.PerShare
    }
}

function Get-RebasedPeriod([decimal]$stubActual, [decimal]$fy2026, [decimal]$fy2027, [decimal]$fy2028, [int]$period) {
    [decimal]$fy2026FourthQuarter = $fy2026 - $stubActual
    if ($period -eq 1) {
        return $fy2026FourthQuarter * $period1StubDays / $days2026 + $fy2027 * $period1Fy2027Days / $days2027
    }
    return $fy2027 * $period2Fy2027Days / $days2027 + $fy2028 * $period2Fy2028Days / $days2028
}

$consensus = @{}
foreach ($p in 1,2) {
    [decimal]$consRevenue = Get-RebasedPeriod $q3ActualNineMonthRevenue $consensusFy2026Revenue $consensusFy2027Revenue $consensusFy2028Revenue $p
    [decimal]$consNetIncome = Get-RebasedPeriod $q3ActualNineMonthNetIncome $consensusFy2026NetIncome $consensusFy2027NetIncome $consensusFy2028NetIncome $p
    $consensus[$p] = [pscustomobject]@{ Revenue=$consRevenue; NetIncome=$consNetIncome; EPS=$consNetIncome/$shares }
}

$modelWeighted = @{}
$modelO2 = @{}
foreach ($p in 1,2) {
    [int]$index = $p - 1
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($id in @('O1','O2','O3','O4')) {
        [decimal]$probability = $scenarioById[$id].Probability
        $weightedRevenue += $probability * $after[$id].Rows[$index].Revenue
        $weightedNetIncome += $probability * $after[$id].Rows[$index].NetIncome
    }
    $modelWeighted[$p] = [pscustomobject]@{Revenue=$weightedRevenue; NetIncome=$weightedNetIncome; EPS=$weightedNetIncome/$shares}
    $modelO2[$p] = [pscustomobject]@{Revenue=$after['O2'].Rows[$index].Revenue; NetIncome=$after['O2'].Rows[$index].NetIncome; EPS=$after['O2'].Rows[$index].NetIncome/$shares}
}

$gaps = @{}
foreach ($p in 1,2) {
    [decimal]$gap = $consensus[$p].NetIncome - $modelO2[$p].NetIncome
    [decimal]$outcomeNetMargin = $modelO2[$p].NetIncome / $modelO2[$p].Revenue
    [decimal]$scale = ($consensus[$p].Revenue - $modelO2[$p].Revenue) * $outcomeNetMargin
    [decimal]$basis = $interestIncomeBasis
    [decimal]$margin = $gap - $basis - $scale
    $gaps[$p] = [pscustomobject]@{Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin}
}

[decimal]$afterWeightedEquity = $afterWeighted * $shares
[decimal]$miraeShareEffect = $afterWeightedEquity / $miraeShares - $afterWeighted
[decimal]$miraeCashEffect = ($miraeCashAndInvestments - $excessAssets) / $shares
$miraeGrowthSet = Get-GoingConcernSet $baseRate $miraeTerminalGrowth
[decimal]$miraeGrowthWeighted = Get-WeightedValue $miraeGrowthSet
[decimal]$miraeGrowthEffect = $miraeGrowthWeighted - $afterWeighted
$script:g = $baseGrowth

function Get-VariableDiscountValue($result, [decimal[]]$rates, [decimal]$terminalGrowth) {
    [decimal]$discountFactor = 1
    [decimal]$presentValueExplicit = 0
    for ($i = 0; $i -lt 10; $i++) {
        $discountFactor /= ([decimal]1 + $rates[$i])
        $presentValueExplicit += $result.Rows[$i].OwnerCash * $discountFactor
    }
    [decimal]$terminalValue = $result.OwnerCash11 / ($rates[9] - $terminalGrowth)
    [decimal]$equity = $presentValueExplicit + $terminalValue * $discountFactor + $excessAssets
    if ($equity -lt 0) { $equity = 0 }
    return $equity / $shares
}

[decimal]$miraeDiscountWeighted = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $miraeDiscountWeighted += [decimal]$scenarioById[$id].Probability * (Get-VariableDiscountValue $after[$id] $miraeDiscountPath $baseGrowth)
}
[decimal]$miraeDiscountEffect = $miraeDiscountWeighted - $afterWeighted

[decimal]$weightedPeriod4Revenue = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $weightedPeriod4Revenue += [decimal]$scenarioById[$id].Probability * $after[$id].Rows[3].Revenue
}
[decimal]$bofaConventionValue = ($bofaFy2030EvSales * $weightedPeriod4Revenue + $excessAssets) / $shares
[decimal]$bofaConventionEffect = $bofaConventionValue - $afterWeighted

Write-Output "Known decimal: $knownResult"
Write-Output "Guidance floor FY2027 revenue: $((($fy2026RevenueLow+$fy2026RevenueHigh)/2)*(1+$fy2027GrowthFloor))"
Write-Output "Weighted value before: $beforeWeighted"
Write-Output "Weighted value after: $afterWeighted"
Write-Output "Weighted effect: $($afterWeighted-$beforeWeighted)"
foreach ($id in @('O1','O2','O3','O4')) {
    Write-Output "$id before=$($before[$id].PerShare) after=$($after[$id].PerShare)"
}
foreach ($id in @('O1','O2')) {
    Write-Output "$id sensitivity minus=$($sens[$id].Minus) plus=$($sens[$id].Plus) noBorrow=$($sens[$id].NoBorrow) preFade=$($sens[$id].PreFade)"
}
foreach ($p in 1,2) {
    Write-Output "P$p consensus revenue=$($consensus[$p].Revenue) netIncome=$($consensus[$p].NetIncome) EPS=$($consensus[$p].EPS)"
    Write-Output "P$p weightedModel revenue=$($modelWeighted[$p].Revenue) netIncome=$($modelWeighted[$p].NetIncome) EPS=$($modelWeighted[$p].EPS)"
    Write-Output "P$p O2 revenue=$($modelO2[$p].Revenue) netIncome=$($modelO2[$p].NetIncome) EPS=$($modelO2[$p].EPS)"
    Write-Output "P$p gap=$($gaps[$p].Gap) basis=$($gaps[$p].Basis) scale=$($gaps[$p].Scale) margin=$($gaps[$p].Margin) check=$($gaps[$p].Check)"
}
Write-Output "Mirae share-count effect=$miraeShareEffect"
Write-Output "Mirae cash convention effect=$miraeCashEffect"
Write-Output "Mirae terminal-growth effect=$miraeGrowthEffect weightedValue=$miraeGrowthWeighted"
Write-Output "Mirae discount-path effect=$miraeDiscountEffect weightedValue=$miraeDiscountWeighted"
Write-Output "BofA multiple convention P4 weighted revenue=$weightedPeriod4Revenue value=$bofaConventionValue effect=$bofaConventionEffect"
