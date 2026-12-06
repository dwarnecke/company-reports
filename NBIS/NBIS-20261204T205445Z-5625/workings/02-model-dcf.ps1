param([ValidateSet('All','Schedules','Tests')] [string]$Mode = 'All')
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Confirm the decimal discount calculation before building any cases.
$known = [decimal]100
foreach ($period in 1..2) {
    $known = $known / [decimal]1.10
}
if ([decimal]::Round($known, 2) -ne [decimal]82.64) { throw 'Decimal discount test failed' }

function New-Inputs {
    @{
        BuildCost = [decimal]1; MaturePrice = [decimal]1; LateLoad = [decimal]1
        Advances = [decimal]1; GpuLife = $baseGpuLife; Refinance = [decimal]0
        OperatingCost = [decimal]1; Growth = $terminalGrowth; Assets = $investmentRealizable
        TaxRate = $taxRate; MoatReturn = $peerMoatReturn; StubBorrowing = $stubBorrowing
        ExitRecovery = [decimal]1; TaxLossPool = $openingNol
        OperatingReserve = $minimumCash; TroughPriceDrop = [decimal]0.483
    }
}

function Get-Opening($Inputs) {
    $debt = $latestDebt + $otherShortDebt + $avrideSafe
    $latestCapital = $latestEquity + $debt - ($latestCash - $Inputs.OperatingReserve) - $investmentBook
    $cash = $latestCash + $stubUnderlyingCfo + $stubAdvances + $Inputs.StubBorrowing - $stubCapex
    $stubNetInvestment = $stubCapex + $stubAfterTaxIncome - $stubUnderlyingCfo - $stubAdvances
    $capital = $latestCapital + $stubNetInvestment
    $property = $latestPpe + $stubCapex - $stubDandA
    $trade = [decimal]4.70 + $stubAfterTaxIncome + $stubDandA - $stubUnderlyingCfo
    $advance = $latestDeferred + $stubAdvances
    @{
        L = $debt / $latestCapital; LatestCapital = $latestCapital
        OpeningCapital = $capital; OpeningDebt = $debt + $Inputs.StubBorrowing
        Property = $property; Trade = $trade; Advances = $advance
        Other = $capital - $property - $trade + $advance
        Cash = $cash; Extra = $cash - $Inputs.OperatingReserve + $Inputs.Assets + $optionProceeds
    }
}

function Get-CohortDepreciation([decimal]$Cost, [decimal]$Life, [int]$Age) {
    # Current-year fraction plus each subsequent full year until the asset is fully depreciated.
    if ($Age -eq 0) { return $Cost * $placementFirstWeight / $Life }
    $remaining = $Life - ($Age - 1) - $placementFirstWeight
    $weight = [math]::Min([decimal]1, [math]::Max([decimal]0, $remaining))
    return $Cost * $weight / $Life
}

function Get-CaseValue($Id, $Inputs, [decimal]$Rate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $case = $cases[$Id]
    $opening = Get-Opening $Inputs
    $debtShare = $opening.L
    if ($NoBorrow) { $debtShare = [decimal]0 }
    $debt = $opening.OpeningDebt
    $property = $opening.Property
    $trade = $opening.Trade
    $advances = $opening.Advances
    $other = $opening.Other
    $equity = $opening.OpeningCapital - $debt
    $nol = $Inputs.TaxLossPool
    $discount = [decimal]1
    $presentValue = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $gpuCohorts = [System.Collections.Generic.List[decimal]]::new()
    $siteCohorts = [System.Collections.Generic.List[decimal]]::new()
    $retiredDaAdjustment = [decimal]0
    $soldDaAdjustment = [decimal]0
    $priorRevenue = [decimal]0
    $costOfDebt = $case.Interest + $Inputs.Refinance

    for ($i = 0; $i -lt $case.Dedicated.Count; $i++) {
        $year = $i + 1
        $lateWeight = [math]::Min([decimal]1, [math]::Max([decimal]0, ($year - 3) / [decimal]5))
        $loadScale = 1 + $lateWeight * ($Inputs.LateLoad - 1)
        $priceScale = 1 + $lateWeight * ($Inputs.MaturePrice - 1)
        $dedicatedGw = $case.Dedicated[$i] * $loadScale
        $merchantGw = $case.Open[$i] * $loadScale
        $dedicated = $dedicatedGw * $case.Contract[$i] * $priceScale
        $merchantRate = $case.Merchant[$i]
        if ($year -eq 4) { $merchantRate *= (1 - $Inputs.TroughPriceDrop) / [decimal]0.517 }
        $merchant = $merchantGw * $occupancy[$i] * $merchantRate * $priceScale
        $inference = $case.Tokens[$i] * $loadScale * $inferencePrice[$i] * $priceScale
        $cloud = $dedicated + $merchant + $inference
        $avride = $case.AvrideMiles[$i] * $avrideDollarPerMile / [decimal]1000
        $tripleTen = $tripleTenStarts[$i] * $tuition / [decimal]1000
        $revenue = $cloud + $avride + $tripleTen
        $power = ($dedicatedGw + $merchantGw * $occupancy[$i]) * $effectivePowerCost
        $site = ($dedicatedGw + $merchantGw) * $case.SiteCash
        $network = $cloud * $case.NetCost + $inference * $tokenCostShare
        $cashPayroll = $cloud * $case.CorePayroll + $case.FixedCloud
        $cashGna = [decimal]0.29 + $cloud * [decimal]0.045
        $saleProceeds = [decimal]0
        if ($null -ne $case.AssetSales) {
            $saleProceeds = $case.AssetSales[$i] * $Inputs.ExitRecovery
            $exitProgress = [math]::Min([decimal]1, [math]::Max([decimal]0, ($year - 3) / [decimal]5))
            $site -= ($dedicatedGw + $merchantGw) * $case.SiteSavings * $exitProgress
            $cashGna -= $case.OverheadSavings * $exitProgress
        }
        $sbc = [decimal]0.12 + $cloud * [decimal]0.036
        $cloudCashCosts = ($power + $site + $network + $cashPayroll + $cashGna) * $Inputs.OperatingCost
        $avrideCosts = [math]::Max([decimal]0.077, [decimal]0.155 - [decimal]0.009 * $i) + $avride * [decimal]0.72
        $tripleTenCosts = [decimal]0.017 + $tripleTen * [decimal]0.77
        $exitCashCost = [decimal]0
        if ($null -ne $case.Retire) { $exitCashCost = $case.Retire[$i] * [decimal]0.045 }
        $cashCosts = $cloudCashCosts + $avrideCosts + $tripleTenCosts + $exitCashCost
        $capex = (($case.BuildGW[$i] * $poweredBuildCost[$i] + $case.RefreshGW[$i] * $refreshCost[$i]) *
            $loadScale * $Inputs.BuildCost) + [decimal]0.045 + $avride * [decimal]0.19
        $otherInvestment = $case.OtherInvestment * (1 + [decimal]0.025 * $i)
        $gpuCohorts.Add($capex * $gpuCapexShare)
        $siteCohorts.Add($capex * (1 - $gpuCapexShare))
        $da = $case.LegacyDA[$i]
        for ($cohort = 0; $cohort -le $i; $cohort++) {
            $da += Get-CohortDepreciation $gpuCohorts[$cohort] $Inputs.GpuLife ($i - $cohort)
            $da += Get-CohortDepreciation $siteCohorts[$cohort] $siteLife ($i - $cohort)
        }
        if ($null -ne $case.Retire) {
            # Retirements accelerate the removal of earlier book assets. Later D&A falls.
            $remainingFleetDA = ($dedicatedGw + $merchantGw * $occupancy[$i]) * $case.DAPerSurvivingGw
            $da = [math]::Max($remainingFleetDA, $da - $retiredDaAdjustment - $soldDaAdjustment)
            $retiredDaAdjustment = $retiredDaAdjustment * [decimal]0.82 + $case.Retire[$i] / [decimal]4
            $soldDaAdjustment = $soldDaAdjustment * [decimal]0.94 + $saleProceeds / [decimal]8
        }
        $impairment = [decimal]0
        if ($null -ne $case.Retire) { $impairment = $case.Retire[$i] }
        $tradeEnd = $revenue * $tradeNwcRate[$i]
        $advanceEnd = $case.AdvanceBalance[$i] * $Inputs.Advances
        $ebit = $revenue - $cashCosts - $sbc - $da
        if ($HoldRatios -and $year -gt $preFadeYear) {
            $basis = $rows[$preFadeYear - 1]
            $ebit = $basis.Margin * $revenue
            $da = $basis.DA / $basis.Revenue * $revenue
            $capex = $basis.Capex / $basis.Revenue * $revenue
            $tradeEnd = $basis.Trade / $basis.Revenue * $revenue
            $advanceEnd = $basis.Advances / $basis.Revenue * $revenue
            $cashCosts = $revenue - $sbc - $da - $ebit
        }
        $margin = $ebit / $revenue
        $working = ($tradeEnd - $advanceEnd) - ($trade - $advances)
        $netInvestment = $capex - $da + $working + $otherInvestment - $saleProceeds - $impairment
        # Financial policy follows cash net investment. Noncash write-offs do not consume credit.
        $borrowing = [decimal]0
        if (-not $NoBorrow) {
            # Secured disposition proceeds repay debt up to the balance outstanding.
            $borrowing = [math]::Max(-$debt, $debtShare * ($netInvestment + $impairment + $saleProceeds) - $saleProceeds)
        }
        $fundingMix = [math]::Min([decimal]1, $year / [decimal]4)
        $interest = $debt * ($initialDebtCost + ($case.Interest - $initialDebtCost) * $fundingMix + $Inputs.Refinance)
        $ebt = $ebit - $interest
        # Partial SBC deduction and jurisdictional limits. No deduction assumed on impairments.
        $taxBase = $ebt + $sbc * [decimal]0.20
        $cashTax = [decimal]0
        if ($taxBase -gt 0) {
            $nolUsed = [math]::Min($nol, $taxBase * $taxableIncomeOffsetLimit)
            $cashTax = ($taxBase - $nolUsed) * $Inputs.TaxRate
            $nol -= $nolUsed
        } else {
            $nol += -$taxBase * $lossCreditShare
        }
        # No minority charge during losses. Profitable Avride residual is shared only when earned.
        $minority = (1 - $avrideParentEconomicShare) * [math]::Max([decimal]0, $avride - $avrideCosts)
        $income = $ebt - $cashTax - $minority
        $owner = $income - ($netInvestment + $impairment) + $borrowing
        $property += $capex - $da - $impairment - $saleProceeds
        $other += $otherInvestment
        $debt += $borrowing
        $equity += $income - $impairment - $owner
        $trade = $tradeEnd
        $advances = $advanceEnd
        $balance = $property + $other + $trade - $advances
        $balanceDifference = [decimal]::Round(($balance - ($debt + $equity)), 8)
        if ($balanceDifference -ne 0) {
            throw ("Balance sheet failed for case {0} period {1}: capital {2}, debt {3}, equity {4}, capex {5}, D&A {6}, working {7}, other {8}, borrowing {9}, income {10}, owner {11}" -f $Id, $year, $balance, $debt, $equity, $capex, $da, $working, $otherInvestment, $borrowing, $income, $owner)
        }
        $growth = [decimal]0
        if ($priorRevenue -gt 0) { $growth = $revenue / $priorRevenue - 1 }
        $priorRevenue = $revenue
        $discount = $discount * (1 + $Rate)
        $presentValue += $owner / $discount
        $rows.Add([pscustomobject]@{
            Year = $year; Dedicated = $dedicated; Merchant = $merchant; Inference = $inference
            Avride = $avride; TripleTen = $tripleTen; Revenue = $revenue; Growth = $growth
            Power = $power * $Inputs.OperatingCost; Site = $site * $Inputs.OperatingCost
            Network = $network * $Inputs.OperatingCost; Payroll = $cashPayroll * $Inputs.OperatingCost
            OtherCost = $cashCosts - ($power + $site + $network + $cashPayroll) * $Inputs.OperatingCost
            CashCosts = $cashCosts; DA = $da; SBC = $sbc; EBIT = $ebit; Margin = $margin
            Interest = $interest; Tax = $cashTax; Minority = $minority; Income = $income
            Capex = $capex; NetWorking = $working; OtherInvestment = $otherInvestment - $saleProceeds; Proceeds = $saleProceeds
            Impairment = $impairment; Borrow = $borrowing; FCFE = $owner; PV = $owner / $discount
            Property = $property; OtherAsset = $other; Trade = $trade; Advances = $advances
            IC = $balance; Debt = $debt; Equity = $equity; NOL = $nol
        })
    }
    $last = $rows[$rows.Count - 1]
    $growthFactor = 1 + $Inputs.Growth
    $terminalReturn = $Rate
    if ($Id -eq 'A') { $terminalReturn = $Inputs.MoatReturn }
    $terminalEbit = $last.EBIT * $growthFactor
    $terminalInterest = $debt * $costOfDebt
    $terminalTax = [math]::Max([decimal]0, $terminalEbit - $terminalInterest + $last.SBC * $growthFactor * [decimal]0.20) * $Inputs.TaxRate
    $terminalIncome = $terminalEbit - $terminalInterest - $terminalTax - $last.Minority * $growthFactor
    $nopat = $terminalEbit - [math]::Max([decimal]0, $terminalEbit + $last.SBC * $growthFactor * [decimal]0.20) * $Inputs.TaxRate
    $terminalInvestment = $Inputs.Growth / $terminalReturn * $nopat
    $terminalBorrow = $debtShare * $terminalInvestment
    $terminalFlow = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFlow / ($Rate - $Inputs.Growth)
    $pvTerminal = $terminalValue / $discount
    $unfloored = ($presentValue + $pvTerminal + $opening.Extra) / $shares
    [pscustomobject]@{
        ID = $Id; Rows = $rows.ToArray(); Opening = $opening
        PV = $presentValue; PVTerminal = $pvTerminal; EquityPV = $unfloored * $shares
        Unfloored = $unfloored; Value = [math]::Max([decimal]0, $unfloored)
        R = $terminalReturn; TerminalIncome = $terminalIncome; TerminalEBIT = $terminalEbit
        TerminalInterest = $terminalInterest; TerminalTax = $terminalTax; TerminalNOPAT = $nopat
        TerminalInvestment = $terminalInvestment; TerminalBorrow = $terminalBorrow
        TerminalFlow = $terminalFlow; TerminalValue = $terminalValue; TerminalReinvest = $Inputs.Growth / $terminalReturn
    }
}

function Get-WeightedValue($Inputs, [decimal]$Rate) {
    [decimal]$value = 0
    foreach ($id in $cases.Keys) {
        $result = Get-CaseValue $id $Inputs $Rate $false $false
        $value += $result.Value * $cases[$id].P
    }
    return $value
}

$base = New-Inputs
$rate = $treasuryRate + $riskPremium
$opening = Get-Opening $base
$probability = $defaultProbability
foreach ($id in $cases.Keys) { $probability += $cases[$id].P }
if ($probability -ne 1) { throw 'Probabilities must sum to one' }
'r {0:P2} | g {1:P2} | L {2:P5} | latest IC {3:N4} | opening IC {4:N4} | opening cash {5:N4} | opening debt {6:N4} | excess assets/proceeds {7:N4}' -f $rate, $base.Growth, $opening.L, $opening.LatestCapital, $opening.OpeningCapital, $opening.Cash, $opening.OpeningDebt, $opening.Extra
'Opening property {0:N4} | trade NWC {1:N4} | advances {2:N4} | other net op assets {3:N4} | opening common book capital {4:N4}' -f $opening.Property, $opening.Trade, $opening.Advances, $opening.Other, ($opening.OpeningCapital - $opening.OpeningDebt)

if ($Mode -ne 'Tests') {
    foreach ($id in $cases.Keys) {
        $v = Get-CaseValue $id $base $rate $false $false
        ''
        '### {0} â€” {1}' -f $id, $cases[$id].Name
        '| P | Dedicated | Merchant | Inference | Avride | TripleTen | Sales | Growth | Cash costs | D&A | SBC | EBIT | Margin | Interest | Tax | Minority | Net income |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $v.Rows) {
            '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N3} | {5:N3} | {6:N2} | {7:P1} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:P1} | {13:N2} | {14:N2} | {15:N3} | {16:N2} |' -f $row.Year, $row.Dedicated, $row.Merchant, $row.Inference, $row.Avride, $row.TripleTen, $row.Revenue, $row.Growth, $row.CashCosts, $row.DA, $row.SBC, $row.EBIT, $row.Margin, $row.Interest, $row.Tax, $row.Minority, $row.Income
        }
        ''
        '| P | Power | Site | Network | Cloud payroll | Other cash costs |'
        '|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $v.Rows) {
            '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} |' -f $row.Year, $row.Power, $row.Site, $row.Network, $row.Payroll, $row.OtherCost
        }
        ''
        '| P | Capex | Change NWC | Other reinv. | Write-offs | Net borrowing | FCFE | PV FCFE | Fixed assets | Trade net | Advances | Other op. | IC | Debt | Equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $v.Rows) {
            '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} |' -f $row.Year, $row.Capex, $row.NetWorking, $row.OtherInvestment, $row.Impairment, $row.Borrow, $row.FCFE, $row.PV, $row.Property, $row.Trade, $row.Advances, $row.OtherAsset, $row.IC, $row.Debt, $row.Equity
        }
        'Terminal EBIT {0:N3} | interest {1:N3} | tax {2:N3} | NI {3:N3} | NOPAT {4:N3} | reinvestment {5:N3} | borrowing {6:N3} | FCFE {7:N3} | TV {8:N3} | PV TV {9:N3} | PV explicit {10:N3} | unfloored/share {11:N3} | floored/share {12:N3} | R {13:P2} | retention {14:P2}' -f $v.TerminalEBIT, $v.TerminalInterest, $v.TerminalTax, $v.TerminalIncome, $v.TerminalNOPAT, $v.TerminalInvestment, $v.TerminalBorrow, $v.TerminalFlow, $v.TerminalValue, $v.PVTerminal, $v.PV, $v.Unfloored, $v.Value, $v.R, $v.TerminalReinvest
        $low = Get-CaseValue $id $base ($rate - [decimal]0.01) $false $false
        $high = Get-CaseValue $id $base ($rate + [decimal]0.01) $false $false
        $noDebt = Get-CaseValue $id $base $rate $true $false
        $flat = Get-CaseValue $id $base $rate $false $true
        'Sensitivities floored (raw) -100: {0:N2} ({1:N2}) | +100: {2:N2} ({3:N2}) | No borrowing: {4:N2} ({5:N2}) | Pre-fade: {6:N2} ({7:N2})' -f $low.Value, $low.Unfloored, $high.Value, $high.Unfloored, $noDebt.Value, $noDebt.Unfloored, $flat.Value, $flat.Unfloored
    }
}
''
'Weighted value: {0:N4}' -f (Get-WeightedValue $base $rate)
if ($Mode -ne 'Schedules') {
    $testResults = foreach ($test in $ranges.Keys) {
        $lower = New-Inputs
        $upper = New-Inputs
        $lower[$test] = $ranges[$test][0]
        $upper[$test] = $ranges[$test][1]
        $vl = Get-WeightedValue $lower $rate
        $vu = Get-WeightedValue $upper $rate
        [pscustomobject]@{ Test = $test; Low = $lower[$test]; High = $upper[$test]; ValueLow = $vl; ValueHigh = $vu; Spread = [math]::Abs($vu - $vl) }
    }
    foreach ($test in ($testResults | Sort-Object Spread -Descending)) {
        '{0} | {1:N4} | {2:N4} | {3:N4} | {4:N4} | {5:N4}' -f $test.Test, $test.Low, $test.High, $test.ValueLow, $test.ValueHigh, $test.Spread
    }
}



