param([switch]$Rank, [switch]$Detailed, [switch]$Original)
$ErrorActionPreference = 'Stop'

# Amounts in USD billions, shares in billions. Rates and model math are decimal.
$Treasury = 0.0508d
$ERP = 0.0462d
$valuationDate = [datetime]'2026-12-04'
$shares = 0.110731025d
$latestCash = 1.389737d
$disclosedBuybacks = 0.1188d
$unknownNetCashMovement = 0d
$operatingCash = 0.650d
$restrictedByLocation = 0.150d
$latestDebt = 0d
$latestInvestedCapital = 4.791174d - $latestCash + $operatingCash
$borrowingRate = 0.065d

# FY26 guide midpoints and observed half-year. Regional full year and Q3 are modeled allocations.
$fy26 = @(7.015d,1.86d,1.55d)
$h1 = @(3.237982d,0.885490d,0.763762d)
$q3 = @(1.47d,0.43d,0.405d)
$q4Eps = 9.605d - 0.86d
$fy26AverageShares = 0.11245d
$q3Eps = 0.955d
$halfIncome = 0.524271d
$refundAfterTax = 0.86d * 0.112919d
$fy26Tax = 0.30d
$q4OutstandingFraction = 58d / 91d
$q4NextOutsideFraction = 57d / 91d
$q4NextSalesWeight = @(0.33d,0.29d,0.28d)
$q4NextProfitPremium = 0.065d
$storeCounts = @(483d,174d,168d)
$storeShare = @(0.46d,0.49d,0.47d)
$digitalShare = @(0.44d,0.44d,0.40d)
$q4LandedCostRates = @(0.36d,0.24d,0.30d)

# Valuation-date operating book balances are estimates from August 10-Q and November seasonality.
# ROU and related lease liability stay gross on the operating balance sheet, with their net basis constant.
$beginWC = 0.625d
$beginPPE = 2.10d
$beginOtherAssets = 0.330d
$beginROU = 1.947077d
$beginLease = 2.141127d
$goodwillAndOtherNet = 0.100d
$beginInventory = 1.95d
$beginReceivablesPrepaid = 0.38d
$beginPayables = 0.40d
$beginAccruals = $beginInventory + $beginReceivablesPrepaid - $beginPayables - $beginWC
$leaseYield = $beginLease / 10.425d

# Driver knots in percent per year for periods 1, 2, 5, 7 and 10.
# Each region shows owned store growth, mature transaction growth, net ticket growth,
# digital transactions increment over mature stores, other channel transaction increment.
$driverYears = @(1,2,5,7,10)
$cases = [ordered]@{
 A = @{Prob=0.30d; Name='Global Renewal'; Moat=$true; Regions=@(
   @{Open=@(1d,2d,2.8d,2.3d,1.1d); Mature=@(-2d,2d,4d,3.7d,1.8d); Ticket=@(0d,1d,1.5d,1.5d,1.3d); Digital=@(1d,2.8d,3d,2.2d,1.1d); Other=@(1d,2d,3d,2d,1d)},
   @{Open=@(5d,7d,8d,6d,2.1d); Mature=@(-1d,4d,7d,5.9d,2.5d); Ticket=@(0d,1d,1.5d,1.5d,1.3d); Digital=@(2d,4d,5d,4d,2.0d); Other=@(3d,5d,6d,5d,2d)},
   @{Open=@(4d,6d,8d,6d,2.1d); Mature=@(0d,4d,7d,6d,2.7d); Ticket=@(0d,1d,1.5d,1.5d,1.3d); Digital=@(4d,5d,7d,5d,1.8d); Other=@(8d,10d,12d,8d,2.4d)}
 ); Landed=@(0.317d,0.242d,0.277d); OtherCost=@(0.090d,0.122d,0.155d); ChannelSga=@(0.257d,0.232d,0.286d); Central=0.135d; StockDays=165d; Remodel=0.00064d; Fitout=0.0028d; Systems=0.0195d; OtherNet=0.0030d; Size=@(15d,22d)}
 B = @{Prob=0.40d; Name='Core Rebuild'; Moat=$true; Regions=@(
   @{Open=@(1d,1.2d,1.5d,1.5d,1d); Mature=@(-3d,1d,2.8d,2.7d,1.7d); Ticket=@(0d,0.7d,1.3d,1.3d,1.3d); Digital=@(0.5d,1.8d,2d,1.5d,1.25d); Other=@(1d,1.5d,2d,1.2d,1d)},
   @{Open=@(4d,3d,2d,1.5d,1.4d); Mature=@(-3.5d,-1d,1.4d,1.7d,1.3d); Ticket=@(-0.5d,0d,0.5d,0.9d,1.2d); Digital=@(1d,2d,2d,1.5d,1.2d); Other=@(2d,2d,2d,1.5d,1.2d)},
   @{Open=@(3.5d,3d,3d,3d,2d); Mature=@(-1d,1d,2d,2.2d,1.8d); Ticket=@(0d,0.5d,1d,1.2d,1.2d); Digital=@(1.5d,2d,2.5d,2d,1.3d); Other=@(7d,6d,6d,5d,2d)}
 ); Landed=@(0.332d,0.264d,0.295d); OtherCost=@(0.097d,0.137d,0.174d); ChannelSga=@(0.267d,0.245d,0.305d); Central=0.140d; StockDays=173d; Remodel=0.00066d; Fitout=0.0026d; Systems=0.0190d; OtherNet=0.0025d; Size=@(12d,15d)}
 C = @{Prob=0.25d; Name='Premium Erosion'; Moat=$false; Regions=@(
   @{Open=@(0d,-2.2d,-3.0d,-2.5d,-0.4d); Mature=@(-5d,-5.0d,-3.0d,-1.8d,1d); Ticket=@(-1.7d,-1.9d,-1.4d,-0.7d,0.9d); Digital=@(0.2d,0d,0.2d,0.7d,1d); Other=@(2d,0d,0d,0.7d,1d)},
   @{Open=@(3d,1d,-1.5d,-2d,0.5d); Mature=@(-4d,-3d,-2.9d,-1.7d,0.4d); Ticket=@(-1d,-1d,-0.9d,-0.4d,0.9d); Digital=@(1d,0.5d,0d,0.4d,0.6d); Other=@(0d,0d,0d,0.5d,1d)},
   @{Open=@(2d,0d,-3d,-2.8d,-0.2d); Mature=@(-4d,-4d,-3.6d,-2.4d,0.8d); Ticket=@(-1d,-1d,-1d,-0.6d,0.9d); Digital=@(0d,-0.5d,0d,0.2d,0.6d); Other=@(3d,0d,0d,0d,1d)}
 ); Landed=@(0.386d,0.306d,0.340d); OtherCost=@(0.112d,0.151d,0.183d); ChannelSga=@(0.274d,0.268d,0.317d); Central=0.138d; StockDays=182d; Remodel=0.00054d; Fitout=0.0023d; Systems=0.0185d; OtherNet=0.0015d; Size=@(9d,7.5d)}
 D = @{Prob=0.04d; Name='Overseas Rebalance'; Moat=$true; Regions=@(
   @{Open=@(0d,-1.4d,-1.7d,-1.7d,-0.5d); Mature=@(-4.5d,-3.6d,-2.0d,-1.1d,0.4d); Ticket=@(-1.0d,-1.0d,-0.6d,0d,0.8d); Digital=@(0.2d,0.4d,0.4d,0.7d,1d); Other=@(1d,0.5d,0.5d,0.7d,1d)},
   @{Open=@(5d,6d,7d,6d,3.3d); Mature=@(-0.5d,3.5d,5.2d,5d,3.2d); Ticket=@(0d,1d,1.35d,1.35d,1.3d); Digital=@(2d,3d,4d,3d,2d); Other=@(4d,4d,5d,4d,2d)},
   @{Open=@(4d,5d,6d,5d,2.5d); Mature=@(0d,2.8d,4.7d,4.1d,2.8d); Ticket=@(0d,0.8d,1.3d,1.3d,1.3d); Digital=@(2d,3d,3d,2.6d,2d); Other=@(5d,7d,7d,6d,2.5d)}
 ); Landed=@(0.379d,0.246d,0.278d); OtherCost=@(0.112d,0.126d,0.160d); ChannelSga=@(0.280d,0.235d,0.290d); Central=0.143d; StockDays=172d; Remodel=0.00061d; Fitout=0.0027d; Systems=0.0195d; OtherNet=0.0028d; Size=@(10.5d,13d)}
}

$persistencePace = @(0.10d,0.18d,0.23d,0.40d,0.62d,0.73d,0.79d,0.86d,0.93d,1d)
$sensitivityPace = @(0.35d,0.8d,1d,1d,1d,1d,0.90d,0.60d,0.30d,0d)
$costSensitivityPace = @(0.25d,0.45d,0.55d,0.65d,0.75d,0.85d,0.90d,0.94d,0.97d,1d)
$startProduct = @(0.355d,0.240d,0.295d)
$startOther = @(0.108d,0.135d,0.183d)
$startChannel = @(0.281d,0.250d,0.322d)
$startCentral = 0.151d
$baseSbc = 0.0105d
$p3PhysicalLoss = 0.265d
$p3DigitalRecapture = 0.50d
$p3DigitalDemandLoss = 0.030d
$p3Depth = 0.083d
$p3MarkdownCost = 0.012d
$p3CapexFactor = 0.81d
$otherReceiptsRate = 0.033d
$payableDays = 39d
$accrualRate = 0.088d
$workingCapitalRamp = 0.35d
$capexFirstYear = 0.655d
$baseDandA = 0.510d
$depreciationOfOpeningPPE = 0.17d
$leaseAdjustedReturnBenchmark = 0.13d
$starting = [ordered]@{AmDemand=0d; OverseasDemand=0d; ProductCost=0d; CentralCost=0d; Growth=0.0325d; Return=$leaseAdjustedReturnBenchmark; Tax=0.30d; StockDays=0d; Maintenance=0d; Excess=0d; Cycle=$p3Depth}
$updated = @{CentralCost=0.004d}
$ranges = [ordered]@{
 AmDemand=@(-0.026d,0.021d); OverseasDemand=@(-0.037d,0.035d); ProductCost=@(-0.023d,0.025d); CentralCost=@(-0.016d,0.018d)
 Growth=@(0.024d,0.040d); Return=@(0.11d,0.17d); Tax=@(0.278d,0.325d); StockDays=@(-20d,29d)
 Maintenance=@(-0.007d,0.008d); Excess=@(-0.27d,0.36d); Cycle=@(0.051d,0.118d); FailureAssets=@(-0.4d,0.4d)
}

function Blend([decimal]$First,[decimal]$Last,[decimal]$Weight) {
    $First + ($Last-$First)*$Weight
}
function Get-Knot($Values,[int]$Period) {
    for ($k=1; $k -lt $driverYears.Count; $k++) {
        if ($Period -le $driverYears[$k]) {
            return Blend $Values[$k-1] $Values[$k] (([decimal]$Period-$driverYears[$k-1])/($driverYears[$k]-$driverYears[$k-1]))
        }
    }
}
function Get-Bounded([decimal]$Minimum,[decimal]$Number) {
    if ($Number -lt $Minimum) { return $Minimum }
    return $Number
}
function Get-Parameters([string]$Key,[decimal]$Value,[bool]$UseOriginal) {
    $result = @{}
    foreach ($name in $starting.Keys) { $result[$name]=$starting[$name] }
    $result.FailureAssets=0d
    if (!$UseOriginal) { foreach ($name in $updated.Keys) { $result[$name]=$updated[$name] } }
    if ($Key) { $result[$Key]=$Value }
    return $result
}
function Get-Q4 {
    $sales = @(for ($j=0;$j -lt 3;$j++) { $fy26[$j]-$h1[$j]-$q3[$j] })
    $priorNetIncome = $q4Eps*$fy26AverageShares-($halfIncome-$refundAfterTax)-$q3Eps*$shares
    [pscustomobject]@{Sales=$sales; EBIT=$priorNetIncome/(1d-$fy26Tax)}
}

function Invoke-Forecast($Scenario,$P,[decimal]$Rate,[bool]$NoBorrow,[bool]$Freeze) {
    $L=$latestDebt/$latestInvestedCapital
    if ($NoBorrow) { $L=0d }
    $excess=$latestCash-$disclosedBuybacks+$unknownNetCashMovement-$operatingCash-$restrictedByLocation+$P.Excess
    $nwc=$beginWC
    $ppe=$beginPPE
    $otherAssets=$beginOtherAssets
    $lease=$beginLease
    $rou=$beginROU
    $debt=$latestDebt
    $book=$operatingCash+$nwc+$ppe+$otherAssets+$rou-$lease+$goodwillAndOtherNet-$debt
    $q4 = Get-Q4
    $pv=0d
    $denominator=1d
    $unshockedHistory = @(for ($i=0;$i -lt 3;$i++) {
        [pscustomobject]@{ Count=$storeCounts[$i]; SalesPerStore=$fy26[$i]*$storeShare[$i]/$storeCounts[$i]; Online=$fy26[$i]*$digitalShare[$i]; Other=$fy26[$i]*(1d-$storeShare[$i]-$digitalShare[$i]) }
    })
    $records=[System.Collections.Generic.List[object]]::new()
    $previousSales=10.425d
    $previousStructural=10.425d
    for ($year=1;$year -le 10;$year++) {
        $index=$year-1
        $pace=$persistencePace[$index]
        $shock=0d
        if ($year -eq 3) { $shock=$P.Cycle/$p3Depth }
        $regions=[System.Collections.Generic.List[object]]::new()
        $grossOpenings=0d
        $unbridgedSegmentEBIT=0d
        for ($j=0;$j -lt 3;$j++) {
            $drivers=$Scenario.Regions[$j]
            $old=$unshockedHistory[$j]
            $mature=(Get-Knot $drivers.Mature $year)/100d
            $demandShift=$P.OverseasDemand
            if ($j -eq 0) { $demandShift=$P.AmDemand }
            $mature += $demandShift*$sensitivityPace[$index]
            $ticket=(Get-Knot $drivers.Ticket $year)/100d
            $count=$old.Count*(1d+(Get-Knot $drivers.Open $year)/100d)
            $grossOpenings += Get-Bounded 0d ($count-$old.Count)
            $productivity=$old.SalesPerStore*(1d+$mature)*(1d+$ticket)
            # Openings and closures receive a half-year weight in the area proxy.
            $averageCount=($old.Count+$count)/2d
            $store=$averageCount*$productivity
            $online=$old.Online*(1d+$mature+(Get-Knot $drivers.Digital $year)/100d)*(1d+$ticket)
            $other=$old.Other*(1d+$mature+(Get-Knot $drivers.Other $year)/100d)*(1d+$ticket)
            $unshockedHistory[$j]=[pscustomobject]@{Count=$count; SalesPerStore=$productivity; Online=$online; Other=$other}
            $lostStores=$store*$p3PhysicalLoss*$shock
            $actualStore=$store-$lostStores
            $actualOnline=$online*(1d-$p3DigitalDemandLoss*$shock)+$lostStores*$p3DigitalRecapture
            $actualOther=$other*(1d-$p3Depth*$shock)
            $regionSales=$actualStore+$actualOnline+$actualOther
            $structural=$store+$online+$other
            $productRate=(Blend $startProduct[$j] $Scenario.Landed[$j] $pace)+$P.ProductCost*$costSensitivityPace[$index]+$p3MarkdownCost*$shock
            $otherRate=Blend $startOther[$j] $Scenario.OtherCost[$j] $pace
            $channelRate=Blend $startChannel[$j] $Scenario.ChannelSga[$j] $pace
            $landedCost=$productRate*$regionSales
            $storeAndSupplyCost=$otherRate*(0.53d*$regionSales+0.47d*$structural)
            $sellingCost=$channelRate*(0.56d*$regionSales+0.44d*$structural)
            $unbridgedSegmentEBIT += $regionSales-$landedCost-$storeAndSupplyCost-$sellingCost
            if ($year -eq 1) {
                $bridge=$q4OutstandingFraction*$q4.Sales[$j]-$q4NextOutsideFraction*$q4NextSalesWeight[$j]*$regionSales
                $actualStore += $bridge*$storeShare[$j]
                $actualOnline += $bridge*$digitalShare[$j]
                $actualOther += $bridge*(1d-$storeShare[$j]-$digitalShare[$j])
                $regionSales += $bridge
                $landedCost += $bridge*$q4LandedCostRates[$j]
                $storeAndSupplyCost += $bridge*$otherRate
                $sellingCost += $bridge*$channelRate
            }
            $regions.Add([pscustomobject]@{Sales=$regionSales; Owned=$actualStore; Digital=$actualOnline; Partner=$actualOther; Stores=$count; Structural=$structural; Product=$landedCost; OtherCost=$storeAndSupplyCost; ChannelSga=$sellingCost; SegmentEBIT=$regionSales-$landedCost-$storeAndSupplyCost-$sellingCost})
        }
        $sales=0d; $structuralSales=0d; $product=0d; $otherCosts=0d; $channel=0d; $doors=0d
        foreach ($region in $regions) {
            $sales += $region.Sales; $structuralSales += $region.Structural; $product += $region.Product
            $otherCosts += $region.OtherCost; $channel += $region.ChannelSga; $doors += $region.Stores
        }
        $sbcRate=Blend $baseSbc 0.009d $pace
        $corpRate=(Blend $startCentral $Scenario.Central $pace)+$P.CentralCost*$costSensitivityPace[$index]
        $sbc=$sbcRate*$sales
        $central=($corpRate-$sbcRate)*(0.35d*$sales+0.65d*$structuralSales)
        $ebit=$sales-$product-$otherCosts-$channel-$central-$sbc
        if ($year -eq 1) {
            $newQ4=0d
            for ($j=0;$j -lt 3;$j++) {
                $newQ4+=$regions[$j].Structural*$q4NextSalesWeight[$j]
            }
            $fy27Ebit=$unbridgedSegmentEBIT-$corpRate*$structuralSales
            $newQ4Ebit=$newQ4*($fy27Ebit/$structuralSales+$q4NextProfitPremium)
            $calendarEbit=$fy27Ebit+$q4OutstandingFraction*$q4.EBIT-$q4NextOutsideFraction*$newQ4Ebit
            $central += $ebit-$calendarEbit
            $ebit=$calendarEbit
        }

        $maintenance=$doors*$Scenario.Remodel+($Scenario.Systems+$P.Maintenance)*$sales
        $capex=Blend $capexFirstYear ($maintenance+$grossOpenings*$Scenario.Fitout) $pace
        $capex *= 1d-(1d-$p3CapexFactor)*$shock
        # D&A remains the reporting-style addback. Hosted cloud is modeled net of expensed amortization.
        $da=Blend $baseDandA ($ppe*$depreciationOfOpeningPPE+$capex*0.30d) $pace
        $days=(Blend 177d $Scenario.StockDays $pace)+$P.StockDays*$costSensitivityPace[$index]+8d*$shock
        $inventory=$product*$days/365d
        $receivablesPrepaid=$otherReceiptsRate*$sales
        $ap=$product*$payableDays/365d
        $accrual=$accrualRate*$sales
        $nwcClosing=$inventory+$receivablesPrepaid-$ap-$accrual
        # Phase from valuation-season balances into normal operating stock and liabilities.
        if ($year -eq 1) {
            $inventory=Blend $beginInventory $inventory $workingCapitalRamp
            $receivablesPrepaid=Blend $beginReceivablesPrepaid $receivablesPrepaid $workingCapitalRamp
            $ap=Blend $beginPayables $ap $workingCapitalRamp
            $accrual=Blend $beginAccruals $accrual $workingCapitalRamp
            $nwcClosing=$inventory+$receivablesPrepaid-$ap-$accrual
        }
        if ($Freeze -and $year -gt 7) {
            $reference=$records[6]
            $newEbit=$reference.Margin*$sales
            $central += $ebit-$newEbit
            $ebit=$newEbit
            $capex=$reference.Capex/$reference.Sales*$sales
            $da=$reference.DA/$reference.Sales*$sales
            $inventory=$reference.Inventory/$reference.Sales*$sales
            $receivablesPrepaid=$reference.ReceivablesPrepaid/$reference.Sales*$sales
            $ap=$reference.AP/$reference.Sales*$sales
            $accrual=$reference.Accrual/$reference.Sales*$sales
            $nwcClosing=$inventory+$receivablesPrepaid-$ap-$accrual
        }
        $wcInvestment=$nwcClosing-$nwc
        $otherNet=$Scenario.OtherNet*$sales
        $netInvestment=$capex-$da+$wcInvestment+$otherNet
        $newDebt=$L*$netInvestment
        $interest=$debt*$borrowingRate
        $preTax=$ebit-$interest
        $tax=$P.Tax*(Get-Bounded 0d $preTax)
        $netIncome=$preTax-$tax
        $owner=$netIncome-$netInvestment+$newDebt
        $debt+=$newDebt
        $ppe+=$capex-$da
        $otherAssets+=$otherNet
        $nextLease=$leaseYield*$sales
        $rou+=$nextLease-$lease
        $lease=$nextLease
        $nwc=$nwcClosing
        $book+=$netIncome-$owner
        $assets=$operatingCash+$receivablesPrepaid+$inventory+$ppe+$otherAssets+$rou+$goodwillAndOtherNet
        $funding=$ap+$accrual+$lease+$debt+$book
        if ([math]::Abs($assets-$funding) -gt 0.00000001d) { throw "Balance sheet fails in period $year" }
        $denominator*=1d+$Rate
        $periodPv=$owner/$denominator
        $pv+=$periodPv
        $records.Add([pscustomobject]@{
            Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Regions=$regions;
            Sales=$sales; Growth=$sales/$previousSales-1d; UnderlyingGrowth=$structuralSales/$previousStructural-1d;
            Product=$product; OtherCogs=$otherCosts; ChannelSga=$channel; Central=$central; SBC=$sbc;
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$netIncome;
            DA=$da; Capex=$capex; WC=$wcInvestment; OtherNet=$otherNet; Borrow=$newDebt; Owner=$owner; PV=$periodPv;
            Cash=$operatingCash; Inventory=$inventory; ReceivablesPrepaid=$receivablesPrepaid; AP=$ap; Accrual=$accrual;
            ClosingWC=$nwc; PPE=$ppe; OtherAssets=$otherAssets; ROU=$rou; Lease=$lease; Debt=$debt; Book=$book; Assets=$assets; Funding=$funding
        })
        $previousSales=$sales
        $previousStructural=$structuralSales
    }
    $last=$records[9]
    $g=$P.Growth
    $R=$Rate
    if ($Scenario.Moat) { $R=$P.Return }
    if ($Rate -le $g -or $R -le $g) { throw 'Terminal inputs are outside the perpetuity domain.' }
    $terminalSales=$last.Sales*(1d+$g)
    $terminalEbit=$terminalSales*$last.Margin
    $terminalNopat=$terminalEbit*(1d-$P.Tax)
    $terminalInterest=$debt*$borrowingRate
    $terminalNI=($terminalEbit-$terminalInterest)*(1d-$P.Tax)
    $terminalNetInv=$g/$R*$terminalNopat
    $terminalOwner=$terminalNI-(1d-$L)*$terminalNetInv
    $terminal=$terminalOwner/($Rate-$g)
    $pvTerminal=$terminal/$denominator
    $unfloored=($pv+$pvTerminal+$excess)/$shares
    [pscustomobject]@{Rows=$records; R=$R; Reinvest=$g/$R; TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; Nopat=$terminalNopat; TerminalNI=$terminalNI; TerminalNetInv=$terminalNetInv; TerminalOwner=$terminalOwner; Terminal=$terminal; PvTerminal=$pvTerminal; PvExplicit=$pv; Excess=$excess; Raw=$unfloored; Value=(Get-Bounded 0d $unfloored)}
}

# E: gross recoveries and claims, conditional book values from the latest balance sheet stressed to failure.
$failurePeriod=5
$failureRecoveries=[ordered]@{Cash=0.100d;Receivables=0.080d;Inventory=0.520d;FixturesAndEquipment=0.260d;Brand=0.170d;Other=0.070d}
$failureClaims=[ordered]@{DIPAndFundedFacilities=0.500d;Vendors=0.350d;LeaseClaims=0.430d;EmployeesAndTax=0.210d;GiftCardsAndReturns=0.120d;ProfessionalAndWindDown=0.150d}
function Get-Failure([decimal]$Rate,[decimal]$AssetShift) {
    $surplus=$AssetShift
    foreach ($amount in $failureRecoveries.Values) { $surplus+=$amount }
    foreach ($amount in $failureClaims.Values) { $surplus-=$amount }
    $factor=1d
    for ($i=0;$i -lt $failurePeriod;$i++) { $factor*=1d+$Rate }
    $raw=$surplus/$factor/$shares
    [pscustomobject]@{Raw=$raw; Value=(Get-Bounded 0d $raw)}
}
function Get-Weighted($P,[decimal]$Rate,[bool]$NoBorrow,[bool]$Freeze) {
    $failure=Get-Failure $Rate $P.FailureAssets
    $weighted=0.01d*$failure.Value
    $values=[ordered]@{}
    foreach ($id in $cases.Keys) {
        $forecast=Invoke-Forecast $cases[$id] $P $Rate $NoBorrow $Freeze
        $values[$id]=$forecast
        $weighted += $forecast.Value*$cases[$id].Prob
    }
    $values.E=$failure
    [pscustomobject]@{Weighted=$weighted; Values=$values}
}

$r=$Treasury+$ERP
$totalProb=0.01d
foreach ($case in $cases.Values) { $totalProb += $case.Prob }
if ([decimal]::Round((100d/(1.10d*1.10d)),4) -ne 82.6446d -or (Blend 100d 140d 0.5d) -ne 120d -or $totalProb -ne 1d) {
    throw 'Known discount-factor, interpolation or probability check failed.'
}
$P=Get-Parameters '' 0d $Original.IsPresent
$base=Get-Weighted $P $r $false $false
$minus=Get-Weighted $P ($r-0.01d) $false $false
$plus=Get-Weighted $P ($r+0.01d) $false $false
$cashOnly=Get-Weighted $P $r $true $false
$freeze=Get-Weighted $P $r $false $true
function F([decimal]$Value,[int]$Places=3) { [decimal]::Round($Value,$Places).ToString([Globalization.CultureInfo]::InvariantCulture) }
"Discount rate $(F $r 6), weighted price $(F $base.Weighted 5), shares $shares, probability $totalProb"
"Latest operating invested-capital proxy $(F $latestInvestedCapital 6), opening funding debt share $(F ($latestDebt/$latestInvestedCapital)), FY26 Q4 sales $((Get-Q4).Sales -join '/'), Q4 normalized EBIT $(F (Get-Q4).EBIT 6)"
"Weighted sensitivities: $(F $minus.Weighted) | $(F $plus.Weighted) | $(F $cashOnly.Weighted) | $(F $freeze.Weighted)"
foreach ($id in $base.Values.Keys) {
    $v=$base.Values[$id]
    "$id | raw $(F $v.Raw) | value $(F $v.Value) | down $(F $minus.Values[$id].Value) | up $(F $plus.Values[$id].Value) | no borrowing $(F $cashOnly.Values[$id].Value) | no fade $(F $freeze.Values[$id].Value)"
    if ($id -eq 'E') { continue }
    "$id size check | P5 $(F $v.Rows[4].Sales) vs $($cases[$id].Size[0]) | P10 $(F $v.Rows[9].Sales) vs $($cases[$id].Size[1]) | final growth $(F ($v.Rows[9].Growth*100d))%"
    "$id terminal | $(@($v.R,$v.Reinvest,$v.PvExplicit,$v.PvTerminal,$v.Excess,$v.TerminalSales,$v.TerminalEBIT,$v.Nopat,$v.TerminalNetInv,$v.TerminalOwner,$v.Terminal) | ForEach-Object { F $_ })"
    if ($Detailed) {
        "$id P|AM|CN|ROW|Sales|Growth|Product|RegionOther|ChannelSGA|Central|SBC|EBIT|Margin|Tax|NI|DA|Capex|dWC|OtherInv|Borrow|Owner|PV|Inv|ARpre|AP|Accr|WCbal|PPE|OthAsset|ROU|Lease|Equity|Assets|Funding"
        foreach ($w in $v.Rows) {
            $items=@($w.Year,$w.Regions[0].Sales,$w.Regions[1].Sales,$w.Regions[2].Sales,$w.Sales,($w.Growth*100d),$w.Product,$w.OtherCogs,$w.ChannelSga,$w.Central,$w.SBC,$w.EBIT,($w.Margin*100d),$w.Tax,$w.NI,$w.DA,$w.Capex,$w.WC,$w.OtherNet,$w.Borrow,$w.Owner,$w.PV,$w.Inventory,$w.ReceivablesPrepaid,$w.AP,$w.Accrual,$w.ClosingWC,$w.PPE,$w.OtherAssets,$w.ROU,$w.Lease,$w.Book,$w.Assets,$w.Funding)
            ($items | ForEach-Object { F $_ }) -join '|'
        }
        "$id Segment details | P | region | doors | owned | digital | other | product | nonproduct | channel SG&A | segment EBIT"
        foreach ($w in $v.Rows) {
            for ($i=0;$i -lt 3;$i++) {
                $z=$w.Regions[$i]
                (@($w.Year,$i,$z.Stores,$z.Owned,$z.Digital,$z.Partner,$z.Product,$z.OtherCost,$z.ChannelSga,$z.SegmentEBIT) | ForEach-Object { F $_ }) -join '|'
            }
        }
    }
}
if ($Rank) {
    $rankings = foreach ($name in $ranges.Keys) {
        $range=$ranges[$name]
        $low=Get-Weighted (Get-Parameters $name $range[0] $Original.IsPresent) $r $false $false
        $high=Get-Weighted (Get-Parameters $name $range[1] $Original.IsPresent) $r $false $false
        [pscustomobject]@{ Name=$name; Low=$range[0]; High=$range[1]; AtLow=$low.Weighted; AtHigh=$high.Weighted; Spread=[math]::Abs($high.Weighted-$low.Weighted) }
    }
    'Assumption | Low | High | Value at low | Value at high | Spread'
    foreach ($item in ($rankings | Sort-Object Spread -Descending)) {
        "$($item.Name) | $($item.Low) | $($item.High) | $(F $item.AtLow) | $(F $item.AtHigh) | $(F $item.Spread)"
    }
}

