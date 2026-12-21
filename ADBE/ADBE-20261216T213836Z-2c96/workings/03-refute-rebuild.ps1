param([ValidateSet('Original','Corrected')] [string]$Stage = 'Corrected')
$ErrorActionPreference = 'Stop'

# USD billions except prices, rates and share values. Source inputs are the FY26
# 8-K and the original written scenarios. Calculations do not read model exports.
$requiredReturn = [decimal]0.0484 + [decimal]0.0462
$longGrowth = [decimal]0.0325
$shareBillions = [decimal]0.385
$reportedSales = [decimal]26.642
$operatingCashStart = [decimal]1
$cashAndShortInvestments = [decimal]4.726 + [decimal]1.221
$debtStart = [decimal]6.092
$equityReported = [decimal]12.161
$stubCash = ([decimal]2.802 - [decimal]0.050 - [decimal]2.024 - [decimal]0.106) * 19 / 91
$excess = $cashAndShortInvestments - $operatingCashStart + $stubCash
$capital = $equityReported + $debtStart - ($cashAndShortInvestments - $operatingCashStart)
$debtShare = $debtStart / $capital
$opening = @{
    AR = 2.381; PrepaidExCommission = 1.400; AP = 0.518; Accrual = 3.098
    Deferred = 7.452; TaxPayable = 0.053; OtherLiabilities = 1.627
    Equipment = 1.862; Acquired = 0.954; Commission = 0.721; DeferredTaxAsset = 1.839
    OtherAssets = 15.897 # Goodwill, right-of-use assets and other assets net of long-term commissions
}
$fullQuarter = [decimal]7.325
$pastQuarterRevenue = $fullQuarter * 19 / 98
$legacyRunoff = [decimal[]]@(0.180,0.185,0.172,0.142,0.108,0.078,0.059,0.030)
$creditRunoff = [decimal[]]@(0.065,0.055,0.045,0.025)
$seatShare = [decimal[]]@(0.90,0.86,0.88)
$ordinaryCost = [decimal[]]@(0.066,0.032,0.195,0.61)
$usagePriceGrowth = [decimal]-0.012
$caseInputs = [ordered]@{
    A = @{
        Weight=0.50; Periods=10; FreezeAfter=7; TerminalReturn=0.17
        FY27=@(11.89,8.09,7.08,0.94); NextQuarter=7.23
        AddedSeatGrowth=@(@(0.022,0.045,0.060),@(0.013,0.030,0.038),@(0.010,0.013,0.014))
        SeatYield=@(@(0.016,0.024,0.022),@(0.018,0.014,0.014),@(0.015,0.014,0.014))
        Metered=@(@(0.12,0.15,0.20),@(0.069,0.071,0.072),@(0.036,0.039,0.040))
        Hosting=@(0.003,0.008,0.006,0.007,0.007); Product=@(0.178,0.190,0.177,0.175,0.175)
        Selling=@(0.258,0.261,0.253,0.247,0.247); Administration=@(0.066,0.069,0.066,0.064,0.064)
        Capex=@(0.010,0.012,0.012,0.011,0.011); Software=@(0.003,0.005,0.005,0.004,0.004); Billing=0.98
    }
    B = @{
        Weight=0.25; Periods=20; FreezeAfter=10; TerminalReturn=0.20
        FY27=@(12.02,8.14,7.16,0.92); NextQuarter=7.40
        AddedSeatGrowth=@(@(0.045,0.058,0.067),@(0.031,0.038,0.045),@(0.014,0.016,0.019))
        SeatYield=@(@(0.022,0.021,0.023),@(0.018,0.017,0.016),@(0.013,0.013,0.013))
        Metered=@(@(0.49,0.23,0.37),@(0.177,0.117,0.167),@(0.041,0.041,0.048))
        Hosting=@(0.004,0.015,0.014,0.013,0.012); Product=@(0.182,0.210,0.203,0.183,0.176)
        Selling=@(0.254,0.270,0.257,0.236,0.230); Administration=@(0.066,0.067,0.062,0.060,0.060)
        Capex=@(0.011,0.017,0.019,0.016,0.014); Software=@(0.004,0.009,0.010,0.007,0.006); Billing=0.90
    }
    C = @{
        Weight=0.25; Periods=10; FreezeAfter=7; TerminalReturn=0
        FY27=@(11.39,7.94,6.91,0.82); NextQuarter=6.89
        AddedSeatGrowth=@(@(-0.060,0.031,0.025),@(-0.020,0.027,0.032),@(0.000,0.015,0.017))
        SeatYield=@(@(-0.019,0.010,0.011),@(0.002,0.014,0.010),@(0.005,0.011,0.012))
        Metered=@(@(-0.07,0.087,0.10),@(0.048,0.058,0.066),@(0.033,0.036,0.039))
        Hosting=@(0.007,0.020,0.017,0.015,0.015); Product=@(0.181,0.210,0.198,0.187,0.187)
        Selling=@(0.265,0.310,0.290,0.276,0.276); Administration=@(0.072,0.080,0.077,0.072,0.072)
        Capex=@(0.010,0.011,0.010,0.009,0.009); Software=@(0.003,0.004,0.003,0.003,0.003); Billing=0.85
    }
}

function Sum-Decimal($entries) {
    [decimal]$total = 0
    foreach ($entry in $entries) { $total += [decimal]$entry }
    $total
}

function At-Year([int]$year, [int[]]$dates, $levels) {
    for ($index = 1; $index -lt $dates.Count; $index++) {
        if ($year -le $dates[$index]) {
            $weight = [decimal]($year - $dates[$index-1]) / ($dates[$index] - $dates[$index-1])
            return ((1-$weight)*[decimal]$levels[$index-1] + $weight*[decimal]$levels[$index])
        }
    }
    [decimal]$levels[-1]
}

function Calculate([string]$id, [decimal]$r, [decimal]$funding, [switch]$freeze) {
    $case = $caseInputs[$id]
    $openingRevenue = Sum-Decimal $case.FY27
    $stubShift = [decimal]$case.NextQuarter * 13 / 91 - $pastQuarterRevenue
    $seatSales = [decimal[]]@(0,0,0)
    $meteredSales = [decimal[]]@(0,0,0)
    [decimal]$cash = $operatingCashStart
    [decimal]$equipment = $opening.Equipment
    [decimal]$acquired = $opening.Acquired
    [decimal]$commission = $opening.Commission
    [decimal]$software = 0
    [decimal]$taxAsset = $opening.DeferredTaxAsset
    [decimal]$debt = $debtStart
    [decimal]$bookEquity = $capital - $debt
    [decimal]$lastTradeWorkingCapital = [decimal]$opening.AR + [decimal]$opening.PrepaidExCommission - [decimal]$opening.AP - [decimal]$opening.Accrual - [decimal]$opening.Deferred - [decimal]$opening.TaxPayable
    [decimal]$discountMultiple = 1
    [decimal]$cashPresentValue = 0
    [decimal]$minSoftware = 0
    [decimal]$maxDifference = 0
    $report = [System.Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le $case.Periods; $year++) {
        $demand = switch ($year) { 4 {[decimal]0.97}; 5 {[decimal]0.92}; 6 {[decimal]0.975}; default {[decimal]1} }
        $segments = [decimal[]]@(0,0,0,0)
        for ($s=0; $s -lt 3; $s++) {
            if ($year -eq 1) {
                $periodSales = [decimal]$case.FY27[$s] * (1+$stubShift/$openingRevenue)
                $seatSales[$s] = $periodSales*$seatShare[$s]
                $meteredSales[$s] = $periodSales-$seatSales[$s]
            } else {
                $seats = At-Year $year @(2,10,20) @($case.AddedSeatGrowth[0][$s],$case.AddedSeatGrowth[1][$s],$case.AddedSeatGrowth[2][$s])
                $yield = At-Year $year @(2,10,20) @($case.SeatYield[0][$s],$case.SeatYield[1][$s],$case.SeatYield[2][$s])
                $metered = At-Year $year @(2,10,20) @($case.Metered[0][$s],$case.Metered[1][$s],$case.Metered[2][$s])
                $seatSales[$s] *= (1+$seats)*(1+$yield)
                if ($Stage -eq 'Original') {
                    $meteredSales[$s] *= (1+$metered-$usagePriceGrowth)*(1+$usagePriceGrowth)
                } else {
                    $meteredSales[$s] *= 1+$metered
                }
            }
            $segments[$s] = ($seatSales[$s]+$meteredSales[$s])*$demand
        }
        $segments[3] = [decimal]$case.FY27[3] * (1+$stubShift/$openingRevenue) *
            ([decimal]0.43*(1-[decimal]0.025*($year-1)) + [decimal]0.57*(1+[decimal]0.037*($year-1))) * $demand
        $sales = Sum-Decimal $segments
        $salesScale = $sales/$reportedSales
        $wantedCash = $operatingCashStart*$salesScale
        $ar = [decimal]$opening.AR*$salesScale
        $prepaid = [decimal]$opening.PrepaidExCommission*$salesScale
        $ap = [decimal]$opening.AP*$salesScale
        $accrual = [decimal]$opening.Accrual*$salesScale
        $deferred = [decimal]$opening.Deferred*$salesScale*(At-Year $year @(1,4,10,20) @(1,0.99,$case.Billing,$case.Billing))
        $taxDue = [decimal]$opening.TaxPayable
        $tradeWorkingCapital = $ar+$prepaid-$ap-$accrual-$deferred-$taxDue
        $newCommission = [decimal]0.29*([decimal]0.68*$segments[2]/[decimal]6.39+[decimal]0.32*$segments[0]/[decimal]11.89)
        $amortCommission = [decimal]0.38*$commission+[decimal]0.04*$newCommission
        $depEquipment = [decimal]0.132*$equipment
        $amortAcquired = if ($year -le $legacyRunoff.Count) { $legacyRunoff[$year-1] } else { [decimal]0 }
        $stepDates = @(1,5,10,15,20)
        $newSoftware = $sales*(At-Year $year $stepDates $case.Software)
        $amortSoftware = [decimal]0.22*$software+[decimal]0.07*$newSoftware
        $capex = $sales*(At-Year $year $stepDates $case.Capex)
        $da = $depEquipment+$amortAcquired+$amortCommission+$amortSoftware
        [decimal]$direct = 0
        for ($s=0; $s -lt 4; $s++) { $direct += $segments[$s]*$ordinaryCost[$s] }
        $workloadAboveBase = [math]::Max([decimal]0,(Sum-Decimal $meteredSales)*$demand-[decimal]2.95*$salesScale)
        $direct += $sales*(At-Year $year $stepDates $case.Hosting)+[decimal]0.34*[decimal]0.52*$workloadAboveBase
        $rd = $sales*((At-Year $year $stepDates $case.Product)+[decimal]0.004*($year-1)/($case.Periods-1))
        $selling = $sales*(At-Year $year $stepDates $case.Selling)
        $admin = $sales*(At-Year $year $stepDates $case.Administration)
        $slack = [decimal]0.29*($sales/$demand-$sales)
        $ebit = $sales-$direct-$rd-$selling-$admin-$slack-$da
        if ($freeze -and $year -gt $case.FreezeAfter) {
            $tradeWorkingCapital = $freezeBase.WC*$sales
            $deferred = $ar+$prepaid-$ap-$accrual-$taxDue-$tradeWorkingCapital
            $capex = $freezeBase.Capex*$sales
            $newDA = $freezeBase.DA*$sales
            $proportion = $newDA/$da
            $depEquipment *= $proportion
            $amortAcquired = [math]::Min($acquired,$amortAcquired*$proportion)
            $amortCommission *= $proportion
            $amortSoftware = $newDA-$depEquipment-$amortAcquired-$amortCommission
            $da = $newDA
            $ebit = $freezeBase.Margin*$sales
        }
        if ($year -eq $case.FreezeAfter) {
            $freezeBase = @{WC=$tradeWorkingCapital/$sales; Capex=$capex/$sales; DA=$da/$sales; Margin=$ebit/$sales}
        }
        $interest = $debt*(At-Year $year @(1,5) @(0.043,0.054))
        $tax = ($ebit-$interest)*(At-Year $year @(1,5) @(0.205,0.211))
        $netIncome = $ebit-$interest-$tax
        $credit = if ($year -le $creditRunoff.Count) { $creditRunoff[$year-1] } else { [decimal]0 }
        $wci = $tradeWorkingCapital-$lastTradeWorkingCapital+$wantedCash-$cash
        $otherReinvestment = $newCommission+$newSoftware-$credit
        $netReinvestment = $capex+$wci+$otherReinvestment-$da
        $netDebt = [math]::Max(-$debt,$funding*$netReinvestment)
        $owner = $netIncome-$netReinvestment+$netDebt
        $discountMultiple *= 1+$r
        $pv = $owner/$discountMultiple
        $cashPresentValue += $pv

        $cash = $wantedCash
        $lastTradeWorkingCapital = $tradeWorkingCapital
        $equipment += $capex-$depEquipment
        $acquired -= $amortAcquired
        $commission += $newCommission-$amortCommission
        $software += $newSoftware-$amortSoftware
        $taxAsset -= $credit
        $debt += $netDebt
        $bookEquity += $netIncome-$owner
        $assets = $cash+$ar+$prepaid+$equipment+$acquired+$commission+$software+$taxAsset+[decimal]$opening.OtherAssets
        $liabilities = $ap+$accrual+$deferred+$taxDue+[decimal]$opening.OtherLiabilities
        $maxDifference = [math]::Max($maxDifference,[math]::Abs($assets-$liabilities-$debt-$bookEquity))
        $minSoftware = [math]::Min($minSoftware,$software)
        $report.Add([pscustomobject][ordered]@{
            ID=$id; Period=$year; Creative=$segments[0]; Productivity=$segments[1]; CXO=$segments[2]; Other=$segments[3]
            Revenue=$sales; Direct=$direct; RD=$rd; Selling=$selling; GA=$admin; CycleExpense=$slack; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$tax; CashTax=$tax-$credit; NI=$netIncome; DA=$da; Capex=$capex; WCI=$wci; OtherInvestment=$otherReinvestment
            Borrowing=$netDebt; Owner=$owner; PV=$pv; Cash=$cash; AR=$ar; Prepaid=$prepaid; PPE=$equipment; Commission=$commission
            Acquired=$acquired; Software=$software; DTA=$taxAsset; OperatingAssets=$assets; AP=$ap; Accrual=$accrual; DeferredRevenue=$deferred
            OperatingLiabilities=$liabilities; Debt=$debt; Equity=$bookEquity
        })
    }
    $returnOnNewCapital = if ($id -eq 'C') { $r } else { [decimal]$case.TerminalReturn }
    $terminalEBIT = $ebit*(1+$longGrowth)
    $terminalNOPAT = $terminalEBIT*(1-[decimal]0.211)
    $terminalInterest = $debt*[decimal]0.054
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-[decimal]0.211)
    $terminalInvestment = $terminalNOPAT*$longGrowth/$returnOnNewCapital
    $terminalBorrowing = $funding*$terminalInvestment
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrowing
    $terminal = $terminalOwner/($r-$longGrowth)
    $pvTerminal = $terminal/$discountMultiple
    $raw = ($cashPresentValue+$pvTerminal+$excess)/$shareBillions
    if ($maxDifference -gt [decimal]0.000000001) { throw "Operating balance mismatch: $id $maxDifference" }
    [pscustomobject][ordered]@{
        ID=$id; Probability=[decimal]$case.Weight; Value=[math]::Max([decimal]0,$raw); Raw=$raw
        ExplicitPV=$cashPresentValue; TerminalPV=$pvTerminal; Excess=$excess; R=$returnOnNewCapital; TerminalRevenue=$sales*(1+$longGrowth)
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner
        TerminalValue=$terminal; MinSoftware=$minSoftware; BalanceError=$maxDifference; Rows=$report
    }
}

if ([decimal]121/([decimal]1.10*[decimal]1.10) -ne 100) { throw 'Discount arithmetic unit check failed' }
$baseRuns = @(foreach ($id in $caseInputs.Keys) { Calculate $id $requiredReturn $debtShare })
$sensitivity = foreach ($id in $caseInputs.Keys) {
    $frozen = Calculate $id $requiredReturn $debtShare -freeze
    [pscustomobject][ordered]@{
        ID=$id; LowerRate=(Calculate $id ($requiredReturn-[decimal]0.01) $debtShare).Value
        HigherRate=(Calculate $id ($requiredReturn+[decimal]0.01) $debtShare).Value
        NoNewDebt=(Calculate $id $requiredReturn 0).Value; Frozen=$frozen.Value; FrozenMinSoftware=$frozen.MinSoftware
    }
}
if ([math]::Abs((Sum-Decimal ($baseRuns.Probability))-1) -gt [decimal]0.000000001) { throw 'Probability sum' }
$weightValue = Sum-Decimal ($baseRuns | ForEach-Object { $_.Probability*$_.Value })
$weightPrinted = Sum-Decimal ($baseRuns | ForEach-Object { $_.Probability*[math]::Round($_.Value,2) })
"Stage=$Stage r=$requiredReturn shares=$shareBillions L=$debtShare excess=$excess weighted=$weightValue weighted from printed=$([math]::Round($weightPrinted,2))"
$baseRuns | Select-Object ID,Value,ExplicitPV,TerminalPV,TerminalNOPAT,TerminalInvestment,BalanceError | Format-Table
$sensitivity | Format-Table
$baseRuns | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation "03-refute-values-$Stage.csv"
$baseRuns | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation "03-refute-schedules-$Stage.csv"
$sensitivity | Export-Csv -NoTypeInformation "03-refute-sensitivities-$Stage.csv"

