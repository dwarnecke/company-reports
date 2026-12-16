param([switch] $CheckOriginal)
$ErrorActionPreference = 'Stop'

# USD millions. Filed starting balances and Model's physical driver inputs.
$rate = 0.0484d + 0.0462d
$growth = 0.02d
$shares = 106.011321d + 0.189d + 0.085d
$federal = 0.21d
$state = 0.02d
$tax = $federal + $state
$cashSept = 619.558d
$cashJvSept = 152.388d + 7.874d + 1.768d
$escrow = 200d
$settledSept = 46.713d
$settledCash = 35d
$minParent = 100d
$faceDebt = 2037.751d
$openDebt = $faceDebt + 40d - 2.5d
$jvPrincipal = 162d + 360.327d + 10d + 60d - 2.5d
$parentPrincipal = $openDebt - $jvPrincipal
$parentCash = $cashSept - $cashJvSept + 70d + 27d + 40d - 75d - 50d - $escrow
$operatingCash = $minParent + 16.254d + $cashJvSept + 25d + 8d + 72d + 50d - 210d - 2.5d
$excess = $parentCash - $minParent
$currentMarks = 115.920d + 25.486d - 13.249d - 4.428d
$investedSept = $faceDebt + 2395.644d + 25.488d - ($cashSept - $cashJvSept - $minParent) - $currentMarks - $settledSept
$debtShare = $faceDebt / $investedSept
$openingFixed = 2647.462d + 1148.247d + 281.267d + 18.417d + 14.235d + 285d - 45d
$openingWC = -105d
$openingARO = 219.952d
$openingMinority = 149.770d + 25.488d + 72d
$longPayables = 149.482d + 7.611d - 6.597d
$originalWeights = [ordered]@{A=0.40d; B=0.30d; C=0.20d; D=0.05d; E=0.05d}
$weights = [ordered]@{A=0.35d; B=0.20d; C=0.20d; D=0.05d; E=0.05d; F=0.15d}
$names = @{A='Eagle Ford Merchant'; B='Contracted Expansion'; C='Barnett Merchant'; D='Temple First'; E='Financial Restructuring'; F='Eagle Ford Modular'}

$barnett = @((16d*0.718d + 349d*0.72065d),269d,262d,265d,269d,271d,272d,274d,276d,280d)
$penn = @((16d*0.102d + 349d*0.10134d),36d,35d,34d,34d,34d,34d,34d,34d,34d)
$legacyNgl = @(11.6d,11.65d,11.1d,11.3d,11.4d,11.5d,11.55d,11.6d,11.7d,11.75d)
$legacyOil = @(0.35d,0.36d,0.35d,0.35d,0.36d,0.37d,0.37d,0.38d,0.38d,0.38d)
$eagleGas = @((320d*0.090625d),35d,34d,35d,37d,39d,40d,42d,43d,44d)
$eagleNgl = @((320d*0.0153125d),5.25d,4.7d,4.8d,4.9d,5d,5.05d,5.10d,5.15d,5.2d)
$eagleOil = @((320d*0.01796875d),5.9d,4.8d,4.7d,4.65d,4.60d,4.55d,4.50d,4.45d,4.4d)
$oilBenchmark = @(79d,75d,60d,67d,71d,75d,73d,73d,74d,75d)
$gasBenchmark = @(2.93d,4.50d,(4.50d*2.19d/6.45d),3.00d,3.70d,4.07d,3.85d,3.71d,3.83d,3.90d)
$powerBenchmark = @(33d,46d,(46d*31.91d/74.92d),29d,36d,41d,39d,36d,38d,38.8d)
$legacyDrilling = @((350d-285d-47d-6d+231d),259d,179d,218d,241d,247d,241d,247d,250d,254d)
$eagleDrilling = @(244d,235d,143d,177d,188d,197d,189d,190d,194d,197d)
$merchantTWh = @(8.4d,8.6d,7.6d,8.2d,8.45d,8.5d,8.55d,8.6d,8.65d,8.7d)
$legacyOnlyTWh = @(8.4d,8.5d,7.5d,8.05d,8.15d,8.2d,8.25d,8.3d,8.35d,8.4d)
$profiles = @{
    Merchant = @{Mw=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d); Build=@(107d,49d,10d,4d,0d,0d,0d,0d,0d,0d)}
    Full = @{Mw=@(0d,120d,360d,1050d,1500d,1600d,1600d,1600d,1600d,1600d); Build=@(390d,825d,900d,565d,145d,24d,18d,22d,24d,25d)}
    Small = @{Mw=@(0d,90d,320d,450d,560d,650d,650d,650d,650d,650d); Build=@(295d,410d,270d,135d,105d,40d,10d,12d,14d,15d)}
    Modular = @{Mw=@(0d,120d,310d,400d,400d,400d,400d,400d,400d,400d); Build=@(240d,340d,185d,70d,30d,6d,8d,9d,9d,10d)}
}
$merchantSalvage = @(15d,60d,40d,0d,0d,0d,0d,0d,0d,0d)
$powerMaintenance = @(15d,18d,22d,19d,18d,21d,18d,21d,22d,22d)
$ccTonnes = @(0.40d,0.51d,0.59d,0.65d,0.72d,0.77d,0.80d,0.83d,0.85d,0.86d)
$ccSpend = @(33d,36d,32d,27d,26d,24d,23d,23d,24d,24d)
$ccRevenueUnit = @(78d,78d,78d,78d,78d,78d,78d,68d,54d,40d)
$parentRates = @(0.054d,0.058d,0.062d,0.064d,0.070d,0.074d,0.075d,0.075d,0.075d,0.075d)
$jvRates = @(0.083d,0.085d,0.087d,0.083d,0.080d,0.079d,0.079d,0.079d,0.079d,0.079d)
$legacyTemporaryTax = @(52d,38d,12d,22d,12d,0d,0d,0d,0d,0d)
$eagleTemporaryTax = @(50d,45d,15d,20d,12d,0d,0d,0d,0d,0d)
$preferredPut = 45.1d
$preferredBook = 25.488d

function Limit([decimal]$x, [decimal]$lo, [decimal]$hi) { [math]::Min($hi, [math]::Max($lo,$x)) }
function Df([decimal]$r, [int]$n) {
    $factor = 1d
    for ($period=0; $period -lt $n; $period++) { $factor *= 1d + $r }
    1d / $factor
}

# Changes are applied in order, F1 to F8. Stage 0 independently reconstructs the original Model.
function Forecast([string]$id,[int]$stage,[decimal]$discount,[switch]$NoBorrow,[switch]$HoldFade) {
    if ($id -eq 'E') {
        $estate = 725d + 930d + 105d + 75d + 180d - $openDebt - 115d - 150d - 65d
        return @{ID=$id; Raw=$estate * (Df $discount 3) / $shares; Value=0d; Rows=@()}
    }
    $ownsEagle = [int]($id -in @('A','B','F'))
    $profile = switch ($id) { B { 'Full' } D { 'Small' } F { 'Modular' } default { 'Merchant' } }
    $class = $profiles[$profile]
    $gen = $legacyOnlyTWh
    if ($ownsEagle) { $gen = $merchantTWh }
    $leaseAndTransport = 0.89d
    if ($stage -ge 1) { $leaseAndTransport = 0.54d + 0.64d }

    $fixed = $openingFixed
    $working = $openingWC
    $aro = $openingARO
    $receivable = $settledSept - $settledCash
    $deposit = $escrow
    $minority = $openingMinority
    $debtCorp = $parentPrincipal
    $debtJv = $jvPrincipal
    $debtDeal = 0d
    $equity = $operatingCash + $fixed + $working + $receivable + $deposit - $longPayables - $aro - $openDebt - $minority
    $carryNol = 170d
    $carryInterest = 80d
    $carryCredits = 20d
    $cfPv = 0d
    $rows = [Collections.Generic.List[object]]::new()

    $oldGas = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
    $oldGas[0] = (98.959d*1.06d + 37.662d*0.64d + 36.5d*0.07d) * (350d/365d) - 5d
    $oldGas[1] = 104.095d*(3.78d-$gasBenchmark[1])*0.959d + 98.959d*1.06d*0.041d
    $oldGas[2] = 35.588d*(3.60d-$gasBenchmark[2])*0.959d + 104.095d*(3.78d-$gasBenchmark[1])*0.041d
    $oldGas[3] = 35.588d*(3.60d-$gasBenchmark[2])*0.041d
    $swaps2027 = (98.958854d*1.06d + 37.662319d*0.64d + 36.5d*0.07d)
    $swaps2028 = 104.095323d*(3.78d-$gasBenchmark[1])
    $swaps2029 = 35.587500d*(3.60d-$gasBenchmark[2])
    $newGas = @(
        ($swaps2027*349d/365d + 30.177255d*(3.91d-3.05d)*16d/92d - 5d),
        ($swaps2027*16d/365d + $swaps2028*350d/366d),
        ($swaps2028*16d/366d + $swaps2029*349d/365d),
        ($swaps2029*16d/365d),0d,0d,0d,0d,0d,0d
    )
    $powerCash = @(92d,35d,40d,10d,0d,0d,0d,0d,0d,0d)
    if ($stage -ge 3) { $powerCash = @(92d,(92d*16d/365d),0d,0d,0d,0d,0d,0d,0d,0d) }
    $priceInflation = 1d
    for ($i=0; $i -lt 10; $i++) {
        $gas = $gasBenchmark[$i]
        $oil = $oilBenchmark[$i]
        $basis = 0.72d
        if ($i -eq 2) { $basis *= 0.72d }
        $gasCash = $oldGas[$i]
        if ($stage -ge 2) { $gasCash = $newGas[$i] }
        $legacyMcfe = $barnett[$i] + $penn[$i] + 6d*($legacyNgl[$i]+$legacyOil[$i])
        $eagleMcfe = $ownsEagle*($eagleGas[$i]+6d*($eagleNgl[$i]+$eagleOil[$i]))
        $legacyProduct = $barnett[$i]*[math]::Max(0d,$gas-$basis) + $penn[$i]*[math]::Max(0d,$gas-$basis-0.65d) + $legacyOil[$i]*($oil-3d)+$legacyNgl[$i]*$oil*0.29d
        $eagleProduct = $ownsEagle*($eagleGas[$i]*[math]::Max(0d,$gas-0.76d) + $eagleOil[$i]*($oil-1d) + $eagleNgl[$i]*$oil*0.32d)
        $up = $legacyProduct + $eagleProduct + $gasCash + (23d+0.06d*($legacyMcfe-370d)+3d*$ownsEagle)*$priceInflation
        $upCosts = ($legacyMcfe*1.31d + $eagleMcfe*$leaseAndTransport + 81d + 13d*$ownsEagle)*$priceInflation + 0.057d*($legacyProduct+$eagleProduct)
        $upDda = $legacyMcfe*(0.50d+0.011d*$i) + $eagleMcfe*(0.90d+0.012d*$i)

        $mw = $class.Mw[$i]
        $mwh = $mw*0.008760d*0.80d
        $fuel = $gas+0.03d
        $retail = 2.19d+0.06d*$i
        $internal = (54d+1.6d*$i)*$priceInflation
        $powerPhysical = $gen[$i]*$powerBenchmark[$i] + $retail*57.25d*$priceInflation - $internal + $mwh*(6.8d*$fuel+5d*$priceInflation)+$mw*0.115d*$priceInflation
        $power = $powerPhysical + $powerCash[$i]
        $pcost = ($gen[$i]*7.15d + $mwh*6.8d)*$fuel + ($gen[$i]*2.7d + 93d + $retail*52d + $mwh*3.5d + $mw*0.031d)*$priceInflation - $internal
        $pdda = 38d+0.047d*$mw
        $pCapex = $powerMaintenance[$i] + $class.Build[$i]
        $salvage = 0d
        if ($profile -eq 'Merchant') { $salvage = $merchantSalvage[$i] }

        $tonnes = $ccTonnes[$i]
        if ($profile -in @('Full','Small') -and $i -ge 3) { $tonnes += 0.12d }
        if ($profile -eq 'Modular' -and $i -ge 3) { $tonnes += 0.05d }
        $cc = $tonnes*$ccRevenueUnit[$i]*$priceInflation
        $ccost = (31d*$tonnes+9d)*$priceInflation
        $cdda = 9d+12d*$tonnes
        $creditRevenue = $tonnes*($ccRevenueUnit[$i]-40d)*$priceInflation
        if ($stage -ge 5 -and $i -lt 7) { $creditRevenue = $cc }
        $corporate = 62d*$priceInflation + 4d*$ownsEagle
        $total = $up + $power + $cc
        $powerEbit = $power - $pcost - $pdda
        $carbonEbit = $cc - $ccost - $cdda
        $ebit = $up-$upCosts-$upDda + $powerEbit + $carbonEbit - $corporate
        $dda = $upDda + $pdda + $cdda
        $capex = $legacyDrilling[$i] + $ownsEagle*$eagleDrilling[$i] + $pCapex + $ccSpend[$i]
        $operatingAR = 0.083d*$total + 18d*$priceInflation
        $operatingAP = 0.135d*($upCosts+$pcost+$ccost+$corporate) + 86d*$priceInflation
        $netWC = $operatingAR - $operatingAP
        if ($HoldFade -and $i -ge 6) {
            $scale = $total/$rows[5].Revenue
            $ebit = $rows[5].EBIT*$scale
            $capex = $rows[5].Capex*$scale
            $dda = $rows[5].DDA*$scale
            $netWC = $rows[5].NWC*$scale
            $operatingAP = $operatingAR-$netWC
        }
        $wcChange = $netWC - $working
        $decom = (8d + 3d*$ownsEagle + 0.3d*$i)*$priceInflation
        $fees = 0d; $buy = 0d; $returnCash = 0d; $dealDraw = 0d; $remit = 0d; $aroBuy = 0d
        $putCash = 0d; $putBook = 0d; $escrowWriteoff = 0d
        if ($i -eq 0) {
            $remit = $receivable
            $fees = 12d
            if ($ownsEagle) {
                $buy = 1835d; $fees = 35d; $aroBuy = 22.228d
                if (!$NoBorrow) { $dealDraw = 1625d }
            } elseif ($stage -lt 7) { $returnCash = $deposit }
            $escrowWriteoff = $deposit*(1-$ownsEagle)-$returnCash
            if ($stage -ge 6) { $putCash = $preferredPut; $putBook = $preferredBook }
        }
        if ($i -eq 2) { $fees = 20d }
        $cashToSeller = $buy - $deposit*$ownsEagle
        $other = $decom + $cashToSeller + $fees + $putCash - $returnCash - $remit - $salvage
        $jvInterest = $debtJv*$jvRates[$i]
        $interest = $debtCorp*$parentRates[$i] + $jvInterest + 0.088d*($debtDeal + $dealDraw*320d/365d)

        $effectiveCreditLimit = 0.30d*[math]::Max(0d,$ebit+$dda-$creditRevenue)
        $nondeductible = [math]::Max(0d,$interest-$effectiveCreditLimit)
        $priorInterestUsed = Limit ($effectiveCreditLimit-$interest) 0d $carryInterest
        $carryInterest += $nondeductible-$priorInterestUsed
        $stateBase = $ebit-$interest-$creditRevenue-$legacyTemporaryTax[$i]-$ownsEagle*$eagleTemporaryTax[$i]
        $federalIncome = $stateBase+$nondeductible-$priorInterestUsed
        $positiveTaxIncome = [math]::Max(0d,$federalIncome)
        $useNol = [math]::Min($carryNol,0.80d*$positiveTaxIncome)
        $carryNol += [math]::Max(0d,-$federalIncome)-$useNol
        $federalCharge = $federal*($positiveTaxIncome-$useNol)
        $creditUsed = [math]::Min($federalCharge,[math]::Min(4d,$carryCredits))
        $carryCredits -= $creditUsed
        $cashTax = $federalCharge-$creditUsed+$state*[math]::Max(0d,$stateBase)
        $carbonMinority = 0.20d
        if ($stage -ge 6 -and $i -gt 0) { $carbonMinority = 0.10d }
        $minorityProfit = 0.25d*($powerEbit-$jvInterest)*(1d-$tax)+$carbonMinority*$carbonEbit
        $cashIncome = $ebit-$interest-$minorityProfit-$cashTax
        $bookTax = $tax*[math]::Max(0d,$ebit-$interest-$creditRevenue)
        $bookIncome = $ebit - $interest - $minorityProfit - $bookTax - ($putCash-$putBook)

        $netInvestment = $capex-$dda+$wcChange+$decom
        $powerInvestment = $pCapex-$pdda+0.22d*$wcChange
        $ccInvestment = $ccSpend[$i]-$cdda+0.04d*$wcChange
        $drawJv = $debtShare*$powerInvestment
        if ($profile -eq 'Merchant' -and $i -lt 3) { $drawJv -= $debtShare*$class.Build[$i] }
        $drawCorp = $debtShare*($netInvestment-$powerInvestment)
        if ($ownsEagle -and $i -lt 4) { $drawCorp = Limit $drawCorp (-150d) 80d }
        if ($NoBorrow) { $drawJv=0d; $drawCorp=0d }
        $drawCorp = Limit $drawCorp (-$debtCorp) 2000d
        $drawJv = Limit $drawJv (-$debtJv) 2000d
        $borrow = $drawCorp+$drawJv+$dealDraw
        $minorityCash = 0.25d*($powerInvestment-$drawJv-$salvage)+$carbonMinority*$ccInvestment
        $cashToCommon = $cashIncome + $dda-$capex - $wcChange-$other + $borrow+$minorityCash
        $cfPv += $cashToCommon*(Df $discount ($i+1))

        $aroNew = 9d*$priceInflation + $aroBuy
        $aro += $aroNew-$decom
        $fixed += $capex-$dda+$buy-$salvage+$aroNew
        $working = $netWC
        $debtCorp += $drawCorp; $debtJv += $drawJv; $debtDeal += $dealDraw
        $deposit -= $buy-$cashToSeller + $returnCash + $escrowWriteoff
        $receivable -= $remit
        $minority += $minorityCash-$putBook
        $equity += $cashIncome-$fees-$escrowWriteoff-($putCash-$putBook)-$cashToCommon
        $assets = $operatingCash+$operatingAR+$fixed+$deposit+$receivable
        $liabilities = $operatingAP+$aro+$longPayables+$debtCorp+$debtJv+$debtDeal
        $difference = $assets-$liabilities-$equity-$minority
        if ([math]::Abs($difference) -gt 0.0000001d) { throw "Balance mismatch $id $i $difference" }
        $rows.Add([pscustomobject]@{
            P=$i+1; Revenue=$total; Physical=$legacyProduct+$eagleProduct+$powerPhysical; Up=$up; Power=$power; Carbon=$cc
            EBIT=$ebit; Margin=$ebit/$total; Interest=$interest; BookNI=$bookIncome; CashNI=$cashIncome; CashTax=$cashTax
            DDA=$dda; Capex=$capex; NWC=$working; ChangeWC=$wcChange; OtherNet=$other-$minorityCash; Borrow=$borrow; FCFE=$cashToCommon
            Assets=$assets; Liabilities=$liabilities; Equity=$equity+$minority; Gap=$difference; Debt=$debtCorp+$debtJv+$debtDeal
            CarbonCredit=$creditRevenue; PowerEbit=$powerEbit; CarbonEbit=$carbonEbit; CarbonMinority=$carbonMinority; MinorityProfit=$minorityProfit; MW=$mw
        })
        $priceInflation *= 1.018d
    }
    $end = $rows[9]
    $endFactor = 1d+$growth
    $terminalEbit = $end.EBIT*$endFactor
    $terminalJvInterest = $debtJv*$jvRates[9]
    $terminalInterest = $debtCorp*$parentRates[9] + $debtDeal*0.088d + $terminalJvInterest
    $terminalBase = $terminalEbit-$terminalInterest-$end.CarbonCredit*$endFactor
    $ati = $terminalEbit + ($end.DDA-$end.CarbonCredit)*$endFactor
    $terminalTax = $federal*[math]::Max(0d,($terminalBase+[math]::Max(0d,$terminalInterest-0.30d*$ati)))+$state*[math]::Max(0d,$terminalBase)
    $terminalMinority = $end.MinorityProfit*$endFactor
    $unleveredMinority = ($end.MinorityProfit + 0.25d*$terminalJvInterest*(1d-$tax))*$endFactor
    if ($stage -ge 4) {
        $unleveredMinority = (0.25d*$end.PowerEbit*(1d-$tax)+$end.CarbonMinority*$end.CarbonEbit)*$endFactor
        $terminalMinority = $unleveredMinority-0.25d*$terminalJvInterest*(1d-$tax)
    }
    $terminalEarnings = $terminalEbit-$terminalInterest-$terminalTax-$terminalMinority
    $nopat = (1d-$tax)*$terminalEbit + $tax*$end.CarbonCredit*$endFactor-$unleveredMinority
    $terminalInvestment = $growth/$discount*$nopat
    $terminalDebtFunding = $terminalInvestment*$debtShare
    if ($NoBorrow) { $terminalDebtFunding=0d }
    $terminalCf = $terminalEarnings-$terminalInvestment+$terminalDebtFunding
    $terminalPv = $terminalCf / ($discount-$growth) * (Df $discount 10)
    $shareValue = ($cfPv+$terminalPv+$excess)/$shares
    return @{
        ID=$id; Raw=$shareValue; Value=[math]::Max(0d,$shareValue); Rows=$rows; PV=$cfPv; TerminalPV=$terminalPv
        TerminalNOPAT=$nopat; TerminalReinvestment=$terminalInvestment; TerminalNI=$terminalEarnings
        TerminalFCFE=$terminalCf; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest; R=$discount
    }
}

if (121d*(Df 0.10d 2) -ne 100d) { throw 'Decimal calibration failed.' }
$originals = @{}
foreach ($id in $originalWeights.Keys) { $originals[$id] = Forecast $id 0 $rate }
if ($CheckOriginal) {
    foreach ($old in Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv')) {
        $independent = $originals[$old.ID]
        if ([math]::Abs([decimal]$old.Raw-$independent.Raw) -gt 0.0000001d) { throw "Original DCF mismatch $($old.ID), $($old.Raw) vs $($independent.Raw)" }
        if ($old.ID -eq 'E') { continue }
        $priorRows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($old.ID).csv"))
        for ($n=0; $n -lt 10; $n++) {
            $oldRow=$priorRows[$n]; $newRow=$independent.Rows[$n]
            foreach ($pair in @('Revenue,Revenue','Phys,Physical','OwnerCF,FCFE','Assets,Assets','Liabilities,Liabilities','ClosingDebt,Debt')) {
                $oldCol,$newCol = $pair.Split(',')
                if ([math]::Abs([decimal]$oldRow.$oldCol - [decimal]$newRow.$newCol) -gt 0.0000001d) { throw "Original $oldCol mismatch $($old.ID) P$($n+1)" }
            }
        }
    }
    'Independent reconstruction reproduced every original raw value and all 40 annual balance, FCFE, revenue and debt pairs.'
}

$changeLog = [Collections.Generic.List[object]]::new()
$effectLog = [Collections.Generic.List[object]]::new()
$previous = $originals
$previousWeight = $originalWeights
for ($stage=1; $stage -le 8; $stage++) {
    $activeWeights = $originalWeights
    if ($stage -eq 8) { $activeWeights = $weights }
    $currentWeight = 0d; $oldWeight = 0d
    $current = @{}
    foreach ($id in $activeWeights.Keys) {
        $before = 0d; $beforeWeight = 0d
        if ($previous.ContainsKey($id)) { $before = $previous[$id].Value; $beforeWeight = $previousWeight[$id] }
        $current[$id] = Forecast $id $stage $rate
        $after = $current[$id].Value
        $oldWeight += $before*$beforeWeight
        $currentWeight += $after*$activeWeights[$id]
        if ([math]::Abs($after-$before) -gt 0.0000001d -or $beforeWeight -ne $activeWeights[$id]) {
            $changeLog.Add([pscustomobject]@{Finding="F$stage"; ID=$id; PBefore=$beforeWeight; PAfter=$activeWeights[$id]; Before=$before; After=$after})
        }
    }
    $effectLog.Add([pscustomobject]@{Finding="F$stage"; Before=$oldWeight; After=$currentWeight; Delta=$currentWeight-$oldWeight})
    $previous = $current
    $previousWeight = $activeWeights
}

$val = foreach ($id in $weights.Keys) {
    $b = $current[$id]
    if ($id -ne 'E') { $b.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
    [pscustomobject]@{
        ID=$id; Name=$names[$id]; P=$weights[$id]; Old=$originals[$id].Value; Value=$b.Value; Raw=$b.Raw; PV=$b.PV; TerminalPV=$b.TerminalPV
        TerminalNOPAT=$b.TerminalNOPAT; TerminalReinvestment=$b.TerminalReinvestment; TerminalNI=$b.TerminalNI; TerminalFCFE=$b.TerminalFCFE
        R=$b.R; Minus=(Forecast $id 8 ($rate-0.01d)).Value; Plus=(Forecast $id 8 ($rate+0.01d)).Value
        NoBorrow=(Forecast $id 8 $rate -NoBorrow).Value; HoldFade=(Forecast $id 8 $rate -HoldFade).Value
    }
}
$effectLog | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv')
$changeLog | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv')
$val | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$probabilities = 0d; $perShare = 0d
foreach ($line in $val) {
    $probabilities += $line.P
    $perShare += $line.P*[decimal]::Round($line.Value,2,[MidpointRounding]::AwayFromZero)
    if ($line.P -ge 0.10d -and $line.P % 0.05d -ne 0d) { throw "Probability step invalid for $($line.ID)" }
}
if ([math]::Abs($probabilities-1d) -gt 0.000000001d) { throw 'Probability check failed.' }
'r {0}, L {1:P6}, shares {2}, excess {3:F3}, opening debt {4:F3}, weighted from printed {5:F2}' -f $rate,$debtShare,$shares,$excess,$openDebt,$perShare
$val | Select-Object ID,P,Value,Raw,Minus,Plus,NoBorrow,HoldFade | Format-Table -AutoSize
$effectLog | Format-Table -AutoSize
