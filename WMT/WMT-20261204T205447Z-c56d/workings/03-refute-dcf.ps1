param(
    [switch]$WriteSchedules,
    [string]$Assumption,
    [decimal]$AssumptionValue,
    [switch]$Screen
)

# All currency and share inputs are in billions. Rates are exact decimals.
$ErrorActionPreference = 'Stop'
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$baseRate = $treasury + $erp
[decimal]$shares = 7.939469898
$opening = @{
    Cash=13.432d; Trapped=6.000d; MinFree=5.500d; Investments=4.486d
    Receivables=12.769d; Inventory=70.630d; Prepaid=4.611d
    PPE=152.871d; OperatingROU=16.001d; Goodwill=29.027d; OtherAssets=12.274d
    AP=71.410d; Accrual=32.550d; OperatingLease=16.860d; Taxes=0.487d; OtherLiabilities=17.271d
    Debt=64.292d; DividendPayable=1.984d; DebtHedge=1.382d
    Common=100.223d; Minority=6.538d
}
# Base settings; all ranges were set against historical or external anchors, not the equity result.
$settings = [ordered]@{
    g=0.035d; CoreDemand=0.000d; RetainedSpread=0.0025d; DeliveryCost=0.049d
    CapexLoad=0.0012d; TerminalPremium=0.024d; TaxRate=0.245d
    PayableDays=43d; DebtCoupon=0.0475d; PlatformLift=0.000d; DealRate=0.00060d
}
$ranges = [ordered]@{
    g=@(0.026d,0.041d); CoreDemand=@(-0.009d,0.006d); RetainedSpread=@(-0.001d,0.008d)
    DeliveryCost=@(0.025d,0.069d); CapexLoad=@(-0.005d,0.006d); TerminalPremium=@(0.006d,0.042d)
    TaxRate=@(0.230d,0.267d); PayableDays=@(39d,47d); DebtCoupon=@(0.040d,0.058d)
    PlatformLift=@(-0.030d,0.045d); DealRate=@(0.000d,0.0015d)
}
if ($Assumption) {
    if (-not $settings.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $settings[$Assumption] = $AssumptionValue
}
[decimal]$excessCash = $opening.Cash - $opening.Trapped - $opening.MinFree
[decimal]$excess = $excessCash + $opening.Investments
[decimal]$invested = $opening.Debt + $opening.Common + $opening.Minority + $opening.DividendPayable + $opening.DebtHedge - $excess
[decimal]$debtShare = $opening.Debt / $invested
[decimal]$q4Tail = 0.64d
[decimal]$forecastQ4EBIT = 9.143d
[decimal]$priorQ4Revenue = 190.656d
$prob = [ordered]@{ A=0.55d; B=0.25d; C=0.15d; D=0.04d; E=0.01d }
$rough = @{ A=@(920d,1100d); B=@(980d,1240d); C=@(835d,925d); D=@(860d,970d) }

# FY27 annual revenue by stream, starting with actual nine months and a separately forecast Q4.
$start = [ordered]@{
    Grocery=298.650d; General=117.250d; Pharmacy=70.350d; USOther=7.900d
    Ads=3.900d; Seller=3.400d; Plus=2.200d; USOtherIncome=1.504d
    Mexico=58.700d; China=33.100d; Canada=24.700d; IntlOther=27.600d; IntlFees=1.790d
    SamGrocery=68.300d; SamGeneral=11.600d; SamRx=5.800d; SamFuel=14.276d; SamFee=2.740d
    Corp=0.081d
}
$actual9 = [ordered]@{ US=369.954d; Intl=107.490d; Sam=77.016d; Corp=0.063d }
$keysUS = @('Grocery','General','Pharmacy','USOther','Ads','Seller','Plus','USOtherIncome')
$keysIntl = @('Mexico','China','Canada','IntlOther','IntlFees')
$keysSam = @('SamGrocery','SamGeneral','SamRx','SamFuel','SamFee')
$segments = [ordered]@{ US=$keysUS; Intl=$keysIntl; Sam=$keysSam; Corp=@('Corp') }

# Rates are anchor paths at P2, P5 and P10, in addition to separate P1 common/near-term assumptions.
# Traffic means transactions per existing site. Tickets include price and mix.
$case = @{
    A=@{ Traffic=@(.012d,.011d,.008d); General=@(.004d,.006d,.006d); International=@(.020d,.013d,.010d)
        Club=@(.010d,.012d,.009d); Digital=@(.15d,.10d,.045d); Stores=@(.004d,.006d,.005d)
        MarginShock=@(0d,0d,0d); Delivery=@(.115d,.162d,.200d); Tech=@(.016d,.013d,.009d); Rscale=1d }
    B=@{ Traffic=@(.015d,.021d,.012d); General=@(.013d,.027d,.014d); International=@(.025d,.022d,.013d)
        Club=@(.016d,.021d,.011d); Digital=@(.24d,.19d,.075d); Stores=@(.004d,.008d,.007d)
        MarginShock=@(.000d,.003d,.004d); Delivery=@(.120d,.200d,.255d); Tech=@(.018d,.016d,.011d); Rscale=1.25d }
    C=@{ Traffic=@(.001d,-.001d,.006d); General=@(-.016d,-.010d,.001d); International=@(.014d,.012d,.009d)
        Club=@(.002d,.004d,.006d); Digital=@(.07d,.045d,.025d); Stores=@(.002d,.003d,.003d)
        MarginShock=@(-.002d,-.007d,-.0055d); Delivery=@(.115d,.157d,.184d); Tech=@(.015d,.012d,.009d); Rscale=.5d }
    D=@{ Traffic=@(.006d,.004d,.006d); General=@(-.005d,-.005d,.004d); International=@(.016d,.012d,.010d)
        Club=@(.006d,.007d,.008d); Digital=@(.10d,.07d,.040d); Stores=@(.003d,.004d,.004d)
        MarginShock=@(-.002d,-.010d,-.008d); Delivery=@(.112d,.150d,.174d); Tech=@(.014d,.011d,.009d); Rscale=.25d }
}
$initialPath = @{
    Traffic=.012d; General=.004d; International=.020d; Club=.010d; Digital=.15d
    Stores=.004d; MarginShock=0d; Delivery=.103d; Tech=.016d
}
# Distress assumptions expressed on the last verified asset/claims scale and carried to P5 uniformly.
$recovery = @{ Period=5; Cash=8d; ReceivableRate=.80d; InventoryRate=.55d; PPERate=.48d
    InvestmentRate=.65d; OtherSaleProceeds=6d; WindDownCosts=11d; PriorityReserve=4d
    AcceptedAccrualShare=.72d; NetLeaseClaim=7d }

function Copy-Map($map) {
    $copy = [ordered]@{}
    foreach ($key in $map.Keys) { $copy[$key] = $map[$key] }
    $copy
}
function Sum-Streams($map, $keys) {
    [decimal]$sum = 0
    foreach ($key in $keys) { $sum += $map[$key] }
    $sum
}
function Get-Path([int]$year, [decimal]$first, $anchors) {
    if ($year -eq 1) { return $first }
    if ($year -le 5) { return [decimal]$anchors[0] + ($year - 2) * ([decimal]$anchors[1] - $anchors[0]) / 3 }
    [decimal]$anchors[1] + ($year - 5) * ([decimal]$anchors[2] - $anchors[1]) / 5
}
function Get-Discount([decimal]$rate,[int]$year) {
    [decimal]$factor=1
    [decimal]$step = 1d/(1d+$rate)
    for ($i=0; $i -lt $year; $i++) { $factor *= $step }
    $factor
}
function Invoke-Case([string]$id, $p, [decimal]$rate, [bool]$noBorrow=$false, [bool]$holdRatios=$false) {
    if ($rate -le $p.g) { throw 'Discount rate must exceed perpetual growth.' }
    if ($id -eq 'E') {
        [decimal]$gross = $recovery.Cash + $opening.Receivables*$recovery.ReceivableRate + $opening.Inventory*$recovery.InventoryRate +
            $opening.PPE*$recovery.PPERate + $opening.Investments*$recovery.InvestmentRate + $recovery.OtherSaleProceeds
        [decimal]$claims = $opening.Debt + $opening.AP + $opening.Accrual*$recovery.AcceptedAccrualShare +
            $opening.DebtHedge + $recovery.WindDownCosts + $recovery.PriorityReserve + $recovery.NetLeaseClaim
        [decimal]$pv = ($gross-$claims)*(Get-Discount $rate $recovery.Period)
        return [pscustomobject]@{ID=$id; PerShare=([math]::Max(0d,$pv)/$shares); Unfloored=($pv/$shares); Gross=$gross; Claims=$claims}
    }
    $scenario = $case[$id]
    [decimal]$return = $rate + $p.TerminalPremium*$scenario.Rscale
    if ($scenario.Rscale -eq 0) { $return = $rate }
    [decimal]$funding = $debtShare
    if ($noBorrow) { $funding = 0d }

    $prevRevenue = (Copy-Map $start)
    $rows = [System.Collections.Generic.List[object]]::new()
    $detail = [System.Collections.Generic.List[object]]::new()
    [decimal]$debt = $opening.Debt
    [decimal]$PPE = $opening.PPE
    [decimal]$otherOperating = $opening.OtherAssets-$opening.Investments
    [decimal]$common = $opening.Common+$opening.DividendPayable-$excess
    [decimal]$baseWC = $opening.Receivables+$opening.Inventory+$opening.Prepaid-$opening.AP-$opening.Accrual
    [decimal]$priorWC = $baseWC
    [decimal]$priorCash = $opening.Trapped+$opening.MinFree
    [decimal]$priorROUNet = $opening.OperatingROU-$opening.OperatingLease
    [decimal]$priorSales = Sum-Streams $start $start.Keys
    [decimal]$pvForecast = 0
    [decimal]$usUnits = 4625
    [decimal]$intlUnits = 5805
    [decimal]$samUnits = 605
    [decimal]$countryFx = 0
    [decimal]$sellerTake = .105d
    [decimal]$plusFee = 74d
    [decimal]$samMemberFee = 67d
    [decimal]$adsYieldIndex = 1d
    [decimal]$baseYearQ4Share = ($priorSales-(Sum-Streams $actual9 $actual9.Keys))/$priorSales

    for ($year=1; $year -le 10; $year++) {
        $inputs=@{}
        foreach ($key in $initialPath.Keys) { $inputs[$key] = Get-Path $year $initialPath[$key] $scenario[$key] }
        [decimal]$demandWeight = [math]::Min(1d,($year-1)/3d)
        [decimal]$ticket = 0.020d + ($p.g-0.035d)*[math]::Max(0d,($year-6)/4d)
        [decimal]$traffic = $inputs.Traffic + $p.CoreDemand*$demandWeight
        [decimal]$newUS = $usUnits*$inputs.Stores
        [decimal]$newIntl = $intlUnits*(0.021d-($year-1)*0.0005d)
        [decimal]$newSam = $samUnits*(0.010d-($year-1)*0.00025d)
        if ($id -eq 'B' -and $year -gt 1) { $newSam *= 1.3d }
        [decimal]$generalDemand = $inputs.General + $p.CoreDemand*$demandWeight
        [decimal]$digital = $inputs.Digital + $p.PlatformLift*$demandWeight
        [decimal]$intlTraffic = $inputs.International + $p.CoreDemand*$demandWeight/2
        [decimal]$clubTraffic = $inputs.Club + $p.CoreDemand*$demandWeight/2
        if ($year -eq 1) { $countryFx = 0d } # USD nominal and flat translation thereafter.
        [decimal]$newUSfactor = 1 + $newUS/$usUnits
        [decimal]$newSamfactor = 1 + $newSam/$samUnits
        [decimal]$nextSellerTake = $sellerTake
        if ($id -eq 'B' -and $year -gt 1) { $nextSellerTake += .00075d }
        [decimal]$nextGmv = $prevRevenue.Seller/$sellerTake*(1+$digital)
        [decimal]$nextAdsYield = $adsYieldIndex*(1+$ticket/2)
        [decimal]$nextAdVolume = $prevRevenue.Ads/$adsYieldIndex*(1+$digital+.003d)
        [decimal]$nextPlusFee = $plusFee*(1+$ticket)
        [decimal]$nextPlusMembers = $prevRevenue.Plus/$plusFee*(1+$digital*.69d)
        [decimal]$nextSamFee = $samMemberFee*(1+$ticket+.008d)
        [decimal]$nextSamMembers = ($prevRevenue.SamFee/$samMemberFee)*$newSamfactor*(1+$clubTraffic+.010d)
        [decimal]$fuelVolumeGrowth = $newSamfactor*(1+$clubTraffic/4)
        [decimal]$fuelPriceGrowth = 1+$ticket-.008d
        $next = [ordered]@{
            Grocery=$prevRevenue.Grocery*$newUSfactor*(1+$traffic)*(1+$ticket)
            General=$prevRevenue.General*$newUSfactor*(1+$generalDemand)*(1+$ticket-0.004d)
            Pharmacy=$prevRevenue.Pharmacy*$newUSfactor*(1+0.021d+$traffic/2)*(1+$ticket-0.011d)
            USOther=$prevRevenue.USOther*(1+$traffic+$ticket)
            Ads=$nextAdVolume*$nextAdsYield
            Seller=$nextGmv*$nextSellerTake
            Plus=$nextPlusMembers*$nextPlusFee
            USOtherIncome=$prevRevenue.USOtherIncome*(1+$ticket)
            Mexico=$prevRevenue.Mexico*(1+0.015d)*(1+$intlTraffic)*(1+$ticket+$countryFx)
            China=$prevRevenue.China*(1+0.017d)*(1+$intlTraffic*1.32d)*(1+$ticket+$countryFx)
            Canada=$prevRevenue.Canada*(1+0.004d)*(1+$intlTraffic*0.58d)*(1+$ticket+$countryFx)
            IntlOther=$prevRevenue.IntlOther*(1+0.010d)*(1+$intlTraffic*1.18d)*(1+$ticket+$countryFx)
            IntlFees=$prevRevenue.IntlFees*(1+$digital*0.64d+$ticket)
            SamGrocery=$prevRevenue.SamGrocery*$newSamfactor*(1+$clubTraffic)*(1+$ticket)
            SamGeneral=$prevRevenue.SamGeneral*$newSamfactor*(1+$clubTraffic+$generalDemand/2)*(1+$ticket-0.005d)
            SamRx=$prevRevenue.SamRx*$newSamfactor*(1+$clubTraffic+0.009d)*(1+$ticket)
            SamFuel=$prevRevenue.SamFuel*$fuelVolumeGrowth*$fuelPriceGrowth
            SamFee=$nextSamMembers*$nextSamFee
            Corp=$prevRevenue.Corp*(1+$p.g)
        }
        $calendar = (Copy-Map $next)
        if ($year -eq 1) {
            foreach ($name in $segments.Keys) {
                [decimal]$fy27 = Sum-Streams $start $segments[$name]
                [decimal]$fy28 = Sum-Streams $next $segments[$name]
                [decimal]$q4FY27 = $fy27 - $actual9[$name]
                [decimal]$q4FY28 = $q4FY27*$fy28/$fy27
                [decimal]$periodRevenue = $fy28 + $q4Tail*($q4FY27-$q4FY28)
                foreach ($key in $segments[$name]) { $calendar[$key] *= $periodRevenue/$fy28 }
            }
        } else {
            # December-to-December calendars have almost the same retail seasonality after the initial splice.
            $next = $calendar
        }
        # P4 demand loss is a temporary basket/advertising shock, independently of markdowns.
        $trendRevenue = Copy-Map $calendar
        if ($year -eq 4) {
            foreach ($stream in @('General','SamGeneral')) { $calendar[$stream] *= .978d }
            foreach ($stream in @('Ads','Seller')) { $calendar[$stream] *= .965d }
            $calendar.IntlOther *= .995d
        }
        if ($year -eq 5) {
            foreach ($stream in @('General','SamGeneral','Ads','Seller')) { $calendar[$stream] *= .996d }
        }
        [decimal]$us = Sum-Streams $calendar $keysUS
        [decimal]$intl = Sum-Streams $calendar $keysIntl
        [decimal]$sam = Sum-Streams $calendar $keysSam
        [decimal]$sales = $us+$intl+$sam+$calendar.Corp
        [decimal]$grossSpread = ($p.RetainedSpread*$demandWeight + $inputs.MarginShock)
        [decimal]$usGross = $calendar.Grocery*(.255d+$grossSpread) + $calendar.General*(.388d+$grossSpread) +
            $calendar.Pharmacy*(.166d+$grossSpread/3) + $calendar.USOther*.125d +
            $calendar.Ads*.77d + $calendar.Seller*.69d + $calendar.Plus*.88d + $calendar.USOtherIncome*.48d
        [decimal]$intlGross = $calendar.Mexico*.207d + $calendar.China*.244d + $calendar.Canada*.205d +
            $calendar.IntlOther*.207d + $calendar.IntlFees*.71d + $intl*$grossSpread*.22d
        [decimal]$samGross = $calendar.SamGrocery*.129d + $calendar.SamGeneral*.169d + $calendar.SamRx*.177d +
            $calendar.SamFuel*.056d + $calendar.SamFee*.90d + $sam*$grossSpread*.34d
        [decimal]$usPayroll = $us*(.139d-.0030d*[math]::Min(($year-1)/6d,1d))
        [decimal]$intlPayroll = $intl*(.111d-.0014d*($year-1)/9)
        [decimal]$samPayroll = $sam*(.0655d-.0010d*($year-1)/9)
        [decimal]$usRent = $us*.0040d
        [decimal]$intlRent = $intl*.0086d
        [decimal]$samRent = $sam*.0027d
        [decimal]$corporateRent = $sales*.00010d
        [decimal]$deliveryUnitCost = $p.DeliveryCost
        if ($id -eq 'C') { $deliveryUnitCost *= 1d+.12d*$demandWeight }
        [decimal]$usDelivery = ($calendar.Grocery+$calendar.General+$calendar.Pharmacy)*$inputs.Delivery*$deliveryUnitCost
        [decimal]$intlDelivery = $intl*(.105d+.005d*($year-1))*$p.DeliveryCost
        [decimal]$samDelivery = $sam*(.085d+.006d*($year-1))*$p.DeliveryCost
        [decimal]$usDA = $us*(.0208d+.0013d*[math]::Min(($year-1)/5d,1d)-.0005d*[math]::Max(0d,($year-6)/4d))
        [decimal]$intlDA = $intl*.0188d
        [decimal]$samDA = $sam*.0087d
        [decimal]$corpDA = $sales*.00272d
        [decimal]$da = $usDA+$intlDA+$samDA+$corpDA
        [decimal]$sbc = $sales*.00415d
        [decimal]$usOtherOps = $us*(.0510d-.0008d*$demandWeight)
        [decimal]$intlOtherOps = $intl*.0358d
        [decimal]$samOtherOps = $sam*.0285d
        [decimal]$usOp = $usGross-$usPayroll-$usRent-$usDelivery-$usDA-$usOtherOps-$sbc*.66d
        [decimal]$intlOp = $intlGross-$intlPayroll-$intlRent-$intlDelivery-$intlDA-$intlOtherOps-$sbc*.19d
        [decimal]$samOp = $samGross-$samPayroll-$samRent-$samDelivery-$samDA-$samOtherOps-$sbc*.08d
        [decimal]$corpOp = $calendar.Corp-$corpDA-$corporateRent-$sales*.00126d-$sbc*.07d
        if ($year -eq 1) {
            # Calculate the FY28 income on its full fiscal sales before replacing its holiday tail.
            [decimal]$fy28Sales = Sum-Streams $next $next.Keys
            [decimal]$fy28Sbc = $fy28Sales*.00415d
            [decimal]$fy28US = Sum-Streams $next $keysUS
            [decimal]$fy28Intl = Sum-Streams $next $keysIntl
            [decimal]$fy28Sam = Sum-Streams $next $keysSam
            $usOp = ($usOp+$sbc*.66d)*$fy28US/$us-$fy28Sbc*.66d
            $intlOp = ($intlOp+$sbc*.19d)*$fy28Intl/$intl-$fy28Sbc*.19d
            $samOp = ($samOp+$sbc*.08d)*$fy28Sam/$sam-$fy28Sbc*.08d
            $corpOp = $next.Corp+($corpOp-$calendar.Corp)*$fy28Sales/$sales
            [decimal]$q4FY28EBIT = $baseYearQ4Share*1.045d*($usOp+$intlOp+$samOp+$corpOp)
            [decimal]$stubEBITAdjustment = $q4Tail*($forecastQ4EBIT-$q4FY28EBIT)
            $usOp += $stubEBITAdjustment*.72d
            $intlOp += $stubEBITAdjustment*.18d
            $samOp += $stubEBITAdjustment*.10d
        }
        # An inventory/advertising slowdown falls inside each path in P4, with a partial P5 recovery.
        [decimal]$shock = 0
        if ($year -eq 4) { $shock=.0035d }
        if ($year -eq 5) { $shock=.0009d }
        $usOp -= $us*$shock
        $samOp -= $sam*$shock*.50d
        $intlOp -= $intl*$shock*.40d
        [decimal]$ebit = $usOp+$intlOp+$samOp+$corpOp
        [decimal]$cogs = $sales-$usGross-$intlGross-$samGross-$calendar.Corp

        [decimal]$nearFade = [math]::Max(0d,($year-6)/4d)
        [decimal]$invDays = 45.6d-4.4d*[math]::Min($year/4d,1d)
        [decimal]$apDays = 47d+($p.PayableDays-47d)*[math]::Min($year/4d,1d)
        if ($id -eq 'C') { $invDays += 1.5d*$demandWeight }
        if ($id -eq 'D') { $invDays += 2d*$demandWeight; $apDays -= 3d*$demandWeight }
        if ($year -eq 4) { $invDays += 1.6d }
        if ($year -eq 5) { $invDays += .4d }
        [decimal]$receivables = $sales*.01665d
        [decimal]$inventory = $cogs*$invDays/365
        [decimal]$prepaid = $sales*.00595d
        [decimal]$ap = $cogs*$apDays/365
        [decimal]$accrual = $sales*.0424d
        [decimal]$wc = $receivables+$inventory+$prepaid-$ap-$accrual
        [decimal]$cash = $opening.Trapped + $opening.MinFree*$sales/(Sum-Streams $start $start.Keys)
        [decimal]$rou = $opening.OperatingROU*$sales/(Sum-Streams $start $start.Keys)
        [decimal]$opLease = $opening.OperatingLease*$sales/(Sum-Streams $start $start.Keys)
        [decimal]$deals = $sales*$p.DealRate
        if ($id -eq 'B') { $deals *= 1.45d }
        [decimal]$other = $deals+($cash-$priorCash)+($rou-$opLease-$priorROUNet)
        [decimal]$capUS = $us*(.0195d+$inputs.Tech+$p.CapexLoad)+$newUS*.052d
        [decimal]$capIntl = $intl*(.022d+$p.CapexLoad*.60d)+$newIntl*.012d
        [decimal]$capSam = $sam*(.016d+$p.CapexLoad*.65d)+$newSam*.055d
        [decimal]$capCorp = $sales*.0034d
        [decimal]$financeLeaseAdds = $sales*.00112d
        [decimal]$cap = $capUS+$capIntl+$capSam+$capCorp+$financeLeaseAdds
        [decimal]$taxRate = $p.TaxRate
        if ($id -eq 'D') { $taxRate += .003d*$demandWeight }
        [decimal]$nopat = $ebit*(1-$taxRate)
        [decimal]$wcInvestment = $wc-$priorWC
        # In P7-P10, discretionary growth capex fades toward the throughput implied by the terminal return.
        [decimal]$sustainableCap = $da - $wcInvestment - $other + $p.g/$return*$nopat
        $cap += ($sustainableCap-$cap)*$nearFade
        $capUS += ($cap-($capUS+$capIntl+$capSam+$capCorp+$financeLeaseAdds))
        if ($holdRatios -and $year -gt 6) {
            $preFade = $rows[5]
            $ebit = $sales*$preFade.Margin
            $da = $sales*$preFade.DA/$preFade.Revenue
            $cap = $sales*$preFade.Capex/$preFade.Revenue
            $wc = $sales*$preFade.NWC/$preFade.Revenue
            $accrual = $receivables+$inventory+$prepaid-$ap-$wc
            $wcInvestment = $wc-$priorWC
            $nopat = $ebit*(1-$taxRate)
        }
        [decimal]$interest = $debt*($p.DebtCoupon + $nearFade*.003d)
        if ($id -eq 'D') { $interest += $debt*.004d*$demandWeight }
        [decimal]$tax = ($ebit-$interest)*$taxRate
        [decimal]$minority = $intlOp*(1-$taxRate)*.115d
        [decimal]$income = $ebit-$interest-$tax-$minority
        [decimal]$netInvestment = $cap-$da+$wcInvestment+$other
        [decimal]$borrow = $funding*$netInvestment
        [decimal]$ownerCF = $income - $netInvestment + $borrow
        [decimal]$discount = Get-Discount $rate $year
        $pvForecast += $ownerCF*$discount

        $PPE += $cap-$da
        $otherOperating += $deals
        [decimal]$openDebt = $debt
        $debt += $borrow
        $common += $income-$ownerCF
        [decimal]$assets = $cash+$receivables+$inventory+$prepaid+$PPE+$rou+$opening.Goodwill+$otherOperating
        [decimal]$liabilities = $ap+$accrual+$opLease+$opening.Taxes+($opening.OtherLiabilities-$opening.DebtHedge)+$opening.DebtHedge
        [decimal]$balance = $assets-$liabilities-$debt-$opening.Minority-$common
        if ([math]::Abs($balance) -gt 0.00000001d) { throw "Balance sheet fails for $id in P$year by $balance" }
        $rows.Add([pscustomobject]@{
            ID=$id; P=$year; Date=([datetime]::new(2026+$year,12,4).ToString('yyyy-MM-dd'))
            US=$us; Intl=$intl; Sam=$sam; Corp=$calendar.Corp; Revenue=$sales; Growth=($sales/$priorSales-1)
            COGS=$cogs; USOperatingIncome=$usOp; IntlOperatingIncome=$intlOp; SamOperatingIncome=$samOp; CorpOperatingIncome=$corpOp
            EBIT=$ebit; Margin=$ebit/$sales; SBC=$sbc; Interest=$interest; Tax=$tax; TaxRate=$taxRate; MinorityIncome=$minority
            NetIncome=$income; DA=$da; Capex=$cap; CashCapex=$cap-$financeLeaseAdds
            WCInvestment=$wcInvestment; OtherInvestment=$other; NetInvestment=$netInvestment; Borrowing=$borrow
            OwnerCF=$ownerCF; Discount=$discount; PV=$ownerCF*$discount; Cash=$cash; AR=$receivables; Inventory=$inventory
            Prepaid=$prepaid; AP=$ap; Accrual=$accrual; NWC=$wc; NetPPE=$PPE; OperatingROU=$rou; OperatingLease=$opLease
            Goodwill=$opening.Goodwill; OtherAssets=$otherOperating; TotalAssets=$assets; NonDebtLiabilities=$liabilities
            DebtOpening=$openDebt; DebtClosing=$debt; MinorityEquity=$opening.Minority; CommonEquity=$common; BalanceCheck=$balance
        })
        $detail.Add([pscustomobject]@{
            ID=$id; P=$year; Grocery=$calendar.Grocery; General=$calendar.General; Pharmacy=$calendar.Pharmacy; USOther=$calendar.USOther
            Ads=$calendar.Ads; Seller=$calendar.Seller; Plus=$calendar.Plus; USOtherIncome=$calendar.USOtherIncome
            Mexico=$calendar.Mexico; China=$calendar.China; Canada=$calendar.Canada; IntlOther=$calendar.IntlOther; IntlFees=$calendar.IntlFees
            SamGrocery=$calendar.SamGrocery; SamGeneral=$calendar.SamGeneral; SamRx=$calendar.SamRx; SamFuel=$calendar.SamFuel; SamFee=$calendar.SamFee
            USGross=$usGross; IntlGross=$intlGross; SamGross=$samGross; USPayroll=$usPayroll; IntlPayroll=$intlPayroll; SamPayroll=$samPayroll
            USRent=$usRent; IntlRent=$intlRent; SamRent=$samRent; CorporateRent=$corporateRent
            USDelivery=$usDelivery; IntlDelivery=$intlDelivery; SamDelivery=$samDelivery; USOtherOps=$usOtherOps; IntlOtherOps=$intlOtherOps; SamOtherOps=$samOtherOps
            USCapex=$capUS; IntlCapex=$capIntl; SamCapex=$capSam; CorporateCapex=$capCorp; LeaseAdds=$financeLeaseAdds
            SellerGMV=$calendar.Seller/$nextSellerTake; SellerTake=$nextSellerTake; AdYieldIndex=$nextAdsYield
            PlusEquivalentMembersMillions=$calendar.Plus*1000d/$nextPlusFee; PlusRealizedFee=$nextPlusFee
            SamEquivalentMembersMillions=$calendar.SamFee*1000d/$nextSamFee; SamRealizedFee=$nextSamFee
            USUnits=$usUnits+$newUS; IntlUnits=$intlUnits+$newIntl; SamUnits=$samUnits+$newSam; Deals=$deals
        })
        $prevRevenue = $trendRevenue
        $sellerTake=$nextSellerTake
        $adsYieldIndex=$nextAdsYield
        $plusFee=$nextPlusFee
        $samMemberFee=$nextSamFee
        $priorSales = $sales
        $priorWC = $wc
        $priorCash = $cash
        $priorROUNet = $rou-$opLease
        $usUnits += $newUS
        $intlUnits += $newIntl
        $samUnits += $newSam
    }

    $last = $rows[9]
    [decimal]$terminalSales = $last.Revenue*(1+$p.g)
    [decimal]$terminalEBIT = $terminalSales*$last.Margin
    [decimal]$terminalNOPAT = $terminalEBIT*(1-$last.TaxRate)
    [decimal]$terminalCoupon = $p.DebtCoupon+.003d
    if ($id -eq 'D') { $terminalCoupon += .004d }
    [decimal]$terminalInterest = $last.DebtClosing*$terminalCoupon
    [decimal]$terminalIncome = ($terminalEBIT-$terminalInterest)*(1-$last.TaxRate)-$last.MinorityIncome*(1+$p.g)
    [decimal]$terminalInvest = $p.g/$return*$terminalNOPAT
    [decimal]$terminalBorrow = $funding*$terminalInvest
    [decimal]$terminalCF = $terminalIncome-$terminalInvest+$terminalBorrow
    [decimal]$terminalValue = $terminalCF/($rate-$p.g)
    [decimal]$pvTerminal = $terminalValue*$last.Discount
    [decimal]$equity = $excess+$pvForecast+$pvTerminal

    [pscustomobject]@{ ID=$id; PerShare=[math]::Max(0d,$equity)/$shares; Unfloored=$equity/$shares
        PVForecast=$pvForecast; PVTerminal=$pvTerminal; TerminalSales=$terminalSales; TerminalMargin=$last.Margin
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest
        TerminalIncome=$terminalIncome; TerminalInvestment=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; TerminalValue=$terminalValue
        R=$return; ReinvestmentRate=$p.g/$return; P5=$rows[4].Revenue; P10=$last.Revenue
        P5Variance=$rows[4].Revenue/$rough[$id][0]-1; P10Variance=$last.Revenue/$rough[$id][1]-1
        Rows=$rows; Detail=$detail }
}
function Get-Weighted($p) {
    [decimal]$sum=0
    foreach ($id in $prob.Keys) { $sum += (Invoke-Case $id $p $baseRate).PerShare*$prob[$id] }
    $sum
}

if ([math]::Abs((Get-Discount .10d 2)*121-100) -gt 0.000000001d) { throw 'Decimal present value check failed.' }
[decimal]$openedAssets=$opening.Cash+$opening.Receivables+$opening.Inventory+$opening.Prepaid+$opening.PPE+$opening.OperatingROU+$opening.Goodwill+$opening.OtherAssets
[decimal]$openedClaims=$opening.AP+$opening.Accrual+$opening.OperatingLease+$opening.Taxes+$opening.OtherLiabilities+$opening.Debt+$opening.DividendPayable+$opening.Common+$opening.Minority
if ($openedAssets -ne 311.615d -or $openedClaims -ne $openedAssets) { throw 'Opening balance sheet does not reconcile.' }
[decimal]$probTotal = 0
foreach ($value in $prob.Values) { $probTotal += $value }
if ($probTotal -ne 1d) { throw 'Probabilities must sum to 1.' }
if ($Screen) {
    foreach ($key in $ranges.Keys) {
        $low = (Copy-Map $settings)
        $high = (Copy-Map $settings)
        $low[$key]=$ranges[$key][0]
        $high[$key]=$ranges[$key][1]
        [decimal]$left=Get-Weighted $low
        [decimal]$right=Get-Weighted $high
        [pscustomobject]@{Assumption=$key; Base=$settings[$key]; Low=$low[$key]; High=$high[$key]
            WeightedLow=[decimal]::Round($left,4); WeightedHigh=[decimal]::Round($right,4); RangeImpact=[decimal]::Round([math]::Abs($right-$left),4)}
    }
    return
}
[pscustomobject]@{r=$baseRate; Treasury=$treasury; ERP=$erp; g=$settings.g; Shares=$shares; Excess=$excess; L=$debtShare; InvestedCapital=$invested; OpeningAssets=$openedAssets}
$all=@()
$allDetail=@()
$summary=@()
foreach ($id in $prob.Keys) {
    $base=Invoke-Case $id $settings $baseRate
    $summary += [pscustomobject]@{
        ID=$id; Probability=$prob[$id]; PerShare=$base.PerShare; Unfloored=$base.Unfloored
        LowerRate=(Invoke-Case $id $settings ($baseRate-.01d)).PerShare
        HigherRate=(Invoke-Case $id $settings ($baseRate+.01d)).PerShare
        NoNewDebt=(Invoke-Case $id $settings $baseRate $true).PerShare
        PreFade=(Invoke-Case $id $settings $baseRate $false $true).PerShare
        P5=$base.P5; P10=$base.P10; P5Variance=$base.P5Variance; P10Variance=$base.P10Variance
        PVForecast=$base.PVForecast; PVTerminal=$base.PVTerminal; TerminalSales=$base.TerminalSales; TerminalMargin=$base.TerminalMargin
        TerminalEBIT=$base.TerminalEBIT; TerminalNOPAT=$base.TerminalNOPAT; TerminalInterest=$base.TerminalInterest
        TerminalIncome=$base.TerminalIncome; TerminalInvestment=$base.TerminalInvestment; TerminalBorrow=$base.TerminalBorrow; TerminalCF=$base.TerminalCF
        TerminalValue=$base.TerminalValue; R=$base.R; ReinvestmentRate=$base.ReinvestmentRate; GrossRecovery=$base.Gross; Claims=$base.Claims
    }
    if ($id -ne 'E') { $all += $base.Rows; $allDetail += $base.Detail }
}
$summary
"Weighted per share: $(Get-Weighted $settings)"
if ($WriteSchedules) {
    $all | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-schedules.csv') -NoTypeInformation
    $allDetail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-segment-drivers.csv') -NoTypeInformation
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-outcomes.csv') -NoTypeInformation
}








