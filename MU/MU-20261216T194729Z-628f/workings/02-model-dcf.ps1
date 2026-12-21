
param(
    [ValidateSet('Initial','Final')][string]$Version = 'Final',
    [switch]$Full
)
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if ([decimal]100 * [decimal]1.10D * [decimal]1.10D -ne 121 -or $r -ne [decimal]0.0946D) {
    throw 'Decimal arithmetic or discount input check failed.'
}

function Get-QuarterSum([decimal[]]$Values, [decimal[]]$Fractions) {
    [decimal]$result = 0
    for ($index = 0; $index -lt $Values.Count; $index++) {
        $result += $Values[$index] * $Fractions[$index]
    }
    return $result
}
[decimal[]]$quarterSales = @(0,0,0,0,0,0)
[decimal[]]$quarterCogs = @(0,0,0,0,0,0)
[decimal[]]$p1Products = @(0,0,0,0,0,0,0,0,0)
for ($q = 0; $q -lt $quarters.Count; $q++) {
    for ($p = 0; $p -lt $products.Count; $p++) {
        $quarterSales[$q] += [decimal]$quarters[$q][$p]
        $p1Products[$p] += [decimal]$quarters[$q][$p] * $p1QuarterFractions[$q]
    }
    $quarterCogs[$q] = $quarterSales[$q] * (1 - $quarterGm[$q])
}

function Get-Stub([System.Collections.IDictionary]$a) {
    [decimal]$sales = Get-QuarterSum $quarterSales $stubQuarterFractions
    [decimal]$cogs = Get-QuarterSum $quarterCogs $stubQuarterFractions
    [decimal]$opex = Get-QuarterSum $quarterOpex $stubQuarterFractions
    [decimal]$da = Get-QuarterSum $quarterDandA $stubQuarterFractions
    [decimal]$grossCapex = Get-QuarterSum $quarterGrossCapex $stubQuarterFractions
    [decimal]$cashGrants = Get-QuarterSum $quarterNewGrants $stubQuarterFractions
    [decimal]$capex = $grossCapex - $cashGrants
    [decimal]$interest = $reportedDebt * [decimal]$a.Interest * 104 / 365
    [decimal]$normalizedTax = ($sales - $cogs - $opex - $interest) * [decimal]0.155D
    [decimal]$netIncome = $sales - $cogs - $opex - $interest - $normalizedTax
    [decimal]$annualizedSales = 4 * $quarterSales[1]
    [decimal]$annualizedCogs = 4 * $quarterCogs[1]
    [decimal]$workingCapital = $annualizedSales * 52/365 + $annualizedCogs * 108/365 -
        ($annualizedCogs - 4*$quarterDandA[1]) * 42/365 -
        $annualizedSales * [decimal]0.018D - [decimal]3.0D
    [decimal]$cashTax = $normalizedTax - $stubTaxStock + $priorTaxPaidStub
    [decimal]$wc = $workingCapital - $lastNwc + $priorTaxPaidStub - $stubTaxStock
    [decimal]$stubTech = $priorCapitalizedTech * 104 / 365
    [decimal]$operatingCashGeneration = $netIncome + $da - $capex - $wc - $stubTech
    [decimal]$interestEarned = $marketable * $initialCashReturn * 104 / 365 * [decimal]0.845D
    [decimal]$cash = $marketable + $operatingCashGeneration + $interestEarned - $dividendBeforeValuation + [decimal]$a.DecemberCash
    [decimal]$excess = $cash - $reserve - $foreignUnavailable + $privateInvestments
    [decimal]$operatingEquity = $totalReportedEquity - ($marketable - $reserve) - $privateInvestments - $restricted
    [decimal]$otherNet = $operatingEquity + $reportedDebt + $depositBalance + $legacyTax -
        ($reserve + $lastPpe + $lastNwc + $grantReceivables + $operatingLeaseAsset)
    return [pscustomobject]@{
        Sales=$sales; Cogs=$cogs; Opex=$opex; Tax=$normalizedTax; CashTax=$cashTax; Net=$netIncome
        Da=$da; GrossCapex=$grossCapex; CashGrants=$cashGrants; Capex=$capex; Wc=$wc
        CashGeneration=$operatingCashGeneration; InterestEarned=$interestEarned; Dividend=$dividendBeforeValuation
        Cash=$cash; Excess=$excess; Nwc=$workingCapital; Ppe=$lastPpe + $capex - $da + $stubTech
        LegacyTax=$legacyTax - $priorTaxPaidStub; StubTax=$stubTaxStock; OtherNet=$otherNet
        Equity=$operatingEquity + $netIncome - $operatingCashGeneration
    }
}

function Get-Depreciation($cohorts, [int]$year, [decimal]$tools, [decimal]$buildings,
                          [decimal]$life, [decimal]$stubCapex, [decimal]$lostBase) {
    [decimal]$result = $legacyPlantDandA * [math]::Max(0D, (1 - [decimal]0.105D * ($year - 1))) * (1 - $lostBase)
    if ($year -le $life) { $result += $stubCapex * [decimal]0.64D / $life }
    if ($year -ge 2) { $result += $stubCapex * [decimal]0.36D / $shellLife }
    for ($i = 0; $i -lt $cohorts.Count; $i++) {
        $age = $year - $cohorts[$i].Year
        if ($age -lt $life) { $result += $cohorts[$i].Tools / $life }
        if ($age -eq $life) { $result += $cohorts[$i].Tools / (2 * $life) }
        if ($age -ge 2) { $result += $cohorts[$i].Buildings / $shellLife }
    }
    return $result + $tools / (2 * $life)
}

function Get-OneOutcome([string]$id, [System.Collections.IDictionary]$a, [decimal]$rate,
                        [switch]$NoBorrow, [switch]$Hold) {
    $case = $cases[$id]
    $opening = Get-Stub $a
    [decimal]$growth = $a.TerminalGrowth
    [decimal]$returnOnNew = $rate
    if ($case.Moat) { $returnOnNew = [decimal]$a.MoatReturn }
    if ($rate -le $growth -or $returnOnNew -le 0) { throw 'Invalid terminal inputs.' }
    [decimal]$debt = $reportedDebt
    [decimal]$customerDeposit = $depositBalance
    [decimal]$taxDue = $opening.LegacyTax + $opening.StubTax
    [decimal]$grantDue = $grantReceivables
    [decimal]$equity = $opening.Equity
    [decimal]$nwc = $opening.Nwc
    [decimal]$ppe = $opening.Ppe
    [decimal]$carryforward = 0
    [decimal]$discount = 1
    [decimal]$pvExplicit = 0
    [decimal]$lastSales = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    $cohorts = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        [decimal]$progress = [decimal]$i / 9
        [decimal[]]$segmentSales = @(0,0,0,0,0)
        [decimal[]]$segmentCost = @(0,0,0,0,0)
        [decimal]$cashVariable = 0
        [decimal]$hbmSales = 0
        [decimal]$sales = 0
        for ($p = 0; $p -lt $products.Count; $p++) {
            $product = $products[$p]
            [decimal]$volume = [decimal]$product.Builds[$i] * [decimal]$product.Content[$i] * [decimal]$case.Supply[$i]
            [decimal]$price = [decimal]$product.Price[$i] * [decimal]$case.Market[$i]
            if ($year -ge 2 -and $p -lt 8) {
                $price *= 1 + ([decimal]$a.TerminalPrice - 1) * [decimal]$caseLateWeight[$i]
                if ($year -eq 2) { $price *= [decimal]$a.NearPeakPrice }
                if ($year -ge 3 -and $year -le 5) { $price *= 1 + [decimal]$a.Depth }
            }
            if ($p -eq 0) {
                $volume *= 1 + ([decimal]$a.StackContent - 1) * $progress
                $volume *= [decimal]$case.Win[$i]
                if ($id -eq 'D') {
                    $volume *= 1 + (([decimal]$a.HbmDesign / [decimal]0.20D) - 1) * [decimal]$caseLateWeight[$i]
                }
            }
            if ($case.Tier -eq 1) {
                [decimal]$tierLimit = $tierProduct[$p]
                if ($p -eq 0) { $tierLimit = [decimal]$a.Substitution }
                $volume *= 1 + ($tierLimit - 1) * $tierPath[$i]
            }
            if ($id -eq 'F') {
                $volume *= 1 + (([decimal]$a.TaiwanRecovery / [decimal]0.855D) - 1) * [decimal]$caseLateWeight[$i]
            }
            [decimal]$productRevenue = $p1Products[$p] * $volume * $price
            [decimal]$unitCost = [decimal]$product.Direct * (1 + ([decimal]$product.MatureCost - 1) * $progress) *
                (1 + ([decimal]$case.Cost - 1) * $progress) *
                (1 + ([decimal]$a.WaferCost - 1) * $progress)
            [decimal]$productCost = $p1Products[$p] * $volume * $unitCost
            if ($p -eq 0) { $hbmSales = $productRevenue }
            $sales += $productRevenue
            $cashVariable += $productCost
            $segmentSales[$product.Segment] += $productRevenue
            $segmentCost[$product.Segment] += $productCost
        }
        [decimal]$projectScale = $case.Cap[$i]
        [decimal]$grossCapex = ($sustaining[$i] + $conversion[$i] + $facilities[$i] + $packAndTools[$i]) * $projectScale
        $grossCapex *= 1 + ([decimal]$a.MatureCapex - 1) * [decimal]$caseLateWeight[$i]
        [decimal]$grants = $grantCash[$i] * (1 + ([decimal]$a.GrantCash - 1) * $progress)
        [decimal]$shell = $facilities[$i] * $projectScale
        [decimal]$fab = $fixedFab[$i] * [decimal]$case.Fab[$i] * (1 + ([decimal]$a.FixedFab - 1) * $progress)
        [decimal]$rdExpense = $rd[$i]
        [decimal]$sgaExpense = $sga[$i]
        [decimal]$sbc = $sbcCost[$i]
        if ($id -eq 'B') { $rdExpense *= 1 + [decimal]0.16D * $progress }
        if ($id -eq 'C') { $rdExpense *= 1 - [decimal]0.22D * $progress; $sgaExpense *= 1 - [decimal]0.18D * $progress }
        if ($id -eq 'D' -or $id -eq 'E') { $rdExpense *= 1 - [decimal]0.10D * $progress }
        if ($id -eq 'F' -and $year -ge 3 -and $year -le 6) { $sgaExpense += 1.2D }

        [decimal]$coxSbc = $sbc * [decimal]0.40D
        [decimal]$cashOpex = $rdExpense + $sgaExpense + $sbc - $coxSbc
        [decimal]$opex = $cashOpex
        [decimal]$assetLoss = 0
        [decimal]$lostBase = 0
        if ($id -eq 'F' -and $year -ge 3) { $lostBase = 0.28D }
        if ($id -eq 'F' -and $year -eq 3) { $assetLoss = 13 }
        [decimal]$incomeTaxRate = $baseTax[$i] + ([decimal]$a.Tax - [decimal]0.18D) * $progress
        [decimal]$netCapex = $grossCapex - $grants
        [decimal]$capexBeforeFade = $netCapex
        [decimal]$capitalizedTech = $priorCapitalizedTech + 0.138D * $progress
        [decimal]$depreciation = 0
        [decimal]$cogs = 0
        [decimal]$operating = 0
        [decimal]$targetNwc = 0
        [decimal]$ar = 0
        [decimal]$inventory = 0
        [decimal]$ap = 0
        [decimal]$pricingAccrual = 0
        [decimal]$payrollAccrual = 0
        [decimal]$inServiceShell = 0
        [decimal]$inServiceTools = 0
        for ($iteration = 0; $iteration -lt 6; $iteration++) {
            $inServiceShell = [math]::Max(0D, $shell - $grants * [decimal]0.60D)
            $inServiceTools = [math]::Max(0D, $netCapex - $inServiceShell)
            $depreciation = Get-Depreciation $cohorts $year $inServiceTools $inServiceShell $a.EquipmentLife $opening.Capex $lostBase
            $cogs = $cashVariable + $fab + $depreciation * [decimal]0.90D + $coxSbc
            $opex = $cashOpex + $depreciation * 0.10D
            $operating = $sales - $cogs - $opex

            if ($year -eq 1) {
                $depreciation = Get-QuarterSum $quarterDandA $p1QuarterFractions
                $cogs = Get-QuarterSum $quarterCogs $p1QuarterFractions
                $opex = Get-QuarterSum $quarterOpex $p1QuarterFractions
                $sbc = Get-QuarterSum $quarterSbc $p1QuarterFractions
                $netCapex = (Get-QuarterSum $quarterGrossCapex $p1QuarterFractions) -
                    (Get-QuarterSum $quarterNewGrants $p1QuarterFractions)
                $grossCapex = Get-QuarterSum $quarterGrossCapex $p1QuarterFractions
                $netCapex += $oldGrantCollections[$i]
                $grants = $grossCapex - $netCapex
                $inServiceShell = $netCapex * [decimal]0.31D
                $inServiceTools = $netCapex - $inServiceShell
                $operating = $sales - $cogs - $opex
            }

            $ar = $sales * ([decimal]$dso[$i] + ([decimal]$a.Dso - 46) * $progress) / 365
            $inventory = $cogs * [decimal]$dio[$i] / 365
            $ap = [math]::Max(0D, ($cogs - $depreciation * [decimal]0.90D)) * [decimal]$dpo[$i] / 365
            $pricingAccrual = $sales * [decimal]0.018D
            $payrollAccrual = $fab * [decimal]0.10D + $opex * [decimal]0.14D
            $targetNwc = $ar + $inventory - $ap - $pricingAccrual - $payrollAccrual

            if ($Hold -and $year -ge 9) {
                $reference = $rows[7]
                $cogs = $sales * $reference.Cogs / $reference.Sales
                $operating = $sales * $reference.Operating / $reference.Sales
                $opex = $sales - $cogs - $operating
                $depreciation = $sales * $reference.Da / $reference.Sales
                $targetNwc = $sales * $reference.Nwc / $reference.Sales
                $ar = $sales * $reference.Ar / $reference.Sales
                $inventory = $sales * $reference.Inventory / $reference.Sales
                $ap = $sales * $reference.Ap / $reference.Sales
                $netCapex = $sales * $reference.Capex / $reference.Sales
                $grossCapex = $netCapex + $grants
                break
            }
            if ($year -lt 9 -or $iteration -eq 5) { break }
            [decimal]$normalizedInvestment = $growth / $returnOnNew * $operating * (1 - $incomeTaxRate)
            [decimal]$requiredCapex = $depreciation + $normalizedInvestment - ($targetNwc - $nwc) - $capitalizedTech
            [decimal]$fade = 0.35D
            if ($year -eq 10) { $fade = 1 }
            $netCapex = [math]::Max(0D, $capexBeforeFade * (1 - $fade) + $requiredCapex * $fade)
            $grossCapex = $netCapex + $grants
        }

        [decimal]$interest = $debt * [decimal]$a.Interest
        [decimal]$ebt = $operating - $interest
        [decimal]$incomeTax = 0
        if ($ebt -gt 0) {
            [decimal]$appliedNol = [math]::Min($carryforward, $ebt * [decimal]0.80D)
            $carryforward -= $appliedNol
            $incomeTax = ($ebt - $appliedNol) * $incomeTaxRate
            if ($year -eq 1) { $incomeTax = [math]::Max(0D, $incomeTax - [decimal]$a.EarnedCredit) }
        } else {
            $carryforward += -$ebt * [decimal]0.60D
        }
        [decimal]$net = $ebt - $incomeTax
        [decimal]$taxRunoff = $oldTaxPayments[$i] + $newTaxAccrualRunoff[$i]
        [decimal]$wcInvestment = $targetNwc - $nwc + $taxRunoff
        [decimal]$otherInvestment = $capitalizedTech - $oldGrantCollections[$i]
        [decimal]$netInvestment = $netCapex - $depreciation + $wcInvestment + $otherInvestment
        [decimal]$borrow = 0
        if (-not $NoBorrow) { $borrow = [math]::Max(-$debt,$leverage * $netInvestment) }
        [decimal]$scheduledRefund = 0
        $depositIndex = $i - [int]$a.DepositTiming
        if ($depositIndex -ge 0 -and $depositIndex -lt 10) { $scheduledRefund = $depositRefunds[$depositIndex] }
        [decimal]$netBorrowing = $borrow - $scheduledRefund
        [decimal]$owner = $net + $depreciation - $netCapex - $wcInvestment - $otherInvestment + $netBorrowing

        $debt += $borrow
        $customerDeposit -= $scheduledRefund
        $ppe += $netCapex + $capitalizedTech - $depreciation - $assetLoss
        $nwc = $targetNwc
        $taxDue -= $taxRunoff
        $grantDue -= $oldGrantCollections[$i]
        $equity += $net - $owner - $assetLoss
        [decimal]$assets = $reserve + $ppe + $nwc + $grantDue + $operatingLeaseAsset + $opening.OtherNet
        [decimal]$liabilities = $debt + $customerDeposit + $taxDue
        [decimal]$balanceError = $assets - $liabilities - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000001D) { throw "Unbalanced $id period $year : $balanceError" }
        $discount /= 1 + $rate
        $pvExplicit += $owner * $discount

        [decimal[]]$segmentEbit = @(0,0,0,0,0)
        [decimal]$unallocated = -$sgaExpense - $sbc * [decimal]0.27D
        [decimal]$allocEbit = $operating - $unallocated
        [decimal]$residualCost = $sales - $cashVariable - $allocEbit
        for ($segment = 0; $segment -lt 5; $segment++) {
            [decimal]$physicalWeight = $segmentCost[$segment] / $cashVariable
            [decimal]$salesWeight = $segmentSales[$segment] / $sales
            $segmentEbit[$segment] = $segmentSales[$segment] - $segmentCost[$segment] -
                $residualCost * ([decimal]0.72D * $physicalWeight + [decimal]0.28D * $salesWeight)
        }
        [decimal]$salesGrowth = 0
        if ($year -gt 1) { $salesGrowth = $sales / $lastSales - 1 }
        $lastSales = $sales
        $cohorts.Add([pscustomobject]@{ Year=$year; Tools=$inServiceTools; Buildings=$inServiceShell })
        $rows.Add([pscustomobject]@{
            Id=$id; P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Hbm=$hbmSales; Cloud=$segmentSales[0]; Core=$segmentSales[1]; Mobile=$segmentSales[2]; Auto=$segmentSales[3]; Other=$segmentSales[4]; Sales=$sales
            CloudEbit=$segmentEbit[0]; CoreEbit=$segmentEbit[1]; MobileEbit=$segmentEbit[2]; AutoEbit=$segmentEbit[3]; OtherEbit=$segmentEbit[4]; Unallocated=$unallocated
            Cogs=$cogs; Opex=$opex; Rd=$rdExpense; Sga=$sgaExpense; Sbc=$sbc; Fab=$fab; Direct=$cashVariable
            Operating=$operating; Margin=$operating/$sales; Growth=$salesGrowth; Interest=$interest; Tax=$incomeTax; CashTax=$incomeTax+$taxRunoff; Net=$net; Da=$depreciation
            GrossCapex=$grossCapex; Grants=$grants; Capex=$netCapex; Wc=$wcInvestment; OtherInv=$otherInvestment; CapitalizedTech=$capitalizedTech
            Borrow=$borrow; Refund=$scheduledRefund; NetBorrow=$netBorrowing; Ocf=$owner; Pv=$owner*$discount
            Ppe=$ppe; Nwc=$nwc; Ar=$ar; Inventory=$inventory; Ap=$ap; PriceAccrual=$pricingAccrual; Payroll=$payrollAccrual
            GrantDue=$grantDue; TaxDue=$taxDue; Debt=$debt; Deposits=$customerDeposit; Cash=$reserve; LeaseAsset=$operatingLeaseAsset
            OtherOpNet=$opening.OtherNet; OpAssets=$assets; Liabilities=$liabilities; BookEquity=$equity; BalanceError=$balanceError
            Impairment=$assetLoss; Discount=$discount; Invest=$netInvestment
        })
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Sales * (1 + $growth)
    [decimal]$terminalEbit = $last.Operating * (1 + $growth)
    [decimal]$terminalInterest = $last.Debt * [decimal]$a.Interest
    [decimal]$terminalTaxRate = $a.Tax
    [decimal]$terminalNopat = $terminalEbit * (1 - $terminalTaxRate)
    [decimal]$terminalNet = ($terminalEbit - $terminalInterest) * (1 - $terminalTaxRate)
    [decimal]$reinvestShare = $growth / $returnOnNew
    [decimal]$terminalInvestment = $terminalNopat * $reinvestShare
    [decimal]$terminalBorrowing = $leverage * $terminalInvestment
    if ($NoBorrow) { $terminalBorrowing = 0 }
    [decimal]$terminalCash = $terminalNet - $terminalInvestment + $terminalBorrowing
    [decimal]$terminal = $terminalCash / ($rate - $growth)
    [decimal]$pvTerminal = $terminal * $discount
    [decimal]$value = ($pvExplicit + $pvTerminal + $opening.Excess) / $shares
    return [pscustomobject]@{
        Id=$id; Name=$case.Name; P=[decimal]$case.P; Rows=$rows.ToArray()
        Raw=$value; Payoff=[math]::Max(0D,$value); PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; Terminal=$terminal
        Excess=$opening.Excess; Rate=$rate; Return=$returnOnNew; ReinvestShare=$reinvestShare
        TerminalNopat=$terminalNopat; TerminalInvest=$terminalInvestment; TerminalCash=$terminalCash
        TerminalSales=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNet=$terminalNet; TerminalBorrow=$terminalBorrowing
        TerminalInterest=$terminalInterest; TerminalWc=$last.Nwc*$growth
        TerminalDa=$last.Da*(1+$growth); TerminalCapex=$last.Da*(1+$growth)+$terminalInvestment-$last.Nwc*$growth-$last.CapitalizedTech*(1+$growth)
    }
}

function Get-Weighted([System.Collections.IDictionary]$a) {
    [decimal]$value = [decimal]$restructuringP * $recovery
    foreach ($id in $cases.Keys) {
        $outcome = Get-OneOutcome $id $a $r
        $value += $outcome.P * $outcome.Payoff
    }
    return $value
}

function Get-Variant([System.Collections.IDictionary]$start, [string]$name, [decimal]$value) {
    $variant = [ordered]@{}
    foreach ($key in $start.Keys) { $variant[$key] = $start[$key] }
    $variant[$name] = $value
    return $variant
}

$assumptions = $final
if ($Version -eq 'Initial') { $assumptions = $initial }
$base = @(foreach ($id in $cases.Keys) { Get-OneOutcome $id $assumptions $r })
[decimal]$pTotal = $restructuringP
[decimal]$weighted = $restructuringP * $recovery
foreach($o in $base) { $pTotal += $o.P; $weighted += $o.P*$o.Payoff }
if ($pTotal -ne 1) { throw "Probabilities add to $pTotal" }
[decimal]$grossProceeds = $recoveryCash + $recoveryWorkingAssets + $recoveryPlants
[decimal]$claims = $reportedDebt + $recoveryRescueDebt + $depositBalance + $recoveryOtherClaims
[decimal]$unflooredRecovery = $grossProceeds - $recoveryProcessCost - $claims
[decimal]$eventDiscount = 1
for ($i = 0; $i -lt $recoveryPeriod; $i++) {
    $eventDiscount /= 1 + $r
}
$recoveryDetail = [pscustomobject]@{
    Period=$recoveryPeriod; Proceeds=$grossProceeds; ProcessCost=$recoveryProcessCost; Claims=$claims
    Unfloored=$unflooredRecovery; UnflooredPVPerShare=$unflooredRecovery*$eventDiscount/$shares; Value=$recovery
}
$folderName = '02-model-' + $Version.ToLowerInvariant()
$stem = Join-Path $PSScriptRoot $folderName
$opening = Get-Stub $assumptions
$recoveryDetail | ConvertTo-Json | Set-Content -Encoding utf8 "$stem-recovery.json"
$opening | ConvertTo-Json | Set-Content -Encoding utf8 "$stem-opening.json"
$base | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Encoding utf8 "$stem-schedules.csv"
$summary = foreach($o in $base) {
    $p5 = $o.Rows[4]
    $p10 = $o.Rows[9]
    [pscustomobject]@{
        Id=$o.Id; Name=$o.Name; P=$o.P; Raw=$o.Raw; Value=$o.Payoff; Weighted=$o.P*$o.Payoff
        Sales1=$o.Rows[0].Sales; Sales5=$p5.Sales; Sales10=$p10.Sales; Growth10=$p10.Growth
        Margin10=$p10.Margin; GrossCapex10=$p10.GrossCapex; NetCapex10=$p10.Capex; Da10=$p10.Da; Nwc10=$p10.Nwc; Invest10=$p10.Invest
        PvExplicit=$o.PvExplicit; PvTerminal=$o.PvTerminal; Excess=$o.Excess; R=$o.Return; ReinvestShare=$o.ReinvestShare
        TerminalSales=$o.TerminalSales; TerminalEbit=$o.TerminalEbit; TerminalInterest=$o.TerminalInterest
        TerminalNopat=$o.TerminalNopat; TerminalNet=$o.TerminalNet; TerminalInvest=$o.TerminalInvest
        TerminalBorrow=$o.TerminalBorrow; TerminalDa=$o.TerminalDa; TerminalWc=$o.TerminalWc; TerminalCapex=$o.TerminalCapex
        TerminalCash=$o.TerminalCash; TerminalValue=$o.Terminal
    }
}
$summary | Export-Csv -NoTypeInformation -Encoding utf8 "$stem-values.csv"
"Known check: 100 compounded twice at 10% = 121. Rate = $r. L = $leverage. IC = $contributedCapital"
"Estimated cash = $($opening.Cash). Excess assets = $($opening.Excess). Shares = $shares. Probability = $pTotal. Weighted value = $weighted."
$summary | Format-Table Id, P, Sales1, Sales5, Sales10, Growth10, Margin10, Raw, R, Invest10, TerminalInvest -AutoSize

if ($Full) {
    $sensitivity = foreach ($id in $cases.Keys) {
        [pscustomobject]@{
            Id=$id
            Minus100=(Get-OneOutcome $id $assumptions ($r - 0.01D)).Payoff
            Plus100=(Get-OneOutcome $id $assumptions ($r + 0.01D)).Payoff
            NoBorrow=(Get-OneOutcome $id $assumptions $r -NoBorrow).Payoff
            Hold=(Get-OneOutcome $id $assumptions $r -Hold).Payoff
        }
    }
    $sensitivity | Export-Csv -NoTypeInformation -Encoding utf8 "$stem-sensitivities.csv"
    $sensitivity | Format-Table -AutoSize
    $tests = foreach ($key in $ranges.Keys) {
        [decimal]$low = $ranges[$key][0]
        [decimal]$high = $ranges[$key][1]
        [decimal]$valueLow = Get-Weighted (Get-Variant $assumptions $key $low)
        [decimal]$valueHigh = Get-Weighted (Get-Variant $assumptions $key $high)
        [pscustomobject]@{
            Assumption=$key; Base=$assumptions[$key]; Low=$low; High=$high; ValueLow=$valueLow
            ValueHigh=$valueHigh; Span=[math]::Abs($valueHigh - $valueLow)
        }
    }
    $tests = @($tests | Sort-Object Span -Descending)
    $tests | Export-Csv -NoTypeInformation -Encoding utf8 "$stem-tests.csv"
    $tests | Format-Table -AutoSize
}





