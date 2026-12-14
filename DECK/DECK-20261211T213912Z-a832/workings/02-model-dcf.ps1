param(
    [decimal]$RateShift=0,
    [string]$Change='',
    [decimal]$Level=0,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios,
    [switch]$Schedules,
    [switch]$Screen,
    [switch]$ExportSchedules,
    [switch]$Initial,
    [switch]$RefuteCorrections
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$actualUnusedFacility = [decimal]499.412
$contractFeePerDay = $actualUnusedFacility*[decimal]0.001/[decimal]360
$contractMaturity = [datetime]'2031-08-27'
if (-not $Initial) {
    $revisionPath = Join-Path $PSScriptRoot '02-model-revisions.ps1'
    if (Test-Path -LiteralPath $revisionPath) { . $revisionPath }
}

function Get-Sum([decimal[]]$values) {
    $sum = [decimal]0
    foreach ($v in $values) { $sum += $v }
    $sum
}

function Get-WorkingCapital($snapshot) {
    [decimal]$snapshot.AR + [decimal]$snapshot.Inventory + [decimal]$snapshot.Prepaid - [decimal]$snapshot.AP - [decimal]$snapshot.Accrual
}

function Get-OperatingCapital($snapshot) {
    (Get-WorkingCapital $snapshot) + $snapshot.CashMin + $snapshot.PP + $snapshot.Cloud + $snapshot.Legacy + $snapshot.GrowthAssets + $snapshot.ROU - $snapshot.Lease
}

function New-OpeningBalance($settings) {
    $fraction = $settings.DaysElapsed / $settings.QuarterDays
    $snapshot = @{}
    $seasonScale = (Get-Sum $annualFY27) / [decimal]5472.296
    foreach ($field in @('AR','Inventory','Prepaid','AP','Accrual')) {
        $snapshot[$field] = [decimal]$sep[$field] + $fraction * $seasonScale * $settings.StubWCScale * ([decimal]$priorDec[$field] - [decimal]$priorSep[$field])
    }
    $beforeRevenue = (Get-Sum $estFY27Q3) * $fraction
    $beforeEBIT = $beforeRevenue*$q3NormalizedMargin
    $preDateFee = $settings.FacilityFee*$fraction/4
    if ($RefuteCorrections) { $preDateFee = $contractFeePerDay*$settings.DaysElapsed }
    $beforeNI = ($beforeEBIT - $preDateFee) * (1 - $settings.Tax)
    $beforeDA = [decimal]19.4 * $fraction
    $beforeSBC = $beforeRevenue*$stubSBCrate
    $beforeCapex = ($fy27Caps - $fy27H1Caps)*[decimal]0.55*$fraction
    $beforeTech = ($fy27CapsAndCloud-$fy27Caps)*[decimal]0.55*$fraction
    $beforeWC = (Get-WorkingCapital $snapshot) - (Get-WorkingCapital $sep)
    $snapshot.PP = [decimal]$sep.PP+$beforeCapex-$beforeDA
    $snapshot.Cloud = [decimal]20.529+$beforeTech
    $snapshot.Legacy = [decimal]$sep.OtherNet-[decimal]20.529
    $snapshot.GrowthAssets = [decimal]0
    $snapshot.CashMin = $settings.CashMin
    $snapshot.ROU = [decimal]$sep.ROU
    $snapshot.Lease = [decimal]$sep.Lease
    $snapshot.Debt = $settings.Debt
    $snapshot.Equity = (Get-OperatingCapital $snapshot) - $snapshot.Debt
    $nearTermTax = [decimal]88.655 - [decimal]15.572
    $refundNetTax = $settings.RefundOct * (1-$settings.Tax)
    $cash = $settings.Cash + $beforeNI + $beforeDA + $beforeSBC - $beforeCapex - $beforeTech - $beforeWC + $refundNetTax - $nearTermTax - $settings.BuybackOct
    @{
        Balance=$snapshot; Excess=$cash-$settings.CashMin-$settings.CashExcluded; Cash=$cash; Revenue=$beforeRevenue
        EBIT=$beforeEBIT; NI=$beforeNI; DA=$beforeDA; SBC=$beforeSBC; Capex=$beforeCapex; Tech=$beforeTech
        WC=$beforeWC; Refund=$refundNetTax; TaxReserve=$nearTermTax; Fraction=$fraction
    }
}

function New-BrandState($template, [decimal]$revenue) {
    $markets = @()
    foreach ($part in @((1-[decimal]$template.International), ([decimal]$template.International))) {
        $wh = $revenue * $part * [decimal]$template.Wholesale / [decimal]$template.WPrice
        $dtc = $revenue * $part * (1-[decimal]$template.Wholesale) / [decimal]$template.DPrice
        $markets += @{
            Doors=[decimal]$template.Doors*$part; Stores=[decimal]$template.Stores*$part
            WH=$wh; Retail=$dtc*[decimal]$template.DtcStore; Online=$dtc*(1-[decimal]$template.DtcStore)
        }
    }
    $baseUnits = Get-Sum @($markets | ForEach-Object { $_.WH+$_.Retail+$_.Online })
    @{ Template=$template; Markets=$markets; StartSales=$revenue; StartUnits=$baseUnits; BaseASP=$revenue/$baseUnits; RealizedFactor=[decimal]1; ListFactor=[decimal]1; CostBase=[decimal]$template.COGS }
}

function Get-BrandForecast($state, $path, $settings, [int]$year, [decimal]$cycle) {
    $t = $state.Template
    $code = $t.Code
    $grow = [decimal]0
    $price = [decimal]0
    $penalty = [decimal]0
    $transition = [decimal]0
    $storesAdded = [decimal]0
    if ($year -gt 1) {
        $grow = [decimal]$path[($code+'Reach')][$year-2]
        if ($code -eq 'H' -and $path.HPenalty -eq 0) { $grow = $grow * $settings.HokaReach }
        if ($code -eq 'U' -and $path.UPenalty -eq 0) { $grow = $grow * $settings.UggReach }
        $price = [decimal]0.017
        if ($code -ne 'O') { $price = [decimal]$path[($code+'Price')] }
        if ($year -lt 6 -and $code -ne 'O') { $penalty = [decimal]$path[($code+'Penalty')] }
        if ($year -eq 5) { $penalty *= [decimal]0.5 }
        $state.RealizedFactor *= (1 + $price - $penalty)
        $state.ListFactor *= (1 + $price)
        $transition = [decimal]($year-1)/9
    }
    $costTarget = [decimal]$path[($code+'Cost')]
    # A higher input means more landed cost. These stress knobs gradually reach full effect.
    if ($code -eq 'H' -and $path.HPenalty -eq 0) { $costTarget += $settings.HokaLanded }
    if ($code -eq 'U' -and $path.UPenalty -eq 0) { $costTarget += $settings.UggLanded }
    if (($code -eq 'H' -and $path.HPenalty -gt 0) -or ($code -eq 'U' -and $path.UPenalty -gt 0)) { $costTarget += $settings.FailureLanded }
    $costFraction = $state.CostBase + ($costTarget-$state.CostBase)*$transition
    if ($path.HPenalty -gt 0 -and $path.UPenalty -gt 0) {
        $costFraction += [decimal]0.012 *(1-[math]::Abs([decimal]($year-5))/5) * $transition
    }
    $cogsPerUnit = $state.BaseASP * $costFraction * $state.ListFactor
    # Factory/materials, ordinary duties, freight and fulfillment. Brand fit failures change realized prices above.
    $factoryUnit = $cogsPerUnit*[decimal]0.82
    $dutyUnit = $cogsPerUnit*[decimal]0.10
    $freightUnit = $cogsPerUnit*[decimal]0.08
    $whUnits = [decimal]0; $storeUnits = [decimal]0; $onlineUnits = [decimal]0; $doors = [decimal]0; $stores = [decimal]0
    $regional = [decimal[]]@(0,0)
    for ($j=0; $j -lt $state.Markets.Count; $j++) {
        $m = $state.Markets[$j]
        if ($year -gt 1) {
            $geoChange = ([decimal]0.020*$j - [decimal]0.010*(1-$j)) * (1-$transition)
            $doorPace = (1 + [decimal]0.55*$grow + $geoChange)
            $withinDoor = (1 + $grow + $geoChange - [decimal]0.004 - $transition*[decimal]0.002) / $doorPace
            $m.WH = ($m.WH/$m.Doors)*$withinDoor*($m.Doors*$doorPace)
            $m.Doors *= $doorPace
            if ($m.Stores -gt 0) {
                $storePace = 1 + ([decimal]0.65*$grow + $geoChange + [decimal]0.009*(1-$transition))*[decimal]$path.Footprint
                $withinStore = (1 + $grow + $geoChange + [decimal]0.015*(1-$transition)) / $storePace
                $m.Retail = ($m.Retail/$m.Stores)*$withinStore*($m.Stores*$storePace)
                $storesAdded += [math]::Max([decimal]0, [decimal]($m.Stores*($storePace-1)))
                $m.Stores *= $storePace
            }
            $m.Online *= (1 + $grow + $geoChange + [decimal]0.003*(1-$transition))
        }
        $brandCycle = $cycle
        if ($code -eq 'H') { $brandCycle *= [decimal]0.91 }
        if ($code -eq 'O') { $brandCycle *= [decimal]1.11 }
        $regionalWH = $m.WH*(1-$brandCycle*[decimal]0.99)
        $regionalStore = $m.Retail*(1-$brandCycle*[decimal]0.71)
        $regionalOnline = $m.Online*(1-$brandCycle*[decimal]0.62)
        $whUnits += $regionalWH
        $storeUnits += $regionalStore
        $onlineUnits += $regionalOnline
        $doors += $m.Doors
        $stores += $m.Stores
        $regional[$j] = $state.RealizedFactor * (1-$brandCycle*[decimal]0.27) * ($regionalWH*[decimal]$t.WPrice+($regionalStore+$regionalOnline)*[decimal]$t.DPrice)
    }
    $priceShock = 1-$brandCycle*[decimal]0.27
    $whSales = $whUnits*[decimal]$t.WPrice*$state.RealizedFactor*$priceShock
    $storeSales = $storeUnits*[decimal]$t.DPrice*$state.RealizedFactor*$priceShock
    $onlineSales = $onlineUnits*[decimal]$t.DPrice*$state.RealizedFactor*$priceShock
    $sales = $whSales+$storeSales+$onlineSales
    $units = $whUnits+$storeUnits+$onlineUnits
    $unitScale = $units/$state.StartUnits
    $fixedScale = [decimal]0.24 + [decimal]0.76*$unitScale
    $shopScale = $unitScale
    if ($t.Stores -gt 0) { $shopScale = $stores/[decimal]$t.Stores }
    $expense = @{
        Payroll=$state.StartSales*[decimal]$t.Payroll*([decimal]0.45*$fixedScale + [decimal]0.30*$shopScale + [decimal]0.25*$unitScale)*$state.ListFactor
        Marketing=$sales*([decimal]$t.Marketing + $transition*[decimal]0.007 + $penalty*[decimal]0.25)
        Rent=$state.StartSales*[decimal]$t.Rent*([decimal]0.22 + [decimal]0.78*$shopScale)*$state.ListFactor
        Service=$sales*[decimal]$t.Service + $state.StartSales*$brandCycle*[decimal]0.010
        RD=$sales*[decimal]$t.RD
        DA=$sales*[decimal]$t.Dep
    }
    $factory = $units*$factoryUnit
    $duty = $units*$dutyUnit
    $freight = $units*$freightUnit
    $obsolescence = $units*$cogsPerUnit*$brandCycle*[decimal]0.10
    $cogs = $factory+$duty+$freight+$obsolescence
    $ebit = $sales-$cogs-(Get-Sum @($expense.Values))
    [pscustomobject]@{
        Brand=$code; Sales=$sales; WH=$whSales; StoresDTC=$storeSales; Online=$onlineSales; Domestic=$regional[0]; International=$regional[1]
        Doors=$doors; Stores=$stores; NewStores=$storesAdded; Units=$units; WHUnits=$whUnits; UnitsPerDoor=$whUnits/$doors; ASP=$sales/$units
        Factory=$factory; Duties=$duty; Freight=$freight; Obsolescence=$obsolescence; COGS=$cogs
        Payroll=$expense.Payroll; Marketing=$expense.Marketing; Rent=$expense.Rent; Service=$expense.Service; RD=$expense.RD; DA=$expense.DA; EBIT=$ebit
    }
}

function Get-OutcomeValue($settings, $path, [string]$id, [decimal]$shift, [bool]$noBorrow, [bool]$hold) {
    $rate = $settings.Treasury + $settings.ERP + $shift
    $g = $settings.Growth
    $return = $rate
    if ($path.Moat) { $return = $settings.PremiumReturn }
    $buildReturn = $settings.Treasury + $settings.ERP
    if ($path.Moat) { $buildReturn = $settings.PremiumReturn }
    if ($g -ge $rate -or ($path.Moat -and $return -le $rate)) { throw 'Unusable discount rate, permanent growth, or moat return.' }
    $opening = New-OpeningBalance $settings
    if ($RefuteCorrections) { $opening.Excess -= [decimal]0.082550495-[decimal]0.002336675 }
    $balance = $opening.Balance
    $fundedCapital = (Get-WorkingCapital $sep) + [decimal]$sep.PP + [decimal]$sep.OtherNet + $settings.CashMin + [decimal]$sep.ROU - [decimal]$sep.Lease
    $debtShare = $settings.Debt/$fundedCapital
    if ($noBorrow) { $debtShare = [decimal]0 }
    $states = @()
    for ($j=0; $j -lt 3; $j++) {
        $preDateSales = $actualFY27H1[$j]+$estFY27Q3[$j]*$opening.Fraction
        $currentStub = $annualFY27[$j]-$preDateSales
        $nextStub = $preDateSales*(1+$FY28Growth[$j])
        $states += (New-BrandState $brands[$j] ($currentStub+$nextStub))
    }
    $salesBase = Get-Sum @($states | ForEach-Object { $_.StartSales })
    $rows = @(); $details = @(); $balances = @()
    $openingSharedDepreciation = [decimal]0
    $prevRevenue = [decimal]0; $pv = [decimal]0; $discount = [decimal]1
    for ($year=1; $year -le 10; $year++) {
        $cycle = [decimal]0
        if ($year -eq 3) { $cycle = $settings.MarketShock }
        if ($year -eq 4) { $cycle = $settings.MarketShock*[decimal]0.31 }
        $forecast = @($states | ForEach-Object { Get-BrandForecast $_ $path $settings $year $cycle })
        foreach ($f in $forecast) { $details += [pscustomobject](@{ID=$id;Period=$year} + @{$f.Brand=$f}) }
        $sales = Get-Sum @($forecast.Sales)
        $wh = Get-Sum @($forecast.WH)
        $units = Get-Sum @($forecast.Units)
        $storesAdded = Get-Sum @($forecast.NewStores)
        $cogs = Get-Sum @($forecast.COGS)
        $gross = $sales-$cogs
        $brandEBIT = Get-Sum @($forecast.EBIT)
        $firmScale = $sales/$salesBase
        $capacityScale = (1+[decimal]0.56*($firmScale-1))
        $fixedDistribution = $capacityScale
        if ($id -eq 'E' -and $year -gt 5) { $fixedDistribution *= (1-[decimal]0.17*[decimal]($year-5)/5) }
        $distribution = [decimal]0.030*$sales + [decimal]0.0187*$salesBase*$fixedDistribution + $sales*$cycle*[decimal]0.023
        $corporateRate = [decimal]0.0278 - $settings.SharedEfficiency*([decimal]($year-1)/9)
        $sbc = $sales*[decimal]0.0083
        $corpFactor = 1 + ([decimal]$path.Corporate-1)*[decimal]($year-1)/9
        $otherCorporate = $corpFactor * ($salesBase*[decimal]0.0460*$capacityScale+$sales*$corporateRate)
        $shared = $distribution+$otherCorporate+$sbc
        $ebit = $brandEBIT-$shared

        $facility = $settings.FacilityFee*$firmScale
        if ($RefuteCorrections -and $year -le 5) {
            $from = ([datetime]'2026-12-11').AddYears($year-1)
            $to = $from.AddYears(1)
            $periodDays = [decimal]($to-$from).Days
            $replacementDays = if ($to -gt $contractMaturity) { [decimal]($to-$contractMaturity).Days } else { [decimal]0 }
            $facility = ($periodDays-$replacementDays)*$contractFeePerDay+$facility*$replacementDays/$periodDays
        }
        $interest = $balance.Debt*$settings.DebtRate+$facility
        $physical = $settings.CapexScale * ($sales*[decimal]0.0120 + $storesAdded*[decimal]0.82 + $salesBase*[decimal]0.0045*$capacityScale)
        if ($year -eq 1) { $physical += [decimal]24 }
        $cloud = $sales*[decimal]0.0038
        if ($year -eq 1) { $cloud += [decimal]7 }
        $physicalDA = $settings.DAScale*([decimal]0.166*$balance.PP+[decimal]0.10*$physical)
        $cloudDA = [decimal]0.13*$balance.Cloud+[decimal]0.06*$cloud
        $da = $physicalDA+$cloudDA
        if ($RefuteCorrections) {
            $brandDepreciation = Get-Sum @($forecast.DA)
            if ($year -eq 1) { $openingSharedDepreciation = $physicalDA/$settings.DAScale+$cloudDA-$brandDepreciation }
            $daChange = $da-$brandDepreciation-$openingSharedDepreciation*$capacityScale
        } else {
            $embeddedDepreciation = $physicalDA/$settings.DAScale+$cloudDA
            $daChange = $da-$embeddedDepreciation
        }
        $shared += $daChange
        $otherCorporate += $daChange
        $ebit -= $daChange

        $next = @{
            AR=$wh*([decimal]0.145 + [decimal]0.15*$cycle)*$settings.WCScale
            Inventory=$cogs*([decimal]0.267 + [decimal]0.28*$cycle)*$settings.WCScale
            Prepaid=$sales*[decimal]0.0328
            AP=$cogs*([decimal]0.235 - [decimal]0.11*$cycle)
            Accrual=$sales*[decimal]0.0472
            CashMin=$settings.CashMin*$firmScale
            PP=$balance.PP+$physical-$physicalDA
            Cloud=$balance.Cloud+$cloud-$cloudDA
            Legacy=$balance.Legacy
            ROU=$opening.Balance.ROU*$capacityScale
            Lease=$opening.Balance.Lease + $opening.Balance.ROU*($capacityScale-1)
        }
        if ($hold -and $year -gt 5) {
            $anchor = $rows[4]
            $factor = $sales/$anchor.Revenue
            $ebit = $anchor.EBIT*$factor
            $gross = $anchor.Gross*$factor
            $shared = $anchor.Shared*$factor
            $brandEBIT = $ebit+$shared
            $physical = $anchor.Capex*$factor
            $da = $anchor.DA*$factor
            $physicalDA = $anchor.PhysicalDA*$factor
            $cloudDA = $da-$physicalDA
            $cloud = $anchor.CloudSpend*$factor
            foreach ($field in @('AR','Inventory','Prepaid','AP','Accrual','CashMin')) { $next[$field] = $anchor.Balance[$field]*$factor }
            $next.PP = $balance.PP+$physical-$physicalDA
            $next.Cloud = $balance.Cloud+$cloud-$cloudDA
        }
        $wc = (Get-WorkingCapital $next) - (Get-WorkingCapital $balance) + $next.CashMin-$balance.CashMin
        $tax = ($ebit-$interest)*$settings.Tax
        $ni = $ebit-$interest-$tax
        $nopat = $ebit*(1-$settings.Tax)
        $supplement = [decimal]0
        if ($year -ge 8 -and -not $hold) {
            $phase = [decimal]($year-7)/3
            # Close the mature reinvestment gap as growth investment turns into additions to the capital stock.
            $required = ($g/$buildReturn)*$nopat
            $organicAtStableGrowth = $physical-$da+$cloud + ((Get-WorkingCapital $next)+$next.CashMin)*$g
            $supplement = [math]::Max([decimal]0,[decimal](($required-$organicAtStableGrowth)*$phase))
        }
        $growthPlant = $supplement*[decimal]0.60
        $growthOther = $supplement-$growthPlant
        $physical += $growthPlant
        $next.PP += $growthPlant
        $next.GrowthAssets = $balance.GrowthAssets+$growthOther
        $other = $cloud+$growthOther
        $netInvestment = $physical-$da+$wc+$other
        $borrow = [math]::Max([decimal](-$balance.Debt), [decimal]($debtShare*$netInvestment))
        $next.Debt = $balance.Debt+$borrow
        $owner = $ni-$netInvestment+$borrow
        $next.Equity = $balance.Equity+$ni-$owner
        $assets = $next.AR+$next.Inventory+$next.Prepaid+$next.CashMin+$next.PP+$next.Cloud+$next.Legacy+$next.GrowthAssets+$next.ROU
        $operatingLiabilities = $next.AP+$next.Accrual+$next.Lease
        $difference = $assets-$operatingLiabilities-$next.Debt-$next.Equity
        if ([math]::Abs([decimal]$difference) -gt [decimal]0.00000001) { throw "Unbalanced operating balance sheet: $id P$year." }
        $discount *= 1+$rate
        $pvOwner = $owner/$discount
        $pv += $pvOwner
        $growth = [decimal]0
        if ($year -gt 1) { $growth = $sales/$prevRevenue-1 }
        $rows += [pscustomobject]@{
            ID=$id; Period=$year; Revenue=$sales; HOKA=$forecast[0].Sales; UGG=$forecast[1].Sales; OtherBrands=$forecast[2].Sales
            Growth=$growth; Gross=$gross; BrandEBIT=$brandEBIT; Shared=$shared; Distribution=$distribution; Corporate=$otherCorporate; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Taxes=$tax; NI=$ni; NOPAT=$nopat
            DA=$da; PhysicalDA=$physicalDA; Capex=$physical; WC=$wc; CloudSpend=$cloud; GrowthCapex=$growthPlant; GrowthInvestment=$supplement; Other=$other
            NetInvestment=$netInvestment; Borrowing=$borrow; Owner=$owner; PV=$pvOwner; Capital=$assets-$operatingLiabilities; Balance=$next
        }
        $balances += [pscustomobject]@{
            ID=$id; Period=$year; Receivables=$next.AR; Inventory=$next.Inventory; OtherCurrent=$next.Prepaid; OperatingCash=$next.CashMin
            PPE=$next.PP; CloudAssets=$next.Cloud; LegacyOtherNet=$next.Legacy; AdditionalGrowthAssets=$next.GrowthAssets; LeaseAssets=$next.ROU
            OperatingAssets=$assets; TradePayables=$next.AP; OperatingAccruals=$next.Accrual; LeaseLiabilities=$next.Lease
            OperatingLiabilities=$operatingLiabilities; FundedDebt=$next.Debt; OperatingBookEquity=$next.Equity; BalanceDifference=$difference
        }
        $balance = $next
        $prevRevenue = $sales
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalNOPAT = $terminalEBIT*(1-$settings.Tax)
    $terminalInterest = $balance.Debt*$settings.DebtRate+$settings.FacilityFee*($terminalRevenue/$salesBase)
    $terminalNetIncome = ($terminalEBIT-$terminalInterest)*(1-$settings.Tax)
    $terminalNetInvestment = ($g/$return)*$terminalNOPAT
    $terminalBorrow = $debtShare*$terminalNetInvestment
    $terminalCash = $terminalNetIncome-$terminalNetInvestment+$terminalBorrow
    $terminalPV = $terminalCash/($rate-$g)/$discount
    $raw = ($pv+$terminalPV+$opening.Excess)/$settings.Shares
    $fiveDifference = ($rows[4].Revenue/[decimal]$path.ResearchFive)-1
    $tenDifference = ($last.Revenue/[decimal]$path.ResearchTen)-1
    if ($settings.HokaReach -eq 1 -and $settings.UggReach -eq 1) {
        if ([math]::Abs([decimal]$fiveDifference) -gt [decimal]0.25 -or [math]::Abs([decimal]$tenDifference) -gt [decimal]0.25) { throw "Revenue outside research tolerance for $id." }
    }
    if ([math]::Abs([decimal]($last.Growth-$g)) -gt [decimal]0.03) { throw "Period 10 has not approached stable growth for $id." }
    [pscustomobject]@{
        ID=$id; Name=$path.Name; Probability=$path.Probability; GrossShareValue=$raw; Value=[math]::Max([decimal]0,[decimal]$raw); R=$return; Rate=$rate; L=$debtShare
        Reinvest=$g/$return; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNI=$terminalNetIncome
        TerminalNOPAT=$terminalNOPAT; TerminalInvest=$terminalNetInvestment; TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCash
        TerminalValue=$terminalCash/($rate-$g); TerminalPV=$terminalPV; YearPV=$pv; Opening=$opening;
        Rows=$rows; Details=$details; Balances=$balances; ResearchFiveGap=$fiveDifference; ResearchTenGap=$tenDifference
    }
}

function Get-Valuation($settings, [decimal]$shift=0, [bool]$noBorrow=$false, [bool]$hold=$false) {
    $outcomes = @()
    foreach ($id in $paths.Keys) { $outcomes += (Get-OutcomeValue $settings $paths[$id] $id $shift $noBorrow $hold) }
    $outcomes
}

function Get-Weighted($outcomes) {
    Get-Sum @($outcomes | ForEach-Object { $_.Probability*$_.Value })
}

if (([decimal]121/([decimal]1.1*[decimal]1.1)) -ne [decimal]100) { throw 'Two-period discount-factor check failed.' }
if ((Get-Sum @($paths.Values | ForEach-Object { $_.Probability })) -ne 1) { throw 'Outcome probabilities do not sum to 1.' }
if ($Change) {
    if (-not $inputs.ContainsKey($Change)) { throw 'Unknown assumption.' }
    $inputs[$Change] = $Level
}
$base = @(Get-Valuation $inputs $RateShift $NoNewBorrowing.IsPresent $HoldRatios.IsPresent)
$first = $base[0]
Write-Output ('r={0:P2} ERP={1:P2} Treasury={2:P2} L={3:P2} OpeningCash={4:F3} Excess={5:F3} Weighted={6:F4}' -f $first.Rate,$inputs.ERP,$inputs.Treasury,$first.L,$first.Opening.Cash,$first.Opening.Excess,(Get-Weighted $base))
foreach ($case in $base) {
    $last = $case.Rows[-1]
    Write-Output ('{0} P={1:F2} value={2:F4} raw={3:F4} PVyears={4:F3} PVterm={5:F3} termRev={6:F3} termEBIT={7:F3} termNI={8:F3} termNOPAT={9:F3} termInv={10:F3} termCF={11:F3} R={12:P2} reinvest={13:P2} P5Gap={14:P2} P10Gap={15:P2} P10margin={16:P2} P10growth={17:P2}' -f $case.ID,$case.Probability,$case.Value,$case.GrossShareValue,$case.YearPV,$case.TerminalPV,$case.TerminalRevenue,$case.TerminalEBIT,$case.TerminalNI,$case.TerminalNOPAT,$case.TerminalInvest,$case.TerminalCash,$case.R,$case.Reinvest,$case.ResearchFiveGap,$case.ResearchTenGap,$last.Margin,$last.Growth)
}
if ($Schedules) {
    Write-Output ('OPEN Revenue={0:F3} EBIT={1:F3} NI={2:F3} DA={3:F3} SBC={4:F3} Capex={5:F3} WC={6:F3} Tech={7:F3} Refund={8:F3} TaxReserve={9:F3} opCapital={10:F3}' -f $first.Opening.Revenue,$first.Opening.EBIT,$first.Opening.NI,$first.Opening.DA,$first.Opening.SBC,$first.Opening.Capex,$first.Opening.WC,$first.Opening.Tech,$first.Opening.Refund,$first.Opening.TaxReserve,(Get-OperatingCapital $first.Opening.Balance))
    foreach ($case in $base) {
        Write-Output "### $($case.ID) $($case.Name)"
        Write-Output ''
        Write-Output '| P | HOKA/UGG/Other | Sales | Gross/shared | EBIT/margin | Tax/net income | D&A/capex | WC/other | Owner/PV | Operating capital |'
        Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $case.Rows) {
            Write-Output ('| {0} | {1}/{2}/{3} | {4} | {5}/{6} | {7}/{8} | {9}/{10} | {11}/{12} | {13}/{14} | {15}/{16} | {17} |' -f $row.Period, [decimal]::Round($row.HOKA),[decimal]::Round($row.UGG),[decimal]::Round($row.OtherBrands),[decimal]::Round($row.Revenue),[decimal]::Round($row.Gross),[decimal]::Round($row.Shared),[decimal]::Round($row.EBIT),$row.Margin.ToString('P1'),[decimal]::Round($row.Taxes),[decimal]::Round($row.NI),[decimal]::Round($row.DA),[decimal]::Round($row.Capex),[decimal]::Round($row.WC),[decimal]::Round($row.Other),[decimal]::Round($row.Owner),[decimal]::Round($row.PV),[decimal]::Round($row.Capital))
        }
        Write-Output ''
    }
}
if ($Screen) {
    $hypotheses = @(
            @('Growth',0.020,0.032), @('PremiumReturn',0.107,0.16), @('HokaLanded',-0.025,0.033), @('UggLanded',-0.018,0.030),
        @('SharedEfficiency',-0.011,0.015), @('HokaReach',0.73,1.22), @('UggReach',0.75,1.22), @('WCScale',0.90,1.15), @('FailureLanded',-0.025,0.036),
        @('CapexScale',0.80,1.27), @('DAScale',0.88,1.13), @('MarketShock',0.065,0.15), @('Tax',0.213,0.257),
        @('CashMin',250,530), @('CashExcluded',0,278.662), @('StubWCScale',0.70,1.15)
    )
    $results = foreach ($h in $hypotheses) {
        $low = $inputs.Clone(); $high = $inputs.Clone(); $low[$h[0]] = [decimal]$h[1]; $high[$h[0]] = [decimal]$h[2]
        $vLow = Get-Weighted @(Get-Valuation $low)
        $vHigh = Get-Weighted @(Get-Valuation $high)
        [pscustomobject]@{Input=$h[0];Low=$low[$h[0]];High=$high[$h[0]];ValueLow=$vLow;ValueHigh=$vHigh;Spread=[math]::Abs([decimal]($vHigh-$vLow))}
    }
    foreach ($result in ($results | Sort-Object Spread -Descending)) {
        Write-Output ('SCREEN {0} {1} {2} {3:F4} {4:F4} {5:F4}' -f $result.Input,$result.Low,$result.High,$result.ValueLow,$result.ValueHigh,$result.Spread)
    }
    $minus = @(Get-Valuation $inputs ([decimal]-0.01)); $plus = @(Get-Valuation $inputs ([decimal]0.01))
    $zero = @(Get-Valuation $inputs 0 $true); $held = @(Get-Valuation $inputs 0 $false $true)
    for ($i=0; $i -lt $base.Count; $i++) {
        Write-Output ('SENS {0} {1:F4} {2:F4} {3:F4} {4:F4}' -f $base[$i].ID,$minus[$i].Value,$plus[$i].Value,$zero[$i].Value,$held[$i].Value)
    }
    Write-Output ('SENS weighted {0:F4} {1:F4} {2:F4} {3:F4}' -f (Get-Weighted $minus),(Get-Weighted $plus),(Get-Weighted $zero),(Get-Weighted $held))
}
if ($ExportSchedules) {
    $base.Rows | Select-Object -Property * -ExcludeProperty Balance | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-cash-flow.csv') -NoTypeInformation -Encoding UTF8
    $base.Balances | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-balance-sheets.csv') -NoTypeInformation -Encoding UTF8
    $channelRows = foreach ($case in $base) {
        foreach ($line in $case.Details) {
            foreach ($code in @('H','U','O')) {
                $brand = $line.PSObject.Properties[$code]
                if ($brand) {
                    $lineData = [ordered]@{ID=$line.ID; Period=$line.Period}
                    foreach ($property in $brand.Value.PSObject.Properties) { $lineData[$property.Name]=$property.Value }
                    [pscustomobject]$lineData
                }
            }
        }
    }
    $channelRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv') -NoTypeInformation -Encoding UTF8
}
