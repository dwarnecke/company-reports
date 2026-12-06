$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

if ([decimal]'.1' + [decimal]'.2' -ne [decimal]'.3' -or
    ([decimal]121 / ([decimal]'1.10' * [decimal]'1.10')) -ne 100) {
    throw 'Decimal and discount check failed.'
}
[decimal]$r = $riskFree + $premium
[decimal]$oneMonth = [decimal]1 / 12
[decimal]$december = [decimal]1 / 3
[decimal]$elapsed = [decimal]2 / 3
[decimal]$spaceStake = $spaceStakeShares / $spaceCommonShares
$flowKeys = @('Auto','Services','Energy','Taxi','Robots','Space','Connect','SI',
    'Revenue','GP','RD','SGA','SBC','DA','Capex','Other','LeaseDraw','LeaseRepay')

function Get-TeslaQuarter {
    $q = $qTesla
    $auto = $q.Units * $q.Yield
    $fsd = $q.FSD * $q.FsdPrice * 3 / 1000
    $energyRevenue = $q.Storage * $q.StorageYield + $q.Solar
    $autoRevenue = $auto + $fsd + $q.Lease + $q.Credits
    $gp = $auto * $q.AutoGM + $fsd * $q.FsdGM + $q.Lease * $q.LeaseGM + $q.Credits +
        $q.Services * $q.ServicesGM + $energyRevenue * $q.EnergyGM
    [ordered]@{ Auto=$autoRevenue; Services=$q.Services; Energy=$energyRevenue; Taxi=[decimal]0; Robots=[decimal]0
        Space=[decimal]0; Connect=[decimal]0; SI=[decimal]0
        Revenue=$autoRevenue+$q.Services+$energyRevenue; GP=$gp; RD=$q.RD; SGA=$q.SGA; SBC=$q.SBC
        DA=$q.DA; Capex=$q.Capex; Other=$q.Other; LeaseDraw=[decimal]0; LeaseRepay=[decimal]0 }
}

function Get-SpaceQuarter {
    $q = $qSpace
    [ordered]@{ Auto=[decimal]0; Services=[decimal]0; Energy=[decimal]0; Taxi=[decimal]0; Robots=[decimal]0
        Space=$q.Space; Connect=$q.Connect; SI=$q.SI; Revenue=$q.Space+$q.Connect+$q.SI
        GP=$q.Space*$q.GMSp+$q.Connect*$q.GMCo+$q.SI*$q.GMSI
        RD=$q.RD; SGA=$q.SGA; SBC=$q.SBC; DA=$q.DA; Capex=$q.Capex; Other=$q.Other
        LeaseDraw=[decimal]0; LeaseRepay=[decimal]0 }
}

function Get-TeslaYears([string]$id) {
    $p = $core
    if ($id -eq 'P') { $p = $erosion }
    [decimal]$fleet = $openingActiveFleet
    [decimal]$storageStock = $openingStorageInstalled
    [decimal]$taxiFleet = $a.InitialFleet
    for ($i = 0; $i -lt 10; $i++) {
        $priorFleet = $fleet
        $fleet = $priorFleet * (1 - $annualRetirement) + $p.Units[$i]
        $services = ($priorFleet + $fleet) / 2 * $p.ServYield[$i]
        $auto = $p.Units[$i] * $p.Yield[$i]
        $fsd = $p.FSD[$i] * $p.FsdPrice[$i] * 12 / 1000
        $autoRevenue = $auto + $fsd + $p.Lease[$i] + $p.Credits[$i]
        $energyRevenue = $p.Storage[$i] * $p.StorageYield[$i] + $p.Solar[$i]
        $revenue = $autoRevenue + $services + $energyRevenue
        $gp = $auto*$p.AutoGM[$i] + $fsd*$p.FsdGM[$i] + $p.Lease[$i]*$p.LeaseGM[$i] +
            $p.Credits[$i] + $services*$p.ServicesGM[$i] + $energyRevenue*$p.EnergyGM[$i]
        $row = [ordered]@{ Auto=$autoRevenue; Services=$services; Energy=$energyRevenue
            Taxi=[decimal]0; Robots=[decimal]0; Space=[decimal]0; Connect=[decimal]0; SI=[decimal]0
            Revenue=$revenue; GP=$gp; RD=$p.RD[$i]; SGA=$p.SGA[$i]; SBC=$p.SBC[$i]
            DA=$p.DARate[$i]*$revenue; Capex=$p.CAPRate[$i]*$revenue; Other=$p.Other[$i]
            LeaseDraw=[decimal]0; LeaseRepay=[decimal]0; WC=$p.WC[$i]+$policies[$id].WCShift }
        switch ($id) {
            'A' {
                $nextFleet = $a.Fleet[$i]
                $averageFleet = ($nextFleet + $taxiFleet) / 2
                $taxiRevenue = $averageFleet * $a.Miles[$i] * $a.Fare[$i]
                $fleetDA = $averageFleet * $fleetVehicleCost / $fleetLife
                $fleetCapex = (($nextFleet - $taxiFleet) * $fleetVehicleCost + $fleetDA) *
                    (1 + $fleetDepotCapex)
                $row.Taxi = $taxiRevenue
                $row.Revenue += $taxiRevenue
                $row.GP += $taxiRevenue * $a.GM[$i]
                $row.RD += $a.RD[$i]
                $row.SGA += $a.SGA[$i]
                $row.SBC += $a.SBC[$i]
                $row.Capex += $fleetCapex + $a.ComputeCap[$i]
                $row.DA += $fleetDA * (1 + $fleetDepotDA) + $a.ComputeCap[$i] * [decimal]'.65'
                $taxiFleet = $nextFleet
            }
            'R' {
                $robotRevenue = $rob.Units[$i] * $rob.Yield[$i]
                $row.Robots = $robotRevenue
                $row.Revenue += $robotRevenue
                $row.GP += $robotRevenue * $rob.GM[$i]
                $row.RD += $rob.RD[$i]
                $row.SGA += $rob.SGA[$i] + $robotAwardCost[$i]
                $row.SBC += $rob.SBC[$i] + $robotAwardCost[$i]
                $row.Capex += $rob.Cap[$i]
                $row.DA += $rob.DA[$i]
            }
            'E' {
                $previousStorage = $storageStock
                $storageStock = $previousStorage * (1 - $storageRetirement) + $energy.GWh[$i]
                $serviceRevenue = ($previousStorage + $storageStock) / 2 * $energy.Attach[$i] *
                    $energy.Fee[$i] / 1000
                $incrementalHardware = ($energy.GWh[$i] - $p.Storage[$i]) * $p.StorageYield[$i]
                $row.Energy += $incrementalHardware + $serviceRevenue
                $row.Revenue += $incrementalHardware + $serviceRevenue
                $row.GP += $incrementalHardware * $p.EnergyGM[$i] +
                    ($energyRevenue + $incrementalHardware) * $energy.HardwareLift[$i] +
                    $serviceRevenue * $energy.ServiceGM
                $row.RD += $energy.AdditionalRD
                $row.SGA += $row.Energy * $energy.AdditionalSGA
                $row.SBC += $energy.ExtraSBC
                $row.Capex += ($incrementalHardware + $serviceRevenue) * $energy.BuildCap
                $row.DA += ($incrementalHardware + $serviceRevenue) * $energy.ExtraDA
            }
            'P' {
                $row.SGA += $erosionExitCost[$i]
            }
        }
        $row
    }
}

function Get-SpaceYears {
    for ($i = 0; $i -lt 10; $i++) {
        $launch = $sx.Launch[$i] * $sx.LaunchYield[$i] + $sx.Programs[$i]
        $connect = $sx.Subs[$i] * $sx.ARPU[$i] * 12 / 1000 + $sx.Enterprise[$i]
        $si = $sx.GW[$i] * $sx.BillPerGW[$i] + $sx.Software[$i]
        [ordered]@{ Auto=[decimal]0; Services=[decimal]0; Energy=[decimal]0; Taxi=[decimal]0; Robots=[decimal]0
            Space=$launch; Connect=$connect; SI=$si; Revenue=$launch+$connect+$si
            GP=$launch*$sx.GMSp[$i]+$connect*$sx.GMCo[$i]+$si*$sx.GMSI[$i]; RD=$sx.RD[$i]
            SGA=$sx.SGA[$i]; SBC=$sx.SBC[$i]; DA=$sx.DA[$i]; Capex=$sx.CapBase[$i]+$sx.LeaseDraw[$i]
            Other=$sx.Other[$i]; LeaseDraw=$sx.LeaseDraw[$i]; LeaseRepay=$sx.LeaseRepay[$i]
            WC=$sx.WC[$i] }
    }
}

function Get-Opening($b, $q) {
    $debt = $b.TotalDebt - $b.LinkedCurrent - $b.LinkedNoncurrent
    $fixed = $b.Assets - $b.CurrentAssets - $b.DTA - $b.Digital - $b.EquityInvestment
    $tradeAssets = $b.CurrentAssets - $b.Cash + $b.Reserve + $b.RestrictedSecurities
    # Hold the capex accrual stock with non-trade operating liabilities to avoid
    # counting its settlement both in cash capex and in the change in trade WC.
    $currentOL = $b.CurrentLiab - $b.CurrentDebt + $b.LinkedCurrent - $b.CurrentOpLease - $b.CapitalPayables
    $longOL = $b.Liab - $debt - $currentOL
    $wc = $tradeAssets - $currentOL
    $ic = $fixed + $wc - $longOL
    $linkedCost = ($b.LinkedCurrent + $b.LinkedNoncurrent) * $b.BridgeInterestLinked
    $quarterIncomeBeforeTax = $q.GP - $q.RD - $q.SGA - ($debt * $b.BridgeRate + $linkedCost) / 4
    $quarterTax = [Math]::Max([decimal]0, $quarterIncomeBeforeTax) * $b.BridgeTax
    $elapsedCash = ($quarterIncomeBeforeTax - $quarterTax - $b.BridgeNCI + $q.SBC + $q.DA -
        $q.Capex - $b.BridgeDeltaWC - $b.BridgeOther) * $elapsed
    $cashExcess = $b.Cash - $b.Reserve - $b.RestrictedSecurities
    $newTradeAssets = $tradeAssets + $b.BridgeDeltaWC * $elapsed
    $newFixed = $fixed + ($q.Capex - $q.DA + $b.BridgeOther) * $elapsed
    [ordered]@{ CashSept=$cashExcess; CashNov=$cashExcess+$elapsedCash; BridgeCash=$elapsedCash
        Excess=$cashExcess+$elapsedCash+$b.Digital+$b.EquityInvestment
        SeptWC=$wc; SeptFixed=$fixed; SeptIC=$ic; L=$debt/$ic; Debt=$debt
        CA=$newTradeAssets; CL=$currentOL; Fixed=$newFixed; OL=$longOL
        WC=$newTradeAssets-$currentOL; Equity=$newTradeAssets-$currentOL+$newFixed-$longOL-$debt
        CARatio=$newTradeAssets/($q.Revenue*4); LinkedCost=$linkedCost; RefRevenue=$q.Revenue*4 }
}

function Get-Timing($forecast, $q, $opening) {
    $annualized = [ordered]@{}
    foreach ($key in $flowKeys) { $annualized[$key] = $q[$key] * 4 }
    $annualized.WC = $opening.WC / $opening.RefRevenue
    $previous = $annualized
    foreach ($fiscal in $forecast) {
        $row = [ordered]@{}
        foreach ($key in $flowKeys) {
            $row[$key] = $previous[$key] * $oneMonth + $fiscal[$key] * (1 - $oneMonth)
        }
        # The filed GPU lease schedule starts in the first half of FY2027.
        $row.Capex += $fiscal.LeaseDraw - $row.LeaseDraw
        $row.LeaseDraw = $fiscal.LeaseDraw
        $row.WC = $fiscal.WC
        $row
        $previous = $fiscal
    }
}

function Get-MergerOpening($first, $second) {
    $opening = [ordered]@{}
    foreach ($key in @('CashSept','CashNov','BridgeCash','SeptWC','SeptFixed','SeptIC','Debt','CA',
        'CL','Fixed','OL','WC','Equity','LinkedCost','RefRevenue')) {
        $opening[$key] = $first[$key] + $second[$key]
    }
    $opening.Excess = $first.Excess + $second.Excess - $t.EquityInvestment - $transactionCost
    $opening.CA -= $relatedAsset + $relatedDeferredCurrent
    $opening.CL -= $relatedAsset + $relatedDeferredCurrent
    $opening.Fixed -= $relatedDeferredLong
    $opening.OL -= $relatedDeferredLong
    $opening.RefRevenue -= $relatedCashRevenue
    $opening.L = $opening.Debt / $opening.SeptIC
    $opening.CARatio = $opening.CA / $opening.RefRevenue
    $opening
}

function Get-MergerYears($first, $second) {
    for ($i=0; $i -lt 10; $i++) {
        $row = [ordered]@{}
        foreach ($key in $flowKeys) { $row[$key] = $first[$i][$key] + $second[$i][$key] }
        $row.Energy -= $relatedCashRevenue
        $row.Revenue -= $relatedCashRevenue
        $row.GP -= $relatedCashRevenue * $relatedSellerMargin
        $row.Capex -= $relatedCashRevenue * $relatedSellerMargin
        $row.SGA += $integration[$i]
        $row.WC = ($first[$i].WC*$first[$i].Revenue + $second[$i].WC*$second[$i].Revenue) / $row.Revenue
        $row
    }
}

function Get-DiscountedRecovery([decimal]$rate) {
    $d = $distress
    $assets = $d.ResidualCash + $d.Receivables*$d.ReceivableRecovery +
        $d.Inventory*$d.InventoryRecovery + $d.HardAssets*$d.HardRecovery + $d.OtherAssets*$d.OtherRecovery
    $claims = $d.ClaimDebt + $d.SupplierAndEmployeeClaims + $d.WarrantyDepositsAndPriority +
        $d.SaleCosts + $d.NCIAndOtherPriority
    [decimal]$discount = 1
    for ($i=0; $i -lt $d.Period; $i++) { $discount *= (1+$rate) }
    $raw = ($assets-$claims)/$discount/$shares
    [pscustomobject]@{ Assets=$assets; Claims=$claims; Residual=$assets-$claims
        Unfloored=$raw; Value=[Math]::Max([decimal]0,$raw) }
}

function Set-SustainableCapex([string]$id, $inputs, $opening) {
    $p = $policies[$id]
    foreach ($i in @(8,9)) {
        $line = $inputs[$i]
        $linked = $opening.LinkedCost * $line.Revenue / $opening.RefRevenue
        $nopat = ($line.GP-$line.RD-$line.SGA-$linked)*(1-$p.Tax)
        $steadyCapex = $line.DA - $line.Revenue*$line.WC*$p.G/(1+$p.G) - $line.Other +
            $p.G/($r+$p.Spread)*$nopat
        if ($i -eq 8) {
            $line.Capex += $period9CalibrationWeight*($steadyCapex-$line.Capex)
        } else {
            $line.Capex = $steadyCapex
        }
        if ($line.Capex -lt $line.DA) { throw "Sustainable capex below replacement in $id." }
    }
}

function Invoke-DCF([string]$id, $inputs, $opening, [decimal]$rate, [string]$mode, [decimal]$ownership) {
    $p = $policies[$id]
    [decimal]$debt = $opening.Debt
    [decimal]$wc = $opening.WC
    [decimal]$fixed = $opening.Fixed
    [decimal]$equity = $opening.Equity
    [decimal]$minTaxShield = $tslaTaxShield
    [decimal]$losses = 0
    if ($id -eq 'S') { $minTaxShield = 0 }
    [decimal]$discount = 1
    [decimal]$pv = 0
    [decimal]$lastRevenue = $opening.RefRevenue
    $rows = [System.Collections.Generic.List[object]]::new()
    $anchor = $null
    for ($i=0; $i -lt 10; $i++) {
        $line = $inputs[$i]
        $rev = $line.Revenue
        $linked = $opening.LinkedCost * $rev / $opening.RefRevenue
        $ebit = $line.GP - $line.RD - $line.SGA - $linked
        $da = $line.DA
        $capex = $line.Capex
        $wcRatio = $line.WC
        if ($i -eq $preFadePeriod-1) {
            $anchor = @{ EBIT=$ebit/$rev; DA=$da/$rev; Cap=$capex/$rev; WC=$wcRatio }
        }
        if ($mode -eq 'Ratios' -and $i -ge $preFadePeriod) {
            $ebit = $rev*$anchor.EBIT
            $da = $rev*$anchor.DA
            $capex = $rev*$anchor.Cap
            $wcRatio = $anchor.WC
        }
        $wcEnd = $rev * $wcRatio
        $wcChange = $wcEnd - $wc
        $interest = $debt*$p.DebtRate
        $pretax = $ebit - $interest
        [decimal]$tax = 0
        $taxableIncome = $pretax
        if ($id -ne 'S') { $taxableIncome += $nonDeductibleCEO[$i] }
        if ($id -eq 'R') { $taxableIncome += $robotAwardCost[$i] }
        if ($taxableIncome -gt 0) {
            $usableLoss = [Math]::Min($losses, $taxableIncome*$lossUseLimit)
            $losses -= $usableLoss
            $tax = ($taxableIncome-$usableLoss)*$p.Tax
            if ($i -lt 5) {
                $credit = [Math]::Min($tax, [Math]::Min($minTaxShield,$tslaShieldAnnualLimit))
                $tax -= $credit
                $minTaxShield -= $credit
            }
        } else {
            $losses += -$taxableIncome*[decimal]'.65'
        }
        $nci = ($line.Auto+$line.Services+$line.Energy+$line.Taxi+$line.Robots)*$tslaNCI
        $income = $pretax - $tax - $nci
        $investment = $capex - $da + $wcChange + $line.Other
        [decimal]$borrowing = 0
        if ($mode -ne 'NoBorrow') {
            $borrowing = ($investment-$line.LeaseDraw)*$opening.L + $line.LeaseDraw - $line.LeaseRepay
            $borrowing = [Math]::Max(-$debt, $borrowing)
        }
        $ownerCash = $income - $investment + $borrowing
        $newDebt = $debt + $borrowing
        $fixed += $capex + $line.Other - $da
        $ca = $rev*$opening.CARatio
        $cl = $ca - $wcEnd
        $opAssets = $ca+$fixed
        $opLiab = $cl+$opening.OL
        $equity += $income - $ownerCash
        if ([Math]::Abs($opAssets-$opLiab-$newDebt-$equity) -gt [decimal]'.00000001') {
            throw "Operating balance sheet out of balance for $id period $($i+1)."
        }
        $discount *= 1+$rate
        $present = $ownerCash/$discount
        $pv += $present
        $rows.Add([pscustomobject][ordered]@{
            N=$i+1; Date=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Auto=$line.Auto; Svc=$line.Services; Energy=$line.Energy; Taxi=$line.Taxi; Robots=$line.Robots
            Space=$line.Space; Link=$line.Connect; SI=$line.SI; Rev=$rev; Growth=$rev/$lastRevenue-1
            GP=$line.GP; RD=$line.RD; SGA=$line.SGA; SBC=$line.SBC; Linked=$linked; EBIT=$ebit; Margin=$ebit/$rev
            Interest=$interest; Tax=$tax; NCI=$nci; NI=$income; DA=$da; Capex=$capex; dWC=$wcChange; Other=$line.Other
            Borrow=$borrowing; OCF=$ownerCash; PV=$present; WC=$wcEnd; CA=$ca; CL=$cl; Fixed=$fixed
            OL=$opening.OL; Assets=$opAssets; Liab=$opLiab; Debt=$newDebt; Equity=$equity
            EquityCheck=$opAssets-$opLiab-$newDebt-$equity })
        $lastRevenue = $rev
        $debt = $newDebt
        $wc = $wcEnd
    }
    $final = $rows[9]
    [decimal]$return = $rate + $p.Spread
    if ($p.Spread -gt 0) { $return = $r + $p.Spread }
    $terminalInvestmentRate = $p.G/$return
    $ebit11 = $final.EBIT*(1+$p.G)
    $nopat11 = $ebit11*(1-$p.Tax)
    $interest11 = $final.Debt*$p.DebtRate
    $pretax11 = $ebit11-$interest11
    $tax11 = [Math]::Max([decimal]0,$pretax11)*$p.Tax
    $income11 = $pretax11-$tax11-$final.NCI*(1+$p.G)
    $inv11 = $terminalInvestmentRate*$nopat11
    $borrow11 = $opening.L*$inv11
    if ($mode -eq 'NoBorrow') { $borrow11 = 0 }
    if ($mode -eq 'Ratios') {
        # Express the held P5 reinvestment mix at period-11 scale for this sensitivity.
        $inv11 = ($anchor.Cap-$anchor.DA)*$final.Rev*(1+$p.G) + $final.WC*$p.G + $final.Other*(1+$p.G)
        $borrow11 = [Math]::Max(-$final.Debt, $opening.L*$inv11)
    }
    if ($mode -eq 'Base' -and $rate -eq $r) {
        $ratioInvestment = ($final.Capex-$final.DA+$final.Other)*(1+$p.G) + $final.WC*$p.G
        if ([Math]::Abs($ratioInvestment-$inv11) -gt [decimal]'.00000001' -or
            [Math]::Abs($final.Growth-$p.G) -gt [decimal]'.0201') {
            throw "Terminal convergence failed for $id."
        }
    }
    if ($rate -le $p.G) { throw 'Terminal growth must be below the discount rate.' }
    $ocf11 = $income11-$inv11+$borrow11
    $tv = $ocf11/($rate-$p.G)
    $pvTV = $tv/$discount
    $bookEquity = $pv+$pvTV+$opening.Excess
    $unfloored = $ownership*$bookEquity/$shares
    [pscustomobject]@{ ID=$id; L=$opening.L; R=$return; G=$p.G; Reinvest=$terminalInvestmentRate; Rows=$rows
        PV=$pv; PVTV=$pvTV; TV=$tv; Excess=$opening.Excess; EndDebt=$final.Debt; EBIT11=$ebit11; NOPAT11=$nopat11
        NI11=$income11; Inv11=$inv11; Borrow11=$borrow11; OCF11=$ocf11; Eq=$bookEquity
        Ownership=$ownership; Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored) }
}

$qT = Get-TeslaQuarter
$qS = Get-SpaceQuarter
$openingT = Get-Opening $t $qT
$openingS = Get-Opening $s $qS
$openingM = Get-MergerOpening $openingT $openingS
$periodInputs = @{}
foreach ($id in @('A','R','E','C','P')) {
    $periodInputs[$id] = @(Get-Timing @(Get-TeslaYears $id) $qT $openingT)
}
$periodInputs.S = @(Get-Timing @(Get-SpaceYears) $qS $openingS)
$periodInputs.M = @(Get-MergerYears $periodInputs.C $periodInputs.S)
foreach ($id in @('A','R','E','C','P')) { Set-SustainableCapex $id $periodInputs[$id] $openingT }
Set-SustainableCapex 'S' $periodInputs.S $openingS
Set-SustainableCapex 'M' $periodInputs.M $openingM

# Independent intrinsic contribution estimates supply a provisional exchange split.
# Revalue clean standalone Tesla without embedding the marked SpaceX stake.
$cleanT = [ordered]@{}
foreach ($key in $openingT.Keys) { $cleanT[$key] = $openingT[$key] }
$cleanT.Excess -= $t.EquityInvestment
$bareTesla = Invoke-DCF C $periodInputs.C $cleanT $r Base 1
$bareSpace = Invoke-DCF S $periodInputs.S $openingS $r Base 1
$shareClaim = ($bareTesla.Eq + $spaceStake*$bareSpace.Eq)/($bareTesla.Eq+$bareSpace.Eq)
$openingT.Excess = $cleanT.Excess + $spaceStake * $bareSpace.Eq

$results = [ordered]@{}
foreach ($id in @('M','A','R','E','C','P')) {
    $opening = $openingT
    [decimal]$ownership = 1
    if ($id -eq 'M') {
        $opening = $openingM
        $ownership = $shareClaim
    }
    $inputs = $periodInputs[$id]
    $base = Invoke-DCF $id $inputs $opening $r Base $ownership
    $results[$id] = [ordered]@{
        Base=$base
        Down=(Invoke-DCF $id $inputs $opening ($r-$sensitivity) Base $ownership)
        Up=(Invoke-DCF $id $inputs $opening ($r+$sensitivity) Base $ownership)
        NoBorrow=(Invoke-DCF $id $inputs $opening $r NoBorrow $ownership)
        Ratios=(Invoke-DCF $id $inputs $opening $r Ratios $ownership)
    }
}
$recovery = Get-DiscountedRecovery $r
$historicalROIC = for ($i=0; $i -lt 5; $i++) {
    $ic = $histAssets[$i] - $histLiab[$i] - $histCash[$i] + $histReserve[$i] +
        $histRestrictedShort[$i] - $histDTA[$i] - $histOtherExcess[$i] + $histDebt[$i] - $histLinked[$i]
    [pscustomobject]@{ Period=@('2022','2023','2024','2025','TTM')[$i]; IC=$ic
        EBIT=$histEBIT[$i]; AdjEBIT=$histAdjEBIT[$i]; ROIC=$histEBIT[$i]*(1-$historyTaxNorm)/$ic
        AdjROIC=$histAdjEBIT[$i]*(1-$historyTaxNorm)/$ic; EffectiveTax=$histTaxes[$i]/$histPretax[$i]
        CashTax=if ($i -lt 4) { $histCashTaxes[$i]/$histPretax[$i] } }
}
if ([Math]::Abs($historicalROIC[4].IC-$openingT.SeptIC) -gt [decimal]'.00001') {
    throw 'Historical invested capital does not tie to latest opening.'
}

function Format-Values($entry, [string[]]$columns, [string]$numberFormat) {
    $values = foreach ($column in $columns) {
        $v = $entry.$column
        if ($v -is [decimal]) { $v.ToString($numberFormat, [System.Globalization.CultureInfo]::InvariantCulture) }
        elseif ($null -ne $v) { $v.ToString() }
        else { '-' }
    }
    $values -join '|'
}

"Constants: r=$r, shares=$shares, Tesla excess=$($openingT.Excess), Tesla L=$($openingT.L), M excess=$($openingM.Excess), M L=$($openingM.L)"
"Opening: $((@('CashSept','CashNov','BridgeCash','Excess','SeptWC','SeptFixed','SeptIC','Debt','CA','CL','Fixed','OL','WC','Equity','CARatio','LinkedCost','RefRevenue') -join '|'))"
foreach ($bridge in @($openingT,$openingS,$openingM)) {
    Format-Values $bridge @('CashSept','CashNov','BridgeCash','Excess','SeptWC','SeptFixed','SeptIC',
        'Debt','CA','CL','Fixed','OL','WC','Equity','CARatio','LinkedCost','RefRevenue') '0.0000'
}
"Quarter: " + ($flowKeys -join '|')
Format-Values $qT $flowKeys '0.000'
Format-Values $qS $flowKeys '0.000'
"Merge: bare TSLA $($bareTesla.Eq), bare SpaceX $($bareSpace.Eq), legacy share $shareClaim; stake fraction $spaceStake"
"Merger ownership sensitivity per share: $((($shareClaim-$mergeOwnershipSensitivity)*$results.M.Base.Eq/$shares)), $((($shareClaim+$mergeOwnershipSensitivity)*$results.M.Base.Eq/$shares))"
"Distress assets=$($recovery.Assets), claims=$($recovery.Claims), residual=$($recovery.Residual), unfloored=$($recovery.Unfloored)"
"History: Period|IC|EBIT|AdjEBIT|ROIC|AdjROIC|EffectiveTax|CashTax"
foreach ($row in $historicalROIC) {
    Format-Values $row @('Period','IC','EBIT','AdjEBIT','ROIC','AdjROIC','EffectiveTax','CashTax') '0.0000'
}

$summary = @('ID','L','R','G','Reinvest','PV','PVTV','TV','Excess','EndDebt','EBIT11','NOPAT11','NI11',
    'Inv11','Borrow11','OCF11','Eq','Ownership','Unfloored','Value')
"Summary: " + ($summary -join '|')
foreach ($entry in $results.Values) { Format-Values $entry.Base $summary '0.0000' }
"Sensitivities: ID|Down100|Up100|NoBorrow|NoFade|DownRaw|UpRaw|NoBorrowRaw|NoFadeRaw"
[decimal]$weighted = $odds.D*$recovery.Value
foreach ($id in $results.Keys) {
    $row = $results[$id]
    $weighted += $odds[$id]*$row.Base.Value
    "$id|" + ((@($row.Down.Value,$row.Up.Value,$row.NoBorrow.Value,$row.Ratios.Value,
        $row.Down.Unfloored,$row.Up.Unfloored,$row.NoBorrow.Unfloored,$row.Ratios.Unfloored) |
        ForEach-Object { $_.ToString('0.0000') }) -join '|')
}
"Probability weighted=$weighted"

foreach ($id in $results.Keys) {
    $columns = @('N','Auto','Svc','Energy','Taxi','Robots','Space','Link','SI','Rev','Growth','GP','RD','SGA','Linked',
        'SBC','EBIT','Margin','Interest','Tax','NCI','NI','DA','Capex','dWC','Other','Borrow','OCF','PV','WC',
        'CA','CL','Fixed','OL','Assets','Liab','Debt','Equity')
    "Schedule $id " + ($columns -join '|')
    foreach ($row in $results[$id].Base.Rows) { Format-Values $row $columns '0.000' }
}
