param([switch]$WriteSchedules, [switch]$SkipScreen)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Sum-Decimal($Items) {
    [decimal]$total = 0
    foreach ($item in $Items) { $total += [decimal]$item }
    return $total
}
function Mix([decimal]$a, [decimal]$b, [decimal]$weight) {
    return $a + ($b - $a) * $weight
}
function Get-Knot($series, [int]$year) {
    if ($year -le 2) { return [decimal]$series[0] }
    if ($year -le 5) { return (Mix $series[0] $series[1] (([decimal]$year - 2) / 3)) }
    if ($year -le 7) { return (Mix $series[1] $series[2] (([decimal]$year - 5) / 2)) }
    return (Mix $series[2] $series[3] (([decimal]$year - 7) / 3))
}
function Positive([decimal]$value) {
    if ($value -lt 0) { return [decimal]0 }
    return $value
}
function Get-Discount([decimal]$rate, [int]$n) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $n; $i++) { $factor *= (1 + $rate) }
    return $factor
}
if (([decimal]670.61 / $fx) -ne [decimal]100 -or (Get-Discount 0.1 2) -ne [decimal]1.21) { throw 'Known calculation failed' }
$baseRate = $treasury + $erp
$debtShare = $grossDebtCny / ($grossDebtCny + $bookEquityCny)
$stubFraction = [decimal]([datetime]'2026-12-31' - $valuationDate).Days / [decimal]92

function Get-Opening($a) {
    $cash = ($liquidCny / $fx) + $octProceeds + $preDateOperations - $preDateDistribution + [decimal]$a.OpeningCashChange
    $excessCash = $cash - $unavailableCash - [decimal]$a.CashFloor
    $portfolio = $quotedCny / $fx * [decimal]$a.Quoted + $privateCny / $fx * [decimal]$a.Private
    return @{
        Fixed = $septFixedCny / $fx + $preDateFixedNet
        Intangibles = $septIntangibleCny / $fx + $preDateIntangibleNet
        Ordinary = $septOperatingWorkingCny / $fx - $septCompute + $preDateOrdinaryWCMove
        Prepaid = $septCompute + $preDateComputeMove
        Debt = $septDebt + $octDebt
        Cash = $cash
        ExcessCash = $excessCash
        Assets = $excessCash + $portfolio
    }
}

function Invoke-Outcome($s, $a, [decimal]$rate, [string]$mode) {
    if ($s.ID -eq 'H') {
        $raw = (([decimal]$defaultCoverage.Cash + [decimal]$defaultCoverage.Listed + [decimal]$defaultCoverage.Private + [decimal]$defaultCoverage.Operations) - ([decimal]$defaultCoverage.GrossDebt + [decimal]$defaultCoverage.PriorClaims + [decimal]$defaultCoverage.Costs)) / (Get-Discount $rate 2)
        return [pscustomobject]@{ID='H'; Name=$s.Name; Probability=[decimal]$s.Probability; Raw=$raw/$shares; Value=(Positive ($raw/$shares)); Rows=@()}
    }
    $opening = Get-Opening $a
    [decimal]$growth = $a.G
    [decimal]$newReturn = $rate
    if ($s.Moat) { $newReturn = [decimal]$a.MoatR }
    [decimal]$l = $debtShare
    if ($mode -eq 'NoBorrow' -or $s.Finance -eq 0) { $l = 0 }
    [decimal]$eligibleAssets = $opening.Assets
    if ($s.ID -eq 'G') { $eligibleAssets *= [decimal]$a.ContractAssetFactor }
    [decimal]$lastFixed = $opening.Fixed
    [decimal]$lastIntangible = $opening.Intangibles
    [decimal]$lastOrdinary = $opening.Ordinary
    [decimal]$lastPrepaid = $opening.Prepaid
    [decimal]$lastDebt = $opening.Debt
    [decimal]$lastEquity = $lastFixed + $lastIntangible + $lastOrdinary + $lastPrepaid + [decimal]$a.CashFloor - $lastDebt
    [decimal]$previousRevenue = 0
    [decimal]$pv = 0
    [decimal]$salePv = 0
    $salesBeforeCycle = @{}
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($year = 1; $year -le 10; $year++) {
        [decimal]$mature = (Positive ($year - 5)) / 5
        [decimal]$earlyWeight = (Positive ($year - 1)) / 9
        $hasEvent = $s.Event -gt 0 -and $year -ge $s.Event
        [decimal]$eventAge = 0
        if ($hasEvent) { $eventAge = $year - $s.Event + 1 }
        $revenueByLine = [ordered]@{}
        $costByLine = [ordered]@{}
        foreach ($line in $lines) {
            $id = $line.ID
            [decimal]$units = (Get-Knot $line.V $year) / 100
            [decimal]$price = (Get-Knot $line.Price $year) / 100
            if ($id -in @('DG','IG')) { $units *= Mix ([decimal]$a.GameVolume) 1 $mature }
            if ($id -eq 'Ads') { $price *= Mix ([decimal]$a.AdsYield) 1 ($mature / 2) }
            if ($id -eq 'Cloud') { $units *= Mix ([decimal]$a.CloudUnits) 1 $mature }
            if ($hasEvent -and $s.Growth.ContainsKey($id)) {
                $adjustment = [decimal]$s.Growth[$id] / 100 * (1 - $mature * [decimal]0.95)
                if ($id -in @('Ads','FinTech','Merchant','Social')) { $price += $adjustment } else { $units += $adjustment }
            }
            [decimal]$factor = (1 + $units) * (1 + $price)
            [decimal]$eventLevel = 1
            if ($year -eq $s.Event -and $s.Level.ContainsKey($id)) {
                $resetKey = 'Reset' + $s.ID
                $eventLevel -= (1 - [decimal]$s.Level[$id]) * [decimal]$a[$resetKey]
            }
            if ($year -eq 1) {
                $q4 = [decimal]$line.Q4 / $fx
                $fy27 = [decimal]$line.FY26 / $fx * $factor
                $salesBeforeCycle[$id] = $fy27 + ($q4 - $q4 * $factor) * $stubFraction
            } else {
                $salesBeforeCycle[$id] *= $factor
                $salesBeforeCycle[$id] *= $eventLevel
            }
            if ($id -eq 'AI' -and $s.ID -eq 'B' -and $hasEvent) {
                # Tens of millions of paid-seat equivalents plus independent API/workflow usage.
                # USD billions of incremental annual revenue by year, rather than cumulative additions.
                $newSeatsMillions = @(0,13,30,55,78,115,146,168,182,190)
                $api = @(0,0.6,1.6,3.3,5.8,10,15,21,25,26.8)
                $newRevenue = [decimal]$newSeatsMillions[$year - 1] * [decimal]0.144 + [decimal]$api[$year - 1]
                $paidRevenue = $newRevenue * [decimal]$a.PaidAI
            } else { [decimal]$paidRevenue = 0 }
            [decimal]$cycleLoss = 0
            if ($year -eq $s.Cycle) {
                if ($id -eq 'DG') { $cycleLoss = $gameCycleDepth * [decimal]0.80 }
                if ($id -eq 'IG') { $cycleLoss = [decimal]0.056 }
                if ($id -eq 'Ads') { $cycleLoss = $adCycleDepth * [decimal]0.85 }
                if ($id -eq 'FinTech' -or $id -eq 'Social') { $cycleLoss = [decimal]0.022 }
            }
            if ($year -eq ($s.Cycle + 1)) {
                if ($id -eq 'DG') { $cycleLoss = [decimal]0.025 }
                if ($id -eq 'IG') { $cycleLoss = [decimal]0.018 }
                if ($id -eq 'Ads') { $cycleLoss = [decimal]0.075 }
            }
            if ($year -eq ($s.Cycle + 2) -and $id -eq 'Ads') { $cycleLoss = [decimal]0.035 }
            $revenueByLine[$id] = [decimal]$salesBeforeCycle[$id] * (1 - $cycleLoss * [decimal]$a.Cycle) + $paidRevenue
            if ($year -eq $s.Cycle -and $year -gt 1 -and $id -in @('DG','IG','Ads')) {
                $historicalDecline = @{DG=[decimal]0.04; IG=[decimal]0.056; Ads=[decimal]0.067}
                [decimal]$previousSales = $rows[$year - 2].Segments[$id] * $eventLevel
                [decimal]$trough = $previousSales * (1 - $historicalDecline[$id] * [decimal]$a.Cycle)
                if ($revenueByLine[$id] -gt $trough) { $revenueByLine[$id] = $trough }
            }
            [decimal]$costRatio = Mix $line.StartCost $line.EndCost $earlyWeight
            if ($hasEvent -and $s.Costs.ContainsKey($id)) { $costRatio += [decimal]$s.Costs[$id] }
            if ($id -eq 'AI' -and $s.ID -eq 'B' -and $hasEvent) { $costRatio += [decimal]$a.AiUnitCost }
            if ($id -eq 'Ads') { $costRatio += [decimal]$a.AdsUnitCost }
            if ($id -eq 'Ads' -and $year -eq $s.Cycle) { $costRatio += [decimal]0.023 }
            if ($id -in @('DG','IG') -and $year -eq $s.Cycle) { $costRatio += [decimal]0.012 }
            $costByLine[$id] = $revenueByLine[$id] * $costRatio
        }
        [decimal]$revenue = Sum-Decimal $revenueByLine.Values
        [decimal]$gross = $revenue - (Sum-Decimal $costByLine.Values)
        [decimal]$rndRatio = Mix 0.133 0.104 $earlyWeight
        [decimal]$salesRatio = Mix 0.060 0.050 $earlyWeight
        [decimal]$overheadRatio = Mix 0.056 0.045 $earlyWeight
        if ($hasEvent) { $rndRatio += [decimal]$s.Central }
        if ($s.ID -eq 'B' -and $hasEvent) { $rndRatio += [decimal]0.016 * (1 - $mature * [decimal]0.60) }
        if ($s.ID -eq 'D' -and $hasEvent -and $year -lt 7) { $salesRatio += [decimal]0.011 }
        if ($s.ID -eq 'E' -and $hasEvent -and $year -lt 6) { $overheadRatio += [decimal]0.009 }
        [decimal]$rnd = $revenue * ($rndRatio + [decimal]$a.CentralCost * [decimal]0.65)
        [decimal]$salesCost = $revenue * $salesRatio
        [decimal]$overhead = $revenue * ($overheadRatio + [decimal]$a.CentralCost * [decimal]0.35)
        # Segment costs and central costs already embed depreciation and SBC. Reconcile IFRS depreciation to cash rent.
        [decimal]$rent = $revenue * (Mix 0.010 0.009 $earlyWeight)
        if ($hasEvent) { $rent += $revenue * [decimal]$s.Rent }
        [decimal]$rouDep = $revenue * (Mix 0.008 0.007 $earlyWeight)
        [decimal]$sbc = $revenue * (Mix 0.034 0.029 $earlyWeight)
        [decimal]$ebit = $gross - $rnd - $salesCost - $overhead + $rouDep - $rent

        [decimal]$disposalEquity = 0
        [decimal]$sale = 0
        if ($year -eq $s.Event -and $s.ID -in @('E','F','G')) {
            $oldNet = $lastFixed + $lastIntangible + $lastOrdinary + $lastPrepaid
            if ($s.ID -eq 'E') {
                $lastFixed -= 2.0
                $lastIntangible -= 5.0
                $lastOrdinary += 0.8
                $sale = [decimal]$a.StudioSale
            }
            if ($s.ID -eq 'F') { $lastPrepaid -= [decimal]$s.WriteOff }
            if ($s.ID -eq 'G') {
                $lastFixed *= [decimal]0.53
                $lastIntangible *= [decimal]0.63
                $lastPrepaid *= [decimal]0.50
                $lastOrdinary *= [decimal]0.45
            }
            $disposalEquity = $lastFixed + $lastIntangible + $lastOrdinary + $lastPrepaid - $oldNet
            $lastEquity += $disposalEquity
        }
        [decimal]$ordinaryWC = $revenue * ((Mix -0.181 -0.155 $earlyWeight) + [decimal]$a.WorkingCapital)
        if ($s.ID -eq 'G' -and $hasEvent) { $ordinaryWC += $revenue * [decimal]0.055 }
        [decimal]$targetPrepaid = $revenueByLine.Cloud * [decimal]0.13 + $revenueByLine.AI * [decimal]0.10
        if ($hasEvent -and $s.ID -eq 'B') { $targetPrepaid = ($revenueByLine.Cloud + $revenueByLine.AI) * [decimal]0.17 }
        if ($year -le 4) { $targetPrepaid += $opening.Prepaid * ([decimal](5 - $year) / 5) }
        [decimal]$prepaid = $targetPrepaid * [decimal]$a.Compute
        [decimal]$workingCapital = $ordinaryWC - $lastOrdinary + $prepaid - $lastPrepaid
        [decimal]$fixedDAndA = $lastFixed * ((Mix 0.189 0.179 $earlyWeight) + [decimal]$a.DAndA)
        [decimal]$intangibleDAndA = $lastIntangible * [decimal]0.137
        [decimal]$depreciation = $fixedDAndA + $intangibleDAndA
        $ebit -= $lastFixed * [decimal]$a.DAndA
        [decimal]$media = $revenue * ((Mix 0.030 0.018 $earlyWeight) + [decimal]$a.Content)
        [decimal]$otherInvestment = $media + $revenue * (Mix 0.006 0.004 $earlyWeight)
        [decimal]$coreCapex = ($revenue - $revenueByLine.Cloud - $revenueByLine.AI) * (Mix 0.094 0.028 $earlyWeight)
        [decimal]$cloudCapex = $revenueByLine.Cloud * (Mix 0.72 0.21 $earlyWeight)
        [decimal]$aiCapex = $revenueByLine.AI * (Mix 0.51 0.18 $earlyWeight)
        [decimal]$extraCapex = $stretchCapex + [decimal]$a.Capex
        if ($hasEvent) { $extraCapex += [decimal]$s.Capex }
        [decimal]$capex = $coreCapex + $cloudCapex + $aiCapex + $revenue * $extraCapex * (1 - $earlyWeight * [decimal]0.55)
        if ($year -eq 1) { $capex += ($q4Capex - $capex / 4) * $stubFraction }
        [decimal]$tax = [decimal]$a.Tax
        if ($s.ID -eq 'G' -and $hasEvent) { $tax += [decimal]0.018 }
        [decimal]$nopat = $ebit * (1 - $tax)
        [decimal]$netCapexTarget = $depreciation + $growth / $newReturn * $nopat - $workingCapital - $otherInvestment
        if ($year -gt 6) { $capex = Mix $capex $netCapexTarget (([decimal]$year - 6) / 4) }
        if ($mode -eq 'Freeze' -and $year -gt 5) {
            $anchor = $rows[4]
            $ebit = $anchor.Margin * $revenue
            $nopat = $ebit * (1 - $tax)
            $capex = $anchor.Capex / $anchor.Revenue * $revenue
            $depreciation = $anchor.DAndA / $anchor.Revenue * $revenue
            $fixedDAndA = $depreciation - $intangibleDAndA
            $ordinaryWC = $anchor.OrdinaryWC / $anchor.Revenue * $revenue
            $prepaid = $anchor.Prepaid / $anchor.Revenue * $revenue
            $workingCapital = $ordinaryWC - $lastOrdinary + $prepaid - $lastPrepaid
            $overhead = $gross - $rnd - $salesCost + $rouDep - $rent - $ebit
        }
        [decimal]$openingDebt = $lastDebt
        [decimal]$interest = $openingDebt * [decimal]$a.DebtCost
        [decimal]$pretax = $ebit - $interest
        [decimal]$credit = 0
        if ($year -le $openingTaxOffsetYears) { $credit = $taxShieldStock / $openingTaxOffsetYears }
        [decimal]$taxExpense = (Positive $pretax) * $tax - $credit
        [decimal]$netIncome = $pretax - $taxExpense
        [decimal]$commonShare = 1 - [decimal]$a.Nci
        [decimal]$netInvest = $capex - $depreciation + $workingCapital + $otherInvestment
        [decimal]$borrowing = $l * $netInvest
        [decimal]$groupFlow = $netIncome - $netInvest + $borrowing
        [decimal]$flow = $groupFlow * $commonShare
        $lastDebt += $borrowing
        $lastFixed += $capex - $fixedDAndA
        $lastIntangible += $otherInvestment - $intangibleDAndA
        $lastOrdinary = $ordinaryWC
        $lastPrepaid = $prepaid
        $lastEquity += $netIncome - $groupFlow
        [decimal]$opCapital = $lastFixed + $lastIntangible + $lastOrdinary + $lastPrepaid + [decimal]$a.CashFloor
        [decimal]$check = $opCapital - $lastDebt - $lastEquity
        if ($check -gt [decimal]0.00000001 -or $check -lt [decimal]-0.00000001) { throw "Operating balance sheet does not balance for $($s.ID) P$year" }
        [decimal]$discount = Get-Discount $rate $year
        $pv += $flow / $discount
        $salePv += $sale / $discount
        [decimal]$yearGrowth = 0
        if ($previousRevenue -ne 0) { $yearGrowth = $revenue / $previousRevenue - 1 }
        $previousRevenue = $revenue
        $rows.Add([pscustomobject]@{
            Year=$year; Ending=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Segments=$revenueByLine; SegmentCosts=$costByLine
            Revenue=$revenue; Growth=$yearGrowth; Gross=$gross; RD=$rnd; Selling=$salesCost; Overhead=$overhead; Rent=$rent; ROUAddback=$rouDep
            SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue; OpeningDebt=$openingDebt; Interest=$interest; Tax=$taxExpense; Minority=$netIncome*(1-$commonShare); CommonNI=$netIncome*$commonShare
            NOPAT=$nopat; Capex=$capex; DAndA=$depreciation; WorkingInvestment=$workingCapital; Other=$otherInvestment; Media=$media; Borrowing=$borrowing
            CashFlow=$flow; Sale=$sale; Discount=$discount; PV=$flow/$discount; Fixed=$lastFixed; Intangible=$lastIntangible
            OrdinaryWC=$lastOrdinary; Prepaid=$lastPrepaid; Cash=[decimal]$a.CashFloor; Capital=$opCapital; Debt=$lastDebt; OpEquity=$lastEquity; NoncashPerimeter=$disposalEquity; Check=$check
        })
    }
    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $growth)
    [decimal]$terminalEbit = $terminalRevenue * $last.Margin
    [decimal]$terminalTax = [decimal]$a.Tax
    if ($s.ID -eq 'G') { $terminalTax += [decimal]0.018 }
    [decimal]$terminalNopat = $terminalEbit * (1 - $terminalTax)
    [decimal]$terminalInterest = $last.Debt * [decimal]$a.DebtCost
    [decimal]$terminalNI = ($terminalEbit - $terminalInterest) * (1 - $terminalTax)
    [decimal]$terminalNetInv = $growth / $newReturn * $terminalNopat
    if ($mode -eq 'Freeze') {
        $terminalNetInv = ($last.Capex - $last.DAndA + $last.Other) * (1 + $growth) + ($last.OrdinaryWC + $last.Prepaid) * $growth
    }
    [decimal]$terminalBorrowing = $l * $terminalNetInv
    [decimal]$terminalCash = ($terminalNI - $terminalNetInv + $terminalBorrowing) * $commonShare
    [decimal]$terminalValue = $terminalCash / ($rate - $growth)
    [decimal]$terminalPV = $terminalValue / (Get-Discount $rate 10)
    [decimal]$equity = $pv + $salePv + $terminalPV + $eligibleAssets
    return [pscustomobject]@{
        ID=$s.ID; Name=$s.Name; Probability=[decimal]$s.Probability; Value=(Positive ($equity/$shares)); Raw=$equity/$shares
        Rows=$rows.ToArray(); PV=$pv; SalePV=$salePv; TerminalPV=$terminalPV; Assets=$eligibleAssets; Equity=$equity; L=$l; R=$newReturn; g=$growth
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI*$commonShare
        TerminalNOPAT=$terminalNopat; TerminalInvest=$terminalNetInv; TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        Size5=$s.Size5; Size10=$s.Size10
    }
}

function Get-Weighted($a, [decimal]$rate, [string]$mode='Base') {
    [decimal]$total = 0
    foreach ($s in $scenarios) {
        $v = Invoke-Outcome $s $a $rate $mode
        $total += $v.Probability * $v.Value
    }
    return $total
}

function F([decimal]$n) { return $n.ToString('F2', [cultureinfo]::InvariantCulture) }

$original = $main.Clone()
foreach ($item in $evidenceChanges.GetEnumerator()) { $main[$item.Key] = [decimal]$item.Value }
if ((Sum-Decimal ($scenarios | ForEach-Object { $_.Probability })) -ne 1) { throw 'Probabilities do not sum to one' }
$open = Get-Opening $main
"Valuation $($valuationDate.ToString('yyyy-MM-dd')) | r=$baseRate | L=$debtShare | shares=$shares | excess=$($open.Assets) | opening debt=$($open.Debt) | cash=$($open.Cash)"
$results = @(
    foreach ($s in $scenarios) {
        $base = Invoke-Outcome $s $main $baseRate 'Base'
        $minus = Invoke-Outcome $s $main ($baseRate - [decimal]0.01) 'Base'
        $plus = Invoke-Outcome $s $main ($baseRate + [decimal]0.01) 'Base'
        $zero = Invoke-Outcome $s $main $baseRate 'NoBorrow'
        $freeze = Invoke-Outcome $s $main $baseRate 'Freeze'
        $base | Add-Member -NotePropertyName Minus -NotePropertyValue $minus.Value
        $base | Add-Member -NotePropertyName Plus -NotePropertyValue $plus.Value
        $base | Add-Member -NotePropertyName NoBorrow -NotePropertyValue $zero.Value
        $base | Add-Member -NotePropertyName Freeze -NotePropertyValue $freeze.Value
        $base
    }
)
$screening = @(
    if (-not $SkipScreen) {
    foreach ($range in $ranges) {
        $low = $original.Clone()
        $high = $original.Clone()
        $low[$range.Key] = [decimal]$range.Low
        $high[$range.Key] = [decimal]$range.High
        $valueLow = Get-Weighted $low $baseRate
        $valueHigh = Get-Weighted $high $baseRate
        $span = $valueHigh - $valueLow
        if ($span -lt 0) { $span = -$span }
        [pscustomobject]@{ Key=$range.Key; InputLow=$range.Low; InputHigh=$range.High; ValueLow=$valueLow; ValueHigh=$valueHigh; Span=$span }
    }
    }
) | Sort-Object Span -Descending
$baseWeighted = Sum-Decimal ($results | ForEach-Object { $_.Value * $_.Probability })
"Weighted original=$(F (Get-Weighted $original $baseRate)) | final=$(F $baseWeighted)"
foreach ($v in $results) {
    if ($v.Rows.Count -eq 0) { "H  raw=$(F $v.Raw) floor=$(F $v.Value)"; continue }
    $row1 = $v.Rows[0]; $row5 = $v.Rows[4]; $row10 = $v.Rows[9]
    '{0} value={1} raw={2} P1/P5/P10={3}/{4}/{5} P1/P5/P10 margins={6}/{7}/{8} P10 growth={9} PV={10}+{11}+{12}+{13} sensitivity={14}/{15}/{16}/{17}' -f $v.ID,(F $v.Value),(F $v.Raw),(F $row1.Revenue),(F $row5.Revenue),(F $row10.Revenue),(F (100*$row1.Margin)),(F (100*$row5.Margin)),(F (100*$row10.Margin)),(F (100*$row10.Growth)),(F $v.PV),(F $v.TerminalPV),(F $v.Assets),(F $v.SalePV),(F $v.Minus),(F $v.Plus),(F $v.NoBorrow),(F $v.Freeze)
}
foreach ($item in $screening) { "$( $item.Key ) [$($item.InputLow), $($item.InputHigh)] $(F $item.ValueLow) / $(F $item.ValueHigh) span $(F $item.Span)" }

if ($WriteSchedules) {
    $md = [System.Collections.Generic.List[string]]::new()
    $compact = [System.Collections.Generic.List[string]]::new()
    $valuation = [System.Collections.Generic.List[string]]::new()
    $valuation.Add('| ID | P11 sales | EBIT | NOPAT | Common income | Investment | Borrowing | FCFE | Terminal value | PV P1-10 | PV terminal | Excess | Sale PV | Raw | Floor |')
    $valuation.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($v in $results) {
        if ($v.Rows.Count -gt 0) {
            $valuation.Add('| ' + $v.ID + ' | ' + ((@($v.TerminalRevenue,$v.TerminalEBIT,$v.TerminalNOPAT,$v.TerminalNI,$v.TerminalInvest,$v.TerminalBorrowing,$v.TerminalCash,$v.TerminalValue,$v.PV,$v.TerminalPV,$v.Assets,$v.SalePV,$v.Raw,$v.Value) | ForEach-Object { F $_ }) -join ' | ') + ' |')
            $compact.Add("**$($v.ID) $($v.Name)**")
            $compact.Add('')
            $compact.Add('| P | Sales by line | Sales | EBIT % | Common NI | Cash adjustments | FCFE | Operating balance |')
            $compact.Add('|---:|---|---:|---:|---:|---|---:|---|')
            foreach ($r in $v.Rows) {
                $salesByLine = ($r.Segments.Values | ForEach-Object { F $_ }) -join ' / '
                $cashItems = (@($r.DAndA,$r.Capex,$r.WorkingInvestment,$r.Other,$r.Borrowing) | ForEach-Object { F $_ }) -join ' / '
                $balanceItems = (@($r.Fixed,$r.Intangible,$r.OrdinaryWC,$r.Prepaid,$r.Capital,$r.Debt,$r.OpEquity) | ForEach-Object { F $_ }) -join ' / '
                $compact.Add("| $($r.Year) | $salesByLine | $(F $r.Revenue) | $(F (100*$r.Margin)) | $(F $r.CommonNI) | $cashItems | $(F $r.CashFlow) | $balanceItems |")
            }
            $compact.Add('')
        }
        $md.Add("### $($v.ID) $($v.Name)")
        $md.Add('')
        if ($v.Rows.Count -eq 0) { $md.Add("Unfloored $(F $v.Raw), common recovery $(F $v.Value)."); $md.Add(''); continue }
        $md.Add("Per ADS $(F $v.Value). P1-10 PV $(F $v.PV), terminal PV $(F $v.TerminalPV), excess assets $(F $v.Assets), sale PV $(F $v.SalePV).")
        $md.Add('')
        $md.Add('| P | Domestic games | Intl games | Social | Ads | FinTech | Cloud | Merchant | Direct AI | Other | Revenue | Gross | R&D | Selling | Overhead | SBC in cost | EBIT | Interest | Tax | NCI | Common NI |')
        $md.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $v.Rows) {
            $values = @($row.Segments.Values) + @($row.Revenue,$row.Gross,$row.RD,$row.Selling,$row.Overhead,$row.SBC,$row.EBIT,$row.Interest,$row.Tax,$row.Minority,$row.CommonNI)
            $md.Add('| ' + $row.Year + ' | ' + (($values | ForEach-Object { F $_ }) -join ' | ') + ' |')
        }
        $md.Add('')
        $md.Add('| P | D&A | Capex | Change in WC | Other investment | New debt | Common cash flow | Net sale | PV of regular flow | Fixed | Intangibles | Ordinary WC | Prepaid | Op cash | Op capital | Debt | Op equity | Check |')
        $md.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $v.Rows) {
            $values = @($row.DAndA,$row.Capex,$row.WorkingInvestment,$row.Other,$row.Borrowing,$row.CashFlow,$row.Sale,$row.PV,$row.Fixed,$row.Intangible,$row.OrdinaryWC,$row.Prepaid,$row.Cash,$row.Capital,$row.Debt,$row.OpEquity,$row.Check)
            $md.Add('| ' + $row.Year + ' | ' + (($values | ForEach-Object { F $_ }) -join ' | ') + ' |')
        }
        $md.Add('')
    }
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8 -Value $md
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-compact.md') -Encoding UTF8 -Value $compact
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation-bridge.md') -Encoding UTF8 -Value $valuation
    $results | ConvertTo-Json -Depth 7 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') -Encoding UTF8
    if (-not $SkipScreen) { $screening | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') -NoTypeInformation }
}
