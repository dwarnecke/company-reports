param([switch]$NoFiles)
$ErrorActionPreference = 'Stop'
# Original driver inputs only. The rebuild never reads a model schedule, valuation output, or formula script.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Primary-source inputs for sequential corrections.
$premiumPerBbl = 5.16
$palomaCombinedCurrentAssets = 1238.275
$palomaCombinedCurrentLiabs = 2322.390
$financialCurrentAssets = 19.339 + 58.357 + 6.815
$financialCurrentLiabs = 647.266 + 198.376 + 80.386 + 69.242
$investingPayables = 180.994 + 27.804 + 4.470
$guidanceTransportPerBoe = 1.40
$guidanceProductionTax = .09

function LegacyCollar($price, $floor, $cap) {
    [Math]::Max(0, $floor - $price) - [Math]::Max(0, $price - $cap)
}

function CollarPayoff([double]$reference, [double]$put, [double]$call) {
    return [Math]::Min($call, [Math]::Max($put, $reference)) - $reference
}

function Rebuild-OperatingYears([string]$caseId, [int]$version) {
    $assumption = $cases[$caseId]
    $portfolioOil = $q4.Oil
    $portfolioGas = $q4.Gas
    $midGrowthPlant = 0.0
    $wellWoodford = @(0,.04,.11,.18,.25,.29,.32,.34,.35,.35)
    $inventory = @(1,1,.97,.92,.87,.83,.81,.80,.80,.80)
    $accessible = @(1,.99,.92,.90,.89,.90,.91,.92,.93,.93)
    $waterAvailability = @(1,.95,.75,.71,.71,.73,.75,.77,.78,.78)
    $collar = if ($version -ge 4) { 'CollarPayoff' } else { 'LegacyCollar' }
    $price2027 = $assumption.Wti[0] * (1 + $inflation)
    $premiumCash = $reportedHedges.Q4CallPremiumProxy
    if ($version -ge 1) { $premiumCash = $reportedHedges.Q4CallVolume * $premiumPerBbl }
    for ($year = 1; $year -le 10; $year++) {
        $j = $year - 1
        $days = ($valuationDate.AddYears($year) - $valuationDate.AddYears($j)).Days
        $inflator = [Math]::Pow(1 + $inflation, $year)
        $oilYield = $assumption.OilWell
        $gasYield = $assumption.GasWell
        $dcCost = $units.WellDce * $assumption.WellCost
        $water = 1.0
        switch ($caseId) {
            'U' {
                $oilYield += .05 * $wellWoodford[$j]
                $gasYield += 1.55 * $wellWoodford[$j]
                $dcCost += $assumption.WoodfordExtraDce * $wellWoodford[$j]
            }
            'I' {
                $oilYield *= $inventory[$j]
                $gasYield *= .70 + .30 * $inventory[$j]
            }
            'M' {
                $oilYield *= $accessible[$j]
                $gasYield *= $accessible[$j]
                $water = $waterAvailability[$j]
            }
        }
        $portfolioOil += $assumption.Wells[$j] * $oilYield - $units.OilDecline * $portfolioOil
        $portfolioGas += $assumption.Wells[$j] * $gasYield - $units.GasDecline * $portfolioGas
        $wti = $assumption.Wti[$j] * $inflator
        $henry = ($commonHenry[$j] + $assumption.AdjGas) * $inflator
        $oilPrice = $wti + $units.OilBasis * $inflator
        $gasPrice = $units.ResidueShare * ($henry + $commonBasis[$j] * $inflator) +
            $units.NglYield * $units.NglWtiFraction * $wti
        $boe = ($portfolioOil + $portfolioGas / 6) * $days / 1000
        $upSales = ($portfolioOil * $oilPrice + $portfolioGas * $gasPrice) * $days / 1000
        $processedGas = $assumption.MidGas[$j]
        $handledOil = $q4.OilThrough * (.20 + .80 * $portfolioOil / $q4.Oil)
        $handledWater = $q4.WaterThrough * (.28 + .72 * $portfolioOil / $q4.Oil) * $water
        $upInvestment = $assumption.Wells[$j] * $dcCost * $inflator
        $midInvestment = $assumption.MidCap[$j] * $inflator
        $hedge = 0.0
        $stubOperatingCostAdjustment = 0.0
        if ($year -eq 1) {
            $stubShare = 12 / 365
            $stubBoe = .012 * ($q4.Oil + $q4.Gas / 6)
            $stubGasPrice = $units.ResidueShare * ($q4.Henry + $q4.GasBasis) +
                $units.NglYield * $units.NglWtiFraction * $q4.Wti
            $stubSales = .012 * ($q4.Oil * ($q4.Wti + $units.OilBasis) + $q4.Gas * $stubGasPrice)
            $boe = $boe * (1 - $stubShare) + $stubBoe
            $upSales = $upSales * (1 - $stubShare) + $stubSales
            $processedGas += ($q4.GasThrough - $processedGas) * $stubShare
            $handledOil += ($q4.OilThrough - $handledOil) * $stubShare
            $handledWater += ($q4.WaterThrough - $handledWater) * $stubShare
            $upInvestment = $upInvestment * (1 - $stubShare) + $q4.Dc * 12 / 92
            $midInvestment = $midInvestment * (1 - $stubShare) +
                $q4.MidNet * 12 / 92 / (1 - $outsideShare * $midFinancingShare)
            $hedge = (6.164 * (& $collar $q4.Wti 52.75 66.36) +
                13.8 * (& $collar $q4.Henry 3.50 6.70) +
                6.118 * [Math]::Max(0.0, $q4.Wti - 100) - $premiumCash +
                13.8 * (-2.52 - $q4.Waha)) * 12 / 92 + .114 * 12 * (-.37 - $q4.Hsc)
            for ($quarter = 0; $quarter -lt 4; $quarter++) {
                $quarterPrice = $reportedHedges.WtiQuarters2027[$quarter] + $price2027 - 78.85
                $hedge += .01 * $reportedHedges.DaysInP1[$quarter] * (& $collar $quarterPrice 55 76)
            }
            if ($version -ge 3) {
                $stubOperatingCostAdjustment = ($guidanceTransportPerBoe - $units.Transport * $inflator) * $stubBoe +
                    ($guidanceProductionTax - $units.ProductionTax) * $stubSales
            }
        } elseif ($year -eq 2) {
            $hedge = .12 * (& $collar (70.94 + $price2027 - 78.85) 55 76)
        }
        if ($year -le 3) {
            $daysHsc = @(353,366,285)[$j]
            $hedge += .114 * $daysHsc * (-.37 - $commonHsc[$j])
        }
        $grossFees = ($processedGas * $units.MidGasFee + $handledOil * $units.MidOilFee +
            $handledWater * $units.MidWaterFee) * $days / 1000 * $inflator
        $grossFees += (110 - 20 * $j / 9) * $inflator
        $externalFees = $grossFees * ($assumption.MidExternal + .04 * (1 - [Math]::Exp(-$j / 3)))
        $gasPurchased = $units.MarketingGasThrough * (.65 + .35 * $portfolioGas / $q4.Gas) * $days / 1000
        $merchantSales = $gasPurchased * $units.MarketingGrossHenryFraction * $henry
        $merchantMargin = $gasPurchased * $units.MarketingSpread * $inflator
        $lease = (154 + (4 + $assumption.LeaseAdj * [Math]::Min(1, $j / 3)) * $boe) * $inflator
        $upDep = (15.30 + $assumption.DaAdj * [Math]::Min(1, $j / 4)) * $boe * $inflator
        $midUtil = .58 * $processedGas / 715 + .37 * $handledWater / 420 + .05 * $handledOil / 39
        $midCosts = (158 + 143 * $midUtil + 25 * [Math]::Sqrt($midUtil)) * $inflator
        $midDep = 90 * $inflator + .045 * ($midGrowthPlant + .50 * $midInvestment)
        $midGrowthPlant += $midInvestment - 65 * $inflator
        $oilGasEbit = $upSales - ($grossFees - $externalFees) - $lease - $upDep - .079 * $upSales -
            ($($units.Transport + $units.Plugging) * $boe + 20) * $inflator + .30 * $merchantMargin - $stubOperatingCostAdjustment
        $midEbit = $grossFees + .70 * $merchantMargin - $midCosts - $midDep
        $corp = (94 + 40 + 2) * $inflator
        $sales = $upSales + $externalFees + $merchantSales
        [pscustomobject]@{
            Period=$year; Year=2026+$year; CPI=$inflator; Oil=$portfolioOil; Gas=$portfolioGas
            BOE=$boe; UpSales=$upSales; MidSales=$externalFees; Merchant=$merchantSales
            Sales=$sales; Ebit=$oilGasEbit + $midEbit - $corp; MidEbit=$midEbit; GrossFees=$grossFees
            Hedge=$hedge; UpDep=$upDep; MidDep=$midDep; Dep=$upDep + $midDep + 2*$inflator
            UpCapital=$upInvestment; MidCapital=$midInvestment; Capital=$upInvestment + $midInvestment + 5*$inflator
            Acreage=$assumption.Acre[$j]*$inflator
        }
    }
}

function Rebuild-Equity($operations, [double]$growth, [double]$rate, [string]$caseId,
    [int]$version, [bool]$noIncrement = $false, [bool]$peakRatios = $false) {
    $parent = $parentDebtOpen
    $sub = $midDebtOpen
    $working = -260.0
    if ($version -ge 2) {
        $working = ($palomaCombinedCurrentAssets - $financialCurrentAssets) -
            ($palomaCombinedCurrentLiabs - $financialCurrentLiabs - $investingPayables)
    }
    $openingCash = $minimumCash + $restricted
    $fixed = $openingFixed
    $deferred = $openingDeferredTax
    $minorityEquity = $openingNciEquity
    $commonEquity = $fixed + $openingCash + $working + $openingOtherOperatingNet - $deferred - $parent - $sub - $minorityEquity
    $midWorking = 690 * -.035
    $nol = 97.3 / 2
    $credit = 10.4 / 2
    $stateLoss = 10.0 / 2
    $stateCreditBalance = 4.3 / 2
    $peak = $operations | Sort-Object @{Expression={$_.Ebit / $_.Sales};Descending=$true},Period | Select-Object -First 1
    $projection = foreach ($source in $operations) {
        $a = $source.PSObject.Copy()
        $ratio = $a.Sales / $peak.Sales
        if ($peakRatios -and $a.Period -ge $peak.Period) {
            foreach ($field in @('Ebit','MidEbit','Dep','UpDep','MidDep','Capital','UpCapital','MidCapital')) {
                $a.$field = $peak.$field * $ratio
            }
        }
        $minorityIncome = .49 * (.92 * $a.MidEbit - $midRate * $sub)
        $interest = $parentRate * $parent + $midRate * $sub
        $beforeTax = $a.Ebit + $a.Hedge - $interest - $minorityIncome
        $timing = .80 * ($a.UpCapital + $a.Acreage - $a.UpDep) +
            .40 * .92 * .51 * ($a.MidCapital - $a.MidDep)
        $taxable = $beforeTax - $timing
        $zero = if ($version -ge 4) { 0.0 } else { 0 }
        $lossUsed = [Math]::Min($nol, [Math]::Max($zero, .80 * $taxable))
        $nol = $nol - $lossUsed + [Math]::Max($zero, -$taxable)
        $fedTax = [Math]::Max($zero, ($taxable - $lossUsed) * $nationalTax)
        $fedCreditUsed = [Math]::Min($credit, .5 * $fedTax)
        $credit -= $fedCreditUsed
        $stateLossUsed = [Math]::Min($stateLoss, [Math]::Max($zero, .25 * $taxable))
        $stateLoss -= $stateLossUsed
        $stateTax = [Math]::Max($zero, ($bookTax - $nationalTax) * ($taxable - $stateLossUsed))
        $stateCreditUsed = [Math]::Min($stateCreditBalance, .5 * $stateTax)
        $stateCreditBalance -= $stateCreditUsed
        $cashTax = $fedTax - $fedCreditUsed + $stateTax - $stateCreditUsed
        $newWorking = -.066 * $a.Sales
        $newMidWorking = -.035 * $a.GrossFees
        if ($peakRatios -and $a.Period -gt $peak.Period) { $newMidWorking = -.035 * $peak.GrossFees * $ratio }
        $deltaW = $newWorking - $working
        $totalInvest = $a.Capital - $a.Dep + $a.Acreage + $deltaW
        $jvInvest = .92 * ($a.MidCapital - $a.MidDep + $newMidWorking - $midWorking)
        $netToCommon = $totalInvest - .49 * $jvInvest
        $parentRaise = $leverage * ($totalInvest - $jvInvest)
        $subRaise = $leverage * $jvInvest
        if ($noIncrement) { $parentRaise = 0; $subRaise = 0 }
        if ($a.Period -eq 1 -and $caseId -eq 'L') { $parentRaise -= 700 }
        $parent += $parentRaise
        $sub += $subRaise
        $debtToCommon = $parentRaise + .51 * $subRaise
        $bookIncome = $beforeTax - $bookTax * $beforeTax
        $cashIncome = $beforeTax - $cashTax
        $fcfe = $cashIncome - $netToCommon + $debtToCommon
        $minorityInvestment = $outsideShare * $jvInvest
        $minorityBorrowing = $outsideShare * $subRaise
        $minorityFCFE = $minorityIncome - $minorityInvestment + $minorityBorrowing
        $fixed += $a.Capital + $a.Acreage - $a.Dep
        $deferred += $bookTax*$beforeTax - $cashTax
        $commonEquity += $bookIncome - $fcfe
        $minorityEquity += $minorityIncome - $minorityFCFE
        $assets = $fixed + $openingCash + $units.NwcAssets*$a.Sales
        $claims = $units.NwcLiab*$a.Sales - $openingOtherOperatingNet + $deferred + $parent + $sub + $commonEquity + $minorityEquity
        $balanceError = $assets - $claims
        if ([Math]::Abs($balanceError) -gt .00001) { throw "Balance difference for $caseId P$($a.Period) $balanceError" }
        $working = $newWorking
        $midWorking = $newMidWorking
        [pscustomobject]@{
            Period=$a.Period; Year=$a.Year; Revenue=$a.Sales; EBIT=$a.Ebit; Margin=$a.Ebit/$a.Sales
            EandPSales=$a.UpSales; MidSales=$a.MidSales; Marketing=$a.Merchant; Oil=$a.Oil; Gas=$a.Gas; BOE=$a.BOE
            Capex=$a.Capital; DA=$a.Dep; Acreage=$a.Acreage; DeltaWC=$deltaW; Interest=$interest
            MinorityNI=$minorityIncome; CashTax=$cashTax; CashNI=$cashIncome; BookNI=$bookIncome; Assets=$assets; Claims=$claims; BalanceError=$balanceError; ParentDebt=$parent; MidDebt=$sub; CommonBook=$commonEquity
            Hedge=$a.Hedge; CommonInvestment=$netToCommon; CommonBorrowing=$debtToCommon
            OwnerCash=$fcfe; PV=$fcfe/[Math]::Pow(1+$rate,$a.Period); EBITCommon=$a.Ebit-.49*.92*$a.MidEbit
        }
    }
    $end = $projection[-1]
    $nextEbit = $end.EBITCommon * (1 + $growth)
    $nextNopat = $nextEbit * .75
    $nextIncome = .75 * ($nextEbit - $parentRate*$parent - .51*$midRate*$sub)
    $nextInvest = $growth / $rate * $nextNopat
    $nextDebt = $leverage * $nextInvest
    if ($noIncrement) { $nextDebt = 0 }
    $nextFcfe = $nextIncome - $nextInvest + $nextDebt
    $pvTerminal = $nextFcfe / ($rate - $growth) / [Math]::Pow(1 + $rate,10)
    $pvExplicit = ($projection | Measure-Object PV -Sum).Sum
    [pscustomobject]@{
        Value=($pvTerminal+$pvExplicit)/$shares; Years=$projection; Peak=$peak.Period
        Nopat=$nextNopat; TerminalIncome=$nextIncome; TerminalInvest=$nextInvest; TerminalBorrow=$nextDebt
        TerminalCash=$nextFcfe; ExplicitPV=$pvExplicit; TerminalPV=$pvTerminal
        Size5=$projection[4].Revenue/$operations[4].CPI; Size10=$end.Revenue/$operations[9].CPI
    }
}

$stages = foreach ($id in $cases.Keys) {
    $c = $cases[$id]
    $results = foreach ($stage in 0..4) {
        $paths = @(Rebuild-OperatingYears $id $stage)
        Rebuild-Equity $paths $c.G $discount $id $stage
    }
    $base, $premium, $openingWC, $stubRates, $corrected = $results
    $finalPaths = @(Rebuild-OperatingYears $id 4)
    $lower = Rebuild-Equity $finalPaths $c.G ($discount-.01) $id 4
    $upper = Rebuild-Equity $finalPaths $c.G ($discount+.01) $id 4
    $debtOff = Rebuild-Equity $finalPaths $c.G $discount $id 4 $true
    $peak = Rebuild-Equity $finalPaths $c.G $discount $id 4 $false $true
    if (!$NoFiles) {
        $base.Years | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-rebuilt.csv") -NoTypeInformation
        $corrected.Years | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-corrected.csv") -NoTypeInformation
    }
    [pscustomobject][ordered]@{
        ID=$id; Name=$c.Name; P=[decimal]$c.Probability; Rebuilt=$base.Value; F1=$premium.Value
        F2=$openingWC.Value; F3=$stubRates.Value; F4=$corrected.Value; Minus=$lower.Value; Plus=$upper.Value
        NoBorrow=$debtOff.Value; Peak=$peak.Value; PeakYear=$corrected.Peak
        Value=[Math]::Round([decimal]$corrected.Value,2,[MidpointRounding]::AwayFromZero)
        P1Rev=$corrected.Years[0].Revenue; P2Rev=$corrected.Years[1].Revenue
        P1Book=$corrected.Years[0].BookNI; P2Book=$corrected.Years[1].BookNI
        P1Cash=$corrected.Years[0].CashNI; P2Cash=$corrected.Years[1].CashNI
        P1BOE=$corrected.Years[0].BOE*1000/365; P5=$corrected.Size5; P10=$corrected.Size10
        ExplicitPV=$corrected.ExplicitPV; TerminalPV=$corrected.TerminalPV; TerminalCash=$corrected.TerminalCash
        TerminalNI=$corrected.TerminalIncome; TerminalNIvest=$corrected.TerminalInvest
        TerminalBorrow=$corrected.TerminalBorrow; Nopat=$corrected.Nopat
    }
}

$jvLiquidation = [Math]::Max(0.0, 350*5.5-$midDebtOpen-60) * .51
$unfloored = 422.748*8 + 500 + 70 + $jvLiquidation - ($parentDebtOpen+275+220+225+100)
$floor = [Math]::Max(0.0, $unfloored) / ($shares * [Math]::Pow(1+$discount,2))
$default = [pscustomobject]@{
    ID='D'; Name='Borrowing Base Failure'; P=[decimal]$defaultInputs.Probability; Rebuilt=$floor; F1=$floor; F2=$floor; F3=$floor; F4=$floor
    Minus=$floor; Plus=$floor; NoBorrow=$floor; Peak=$floor; Value=[decimal]$floor
    P1Rev=0; P2Rev=0; P1Book=0; P2Book=0; P1Cash=0; P2Cash=0
}
$complete = @($stages) + @($default)
$weightCheck = [decimal]0
$printedValue = [decimal]0
foreach ($c in $complete) {
    $weightCheck += $c.P
    $printedValue += $c.P * $c.Value
}
if ($weightCheck -ne [decimal]1) { throw ("Invalid weights: $weightCheck " + (($complete | ForEach-Object { "[$($_.ID)=$($_.P)]" }) -join " ")) }
if (!$NoFiles) {
    $complete | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.csv') -NoTypeInformation
    $jsonRows = foreach ($c in $complete) {
        '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $c.Name,$c.P,$c.Value
    }
    '[' + "`r`n" + ($jsonRows -join ",`r`n") + "`r`n]" |
        Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ASCII
}
$complete | Format-Table ID,Rebuilt,F1,F2,F3,F4,Minus,Plus,NoBorrow,Peak,P1BOE,P5,P10 -AutoSize
foreach ($metric in @('P1Rev','P2Rev','P1Book','P2Book','P1Cash','P2Cash','Rebuilt','F1','F2','F3','F4')) {
    $amount = ($complete | ForEach-Object { $_.$metric * $_.P } | Measure-Object -Sum).Sum
    '{0} weighted {1:N6}; B {2:N6}' -f $metric,$amount,$complete[0].$metric
}
'D unfloored USDm {0:N3}. Printed products {1:N6}; printed rounded {2:N2}' -f
    $unfloored,$printedValue,[Math]::Round($printedValue,2,[MidpointRounding]::AwayFromZero)




