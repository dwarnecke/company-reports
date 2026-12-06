param(
    [hashtable]$Override = @{},
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'

# USD millions and millions of shares unless otherwise stated. Rates are decimals.
$inputs = @{
    Treasury = [decimal]0.0508; ERP = [decimal]0.0462; Growth = [decimal]0.025
    Shares = [decimal]92.770635; CashMinimum = [decimal]120; Tax = [decimal]0.25
    RefinancingRate = [decimal]0.0675; MoatReturn = [decimal]0.12
    InitialTicket = [decimal]43; TicketVolumeAnchor = [decimal]43
    WeeklyMatureStoreSales = [decimal]356700; InitialItems = [decimal]9
    OpeningContribution = [decimal]0.38; CohortSecond = [decimal]0.89; CohortThird = [decimal]0.96
    ABTrips = [decimal]0; ABOpenings = [decimal]1; ABMerchandise = [decimal]0
    ABLaborEfficiency = [decimal]1; CompetitiveMerchandise = [decimal]0
    OpeningCapex = [decimal]3.45; Maintenance = [decimal]0.0110
    InventoryDays = [decimal]28; PayableDays = [decimal]17
    WorkingCapitalAdjustment = [decimal]0
    Wage = [decimal]22.30; WageEscalation = [decimal]0.030; RentPerStore = [decimal]0.720
    RentEscalation = [decimal]0.025; DepRate = [decimal]0.133; DepNew = [decimal]0.04
    SbcRate = [decimal]0.0032; SafetyTripShock = [decimal]0; ABRemoteProductivity = [decimal]0
    Q4Dep = [decimal]47; Q4Sbc = [decimal]7; Q4WcRelease = [decimal]22
    BuybacksThroughDate = [decimal]30; EquipmentInflation = [decimal]0.022
}
foreach ($key in $Override.Keys) {
    if (!$inputs.ContainsKey($key)) { throw "Unknown input $key" }
    $inputs[$key] = [decimal]$Override[$key]
}

# SEC Q3 2026 balance sheet, cash flows, and October release. Restricted cash is in prepaids.
$filed = @{
    Cash = [decimal]228.664; Restricted = [decimal]2.595; Receivables = [decimal]31.539
    Inventory = [decimal]440.434; Prepaids = [decimal]35.229; Payables = [decimal]224.740
    Accruals = [decimal]272.845; Wages = [decimal]65.501; PPE = [decimal]1246.011
    ROU = [decimal]1863.438; LeaseLiability = [decimal]2102.475; Goodwill = [decimal]381.750
    Intangibles = [decimal]208.215; OtherAssets = [decimal]23.781; OtherLiabs = [decimal]44.656
    DeferredTax = [decimal]86.430; Debt = [decimal]133.086; Equity = [decimal]1529.328
    FY25Sales = [decimal]8806.159; YtdSales = [decimal]6959.703; YtdEbit = [decimal]542.266
    YtdNetCapex = [decimal]275; SalesGuidance = [decimal]0.043; EbitGuidance = [decimal]605
    CapexGuidance = [decimal]310; ExtraWeekSales = [decimal]190; ExtraWeekEbit = [decimal]20
    QuarterEndStores = 504; ValuationStores = 512; FiscalEndStores = 519
    BridgeDays = 68; RegularQ4Days = 91; StubRegularDays = 23; NextFiscalDaysInP1 = 335; NextFiscalDays = 364
}

# Each vector starts with P1 then P2 ... P10. Phase anchors for operating costs are P1, P3,
# P5, P7, P10, P15 and P20. For A/B, regional competition and rising market saturation fade
# operating leverage after P10. P11+ opening rates taper toward a mature replacement cadence.
$cases = @(
    @{
        ID='A'; Name='National Replication'; Probability=[decimal]0.20; Years=20; PreFade=10; Moat=$true
        Opens=@(43,55,60,64,68,67,65,62,59,55,51,48,45,42,39,35,32,29,27,25)
        Closes=@(1,2,3,3,4,4,4,5,5,6,6,7,7,8,8,9,10,11,12,13,13)
        Remote=@(.57,.57,.59,.60,.60,.60,.60,.58,.56,.54,.51,.48,.46,.44,.42,.40,.39,.38,.37,.36,.36)
        RemoteProductivity=@(.92,.95,.98,.99,1,1,1)
        Trips=@(0,.020,.020,.016,.013,.010,.008,.005,.003,.002,.001,.001,.001,0,0,0,0,0,0,0)
        Ticket=@(0,.023,.025,.024,.023,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022)
        Items=@(0,.006,.007,.006,.004,.003,.002,.002,.001,.001,0,0,0,0,0,0,0,0,0,0)
        Merchandise=@(.581,.579,.576,.576,.577,.580,.581)
        Shrink=@(.021,.019,.018,.017,.017,.018,.018)
        Freight=@(.0185,.0180,.0168,.0165,.0165,.0170,.0170)
        Hours=@(2760,2820,2830,2840,2850,2800,2720)
        OtherStore=@(.043,.042,.041,.041,.041,.042,.042); Central=@(.046,.044,.042,.041,.041,.0415,.042)
        Closure=@(.0015,.0014,.0013,.0012,.0012,.0014,.0015)
        DC=@(15,35,42,36,30,22,18)
    },@{
        ID='B'; Name='Cluster Expansion'; Probability=[decimal]0.50; Years=20; PreFade=10; Moat=$true
        Opens=@(42,44,43,43,42,41,41,40,40,39,37,35,33,31,29,27,25,24,23,23)
        Closes=@(1,2,3,3,4,5,5,6,6,6,7,8,8,9,9,10,11,12,13,14,14)
        Remote=@(.25,.22,.22,.21,.21,.20,.20,.20,.20,.19,.19,.18,.18,.18,.17,.17,.17,.17,.17,.17,.17)
        RemoteProductivity=@(.92,.90,.89,.89,.90,.90,.90)
        Trips=@(0,.010,.009,.005,.004,.003,.002,.002,.001,.001,.001,.001,.001,0,0,0,0,0,0,0)
        Ticket=@(0,.022,.023,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022)
        Items=@(0,.003,.003,.002,.001,.001,0,0,0,0,0,0,0,0,0,0,0,0,0,0)
        Merchandise=@(.583,.581,.580,.580,.581,.5815,.582)
        Shrink=@(.0215,.020,.019,.0187,.0187,.0188,.019)
        Freight=@(.019,.0185,.0178,.0175,.0175,.0177,.0178)
        Hours=@(2750,2750,2740,2730,2720,2685,2640)
        OtherStore=@(.043,.0425,.042,.042,.042,.042,.042); Central=@(.046,.0445,.0437,.043,.043,.043,.043)
        Closure=@(.0015,.0016,.0015,.0015,.0015,.0015,.0015)
        DC=@(11,19,19,17,15,13,12)
    },@{
        ID='C'; Name='Advantage Erodes'; Probability=[decimal]0.25; Years=10; PreFade=7; Moat=$false
        Opens=@(35,22,20,22,22,21,20,19,17,16)
        Closes=@(4,10,12,11,11,10,10,10,10,11,11)
        Remote=@(.26,.25,.24,.24,.24,.24,.24,.24,.24,.24,.24)
        RemoteProductivity=@(.92,.87,.85,.85,.85,.85,.85)
        Trips=@(0,-.026,-.015,-.007,-.003,0,.001,.001,.001,.001)
        Ticket=@(0,.013,.013,.018,.020,.022,.022,.022,.022,.022)
        Items=@(0,-.007,-.005,-.003,-.001,0,0,0,0,0)
        Merchandise=@(.584,.586,.587,.586,.587,.587,.587)
        Shrink=@(.022,.023,.022,.021,.021,.021,.021)
        Freight=@(.0195,.020,.0194,.019,.0192,.0192,.0192)
        Hours=@(2690,2520,2440,2410,2370,2370,2370)
        OtherStore=@(.043,.043,.0425,.042,.042,.042,.042); Central=@(.046,.046,.044,.043,.043,.043,.043)
        Closure=@(.002,.004,.0036,.0031,.0028,.0028,.0028)
        DC=@(9,10,8,8,8,8,8)
    },@{
        ID='D'; Name='Safety Reset'; Probability=[decimal]0.03; Years=10; PreFade=7; Moat=$false
        Opens=@(42,14,4,7,11,17,16,15,14,13)
        Closes=@(1,37,48,32,18,10,9,9,9,9,9)
        Remote=@(.32,.30,.30,.30,.30,.30,.30,.30,.30,.30,.30)
        RemoteProductivity=@(.92,.89,.89,.90,.90,.90,.90)
        Trips=@(0,-.195,-.090,.032,.024,.019,.014,.008,.003,0)
        Ticket=@(0,.013,.012,.017,.021,.022,.022,.022,.022,.022)
        Items=@(0,-.019,-.012,.001,.002,.001,.001,0,0,0)
        Merchandise=@(.583,.586,.580,.580,.581,.581,.581)
        Shrink=@(.022,.029,.023,.022,.021,.021,.021)
        Freight=@(.019,.024,.0215,.0204,.020,.020,.020)
        Hours=@(2750,2310,2230,2250,2250,2250,2250)
        OtherStore=@(.043,.049,.046,.044,.044,.044,.044); Central=@(.046,.053,.049,.047,.046,.046,.046)
        Closure=@(.0015,.020,.008,.005,.004,.004,.004)
        DC=@(12,12,9,8,8,8,8)
    }
)
$distress = @{ ID='E'; Name='Financial Restructuring'; Probability=[decimal]0.02; ResolutionYear=4 }

# One-at-a-time endpoints selected from the earlier research before new primary-source checks.
$ranges = @(
    @('ABMerchandise',-.006,.010), @('ABTrips',-.008,.006), @('ABOpenings',.75,1.20),
    @('ABLaborEfficiency',.970,1.045), @('OpeningCapex',3.0,5.3), @('Growth',.018,.032),
    @('Maintenance',.009,.015), @('MoatReturn',.105,.145), @('Tax',.238,.269),
    @('InitialTicket',([decimal]40*43/41),([decimal]42.5*43/41)), @('InventoryDays',25,34), @('PayableDays',15,22),
    @('OpeningContribution',.30,.44), @('CompetitiveMerchandise',-.005,.007),
    @('RefinancingRate',.052,.085), @('CashMinimum',90,150),
    @('RentPerStore',.67,.78), @('WageEscalation',.024,.037), @('DepRate',.118,.147),
    @('SafetyTripShock',-.04,.04), @('ABRemoteProductivity',-.07,.03)
)

if ([decimal]::Round([decimal]100 / ([decimal]1.10 * [decimal]1.10), 6) -ne [decimal]82.644628) {
    throw 'Decimal arithmetic check failed.'
}

function Get-Phase($series, [int]$year) {
    $anchors = @(1,3,5,7,10,15,20)
    for ($i=1; $i -lt $anchors.Count; $i++) {
        if ($year -le $anchors[$i]) {
            [decimal]$progress = [decimal]($year - $anchors[$i-1]) / ($anchors[$i] - $anchors[$i-1])
            return [decimal]$series[$i-1] + $progress * ([decimal]$series[$i] - [decimal]$series[$i-1])
        }
    }
    return [decimal]$series[-1]
}

function Get-Start($m) {
    $normalized26 = $filed.FY25Sales * (1 + $filed.SalesGuidance)
    $regularSales = $normalized26 - $filed.YtdSales
    $regularEbit = $filed.EbitGuidance - $filed.YtdEbit
    $q4Capex = $filed.CapexGuidance - $filed.YtdNetCapex
    $beforeDate = [decimal]$filed.BridgeDays / $filed.RegularQ4Days
    $afterDate = [decimal]$filed.StubRegularDays / $filed.RegularQ4Days
    $interest = $filed.Debt * $m.RefinancingRate * ([decimal]$filed.BridgeDays / 365)
    $bridgeNetIncome = ($regularEbit * $beforeDate - $interest) * (1 - $m.Tax)
    $bridgeCash = $bridgeNetIncome + ($m.Q4Dep + $m.Q4Sbc + $m.Q4WcRelease - $q4Capex) * $beforeDate - $m.BuybacksThroughDate
    $bridgePpe = ($q4Capex - $m.Q4Dep) * $beforeDate
    $ar = $filed.Receivables
    $prepaid = $filed.Prepaids - $filed.Restricted
    $payable = $filed.Payables + $m.Q4WcRelease * $beforeDate
    $otherAssets = $filed.OtherAssets + $filed.Restricted
    $fiscalNextWeight = [decimal]$filed.NextFiscalDaysInP1 / $filed.NextFiscalDays
    [pscustomobject]@{
        CashAtDate=$filed.Cash+$bridgeCash; BridgeCash=$bridgeCash; BridgeNetIncome=$bridgeNetIncome
        Excess=$filed.Cash+$bridgeCash-$m.CashMinimum
        Invested=$filed.Equity+$filed.Debt-($filed.Cash-$m.CashMinimum)
        L=$filed.Debt/($filed.Equity+$filed.Debt-($filed.Cash-$m.CashMinimum))
        Cash=$m.CashMinimum; AR=$ar; Inventory=$filed.Inventory; Prepaid=$prepaid; AP=$payable
        Accrual=$filed.Accruals; Wages=$filed.Wages; PPE=$filed.PPE+$bridgePpe; Debt=$filed.Debt
        ROU=$filed.ROU; Lease=$filed.LeaseLiability; Goodwill=$filed.Goodwill; Intangibles=$filed.Intangibles
        OtherAssets=$otherAssets; OtherClaims=$filed.OtherLiabs+$filed.DeferredTax
        NWC=$m.CashMinimum+$ar+$filed.Inventory+$prepaid-$payable-$filed.Accruals-$filed.Wages
        Equity=$filed.Equity+$bridgeNetIncome+$m.Q4Sbc*$beforeDate-$m.BuybacksThroughDate-($filed.Cash+$bridgeCash-$m.CashMinimum)
        RegularSales=$regularSales; RegularEbit=$regularEbit; NextFiscalWeight=$fiscalNextWeight
        StubSales=$regularSales*$afterDate+$filed.ExtraWeekSales
        StubEbit=$regularEbit*$afterDate+$filed.ExtraWeekEbit
        StubCapex=$q4Capex*$afterDate; StubDep=$m.Q4Dep*$afterDate
    }
}

function Invoke-Case($case, $m, [decimal]$discount, [bool]$noBorrow=$false, [bool]$freeze=$false) {
    $s = Get-Start $m
    [decimal]$funding = $s.L
    if ($noBorrow) { $funding = 0 }
    [decimal]$return = $discount
    if ($case.Moat) { $return = $m.MoatReturn }
    [decimal]$debt = $s.Debt
    [decimal]$ppe = $s.PPE
    [decimal]$equity = $s.Equity
    [decimal]$nwc = $s.NWC
    $openingAssets = $s.Cash+$s.AR+$s.Inventory+$s.Prepaid+$s.PPE+$s.ROU+$s.Goodwill+$s.Intangibles+$s.OtherAssets
    $openingClaims = $s.AP+$s.Accrual+$s.Wages+$s.Lease+$s.OtherClaims+$s.Debt+$s.Equity
    if ([math]::Abs([decimal]($openingAssets-$openingClaims)) -gt [decimal]0.00001) { throw 'Opening balance sheet did not balance.' }
    [decimal]$local = 415
    [decimal]$remote = $filed.FiscalEndStores - $local
    [decimal]$priorLocalOpens = 30
    [decimal]$priorRemoteOpens = 13
    [decimal]$olderLocalOpens = 26
    [decimal]$olderRemoteOpens = 11
    [decimal]$weeklyTrips = $m.WeeklyMatureStoreSales/$m.TicketVolumeAnchor
    [decimal]$itemsPerTrip = $m.InitialItems
    [decimal]$pricePerItem = $m.InitialTicket/$itemsPerTrip
    [decimal]$buildPrice = $m.OpeningCapex
    [decimal]$hourlyWage = $m.Wage
    [decimal]$unitRent = $m.RentPerStore
    [decimal]$taxLoss = 0
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    [decimal]$prevSales = $filed.FY25Sales * (1 + $filed.SalesGuidance)
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($year=1; $year -le $case.Years; $year++) {
        $j = $year - 1
        [decimal]$tripGrowth = $case.Trips[$j]
        [decimal]$opens = $case.Opens[$j]
        [decimal]$closeCount = $case.Closes[$j]
        [decimal]$merchandiseRate = Get-Phase $case.Merchandise $year
        [decimal]$hours = Get-Phase $case.Hours $year
        if ($case.Moat) {
            if ($year -ge 2 -and $year -le 10) { $tripGrowth += $m.ABTrips; $opens *= $m.ABOpenings }
            $merchandiseRate += $m.ABMerchandise
            $hours *= $m.ABLaborEfficiency
        } else {
            $merchandiseRate += $m.CompetitiveMerchandise
        }
        if ($case.ID -eq 'D' -and $year -eq 2) { $tripGrowth += $m.SafetyTripShock }
        $weeklyTrips *= 1+$tripGrowth
        $itemGrowth = [decimal]$case.Items[$j]
        $priceMixGrowth = (1+[decimal]$case.Ticket[$j])/(1+$itemGrowth)-1
        $itemsPerTrip *= 1+$itemGrowth
        $pricePerItem *= 1+$priceMixGrowth
        $ticket=$itemsPerTrip*$pricePerItem
        if ($year -gt 1) {
            $buildPrice *= 1+$m.EquipmentInflation
            $hourlyWage *= 1+$m.WageEscalation
            $unitRent *= 1+$m.RentEscalation
        }
        [decimal]$weeksFraction = 1
        if ($year -eq 1) { $weeksFraction = $s.NextFiscalWeight }
        $remoteOpening = $opens * [decimal]$case.Remote[$j]
        $localOpening = $opens - $remoteOpening
        $localClosure = $closeCount * $local / ($local+$remote)
        $remoteClosure = $closeCount - $localClosure
        $localEquivalent = $local - $localClosure/2 + $localOpening*$m.OpeningContribution*$weeksFraction - $priorLocalOpens*(1-$m.CohortSecond) - $olderLocalOpens*(1-$m.CohortThird)
        $remoteEquivalent = $remote - $remoteClosure/2 + $remoteOpening*$m.OpeningContribution*$weeksFraction - $priorRemoteOpens*(1-$m.CohortSecond) - $olderRemoteOpens*(1-$m.CohortThird)
        [decimal]$remoteProductivity = Get-Phase $case.RemoteProductivity $year
        if ($case.Moat -and $year -ge 2) { $remoteProductivity += $m.ABRemoteProductivity }
        $occupied = $local+$remote+($opens*$weeksFraction-$closeCount)/2
        $purchases = [decimal]52 * $weeksFraction * $weeklyTrips * ($localEquivalent+$remoteEquivalent*$remoteProductivity) / 1000000
        $sales = $purchases*$ticket
        $product = $sales*$merchandiseRate
        $shrink = $sales*(Get-Phase $case.Shrink $year)
        $freight = $sales*(Get-Phase $case.Freight $year)
        $wageCost = $occupied*$hours*$hourlyWage*52*$weeksFraction/1000000
        $rent = $occupied*$unitRent*$weeksFraction
        $otherStore = $sales*(Get-Phase $case.OtherStore $year)
        $central = $sales*(Get-Phase $case.Central $year)
        $closure = $sales*(Get-Phase $case.Closure $year)
        $newStoreCapex = $opens*$weeksFraction*$buildPrice
        $maintenance = $sales*$m.Maintenance
        $networkCapex = (Get-Phase $case.DC $year)*$weeksFraction
        $capex = $newStoreCapex+$maintenance+$networkCapex
        $da = ($ppe*$m.DepRate+$capex*$m.DepNew)*$weeksFraction
        if ($year -eq 1) {
            # The separate 2026 stub is anchored to October guidance. The stub cost split is estimated.
            $purchases += $s.StubSales/$m.TicketVolumeAnchor
            $product += $s.StubSales*[decimal]0.584
            $shrink += $s.StubSales*[decimal]0.024
            $freight += $s.StubSales*[decimal]0.019
            $wageCost += $s.StubSales*[decimal]0.180
            $rent += $s.StubSales*[decimal]0.037
            $otherStore += $s.StubSales*[decimal]0.044
            $closure += $s.StubSales*[decimal]0.002
            $central += $s.StubSales*(1-[decimal]0.584-[decimal]0.024-[decimal]0.019-[decimal]0.180-[decimal]0.037-[decimal]0.044-[decimal]0.002)-$s.StubDep-$s.StubEbit
            $capex += $s.StubCapex
            $da += $s.StubDep
            $sales += $s.StubSales
        }
        $local += $localOpening*$weeksFraction-$localClosure
        $remote += $remoteOpening*$weeksFraction-$remoteClosure
        $olderLocalOpens=$priorLocalOpens; $olderRemoteOpens=$priorRemoteOpens
        $priorLocalOpens=$localOpening*$weeksFraction; $priorRemoteOpens=$remoteOpening*$weeksFraction
        $storeCount = $local+$remote
        $ebit = $sales-$product-$shrink-$freight-$wageCost-$rent-$otherStore-$central-$closure-$da
        $cash = $m.CashMinimum*$sales/($filed.FY25Sales*(1+$filed.SalesGuidance))
        $ar = $sales*[decimal]0.0037
        $inventory = ($product+$shrink+$freight)*$m.InventoryDays/365
        $prepaid = $sales*[decimal]0.0035
        $ap = ($product+$shrink+$freight)*$m.PayableDays/365
        $accrual = $sales*([decimal]0.030+$m.WorkingCapitalAdjustment)
        $wages = $wageCost*[decimal]0.040
        $endNwc = $cash+$ar+$inventory+$prepaid-$ap-$accrual-$wages
        # Phase in fleet renewal and systems investment if opening-led capex understates
        # the reinvestment needed to deliver steady growth on the mature store base.
        $renewalCapex = [decimal]0
        if ($year -gt $case.PreFade -and !$freeze) {
            $maturity = [decimal]($year-$case.PreFade)/($case.Years-$case.PreFade)
            $targetRate = $maturity*$m.Growth/$return*(1-$m.Tax)
            $investmentBeforeRenewal = $capex-$da+$endNwc-$nwc
            $extra = ($targetRate*$ebit-$investmentBeforeRenewal)/(1-$m.DepNew+$targetRate*$m.DepNew)
            $renewalCapex = [math]::Max([decimal]0,[decimal]$extra)
            $capex += $renewalCapex
            $da += $renewalCapex*$m.DepNew
            $ebit -= $renewalCapex*$m.DepNew
        }
        if ($freeze -and $year -gt $case.PreFade) {
            $reference = $rows[$case.PreFade-1]
            $scale = $sales/$reference.Sales
            $ebit=$reference.EBIT*$scale; $capex=$reference.Capex*$scale; $da=$reference.DA*$scale
            $cash=$reference.Cash*$scale; $ar=$reference.AR*$scale; $inventory=$reference.Inventory*$scale
            $prepaid=$reference.Prepaid*$scale; $ap=$reference.AP*$scale; $accrual=$reference.Accrual*$scale
            $wages=$reference.WagePayable*$scale; $endNwc=$reference.NWC*$scale
        }
        $interest=$debt*$m.RefinancingRate
        $pretax=$ebit-$interest
        [decimal]$tax=0
        if ($pretax -lt 0) {
            $taxLoss -= $pretax
        } else {
            $used = [math]::Min([decimal]$taxLoss, [decimal]($pretax*[decimal]0.8))
            $tax = ($pretax-$used)*$m.Tax
            $taxLoss -= $used
        }
        $ni=$pretax-$tax
        $wcInvestment=$endNwc-$nwc
        [decimal]$otherInvestment=0
        $netInvestment=$capex-$da+$wcInvestment+$otherInvestment
        $borrowing=[math]::Max([decimal](-$debt),[decimal]($netInvestment*$funding))
        $flow=$ni-$netInvestment+$borrowing
        $debt+=$borrowing; $ppe+=$capex-$da; $equity+=$ni-$flow; $nwc=$endNwc
        $lease=$s.Lease*$storeCount/$filed.ValuationStores
        $rou=$lease-($s.Lease-$s.ROU)
        $assets=$cash+$ar+$inventory+$prepaid+$ppe+$rou+$s.Goodwill+$s.Intangibles+$s.OtherAssets
        $claims=$ap+$accrual+$wages+$lease+$s.OtherClaims+$debt+$equity
        if ([math]::Abs([decimal]($assets-$claims)) -gt [decimal]0.00001) { throw "$($case.ID) P$year balance sheet did not balance." }
        $discountFactor*=1+$discount
        $pv=$flow/$discountFactor
        $pvFlows+=$pv
        $rows.Add([pscustomobject][ordered]@{
            ID=$case.ID; Year=$year; LocalStores=$local; RemoteStores=$remote; Purchases=$purchases
            Ticket=$sales/$purchases; ItemsPerTrip=$itemsPerTrip; PricePerItem=$pricePerItem
            Sales=$sales; Growth=$sales/$prevSales-1
            Product=$product; Shrink=$shrink; Freight=$freight; Labor=$wageCost; Rent=$rent
            OtherStore=$otherStore; CentralInclSBC=$central; SBC=$sales*$m.SbcRate; Closure=$closure; DA=$da; EBIT=$ebit
            Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$ni; Capex=$capex; RenewalCapex=$renewalCapex
            WC=$wcInvestment; OtherInvestment=$otherInvestment; Borrowing=$borrowing; OCF=$flow; PV=$pv
            Cash=$cash; AR=$ar; Inventory=$inventory; Prepaid=$prepaid; AP=$ap; Accrual=$accrual
            WagePayable=$wages; NWC=$endNwc; PPE=$ppe; ROU=$rou; Lease=$lease; Debt=$debt
            OtherAssets=$s.Goodwill+$s.Intangibles+$s.OtherAssets; OtherClaims=$s.OtherClaims
            Equity=$equity; Assets=$assets; Claims=$claims; TaxLoss=$taxLoss
        })
        $prevSales=$sales
    }

    $last=$rows[$rows.Count-1]
    $terminalSales=$last.Sales*(1+$m.Growth)
    $terminalEbit=$terminalSales*$last.Margin
    $nopat=$terminalEbit*(1-$m.Tax)
    $terminalIncome=($terminalEbit-$debt*$m.RefinancingRate)*(1-$m.Tax)
    $reinvestment=$m.Growth/$return*$nopat
    $terminalBorrow=$funding*$reinvestment
    $terminalFlow=$terminalIncome-$reinvestment+$terminalBorrow
    $steadyTerminalValue=$terminalFlow/($discount-$m.Growth)
    # The perpetual stream pays the normalized tax rate. Value any unused modeled
    # losses as a finite cash tax benefit until exhausted, with no terminal growth credit.
    [decimal]$lossValue=0
    [decimal]$lossFactor=1
    $lossBalance=$last.TaxLoss
    $lossEbit=$terminalEbit
    $lossDebt=$debt
    $lossBorrow=$terminalBorrow
    while ($lossBalance -gt 0 -and $lossEbit -gt $lossDebt*$m.RefinancingRate) {
        $lossFactor*=1+$discount
        $lossUsed=[math]::Min([decimal]$lossBalance,[decimal](($lossEbit-$lossDebt*$m.RefinancingRate)*[decimal]0.8))
        $lossValue+=$lossUsed*$m.Tax/$lossFactor
        $lossBalance-=$lossUsed
        $lossEbit*=1+$m.Growth
        $lossDebt+=$lossBorrow
        $lossBorrow*=1+$m.Growth
    }
    $terminalValue=$steadyTerminalValue+$lossValue
    $pvTerminal=$terminalValue/$discountFactor
    $raw=($pvFlows+$pvTerminal+$s.Excess)/$m.Shares
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Rows=$rows; R=$return
        ReinvestmentShare=$m.Growth/$return; P5=$rows[4].Sales; P10=$rows[9].Sales
        Last=$last; NOPAT=$nopat; TerminalNetIncome=$terminalIncome; TerminalInvest=$reinvestment
        TerminalSales=$terminalSales; TerminalEbit=$terminalEbit; TerminalBorrow=$terminalBorrow
        TerminalFlow=$terminalFlow; SteadyTerminalValue=$steadyTerminalValue; RemainingLoss=$last.TaxLoss
        FiniteTaxBenefit=$lossValue; TerminalValue=$terminalValue; PVFlows=$pvFlows; PVTerminal=$pvTerminal
        Unfloored=$raw; Value=[math]::Max([decimal]0,[decimal]$raw)
    }
}

function Invoke-Distress($m, [decimal]$discount, [bool]$noBorrow=$false) {
    # Conditional mid-case recovery after burn. Lease rejection is an unsecured claim, not full GAAP lease PV.
    $sources = [decimal]65+[decimal]230+[decimal]24+[decimal]260+[decimal]15
    $claims = [decimal]133+[decimal]410+[decimal]240+[decimal]190+[decimal]70+[decimal]60
    # Hold asset proceeds constant as an upper bound when interim funding is unavailable.
    if ($noBorrow) { $claims -= [decimal]410 }
    [decimal]$factor=1
    for ($k=0; $k -lt $distress.ResolutionYear; $k++) { $factor*=1+$discount }
    $raw=($sources-$claims)/$factor/$m.Shares
    [pscustomobject]@{ID='E'; Name=$distress.Name; Probability=$distress.Probability; Unfloored=$raw; Value=[math]::Max([decimal]0,[decimal]$raw); Sources=$sources; Claims=$claims}
}

function Get-Weighted($m) {
    $discount=$m.Treasury+$m.ERP
    [decimal]$weighted=0
    foreach ($case in $cases) {
        $result=Invoke-Case $case $m $discount
        $weighted+=$result.Value*$result.Probability
    }
    $failure=Invoke-Distress $m $discount
    return $weighted+$failure.Value*$failure.Probability
}

$rate=$inputs.Treasury+$inputs.ERP
$start=Get-Start $inputs
$base=foreach ($case in $cases) { Invoke-Case $case $inputs $rate }
$failure=Invoke-Distress $inputs $rate
$risk=foreach ($case in $cases) {
    [pscustomobject][ordered]@{
        ID=$case.ID; RateMinus=(Invoke-Case $case $inputs ($rate-[decimal]0.01)).Value
        RatePlus=(Invoke-Case $case $inputs ($rate+[decimal]0.01)).Value
        NoBorrow=(Invoke-Case $case $inputs $rate $true).Value
        BeforeFade=(Invoke-Case $case $inputs $rate $false $true).Value
    }
}
$risk += [pscustomobject]@{ID='E'; RateMinus=(Invoke-Distress $inputs ($rate-[decimal]0.01)).Value; RatePlus=(Invoke-Distress $inputs ($rate+[decimal]0.01)).Value; NoBorrow=(Invoke-Distress $inputs $rate $true).Value; BeforeFade=$failure.Value}
$evidence=foreach ($range in $ranges) {
    $low=$inputs.Clone(); $high=$inputs.Clone()
    $low[$range[0]]=[decimal]$range[1]; $high[$range[0]]=[decimal]$range[2]
    $lowValue=Get-Weighted $low; $highValue=Get-Weighted $high
    [pscustomobject][ordered]@{Input=$range[0]; Low=$range[1]; High=$range[2]; LowValue=$lowValue; HighValue=$highValue; Spread=[math]::Abs([decimal]($highValue-$lowValue))}
}
$ranking=$evidence | Sort-Object Spread -Descending
$probability=[decimal]$failure.Probability
[decimal]$weighted=$failure.Probability*$failure.Value
foreach ($result in $base) { $probability+=$result.Probability; $weighted+=$result.Probability*$result.Value }
if ($probability -ne 1) { throw "Probability sums to $probability." }

"r=$rate, g=$($inputs.Growth), L=$($start.L), shares=$($inputs.Shares), excess=$($start.Excess), weighted=$weighted"
$start | Format-List
$base | Select-Object ID,Probability,P5,P10,R,ReinvestmentShare,PVFlows,PVTerminal,Unfloored,Value | Format-Table
$failure | Format-List
$risk | Format-Table
$ranking | Format-Table
foreach ($result in $base) {
    "Outcome $($result.ID)"
    $result.Rows | Select-Object Year,Sales,Growth,Margin,NI,Capex,DA,WC,Borrowing,OCF,Assets,Claims | Format-Table
    $result | Select-Object TerminalSales,TerminalEbit,NOPAT,TerminalNetIncome,TerminalInvest,TerminalBorrow,TerminalFlow,SteadyTerminalValue,RemainingLoss,FiniteTaxBenefit,TerminalValue | Format-List
}

if ($WriteSchedules) {
    $base | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $base | Select-Object ID,Probability,P5,P10,R,ReinvestmentShare,TerminalSales,TerminalEbit,NOPAT,TerminalNetIncome,TerminalInvest,TerminalBorrow,TerminalFlow,SteadyTerminalValue,RemainingLoss,FiniteTaxBenefit,TerminalValue,PVFlows,PVTerminal,Unfloored,Value | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
    $ranking | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation
    $markdown = foreach ($result in $base) {
        "### $($result.ID). $($result.Name)"
        ''
        '| P | Stores | Trips m | Sales | EBIT % | NI | D&A | Capex | WC inv. | Net debt issued | Owner CF | NWC | PP&E | Assets | Equity |'
        '|' + ('--:|'*15)
        foreach ($row in $result.Rows) {
            '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:P2} | {5:N0} | {6:N0} | {7:N0} | {8:N1} | {9:N1} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0} |' -f $row.Year,($row.LocalStores+$row.RemoteStores),$row.Purchases,$row.Sales,$row.Margin,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Borrowing,$row.OCF,$row.NWC,$row.PPE,$row.Assets,$row.Equity
        }
        ''
    }
    $markdown | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
}
