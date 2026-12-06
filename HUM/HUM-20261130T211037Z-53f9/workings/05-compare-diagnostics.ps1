param([switch]$Json)

$ErrorActionPreference = 'Stop'

# Dollars are USD millions except EPS and value per share.
# HHS OIG, Recommendations 26-A-05-103.01 and 24-A-02-107.01.
$auditClaims = @(
    @{ Contract = 'H5216'; Amount = [decimal]'130.922653'; CollectionProbability = [decimal]'0.50' },
    @{ Contract = 'H2649'; Amount = [decimal]'6.777385'; CollectionProbability = [decimal]'0.50' }
)
$auditPaymentPeriod = 3

# Humana IR analyst estimates, November 30 retrieval, Sales and Net Income means.
$irRevenue = @{ FY27 = 175182.12d; Q426 = 41587.53d; Q127 = 43672.80d; Q227 = 44094.05d; Q327 = 44262.03d }
$irIncome = @{ FY27 = 2231.45d; Q426 = -920.50d; Q127 = 1701.44d; Q227 = 1209.96d; Q327 = 266.14d }
$irFY28 = @{ Revenue = 191833.36d; Income = 4563.83d; AdjustedEPS = 39.24d }
$irFY27AdjustedEPS = 18.98d

# MarketScreener projected annual and quarterly statements, retrieved November 30.
$msRevenue = @{
    FY27 = 173952d; FY28 = 189665d; Q426 = 41395d; Q127 = 43227d; Q227 = 43891d
    Q327 = 44093d; Q427 = 44418d; Q128 = 46157d; Q228 = 47067d; Q328 = 47111d
}
$msIncome = @{
    FY27 = 1022d; FY28 = 4657d; Q426 = -921d; Q127 = 1686d; Q227 = 1227d
    Q327 = 177d; Q427 = -745d; Q128 = 2292d; Q228 = 1810d; Q328 = 848d
}

# Outside valuation conventions are diagnostic inputs only.
$swsRate = 0.0745d
$swsGrowth = 0.0391d
$swsReportedEquity = 137400d
$swsReportedValuePerShare = 1144.37d
$alphaRate = 0.087d
$alphaYears = 5
$alphaGrowth = 0d
$keyBancReportedMultiple = 12d

# Reuse Refute's operating cases and terminal driver definitions.
$formatJson = $Json
$refutePath = Join-Path $PSScriptRoot '04-refute-dcf.ps1'
$null = . $refutePath -Json

function End-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) {
        $factor /= 1 + $rate
    }
    $factor
}

function November-Twelve([decimal]$fiscalYear, [decimal]$priorQ4, [decimal]$currentQ4) {
    $fiscalYear + ($priorQ4 - $currentQ4) / 3
}

if ((End-Factor 0.25d 2) -ne 0.64d) { throw 'Known discount calculation failed.' }
if ((November-Twelve 120d 9d 15d) -ne 118d) { throw 'Known calendar rebase failed.' }

$conditionalAuditCash = [decimal]0
foreach ($claim in $auditClaims) {
    $conditionalAuditCash += $claim.Amount * $claim.CollectionProbability
}

function Audit-Effect([decimal]$rate) {
    $conditionalAuditCash * (End-Factor $rate $auditPaymentPeriod) / $shares
}

function Include-Audit([decimal]$value, [decimal]$rate) {
    [math]::Max(0d, ($value - (Audit-Effect $rate)))
}

$afterCompare = [ordered]@{}
$afterSensitivities = [ordered]@{}
$afterWeighted = [decimal]0
$goConcernProbability = [decimal]0
foreach ($key in $cases.Keys) {
    $goConcernProbability += [decimal]$cases[$key].Probability
    $afterCompare[$key] = Include-Audit $corrected[$key].Value $r
    $afterWeighted += $cases[$key].Probability * $afterCompare[$key]
    $afterSensitivities[$key] = [ordered]@{
        Minus100 = Include-Audit $sensitivities[$key].Minus100 ($r - 0.01d)
        Plus100 = Include-Audit $sensitivities[$key].Plus100 ($r + 0.01d)
        NoNewBorrow = Include-Audit $sensitivities[$key].NoNewBorrow $r
        HoldRatios = Include-Audit $sensitivities[$key].HoldRatios $r
    }
}
$afterCompare.E = $corrected.E.Value
$afterWeighted += $recovery.Probability * $afterCompare.E

$modelOps = foreach ($k in 0,1) {
    $conditionalRevenue = [decimal]0
    $conditionalIncome = [decimal]0
    foreach ($key in $cases.Keys) {
        $row = $corrected[$key].Rows[$k]
        $conditionalRevenue += $row.Sales * $cases[$key].Probability
        $conditionalIncome += $row.NI * $cases[$key].Probability
    }
    $conditionalRevenue /= $goConcernProbability
    $conditionalIncome /= $goConcernProbability
    $base = $corrected.A.Rows[$k]
    [pscustomobject]@{
        Period = 1 + $k; ARevenue = $base.Sales; AIncome = $base.NI; AEPS = $base.NI / $shares
        WeightedRevenue = $conditionalRevenue; WeightedIncome = $conditionalIncome
        WeightedEPS = $conditionalIncome / $shares
    }
}

$irRevenueQ427 = $irRevenue.FY27 - $irRevenue.Q127 - $irRevenue.Q227 - $irRevenue.Q327
$irIncomeQ427 = $irIncome.FY27 - $irIncome.Q127 - $irIncome.Q227 - $irIncome.Q327
$msRevenueQ428 = $msRevenue.FY28 - $msRevenue.Q128 - $msRevenue.Q228 - $msRevenue.Q328
$msIncomeQ428 = $msIncome.FY28 - $msIncome.Q128 - $msIncome.Q228 - $msIncome.Q328
$msRevenue27QuarterSum = $msRevenue.Q127 + $msRevenue.Q227 + $msRevenue.Q327 + $msRevenue.Q427
$msIncome27QuarterSum = $msIncome.Q127 + $msIncome.Q227 + $msIncome.Q327 + $msIncome.Q427

function New-ConsensusRow([string]$label, [int]$period, [decimal]$revenue, [decimal]$income) {
    $model = $modelOps[$period-1]
    $gap = $income - $model.AIncome
    $scale = ($revenue - $model.ARevenue) * ($model.AIncome / $model.ARevenue)
    [pscustomobject]@{
        Label = $label; Period = $period; Revenue = $revenue; Income = $income; EPS = $income / $shares
        RevenueGap = $revenue - $model.ARevenue; IncomeGap = $gap; Scale = $scale
        UnallocatedBasisAndMargin = $gap - $scale
    }
}
$irP1Revenue = November-Twelve $irRevenue.FY27 $irRevenue.Q426 $irRevenueQ427
$irP1Income = November-Twelve $irIncome.FY27 $irIncome.Q426 $irIncomeQ427
$msP1Revenue = November-Twelve $msRevenue27QuarterSum $msRevenue.Q426 $msRevenue.Q427
$msP1Income = November-Twelve $msIncome27QuarterSum $msIncome.Q426 $msIncome.Q427
$msP2Revenue = November-Twelve $msRevenue.FY28 $msRevenue.Q427 $msRevenueQ428
$msP2Income = November-Twelve $msIncome.FY28 $msIncome.Q427 $msIncomeQ428
$consensus = @(
    (New-ConsensusRow 'Humana IR annual and quarter proxy' 1 $irP1Revenue $irP1Income)
    (New-ConsensusRow 'MarketScreener quarterly forecast panel' 1 $msP1Revenue $msP1Income)
    (New-ConsensusRow 'MarketScreener annual and quarter proxy' 2 $msP2Revenue $msP2Income)
)

function Bridge-Value([decimal]$rate, [int]$years, $terminalGrowth, [decimal]$denominator, [string]$terminalBasis, [decimal]$excessCredit = $excess) {
    $weighted = [decimal]0
    foreach ($key in $cases.Keys) {
        $case = $cases[$key]
        $result = $corrected[$key]
        $growth = [decimal]$case.G
        if ($null -ne $terminalGrowth) { $growth = [decimal]$terminalGrowth }
        if ($rate -le $growth) { throw 'Discount rate must exceed terminal growth.' }

        $explicit = [decimal]0
        for ($period = 1; $period -le $years; $period++) {
            $cash = $result.Rows[$period-1].OwnerCash
            if ($period -eq $auditPaymentPeriod) { $cash -= $conditionalAuditCash }
            $explicit += $cash * (End-Factor $rate $period)
        }

        $last = $result.Rows[$years-1]
        $growthFactor = 1 + $growth
        if ($terminalBasis -eq 'last cash') {
            $terminalCash = $last.OwnerCash * $growthFactor
        } else {
            $return = [decimal]$result.R
            if ($terminalBasis -eq 'no excess returns') { $return = $rate }
            $nextEbit = $last.EBIT * $growthFactor
            $nextIncome = Net-Earnings ($nextEbit + $last.JV * $growthFactor - $last.CloseDebt * $last.BorrowRate) ($annualNci * $growthFactor)
            $investment = $growth / $return * $nextEbit * (1 - $taxRate)
            $terminalCash = $nextIncome - $investment * (1 - $bookLeverage)
        }
        $pvTerminal = $terminalCash / ($rate - $growth) * (End-Factor $rate $years)
        $equityValue = [math]::Max(0d, (($explicit + $pvTerminal + $excessCredit) / $denominator))
        $weighted += $case.Probability * $equityValue
    }
    $weighted + $recovery.Probability * $afterCompare.E
}

$bridgeBase = Bridge-Value $r 10 $null $shares 'owner'
if ([math]::Abs([decimal]($afterWeighted - $bridgeBase)) -gt 0.00000001d) {
    throw "Bridge does not reproduce Compare's closing value. Base $bridgeBase vs $afterWeighted."
}

$morningstarPerpetuity = Bridge-Value $r 10 $null $shares 'no excess returns'
$swsRateValue = Bridge-Value $swsRate 10 $null $shares 'owner'
$swsGrowthValue = Bridge-Value $swsRate 10 $swsGrowth $shares 'owner'
$swsCashValue = Bridge-Value $swsRate 10 $swsGrowth $shares 'last cash'
$swsSharesValue = Bridge-Value $swsRate 10 $swsGrowth $basicShares 'last cash'
$swsNoExcessValue = Bridge-Value $swsRate 10 $swsGrowth $basicShares 'last cash' 0d
$alphaRateValue = Bridge-Value $alphaRate 10 $null $shares 'owner'
$alphaYearsValue = Bridge-Value $alphaRate $alphaYears $null $shares 'owner'
$alphaGrowthValue = Bridge-Value $alphaRate $alphaYears $alphaGrowth $shares 'owner'
# Target-style cross-check. Use period 2 as the closest model earnings proxy to FY2028.
# E retains zero common recovery and contributes zero value to the weighted comparison.
$keyBancMultipleValue = $keyBancReportedMultiple * $modelOps[1].WeightedEPS * $goConcernProbability

$output = [ordered]@{
    PriorWeighted = $correctedWeighted; CompareWeighted = $afterWeighted
    WeightedEffect = $afterWeighted - $correctedWeighted
    ConditionalAuditCash = $conditionalAuditCash; AuditPVPerShare = (Audit-Effect $r)
    ClosingCases = $afterCompare; ClosingSensitivities = $afterSensitivities
    ModelOperatingComparison = $modelOps; ConditionalModelWeight = $goConcernProbability
    Consensus = $consensus
    ConsensusInputs = [ordered]@{
        IRImpliedQ427Revenue = $irRevenueQ427; IRImpliedQ427Income = $irIncomeQ427
        MSImpliedQ428Revenue = $msRevenueQ428; MSImpliedQ428Income = $msIncomeQ428
        MSFY27QuarterSumRevenue = $msRevenue27QuarterSum; MSFY27QuarterSumIncome = $msIncome27QuarterSum
    }
    Bridge = [ordered]@{
        SimplyWallStImpliedShares = $swsReportedEquity / $swsReportedValuePerShare
        Morningstar = @([pscustomobject]@{ Value = $morningstarPerpetuity; Effect = $morningstarPerpetuity - $bridgeBase })
        SimplyWallSt = @(
            [pscustomobject]@{ Value = $swsRateValue; Effect = $swsRateValue - $bridgeBase }
            [pscustomobject]@{ Value = $swsGrowthValue; Effect = $swsGrowthValue - $swsRateValue }
            [pscustomobject]@{ Value = $swsCashValue; Effect = $swsCashValue - $swsGrowthValue }
            [pscustomobject]@{ Value = $swsSharesValue; Effect = $swsSharesValue - $swsCashValue }
            [pscustomobject]@{ Value = $swsNoExcessValue; Effect = $swsNoExcessValue - $swsSharesValue }
        )
        AlphaSpread = @(
            [pscustomobject]@{ Value = $alphaRateValue; Effect = $alphaRateValue - $bridgeBase }
            [pscustomobject]@{ Value = $alphaYearsValue; Effect = $alphaYearsValue - $alphaRateValue }
            [pscustomobject]@{ Value = $alphaGrowthValue; Effect = $alphaGrowthValue - $alphaYearsValue }
        )
        KeyBanc = @([pscustomobject]@{ Value = $keyBancMultipleValue; Effect = $keyBancMultipleValue - $bridgeBase })
    }
}
if ($formatJson) { $output | ConvertTo-Json -Depth 8 -Compress } else { $output | ConvertTo-Json -Depth 8 }

