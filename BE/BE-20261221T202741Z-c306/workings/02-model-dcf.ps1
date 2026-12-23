$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Blend($range, [double]$fraction) {
    return $range[0] + ($range[1] - $range[0]) * [Math]::Min(1.0, $fraction)
}

$b = $filedBalance
$elapsedQ4 = ($asOf - $filedDate).Days / ($fiscalEnd - $filedDate).Days
$restQ4 = 1.0 - $elapsedQ4
$nextFiscalWeight = ($asOf.AddYears(1) - $fiscalEnd).Days / 365.0
$q4Revenue = $fiscal26Revenue - $nineMonthRevenue
$q4Service = $q4Revenue - $q4ReportedProduct - $q4Install - $q4Power
$cashAtDate = $b.Cash + $elapsedQ4 * ($q4CashCfo - $q4Capex - $q4JVFunding - $q4FinancingPay) - $q4DebtPay
$excessCash = $cashAtDate - $minimumCash
$excessAssets = $excessCash + $optionProceeds
$bookDebt = $b.BookLoans + $b.LeaseFundingPV + $b.FinanceLease
$principalDebt = $b.FaceLoans + $b.LeaseFundingPV + $b.FinanceLease
$filedIC = $b.BookEquity + $bookDebt - ($b.Cash - $minimumCash)
$L = $bookDebt / $filedIC

$legacyAccountingOffset = $b.BookFinance - $b.LeaseFundingPV
$fixedOtherAssets = $b.Restricted + $b.OtherLT + $b.OperatingROU
$fixedOtherLiabilities = $b.OpLease + $b.OtherLiability - $b.NonCurrentFinanceLease + $b.DeferredJV + $legacyAccountingOffset
$initialAssets = [ordered]@{
    Cash=$minimumCash; AR=$b.AR; Contract=$b.Contract - $q4WcRelease * $elapsedQ4
    Inventory=$b.Inventory; Prepay=$b.CurrentPrepay + $b.LongVendor + $b.DeferredCost
}
$initialLiabilities = [ordered]@{
    AP=$b.AP; Accrual=$b.Accrual - $b.CurrentFinanceLease + $b.Warranty; Deposits=$b.Deposits
}
$openingPPE = $b.PPandE + ($q4Capex - $q4DA) * $elapsedQ4
$openingJV = $b.JV + $q4JVFunding * $elapsedQ4
$openingDebt = $principalDebt - $q4DebtPay - $q4FinancingPay * $elapsedQ4
$openingLegacy = $b.LeaseFundingPV + $b.FinanceLease - $q4FinancingPay * $elapsedQ4

function Sum-Values($table) { return ($table.Values | Measure-Object -Sum).Sum }

$startingWC = (Sum-Values $initialAssets) - (Sum-Values $initialLiabilities)
$startingIC = $startingWC + $openingPPE + $openingJV + $fixedOtherAssets - $fixedOtherLiabilities
$startingCommon = $startingIC - $openingDebt - $b.Minority
$baseRate = [double]$treasury
$averageCycleBurden = $cycleDrawdown * (1.0 + $cycleRecoveryCarry) / $normalizedCycleLength

function Get-OperatingPath($case) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $fleet = $initialServiceFleet
    $dcFleet = $initialDataFleet
    $priorOutput = 1200.0
    $pricePower = $powerPrice
    $capacity = $initialFactory
    $priorRevenue = $fiscal26Revenue
    $cycleCharge = 0.0
    $peakPreTrough = [double]::NegativeInfinity
    $lastPeriod = $case.MW.Count
    for ($i = 1; $i -le $lastPeriod; $i++) {
        $fraction = ($i - 1) / ($lastPeriod - 1)
        $costProgress = [Math]::Min(1.0, ($i-1) / $(if ($case.ID -eq 'B') { 14.0 } else { 7.5 }))
        $mw = [double]$case.MW[$i-1]
        $asp = [double]$case.Price[$i-1]
        $endingFleet = $fleet * $case.ServiceSurvival + $dcEnablement * ($mw * 0.8 + $priorOutput * 0.2)
        $endingDC = $dcFleet * $case.DCSurvival + $dcEnablement * $case.DC * ($mw * 0.8 + $priorOutput * 0.2)
        if ($case.ID -eq 'F' -and $i -in @(3,4)) {
            $endingFleet -= $fleet * 0.09
            $endingDC -= $dcFleet * 0.17
        }

        $product = $mw * $asp / 1000.0
        $installation = $mw * (Blend $case.InstallKW $costProgress) / 1000.0
        $service = (($fleet + $endingFleet) / 2) * $case.ServiceAttach * $servicePrice * [Math]::Pow(1.014, $i-1) / 1000.0
        $electricity = $case.PowerMWh * [Math]::Pow(0.98, $i-1) * $pricePower * [Math]::Pow(1.02, $i-1) / 1e6
        $unitCost = Blend $case.UnitCost $costProgress
        $productCost = $mw * $unitCost / 1000.0 + (Blend $case.FactoryFixed $fraction)
        $installCost = $installation / $installExecution
        $serviceCost = $service * (1 - (Blend $case.ServiceGM $costProgress))
        if ($case.FailCost -gt 0) {
            $serviceCost += $case.FailCost * @(0,0.15,1,0.66,0.36,0.18,0.10,0.05,0,0)[$i-1]
        }
        $powerCost = $electricity * .74

        if ($i -eq 1) {
            $product = $product * $nextFiscalWeight + ($q4ReportedProduct+$q4OracleAmort) * $restQ4
            $installation = $installation * $nextFiscalWeight + $q4Install * $restQ4
            $service = $service * $nextFiscalWeight + $q4Service * $restQ4
            $electricity = $electricity * $nextFiscalWeight + $q4Power * $restQ4
            $productCost = $productCost * $nextFiscalWeight + ($q4ReportedProduct * .653) * $restQ4
            $installCost = $installCost * $nextFiscalWeight + ($q4Install * 1.03) * $restQ4
            $serviceCost = $serviceCost * $nextFiscalWeight + ($q4Service * .818) * $restQ4
            $powerCost = $powerCost * $nextFiscalWeight + ($q4Power * .74) * $restQ4
        }

        $revenue = $product+$installation+$service+$electricity
        $scale = [Math]::Max(.75, $revenue / 6000)
        $fixedOpexFactor = 1.0
        if ($i -gt 3 -and $case.ID -in @('C','D','E','F')) { $fixedOpexFactor = .94 }
        $rd = Blend @(($case.RnD[0]*[Math]::Pow($scale,.48)*$fixedOpexFactor), ($case.RnD[1]*$revenue)) $costProgress
        $sales = Blend @(($case.Sales[0]*[Math]::Pow($scale,.56)*$fixedOpexFactor), ($case.Sales[1]*$revenue)) $costProgress
        $ga = Blend @(($case.GA[0]*[Math]::Pow($scale,.53)*$fixedOpexFactor), ($case.GA[1]*$revenue)) $costProgress
        # Replace the stock compensation embedded in the historical cost base with the forecast amount.
        $sbc = (Blend $case.Sbc $costProgress) * $revenue
        $originalSbc = $revenue * .038
        $factorySbc = ($sbc - $originalSbc) * .18
        $productCost += $factorySbc
        $rd += ($sbc - $originalSbc) * .25
        $sales += ($sbc - $originalSbc) * .22
        $ga += ($sbc - $originalSbc) * .35
        # Spread the next mature cycle's cost over its full duration after the explicit trough and recovery.
        $cycleProvision = $averageCycleBurden * [Math]::Min(1.0,[Math]::Max(0.0,($i-5)/4.0)) * $revenue
        $productCost += $cycleProvision
        $ebit = $revenue - $productCost - $installCost - $serviceCost - $powerCost - $rd - $sales - $ga
        if ($i -lt $case.Trough) { $peakPreTrough = [Math]::Max($peakPreTrough, $ebit / $revenue) }
        if ($i -eq $case.Trough) {
            $cycleCharge = [Math]::Max(0.0, $ebit - ($peakPreTrough - $cycleDrawdown) * $revenue)
            $productCost += $cycleCharge
            $ebit -= $cycleCharge
        }
        if ($i -eq $case.Trough + 1) {
            $productCost += $cycleCharge * $cycleRecoveryCarry
            $ebit -= $cycleCharge * $cycleRecoveryCarry
        }

        $newCapacity = [Math]::Max($capacity, $mw / $assetUtilization)
        if ($i -gt $case.Trough -and $case.ID -in @('C','D','E','F')) {
            # Redeploy or idle existing lines, avoiding a second purchase of old capacity.
            $newCapacity = [Math]::Max($newCapacity, $capacity)
        }
        $growthPlant = ($newCapacity - $capacity) * $case.FactoryCost
        $customerPriceAccounting = 0.0
        if ($i -le $oracleAmortSchedule.Count) { $customerPriceAccounting = $oracleAmortSchedule[$i-1] }
        if ($i -eq 1) { $customerPriceAccounting += $q4OracleAmort*$restQ4 }
        $rows.Add([pscustomobject]@{
            Year=$i; MW=$mw; ASP=$asp; UnitCost=$unitCost; Product=$product; Install=$installation; Service=$service; Power=$electricity
            Revenue=$revenue; ProductCost=$productCost; InstallCost=$installCost; ServiceCost=$serviceCost; PowerCost=$powerCost
            RD=$rd; Sales=$sales; GA=$ga; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue; Growth=$revenue/$priorRevenue-1
            OracleAmort=$customerPriceAccounting; Fleet=$endingFleet; DCFleet=$endingDC; Capacity=$newCapacity; GrowthPlant=$growthPlant
            CycleCost=$cycleProvision + $(if ($i -eq $case.Trough) { $cycleCharge } elseif ($i -eq $case.Trough+1) { $cycleCharge*$cycleRecoveryCarry } else { 0.0 })
        })
        $priorOutput = $mw
        $capacity = $newCapacity
        $fleet = $endingFleet
        $dcFleet = $endingDC
        $priorRevenue = $revenue
    }
    return $rows.ToArray()
}

function New-TaxPool {
    return @{Old=$federalOldNol; New=$federalNewNol; State=$stateNol; DisallowedInterest=0.0}
}

function Measure-CashTax($pool, $point, [double]$interest, [double]$pretax, [double]$da) {
    $deductionRoom = [Math]::Max(0.0, .30 * ($point.EBIT + $da))
    $requestedInterest = $interest + $pool.DisallowedInterest
    $allowedInterest = [Math]::Min($deductionRoom, $requestedInterest)
    $pool.DisallowedInterest = $requestedInterest - $allowedInterest
    $taxable = $pretax + $interest - $allowedInterest
    if ($point.Year -eq 5) { $pool.Old = [Math]::Max(0.0,$pool.Old - 175.0) }
    if ($point.Year -eq 9) { $pool.Old = [Math]::Max(0.0,$pool.Old - 400.0) }

    if ($taxable -le 0.0) {
        $pool.New -= $taxable
        $pool.State -= $taxable
        return $cashTaxMinimum
    }

    $oldUsed = [Math]::Min($taxable,$pool.Old)
    $pool.Old -= $oldUsed
    $fedBase = $taxable - $oldUsed
    $newUsed = [Math]::Min($fedBase*$newNolLimit,$pool.New)
    $pool.New -= $newUsed
    $stateUsed = [Math]::Min($taxable*$stateLimit,$pool.State)
    $pool.State -= $stateUsed
    $tax = ($fedBase-$newUsed)*$federalTax + ($taxable-$stateUsed)*$otherTax
    return [Math]::Max($cashTaxMinimum,$tax - $creditUsed)
}

function Invoke-EquityDcf($case, $operating, [double]$discount, [string]$sensitivity) {
    $pool = New-TaxPool
    $ppe = $openingPPE
    $wc = $startingWC
    $jv = $openingJV
    $common = $startingCommon
    $debt = $openingDebt
    $cheap = $zeroCoupon
    $green = $greenPrincipal
    $legacy = $openingLegacy
    $financeInterest = $baseRate + $case.Spread
    $peak = $operating | Sort-Object -Property @{Expression='Margin';Descending=$true}, Year | Select-Object -First 1
    $peakRatios = $null
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $fiscal26Revenue
    $lastPeriod = $operating.Count
    foreach ($point in $operating) {
        $i = $point.Year
        $fraction = ($i-1)/($lastPeriod-1)
        $ratioProgress = [Math]::Min(1.0, ($i-1)/7.0)
        $revenue = $point.Revenue
        $ebit = $point.EBIT
        $totalCost = $revenue - $ebit - $point.RD - $point.Sales - $point.GA
        $episodicWc = 0.0
        if ($i -eq $case.Trough) { $episodicWc = $case.DelayWc }
        if ($i -eq $case.Trough + 1) { $episodicWc = $case.DelayWc*.40 }

        $assets = [ordered]@{
            Cash=[Math]::Max($minimumCash, $openingCashRate*$revenue)
            AR=$revenue*(Blend $case.ReceivableDays $ratioProgress)/365
            Contract=$revenue*((Blend $case.ContractRatio $ratioProgress)+$episodicWc)
            Inventory=$point.ProductCost*((Blend $case.InventoryDays $ratioProgress)/365+$episodicWc)
            Prepay=$point.ProductCost*(Blend $case.VendorRatio $ratioProgress)+.045*$revenue
        }
        $liabilities = [ordered]@{
            AP=$totalCost*(Blend $case.APDays $ratioProgress)/365
            Accrual=$revenue*(.105+($case.FailCost/10000)*[Math]::Max(0,1-([Math]::Abs($i-3)/4)))
            Deposits=$revenue*(Blend $case.DepositRatio $ratioProgress)
        }
        $da = $ppe * $firstReplacementSpend
        # Include in-service depreciation on part of the capacity additions in the current year.
        $da += $point.GrowthPlant * .045
        $steadyWeight = [Math]::Min(1.0,[Math]::Max(0.0,($i-4)/5.0))
        $capex = [Math]::Max(0.86*$da + .012*$revenue + $point.GrowthPlant, $case.SteadyCapex*$revenue*$steadyWeight)
        if ($i -eq 1) {
            $capex = $capex*$nextFiscalWeight + $q4Capex*$restQ4
            $da = $da*$nextFiscalWeight + $q4DA*$restQ4
        }

        if ($sensitivity -eq 'Peak' -and $i -eq $peak.Year) {
            $peakRatios = @{EBIT=$point.Margin; Capex=$capex/$revenue; DA=$da/$revenue; Assets=@{}; Liabilities=@{}}
            foreach ($key in $assets.Keys) { $peakRatios.Assets[$key] = $assets[$key]/$revenue }
            foreach ($key in $liabilities.Keys) { $peakRatios.Liabilities[$key] = $liabilities[$key]/$revenue }
        }
        if ($null -ne $peakRatios) {
            $ebit = $revenue*$peakRatios.EBIT
            $da = $revenue*$peakRatios.DA
            $capex = $revenue*$peakRatios.Capex
            foreach ($key in @($assets.Keys)) { $assets[$key] = $revenue*$peakRatios.Assets[$key] }
            foreach ($key in @($liabilities.Keys)) { $liabilities[$key] = $revenue*$peakRatios.Liabilities[$key] }
        }

        $assetWC = Sum-Values $assets
        $liabilityWC = Sum-Values $liabilities
        $newWC = $assetWC - $liabilityWC
        $deltaWC = $newWC - $wc
        $jvIncome = $jv * .035
        $jvDeposit = $case.JVRate * $revenue
        $netInvestment = $capex - $da + $deltaWC + $jvDeposit

        $interest = [Math]::Max(0,$debt-$cheap-$green-$legacy)*$financeInterest + $green*$greenCoupon + $legacy*$legacyLeaseRate + $standbyFee
        # Refinance the cheap and green opening balances at face, with only the post-maturity share of interest in the year of replacement.
        if ($i -eq 3) { $interest += $green * ($financeInterest-$greenCoupon) * .50 }
        if ($i -eq 4) { $interest += $cheap * $financeInterest * (40.0/365.0) }
        $pretax = $ebit + $jvIncome - $interest
        $tax = Measure-CashTax $pool $point $interest $pretax $da
        $nci = [Math]::Min(18.0,.0015*$revenue)
        $ni = $pretax - $tax - $nci
        $gaapProxy = $ni - $point.OracleAmort - (.0055*$revenue*$([Math]::Max(0,1-($i-1)/6))) - $([Math]::Min(12.5,$cheap*.005))

        $borrow = $netInvestment*$L
        $borrowingLimit = 0.0
        if ($i -lt 4) {
            $borrowingLimit = [Math]::Max(0.0, $openingDebt + $revolverLeft - $debt)
        } else {
            $supportedDebt = [Math]::Min($case.MatureDebtCap*($ebit+$da), $ebit/($minimumInterestCoverage*$financeInterest))
            $borrowingLimit = [Math]::Max(0.0,$supportedDebt-$debt)
        }
        if ($borrow -gt 0) { $borrow = [Math]::Min($borrow,$borrowingLimit) }
        $scheduledPrincipal = [Math]::Min($legacy, @(17.930,12.270,7.642,5.889,4.063,3.0,3.0,3.0,3.0,3.0)[[Math]::Min($i-1,9)])
        if ($sensitivity -eq 'NoNewBorrowing') { $borrow = [Math]::Min(0.0,$borrow) - $scheduledPrincipal }
        $requiredRefiPaydown = 0.0
        if ($i -eq 4) {
            $nextEbit = $operating[$i].EBIT
            if ($null -ne $peakRatios) { $nextEbit = $peakRatios.EBIT*$operating[$i].Revenue }
            $refiLimit = [Math]::Max(0.0,$nextEbit/($minimumInterestCoverage*$financeInterest))
            $requiredRefiPaydown = [Math]::Max(0.0,$debt+$borrow-$refiLimit)
            $borrow -= $requiredRefiPaydown
        }
        if ($i -eq 3) { $green = 0.0 }
        if ($i -eq 4) { $cheap = 0.0 }
        $legacy -= $scheduledPrincipal
        $minimumDebt = $cheap+$green+$legacy
        $borrow = [Math]::Max($minimumDebt - $debt,$borrow)
        $newDebt = $debt + $borrow
        $fcfe = $ni - $netInvestment + $borrow
        $pv = $fcfe / [Math]::Pow(1+$discount,$i)

        $newPPE = $ppe + $capex - $da
        $newJV = $jv + $jvDeposit
        $newCommon = $common + $ni - $fcfe
        $bsAssets = $assetWC + $newPPE + $newJV + $fixedOtherAssets
        $bsLiabilities = $liabilityWC + $fixedOtherLiabilities + $newDebt
        $bsGap = $bsAssets - $bsLiabilities - $newCommon - $b.Minority
        if ([Math]::Abs($bsGap) -gt .000001) { throw "Operating balance sheet does not balance for $($case.ID) period $i." }

        $rows.Add([pscustomobject]@{
            ID=$case.ID; Period=$i; Date=$asOf.AddYears($i).ToString('yyyy-MM-dd'); MW=$point.MW; Price=$point.ASP; VariableCostPerKW=$point.UnitCost
            CapacityMW=$point.Capacity; LiveServiceMW=$point.Fleet; LiveDataMW=$point.DCFleet; Product=$point.Product; Installation=$point.Install
            Service=$point.Service; Electricity=$point.Power; Revenue=$revenue; Growth=$revenue/$priorRevenue-1; ProductCost=$point.ProductCost
            InstallationCost=$point.InstallCost; ServiceCost=$point.ServiceCost; ElectricityCost=$point.PowerCost; RD=$point.RD; Sales=$point.Sales
            GA=$point.GA; SBCIncluded=$point.SBC; CostAdjustmentFromPeak=$ebit-$point.EBIT; EBIT=$ebit; EBITMargin=$ebit/$revenue
            OracleNoncashAmort=$point.OracleAmort; JVIncome=$jvIncome; Interest=$interest; Pretax=$pretax; CashTax=$tax; CommonNI=$ni; GAAPProxyCommonNI=$gaapProxy
            MinorityIncome=$nci; NOPAT=$ebit*(1-$federalTax-$otherTax); OldFederalNOL=$pool.Old; NewFederalNOL=$pool.New; StateNOL=$pool.State
            Capex=$capex; DA=$da; WcInvestment=$deltaWC; OtherInvestment=$jvDeposit; NetInvestment=$netInvestment; NetBorrowing=$borrow; OwnerCF=$fcfe
            PresentValue=$pv; Cash=$assets.Cash; AR=$assets.AR; ContractAssets=$assets.Contract; Inventory=$assets.Inventory; Prepaid=$assets.Prepay
            AP=$liabilities.AP; AccruedAndWarranty=$liabilities.Accrual; Deposits=$liabilities.Deposits; NWC=$newWC; PPandE=$newPPE; JV=$newJV
            OtherOperatingAssets=$fixedOtherAssets; OtherOperatingLiabilities=$fixedOtherLiabilities; OperatingAssets=$bsAssets; TotalLiabilities=$bsLiabilities
            NCIEquity=$b.Minority; CommonEquity=$newCommon; ClosingDebt=$newDebt; BalanceCheck=$bsGap
            DebtLimit=$borrowingLimit; RefinancePaydown=$requiredRefiPaydown; CycleCost=$point.CycleCost
            PreTaxInterestCoverage=$([Math]::Round($ebit/[Math]::Max(.1,$interest),2))
        })
        $wc=$newWC; $ppe=$newPPE; $jv=$newJV; $common=$newCommon; $debt=$newDebt; $priorRevenue=$revenue
    }

    $end = $rows[-1]
    $R = $discount + $case.RSpread
    $terminalEBIT = $end.EBIT * (1+$g)
    $terminalNOPAT = $terminalEBIT*(1-$federalTax-$otherTax)
    $terminalTax = ($terminalEBIT + $jv*.035 - ($debt*$financeInterest+$standbyFee))*($federalTax+$otherTax)
    $terminalIncome = $terminalEBIT + $jv*.035 - ($debt*$financeInterest+$standbyFee) - $terminalTax - $end.MinorityIncome*(1+$g)
    $terminalNetInvestment = ($g/$R)*$terminalNOPAT
    $terminalDA = $end.DA*(1+$g)
    $terminalWCInvestment = $end.NWC*$g
    $terminalOtherInvestment = $end.OtherInvestment*(1+$g)
    $terminalCapex = $terminalDA+$terminalNetInvestment-$terminalWCInvestment-$terminalOtherInvestment
    $terminalBorrowing = $L*$terminalNetInvestment
    if ($sensitivity -eq 'NoNewBorrowing') { $terminalBorrowing = 0.0 }
    $terminalOwnerCF = $terminalIncome-$terminalNetInvestment+$terminalBorrowing
    $terminalValue = $terminalOwnerCF/($discount-$g)
    $terminalPV = $terminalValue/[Math]::Pow(1+$discount,$lastPeriod)
    $explicitPV = ($rows | Measure-Object PresentValue -Sum).Sum
    return [pscustomobject]@{
        ID=$case.ID; Sensitivity=$sensitivity; Rows=$rows.ToArray(); Value=($explicitPV+$terminalPV+$excessAssets)/$shares
        Equity=$explicitPV+$terminalPV+$excessAssets; ExplicitPV=$explicitPV; TerminalPV=$terminalPV; TerminalValue=$terminalValue
        TerminalRevenue=$end.Revenue*(1+$g); TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalTax=$terminalTax
        TerminalNI=$terminalIncome; TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalCF=$terminalOwnerCF; TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWCInvestment=$terminalWCInvestment
        TerminalOtherInvestment=$terminalOtherInvestment; TerminalInterest=$debt*$financeInterest+$standbyFee
        R=$R; NOPATReinvested=$g/$R; PeakYear=$peak.Year; PeakMargin=$peak.Margin
    }
}

function Invoke-Restructuring([double]$discount) {
    $gCase = $restructuring
    $proceeds = $gCase.ResidualCash+$gCase.Receivable*$gCase.ReceivableRecovery+$gCase.Inventory*$gCase.InventoryRecovery+$gCase.SaleEBITDA*$gCase.DistressedMultiple+$gCase.Other
    $claims = $gCase.FundedDebt+$gCase.PriorityTradeAndLease+$gCase.RejectedSupply+$gCase.Admin
    $unfloored = $proceeds-$claims
    $unflooredPV = $unfloored/[Math]::Pow(1+$discount,$gCase.ResolutionYear)
    return [pscustomobject]@{Proceeds=$proceeds; Claims=$claims; Unfloored=$unfloored; UnflooredPV=$unflooredPV; UnflooredPerShare=$unflooredPV/$shares; Value=[Math]::Max(0.0,$unflooredPV)/$shares}
}

$valuations = [System.Collections.Generic.List[object]]::new()
$sensitivityTable = [System.Collections.Generic.List[object]]::new()
$allRows = [System.Collections.Generic.List[object]]::new()
foreach ($case in $cases) {
    $operating = @(Get-OperatingPath $case)
    $base = Invoke-EquityDcf $case $operating $rate 'Base'
    $low = Invoke-EquityDcf $case $operating ($rate-.01) 'LowerRate'
    $high = Invoke-EquityDcf $case $operating ($rate+.01) 'HigherRate'
    $noBorrow = Invoke-EquityDcf $case $operating $rate 'NoNewBorrowing'
    $peak = Invoke-EquityDcf $case $operating $rate 'Peak'
    foreach ($row in $base.Rows) { $allRows.Add($row) }
    $sizeGap5 = $base.Rows[4].Revenue / $case.Size5 - 1
    $sizeGap10 = $base.Rows[9].Revenue / $case.Size10 - 1
    if ([Math]::Abs($sizeGap5) -gt .25 -or [Math]::Abs($sizeGap10) -gt .25) { throw "Forecast size for $($case.ID) is outside its documented evidence range." }
    if ([Math]::Abs($base.Rows[-1].Growth-$g) -gt .02) { throw "Last-year growth of $($case.ID) must converge." }
    $valuations.Add([pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Value=$base.Value; Equity=$base.Equity; ExplicitPV=$base.ExplicitPV
        TerminalPV=$base.TerminalPV; TerminalValue=$base.TerminalValue; TerminalRevenue=$base.TerminalRevenue; TerminalEBIT=$base.TerminalEBIT
        TerminalNOPAT=$base.TerminalNOPAT; TerminalTax=$base.TerminalTax; TerminalNI=$base.TerminalNI; TerminalNetInvestment=$base.TerminalNetInvestment
        TerminalBorrowing=$base.TerminalBorrowing; TerminalCF=$base.TerminalCF; TerminalCapex=$base.TerminalCapex; TerminalDA=$base.TerminalDA
        TerminalWCInvestment=$base.TerminalWCInvestment; TerminalOtherInvestment=$base.TerminalOtherInvestment; TerminalInterest=$base.TerminalInterest
        R=$base.R; NOPATReinvested=$base.NOPATReinvested; CapexRatio=$base.Rows[-1].Capex/$base.Rows[-1].Revenue
        DARatio=$base.Rows[-1].DA/$base.Rows[-1].Revenue; RDRatio=$base.Rows[-1].RD/$base.Rows[-1].Revenue; WCRatio=$base.Rows[-1].NWC/$base.Rows[-1].Revenue
        LastMargin=$base.Rows[-1].EBITMargin; LastGrowth=$base.Rows[-1].Growth; LastPeriod=$base.Rows.Count; PeakYear=$base.PeakYear
        PeakMargin=$base.PeakMargin; Size5=$case.Size5; Size10=$case.Size10; Revenue5=$base.Rows[4].Revenue; Revenue10=$base.Rows[9].Revenue
        SizeGap5=$sizeGap5; SizeGap10=$sizeGap10
    })
    $sensitivityTable.Add([pscustomobject]@{ID=$case.ID; LowerRate=$low.Value; HigherRate=$high.Value; NoBorrow=$noBorrow.Value; Peak=$peak.Value})
}

$gValue = Invoke-Restructuring $rate
$valuations.Add([pscustomobject]@{ID='G';Name=$restructuring.Name;Probability=$restructuring.Probability;Value=$gValue.Value;Equity=0.0})
$sensitivityTable.Add([pscustomobject]@{ID='G';LowerRate=(Invoke-Restructuring ($rate-.01)).Value;HigherRate=(Invoke-Restructuring ($rate+.01)).Value;NoBorrow=$gValue.Value;Peak=$gValue.Value})
$weightTotal = ($valuations | Measure-Object Probability -Sum).Sum
if ([Math]::Abs($weightTotal-1) -gt .00000001) { throw 'Probability sum must be 1.' }
$weightedValue = ($valuations | ForEach-Object { $_.Probability * $_.Value } | Measure-Object -Sum).Sum

$allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$valuations | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-values.csv')
$sensitivityTable | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$gValue | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-restructuring.csv')

'r={0:N6}, shares={1:N6}m, excess assets={2:N3}m, L={3:P5} ({4:N3}m/{5:N3}m)' -f $rate,$shares,$excessAssets,$L,$bookDebt,$filedIC
'Date bridge {0:N3}m filed cash to {1:N3}m modeled cash. Q4 CFO {2:N3}m. Remaining FY26 and FY27 fractions {3:P4} and {4:P4}.' -f $b.Cash,$cashAtDate,$q4CashCfo,$restQ4,$nextFiscalWeight
'Opening NWC={0:N3}m, economic operating capital={1:N3}m, principal financing debt={2:N3}m, common capital={3:N3}m' -f $startingWC,$startingIC,$openingDebt,$startingCommon
'Equipment revenue cross-check, Fit/FuelCell {0:N0} USD/kW and AEP/Cheyenne {1:N0} USD/kW.' -f ($fitRevenue*1000/$fitDeliveredMW),($aepEquipmentValue*1000/$aepNetMW)
$valuations | Format-Table ID, Probability, Value, ExplicitPV, TerminalPV, Revenue5, Revenue10, LastPeriod, LastMargin, LastGrowth
$sensitivityTable | Format-Table -AutoSize
$gValue | Format-List
'Probability-weighted value {0:N2} per share' -f $weightedValue
