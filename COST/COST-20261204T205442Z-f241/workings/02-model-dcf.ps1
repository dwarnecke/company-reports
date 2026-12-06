param(
    [switch]$WriteSchedules,
    [switch]$InitialEvidence,
    [hashtable]$Overrides = @{}
)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-04'
$treasury = 0.0508d
$equityPremium = 0.0462d
$discountRate = $treasury + $equityPremium
$shares = 0.4444d
$probability = [ordered]@{ A = 0.70d; B = 0.20d; C = 0.09d; D = 0.01d }

# USD billions except store counts, million accounts, per-unit prices and ratios.
# Historic and opening inputs use filings and announcements available on 2026-12-04.
$annual = @{
    Revenue = 303.154d; Sales = 297.247d; Fees = 5.907d; Capex = 6.435d
    DA = 2.674d; SBC = 0.924d; FuelShare = 0.11d; Liquid = 21.301d
    Card = 2.842d; Receivables = 3.959d; Inventory = 19.324d; OtherCA = 1.998d
    PPE = 35.633d; FinanceROU = 1.413d; OpROU = 2.697d; OtherLTA = 4.133d
    AP = 22.591d; Payroll = 5.641d; Rewards = 3.037d; Deferred = 3.006d
    OtherCL = 7.429d; CurrentLease = 0.192d; CurrentFinanceLease = 0.094d
    LongOpLease = 2.414d; OtherLTL = 2.962d; LongFinanceLease = 1.319d
    Debt = 6.162d; Equity = 35.803d; StockCount = 84.1d; PriorStockCount = 81d
}
$stub = @{
    New13Weeks = 80.98d; Old13Weeks = 71.97d; New12Weeks = 74.36d
    Old12Weeks = 65.978d; ExtraDays = 5d; NewWeekly = 5.10d; OldWeekly = 4.55d
    CurrentYearCFO = 5.30d; CashCapex = 1.85d; FinanceCapex = 0.035d
    StubDA = 0.75d; SpecialDistribution = 13.30d; RegularDPS = 1.47d
    BasicShares = 0.443129349d; StockCash = 0.21d; Withholdings = 0.32d
    LeasePrincipal = 0.025d; OtherNetCash = 0d; InventorySeasonal = 3.65d
    APSeasonal = 4.36d; OtherOperatingSeasonal = 0.65d; CardSeasonal = 0.34d
    PriorQ1Fees = 1.329d; FY27CashCapex = 7.50d
    FY27LeaseCapex = 0.14d; FY28StubCashCapex = 1.88d; FY28StubLeaseCapex = 0.035d
}

# Segment totals and expense lines are sourced. Membership allocation, fuel unit
# prices, receipt counts and cost splits are calibrated proxies.
$segments = @(
    @{ Name='US'; Revenue=219.823d; COGS=191.440d; SGA=20.736d; DA=2.082d; Capex=5.122d; FC=0.100d
       FY26Q1Revenue=48.569d; End26=647d; End25=629d; EndNov=654d
       Members=59.0d; Fee=78d; Q1Weight=1.133d; FuelWeight=0.124d; FuelPrice=3.40d; FuelSpread=0.205d; Basket=106d
       Labor=0.61d; Variable=0.27d; Renewal=0.923d; MatureTrip=1d; BasketMix=1d },
    @{ Name='Canada'; Revenue=40.561d; COGS=35.287d; SGA=3.167d; DA=0.293d; Capex=0.660d; FC=0.011d
       FY26Q1Revenue=9.073d; End26=115d; End25=110d; EndNov=118d
       Members=9.4d; Fee=66d; Q1Weight=1.086d; FuelWeight=0.105d; FuelPrice=4.25d; FuelSpread=0.24d; Basket=109d
       Labor=0.61d; Variable=0.26d; Renewal=0.923d; MatureTrip=1.03d; BasketMix=1d },
    @{ Name='Intl'; Revenue=42.770d; COGS=37.552d; SGA=3.287d; DA=0.299d; Capex=0.653d; FC=0.011d
       FY26Q1Revenue=9.665d; End26=177d; End25=175d; EndNov=177d
       Members=15.7d; Fee=50d; Q1Weight=1.119d; FuelWeight=0.049d; FuelPrice=4.85d; FuelSpread=0.26d; Basket=99d
       Labor=0.59d; Variable=0.25d; Renewal=0.80d; MatureTrip=1.20d; BasketMix=1d }
)

$paths = @{
    A = @{
        Count = 10; Freeze = 5
        US = @(18,17,16,16,15,15,14,14,13,13)
        Canada = @(4,3,3,3,3,4,3,3,3,3)
        Intl = @(8,8,8,8,9,9,9,9,8,7)
        Trips = @(0.026d,0.024d,0.022d,0.021d,0.020d,0.018d,0.015d,0.013d,0.011d,0.009d)
        Basket = @(0.035d,0.031d,0.030d,0.029d,0.027d,0.026d,0.025d,0.024d,0.023d,0.022d)
        Fuel = @(0.025d,0.022d,0.021d,0.020d,0.020d,0.018d,0.018d,0.018d,0.018d,0.018d)
        Fee = @(0.024d,0.027d,0.036d,0.025d,0.024d,0.030d,0.024d,0.027d,0.029d,0.024d)
        Member = @(0.050d,0.048d,0.045d,0.043d,0.041d,0.039d,0.037d,0.035d,0.031d,0.028d)
    }
    B = @{
        Count = 20; Freeze = 10
        US = @(18,17,16,16,15,15,14,14,13,13,12,12,11,11,10,10,9,9,8,8)
        Canada = @(4,3,3,3,3,4,3,3,3,3,3,3,3,3,3,2,2,2,2,2)
        Intl = @(8,12,15,16,17,21,22,23,24,25,22,21,20,19,18,17,16,15,14,13)
        Trips = @(0.026d,0.024d,0.022d,0.021d,0.020d,0.018d,0.015d,0.013d,0.011d,0.009d,0.009d,0.008d,0.008d,0.007d,0.007d,0.006d,0.005d,0.005d,0.004d,0.004d)
        Basket = @(0.035d,0.031d,0.030d,0.029d,0.027d,0.026d,0.025d,0.024d,0.023d,0.022d,0.022d,0.022d,0.022d,0.022d,0.022d,0.021d,0.021d,0.021d,0.021d,0.020d)
        Fuel = @(0.025d,0.022d,0.021d,0.020d,0.020d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d,0.018d)
        Fee = @(0.024d,0.027d,0.036d,0.025d,0.024d,0.030d,0.024d,0.027d,0.029d,0.024d,0.023d,0.025d,0.023d,0.024d,0.025d,0.023d,0.024d,0.022d,0.023d,0.022d)
        Member = @(0.050d,0.048d,0.045d,0.043d,0.041d,0.039d,0.037d,0.035d,0.031d,0.028d,0.027d,0.025d,0.024d,0.023d,0.022d,0.020d,0.019d,0.018d,0.017d,0.016d)
    }
    C = @{
        Count = 10; Freeze = 1
        US = @(18,7,5,4,3,3,4,4,4,4)
        Canada = @(4,1,1,1,1,1,1,1,1,1)
        Intl = @(8,0,0,0,0,1,1,1,1,1)
        Trips = @(0.026d,-0.011d,-0.018d,-0.014d,-0.010d,-0.006d,-0.002d,0.001d,0.003d,0.005d)
        Basket = @(0.035d,0.021d,0.017d,0.016d,0.017d,0.018d,0.019d,0.020d,0.021d,0.022d)
        Fuel = @(0.025d,0.014d,0.012d,0.013d,0.015d,0.016d,0.017d,0.018d,0.018d,0.018d)
        Fee = @(0.024d,0.012d,0.007d,0.006d,0.007d,0.009d,0.012d,0.014d,0.017d,0.020d)
        Member = @(0.050d,0.014d,0.003d,-0.003d,-0.005d,-0.004d,-0.001d,0.001d,0.004d,0.006d)
    }
}

# Revenue and costs are projected from retail drivers. Ratio shifts are phased
# changes relative to the normalized segment starting line, expressed as decimals.
$assumptions = @{
    Growth = 0.035d; MoatReturn = 0.123d; Tax = 0.255d; TrappedCash = 0.50d
    OperatingCash = 0.01d; CoreGrossShift = 0.0005d; LaborShift = 0.0004d
    TripDelta = 0d; BasketDelta = 0d; FeeDelta = 0d; ClubCapex = 0.090d
    MaintainRatio = 0.0125d; DAPPE = 0.072d; FloatDays = 0d; Refi = 0.048d
    IntlBTrip = 0.022d; IntlBGross = 0.0030d; IntlBOpeningCost = 0.0027d
    CErosion = 0.0100d; CFloatLoss = 2.0d; FuelPerSite = 0.002d; SiteDelta = 0d
}

# The screen changes one driver at a time, holding scenario probabilities fixed.
$ranges = [ordered]@{
    Growth = @(0.025d,0.040d); MoatReturn = @(0.105d,0.145d)
    CoreGrossShift = @(-0.0030d,0.0030d); LaborShift = @(-0.0016d,0.0024d)
    TripDelta = @(-0.0085d,0.0075d); BasketDelta = @(-0.006d,0.005d)
    FeeDelta = @(-0.012d,0.009d); ClubCapex = @(0.070d,0.120d)
    MaintainRatio = @(0.010d,0.016d); DAPPE = @(0.065d,0.082d)
    FloatDays = @(-2d,2.5d); Refi = @(0.041d,0.058d)
    IntlBTrip = @(0.010d,0.035d); IntlBGross = @(0d,0.0050d)
    IntlBOpeningCost = @(0.0015d,0.0045d); CErosion = @(0.0065d,0.0140d)
    CFloatLoss = @(0.5d,3.5d); FuelPerSite = @(-0.006d,0.011d)
    Tax = @(0.242d,0.270d); TrappedCash = @(0d,1.5d)
    OperatingCash = @(0.0075d,0.014d); SiteDelta = @(-6d,4d)
}
# The seven-year posted-fee cycle and the cost of premium-tier benefits support
# a more modest realized fee trajectory than the first pass implied.
$afterEvidence = @{ FeeDelta = -0.0035d }
$legacyInterest = @(0.0255d,0.0315d,0.0330d,0.0380d,0.0400d,0.0420d,0.0440d,0.0455d,0.0465d)

if ((0.1d + 0.2d) -ne 0.3d -or (1.05d * 1.05d) -ne 1.1025d) { throw 'Decimal check failed' }
if (($probability.A + $probability.B + $probability.C + $probability.D) -ne 1d) { throw 'Probability check failed' }
if (-not $InitialEvidence) {
    foreach ($key in $afterEvidence.Keys) { $assumptions[$key] = $afterEvidence[$key] }
}
foreach ($key in $Overrides.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown assumption $key" }
    $assumptions[$key] = [decimal]$Overrides[$key]
}

function Get-Sum($rows, [string]$property) {
    [decimal]$total = 0d
    foreach ($entry in $rows) { $total += $entry.$property }
    return $total
}

function Get-Opening($a) {
    $startSales = $stub.New13Weeks + $stub.NewWeekly * $stub.ExtraDays / 7d
    $lastStubSales = $stub.Old13Weeks + $stub.OldWeekly * $stub.ExtraDays / 7d
    $endingCash = $annual.Liquid + $stub.CurrentYearCFO - $stub.CashCapex - $stub.SpecialDistribution -
        $stub.RegularDPS * $stub.BasicShares - $stub.StockCash - $stub.Withholdings - $stub.LeasePrincipal + $stub.OtherNetCash
    $augMin = $annual.Sales * $a.OperatingCash
    $min = ($annual.Sales + $stub.New12Weeks - $stub.Old12Weeks) * $a.OperatingCash
    $startCard = $annual.Card + $stub.CardSeasonal
    $debt = $annual.Debt + $annual.FinanceROU
    $augIC = $annual.Equity + $debt - $annual.Liquid + $annual.Card + $augMin + $a.TrappedCash
    return @{
        StubSales=$startSales; LastStubSales=$lastStubSales; Liquid=$endingCash
        Excess=$endingCash-$startCard-$min-$a.TrappedCash; Leverage=$debt/$augIC; AugIC=$augIC
        Debt=$debt+$stub.FinanceCapex-$stub.LeasePrincipal
        Cash=$min; Card=$startCard; AR=$annual.Receivables; Inventory=$annual.Inventory+$stub.InventorySeasonal
        OtherCA=$annual.OtherCA; AP=$annual.AP+$stub.APSeasonal; Payroll=$annual.Payroll
        Rewards=$annual.Rewards; Deferred=$annual.Deferred+0.15d
        OtherCL=$annual.OtherCL-$annual.CurrentLease-$annual.CurrentFinanceLease+$stub.OtherOperatingSeasonal-0.15d
        PPE=$annual.PPE+$annual.FinanceROU+$stub.CashCapex+$stub.FinanceCapex-$stub.StubDA
        OpROU=$annual.OpROU; OpLease=$annual.CurrentLease+$annual.LongOpLease
        OtherLTA=$annual.OtherLTA-$annual.FinanceROU+$a.TrappedCash
        OtherLTL=$annual.OtherLTL-$annual.LongFinanceLease
    }
}

function Get-Capital($b) {
    $wc = $b.Cash+$b.Card+$b.AR+$b.Inventory+$b.OtherCA-$b.AP-$b.Payroll-$b.Rewards-$b.Deferred-$b.OtherCL
    $other = $b.OpROU-$b.OpLease+$b.OtherLTA-$b.OtherLTL
    return @{ WC=$wc; Other=$other; IC=$wc+$other+$b.PPE }
}

function Get-StartingSegments($opening) {
    $feeWeight = 0d
    foreach ($s in $segments) { $feeWeight += $s.Members * $s.Fee }
    $list = foreach ($s in $segments) {
        $fees = $annual.Fees * $s.Members * $s.Fee / $feeWeight
        $netSales = $s.Revenue - $fees
        $q1Merch = $s.FY26Q1Revenue - $fees * $stub.PriorQ1Fees / $annual.Fees
        [pscustomobject]@{ Source=$s; Fees=$fees; Sales=$netSales; Q1=$q1Merch; FuelInit=$netSales*$s.FuelWeight }
    }
    $fuelScale = ($annual.Sales*$annual.FuelShare)/(Get-Sum $list FuelInit)
    $q1Total = Get-Sum $list Q1
    $q1Adjusted = 0d
    foreach ($s in $list) { $q1Adjusted += $s.Q1*$s.Source.Q1Weight }
    foreach ($base in $list) {
        $s = $base.Source
        $fuel = $base.FuelInit*$fuelScale
        $core = $base.Sales-$fuel
        $tariff = 0d
        if ($s.Name -eq 'US') { $tariff = 0.0891741d }
        $cashSGA = $s.SGA-$s.DA-$annual.SBC*$s.Revenue/$annual.Revenue
        $newStub = $opening.StubSales*$base.Q1*$s.Q1Weight/$q1Adjusted
        $oldStub = $opening.LastStubSales*$base.Q1/$q1Total
        [pscustomobject]@{
            Base=$base; Name=$s.Name; Core=$core; Fuel=$fuel; Sites=$s.EndNov
            Effective=($s.End25+$s.End26)/2d-($s.End26-$s.End25)*0.10d
            PriorAdds=$s.EndNov-$s.End26; Basket=$s.Basket; FuelPrice=$s.FuelPrice
            Fee=1000d*$base.Fees/($s.Members*($annual.StockCount+$annual.PriorStockCount)/(2d*$annual.StockCount))
            Members=$s.Members*1.013d
            CoreGM=($base.Sales-$s.COGS-$tariff-$fuel*$s.FuelSpread/$s.FuelPrice)/$core
            LaborRatio=$cashSGA*$s.Labor/$base.Sales; VariableRatio=$cashSGA*$s.Variable/$base.Sales
            FixedRatio=$cashSGA*(1d-$s.Labor-$s.Variable)/$base.Sales
            SBCRatio=$annual.SBC*$s.Revenue/$annual.Revenue/$base.Sales
            PPE=($annual.PPE+$annual.FinanceROU+$stub.CashCapex+$stub.FinanceCapex-$stub.StubDA)*
                $s.DA/$annual.DA
            NewStub=$newStub; OldStub=$oldStub
        }
    }
}

function Invoke-Path([string]$id, $a, [decimal]$rate, [bool]$zeroBorrow, [bool]$freeze) {
    $path = $paths[$id]
    $open = Get-Opening $a
    $previous = $open
    $oldCapital = Get-Capital $previous
    $equity = $oldCapital.IC-$previous.Debt
    [decimal]$pv = 0d
    [decimal]$discount = 1d
    [decimal]$lastRevenue = $annual.Revenue + $stub.New12Weeks - $stub.Old12Weeks
    [decimal]$lend = $open.Leverage
    if ($zeroBorrow) { $lend = 0d }
    $rows = [Collections.Generic.List[object]]::new()
    $retail = [Collections.Generic.List[object]]::new()
    $retailStages = @(Get-StartingSegments $open)
    $freezeRow = $null

    for ($i=0; $i -lt $path.Count; $i++) {
        $p = $i+1
        $parts = foreach ($state in $retailStages) {
            $s = $state.Base.Source
            $adds = [decimal]$path[$s.Name][$i]
            if ($p -gt 1 -and $id -ne 'C') {
                $annualAdds = $path.US[$i]+$path.Canada[$i]+$path.Intl[$i]
                $adds += [decimal]::Round($a.SiteDelta*$adds/$annualAdds,0)
            }
            $end = $state.Sites+$adds
            # An opening contributes 35% of mature-year output in its first
            # partial year and 88% in the following year.
            $effective = $state.Sites+0.35d*$adds-0.12d*$state.PriorAdds
            $capacity = $effective/$state.Effective
            if ($p -eq 1) {
                $capacity = $effective/($state.Effective + ($s.EndNov-$s.End26)*0.35d)
            }
            $revenueFade = [math]::Min(1d,[decimal]$i/3d)
            $longFade = 1d-[math]::Max(0d,[decimal]($p-7)/($path.Count+1-7))*0.55d
            $visitGrowth = $path.Trips[$i]*$s.MatureTrip+$a.TripDelta*$revenueFade*$longFade
            $basketGrowth = $path.Basket[$i]*$s.BasketMix+$a.BasketDelta*$revenueFade*$longFade
            $intlBuild = 0d
            $intlMaturity = 0d
            if ($id -eq 'B' -and $s.Name -eq 'Intl' -and $p -gt 1) {
                $intlBuild = [math]::Min(1d,[decimal]$i/4d)*[math]::Min(1d,[decimal](21-$p)/9d)
                $intlMaturity = [math]::Min(1d,[math]::Max(0d,($p-4d)/9d))
                $visitGrowth += $a.IntlBTrip*$intlBuild
                $basketGrowth += 0.008d*$intlBuild
            }
            $coreFactor = $capacity*(1d+$visitGrowth)*(1d+$basketGrowth)
            $fuelFactor = $capacity*(1d+$a.FuelPerSite+$visitGrowth*0.25d)*(1d+$path.Fuel[$i])
            $core = $state.Core*$coreFactor
            $fuel = $state.Fuel*$fuelFactor
            $newFiscal = 0d
            $nextFiscalStub = 0d
            $fiscal27Core = 0d
            $fiscal27Fuel = 0d
            if ($p -eq 1) {
                $fuelShare = $state.Fuel/($state.Core+$state.Fuel)
                # Match the known 13-week sales and the estimated five-day
                # extension, then grow the FY26 residual at modeled rates.
                $newStubFuel = $state.NewStub*$fuelShare
                $newStubCore = $state.NewStub-$newStubFuel
                $fiscal27Core = $newStubCore+($state.Core-$state.OldStub*(1d-$fuelShare))*$coreFactor
                $fiscal27Fuel = $newStubFuel+($state.Fuel-$state.OldStub*$fuelShare)*$fuelFactor
                $nextCore = $newStubCore * (1d+0.032d) * (1d+0.038d)
                $nextFuel = $newStubFuel * (1d+0.032d) * (1d+0.026d)
                $core = $fiscal27Core-$newStubCore+$nextCore
                $fuel = $fiscal27Fuel-$newStubFuel+$nextFuel
                $newFiscal = $fiscal27Core+$fiscal27Fuel
                $nextFiscalStub = $nextCore+$nextFuel
            }
            $basket = $state.Basket*(1d+$basketGrowth)
            $fuelPrice = $state.FuelPrice*(1d+$path.Fuel[$i])
            $fuelMargin = $s.FuelSpread*($fuelPrice/$s.FuelPrice)/
                $fuelPrice*(1d+0.015d*[math]::Min(10d,$p))
            $sales = $core+$fuel
            $lost = 0d
            if ($id -eq 'C') { $lost = [math]::Min(1d,[decimal]$i/5d) }
            $retention = $s.Renewal - 0.045d*$lost
            $memberGrowth = $path.Member[$i]+($s.MatureTrip-1d)*0.021d+$intlBuild*0.095d
            $signupRate = (1d-$s.Renewal)+$memberGrowth+0.045d*$lost*0.68d
            $signups = $state.Members*$signupRate
            $members = $state.Members*$retention+$signups
            $feeRate = $state.Fee*(1d+$path.Fee[$i]+$a.FeeDelta*$revenueFade)
            $fees = ($state.Members+$members)/2d*$feeRate/1000d
            $currentPhase = [math]::Min(1d,[decimal]$p/6d)
            $gross = $state.CoreGM+$a.CoreGrossShift*$currentPhase-$a.CErosion*$lost*0.73d+
                $a.IntlBGross*$intlMaturity
            $wages = $state.LaborRatio+$a.LaborShift*$currentPhase+$a.CErosion*$lost*0.17d+
                $a.IntlBOpeningCost*$intlBuild*0.40d
            $variable = $state.VariableRatio+0.0004d*$currentPhase+$a.CErosion*$lost*0.08d+
                $a.IntlBOpeningCost*$intlBuild*0.30d
            $fixed = $state.FixedRatio-0.00065d*$currentPhase+$a.CErosion*$lost*0.09d+
                $a.IntlBOpeningCost*$intlBuild*0.30d-0.0010d*$intlMaturity
            $sbc = $sales*$state.SBCRatio
            $da = $state.PPE*$a.DAPPE
            $capex = $sales*($a.MaintainRatio+0.0006d*$intlBuild)+$adds*$a.ClubCapex*(1d+0.023d*$i)
            if ($p -eq 1) {
                $capex = ($stub.FY27CashCapex+$stub.FY27LeaseCapex-$stub.CashCapex-$stub.FinanceCapex+
                    $stub.FY28StubCashCapex+$stub.FY28StubLeaseCapex)*($s.Capex/$annual.Capex)
            }
            $storeLabor = $sales*$wages
            $variableCash = $sales*$variable
            $fixedCash = $sales*$fixed
            $merchCost = $core*(1d-$gross)+$fuel*(1d-$fuelMargin)
            $preEBIT = $sales+$fees-$merchCost-$storeLabor-$variableCash-$fixedCash-$sbc-$da
            [pscustomobject]@{
                ID=$id; Period=$p; Segment=$s.Name; Sites=$end; Adds=$adds; Effective=$effective
                Core=$core; Fuel=$fuel; CoreTripsMM=1000d*$core/$basket; FuelGallonsMM=1000d*$fuel/$fuelPrice
                Basket=$basket; FuelPrice=$fuelPrice; Sales=$sales; Fees=$fees; MemberFee=$feeRate
                PaidAccountsMM=$members; NewAccountsMM=$signups; Renewal=$retention
                Revenue=$sales+$fees; COGS=$merchCost; Labor=$storeLabor; Variable=$variableCash; Fixed=$fixedCash
                SBC=$sbc; DA=$da; Capex=$capex; EBIT=$preEBIT; Fiscal27Sales=$newFiscal; FY28Stub=$nextFiscalStub
                Prior=$state
            }
        }
        [decimal]$sales = Get-Sum $parts Sales
        [decimal]$fees = Get-Sum $parts Fees
        [decimal]$revenue = $sales+$fees
        if ($freeze -and $p -gt $path.Freeze) {
            foreach ($seg in $parts) {
                $pct = $seg.Revenue/$revenue
                $seg.Capex = $freezeRow.Capex/$freezeRow.Revenue*$revenue*$pct
                $seg.DA = $freezeRow.DA/$freezeRow.Revenue*$revenue*$pct
                $seg.EBIT = $freezeRow.EBIT/$freezeRow.Revenue*$revenue*$pct
                $seg.Fixed = $seg.Revenue-$seg.COGS-$seg.Labor-$seg.Variable-$seg.SBC-$seg.DA-$seg.EBIT
            }
        }
        [decimal]$cogs = Get-Sum $parts COGS
        [decimal]$ebit = Get-Sum $parts EBIT
        [decimal]$da = Get-Sum $parts DA
        [decimal]$capex = Get-Sum $parts Capex
        $agedCost = $cogs/($annual.Sales-32.879d)
        $salesMultiple = $sales/$annual.Sales
        $feesMultiple = $fees/$annual.Fees
        $floatPhase = [math]::Min(1d,[decimal]$p/5d)
        $lostTerms = 0d
        if ($id -eq 'C') { $lostTerms = $a.CFloatLoss*[math]::Min(1d,[decimal]$i/5d) }
        $fxScale = $revenue/$annual.Revenue
        $capacityStep = (Get-Sum $parts Sites)/939d
        $balance = @{
            Cash=$sales*$a.OperatingCash; Card=$annual.Card*$salesMultiple+$stub.CardSeasonal*$salesMultiple
            AR=$annual.Receivables*$salesMultiple; Inventory=($annual.Inventory+$stub.InventorySeasonal)*$agedCost
            OtherCA=$annual.OtherCA*$salesMultiple
            AP=($annual.AP+$stub.APSeasonal)*$agedCost+$cogs*($a.FloatDays*$floatPhase-$lostTerms)/365d
            Payroll=$annual.Payroll*$salesMultiple; Rewards=$annual.Rewards*$salesMultiple
            Deferred=($annual.Deferred+0.15d)*$feesMultiple
            OtherCL=($annual.OtherCL-$annual.CurrentLease-$annual.CurrentFinanceLease+$stub.OtherOperatingSeasonal-0.15d)*$salesMultiple
            PPE=$previous.PPE+$capex-$da
            OpROU=$annual.OpROU*$capacityStep; OpLease=($annual.CurrentLease+$annual.LongOpLease)*$capacityStep
            OtherLTA=($annual.OtherLTA-$annual.FinanceROU)*$fxScale+$a.TrappedCash
            OtherLTL=($annual.OtherLTL-$annual.LongFinanceLease)*$fxScale
        }
        if ($freeze -and $p -gt $path.Freeze) {
            foreach ($key in @('Cash','Card','AR','Inventory','OtherCA','AP','Payroll','Rewards','Deferred','OtherCL')) {
                $balance[$key] = $freezeRow.Balance[$key]*$revenue/$freezeRow.Revenue
            }
        }
        $capital = Get-Capital $balance
        $workingInvestment = $capital.WC-$oldCapital.WC
        $otherInvestment = $capital.Other-$oldCapital.Other
        $netInvestment = $capex-$da+$workingInvestment+$otherInvestment
        $borrow = $lend*$netInvestment
        $balance.Debt = $previous.Debt+$borrow
        $coupon = $a.Refi
        if ($i -lt $legacyInterest.Count) {
            $coupon = $legacyInterest[$i]+($a.Refi-0.048d)*[math]::Min(1d,[decimal]$i/5d)
        }
        $interest = $previous.Debt*$coupon
        $tax = ($ebit-$interest)*$a.Tax
        $net = $ebit-$interest-$tax
        $owner = $net+$da-$capex-$workingInvestment-$otherInvestment+$borrow
        $equity += $net-$owner
        $asset = $balance.Cash+$balance.Card+$balance.AR+$balance.Inventory+$balance.OtherCA+
            $balance.PPE+$balance.OpROU+$balance.OtherLTA
        $liability = $balance.AP+$balance.Payroll+$balance.Rewards+$balance.Deferred+$balance.OtherCL+
            $balance.OpLease+$balance.OtherLTL+$balance.Debt
        if ([math]::Abs($asset-$liability-$equity) -gt 0.00000001d) { throw "$id period $p does not balance" }
        $discount *= 1d+$rate
        $pv += $owner/$discount
        $row = [pscustomobject]@{
            ID=$id; Period=$p; EndDate=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$revenue; Growth=$revenue/$lastRevenue-1d; Sales=$sales; Fees=$fees
            COGS=$cogs; Labor=(Get-Sum $parts Labor); Variable=(Get-Sum $parts Variable)
            Fixed=(Get-Sum $parts Fixed); SBC=(Get-Sum $parts SBC); EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; InterestRate=$coupon; Tax=$tax; NI=$net; DA=$da; Capex=$capex
            WorkingInvestment=$workingInvestment; OtherInvestment=$otherInvestment; Investment=$netInvestment
            Borrow=$borrow; Owner=$owner; PV=$owner/$discount
            WC=$capital.WC; OtherCapital=$capital.Other; InvestedCapital=$capital.IC
            Assets=$asset; Liabilities=$liability; Debt=$balance.Debt; Equity=$equity; Balance=$balance
            Fiscal27Sales=(Get-Sum $parts Fiscal27Sales); FY28Stub=(Get-Sum $parts FY28Stub)
        }
        $rows.Add($row)
        if ($p -eq $path.Freeze) { $freezeRow = $row }
        foreach ($part in $parts) {
            $retail.Add($part)
            $state = $part.Prior
            $state.Core=$part.Core; $state.Fuel=$part.Fuel; $state.Sites=$part.Sites
            $state.Effective=$part.Effective; $state.PriorAdds=$part.Adds; $state.Basket=$part.Basket
            $state.FuelPrice=$part.FuelPrice; $state.Fee=$part.MemberFee; $state.Members=$part.PaidAccountsMM
            $state.PPE += $part.Capex-$part.DA
        }
        $previous = $balance
        $oldCapital = $capital
        $lastRevenue = $revenue
    }
    $last = $rows[$rows.Count-1]
    $return = $rate
    if ($id -ne 'C') { $return = $a.MoatReturn }
    if ($rate -le $a.Growth -or $return -le 0d) { throw 'Invalid terminal rate' }
    $termEBIT = $last.EBIT*(1d+$a.Growth)
    $termInt = $last.Debt*$a.Refi
    $nopat = $termEBIT*(1d-$a.Tax)
    $termNI = ($termEBIT-$termInt)*(1d-$a.Tax)
    $termInv = $a.Growth/$return*$nopat
    $termBorrow = $lend*$termInv
    $termOwner = $termNI-$termInv+$termBorrow
    $termValue = $termOwner/($rate-$a.Growth)
    $pvTerm = $termValue/$discount
    $raw = ($pv+$pvTerm+$open.Excess)/$shares
    return [pscustomobject]@{
        ID=$id; Rate=$rate; R=$return; ReinvestRate=$a.Growth/$return
        Rows=$rows; Segments=$retail; Opening=$open; Last=$last; FreezeYear=$path.Freeze
        PVPeriod=$pv; TRevenue=$last.Revenue*(1d+$a.Growth); TEBIT=$termEBIT; TInterest=$termInt
        TNOPAT=$nopat; TNI=$termNI; TInvestment=$termInv; TBorrow=$termBorrow; TOwner=$termOwner
        TV=$termValue; PVTerm=$pvTerm; Excess=$open.Excess; Unfloored=$raw
        Value=[math]::Max(0d,$raw)
    }
}

function Get-Distress($a) {
    $recoverable = 0.75d+3.60d+0.55d*$annual.Inventory+0.50d*$annual.PPE+0.75d
    $claims = 20d+4.5d+2.25d+7.575d+2.85d+2.2d
    $value = ($recoverable-$claims)/$shares
    return [pscustomobject]@{ ID='D'; Value=[math]::Max(0d,$value); Unfloored=$value
        Recoverable=$recoverable; Claims=$claims }
}

function Invoke-Portfolio($a, [decimal]$rate, [bool]$zeroBorrow, [bool]$freeze) {
    $result = [ordered]@{}
    [decimal]$value = 0d
    foreach ($id in @('A','B','C')) {
        $result[$id] = Invoke-Path $id $a $rate $zeroBorrow $freeze
        $value += $probability[$id]*$result[$id].Value
    }
    $result.D = Get-Distress $a
    $value += $probability.D*$result.D.Value
    return [pscustomobject]@{ Result=$result; Weighted=$value }
}

$base = Invoke-Portfolio $assumptions $discountRate $false $false
$lowRate = Invoke-Portfolio $assumptions ($discountRate-0.01d) $false $false
$highRate = Invoke-Portfolio $assumptions ($discountRate+0.01d) $false $false
$noDebt = Invoke-Portfolio $assumptions $discountRate $true $false
$frozen = Invoke-Portfolio $assumptions $discountRate $false $true

$screen = foreach ($key in $ranges.Keys) {
    $lower = $assumptions.Clone()
    $upper = $assumptions.Clone()
    $lower[$key] = $ranges[$key][0]
    $upper[$key] = $ranges[$key][1]
    $lo = (Invoke-Portfolio $lower $discountRate $false $false).Weighted
    $hi = (Invoke-Portfolio $upper $discountRate $false $false).Weighted
    [pscustomobject]@{ Driver=$key; Center=$assumptions[$key]; Low=$lower[$key]; High=$upper[$key]
        ValueLow=$lo; ValueHigh=$hi; Spread=[math]::Abs($hi-$lo) }
}
$screen = @($screen | Sort-Object Spread -Descending)
$sensitivity = foreach ($id in @('A','B','C','D')) {
    [pscustomobject]@{ ID=$id; Probability=$probability[$id]; Base=$base.Result[$id].Value
        Unfloored=$base.Result[$id].Unfloored; RateLow=$lowRate.Result[$id].Value
        RateHigh=$highRate.Result[$id].Value; NoNewBorrow=$noDebt.Result[$id].Value; Freeze=$frozen.Result[$id].Value }
}
[pscustomobject]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$equityPremium
    DiscountRate=$discountRate; SharesBillions=$shares; L=$base.Result.A.Opening.Leverage
    ExcessBillions=$base.Result.A.Excess; WeightedValue=$base.Weighted
} | Format-List
$sensitivity | Format-Table
$screen | Format-Table

if ($WriteSchedules) {
    $allYears = foreach ($id in @('A','B','C')) { $base.Result[$id].Rows }
    $allSegments = foreach ($id in @('A','B','C')) { $base.Result[$id].Segments }
    $allYears | Select-Object * -ExcludeProperty Balance | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
    $allSegments | Select-Object * -ExcludeProperty Prior | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
    $openingAndYears = foreach ($id in @('A','B','C')) {
        $opening = $base.Result[$id].Opening
        $openingCapital = Get-Capital $opening
        $records = @([pscustomobject]@{ ID=$id; Period=0; Balance=$opening
            WC=$openingCapital.WC; OtherCapital=$openingCapital.Other; InvestedCapital=$openingCapital.IC
            Equity=$openingCapital.IC-$opening.Debt }) + @($base.Result[$id].Rows.ToArray())
        foreach ($row in $records) {
            $b = $row.Balance
            [pscustomobject]@{ ID=$row.ID; Period=$row.Period; Cash=$b.Cash; Card=$b.Card; AR=$b.AR
                Inventory=$b.Inventory; OtherCA=$b.OtherCA; PPE=$b.PPE; OpROU=$b.OpROU; OtherLTA=$b.OtherLTA
                AP=$b.AP; Payroll=$b.Payroll; Rewards=$b.Rewards; Deferred=$b.Deferred; OtherCL=$b.OtherCL
                OpLease=$b.OpLease; OtherLTL=$b.OtherLTL; Debt=$b.Debt; Equity=$row.Equity
                NWC=$row.WC; OtherNetCapital=$row.OtherCapital; InvestedCapital=$row.InvestedCapital }
        }
    }
    $openingAndYears | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-balance.csv')
    $terminals = foreach ($id in @('A','B','C')) {
        $base.Result[$id] | Select-Object * -ExcludeProperty Rows,Segments,Opening,Last
    }
    $terminals | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
    $sensitivity | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $screen | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-screen.csv')
    $base.Result.D | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-distress.csv')
    [pscustomobject]$base.Result.A.Opening | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv')
}


