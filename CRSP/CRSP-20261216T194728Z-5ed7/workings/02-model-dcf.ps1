param([string]$Assumption, [decimal]$AssumedValue, [switch]$ExportSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$baseRate = $treasury + $erp
$debtShare = $reportedDebt / ($reportedDebt + $reportedEquity)
$standardValues = @{}
foreach ($entry in $assumptions.GetEnumerator()) { $standardValues[$entry.Key] = [decimal]$entry.Value[0] }

# Check integer-year discounting with exact decimal arithmetic before using it.
$check = [decimal]1
foreach ($year in 1..2) { $check *= [decimal]1.10 }
if ($check -ne [decimal]1.21 -or ([decimal]121 / $check) -ne 100) {
    throw 'Discount factor test failed.'
}

function Get-Start([hashtable]$v) {
    $past = [decimal]77 / 92
    $future = [decimal]15 / 92
    $next = [decimal]350 / 365
    $q4Sales = [decimal]$q4.GlobalCasgevy * $distributionShares.Heme
    $q4Variable = $q4Sales / $q4.NetPrice * $q4.GlobalUnitCost
    $q4Ebit = $q4Sales + $q4.Grants - $q4Variable - $q4.HemeFixed - $q4.Rd - $q4.Ga
    # The next scheduled coupon after September is in March. Pre-valuation cash uses payments.
    $q4Net = $q4Ebit - $q4.CashTax + $q4.InvestmentsIncome
    $q4CashBeforeSirius = $q4Net + $q4.Sbc + $q4.Dna - $q4.Capex - $q4.WcInvestment - $q4.LeaseNetInvestment
    # Sirius is a booked September liability modeled paid by Dec 16, not a prospective expense.
    $valueDateLiquid = $reportedLiquid + $past * $q4CashBeforeSirius - $q4.SiriusPayment
    $leaseRunoff = [decimal]4 * $past
    return @{
        Liquid=$valueDateLiquid; Excess=$valueDateLiquid - $v.MinCash - $trappedCash + $v.PrivateAssetValue
        WcAssets=$openingWcAssets
        WcLiab=$openingWcLiab - $q4.SiriusPayment - $q4.WcInvestment * $past
        Ppe=$openingPpe + ($q4.Capex - $q4.Dna)*$past
        Rou=$openingRou - $leaseRunoff + $q4.LeaseNetInvestment * $past
        RentLiab=$openingRentLiab - $leaseRunoff
        Cash=$v.MinCash; Past=$past; Future=$future; Next=$next
        Q4Sales=$q4Sales; Q4Variable=$q4Variable; Q4Ebit=$q4Ebit; Q4CashBeforeSirius=$q4CashBeforeSirius
    }
}

function New-TaxLedger {
    # Federal and Zug loss balances overlap. Equal remaining year buckets are a fallback for undisclosed vintages.
    $credits = @{
        Research=[decimal]$jurisdiction.FederalResearchCredit
        Orphan=[decimal]$jurisdiction.FederalOrphanCredit
        State=[decimal]$jurisdiction.StateCredit
        StateNol=[decimal]$jurisdiction.StateNol
        Losses=[System.Collections.Generic.List[object]]::new()
    }
    foreach ($expiry in 2027..2032) {
        $credits.Losses.Add(@{ Expiry=$expiry; Amount=$jurisdiction.OverlapSwissNol / 6 })
    }
    $credits.Losses.Add(@{ Expiry=2033; Amount=[decimal]220 })
    return $credits
}

function Get-CashTax([decimal]$pretax, [int]$year, [hashtable]$ledger, [hashtable]$v, [decimal]$swissRate) {
    $swissIncome = $pretax * $v.SwissFraction
    $usIncome = [decimal]0
    $swissTax = [decimal]0
    if ($pretax -gt 0) {
        $usIncome = $pretax - $swissIncome
        foreach ($bucket in $ledger.Losses) {
            if ($bucket.Expiry -ge $year -and $swissIncome -gt 0) {
                $used = [math]::Min($swissIncome, [decimal]$bucket.Amount)
                $bucket.Amount -= $used
                $swissIncome -= $used
            }
        }
        $swissTax = $swissIncome * $swissRate
    }
    if ($swissIncome -lt 0) {
        $ledger.Losses.Add(@{ Expiry=$year+7; Amount=-$swissIncome })
    }
    $federalTax = $usIncome * $jurisdiction.FederalRate
    if ($year -le 2040) {
        $orphanUsed = [math]::Min([decimal]$ledger.Orphan, $federalTax * $jurisdiction.FederalCreditUtilization)
        $ledger.Orphan -= $orphanUsed
    } else { $orphanUsed = [decimal]0 }
    if ($year -le 2041) {
        $researchUsed = [math]::Min([decimal]$ledger.Research, $federalTax * $jurisdiction.FederalCreditUtilization - $orphanUsed)
        $ledger.Research -= $researchUsed
    } else { $researchUsed = [decimal]0 }

    $stateNolUsed = [math]::Min([decimal]$ledger.StateNol, $usIncome)
    $ledger.StateNol -= $stateNolUsed
    $stateTax = ($usIncome - $stateNolUsed) * $jurisdiction.StateRate
    $stateUsed = [decimal]0
    if ($year -le 2035) {
        $stateUsed = [math]::Min([decimal]$ledger.State, $stateTax * $jurisdiction.StateCreditUtilization)
        $ledger.State -= $stateUsed
    }
    return [decimal]$jurisdiction.USServiceTax + $swissTax + $federalTax - $orphanUsed - $researchUsed + $stateTax - $stateUsed
}

function Get-RampedRatio([decimal]$target, [decimal]$base, [int]$period, [int]$fullPeriod) {
    $fraction = [decimal]([math]::Min($period-1,$fullPeriod-1)) / ($fullPeriod-1)
    return [decimal]1 + ($target / $base - 1) * $fraction
}

function Get-Heme([hashtable]$case, [int]$period, [hashtable]$v, [hashtable]$start) {
    if ($period -eq 1) {
        $revenue = $start.Q4Sales * $start.Future + ([decimal]$fy27.GlobalCasgevy * $distributionShares.Heme * $start.Next)
        $units = ($start.Q4Sales / ($q4.NetPrice * $distributionShares.Heme)) * $start.Future +
            ([decimal]$fy27.GlobalCasgevy / $fy27.NetPrice) * $start.Next
        return @{
            Revenue=$revenue; Units=$units; Price=$revenue / $distributionShares.Heme / $units
            Variable=$start.Q4Variable*$start.Future + (([decimal]$fy27.GlobalCasgevy / $fy27.NetPrice) * $fy27.GlobalUnitCost * $start.Next * $distributionShares.Heme)
            Fixed=([decimal]$q4.HemeFixed * $start.Future + [decimal]$fy27.HemeFixed * $start.Next)
        }
    }
    $series = $hemeStandard
    if ($case.Heme -eq 'Erosion') { $series = $hemeErosion }
    if ($case.Heme -eq 'Successor') { $series = $hemeSuccessor }
    $i = [math]::Min($period-2,$series.Units.Count-1)
    $units = [decimal]$series.Units[$i]
    $price = [decimal]$series.Prices[$i]
    $unitCost = [decimal]$series.UnitCosts[$i]
    $fixed = [decimal]$series.Fixed[$i]
    if ($case.Heme -ne 'Erosion') {
        $units *= Get-RampedRatio $v.HemeUnits 850 $period 5
        $price *= Get-RampedRatio $v.HemePrice ([decimal]1.45) $period 8
        $unitCost *= Get-RampedRatio $v.HemeUnitCost ([decimal]0.40) $period 6
        $fixed *= Get-RampedRatio $v.HemeFixed 80 $period 7
    }
    if ($case.Heme -eq 'Standard' -and $period -gt 10) {
        foreach ($longYear in 11..$period) {
            $units *= 1 + $hemeStandard.LongTermUnitsGrowth
            $price *= 1 + $hemeStandard.LongTermPriceGrowth
            $unitCost *= [decimal]1.015
            $fixed *= [decimal]1.02
        }
    }
    return @{
        Revenue=$units * $price * $distributionShares.Heme; Units=$units; Price=$price
        Variable=$units * $unitCost * $distributionShares.Heme; Fixed=$fixed
    }
}

function Get-Product([string]$name, [int]$period, [hashtable]$v) {
    $p = $products[$name]
    $i = $period - 1
    $units = [decimal]$p.Units[$i]
    $price = [decimal]$p.Prices[$i]
    $unitCost = [decimal]$p.UnitCosts[$i]
    $share = $distributionShares[$name]
    $fixed = [decimal]$p.Fixed[$i]
    switch ($name) {
        Lipid {
            $units *= $v.LipidUnits / 17000
            $price *= $v.LipidPrice / [decimal]0.10
            $unitCost *= $v.LipidUnitCost / [decimal]0.016
        }
        Cell {
            $units *= $v.CellUnits / 3500
            $price *= $v.CellPrice / [decimal]0.30
            $unitCost *= $v.CellUnitCost / [decimal]0.072
        }
        Anti {
            $units *= $v.AntiUnits / 1200000
            $price *= $v.AntiPrice / [decimal]0.003
        }
        Direct {
            $units *= $v.DirectUnits / 12450
            $price *= $v.DirectPrice / [decimal]0.50
            $share = $v.DirectShare
            $fixed *= $share
        }
    }
    return @{
        Revenue=$units * $price * $share; Units=$units; Price=$price
        Variable=$units * $unitCost * $share; Fixed=$fixed
    }
}

function Invoke-Case(
    [string]$id, [decimal]$rate, [hashtable]$v, [switch]$NoBorrow, [switch]$Freeze
) {
    $case = $cases[$id]
    $growth = $v.Growth
    if ($rate -le $growth) { throw 'Discount rate must exceed perpetual growth.' }
    if ($id -eq 'G') {
        $netRecovery = [decimal]$distress.ResidualCash + $distress.ReceivableAndEquipment + $v.RestructuringSale -
            $distress.Debt - $distress.LeaseSettlement - $distress.TradePriorityAndWinddown
        $factor = [decimal]1
        foreach ($period in 1..$distress.Period) { $factor *= 1+$rate }
        $perShare = $netRecovery / $factor / $shareCount
        return [pscustomobject]@{
            Id=$id; Name=$case.Name; Prob=$case.Probability; P5=0; P10=0; Last=$distress.Period
            FlowPv=$netRecovery/$factor; TerminalPv=[decimal]0; Excess=[decimal]0; PerShare=$perShare
            Floored=[math]::Max([decimal]0,$perShare); Recovery=$netRecovery
        }
    }

    $start = Get-Start $v
    $taxLedger = New-TaxLedger
    $rows = [System.Collections.Generic.List[object]]::new()
    $cash = $start.Cash
    $ppe = $start.Ppe
    $rou = $start.Rou
    $rentLiab = $start.RentLiab
    $wcAssets = $start.WcAssets
    $wcLiab = $start.WcLiab
    $debt = $principal
    $growthAssets = [decimal]0
    $equity = $cash + $ppe + $rou + $wcAssets - $rentLiab - $wcLiab - $debt + $openingOtherNet
    $deferredCost = [decimal]221.8
    $flowPv = [decimal]0
    $cumulativeOwnerCash = [decimal]0
    $peakCashDraw = [decimal]0
    $factor = [decimal]1
    $lastPeriod = $case.Rd.Count
    $lastRevenue = [decimal]0
    $rateAfter = $v.RefiCoupon
    $terminalReturn = $rate
    if ($case.TerminalReturn) { $terminalReturn = $case.TerminalReturn }
    $reinvestmentRate = $growth/$terminalReturn
    if ($id -eq 'D') { $rateAfter += [decimal]0.0125 }
    if ($id -in @('F','B','C')) { $rateAfter -= [decimal]0.004 }
    $highTurnoverYears = [System.Collections.Generic.Queue[bool]]::new()
    $swissRate = $jurisdiction.SwissRate

    foreach ($period in 1..$lastPeriod) {
        $i = $period - 1
        $heme = Get-Heme $case $period $v $start
        $extra = @{}
        $incrementalSales = [decimal]0
        $incrementalVariable = [decimal]0
        $incrementalFixed = [decimal]0
        foreach ($name in $case.Products) {
            $product = Get-Product $name $period $v
            $extra[$name] = $product
            $incrementalSales += $product.Revenue
            $incrementalVariable += $product.Variable
            $incrementalFixed += $product.Fixed
        }
        $grant = [decimal]0
        if ($period -eq 1) { $grant = $q4.Grants * $start.Future + $fy27.Grants * $start.Next }
        $revenue = $heme.Revenue + $incrementalSales + $grant
        $turnoverProxy = $incrementalSales + $grant
        $qualifyingYears = @($highTurnoverYears | Where-Object { $_ }).Count
        if ($qualifyingYears -ge 2) { $swissRate = $jurisdiction.TopUpRate }
        else { $swissRate = $jurisdiction.SwissRate }
        $highTurnoverYears.Enqueue($turnoverProxy -ge $jurisdiction.TurnoverTrigger)
        if ($highTurnoverYears.Count -gt 4) { $null = $highTurnoverYears.Dequeue() }
        if ($period -eq 1) {
            $rd = [decimal]$q4.Rd * $start.Future + $v.EarlyRd * $start.Next
            $ga = [decimal]$q4.Ga * $start.Future + [decimal]$fy27.Ga * $start.Next
            $sbc = [decimal]$q4.Sbc * $start.Future + [decimal]$fy27.Sbc * $start.Next
            $capex = [decimal]$q4.Capex * $start.Future + [decimal]$fy27.Capex * $start.Next
        } else {
            $earlyAdjustment = ($v.EarlyRd - 299) * ([decimal]([math]::Max(0,5-$period))/4)
            $lateAdjustment = ($v.MatureRd - 65) * ([decimal]([math]::Min($period-2,6))/6)
            if ($id -eq 'D') { $lateAdjustment *= [decimal]0.15 }
            $rd = [math]::Max([decimal]0,[decimal]$case.Rd[$i] + $earlyAdjustment + $lateAdjustment)
            $ga = [decimal]$case.Ga[$i]
            $sbcRatio = [math]::Max([decimal]0.11,[decimal]0.18 - [decimal]0.008 * ($period-2))
            $sbc = ($rd + $ga) * $sbcRatio
            $capex = [decimal]$case.Capex[$i]
        }
        $capex *= $v.CapexScale
        $dna = $ppe * $v.DepRate
        $beforeRecovery = $revenue - $heme.Variable - $heme.Fixed - $incrementalVariable - $incrementalFixed - $rd - $ga
        $collabIncome = $heme.Revenue - $heme.Variable - $heme.Fixed
        $recovery = [math]::Min($deferredCost,[math]::Min($v.RecoveryCap,[math]::Max([decimal]0,$collabIncome)))
        $deferredCost -= $recovery
        $ipRd = [decimal]0
        if ($id -eq 'E' -and $siriusRemaining.ContainsKey($period)) {
            $ipRd = [decimal]$siriusRemaining[$period]
        }
        $cashTarget = $v.MinCash + ([decimal]$case.MatureCash - 110) * ([decimal]$period/$lastPeriod)
        $wcAssetsTarget = [decimal]6 + $heme.Revenue * [decimal]0.07 + $incrementalSales * ($v.WcNewRatio + [decimal]0.115)
        $wcLiabTarget = [decimal]6 + ($heme.Variable + $heme.Fixed) * [decimal]0.18 +
            $incrementalSales * [decimal]0.115 + ($rd + $ga) * [decimal]0.10
        $lease = $start.RentLiab + ([decimal]$case.EndLease - $start.RentLiab) * ([decimal]$period/$lastPeriod)
        $leaseGap = $start.RentLiab - $start.Rou
        $leaseGap += ([decimal]$case.EndLeaseGap - $leaseGap) * ([decimal]$period/$lastPeriod)
        $rouTarget = $lease - $leaseGap

        if ($Freeze -and $period -gt $case.Fade) {
            $fade = $rows[$case.Fade-1]
            $beforeRecovery = $revenue * $fade.RecurringMargin
            $capex = $revenue * $fade.Capex / $fade.EconomicRevenue
            $dna = $revenue * $fade.Dna / $fade.EconomicRevenue
            $cashTarget = $revenue * $fade.Cash / $fade.EconomicRevenue
            $wcAssetsTarget = $revenue * $fade.WcAssets / $fade.EconomicRevenue
            $wcLiabTarget = $revenue * $fade.WcLiab / $fade.EconomicRevenue
        }
        $wc = ($wcAssetsTarget-$wcLiabTarget) - ($wcAssets-$wcLiab) + ($cashTarget-$cash)
        $leaseInvestment = ($rouTarget-$lease) - ($rou-$rentLiab)
        # Ramp durable rights and additional commercial capacity into the steady-state capital budget.
        # Expensed R&D remains in margin. The modeled durable investment is distinct from those expenses.
        $steadyTax = $v.SwissFraction*$swissRate +
            (1-$v.SwissFraction)*($jurisdiction.FederalRate+$jurisdiction.StateRate)
        $ordinaryInvestment = $capex-$dna+$wc+$leaseInvestment
        $growthInvestment = [decimal]0
        if ($period -gt $lastPeriod-3) {
            $fadeProgress = [decimal]($period-($lastPeriod-3))/3
            $required = $reinvestmentRate * [math]::Max([decimal]0,$beforeRecovery*(1-$steadyTax))
            $growthInvestment = $fadeProgress * [math]::Max([decimal]0,$required-$ordinaryInvestment)
        }
        $growthAssets += $growthInvestment
        $otherInvestment = $leaseInvestment + $ipRd + $growthInvestment
        $netInvestment = $capex-$dna+$wc+$otherInvestment
        $ebit = $beforeRecovery-$recovery
        $coupon = $oldCoupon
        if ($period -eq 5) {
            $oldDays = ([datetime]'2031-03-01' - [datetime]'2030-12-16').Days
            $coupon = $oldCoupon * ([decimal]$oldDays/365) + $rateAfter * ([decimal](365-$oldDays)/365)
        }
        if ($period -gt 5) { $coupon = $rateAfter }
        $interest = $debt * $coupon
        $refiCost = [decimal]0
        if ($period -eq 5) { $refiCost = $principal * [decimal]0.015 }
        $pretax = $ebit-$interest-$refiCost
        $tax = Get-CashTax ($pretax-$ipRd) ($valuationDate.Year+$period) $taxLedger $v $swissRate
        $netIncome = $pretax-$tax
        $netBorrowing = [decimal]0
        if (!$NoBorrow -and $period -gt 5 -and $beforeRecovery+$dna -gt 0) {
            $netBorrowing = $debtShare * $netInvestment
            if ($netBorrowing -gt 0) {
                $headroom = [math]::Max([decimal]0, 3*($beforeRecovery+$dna)-$debt)
                $netBorrowing = [math]::Min($netBorrowing,$headroom)
            }
        }
        if ($id -eq 'D' -and $period -ge 6 -and $period -le 9) {
            $amortization = @(200,180,140,55)
            $netBorrowing -= [decimal]$amortization[$period-6]
        }
        $netBorrowing = [math]::Max(-$debt,$netBorrowing)
        $ownerCash = $netIncome-$netInvestment+$netBorrowing
        $cumulativeOwnerCash += $ownerCash
        $peakCashDraw = [math]::Max($peakCashDraw,-$cumulativeOwnerCash)
        $factor *= 1+$rate
        $pv = $ownerCash/$factor
        $flowPv += $pv

        $newPpe = $ppe+$capex-$dna
        $newDebt = $debt+$netBorrowing
        $newEquity = $equity+$netIncome-$ipRd-$ownerCash
        $a = $cashTarget+$wcAssetsTarget+$newPpe+$rouTarget+$growthAssets
        $l = $wcLiabTarget+$lease+$newDebt-$openingOtherNet
        if ([math]::Abs($a-$l-$newEquity) -gt [decimal]0.000001 -or $newPpe -lt 0) {
            throw "Balance-sheet check failed for $id in period $period. Assets $a, liabilities $l, equity $newEquity, PP&E $newPpe, WC $wc, lease $leaseInvestment, capex $capex, D&A $dna, cash flow $ownerCash, opening equity $equity."
        }
        $salesGrowth = [decimal]0
        if ($lastRevenue -gt 0) { $salesGrowth = $revenue/$lastRevenue-1 }
        $rows.Add([pscustomobject][ordered]@{
            Id=$id; P=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            HemeUnits=$heme.Units; HemePrice=$heme.Price; Heme=$heme.Revenue
            LipidUnits=$extra.Lipid.Units; LipidPrice=$extra.Lipid.Price; Lipid=$extra.Lipid.Revenue
            CellUnits=$extra.Cell.Units; CellPrice=$extra.Cell.Price; Cell=$extra.Cell.Revenue
            AntiUnits=$extra.Anti.Units; AntiPrice=$extra.Anti.Price; Anti=$extra.Anti.Revenue
            DirectUnits=$extra.Direct.Units; DirectPrice=$extra.Direct.Price; Direct=$extra.Direct.Revenue
            Grants=$grant; EconomicRevenue=$revenue; Growth=$salesGrowth
            HemeVariable=$heme.Variable; HemeFixed=$heme.Fixed
            NewVariable=$incrementalVariable; NewFixed=$incrementalFixed
            Rd=$rd; Ga=$ga; SbcIncluded=$sbc; VertexRecovery=$recovery
            Iprd=$ipRd; RecurringMargin=$beforeRecovery/$revenue; Ebit=$ebit; Margin=$ebit/$revenue
            BookBasisEbit=$ebit-$ipRd; Interest=$interest; RefiCost=$refiCost; CashTax=$tax; NetIncome=$netIncome-$ipRd
            TurnoverProxy=$turnoverProxy; SwissRate=$swissRate
            NormalizedNi=$netIncome; Dna=$dna; Capex=$capex
            WcInvestment=$wc; LeaseInvestment=$leaseInvestment; GrowthInvestment=$growthInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; NetBorrow=$netBorrowing; OwnerCF=$ownerCash
            Cash=$cashTarget; WcAssets=$wcAssetsTarget; WcLiab=$wcLiabTarget; Ppe=$newPpe
            Rou=$rouTarget; RentLiab=$lease; Debt=$newDebt; Equity=$newEquity; GrowthAssets=$growthAssets
            OperatingAssets=$a; LiabPlusEquity=$l+$newEquity; DiscountFactor=1/$factor; PV=$pv
        })
        $lastRevenue=$revenue
        $cash=$cashTarget
        $ppe=$newPpe
        $rou=$rouTarget
        $rentLiab=$lease
        $wcAssets=$wcAssetsTarget
        $wcLiab=$wcLiabTarget
        $debt=$newDebt
        $equity=$newEquity
    }
    $last = $rows[$lastPeriod-1]
    $blendedStatutory = $v.SwissFraction * $swissRate +
        (1 - $v.SwissFraction) * ($jurisdiction.FederalRate + $jurisdiction.StateRate)
    $terminalRevenue = $last.EconomicRevenue*(1+$growth)
    $terminalEbit = $terminalRevenue*$last.RecurringMargin
    $terminalInterest = $last.Debt*$rateAfter
    $terminalNopat = $terminalEbit*(1-$blendedStatutory)
    $terminalTax = [math]::Max([decimal]0,$terminalEbit-$terminalInterest)*$blendedStatutory
    $terminalNi = $terminalEbit-$terminalInterest-$terminalTax
    $terminalNetInvestment = $reinvestmentRate*$terminalNopat
    $terminalBorrow = [decimal]0
    if (!$NoBorrow) { $terminalBorrow = $debtShare*$terminalNetInvestment }
    $terminalCash = $terminalNi-$terminalNetInvestment+$terminalBorrow
    $terminalCapex = $last.Capex*(1+$growth)
    $terminalDna = $last.Dna*(1+$growth)
    $terminalWc = $growth*($last.Cash+$last.WcAssets-$last.WcLiab)
    $terminalValue = $terminalCash/($rate-$growth)
    $terminalPv = $terminalValue/$factor
    $equityValue = $flowPv+$terminalPv+$start.Excess
    $unfloored = $equityValue/$shareCount

    return [pscustomobject][ordered]@{
        Id=$id; Name=$case.Name; Prob=$case.Probability; P5=$rows[4].EconomicRevenue; P10=$rows[9].EconomicRevenue
        Last=$lastPeriod; LastGrowth=$last.Growth; LastMargin=$last.RecurringMargin; Rate=$rate
        FlowPv=$flowPv; TerminalPv=$terminalPv; Excess=$start.Excess
        PerShare=$unfloored; Floored=[math]::Max([decimal]0,$unfloored); LastDebt=$last.Debt
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNi=$terminalNi
        TerminalCapex=$terminalCapex; TerminalDna=$terminalDna; TerminalWc=$terminalWc
        TerminalOther=$terminalNetInvestment-($terminalCapex-$terminalDna+$terminalWc)
        TerminalInvestment=$terminalNetInvestment; TerminalReturn=$terminalReturn; ReinvestmentRate=$reinvestmentRate
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCash; TerminalValue=$terminalValue
        DeferredRemaining=$deferredCost; PeakCashDraw=$peakCashDraw
        AdditionalFunding=[math]::Max([decimal]0,$peakCashDraw-$start.Excess+$v.PrivateAssetValue)
        Annual=$rows
    }
}

function Get-Weighted([hashtable]$v) {
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $result = Invoke-Case $id $baseRate $v
        $weighted += $result.Prob*$result.Floored
    }
    return $weighted
}

if ($Assumption) {
    if (!$standardValues.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $standardValues[$Assumption] = $AssumedValue
    Write-Output "$Assumption = $AssumedValue | weighted USD/share = $(Get-Weighted $standardValues)"
    return
}

$base = foreach ($id in $cases.Keys) { Invoke-Case $id $baseRate $standardValues }
$sensitivities = foreach ($id in $cases.Keys) {
    [pscustomobject][ordered]@{
        Id=$id
        LowerRate=(Invoke-Case $id ($baseRate-[decimal]0.01) $standardValues).Floored
        HigherRate=(Invoke-Case $id ($baseRate+[decimal]0.01) $standardValues).Floored
        NoBorrowing=(Invoke-Case $id $baseRate $standardValues -NoBorrow).Floored
        Prefade=(Invoke-Case $id $baseRate $standardValues -Freeze).Floored
    }
}
$probs = [decimal]0
foreach ($result in $base) { $probs += $result.Prob }
if ($probs -ne 1) { throw 'Probabilities do not sum to 1.' }
$weightedValue = Get-Weighted $standardValues
$endpoints = foreach ($name in $assumptions.Keys) {
    $levels = $assumptions[$name]
    $v = $standardValues.Clone()
    $v[$name] = [decimal]$levels[1]
    $low = Get-Weighted $v
    $v[$name] = [decimal]$levels[2]
    $high = Get-Weighted $v
    [pscustomobject][ordered]@{
        Assumption=$name; Base=$levels[0]; Low=$levels[1]; High=$levels[2]
        LowWeighted=$low; HighWeighted=$high; AbsRange=[math]::Abs($high-$low)
    }
}
foreach ($result in $base) {
    if ($result.Id -eq 'G') { continue }
    $targets = $researchSizes[$result.Id]
    if ([math]::Abs($result.P5/$targets[0]-1) -gt [decimal]0.25 -or
        [math]::Abs($result.P10/$targets[1]-1) -gt [decimal]0.25) { throw "Size mismatch in $($result.Id)." }
}
$start = Get-Start $standardValues
if ($ExportSchedules) {
    $base | Select-Object -Property * -ExcludeProperty Annual |
        Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $base | Where-Object Id -ne 'G' | ForEach-Object { $_.Annual } |
        Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $sensitivities | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    $endpoints | Sort-Object AbsRange -Descending |
        Export-Csv (Join-Path $PSScriptRoot '02-model-assumptions.csv') -NoTypeInformation
}
function Format-Numbers($rows, $fields, $places) {
    foreach ($row in $rows) {
        $record = [ordered]@{}
        foreach ($name in $fields) {
            $value = $row.$name
            if ($value -is [decimal]) { $value = [decimal]::Round($value,$places) }
            $record[$name] = $value
        }
        [pscustomobject]$record
    }
}
"Verified 121 / (1.1 x 1.1) = 100. Discount rate: $baseRate. L: $debtShare. Equity value per share: $weightedValue."
if ($ExportSchedules) {
    "Discount rate: $baseRate | L: $debtShare | weighted value: $weightedValue" |
        Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-weighted.txt')
}
[pscustomobject]$start | Format-List
Format-Numbers $base @('Id','Prob','P5','P10','Last','LastGrowth','LastMargin','FlowPv','TerminalPv','Excess','PerShare','Floored','LastDebt') 4 | Format-Table -AutoSize
Format-Numbers $sensitivities @('Id','LowerRate','HigherRate','NoBorrowing','Prefade') 4 | Format-Table -AutoSize
Format-Numbers ($endpoints | Sort-Object AbsRange -Descending) @('Assumption','Base','Low','High','LowWeighted','HighWeighted','AbsRange') 4 | Format-Table -AutoSize

# Historical after-tax returns on funded capital. Tax provisions from FY2025 10-K F-4.
$historic = @(
    @{ FY=2023; EBIT=[decimal]-222.538; Tax=[decimal]2.888; Opening=[decimal]1875.479; Closing=[decimal]1882.803 }
    @{ FY=2024; EBIT=[decimal]-466.566; Tax=[decimal]3.587; Opening=[decimal]1882.803; Closing=[decimal]1932.080 }
    @{ FY=2025; EBIT=[decimal]-664.571; Tax=[decimal]3.634; Opening=[decimal]1932.080; Closing=[decimal]1921.813 }
)
$historicReturns = foreach ($fy in $historic) {
    [pscustomobject]@{ FY=$fy.FY; ReturnOnFundedCapital=($fy.EBIT-$fy.Tax)/(($fy.Opening+$fy.Closing)/2) }
}
$historicReturns | Format-Table -AutoSize
