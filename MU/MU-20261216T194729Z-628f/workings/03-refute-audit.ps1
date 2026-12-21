param([switch]$Full)
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# All forecast inputs above are drivers. The previous cash-flow and balance-sheet schedules are comparison outputs only.
[decimal]$sourceCash = 38.364D + 5.070D + 30.019D
[decimal]$sourceDebt = 0.491D + 4.688D
[decimal]$sourceEquity = 138.378D
[decimal]$sourceDeposits = 12.747D
[decimal]$sourceShares = (1132748958D + 17000000D) / 1000000000D
[decimal]$sourceRate = 484D / 10000D + 462D / 10000D
[decimal]$fundingRatio = $sourceDebt / ($sourceEquity + $sourceDebt + $sourceDeposits - $sourceCash + $reserve - $privateInvestments - $restricted)
[decimal]$openingGovReceivable = $grantReceivables
[decimal]$singaporeFY26 = 9.03D
[decimal]$singaporeRate = $singaporeFY26 / 99.671D
[decimal]$knownLegacyTax = 14.42D
[decimal]$futureStubDtt = 4D
[decimal]$nearYearWeight = 260D / 365D
[decimal]$subsequentYearWeight = 105D / 365D

[decimal]$check = 100
foreach ($n in 1..2) { $check *= 1.10D }
if ($check -ne 121 -or $sourceRate -ne 0.0946D) { throw 'Decimal check failed.' }

function Sum-Weighted($series, $weights) {
    [decimal]$value = 0
    for ($k=0; $k -lt $weights.Count; $k++) { $value += $series[$k] * $weights[$k] }
    return $value
}

[decimal[]]$revenueByQuarter = foreach ($q in $quarters) {
    [decimal]$quarterTotal = 0
    foreach ($inputValue in $q) { $quarterTotal += $inputValue }
    $quarterTotal
}
[decimal[]]$quarterCosts = for ($k=0; $k -lt $quarters.Count; $k++) { $revenueByQuarter[$k] * (1 - $quarterGm[$k]) }
[decimal[]]$p1SalesByProduct = for ($j=0; $j -lt $products.Count; $j++) {
    $productQuarters = foreach ($q in $quarters) { $q[$j] }
    Sum-Weighted $productQuarters $p1QuarterFractions
}

[decimal]$stubSales = Sum-Weighted $revenueByQuarter $stubQuarterFractions
[decimal]$stubOperating = $stubSales - (Sum-Weighted $quarterCosts $stubQuarterFractions) - (Sum-Weighted $quarterOpex $stubQuarterFractions)
[decimal]$stubD = Sum-Weighted $quarterDandA $stubQuarterFractions
[decimal]$stubK = (Sum-Weighted $quarterGrossCapex $stubQuarterFractions) - (Sum-Weighted $quarterNewGrants $stubQuarterFractions)
[decimal]$stubOther = $priorCapitalizedTech * 104D / 365D
[decimal]$stubNet = ($stubOperating - $sourceDebt * $final.Interest * 104D / 365D) * (1 - 0.155D)
[decimal]$septemberTrade = 31.793D + 10.372D - 3.518D - 4.320D - 4.447D
[decimal]$currentTrade = (52D*4D*$revenueByQuarter[1] + 108D*4D*$quarterCosts[1] - 42D*4D*($quarterCosts[1] - $quarterDandA[1])) / 365D -
    0.018D*4D*$revenueByQuarter[1] - 3D
[decimal]$stubFreeCash = $stubNet + $stubD - $stubK - ($currentTrade - $septemberTrade + 3D - 4D) - $stubOther
[decimal]$interestDuringStub = $sourceCash * 0.036D * 104D / 365D * 0.845D
[decimal]$distributionDuringStub = 0.150D * 1.131423212D
[decimal]$excessValue = $sourceCash + $stubFreeCash + $interestDuringStub - $distributionDuringStub - $reserve - $foreignUnavailable + $privateInvestments
[decimal]$openPlant = 63.310D + $stubK - $stubD + $stubOther
[decimal]$openTax = $knownLegacyTax - 3D + 4D
[decimal]$initialBook = $sourceEquity - ($sourceCash - $reserve) - $privateInvestments - $restricted + $stubNet - $stubFreeCash
[decimal]$fixedBalance = $initialBook + $sourceDebt + $sourceDeposits + $openTax - $openPlant - $currentTrade - $openingGovReceivable

function Annual-Depreciation($history, [int]$year, [decimal]$newTool, [decimal]$priorReduction) {
    [decimal]$d = $legacyPlantDandA * [math]::Max(0D,1 - 0.105D * ($year-1)) * (1 - $priorReduction)
    if ($year -le 7) { $d += 0.64D * $stubK / 7D }
    if ($year -ge 2) { $d += 0.36D * $stubK / 22D }
    foreach ($project in $history) {
        $age = $year - $project.Y
        if ($age -lt 7) { $d += $project.Tool / 7D }
        if ($age -eq 7) { $d += $project.Tool / 14D }
        if ($age -ge 2) { $d += $project.Building / 22D }
    }
    return $d + $newTool / 14D
}

function Value-Path([string]$id, [decimal]$rate, [int]$stage, [switch]$NoNewDebt, [switch]$Hold) {
    $path = $cases[$id]
    $projectHistory = [System.Collections.Generic.List[object]]::new()
    $years = [System.Collections.Generic.List[object]]::new()
    [decimal]$incrementalReturn = $rate
    if ($path.Moat -and ($stage -lt 3 -or $id -eq 'B')) { $incrementalReturn = 0.115D }
    [decimal]$plant = $openPlant
    [decimal]$trade = $currentTrade
    [decimal]$grantsOwed = $openingGovReceivable
    [decimal]$noteBalance = $sourceDebt
    [decimal]$advanceBalance = $sourceDeposits
    [decimal]$taxBalance = $openTax
    [decimal]$book = $initialBook
    [decimal]$losses = 0
    [decimal]$discountFactor = 1
    [decimal]$explicit = 0
    [decimal[]]$taxCalendar = @(0,0,0,0,0,0,0,0,0,0,0,0,0,0)
    if ($stage -ge 1) {
        $taxCalendar[1] = $openTax - $singaporeFY26 - $futureStubDtt
        $taxCalendar[2] = $singaporeFY26
        $taxCalendar[3] = $futureStubDtt
    }

    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        [decimal]$ageFactor = $i/9D
        [decimal]$productCost = 0
        [decimal]$netSales = 0
        [decimal[]]$streams = @(0,0,0,0,0)
        [decimal[]]$streamVariable = @(0,0,0,0,0)
        for ($j=0; $j -lt $products.Count; $j++) {
            $item = $products[$j]
            [decimal]$effectiveContent = $item.Content[$i]
            [decimal]$fractionServed = $path.Supply[$i]
            if ($j -eq 0) {
                $effectiveContent *= 1 - 0.06D * $ageFactor
                $fractionServed *= $path.Win[$i]
            }
            if ($id -eq 'E') { $fractionServed *= 1 - (1 - $tierProduct[$j]) * $tierPath[$i] }
            [decimal]$shipmentUnits = $p1SalesByProduct[$j] * $item.Builds[$i] * $effectiveContent * $fractionServed
            [decimal]$unitCost = $item.Direct * (1 - (1 - $item.MatureCost)*$ageFactor) * (1 + ($path.Cost - 1)*$ageFactor) * (1 - 0.04D*$ageFactor)
            [decimal]$price = $item.Price[$i] * $path.Market[$i]
            $netSales += $shipmentUnits * $price
            $productCost += $shipmentUnits * $unitCost
            $streams[$item.Segment] += $shipmentUnits * $price
            $streamVariable[$item.Segment] += $shipmentUnits * $unitCost
        }
        [decimal]$fixed = $fixedFab[$i] * $path.Fab[$i]
        [decimal]$engineering = $rd[$i]
        [decimal]$businessExpense = $sga[$i]
        if ($id -eq 'B') { $engineering *= 1 + 0.16D * $ageFactor }
        if ($id -eq 'C') { $engineering *= 1 - 0.22D * $ageFactor; $businessExpense *= 1 - 0.18D * $ageFactor }
        if ($id -in 'D','E') { $engineering *= 1 - 0.10D * $ageFactor }
        if ($id -eq 'F' -and $year -in 3..6) { $businessExpense += 1.2D }
        [decimal]$stockPay = $sbcCost[$i]
        [decimal]$operatingTax = $baseTax[$i]
        [decimal]$gross = ($sustaining[$i] + $facilities[$i] + $packAndTools[$i] + $conversion[$i]) * $path.Cap[$i]
        [decimal]$newGrants = $grantCash[$i]
        [decimal]$cashK = $gross - $newGrants
        [decimal]$uncappedCashK = $cashK
        [decimal]$capitalized = $priorCapitalizedTech + 0.138D*$ageFactor
        [decimal]$projectBuilding = [math]::Max(0D,$facilities[$i]*$path.Cap[$i] - 0.60D*$newGrants)
        [decimal]$assetWriteOff = 0
        [decimal]$plantLoss = 0
        if ($id -eq 'F' -and $year -ge 3) { $plantLoss = 0.28D }
        if ($id -eq 'F' -and $year -eq 3) { $assetWriteOff = 13D }
        [decimal]$tradeEnd = 0

        # The last two years contain a circular relation between equipment depreciation and growth capex.
        # Six passes replicate the previous forecast, fifty settle the fixed point to decimal precision.
        $passes = 6
        if ($stage -ge 2) { $passes = 50 }
        for ($step=1; $step -le $passes; $step++) {
            [decimal]$tool = [math]::Max(0D,$cashK - $projectBuilding)
            [decimal]$d = Annual-Depreciation $projectHistory $year $tool $plantLoss
            [decimal]$costOfSales = $productCost + $fixed + 0.90D*$d + 0.40D*$stockPay
            [decimal]$overhead = $engineering + $businessExpense + 0.60D*$stockPay + 0.10D*$d
            if ($year -eq 1) {
                $d = Sum-Weighted $quarterDandA $p1QuarterFractions
                $costOfSales = Sum-Weighted $quarterCosts $p1QuarterFractions
                $overhead = Sum-Weighted $quarterOpex $p1QuarterFractions
                $stockPay = Sum-Weighted $quarterSbc $p1QuarterFractions
                $gross = Sum-Weighted $quarterGrossCapex $p1QuarterFractions
                $newGrants = (Sum-Weighted $quarterNewGrants $p1QuarterFractions) - $oldGrantCollections[$i]
                $cashK = $gross - $newGrants
                $projectBuilding = 0.31D*$cashK
                $tool = $cashK - $projectBuilding
            }
            [decimal]$profit = $netSales - $costOfSales - $overhead
            [decimal]$receivable = $dso[$i]*$netSales/365D
            [decimal]$stock = $dio[$i]*$costOfSales/365D
            [decimal]$vendor = $dpo[$i]*[math]::Max(0D,$costOfSales - 0.90D*$d)/365D
            [decimal]$pricing = 0.018D*$netSales
            [decimal]$payroll = 0.10D*$fixed + 0.14D*$overhead
            $tradeEnd = $receivable + $stock - $vendor - $pricing - $payroll
            if ($Hold -and $year -ge 9) {
                $before = $years[7]
                [decimal]$scale = $netSales / $before.Sales
                $profit = $before.Ebit*$scale
                $costOfSales = $before.Cogs*$scale
                $overhead = $netSales - $costOfSales - $profit
                $d = $before.Da*$scale
                $cashK = $before.Capex*$scale
                $gross = $cashK + $newGrants
                $receivable = $before.AR*$scale
                $stock = $before.Inventory*$scale
                $vendor = $before.AP*$scale
                $pricing = $before.Pricing*$scale
                $payroll = $before.Payroll*$scale
                $tradeEnd = $receivable + $stock - $vendor - $pricing - $payroll
                break
            }
            if ($year -lt 9 -or $step -eq $passes) { break }
            [decimal]$targetNetSpend = $g/$incrementalReturn * ($profit * (1 - $operatingTax))
            [decimal]$targetCapex = $d + $targetNetSpend - ($tradeEnd - $trade) - $capitalized
            [decimal]$fade = 0.35D
            if ($year -eq 10) { $fade = 1D }
            $cashK = [math]::Max(0D,(1-$fade)*$uncappedCashK + $fade*$targetCapex)
            $gross = $cashK + $newGrants
        }
        $projectHistory.Add([pscustomobject]@{Y=$year; Tool=$tool; Building=$projectBuilding})
        [decimal]$interest = $noteBalance * 0.0475D
        [decimal]$pretax = $profit - $interest
        [decimal]$taxable = 0
        if ($pretax -gt 0) {
            [decimal]$used = [math]::Min($losses,$pretax*0.80D)
            $taxable = $pretax - $used
            $losses -= $used
        } else {
            $losses -= 0.60D*$pretax
        }
        [decimal]$taxExpense = $taxable*$operatingTax
        if ($year -eq 1) { $taxExpense = [math]::Max(0D,$taxExpense - 0.18D) }
        [decimal]$profitToCommon = $pretax - $taxExpense
        [decimal]$taxDuePerYear = $oldTaxPayments[$i] + $newTaxAccrualRunoff[$i]
        [decimal]$taxAccrual = 0
        if ($stage -ge 1) {
            $taxDuePerYear = $taxCalendar[$year]
            $taxAccrual = [math]::Min($taxExpense,$taxable*$singaporeRate*[math]::Max(0D,(8D-$year)/7D))
            $taxCalendar[$year+2] += $taxAccrual*$nearYearWeight
            $taxCalendar[$year+3] += $taxAccrual*$subsequentYearWeight
        }
        [decimal]$wcSpending = ($tradeEnd-$trade) + $taxDuePerYear - $taxAccrual
        [decimal]$otherSpending = $capitalized - $oldGrantCollections[$i]
        [decimal]$totalNetSpend = $cashK - $d + $wcSpending + $otherSpending
        [decimal]$loanChange = 0
        if (!$NoNewDebt) { $loanChange = [math]::Max(-$noteBalance,$totalNetSpend*$fundingRatio) }
        [decimal]$advancesReturned = $depositRefunds[$i]
        [decimal]$netDebtChange = $loanChange - $advancesReturned
        [decimal]$equityFlow = $profitToCommon - $totalNetSpend + $netDebtChange
        $discountFactor /= 1 + $rate
        $explicit += $equityFlow*$discountFactor
        $plant += $cashK + $capitalized - $d - $assetWriteOff
        $trade = $tradeEnd
        $grantsOwed -= $oldGrantCollections[$i]
        $noteBalance += $loanChange
        $advanceBalance -= $advancesReturned
        $taxBalance += $taxAccrual - $taxDuePerYear
        $book += $profitToCommon - $equityFlow - $assetWriteOff
        [decimal]$assets = $fixedBalance + $plant + $trade + $grantsOwed
        if ([math]::Abs($assets - $noteBalance - $advanceBalance - $taxBalance - $book) -gt 0.000000001D) { throw "Balance error in $id P$year" }
        if ([math]::Abs($trade - ($receivable + $stock - $vendor - $pricing - $payroll)) -gt 0.000000001D) { throw "Trade WC error in $id P$year" }

        [decimal]$unallocated = -$businessExpense - 0.27D*$stockPay
        if ($stage -ge 4) { $unallocated = -$stockPay }
        [decimal[]]$streamProfit = for ($j=0; $j -lt 5; $j++) {
            $shareOfJointCost = 0.72D*$streamVariable[$j]/$productCost + 0.28D*$streams[$j]/$netSales
            $streams[$j] - $streamVariable[$j] - ($netSales - $productCost - ($profit-$unallocated))*$shareOfJointCost
        }
        $years.Add([pscustomobject]@{
            Id=$id; P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Sales=$netSales; Cogs=$costOfSales; Opex=$overhead; Ebit=$profit; Margin=$profit/$netSales;
            Cloud=$streams[0]; Core=$streams[1]; Mobile=$streams[2]; Auto=$streams[3]; Other=$streams[4];
            CloudEbit=$streamProfit[0]; CoreEbit=$streamProfit[1]; MobileEbit=$streamProfit[2]; AutoEbit=$streamProfit[3]; OtherEbit=$streamProfit[4]; Unallocated=$unallocated;
            Interest=$interest; Tax=$taxExpense; CashTax=$taxExpense + $taxDuePerYear - $taxAccrual; TaxAccrual=$taxAccrual; TaxPay=$taxDuePerYear; Net=$profitToCommon;
            Da=$d; GrossCapex=$gross; Grants=$newGrants; Capex=$cashK; Wc=$wcSpending; OtherInv=$otherSpending; Invest=$totalNetSpend; Borrow=$netDebtChange;
            Owner=$equityFlow; PV=$equityFlow*$discountFactor; Plant=$plant; Trade=$trade; AR=$receivable; Inventory=$stock; AP=$vendor; Pricing=$pricing; Payroll=$payroll;
            Assets=$assets; Debt=$noteBalance; Deposits=$advanceBalance; TaxDue=$taxBalance; Equity=$book
        })
    }
    $p10 = $years[9]
    [decimal]$terminalOperating = $p10.Ebit*(1+$g)
    [decimal]$terminalNOPAT = $terminalOperating*(1-$baseTax[9])
    [decimal]$terminalNI = ($terminalOperating - $p10.Debt*0.0475D)*(1-$baseTax[9])
    [decimal]$p11NetSpend = $g/$incrementalReturn*$terminalNOPAT
    [decimal]$newTerminalLoan = 0
    if (!$NoNewDebt) { $newTerminalLoan = $fundingRatio*$p11NetSpend }
    [decimal]$carryTaxes = $p10.TaxDue
    if ([math]::Abs($carryTaxes) -gt 0.000000001D) { throw "Tax calendar must clear before the terminal year for $id" }
    [decimal]$ownerTerminal = $terminalNI - $p11NetSpend + $newTerminalLoan
    [decimal]$terminalLevel = $ownerTerminal/($rate-$g)
    [decimal]$pvTerminal = $terminalLevel*$discountFactor
    [decimal]$raw = ($explicit + $pvTerminal + $excessValue)/$sourceShares
    [pscustomobject]@{
        Id=$id; Name=$path.Name; P=$path.P; Raw=$raw; Value=[math]::Max(0D,$raw); R=$incrementalReturn; Sales5=$years[4].Sales; Sales10=$p10.Sales;
        TerminalSales=$p10.Sales*(1+$g); TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalReinvest=$p11NetSpend;
        TerminalBorrow=$newTerminalLoan; TerminalOwner=$ownerTerminal; TerminalValue=$terminalLevel; PvExplicit=$explicit; PvTerminal=$pvTerminal; Rows=$years
    }
}

[decimal]$beforeFloor = 46D - 5D - (5.179D+20D+12.747D+13.25D)
[decimal]$recoveryDiscount = 1
foreach ($n in 1..3) { $recoveryDiscount /= 1 + $sourceRate }
$liquidation = [pscustomobject]@{Id='G'; Name='Creditor Restructuring'; P=0.01D; Raw=$beforeFloor*$recoveryDiscount/$sourceShares; Value=0D}

$stages = @(foreach ($stage in 0..4) {
    foreach ($id in $cases.Keys) {
        $pathValue = Value-Path $id $sourceRate $stage
        [pscustomobject]@{Stage=$stage; Id=$id; P=$pathValue.P; Value=$pathValue.Value}
    }
})

$stageTotals = @(foreach ($stage in 0..4) {
    [decimal]$weightedAmount = 0
    foreach ($row in ($stages | Where-Object Stage -eq $stage)) { $weightedAmount += $row.P*$row.Value }
    [pscustomobject]@{Stage=$stage; Weighted=$weightedAmount}
})
$stageTotals | Format-Table -AutoSize
$stages | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-stages.csv')
$stageTotals | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-stage-totals.csv')
'Opening: excess={0}, debt share={1}, cash generation={2}, shares={3}, G raw={4}' -f $excessValue,$fundingRatio,$stubFreeCash,$sourceShares,$liquidation.Raw

$independent = @(foreach ($id in $cases.Keys) { Value-Path $id $sourceRate 0 })
$prior = Import-Csv (Join-Path $PSScriptRoot '02-model-final-values.csv')
foreach ($row in $independent) {
    [decimal]$old = ($prior | Where-Object Id -eq $row.Id).Value
    if ([math]::Abs($row.Value-$old) -gt 0.000000001D) { Write-Warning "Original value discrepancy for $($row.Id): $old versus $($row.Value)" }
}
$independent | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-reproduced.csv')
$paths = @(foreach ($id in $cases.Keys) { Value-Path $id $sourceRate 4 })
$paths | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$paths.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
if ($Full) {
    $sensitivities = foreach ($id in $cases.Keys) {
        $baseHold = Value-Path $id $sourceRate 0 -Hold
        [pscustomobject]@{
            Id=$id; BeforeHold=$baseHold.Value;
            Minus100=(Value-Path $id ($sourceRate-0.01D) 4).Value; Plus100=(Value-Path $id ($sourceRate+0.01D) 4).Value;
            NoBorrow=(Value-Path $id $sourceRate 4 -NoNewDebt).Value; Hold=(Value-Path $id $sourceRate 4 -Hold).Value
        }
    }
    $sensitivities | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
}

[decimal]$sumProb = 0
[decimal]$sumValue = 0
foreach ($row in ($paths + $liquidation)) {
    $sumProb += $row.P
    $sumValue += $row.P * [math]::Round($row.Value,2)
}
if ([math]::Abs($sumProb-1D) -gt 0.000000001D) { throw 'Probability check failed.' }
'Total probability {0}; weighted from printed values {1:n2}' -f $sumProb,$sumValue
