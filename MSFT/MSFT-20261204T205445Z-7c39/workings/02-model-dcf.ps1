$ErrorActionPreference = 'Stop'
# USD billions, except millions of users/units and USD per user.
# Published Dec 3 Treasury par yield and Dec 1 Damodaran adjusted-payout premium.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]7.446194552
$valuationDate = [datetime]'2026-12-04'
$preFadeYear = 7
$base = @{
    Growth = [decimal]0.030; ReturnPremium = [decimal]0.035
    UsageScale = [decimal]1.00; WorkplaceYield = [decimal]0.965
    FleetCashCost = [decimal]1.00; CapitalIntensity = [decimal]1.00
    EquipmentLife = [decimal]4.7; BuildScale = [decimal]1.00
    TaxEnd = [decimal]0.210; DebtCoupon = [decimal]0.052
    DeferredBilling = [decimal]1.00; PrivateStake = [decimal]110
}
# Ranges and pre-search tests are documented in 02-model-evidence.md.
$ranges = [ordered]@{
    Growth = @(0.020,0.038); ReturnPremium = @(0.015,0.055)
    UsageScale = @(0.75,1.22); WorkplaceYield = @(0.78,1.16)
    FleetCashCost = @(0.80,1.22); CapitalIntensity = @(0.65,1.45)
    EquipmentLife = @(3.5,6.0); BuildScale = @(0.90,1.18)
    TaxEnd = @(0.185,0.245); DebtCoupon = @(0.045,0.065)
    DeferredBilling = @(0.80,1.12); PrivateStake = @(45,175)
}
# FY27 Q2 through FY28 Q2. First row is fitted to company Q2 segment and total guidance.
# Azure | workplace cloud | consumer cloud | licensing | industry | support | ads | Xbox | Windows/devices.
$quarters = @(
    @(36.7,26.1,2.7,7.7,5.1,2.10,6.85,6.55,2.75),
    @(40.5,27.7,2.9,7.8,5.4,2.15,7.0,4.8,2.7),
    @(44.0,29.3,3.0,8.6,5.7,2.20,7.1,5.0,2.8),
    @(47.5,30.2,3.1,8.6,5.9,2.25,7.4,5.5,3.0),
    @(50.5,31.5,3.2,8.5,6.0,2.30,7.8,6.8,3.1)
)
$quarterCapex = @(51,54,56,55,54)
$quarterCoreDep = @(13,15,17,19,21)
$quarterAuthExitCosts = [decimal]0.55
$q2NormalizedOperatingIncome = [decimal]45.20 + $quarterAuthExitCosts
$q2FinanceLeaseAdds = [decimal]8.0
$q2FinanceLeasePrincipal = [decimal]1.15
$plannedLeaseRate = [decimal]0.046
$initialTax = [decimal]0.194
$stubInterest = [decimal]1.25
$octBuyback = [decimal]3
$stubTradeBalanceInvestment = [decimal]2
$stubSupplierInvestment = [decimal]5
$stubOtherInvestment = [decimal]0.35
$nextDeclaredDividend = [decimal]7.279
$openingCashReserve = [decimal]12
$reportedLiquidity = [decimal]64.509
$restrictedCurrent = [decimal]4
$netBondProceeds = [decimal]24.877
$quotedPortfolio = [decimal]2
$taxClaimReserve = [decimal]10
$sepBondCarrying = [decimal]35.481
$sepLeaseDebt = [decimal]70.973
$sepPPE = [decimal]346.844
$sepGoodwill = [decimal]119.646
$sepIntangibles = [decimal]17.751
$sepSupplier = [decimal]48.3
$sepOtherNOA = [decimal]40.697
$sepReceivables = [decimal]62.084
$sepInventory = [decimal]1.835
$sepOtherCA = [decimal]22.009
$sepPayable = [decimal]42.625
$sepAccrued = [decimal]18.597
$sepUnearned = [decimal]69.563
$sepEquipmentFraction = [decimal]0.39
$usableTaxCarryforward = @(0.25,0.20,0.15,0.10,0,0,0,0,0,0)
$supplierBalance = @(62,72,69,63,56,50,46,44,45,46)
# Workload or activity indexes start at 100. Price is realized revenue per index point.
# Vector: Core volume, core yield, training volume, training yield, inference volume, inference yield,
# workplace seats, base ARPU, premium seats, premium ARPU, billable workflow usage (USD bn at normalized mix),
# consumer subs, ARPU, license units, fee, industry units, fee, support units, fee,
# ad events, yield, Xbox users, annual spend, PC units, OEM attach, fee, hardware.
$drivers5 = @{
 A=@(239,0.857,230,0.170,330,0.270,580,234,120,300,27,132,134,105,0.345,130,270,130,0.096,171,0.235,140,201,260,0.78,61,4)
 B=@(210,0.800,205,0.132,260,0.198,560,230,108,295,24,128,129,98,0.335,118,252,115,0.091,151,0.227,135,192,255,0.78,59,3.8)
 C=@(239,0.857,230,0.170,330,0.270,500,218,40,250,6,122,126,98,0.330,115,248,110,0.088,145,0.218,132,184,253,0.77,59,3.6)
 D=@(195,0.770,175,0.118,210,0.163,470,216,30,230,6,118,125,95,0.325,112,242,108,0.087,143,0.214,130,180,250,0.76,58,3.4)
}
$drivers10 = @{
 A=@(434,0.750,380,0.150,1085,0.200,740,285,375,310,33,172,161,104,0.365,185,313,172,0.115,270,0.254,165,239,300,0.76,67,6)
 B=@(324,0.710,335,0.106,550,0.135,720,270,300,294,17,155,143,101,0.345,156,290,150,0.102,219,0.243,157,215,290,0.75,65,5)
 C=@(395,0.752,329,0.145,876,0.200,450,290,110,270,10,144,142,97,0.335,140,279,135,0.101,203,0.231,150,210,285,0.74,63,4.5)
 D=@(278,0.665,260,0.100,414,0.118,400,268,70,255,5,140,140,94,0.325,133,270,128,0.097,195,0.226,146,206,280,0.73,62,4.2)
}
# Forecast step progresses from P1 to P5, P5 to P9, then P10. P9 is derived from P10 and final driver growth.
$firstInterval = @(0,0.25,0.48,0.73,1)
$secondInterval = @(0.23,0.49,0.75,1)
$finalDriverGrowth = @(0.061,-0.016,0.080,-0.045,0.105,-0.059,0.016,0.026,0.040,0.000,0.035,0.035,0.020,-0.012,0.034,0.030,0.014,0.030,0.014,0.046,-0.003,0.015,0.027,0.013,-0.003,0.010,0.030)
# Case cost bands for end margins: core DC cost; model/training and inference cash cost;
# workplace delivery; royalty and compute for paid premium; R&D, sales and G&A for Agents and Infra.
$earlyCosts = @(0.185,0.425,0.385,0.106,0.420,0.089,0.052,0.014)
$midCosts = @{
 A=@(0.170,0.390,0.335,0.100,0.350,0.091,0.051,0.014)
 B=@(0.194,0.480,0.445,0.101,0.365,0.083,0.050,0.014)
 C=@(0.172,0.397,0.345,0.105,0.394,0.087,0.052,0.014)
 D=@(0.213,0.530,0.492,0.110,0.432,0.080,0.051,0.015)
}
$endCosts = @{
 A=@(0.158,0.345,0.305,0.095,0.310,0.083,0.047,0.012)
 B=@(0.198,0.505,0.455,0.098,0.325,0.075,0.047,0.012)
 C=@(0.165,0.365,0.325,0.103,0.395,0.080,0.050,0.013)
 D=@(0.217,0.550,0.500,0.110,0.430,0.075,0.050,0.014)
}
# Capacity floor measured gross, including leased additions, net of any cash/ROU accounting duplicates.
$commitments = @{
 A=@(0,218,213,192,166,145,135,120,0,0)
 B=@(0,205,188,163,135,115,95,0,0,0)
 C=@(0,214,207,183,154,135,116,0,0,0)
 D=@(0,188,167,144,120,105,90,0,0,0)
}
$incrementalAzureCapital = @{A=1.22; B=1.03; C=1.19; D=0.97}
$benchmarkReturn = @{A=0.140; B=0.127; C=0.135; D=0.117}
$probabilities = [ordered]@{A=[decimal]0.45; B=[decimal]0.30; C=[decimal]0.15; D=[decimal]0.09; E=[decimal]0.01}
$distressRecovery = [decimal]150
$distressClaims = [decimal]185

function Total($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}

function Move-Between([decimal]$from, [decimal]$to, [decimal]$weight) {
    $from + ($to - $from) * $weight
}

function Forecast-Driver($start, $p5, $p10, $index, $year) {
    if ($year -le 5) {
        return (Move-Between $start $p5 $firstInterval[$year - 1])
    }
    if ($year -eq 10) { return [decimal]$p10 }
    $p9 = [decimal]$p10 / (1 + [decimal]$finalDriverGrowth[$index])
    Move-Between $p5 $p9 $secondInterval[$year - 6]
}

function Annual-PeriodOne {
    $daysBefore = ($valuationDate - [datetime]'2026-09-30').Days
    $seasonShare = [decimal]$daysBefore / [decimal]92
    $weights = @((1-$seasonShare),1,1,1,$seasonShare)
    $product = foreach ($i in 0..8) {
        [decimal]$v = 0
        foreach ($j in 0..4) { $v += [decimal]$quarters[$j][$i] * [decimal]$weights[$j] }
        $v
    }
    [decimal]$capex = 0
    [decimal]$dep = 0
    foreach ($j in 0..4) {
        $capex += [decimal]$quarterCapex[$j] * [decimal]$weights[$j]
        $dep += [decimal]$quarterCoreDep[$j] * [decimal]$weights[$j]
    }
    [pscustomobject]@{Products=$product; Stub=$seasonShare; Capex=$capex; Dep=$dep}
}

function Get-Opening($p, $o) {
    [decimal]$nwc = $sepReceivables + $sepInventory + $sepOtherCA + $openingCashReserve - $sepPayable - $sepAccrued - $sepUnearned
    $reportedDebt = $sepBondCarrying + $sepLeaseDebt
    $sepCapital = $sepPPE + $sepGoodwill + $sepIntangibles + $sepSupplier + $sepOtherNOA + $nwc
    $newLeaseDebt = ($q2FinanceLeaseAdds - $q2FinanceLeasePrincipal) * $p.Stub
    $stubCapex = [decimal]$quarterCapex[0] * $p.Stub
    $stubDep = [decimal]$quarterCoreDep[0] * $p.Stub
    $stubNetIncome = ($q2NormalizedOperatingIncome - $stubInterest) * (1 - $initialTax) * $p.Stub
    $stubCash = $stubNetIncome + $stubDep - $stubCapex - $stubTradeBalanceInvestment - $stubSupplierInvestment - $stubOtherInvestment + $newLeaseDebt
    $unrestricted = $reportedLiquidity - $restrictedCurrent + $netBondProceeds + $stubCash - $octBuyback - $nextDeclaredDividend
    $openingPPE = $sepPPE + $stubCapex - $stubDep
    [pscustomobject]@{
        CapitalSep=$sepCapital; ReportedDebt=$reportedDebt; L=$reportedDebt/$sepCapital
        Debt=$reportedDebt+$netBondProceeds+$newLeaseDebt; PPE=$openingPPE
        Equipment=$openingPPE*$sepEquipmentFraction; Structures=$openingPPE*(1-$sepEquipmentFraction)
        Intangibles=$sepIntangibles+$stubOtherInvestment; Goodwill=$sepGoodwill
        Supplier=$sepSupplier+$stubSupplierInvestment; OtherNOA=$sepOtherNOA
        NWC=$nwc+$stubTradeBalanceInvestment
        ExcessCash=$unrestricted-$openingCashReserve; GrossExcess=$unrestricted-$openingCashReserve+$quotedPortfolio+[decimal]$o.PrivateStake
        Excess=$unrestricted-$openingCashReserve+$quotedPortfolio+[decimal]$o.PrivateStake-$taxClaimReserve
        StubCash=$stubCash; StubNetIncome=$stubNetIncome; NewLeaseDebt=$newLeaseDebt; Unrestricted=$unrestricted
    }
}

function Get-Rates($id, $year) {
    $result = foreach ($i in 0..7) {
        if ($year -le 5) { Move-Between $earlyCosts[$i] $midCosts[$id][$i] $firstInterval[$year - 1] }
        else { Move-Between $midCosts[$id][$i] $endCosts[$id][$i] ([decimal]($year-5)/5) }
    }
    ,$result
}

function Model-Case($id, $options, [decimal]$rate, [bool]$borrow=$true, [bool]$holdRatios=$false) {
    if ($id -eq 'E') {
        $raw = ($distressRecovery - $distressClaims) / $shares
        return [pscustomobject]@{ID='E'; Value=[decimal]0; Raw=$raw; Years=@(); TV=[decimal]0; TVPV=[decimal]0}
    }
    $first = Annual-PeriodOne
    $open = Get-Opening $first $options
    $lastDebt = $open.Debt
    $lastPPE = $open.PPE
    $lastEq = $open.Equipment
    $lastBuilding = $open.Structures
    $lastNWC = $open.NWC
    $lastIntangibles = $open.Intangibles
    $lastSupplier = $open.Supplier
    $lastRevenue = $null
    $lastAzure = $null
    $openingCapital = $open.PPE + $open.Goodwill + $open.Intangibles + $open.Supplier + $open.OtherNOA + $open.NWC
    $lastOwnerCapital = $openingCapital - $open.Debt
    $R = [decimal]$benchmarkReturn[$id] + [decimal]$options.ReturnPremium - [decimal]0.035
    $borrowShare = if ($borrow) { $open.L } else { [decimal]0 }
    $discount = [decimal]1
    [decimal]$cumPV = 0
    $start = @(
        100,($first.Products[0]*[decimal]0.61/100),100,($first.Products[0]*[decimal]0.15/100),
        100,($first.Products[0]*[decimal]0.24/100),488,(($first.Products[1]*1000-52*260-[decimal]3.8*1000)/488),
        52,260,3.8,99,($first.Products[2]*1000/99),100,($first.Products[3]/100),
        100,($first.Products[4]*10),100,($first.Products[5]/100),100,($first.Products[6]/100),
        120,($first.Products[7]*1000/120),227,0.78,48,( $first.Products[8]-[decimal]227*[decimal]0.78*[decimal]48/1000 )
    )
    $rows = for ($year = 1; $year -le 10; $year++) {
        $v = foreach ($i in 0..26) { Forecast-Driver $start[$i] $drivers5[$id][$i] $drivers10[$id][$i] $i $year }
        $weight = [decimal]($year-1)/9
        $usageScale = Move-Between 1 $options.UsageScale $weight
        $workplaceYield = Move-Between 1 $options.WorkplaceYield $weight
        $core = $v[0]*$v[1]*$usageScale
        $training = $v[2]*$v[3]*$usageScale
        $inference = $v[4]*$v[5]*$usageScale
        $azure = $core+$training+$inference
        $baseWork = $v[6]*$v[7]/1000*$workplaceYield
        $premium = ($v[8]*$v[9]/1000+$v[10])*$workplaceYield
        $commercial = $baseWork+$premium
        $consumer = $v[11]*$v[12]/1000
        $licensing = $v[13]*$v[14]
        $industry = $v[15]*$v[16]/1000
        $support = $v[17]*$v[18]
        $ads = $v[19]*$v[20]
        $xbox = $v[21]*$v[22]/1000
        $pcVolumes = if ($year -eq 2) { [decimal]210 } else { $v[23] }
        $windows = $pcVolumes*$v[24]*$v[25]/1000+$v[26]
        $infra = $azure+$commercial+$consumer+$licensing+$industry+$support
        $devices = $ads+$xbox+$windows
        $sales = $infra+$devices
        $growth = if ($null -ne $lastRevenue) { $sales/$lastRevenue-1 } else { $null }
        $cost = Get-Rates $id $year
        $equipmentMix = Move-Between 0.73 0.57 $weight
        $eqRate = [decimal]1.45/[decimal]$options.EquipmentLife
        $structureRate = [decimal]0.061
        $depreciationOnOpening = $lastEq*$eqRate+$lastBuilding*$structureRate
        # Approximate in-service timing. Only a small portion of gross additions gets first-year D&A.
        $depreciationPerAddition = ($equipmentMix*$eqRate+(1-$equipmentMix)*$structureRate)*[decimal]0.16
        if ($year -eq 1) {
            $capex = $first.Capex*[decimal]$options.BuildScale
        } else {
            $increment = ($azure-$lastAzure)*[decimal]$incrementalAzureCapital[$id]*[decimal]$options.CapitalIntensity
            $increment += (($sales-$azure)-($lastRevenue-$lastAzure))*[decimal]0.23
            $replacementAndGrowth = ($depreciationOnOpening+$increment)/(1-$depreciationPerAddition)
            $capex = [math]::Max([decimal]$replacementAndGrowth, [decimal]$commitments[$id][$year-1]*[decimal]$options.BuildScale)
        }
        if ($year -ge 8) {
            # Prepare the fleet and capital base for continued replacement and growth.
            $matureInvestment = [decimal]$options.Growth / $R * $prevEBIT / $lastRevenue * $sales * (1-[decimal]$options.TaxEnd)
            $amortLessPurchases = $lastIntangibles*[decimal]0.19 - $sales*[decimal]0.0045
            $matureGross = ($depreciationOnOpening+$matureInvestment+$amortLessPurchases-$lastNWC*$growth)/(1-$depreciationPerAddition)
            $capex = Move-Between $capex $matureGross ([decimal]($year-7)*[decimal]0.29)
        }
        $equipmentDep = ($lastEq+$capex*$equipmentMix*[decimal]0.16)*$eqRate
        $structureDep = ($lastBuilding+$capex*(1-$equipmentMix)*[decimal]0.16)*$structureRate
        $coreDep = $equipmentDep+$structureDep
        $intangibleAmort = $lastIntangibles*[decimal]0.19
        $da = $coreDep+$intangibleAmort
        # Positive outflows. Receivables and vendor payables track activity. Capex payable is reflected here.
        $supplier = [decimal]$supplierBalance[$year-1]+($azure-[decimal]175)*[decimal]0.015
        $intangibleSpend = $sales*[decimal]0.0045
        $other = $intangibleSpend+$supplier-$lastSupplier
        $receivables = $sales*(Move-Between 0.175 0.155 $weight)
        $inventory = ($xbox+$windows)*[decimal]0.060
        $otherCurrent = $sales*[decimal]0.054
        $vendorPayables = $sales*[decimal]0.049+$capex*[decimal]0.135
        $accrued = $sales*[decimal]0.055
        $deferred = ($commercial*[decimal]0.46+$azure*[decimal]0.040+$licensing*[decimal]0.15+$industry*[decimal]0.16)*[decimal]$options.DeferredBilling
        $minCash = $openingCashReserve+[decimal]0.02*($sales-(Total $first.Products))
        $nwc = $receivables+$inventory+$otherCurrent+$minCash-$vendorPayables-$accrued-$deferred
        $dNWC = $nwc-$lastNWC
        $aiVariable = ($training*$cost[1]+$inference*$cost[2])*[decimal]$options.FleetCashCost
        $commercialVariable = $baseWork*$cost[3]+$premium*$cost[4]
        $infraCashCOGS = $core*$cost[0]+$aiVariable+$commercialVariable+$consumer*[decimal]0.145+$licensing*[decimal]0.105+$industry*[decimal]0.241+$support*[decimal]0.552
        $deviceCashCOGS = $ads*[decimal]0.333+$xbox*[decimal]0.427+$windows*[decimal]0.411
        $infraOpex = $infra*($cost[5]+$cost[6]+$cost[7])
        $deviceOpex = $devices*(Move-Between 0.247 0.225 $weight)
        $infraDAShare = Move-Between 0.90 0.94 $weight
        $infraEBIT = $infra-$infraCashCOGS-$infraOpex-$da*$infraDAShare
        $deviceEBIT = $devices-$deviceCashCOGS-$deviceOpex-$da*(1-$infraDAShare)
        $ebit = $infraEBIT+$deviceEBIT
        if ($holdRatios -and $year -gt $preFadeYear) {
            $capex = $freeze.Capex/$freeze.Sales*$sales
            $da = $freeze.DA/$freeze.Sales*$sales
            $equipmentDep = ($da-$intangibleAmort)*$equipmentMix
            $structureDep = $da-$intangibleAmort-$equipmentDep
            $nwc = $freeze.NWC/$freeze.Sales*$sales
            $dNWC = $nwc-$lastNWC
            $infraEBIT = $freeze.InfraEBIT/$freeze.Sales*$sales
            $deviceEBIT = $freeze.DeviceEBIT/$freeze.Sales*$sales
            $ebit = $infraEBIT+$deviceEBIT
        }
        $pp = $lastPPE+$capex-$equipmentDep-$structureDep
        $lastEq += $capex*$equipmentMix-$equipmentDep
        $lastBuilding += $capex*(1-$equipmentMix)-$structureDep
        $intangible = $lastIntangibles+$intangibleSpend-$intangibleAmort
        $netInvestment = $capex-$da+$dNWC+$other
        $netBorrow = $borrowShare*$netInvestment
        $coupon = Move-Between $plannedLeaseRate $options.DebtCoupon ([decimal]($year-1)/5)
        if ($year -ge 6) { $coupon = [decimal]$options.DebtCoupon }
        $interest = $lastDebt*$coupon
        $tax = if ($year -le 3) { $initialTax + [decimal]0.002*($year-1) } else {
            Move-Between 0.198 $options.TaxEnd ([decimal]($year-3)/7)
        }
        $taxExpense = ($ebit-$interest)*$tax-[decimal]$usableTaxCarryforward[$year-1]
        $ni = $ebit-$interest-$taxExpense
        $ownerCF = $ni-$netInvestment+$netBorrow
        $discount *= 1+$rate
        $pv = $ownerCF/$discount
        $cumPV += $pv
        $debt = $lastDebt+$netBorrow
        $ownerCapital = $lastOwnerCapital+$ni-$ownerCF
        $assets = $pp+$nwc+$intangible+$open.Goodwill+$supplier+$open.OtherNOA
        $check = $assets-$debt-$ownerCapital
        if ([math]::Abs($check) -gt [decimal]0.0000001) { throw "Balance sheet failed: $id, $year, $check" }
        if ([math]::Abs($pp-$lastEq-$lastBuilding) -gt [decimal]0.0000001) { throw "Fixed assets failed: $id, $year" }
        $row = [pscustomobject]@{
            ID=$id; Year=$year; Core=$core; Training=$training; Inference=$inference
            Azure=$azure; BaseWork=$baseWork; Premium=$premium; Workplace=$commercial
            Consumer=$consumer; License=$licensing; Industry=$industry; Support=$support
            Ads=$ads; Xbox=$xbox; Windows=$windows; Infra=$infra; Devices=$devices
            Sales=$sales; Growth=$growth; InfraEBIT=$infraEBIT; DeviceEBIT=$deviceEBIT
            EBIT=$ebit; Margin=$ebit/$sales; CashCOGS=$infraCashCOGS+$deviceCashCOGS
            Opex=$infraOpex+$deviceOpex; Interest=$interest; CashTax=$taxExpense; TaxRate=$tax; NI=$ni
            DA=$da; Capex=$capex; DWC=$dNWC; Other=$other; Reinvestment=$netInvestment
            Borrow=$netBorrow; OwnerCF=$ownerCF; Discount=$discount; PV=$pv
            PPE=$pp; PPEShort=$lastEq; PPELong=$lastBuilding; NWC=$nwc; Supplier=$supplier
            Receivables=$receivables; Payables=$vendorPayables; Deferred=$deferred
            Intangibles=$intangible; Goodwill=$open.Goodwill; OtherNOA=$open.OtherNOA
            NetOperatingAssets=$assets; Debt=$debt; Equity=$ownerCapital; Check=$check
        }
        if ($year -eq $preFadeYear) { $freeze = $row }
        $row
        $lastPPE=$pp; $lastNWC=$nwc; $lastIntangibles=$intangible; $lastSupplier=$supplier
        $prevEBIT=$ebit; $lastDebt=$debt; $lastOwnerCapital=$ownerCapital; $lastRevenue=$sales; $lastAzure=$azure
    }
    $g = [decimal]$options.Growth

    $last = $rows[-1]
    $termEBIT = $last.EBIT*(1+$g)
    $termNOPAT = $termEBIT*(1-$last.TaxRate)
    $termNI = ($termEBIT-$last.Debt*$last.Interest/$rows[-2].Debt)*(1-$last.TaxRate)
    $termInvestment = $g/$R*$termNOPAT
    $termOwnerCF = $termNI-$termInvestment+$borrowShare*$termInvestment
    $tv = $termOwnerCF/($rate-$g)
    $tvPV = $tv/$discount
    $raw = ($cumPV+$tvPV+$open.Excess)/$shares
    [pscustomobject]@{
        ID=$id; Value=[math]::Max([decimal]0,[decimal]$raw); Raw=$raw; Years=$rows; PVExplicit=$cumPV
        TV=$tv; TVPV=$tvPV; R=$R; ReinvestmentRate=$g/$R; TerminalEBIT=$termEBIT
        TerminalNOPAT=$termNOPAT; TerminalNI=$termNI; TerminalInvestment=$termInvestment
        TerminalCF=$termOwnerCF; TerminalBorrow=$borrowShare*$termInvestment
        Excess=$open.Excess; Opening=$open; OpeningCapital=$openingCapital
    }
}

function Run-Weighted($o, [decimal]$rate) {
    $results = foreach ($id in $probabilities.Keys) { Model-Case $id $o $rate }
    [decimal]$weighted=0
    foreach ($result in $results) { $weighted += $result.Value*$probabilities[$result.ID] }
    [pscustomobject]@{Weighted=$weighted; Cases=$results}
}

if ([math]::Abs(([decimal]121 / ([decimal]1.1 * [decimal]1.1)) - [decimal]100) -gt [decimal]0.000000001) { throw 'Decimal check failed' }
if ((Total $probabilities.Values) -ne 1) { throw 'Probability check failed' }
$r = $treasury+$erp
$run = Run-Weighted $base $r
$opening = $run.Cases[0].Opening
$opening | Format-List | Out-String | Write-Output
Write-Output ('Discount {0:P2}. Weighted value {1:F4}.' -f $r,$run.Weighted)
$run.Cases | Select-Object ID,Value,Raw,PVExplicit,TV,TVPV,R,ReinvestmentRate,TerminalEBIT,TerminalNOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalCF,Excess,OpeningCapital | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$forecast = $run.Cases | ForEach-Object { $_.Years }
$forecast | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$histNOPAT = [decimal]155.237 * (1-[decimal]0.19)
$histReturn = $histNOPAT / (([decimal]451.336+[decimal]347.079)/2)
Write-Output ('FY2026 NOPAT/average selected assets: {0:P2}. Incremental FY26 proxy: {1:P2}.' -f $histReturn, (([decimal]155.237-[decimal]128.528)*(1-[decimal]0.19)/([decimal]451.336-[decimal]347.079)))
$run.Cases | Select-Object ID,Value,Raw,PVExplicit,TVPV,R,ReinvestmentRate,TerminalNOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalCF | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
$sens = foreach ($case in $run.Cases) {
    [pscustomobject]@{
        ID=$case.ID
        Minus100=(Model-Case $case.ID $base ($r-[decimal]0.01)).Value
        Plus100=(Model-Case $case.ID $base ($r+[decimal]0.01)).Value
        NoBorrow=(Model-Case $case.ID $base $r $false).Value
        Freeze=(Model-Case $case.ID $base $r $true $true).Value
    }
}
$sens | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$sens | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
$sweep = foreach ($key in $ranges.Keys) {
    $low = $base.Clone(); $low[$key]=[decimal]$ranges[$key][0]
    $high = $base.Clone(); $high[$key]=[decimal]$ranges[$key][1]
    $lower = (Run-Weighted $low $r).Weighted
    $upper = (Run-Weighted $high $r).Weighted
    [pscustomobject]@{ID=$key; Low=$low[$key]; High=$high[$key]; ValueLow=$lower; ValueHigh=$upper; Swing=[math]::Abs($upper-$lower)}
}
$sweep | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-tests.csv')
$sweep | Sort-Object Swing -Descending | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
$forecast = $run.Cases | ForEach-Object { $_.Years }
$forecast | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$forecast | Select-Object ID,Year,Azure,Workplace,Infra,Devices,Sales,Margin,NI,DA,Capex,DWC,Other,Borrow,OwnerCF,PV | Format-Table -AutoSize | Out-String -Width 240 | Write-Output






