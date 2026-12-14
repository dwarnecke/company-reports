param([switch]$ShowDrivers)
$ErrorActionPreference = 'Stop'
# Import only the recorded decimal driver inputs, with no forecast code.
$original = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$start = $original.IndexOf('# USD millions')
$finish = $original.IndexOf('function Get-Max')
if ($start -lt 0 -or $finish -le $start) { throw 'The input boundary changed.' }
. ([scriptblock]::Create($original.Substring($start, $finish-$start)))
$rate = $treasury+$premium
$denominator = 198.153678d+1d
$cashForOps = 110d+51d
$surplus = 195d-12d-$cashForOps
$loanShare = 2200d/(2200d+1354d-(195d-$cashForOps))
$baseWorking = (605d+707d+471d)-(238d+706d)
$baseOther = (126d+290d)-(58d+87d+74d+473d)
# Note 9 fair values of designated investment and financing hedges.
$designatedCurrentAssets = 44d
$designatedCurrentLiabilities = 9d
$designatedNoncurrentAssets = 12d
$designatedNoncurrentLiabilities = 76d
$operatingWorking = $baseWorking-$designatedCurrentAssets+$designatedCurrentLiabilities
$operatingOther = $baseOther-$designatedNoncurrentAssets+$designatedNoncurrentLiabilities
$operatingBookAdjustment = $operatingWorking-$baseWorking+$operatingOther-$baseOther
$operatingLoanShare = 2200d/(2200d+1354d+$operatingBookAdjustment-(195d-$cashForOps))
$groups = @(@(0,1),@(2),@(3,4),@(5))
$growthTerminal = 0.025d
$inflationPremium = 0.004d
$testDiscount = 100d/(1.10d*1.10d)
if ($testDiscount -lt 82.6446d -or $testDiscount -gt 82.6447d) { throw 'Known discount check failed.' }
if (($prob.A+$prob.B+$prob.C+$prob.D) -ne 1d) { throw 'Probability total is not one.' }
if ($ShowDrivers) { "Discount $rate, common $denominator, excess $surplus, L $loanShare, NWC $baseWorking." }

function Bound-Min([decimal]$a,[decimal]$b) {
    if ($a -lt $b) { return $a }
    return $b
}
function Bound-Max([decimal]$a,[decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}
function Sum-Decimal($items) {
    $sum = 0d
    foreach ($item in $items) { $sum += [decimal]$item }
    return $sum
}

function Audit-Operations([string]$id, [decimal]$discountRate, [int]$stage, [string]$variant) {
    $factor = 1d
    if ($id -eq 'D') {
        $recoverable = 132d + 605d*0.75d + 707d*0.38d + (471d-75d)*0.16d +
            845d*0.45d + 290d*0.10d + 700d
        if ($stage -ge 4) {
            $recoverable -= $designatedCurrentAssets*0.16d+$designatedNoncurrentAssets*0.10d
        }
        $residual = $recoverable-2200d-300d-100d
        for ($t=1; $t -le 3; $t++) { $factor *= 1d+$discountRate }
        $raw = $residual/$factor/$denominator
        return [pscustomobject]@{Value=(Bound-Max 0d $raw);Raw=$raw;Recovery=$residual;Assets=$recoverable}
    }
    $openingWorking = $baseWorking
    $openingOther = $baseOther
    $openingBookAdjustment = 0d
    $financing = $loanShare
    if ($stage -ge 4) {
        $openingWorking = $operatingWorking
        $openingOther = $operatingOther
        $openingBookAdjustment = $operatingBookAdjustment
        $financing = $operatingLoanShare
    }
    if ($variant -eq 'NoBorrowing') { $financing = 0d }
    $loan = 2200d
    $priorWorking = $openingWorking
    $plantBook = 845d
    $amortBook = 574d
    $fixedIntangible = 241d+1136d
    $otherBook = $openingOther
    $equity = 1354d-195d+$cashForOps+$openingBookAdjustment
    $shieldLeft = 20d
    $rows = [System.Collections.Generic.List[object]]::new()
    $prices = [decimal[]]@(1d,1d,1d,1d,1d,1d)
    $runRate = [decimal[]]$fy26Sales.Clone()
    $cadUse = $runRate[1]*$cadServicesMix
    $cadInstall = $runRate[1]-$cadUse
    $inputIndex = 1d
    $wageIndex = 1d
    $explicit = 0d
    for ($period=1; $period -le 10; $period++) {
        $ix = $period-1
        $wageIndex *= 1.02d
        if ($period -le 3) { $inputIndex *= 1.02d+$inflationPremium } else { $inputIndex *= 1.02d }
        $actual = [decimal[]]::new(6)
        for ($k=0; $k -lt 6; $k++) {
            $startRevenue = $runRate[$k]
            $annualPrice = $price[$id][$k]*(1d-$priceConvergence[$ix]) + $maturePricing[$k]*$priceConvergence[$ix]
            $multiple = 1d+$annualPrice
            $prices[$k] *= $multiple
            if ($k -eq 5) {
                $unitMultiple = (1d+$wellPatient[$ix])*(1d+$wellUse)
            } else {
                $unitMultiple = 1d+$baseVolume[$id][$k][$ix]
            }
            if ($k -eq 1) {
                $usageMultiple = 1.009d
                if ($id -eq 'A') { $usageMultiple = 1.045d }
                if ($stage -lt 2) {
                    $unitMultiple = $unitMultiple*(1d-$cadServicesMix)+$usageMultiple*$cadServicesMix
                }
            }
            if ($stage -ge 2 -and $k -eq 1) {
                $nextInstalls = $cadInstall*$unitMultiple*$multiple
                $nextUse = $cadUse*$usageMultiple*$multiple
                if ($period -eq 1) {
                    $nextInstalls += $quarterSales[$k]*(1d-$cadServicesMix)*$quarterEndFraction*(1d-$unitMultiple*$multiple)
                    $nextUse += $quarterSales[$k]*$cadServicesMix*$quarterEndFraction*(1d-$usageMultiple*$multiple)
                }
                $actual[$k] = $nextInstalls+$nextUse
                if ($period -eq 3) {
                    $actual[$k] = $cadInstall*(1d-$closure[$k])+$cadUse*(1d-0.055d)
                }
                $cadInstall = $nextInstalls
                $cadUse = $nextUse
                $runRate[$k] = $cadInstall+$cadUse
            } else {
                $next = $startRevenue*$unitMultiple*$multiple
                if ($period -eq 1) {
                    $next += $quarterSales[$k]*20d/92d*(1d-$unitMultiple*$multiple)
                }
                $runRate[$k] = $next
                $actual[$k] = $next
                if ($k -lt 5 -and $period -eq 3) {
                    $drop = $closure[$k]
                    if ($k -eq 1) { $drop = $drop*(1d-$cadServicesMix)+0.055d*$cadServicesMix }
                    $actual[$k] = $startRevenue*(1d-$drop)
                }
            }
            if ($k -lt 5 -and $period -eq 4) { $actual[$k] *= 1d-$reopenGap[$k] }
        }
        $saleNow = $id -eq 'C' -and $period -eq 2
        $wellFraction = 1d
        if ($saleNow) { $wellFraction = 0.92d }
        if ($id -eq 'C' -and $period -gt 2) { $wellFraction = 0d }
        $actual[5] *= $wellFraction
        $revenue = Sum-Decimal $actual
        $earned = 60d*$recoveryProgress[$ix]*$wageIndex*@{A=1d;B=0.76d;C=0.82d}[$id]
        $incomeBySegment = [decimal[]]::new(4)
        $segmentSales = [decimal[]]::new(4)
        $cost = [decimal[]]::new(4)
        for ($seg=0; $seg -lt 4; $seg++) {
            $revs = 0d
            $volumeReported = 0d
            $volumeNormal = 0d
            $priceAtBaseMix = 0d
            $normalDollars = 0d
            foreach ($k in $groups[$seg]) {
                $revs += $actual[$k]
                $volumeReported += $actual[$k]/$prices[$k]
                $volumeNormal += $runRate[$k]/$prices[$k]
                $normalDollars += $runRate[$k]
                $priceAtBaseMix += $prices[$k]*$fy26Sales[$k]/$baselineSegment[$seg]
            }
            if ($stage -lt 1) {
                $volumeReported = $revs/$priceAtBaseMix
                $volumeNormal = $normalDollars/$priceAtBaseMix
            }
            $fixedScaling = $wageIndex*(0.68d+0.32d*$volumeNormal/$baselineSegment[$seg])
            if ($seg -eq 3) { $fixedScaling *= $wellFraction }
            $costPremium = 0d
            $savings = 0d
            if ($seg -lt 3) {
                $costPremium = $costFade[$ix]+@{A=-0.008d;B=0.004d;C=0.004d}[$id]*$recoveryProgress[$ix]
                $savings = $earned*$baselineSegment[$seg]/3140d
            }
            $product = $volumeReported*$variableProduct[$seg]*$inputIndex+$revs*$costPremium+$plant[$seg]*$fixedScaling-0.11d*$savings
            $selling = $revs*$variableSelling[$seg]+$field[$seg]*$fixedScaling-0.26d*$savings
            $general = $admin[$seg]*$fixedScaling-0.10d*$savings
            $development = $research[$seg]*$revs+0.09d*$savings
            $cost[0] += $product
            $cost[1] += $selling
            $cost[2] += $general
            $cost[3] += $development
            $incomeBySegment[$seg] = $revs-$product-$selling-$general-$development
            $segmentSales[$seg] = $revs
        }
        $headOffice = 297d*$wageIndex*(0.85d+0.15d*$revenue/3500d)-0.53d*$earned
        if ($id -eq 'C') { $headOffice -= 60d*$carveoutSavings[$ix]*$wageIndex }
        $transitional = 0d
        if ($period -eq 1) { $transitional = 18d }
        if ($period -eq 2) { $transitional = 4d }
        if ($id -eq 'C' -and $period -eq 3) { $transitional = 12d }
        if ($id -eq 'C' -and $period -eq 4) { $transitional = 6d }
        $amortization = Bound-Min $amortBook $amortPlan[$ix]
        $ebit = (Sum-Decimal $incomeBySegment)-$headOffice-6d-$transitional-$amortization
        $depreciation = $revenue*($deprProfile[$ix]+$deprRatio[$id]-0.038d)
        $capex = $revenue*$capRatios[$id][$ix]
        $da = $depreciation+$amortization
        $closingWorking = $revenue*($openingWorking/3500d*(1d-$workingFade[$ix])+$workingTarget[$id]*$workingFade[$ix])
        if ($period -eq 3) { $closingWorking += 32d }
        if ($period -ge 9) {
            $stableCapex = $da+$growthTerminal/$rate*$ebit*0.75d-$closingWorking*$growthTerminal/(1d+$growthTerminal)-8d
            if ($period -eq 9) { $capex = 0.60d*$capex+0.40d*$stableCapex } else { $capex = $stableCapex }
        }
        if ($variant -eq 'Freeze' -and $period -gt 7) {
            $anchor = $rows[6]
            $scale = $revenue/$anchor.Revenue
            $frozenEbit = $anchor.EBIT*$scale
            $cost[0] += $ebit-$frozenEbit
            $ebit = $frozenEbit
            $capex = $anchor.Capex*$scale
            $da = $anchor.DA*$scale
            $depreciation = $da-$amortization
            $closingWorking = $anchor.NWC*$scale
        }
        $disposal = 0d
        $soldWorking = 0d
        $bookDisposed = 0d
        $dealPaydown = 0d
        if ($saleNow) {
            $soldWorking = 40d
            $bookDisposed = 450d
            $disposal = 900d
            $dealPaydown = Bound-Min $disposal ($loan-550d)
        }
        $deltaWorking = $closingWorking-$priorWorking+$soldWorking
        $organic = $capex-$da+$deltaWorking+8d
        $extraPrincipal = 0d
        if ($id -eq 'B' -and $stage -lt 3) { $extraPrincipal = 550d*$BRepaymentShares[$ix] }
        $netDebt = $organic*$financing-$dealPaydown-$extraPrincipal
        $juniorCoupon = 0.089d
        if ($period -lt 4) { $juniorCoupon = 0.08375d }
        if ($period -eq 4) { $juniorCoupon = (275d*0.08375d+90d*0.089d)/365d }
        $interest = ($loan-550d)*$senior[$id][$ix]+550d*$juniorCoupon
        $profitBeforeTax = $ebit-$interest
        $taxMin = 26d
        if ($id -eq 'C' -and $period -gt 2) { $taxMin = 20d }
        $tax = Bound-Max $taxMin ($profitBeforeTax*0.25d)
        $shield = Bound-Min 5d (Bound-Min $shieldLeft ($tax-$taxMin))
        $tax -= $shield
        $shieldLeft -= $shield
        $netProfit = $profitBeforeTax-$tax
        $owner = $netProfit-$organic+$disposal+$netDebt
        $factor *= 1d+$discountRate
        $pvalue = $owner/$factor
        $explicit += $pvalue
        $plantBook += $capex-$depreciation
        $amortBook -= $amortization
        $otherBook += 8d
        if ($saleNow) {
            $plantBook -= 60d
            $amortBook -= 15d
            $fixedIntangible -= 335d
            $otherBook -= $bookDisposed-60d-15d-335d-$soldWorking
        }
        $loan += $netDebt
        $equity += $netProfit+$disposal-$bookDisposed-$owner
        $netCapital = $cashForOps+$closingWorking+$plantBook+$amortBook+$fixedIntangible+$otherBook
        $difference = $netCapital-$loan-$equity
        if ($difference -gt 0.00000001d -or $difference -lt -0.00000001d) { throw "Unbalanced $id P$period." }
        $priorWorking = $closingWorking
        $rows.Add([pscustomobject]@{
            ID=$id; P=$period; Revenue=$revenue; Equipment=$actual[0]; CAD=$actual[1]; CTS=$segmentSales[0]
            EDS=$segmentSales[1]; OIS=$segmentSales[2]; Well=$segmentSales[3]; CTSEBIT=$incomeBySegment[0]
            EDSEBIT=$incomeBySegment[1]; OISEBIT=$incomeBySegment[2]; WellEBIT=$incomeBySegment[3]
            Product=$cost[0]; Selling=$cost[1]; Admin=$cost[2]; Research=$cost[3]; Corporate=$headOffice
            Transition=$transitional; Amort=$amortization; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest
            Tax=$tax; NetIncome=$netProfit; DA=$da; Capex=$capex; WCI=$deltaWorking; Other=8d-$disposal
            Borrowing=$netDebt; OCF=$owner; PV=$pvalue; NWC=$closingWorking; PPE=$plantBook
            Intangible=$amortBook+$fixedIntangible; OtherNet=$otherBook; OpCapital=$netCapital
            Cash=$cashForOps; Debt=$loan; Equity=$equity; BalanceCheck=$difference
        })
    }
    $year10 = $rows[9]
    $nextRevenue = $year10.Revenue*(1d+$growthTerminal)
    $nextEBIT = $nextRevenue*$year10.Margin
    $nextNopat = 0.75d*$nextEBIT
    $terminalNetInvestment = $nextNopat*$growthTerminal/$discountRate
    $terminalDebtShare = $financing*$terminalNetInvestment
    $terminalInterest = ($loan-550d)*$senior[$id][9]+550d*0.089d
    $minimumTax = 26d*(1d+$growthTerminal)
    if ($id -eq 'C') { $minimumTax = 20d*(1d+$growthTerminal) }
    $terminalNI = $nextEBIT-$terminalInterest-(Bound-Max $minimumTax (0.25d*($nextEBIT-$terminalInterest)))
    $terminalCash = $terminalNI-$terminalNetInvestment+$terminalDebtShare
    $terminalValue = $terminalCash/($discountRate-$growthTerminal)
    $terminalPV = $terminalValue/$factor
    $perShare = ($explicit+$terminalPV+$surplus)/$denominator
    $check = $surplus+$terminalPV
    $separateDenom = 1d
    foreach ($row in $rows) {
        $separateDenom *= 1d+$discountRate
        $cashAsComponents = $row.NetIncome+$row.DA-$row.Capex-$row.WCI-$row.Other+$row.Borrowing
        if ([math]::Abs($cashAsComponents-$row.OCF) -gt 0.000000001d) { throw 'Cash flow does not tie.' }
        if ([math]::Abs($row.Revenue-($row.CTS+$row.EDS+$row.OIS+$row.Well)) -gt 0.000000001d) { throw 'Revenue does not tie.' }
        if ([math]::Abs($row.EBIT-($row.Revenue-$row.Product-$row.Selling-$row.Admin-$row.Research-$row.Corporate-$row.Transition-$row.Amort-6d)) -gt 0.000000001d) { throw 'EBIT does not tie.' }
        $check += $cashAsComponents/$separateDenom
    }
    if ([math]::Abs($check/$denominator-$perShare) -gt 0.000000001d) { throw 'DCF verification failed.' }
    $nextDA = $year10.DA*(1d+$growthTerminal)
    $nextWCI = $year10.NWC*$growthTerminal
    $nextOther = 8d*(1d+$growthTerminal)
    $nextCapex = $terminalNetInvestment+$nextDA-$nextWCI-$nextOther
    return [pscustomobject]@{
        Value=(Bound-Max 0d $perShare); Raw=$perShare; Annual=$rows.ToArray(); ExplicitPV=$explicit
        TerminalPV=$terminalPV; TerminalValue=$terminalValue; TermCash=$terminalCash; TermNI=$terminalNI
        NOPAT=$nextNopat; Reinvestment=$terminalNetInvestment; TermBorrowing=$terminalDebtShare
        NextDA=$nextDA; NextWCI=$nextWCI; NextOther=$nextOther; NextCapex=$nextCapex
    }
}

$priorValuation = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv')
$priorAnnual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$valuationRows = [System.Collections.Generic.List[object]]::new()
$changes = [System.Collections.Generic.List[object]]::new()
$lastValues = @{}
for ($phase=0; $phase -le 4; $phase++) {
    $weighted = 0d
    foreach ($id in $prob.Keys) {
        $result = Audit-Operations $id $rate $phase 'Base'
        if ($phase -eq 0) {
            $prior = $priorValuation | Where-Object ID -eq $id
            if ([math]::Abs($result.Raw-[decimal]$prior.Raw) -gt 0.000000001d) { throw "Old DCF did not reproduce for $id. $($result.Raw)" }
            foreach ($row in $result.Annual) {
                $published = $priorAnnual | Where-Object { $_.ID -eq $row.ID -and [int]$_.P -eq $row.P }
                foreach ($auditField in @('Revenue','EBIT','Capex','DA','WCI','NetIncome','OCF','Borrowing','OpCapital','Debt','Equity','PV')) {
                    if ([math]::Abs($row.$auditField-[decimal]$published.$auditField) -gt 0.00000001d) {
                        throw "Old row did not reproduce for $id P$($row.P) field $auditField."
                    }
                }
            }
        } else {
            $old = $lastValues[$id]
            if ($old.Raw -ne $result.Raw) {
                $changes.Add([pscustomobject]@{
                    Finding="F$phase"; ID=$id; From=$old.Value; To=$result.Value; RawFrom=$old.Raw; RawTo=$result.Raw
                    Contribution=($result.Value-$old.Value)*$prob[$id]
                })
            }
        }
        $lastValues[$id] = $result
        $valuationRows.Add([pscustomobject]@{
            Stage=$phase; ID=$id; Probability=$prob[$id]; Value=$result.Value; Raw=$result.Raw
            ExplicitPV=$result.ExplicitPV; TerminalPV=$result.TerminalPV; TerminalValue=$result.TerminalValue
            TerminalCash=$result.TermCash; TermNI=$result.TermNI; NOPAT=$result.NOPAT; Reinvestment=$result.Reinvestment
            TermBorrowing=$result.TermBorrowing; NextCapex=$result.NextCapex
        })
        $weighted += $prob[$id]*$result.Value
    }
    "Stage $phase weighted $weighted"
}
$annual = foreach ($id in @('A','B','C')) { $lastValues[$id].Annual }
$valuationRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$changes | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv')
$annual | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$sensitivities = foreach ($id in $prob.Keys) {
    $lower = Audit-Operations $id ($rate-0.01d) 4 'Base'
    $higher = Audit-Operations $id ($rate+0.01d) 4 'Base'
    $zero = Audit-Operations $id $rate 4 'NoBorrowing'
    $held = Audit-Operations $id $rate 4 'Freeze'
    [pscustomobject]@{
        ID=$id; Minus100=$lower.Value; Plus100=$higher.Value; NoBorrowing=$zero.Value; Freeze=$held.Value
        RawMinus100=$lower.Raw; RawPlus100=$higher.Raw; RawNoBorrowing=$zero.Raw; RawFreeze=$held.Raw
    }
}
$sensitivities | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
$valuationRows | Format-Table Stage,ID,Value,Raw,ExplicitPV,TerminalPV -AutoSize
$changes | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize





