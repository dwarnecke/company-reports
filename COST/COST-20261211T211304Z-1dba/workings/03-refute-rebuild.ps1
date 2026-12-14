param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD billions and millions of shares. Only the declarative driver assignments
# above the first original function are loaded. No original function is run.
$publishedScript = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$inputStart = $publishedScript.IndexOf('# Money is in USD billions.')
$inputEnd = $publishedScript.IndexOf('function Sum-Decimal')
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Published input block unavailable' }
. ([scriptblock]::Create($publishedScript.Substring($inputStart,$inputEnd-$inputStart)))
foreach ($key in $finalChanges.Keys) { $initial[$key] = $finalChanges[$key] }
$k = $initial
$rate = $treasury + $erp
$taxFactor = 1d - $k.Tax
$fiscal26Sales = 303.154d
$combinedFee26 = 5.907d
$reportedNetShares = 443.801d
$quarterDilution = 0.329d
$awardAdjustment = 1.025d
$noteInterestReference = 0.145d + 0.008d
$firstRefinance = 0.0478d + 0.0050d
$normalizedLoanCost = 0.038d
$tariffRemainingEpsCeiling = 0.41d
$q2FiscalDays = 84d
$tariffElapsedQ2Days = [decimal]($valuationDate-$qEnd27).Days
$afterTaxTariffCash = ($tariffRemainingEpsCeiling/2d)*$dilutedShares/1000d*
    ($q2FiscalDays-$tariffElapsedQ2Days)/$q2FiscalDays
$notes = @(
    @{Face=1.000d; Coupon=0.03000d; Maturity=[datetime]'2027-05-18'},
    @{Face=1.250d; Coupon=0.01375d; Maturity=[datetime]'2027-06-20'},
    @{Face=1.750d; Coupon=0.01600d; Maturity=[datetime]'2030-04-20'},
    @{Face=1.000d; Coupon=0.01750d; Maturity=[datetime]'2032-04-20'}
)

function Add-Items($items) {
    $sum = 0d
    foreach ($item in $items) { $sum += [decimal]$item }
    $sum
}

function Check([decimal]$actual,[decimal]$expected,[string]$line) {
    if ([math]::Abs($actual-$expected) -gt 0.00000001d) { throw "$line : $actual versus $expected" }
}

function Round-Cents([decimal]$value) {
    [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero)
}

Check (121d/(1.1d*1.1d)) 100d 'Discount example'
Check (Add-Items $probability.Values) 1d 'Probability sum'
Check (Round-Cents ($reportedNetShares+$quarterDilution*$awardAdjustment)) (Round-Cents $dilutedShares) 'Share check'
$cash = $opening.ReportedCash+$opening.Investments-$opening.SpecialDividend
$card = $opening.LastCardReceivable*$actualQ1Sales/65.978d
$extra = $cash-$card-$k.OperatingCash-$k.UnavailableCash
$startDebt = $opening.CurrentDebt+$opening.LongDebt+$opening.FinanceLeaseCurrent+$opening.FinanceLeaseLong
$startPpe = $opening.Ppe+$opening.FinanceLeaseAsset
$startLongAsset = $opening.OtherLongAsset-$opening.FinanceLeaseAsset
$startRentLiab = $opening.OperatingLeaseCurrent+$opening.OperatingLeaseLong
$startMiscLiab = $opening.OtherCurrentLiab-$opening.OperatingLeaseCurrent-$opening.FinanceLeaseCurrent
$startLongLiab = $opening.OtherLongLiab-$opening.FinanceLeaseLong
$startWc = $k.OperatingCash+$card+$opening.Receivables+$opening.Inventory+$opening.OtherCurrentAsset-
    ($opening.Payables+$opening.Salary+$opening.Rewards+$opening.FeesDeferred+$startMiscLiab)
$startLong = $opening.OperatingRou+$startLongAsset+$k.UnavailableCash-$startRentLiab-$startLongLiab
$initialCapital = $startPpe+$startWc+$startLong
$startEquity = $opening.Equity-$extra
$leverage = $startDebt/$initialCapital
Check $initialCapital ($startDebt+$startEquity) 'Opening capital'
Check ($opening.ReportedAssets-$opening.SpecialDividend) ($opening.ReportedLiabilities-$opening.SpecialDividend+$opening.Equity) 'Dividend debit and credit'

$net26 = foreach ($i in 0..2) { $fy26Revenue[$i]-$fy26Fees[$i] }
$fuel26 = @(($net26[0]*0.12d), ($net26[1]*0.10d), 0d)
$fuel26[2] = 0.11d*297.247d-$fuel26[0]-$fuel26[1]
$deferredLaborBase = ((Add-Items $fy26Sga)-$fy26Sbc)*0.55d*$opening.PriorTtmRevenue/$fiscal26Sales
$settlementAdjustment = $fy26Tariffs+$k.SettlementBenefit-0.008d
$regionalFeeShare = foreach ($i in 0..2) { $fy26Fees[$i]/$combinedFee26 }
$coreSpread = foreach ($i in 0..2) {
    ($net26[$i]-$fy26Cogs[$i]-$settlementAdjustment*$net26[$i]/297.247d-$fuel26[$i]*$k.FuelsGross)/($net26[$i]-$fuel26[$i])
}
$quarterProxies = foreach ($i in 0..2) {
    ($priorQ1Revenue[$i]-$priorQ1Fees*$regionalFeeShare[$i]) * (1d+$q1ReportedComps[$i]+$q1NoncompContribution[$i])
}
$stub27 = [decimal]($valuationDate-$qEnd27).Days / ($fyEnd27-$qEnd27).Days
$days28 = [decimal]($valuationDate.AddYears(1)-$qEnd28).Days
$stubMultiple = $days28/($valuationDate-$qEnd27).Days
$latestInventoryDays = $opening.Inventory*365d/$opening.PriorTtmCogs
$latestVendorDays = $opening.Payables*365d/$opening.PriorTtmCogs

function Get-FiledCouponInterest([int]$p,[decimal]$debtNow) {
    if ($p -gt 6) { return $debtNow*$normalizedLoanCost }
    $yearStart = $valuationDate.AddYears($p-1)
    $yearEnd = $valuationDate.AddYears($p)
    $length = [decimal]($yearEnd-$yearStart).Days
    $interest = $noteInterestReference
    foreach ($note in $notes) {
        $remainingDays = [math]::Max(0d,[math]::Min($length,[decimal]($yearEnd-$note.Maturity).Days))
        $postCoupon = $normalizedLoanCost
        if ($note.Maturity.Year -eq 2027) {
            $postCoupon = $firstRefinance
            $secondRefinance = $note.Maturity.AddYears(5)
            $daysAfterReset = [math]::Max(0d,[math]::Min($length,[decimal]($yearEnd-$secondRefinance).Days))
            $interest += $note.Face*($normalizedLoanCost-$firstRefinance)*$daysAfterReset/$length
        }
        $interest += $note.Face*($postCoupon-$note.Coupon)*$remainingDays/$length
    }
    $interest+($debtNow-$startDebt)*$normalizedLoanCost
}

function Get-FirstYear($path) {
    $proxySum = Add-Items $quarterProxies
    foreach ($i in 0..2) {
        $priorFees = $priorQ1Fees*$regionalFeeShare[$i]
        $priorFuel = ($priorQ1Revenue[$i]-$priorFees)*$fuel26[$i]/$net26[$i]
        $growthFromSpace = 0.68d*(([decimal]($fy27Q1Sites[$i]+$fy27Sites[$i])/($fy25Sites[$i]+$fy26Sites[$i]))-1d)
        $nonFuelRest = ($net26[$i]-$priorQ1Revenue[$i]+$priorFees-$fuel26[$i]+$priorFuel)*
            (1d+$path.FY27RestTraffic[$i]/100d)*(1d+$path.FY27RestTicket[$i]/100d)*(1d+$growthFromSpace)
        $fuelRest = ($fuel26[$i]-$priorFuel)*(1.020d+$growthFromSpace)*(1d+@(0.040d,0.020d,0.025d)[$i])
        $paidGrowth = @(0.043d,0.047d,0.055d)[$i]
        $memberYieldGrowth = @(0.023d,0.020d,0.016d)[$i]
        $memberFactor = (1d+$paidGrowth)*(1d+$memberYieldGrowth)
        $feeRest = ($fy26Fees[$i]-$priorFees)*$memberFactor
        $qFuel = $priorFuel*(1d+$q1FuelPrice[$i])*(1d+$q1FuelVolume[$i])
        $qNonFuel = $actualQ1Sales*$quarterProxies[$i]/$proxySum-$qFuel
        $qFees = $actualQ1Fees*$regionalFeeShare[$i]
        $holiday = $stub27*1.2d
        $start28Space = 0.66d*([decimal]$path.Dec27Sites[$i]/$valuationSites[$i]-1d)
        $firstCore = ($qNonFuel+$nonFuelRest*$holiday*$stubMultiple)*(1d+$path.FY27RestTraffic[$i]/120d)*
            (1d+$path.FY27RestTicket[$i]/125d)*(1d+$start28Space)
        $firstFuel = ($qFuel+$fuelRest*$holiday*$stubMultiple)*(1.020d+$start28Space)*(1d+@(-0.055d,-0.020d,-0.025d)[$i])
        $firstFees = ($qFees+$feeRest*$stub27*$stubMultiple)*$memberFactor
        $n = $fy26Members[$i]*(1d+$paidGrowth)*(1d+$paidGrowth*0.285d)
        $feeRevenue = $feeRest*(1d-$stub27)+$firstFees
        @{
            Sites=[decimal]$path.Dec27Sites[$i]; Adds=$path.Dec27Sites[$i]-$valuationSites[$i]
            Core=$nonFuelRest*(1d-$holiday)+$firstCore; Gas=$fuelRest*(1d-$holiday)+$firstFuel
            Members=$n; Fees=$feeRevenue; Yield=$feeRevenue/$n; Partner=0d; GasPrice=1d
            Fiscal27=$qNonFuel+$qFuel+$qFees+$nonFuelRest+$fuelRest+$feeRest
        }
    }
}

function Rebuild([string]$id,[decimal]$discount,[bool]$correctInterest,[bool]$noBorrow,[bool]$freeze,[bool]$correctTariff) {
    if ($id -eq 'D') {
        $assetProceeds = $cash-$card*(1d-$liquidation.Cards)+$opening.Receivables*$liquidation.Receivables+
            $opening.Inventory*$liquidation.Inventory+$startPpe*$liquidation.Ppe+
            ($opening.OtherCurrentAsset+$startLongAsset)*$liquidation.OtherAssets
        $allClaims = $opening.ReportedLiabilities-$opening.SpecialDividend+$liquidation.WindDownAndClaims
        $residual = $assetProceeds-$allClaims
        $df = 1d
        for ($p=1; $p -le $liquidation.Year; $p++) { $df *= 1d+$discount }
        return [pscustomobject]@{ID=$id; PerShare=[math]::Max(0d,1000d*$residual/$df/$dilutedShares);
            Unfloored=1000d*$residual/$df/$dilutedShares; Estate=$assetProceeds; Claims=$allClaims; Residual=$residual}
    }
    $path = $paths[$id]
    $funding = $leverage
    if ($noBorrow) { $funding = 0d }
    $regions = @(Get-FirstYear $path)
    $debt = $startDebt
    $equity = $startEquity
    $ppe = $startPpe
    $wc = $startWc
    $long = $startLong
    $discountDivisor = $fuelMarginInflation = $buildInflation = 1d
    $explicitPV = 0d
    $years = [System.Collections.Generic.List[object]]::new()
    for ($p=1; $p -le 10; $p++) {
        $j = $p-1
        $merchPrior = Add-Items ($regions | ForEach-Object {$_.Core+$_.Gas})
        $next = for ($i=0; $i -lt 3; $i++) {
            $s = $regions[$i]
            if ($p -gt 1) {
                $adds = @($path.AddUS[$j-1],$path.AddCA[$j-1],$path.AddI[$j-1])[$i]
                $traffic = $path.Traffic[$j-1]/100d+@(0d,-0.002d,0.007d)[$i]
                if ($id -eq 'B' -and $i -eq 2) { $traffic += 0.012d }
                $ticket = $path.Ticket[$j-1]/100d+@(0d,-0.003d,-0.005d)[$i]
                $space = (0.30d*$adds+0.35d*$s.Adds)/$s.Sites
                $price = 0.018d
                if ($p -eq 3) { $price=-0.145d }
                if ($p -eq 4) { $price=0.118d }
                $baseRenewal = @(0.924d,0.924d,0.865d)[$i]
                $longRenewal = @($path.RetentionNorth,$path.RetentionNorth,$path.RetentionOther)[$i]
                $renewal = $baseRenewal+($longRenewal-$baseRenewal)*[math]::Min(1d,$p/7d)
                if ($p -eq 3) { $renewal -= 0.009d }
                if ($p -eq 4) { $renewal += 0.005d }
                $members = $s.Members*(1d-$baseRenewal+$renewal+0.015d+0.38d*$traffic+0.65d*$adds/$s.Sites)
                $yield = $s.Yield*(1d+$k.FeePrice+0.13d*$traffic)
                if ($id -eq 'C') { $yield /= 1.006d }
                $new = @{
                    Sites=$s.Sites+$adds; Adds=$adds; Core=$s.Core*(1d+$space)*(1d+$traffic)*(1d+$ticket)
                    Gas=$s.Gas*(1.009d+$space+0.42d*$traffic)*(1d+$price); GasPrice=$s.GasPrice*(1d+$price)
                    Members=$members; Yield=$yield; Fees=$members*$yield
                    Partner=$merchPrior*$path.PartnerShare[$j]*@(0.10d,0.05d,0.85d)[$i]
                }
            } else { $new=$s.Clone() }
            $m = $new.Core+$new.Gas+$new.Partner
            $v = $m+$new.Fees
            $stockPay = 0.003d*$v
            $pricing = 0d
            if ($p -eq 1) {
                $base = $fy26Sga[$i]-$fy26Sbc*$fy26Revenue[$i]/$fiscal26Sales
                $area = [decimal]($valuationSites[$i]+$new.Sites)/($fy25Sites[$i]+$fy26Sites[$i])
                $labor = $base*0.55d*$area*1.05d
                $occupancy = $base*0.15d*$area*1.025d
                $variable = $base*0.20d*$m/$net26[$i]
                $central = $base*0.10d*1.068d
            } else {
                $wage = @(0.033d,0.032d,0.034d)[$i]
                if ($p -ge 6) { $wage -= 0.005d }
                $area = $new.Sites/$s.Sites
                $labor = $s.Labor*$area*(1d+$wage+0.39d*$traffic-$k.LaborEfficiency)
                $occupancy = $s.Occupancy*$area*(1d+@(0.024d,0.025d,0.027d)[$i])
                $variable = $s.Variable*$m/$s.Merch
                $central = $s.Central*(1.012d+0.52d*($m/$s.Merch-1d))
                $newBaseSga = $labor+$occupancy+$variable+$central+$stockPay
                $pricing = $k.CoreSavingPassThrough*[math]::Max(0d,$s.SgaBase/$s.Merch-$newBaseSga/$m)
            }
            $fuelGross = $new.Gas*$k.FuelsGross*$fuelMarginInflation/$new.GasPrice
            if ($id -eq 'C') { $fuelGross *= 1d-0.012d*$j }
            $coreGross = $new.Core*($coreSpread[$i]+$path.GrossBps[$j]/10000d+$k.GrossEdge*[math]::Min(1d,$j/5d)-$pricing)
            $partnerGross = $new.Partner*(0.08d+0.002d*$j)
            $new.Labor=$labor; $new.Occupancy=$occupancy; $new.Variable=$variable; $new.Central=$central
            $new.Merch=$m; $new.Revenue=$v; $new.Sbc=$stockPay
            $new.SgaBase=$labor+$occupancy+$variable+$central+$stockPay
            $new.Sga=$new.SgaBase+$path.PartnerCost[$j]*@(0.10d,0.05d,0.85d)[$i]
            $new.Cogs=$m-$coreGross-$fuelGross-$partnerGross
            $new
        }
        $regions = @($next)
        $revenue = Add-Items $regions.Revenue
        $goods = Add-Items $regions.Merch
        $cogs = Add-Items $regions.Cogs
        $sga = Add-Items $regions.Sga
        $locations = Add-Items $regions.Sites
        $newLocations = Add-Items $regions.Adds
        $fees = Add-Items $regions.Fees
        $leaseCapex = 0.122d*$locations/939d
        $building = ($newLocations+5d)*$k.NewSiteCost*$buildInflation
        if ($p -eq 3) { $building *= 0.96d }
        $cashCapex = $building+$ppe*$k.MaintenanceRate+$revenue*$k.ItOther+$path.PartnerCost[$j]*0.7d
        if ($p -eq 1) {
            $cashCapex=($fy27CapexPlan-$actualQ1Capex)*(1d-$stub27)+$path.FY28Capex*(0.260d+$days28/371d)
        }
        $capex = $cashCapex+$leaseCapex
        $depreciation = ($ppe+$capex/2d)*$k.Depreciation
        $blend = [math]::Min(1d,$j/7d)
        $inventoryDays = $latestInventoryDays+($path.InventoryEnd-$latestInventoryDays)*$blend
        $vendorDays = $latestVendorDays+($path.PayableEnd-$latestVendorDays)*$blend
        if ($p -eq 3) { $inventoryDays += 1d; $vendorDays -= 0.6d }
        if ($p -eq 4) { $inventoryDays -= 0.3d }
        $operatingAssets = ($k.OperatingCash+$card+$opening.Receivables+$opening.OtherCurrentAsset)*$goods/$opening.PriorTtmNetSales+
            $cogs*$inventoryDays/365d
        $operatingLiab = ($opening.Rewards+$startMiscLiab)*$goods/$opening.PriorTtmNetSales+$cogs*$vendorDays/365d+
            $opening.Salary*(Add-Items $regions.Labor)/$deferredLaborBase+$opening.FeesDeferred*$fees/5.990d
        $wcNow = $operatingAssets-$operatingLiab
        $rent = $opening.OperatingRou*$locations/(Add-Items $valuationSites)
        $rentDebt = $rent-$opening.OperatingRou+$startRentLiab
        $otherAsset = $startLongAsset*$revenue/$opening.PriorTtmRevenue+$k.UnavailableCash
        $otherLiab = $startLongLiab*$revenue/$opening.PriorTtmRevenue
        $longNow = $rent+$otherAsset-$rentDebt-$otherLiab
        $ebit = $revenue-$cogs-$sga
        if ($freeze -and $p -gt 7) {
            $anchor=$years[6]
            $capex=$revenue*$anchor.Capex/$anchor.Revenue
            $depreciation=$revenue*$anchor.Da/$anchor.Revenue
            $ebit=$revenue*$anchor.Ebit/$anchor.Revenue
            $targetWc=$revenue*$anchor.Wc/$anchor.Revenue
            $operatingLiab+=$wcNow-$targetWc
            $wcNow=$targetWc
        }
        $wcSpend=$wcNow-$wc
        $otherSpend=$longNow-$long
        $investment=$capex-$depreciation+$wcSpend+$otherSpend
        $interest=$debt*$k.DebtRate
        if ($correctInterest) { $interest=Get-FiledCouponInterest $p $debt }
        elseif ($p -eq 1) { $interest=$debt*(0.0205d+0.40d*$k.DebtRate) }
        $preTax=$ebit-$interest
        $netIncome=$preTax*$taxFactor
        $borrowing=$funding*$investment
        $tariffCash=0d
        if ($correctTariff -and $p -eq 1) { $tariffCash=$afterTaxTariffCash }
        $cashToOwners=$netIncome+$depreciation-$capex-$wcSpend-$otherSpend+$borrowing-$tariffCash
        Check $cashToOwners ($netIncome-(1d-$funding)*$investment-$tariffCash) "$id P$p owner cash"
        $ppe+=$capex-$depreciation
        $equity+=$netIncome-$tariffCash-$cashToOwners
        $debt+=$borrowing
        $assetTotal=$operatingAssets+$ppe+$rent+$otherAsset
        $liabilityTotal=$operatingLiab+$rentDebt+$otherLiab+$debt
        Check ($assetTotal-$liabilityTotal) $equity "$id P$p balance sheet"
        Check ($ppe+$wcNow+$longNow) ($debt+$equity) "$id P$p sources of capital"
        $discountDivisor*=1d+$discount
        $pv=$cashToOwners/$discountDivisor
        $explicitPV+=$pv
        $years.Add([pscustomobject]@{
            ID=$id; Period=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$revenue
            Sites=$locations; CashCapex=$cashCapex; Cogs=$cogs; Sga=$sga; Sbc=(Add-Items $regions.Sbc)
            Ebit=$ebit; Interest=$interest; PreTax=$preTax; Taxes=$preTax-$netIncome; NI=$netIncome
            Da=$depreciation; Capex=$capex; Wc=$wcNow; WcSpend=$wcSpend; OtherSpend=$otherSpend
            Investment=$investment; Borrowing=$borrowing; TariffCash=$tariffCash; Owner=$cashToOwners; PV=$pv
            Assets=$assetTotal; Liab=$liabilityTotal; Equity=$equity; Debt=$debt
            Ito=$ppe+$wcNow+$longNow; SgaMargin=$sga/$revenue
        })
        $wc=$wcNow; $long=$longNow
        $fuelMarginInflation*=1.011d
        $buildInflation*=1.023d
    }
    $R=$k.TerminalR
    if ($id -eq 'C') { $R=$discount }
    $terminalEbit=$years[9].Ebit*(1d+$k.G)
    $nopat=$terminalEbit*$taxFactor
    $terminalInvestment=$nopat*$k.G/$R
    $terminalInterest=$debt*$k.DebtRate
    if ($correctInterest) { $terminalInterest=Get-FiledCouponInterest 11 $debt }
    $terminalNet=($terminalEbit-$terminalInterest)*$taxFactor
    $ownerTerminal=$terminalNet-(1d-$funding)*$terminalInvestment
    $terminalValue=$ownerTerminal/($discount-$k.G)
    $terminalPV=$terminalValue/$discountDivisor
    $full=1000d*($extra+$explicitPV+$terminalPV)/$dilutedShares
    [pscustomobject]@{
        ID=$id; Rows=$years; PerShare=[math]::Max(0d,$full); Unfloored=$full; ExplicitPV=$explicitPV
        TerminalPV=$terminalPV; TerminalValue=$terminalValue; TerminalEbit=$terminalEbit; Nopat=$nopat; R=$R
        TerminalInvestment=$terminalInvestment; TerminalInterest=$terminalInterest; TerminalNI=$terminalNet
        TerminalBorrowing=$funding*$terminalInvestment; TerminalOwner=$ownerTerminal; Discount10=$discountDivisor
    }
}

$ids=@('A','B','C','D')
$base = foreach ($id in $ids) { Rebuild $id $rate $false $false $false $false }
$financeOnly = foreach ($id in $ids) { Rebuild $id $rate $true $false $false $false }
$fixed = foreach ($id in $ids) { Rebuild $id $rate $true $false $false $true }
$comparison = for ($i=0; $i -lt $ids.Count; $i++) {
    [pscustomobject]@{ID=$ids[$i]; OriginalRebuilt=$base[$i].PerShare; Corrected=$fixed[$i].PerShare;
        ShownOriginal=(Round-Cents $base[$i].PerShare); FinanceOnly=(Round-Cents $financeOnly[$i].PerShare);
        ShownCorrected=(Round-Cents $fixed[$i].PerShare)}
}
$sensitivity = foreach ($id in $ids) {
    [pscustomobject]@{ID=$id
        Minus100=(Round-Cents (Rebuild $id ($rate-0.01d) $true $false $false $true).PerShare)
        Plus100=(Round-Cents (Rebuild $id ($rate+0.01d) $true $false $false $true).PerShare)
        NoBorrow=(Round-Cents (Rebuild $id $rate $true $true $false $true).PerShare)
        Freeze=(Round-Cents (Rebuild $id $rate $true $false $true $true).PerShare)
    }
}

# Only after independent reconstruction compare each outcome and period with the archives.
$published = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$publishedSensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
for ($i=0; $i -lt $ids.Count; $i++) {
    $id=$ids[$i]
    Check $base[$i].PerShare ([decimal]$published[$i].PerShare) "$id independently rebuilt valuation"
    Check (Rebuild $id ($rate-0.01d) $false $false $false $false).PerShare ([decimal]$publishedSensitivity[$i].Minus100) "$id published lower rate"
    Check (Rebuild $id ($rate+0.01d) $false $false $false $false).PerShare ([decimal]$publishedSensitivity[$i].Plus100) "$id published higher rate"
    Check (Rebuild $id $rate $false $true $false $false).PerShare ([decimal]$publishedSensitivity[$i].NoBorrow) "$id published no borrowing"
    Check (Rebuild $id $rate $false $false $true $false).PerShare ([decimal]$publishedSensitivity[$i].NoFade) "$id published P7 ratio hold"
    if ($id -eq 'D') { continue }
    $oldRows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    for ($j=0; $j -lt 10; $j++) {
        $actual=$base[$i].Rows[$j]
        $old=$oldRows[$j]
        foreach ($line in @('Revenue','Cogs','Sga','Ebit','Sbc','Da','Capex','Interest','NI','Assets','Liab','Equity','Debt','Owner')) {
            Check $actual.$line ([decimal]$old.$line) "$id period $($j+1) $line"
        }
    }
}
$weightBefore=Round-Cents (Add-Items ($comparison | ForEach-Object {$_.ShownOriginal*$probability[$_.ID]}))
$weightFinance=Round-Cents (Add-Items ($comparison | ForEach-Object {$_.FinanceOnly*$probability[$_.ID]}))
$weightAfter=Round-Cents (Add-Items ($comparison | ForEach-Object {$_.ShownCorrected*$probability[$_.ID]}))
'r={0:P4} g={1:P4} excess={2:N6} debt={3:N6} capital={4:N6} L={5:P6} shares={6:N3}' -f $rate,$k.G,$extra,$startDebt,$initialCapital,$leverage,$dilutedShares
$comparison | Format-Table | Out-String
$sensitivity | Format-Table | Out-String
'Printed weighted {0:F2} to {1:F2} to {2:F2}; effects {3:F2}, {4:F2}; P1 tariff cash {5:F6}bn' -f
    $weightBefore,$weightFinance,$weightAfter,($weightFinance-$weightBefore),($weightAfter-$weightFinance),$afterTaxTariffCash
$fixed | Select-Object ID,Unfloored,ExplicitPV,TerminalPV,Nopat,R,TerminalInvestment,TerminalNI,TerminalBorrowing,TerminalOwner,TerminalValue,Discount10 | Format-Table | Out-String -Width 220
if ($WriteSchedules) {
    $fixed | Where-Object ID -ne 'D' | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv') -NoTypeInformation
    $fixed | Select-Object ID,PerShare,Unfloored,ExplicitPV,TerminalPV,TerminalValue,TerminalEbit,Nopat,R,TerminalInvestment,TerminalInterest,TerminalNI,TerminalBorrowing,TerminalOwner,Discount10,Estate,Claims,Residual |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-values.csv') -NoTypeInformation
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $invariant=[Globalization.CultureInfo]::InvariantCulture
    $jsonRows=for ($i=0; $i -lt $ids.Count; $i++) {
        $id=$ids[$i]
        if ($id -eq 'D') { $name='Liquidity Failure' } else { $name=$paths[$id].Label }
        '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f
            $name,$probability[$id].ToString('0.00',$invariant),$comparison[$i].ShownCorrected.ToString('F2',$invariant)
    }
    $json="[`n"+($jsonRows -join ",`n")+"`n]"
    $parsed=ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne $ids.Count) { throw 'Invalid JSON outcome count' }
    $jsonWeights=0d
    $jsonValue=0d
    for ($i=0; $i -lt $ids.Count; $i++) {
        $outcome=$parsed[$i]
        $id=$ids[$i]
        if ($outcome.PSObject.Properties.Name.Count -ne 3 -or
            (@($outcome.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value') { throw 'Invalid JSON keys' }
        $expectedName='Liquidity Failure'
        if ($id -ne 'D') { $expectedName=$paths[$id].Label }
        if ($outcome.name -ne $expectedName) { throw 'JSON name mismatch' }
        Check ([decimal]$outcome.fair_value) $comparison[$i].ShownCorrected "$id JSON fair value"
        Check ([decimal]$outcome.probability) $probability[$id] "$id JSON probability"
        $jsonWeights+=[decimal]$outcome.probability
        $jsonValue+=[decimal]$outcome.probability*[decimal]$outcome.fair_value
    }
    Check $jsonWeights 1d 'JSON probability sum'
    Check (Round-Cents $jsonValue) $weightAfter 'JSON weighted value'
    $head=@('## Outcome table','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
    $rows=for ($i=0; $i -lt $ids.Count; $i++) {
        '| {0} | {1} | {2:F2} | ${3:F2} |' -f $ids[$i],$parsed[$i].name,$parsed[$i].probability,$parsed[$i].fair_value
    }
    $lines=$head+$rows+@('',('**Weighted fair value:** ${0:F2} per share' -f $weightAfter),'','```json',$json,'```')
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.md') -Encoding UTF8
}
