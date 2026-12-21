param([switch]$Export, [switch]$Screen, [switch]$Initial, [hashtable]$Override = @{})

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$shares = [decimal]193.902983
$ttmSales = [decimal]93468
$inputs = @{
    SoySpread = [decimal]104; SoftSpread = [decimal]144; GrainBasis = [decimal]19
    FuelSpread = [decimal]13; RoutingLoss = [decimal]8; IndustrialSavings = [decimal]130
    WC = [decimal]0.149; OpeningRelease = [decimal]2800; Capex = [decimal]1
    Tax = [decimal]0.25; Interest = [decimal]0.049; Growth = [decimal]0.025
    ReturnPremium = [decimal]0.015; Volume = [decimal]1; OilPrice = [decimal]1
}
if ($Initial) {
    $inputs.GrainBasis = [decimal]20
}
foreach ($key in $Override.Keys) {
    if (!$inputs.ContainsKey($key)) { throw "Unknown input $key" }
    $inputs[$key] = [decimal]$Override[$key]
}

$plans = [ordered]@{
    A = @{ Name = 'Balanced Crush'; P = 0.55; Soy = @(47,48,46,48.5,50.4,51.2); Soft = @(14,14.1,13.7,14.2,14.6,14.8); Grain = @(98,100,96,102,107,109); Sales = @(96000,97400,74024,103000,115100,118000); Capex = @(1580,1475,1180,1310,1500,1570); WC = 0; Fuel = 0; Route = 0; Moat = 1 }
    B = @{ Name = 'Mandates Pull Oil'; P = 0.20; Soy = @(47,50,48,52.5,57.5,59.0); Soft = @(14,14.6,14.2,15.5,17.5,18.0); Grain = @(98,102,98,106,112,114); Sales = @(96500,105300,80028,112000,134500,138000); Capex = @(1690,1820,1470,1790,1870,1950); WC = 0.008; Fuel = 1; Route = 0; Moat = 1 }
    C = @{ Name = 'Feedstocks Displace Oil'; P = 0.15; Soy = @(47,47.5,45,46.5,47.3,48.0); Soft = @(14,13.8,13.3,13.4,12.9,13.0); Grain = @(98,99,94,98,101,102); Sales = @(95000,93400,70984,96000,102500,105000); Capex = @(1450,1250,900,1110,1290,1310); WC = -0.006; Fuel = -1; Route = 0; Moat = 1 }
    D = @{ Name = 'Routing Advantage Fails'; P = 0.09; Soy = @(47,46.5,44,44.5,44.4,45.0); Soft = @(14,13.5,12.8,11.8,10.2,10.0); Grain = @(98,96,90,94,96,97); Sales = @(94700,91000,69160,94000,104300,107000); Capex = @(1480,1300,980,1140,1190,1210); WC = 0.006; Fuel = 0; Route = 1; Moat = 0 }
    E = @{ Name = 'Liquidity Restructuring'; P = 0.01 }
}
$knotYears = @(1,2,3,5,9,10)
$remaining = [decimal]15 / 92
$nextFY = [decimal]350 / 365
$elapsedQ4 = [decimal]77 / 92
$filedDebt = [decimal]16746
$inventoryFacility = [decimal]252
$debtQ3 = $filedDebt - $inventoryFacility
$opCashQ3 = [decimal]500
$cashQ3 = [decimal]524
$portableDeposits = [decimal]145
$excess = $cashQ3 - $opCashQ3 + $portableDeposits
$minorityBook = [decimal](1506 + 78)
$accruedDividendsQ3 = [decimal]277
$dividendPaid = [decimal]192.143784 * [decimal]0.72
$q3Inventory = [decimal]16624
$q3TradeAR = [decimal]4137
$q3OpOtherCurrent = [decimal](7171 - 145)
$q3TradeAP = [decimal]5576
$q3OpCurrentLiab = [decimal](5311 - 277)
$q3WC = $opCashQ3 + $q3Inventory + $q3TradeAR + $q3OpOtherCurrent - $q3TradeAP - $q3OpCurrentLiab - $inventoryFacility
$q3PPE = [decimal](11942 + 278)
$q3OtherAssets = [decimal](3366 + 1616 + 1340 + 825 + 1080)
$q3OtherLiab = [decimal](480 + 1048 + 920 + 1429)
$heldForSale = [decimal](753 - 266)
$q3Capital = $q3WC + $q3PPE + $q3OtherAssets - $q3OtherLiab + $heldForSale
$L = $debtQ3 / $q3Capital
if ($q3Capital -ne ($debtQ3 + 17802 + 78 + $accruedDividendsQ3 - $excess)) { throw 'Opening filing reconciliation failed' }

$q4 = @{
    SoyRev = [decimal]11750; SoftRev = [decimal]4320; TropicalRev = [decimal]1290; GrainRev = [decimal]6850; CorpRev = [decimal]1
    SoyEbit = [decimal]640; SoftEbit = [decimal]330; TropicalEbit = [decimal]45; GrainEbit = [decimal]140; CorpEbit = [decimal]-125
    SoyCrush = [decimal]12.1; SoftCrush = [decimal]3.61; GrainVolume = [decimal]24.2
    DA = [decimal]233; Capex = [decimal]517; Other = [decimal]25; Interest = [decimal]177; NciIncome = [decimal]30
    Fixed = [decimal]690; Variable = [decimal]290; SGA = [decimal]570
}
$q4Ebit = $q4.SoyEbit + $q4.SoftEbit + $q4.TropicalEbit + $q4.GrainEbit + $q4.CorpEbit
$q4NI = ($q4Ebit - $q4.Interest) * [decimal]0.76 - $q4.NciIncome
$startPPE = $q3PPE + ($q4.Capex - $q4.DA) * $elapsedQ4
$startOtherAssets = $q3OtherAssets + $q4.Other * $elapsedQ4

function Get-Opening([decimal]$Release) {
    $q4Inv = $q4.Capex - $q4.DA + $q4.Other - $Release
    $capital = $q3Capital + $q4Inv * $elapsedQ4
    # Use the operating cash generated before valuation to retire short-term seasonal debt.
    $sweep = ($q4NI - $q4Inv) * $elapsedQ4 - $dividendPaid
    $debt = $debtQ3 - $sweep
    $common = $capital - $debt - $minorityBook
    if ([math]::Abs($common - ($q3Capital - $debtQ3 - $minorityBook + $q4NI*$elapsedQ4 - $dividendPaid)) -gt [decimal]0.000001) { throw 'Valuation-date roll-forward failed' }
    [pscustomobject]@{ WC=$q3WC-$Release*$elapsedQ4; Capital=$capital; Debt=$debt; Common=$common; Q4Investment=$q4Inv; Sweep=$sweep }
}

$ranges = [ordered]@{
    SoySpread = @(90,116); SoftSpread = @(125,158); GrainBasis = @(16,23); FuelSpread = @(7,22)
    RoutingLoss = @(4,13); IndustrialSavings = @(65,220); WC = @(0.125,0.176); OpeningRelease = @(1500,3700)
    Capex = @(0.84,1.2); Tax = @(0.22,0.28); Interest = @(0.042,0.057); Growth = @(0.018,0.032)
    ReturnPremium = @(0.005,0.025); Volume = @(0.97,1.04); OilPrice = @(0.95,1.07)
}

function Between-Knots($Values, [int]$Year) {
    for ($k = 1; $k -lt $knotYears.Count; $k++) {
        if ($Year -le $knotYears[$k]) {
            $left = [decimal]$Values[$k-1]
            $fraction = [decimal]($Year - $knotYears[$k-1]) / ($knotYears[$k] - $knotYears[$k-1])
            return $left + ([decimal]$Values[$k] - $left) * $fraction
        }
    }
    throw "No knot for $Year"
}

function New-Segment([decimal]$Sales, [decimal]$GrossSpread, [decimal]$Fixed, [decimal]$Variable, [decimal]$SGA, [decimal]$DA) {
    [pscustomobject]@{
        Sales = $Sales; Raw = $Sales - $GrossSpread; Fixed = $Fixed; Variable = $Variable
        SGA = $SGA; DA = $DA; Ebit = $GrossSpread - $Fixed - $Variable - $SGA - $DA
    }
}

function Sales-Basket([decimal]$Soy, [decimal]$Soft, [decimal]$Grain, [decimal]$TropicalIndex, [decimal]$Fuel) {
    # External-equivalent oil and meal yields. Internal refining is represented by an incremental upgrade.
    $soyOil = [decimal]0.45 * 1180 + [decimal]0.40 * 1060 + [decimal]0.15 * 1100
    $soyMeal = [decimal]0.45 * 403 + [decimal]0.40 * 365 + [decimal]0.15 * [decimal]397.67
    $soyBeans = [decimal]0.45 * 430 + [decimal]0.40 * 373 + [decimal]0.15 * [decimal]375.33
    $soyBasket = $Soy * ([decimal]0.18 * $soyOil * (1 + [decimal]0.10 * $Fuel) + [decimal]0.79 * $soyMeal * (1 - [decimal]0.035 * $Fuel))
    $soyBasket += $Soy * [decimal]0.5423 * $soyBeans + $Soy * [decimal]0.0835 * 206
    # Canola/rapeseed 76%, sunflower 24%. Prices represent a regional mix and exclude internal sales.
    $canolaOil = [decimal]0.60*1210 + [decimal]0.40*1135
    $canolaMeal = [decimal]0.60*315 + [decimal]0.40*290
    $sunOil = [decimal]0.65*1185 + [decimal]0.35*1285
    $sunMeal = [decimal]0.65*261 + [decimal]0.35*301
    $canolaBasket = [decimal]0.42 * $canolaOil * (1 + [decimal]0.09 * $Fuel) + [decimal]0.56 * $canolaMeal
    $sunBasket = [decimal]0.42 * $sunOil * (1 + [decimal]0.09 * $Fuel) + [decimal]0.55 * $sunMeal
    $softBasket = $Soft * ([decimal]0.76 * $canolaBasket + [decimal]0.24 * $sunBasket + [decimal]0.332 * 510 + [decimal]0.2524 * 227)
    $grainProduct = [decimal]0.55*219 + [decimal]0.35*259 + [decimal]0.10*430
    $grainRoutes = [decimal]0.45*1.03 + [decimal]0.35*0.95 + [decimal]0.20*1.02
    $grainBasket = $Grain * ($grainProduct*$grainRoutes + 23)
    $tropicalBasket = [decimal]4.08 * $TropicalIndex * ([decimal]0.75*1100 + [decimal]0.25*1700)
    return @($soyBasket, $softBasket, $tropicalBasket, $grainBasket)
}

function Get-AnnualOperations($Plan, [int]$Year, $Assumptions, [decimal]$TaxRate) {
    $life = [decimal]($Year - 1) / 9
    $fuelPhase = [decimal](Between-Knots @(0,0.18,0.35,0.75,1,1) $Year) * [decimal]$Plan.Fuel
    $routePhase = [decimal](Between-Knots @(0,0.18,0.45,1,1,1) $Year) * [decimal]$Plan.Route
    $volume = 1 + ($Assumptions.Volume - 1) * $life
    $soyBase = Between-Knots $Plan.Soy $Year
    $softBase = Between-Knots $Plan.Soft $Year
    $grainBase = Between-Knots $Plan.Grain $Year
    $soy = $soyBase * $volume
    $soft = $softBase * $volume
    $grain = $grainBase * $volume
    $tropIndex = 1 + [decimal]0.018 * ($Year - 1)
    $priceBase = Sales-Basket $soyBase $softBase $grainBase $tropIndex $fuelPhase
    $priceIndex = ((Between-Knots $Plan.Sales $Year) - 4) / ($priceBase[0]+$priceBase[1]+$priceBase[2]+$priceBase[3])
    $basket = Sales-Basket $soy $soft $grain ($tropIndex * $volume) $fuelPhase
    $oilPriceChange = ($Assumptions.OilPrice - 1) * $life
    $sSales = $basket[0] * $priceIndex * (1 + [decimal]0.26 * $oilPriceChange)
    $fSales = $basket[1] * $priceIndex * (1 + [decimal]0.51 * $oilPriceChange)
    $tSales = $basket[2] * $priceIndex * (1 + [decimal]0.65 * $oilPriceChange)
    $gSales = $basket[3] * $priceIndex

    # USD per tonne in 2026 buying power. Phase in cycle-normalized contribution.
    $costIndex = [decimal]1
    for ($j = 1; $j -lt $Year; $j++) { $costIndex *= [decimal]1.02 }
    $cycle = Between-Knots @(0,-4,-21,-2,0,0) $Year
    $settle = Between-Knots @(0,0.45,0.7,1,1,1) $Year
    $savingPhase = Between-Knots @(0,0.3,0.65,1,1,1) $Year
    $loss = $routePhase * $Assumptions.RoutingLoss
    $fuelAdj = $Assumptions.FuelSpread * $fuelPhase
    $soyUnit = [decimal]106 + ($Assumptions.SoySpread - 106) * $settle + $cycle + $fuelAdj - $loss
    $softUnit = [decimal]153 + ($Assumptions.SoftSpread - 153) * $settle + $cycle * [decimal]1.20 + $fuelAdj * [decimal]1.25 - $loss
    $grainUnit = [decimal]19 + ($Assumptions.GrainBasis - 19) * $settle + $cycle * [decimal]0.16 - $loss * [decimal]0.30
    $saving = $Assumptions.IndustrialSavings * $savingPhase * (1 - [decimal]0.65 * $routePhase)

    $soyDA = ([decimal]8.0 * $soy + 2) * $costIndex
    $softDA = ([decimal]12.7 * $soft + 2) * $costIndex
    $tropDA = [decimal]136 * $tropIndex * $costIndex
    $grainDA = ([decimal]3.02 * $grain + 3) * $costIndex
    $corpDA = [decimal]26 * $costIndex
    $soyPlant = 45 + [math]::Max([decimal]0, $soy-45)*[decimal]0.68 + [math]::Min([decimal]0, $soy-45)*[decimal]0.20
    $softPlant = [decimal]13.8 + [math]::Max([decimal]0, $soft-[decimal]13.8)*[decimal]0.70 + [math]::Min([decimal]0, $soft-[decimal]13.8)*[decimal]0.32
    $s = New-Segment $sSales (($soyUnit + [decimal]0.5423 * 10 + [decimal]0.0835 * 42) * $soy * $costIndex) (([decimal]820/34.026 * $soyPlant - $saving*[decimal]0.44) * $costIndex) (([decimal]472/34.026 * $soy) * $costIndex) (([decimal]481*4/3 + ($soy-46)*8) * $costIndex) $soyDA
    $f = New-Segment $fSales (($softUnit + [decimal]0.332 * 12 + [decimal]0.2524 * 55) * $soft * $costIndex) (([decimal]418/10.377 * $softPlant - $saving*[decimal]0.23) * $costIndex) (([decimal]230/10.377*$soft) * $costIndex) (([decimal]194*4/3 + ($soft-13.8)*12) * $costIndex) $softDA
    $t = New-Segment $tSales (([decimal]970 + $cycle*3) * $tropIndex * $costIndex) (([decimal]352*$tropIndex - $saving*[decimal]0.05) * $costIndex) ([decimal]116*$tropIndex*$costIndex) ([decimal]240*$tropIndex*$costIndex) $tropDA
    $m = New-Segment $gSales ($grainUnit*$grain*$costIndex) (([decimal]515/74.216 * (97 + ($grain-97)*[decimal]0.35) - $saving*[decimal]0.20) * $costIndex) (([decimal]79/74.216*$grain)*$costIndex) (([decimal]389*4/3 + ($grain-98)*2)*$costIndex) $grainDA
    $c = New-Segment 4 ([decimal]35*$costIndex) ([decimal]17*4/3*$costIndex) 0 (([decimal]535 - $saving*[decimal]0.08)*$costIndex) $corpDA
    $sales = $sSales + $fSales + $tSales + $gSales + 4
    $ebit = $s.Ebit + $f.Ebit + $t.Ebit + $m.Ebit + $c.Ebit
    $da = $soyDA + $softDA + $tropDA + $grainDA + $corpDA
    $wcRatio = $Assumptions.WC + [decimal]$Plan.WC*$settle
    if ($Year -eq 3) { $wcRatio += [decimal]0.024 }
    if ($Year -eq 4) { $wcRatio += [decimal]0.011 }
    [pscustomobject]@{
        Soy=$s; Soft=$f; Tropical=$t; Grain=$m; Corp=$c; Sales=$sales; Ebit=$ebit; DA=$da
        SoyCrush=$soy; SoftCrush=$soft; GrainVolume=$grain; PriceIndex=$priceIndex; WCRatio=$wcRatio
        SoyUnit=$soyUnit; SoftUnit=$softUnit; GrainUnit=$grainUnit; Savings=$saving
        Capex=(Between-Knots $Plan.Capex $Year)*(1+($Assumptions.Capex-1)*$settle)
        Other=([decimal]55 + 22*[decimal]$Plan.Fuel + 20*$routePhase)*$costIndex
        NciIncome=([decimal]86+12*$fuelPhase-8*$routePhase)*$costIndex
        TaxRate=$TaxRate
    }
}

function Invoke-Recovery {
    # Sept. 30 assets grouped by liquidity, with an operating liquidity failure overriding normal sales timing.
    $values = [ordered]@{ CashAndSecurities=890; RMI=14696; OtherInventory=1928; TradeReceivables=4137; OperatingOtherCurrent=6805; PPE=11942; OperatingLeases=1616; Goodwill=3366; Intangibles=278; Affiliates=1340; TaxAssets=825; OtherLongTerm=1080; HeldForSale=753 }
    $rates = [ordered]@{ CashAndSecurities=0.95; RMI=0.85; OtherInventory=0.45; TradeReceivables=0.80; OperatingOtherCurrent=0.46; PPE=0.48; OperatingLeases=0.25; Goodwill=0; Intangibles=0.2; Affiliates=0.45; TaxAssets=0; OtherLongTerm=0.3; HeldForSale=0.62 }
    $proceeds = [decimal]0
    $rows = foreach ($key in $values.Keys) {
        $realized = [decimal]$values[$key] * [decimal]$rates[$key]
        $proceeds += $realized
        [pscustomobject]@{ Asset=$key; Book=$values[$key]; Rate=$rates[$key]; Proceeds=$realized }
    }
    $nonDebtClaims = [decimal](5576 + 480 + 266 + 5311 - 277 + 1048 + 1429)
    $debtClaims = [decimal](16746 + 470)
    $taxClaims = [decimal]180
    $administration = [decimal]1100
    $beforeFloor = $proceeds - $nonDebtClaims - $debtClaims - $taxClaims - $administration - 78
    [pscustomobject]@{ Rows=$rows; Proceeds=$proceeds; DebtClaims=$debtClaims; NonDebtClaims=$nonDebtClaims; Tax=$taxClaims; Administration=$administration; Raw=$beforeFloor; Value=[math]::Max([decimal]0,$beforeFloor)/$shares }
}

function Invoke-Outcome([string]$ID, $Assumptions, [decimal]$Rate, [bool]$NoBorrowing=$false, [bool]$HoldRatios=$false) {
    $plan = $plans[$ID]
    $rnew = $Rate + [decimal]$plan.Moat * $Assumptions.ReturnPremium
    $g = $Assumptions.Growth
    $borrowShare = $L
    if ($NoBorrowing) { $borrowShare = [decimal]0 }
    $opening = Get-Opening $Assumptions.OpeningRelease
    $debt = $opening.Debt
    $wc = $opening.WC
    $ppe = $startPPE
    $otherAssets = $startOtherAssets
    $common = $opening.Common
    $divisor = [decimal]1
    $pv = [decimal]0
    $priorSales = $ttmSales
    $credit = @(18,18,14,10,5,0,0,0,0,0)
    $taxRate = $Assumptions.Tax
    $rows = for ($year = 1; $year -le 10; $year++) {
        $annual = Get-AnnualOperations $plan $year $Assumptions $taxRate
        $ebit = $annual.Ebit
        $sales = $annual.Sales
        $da = $annual.DA
        $capex = $annual.Capex
        $nci = $annual.NciIncome
        $oldWC = $wc
        $newWCRatio = $annual.WCRatio
        $otherInvestment = $annual.Other
        $disposal = [decimal]0
        $interestRate = $Assumptions.Interest + [decimal]$plan.Route * [decimal]0.004 * (Between-Knots @(0,0.2,0.45,1,1,1) $year)
        $interest = $debt * $interestRate
        $segments = @($annual.Soy,$annual.Soft,$annual.Tropical,$annual.Grain,$annual.Corp)
        $assetFunding = $inventoryFacility * $sales / $ttmSales
        $assetFundingCost = $assetFunding * $interestRate
        $segments[3].Ebit -= $assetFundingCost
        $ebit -= $assetFundingCost
        $fixed = $annual.Soy.Fixed + $annual.Soft.Fixed + $annual.Tropical.Fixed + $annual.Grain.Fixed + $annual.Corp.Fixed
        $variable = $annual.Soy.Variable + $annual.Soft.Variable + $annual.Tropical.Variable + $annual.Grain.Variable + $annual.Corp.Variable + $assetFundingCost
        $sgna = $annual.Soy.SGA + $annual.Soft.SGA + $annual.Tropical.SGA + $annual.Grain.SGA + $annual.Corp.SGA
        $soyv = $annual.SoyCrush
        $softv = $annual.SoftCrush
        $grainv = $annual.GrainVolume
        if ($year -eq 1) {
            $q4SegmentSales = @($q4.SoyRev,$q4.SoftRev,$q4.TropicalRev,$q4.GrainRev,$q4.CorpRev)
            $q4SegmentEbit = @($q4.SoyEbit,$q4.SoftEbit,$q4.TropicalEbit,$q4.GrainEbit,$q4.CorpEbit)
            $sales = [decimal]0
            $ebit = [decimal]0
            for ($s = 0; $s -lt $segments.Count; $s++) {
                $segments[$s].Sales = $segments[$s].Sales*$nextFY + $q4SegmentSales[$s]*$remaining
                $segments[$s].Ebit = $segments[$s].Ebit*$nextFY + $q4SegmentEbit[$s]*$remaining
                $sales += $segments[$s].Sales
                $ebit += $segments[$s].Ebit
            }
            $da = $annual.DA*$nextFY + $q4.DA*$remaining
            $fixed = $fixed*$nextFY + $q4.Fixed*$remaining
            $variable = $variable*$nextFY + $q4.Variable*$remaining
            $sgna = $sgna*$nextFY + $q4.SGA*$remaining
            $soyv = $soyv*$nextFY + $q4.SoyCrush*$remaining
            $softv = $softv*$nextFY + $q4.SoftCrush*$remaining
            $grainv = $grainv*$nextFY + $q4.GrainVolume*$remaining
            $capex = $annual.Capex*$nextFY + $q4.Capex*$remaining
            $otherInvestment = $annual.Other*$nextFY + $q4.Other*$remaining
            $nci = $annual.NciIncome*$nextFY + $q4.NciIncome*$remaining
            $interest = $interest*$nextFY + $debt*($q4.Interest*4/$debtQ3)*$remaining/4
            $disposal = $heldForSale
        }
        if ($year -eq 5) {
            $holdMargin = $ebit / $sales
            $holdCapex = $capex / $sales
            $holdDA = $da / $sales
            $holdWC = $newWCRatio
        }
        if ($HoldRatios -and $year -gt 5) {
            $ebit = $sales * $holdMargin
            $capex = $sales * $holdCapex
            $da = $sales * $holdDA
            $newWCRatio = $holdWC
        }
        $wc = $sales * $newWCRatio
        $netTradeAR = $sales * [decimal]0.043
        $tradeAP = $sales * [decimal]0.055
        $otherOpCurrent = $sales * [decimal]0.067
        $otherCurrentLiab = $sales * [decimal]0.055
        $netInventory = $wc - $opCashQ3 - $netTradeAR - $otherOpCurrent + $tradeAP + $otherCurrentLiab
        $wcInvestment = $wc - $oldWC
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment - $disposal
        $borrowing = $borrowShare * $netInvestment
        $pretax = $ebit - $interest
        $tax = [math]::Max([decimal]0, $pretax*$taxRate - [decimal]$credit[$year-1])
        $ni = $pretax - $tax - $nci
        $owner = $ni - $netInvestment + $borrowing
        $beginDebt = $debt
        $debt += $borrowing
        $ppe += $capex - $da
        $otherAssets += $otherInvestment
        $capital = $wc + $ppe + $otherAssets - $q3OtherLiab
        $common += $ni - $owner
        $balance = $capital - $debt - $common - $minorityBook
        if ([math]::Abs($balance) -gt [decimal]0.000001) { throw "Balance failed for $ID P$year" }
        $divisor *= (1 + $Rate)
        $cfpv = $owner / $divisor
        $pv += $cfpv
        [pscustomobject]@{
            ID=$ID; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Sales=$sales; SalesGrowth=$sales/$priorSales-1
            SoyRevenue=$segments[0].Sales; SoftRevenue=$segments[1].Sales; TropicalRevenue=$segments[2].Sales; GrainRevenue=$segments[3].Sales; CorporateRevenue=$segments[4].Sales
            SoyEbit=$segments[0].Ebit; SoftEbit=$segments[1].Ebit; TropicalEbit=$segments[2].Ebit; GrainEbit=$segments[3].Ebit; CorporateEbit=$segments[4].Ebit
            SoyCrush=$soyv; SoftCrush=$softv; GrainVolume=$grainv; PriceIndex=$annual.PriceIndex
            SoySpread=$annual.SoyUnit; SoftSpread=$annual.SoftUnit; GrainBasis=$annual.GrainUnit; ProjectSavings=$annual.Savings
            RawCosts=$sales-$ebit-$fixed-$variable-$sgna-$da; FixedPlant=$fixed; VariablePlant=$variable; SGAndA=$sgna
            Ebit=$ebit; Margin=$ebit/$sales; Interest=$interest; Pretax=$pretax; Tax=$tax; MinorityIncome=$nci; CommonNI=$ni
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; SaleProceeds=$disposal
            NetInvestment=$netInvestment; OpenDebt=$beginDebt; Borrowing=$borrowing; OwnerCF=$owner; Discount=$divisor; PV=$cfpv
            OpCash=$opCashQ3; Inventory=$netInventory+$assetFunding; AssetFunding=$assetFunding; NetReceivables=$netTradeAR; OtherOpCurrent=$otherOpCurrent
            TradePayables=$tradeAP; OtherOpCurrentLiab=$otherCurrentLiab; WC=$wc; PPENet=$ppe
            OtherOpAssets=$otherAssets; OtherOpLiab=$q3OtherLiab; InvestedCapital=$capital; Debt=$debt; MinorityBook=$minorityBook; CommonOpEquity=$common; BalanceCheck=$balance
        }
        $priorSales = $sales
    }
    $last = $rows[-1]
    $termSales = $last.Sales * (1+$g)
    $termEbit = $last.Ebit * (1+$g)
    $nopat = $termEbit * (1-$taxRate)
    $termInterest = $debt * $interestRate
    $termMinority = $last.MinorityIncome * (1+$g)
    $termNI = ($termEbit-$termInterest)*(1-$taxRate) - $termMinority
    $termNetInvest = ($g/$rnew)*$nopat
    $termDA = $last.DA * (1+$g)
    $termWC = $last.WC * $g
    $termOther = $last.OtherInvestment * (1+$g)
    $termCapex = $termNetInvest + $termDA - $termWC - $termOther
    if ($HoldRatios) {
        $termCapex = $holdCapex * $termSales
        $termOther = $termNetInvest - $termCapex + $termDA - $termWC
    }
    $termBorrowing = $termNetInvest*$borrowShare
    $termOwner = $termNI - $termNetInvest + $termBorrowing
    $terminal = $termOwner / ($Rate-$g)
    $termPV = $terminal / $divisor
    $raw = ($pv + $termPV + $excess)/$shares
    [pscustomobject]@{
        ID=$ID; Rows=$rows; R=$rnew; Retention=$termNetInvest/$nopat; NOPAT=$nopat
        TermSales=$termSales; TermEbit=$termEbit; TermInterest=$termInterest; TermNI=$termNI
        TermNci=$termMinority; TermDA=$termDA; TermWC=$termWC; TermOther=$termOther; TermCapex=$termCapex
        TermNetInvest=$termNetInvest; TermBorrowing=$termBorrowing; TermOwner=$termOwner; Terminal=$terminal
        TermPV=$termPV; InterimPV=$pv; Equity=$raw*$shares; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

function Weighted-Value($Assumptions, [decimal]$Rate) {
    $sum = [decimal]0
    foreach ($id in 'A','B','C','D') {
        $outcome = Invoke-Outcome $id $Assumptions $Rate
        $sum += [decimal]$plans[$id].P * $outcome.Value
    }
    return $sum + [decimal]$plans.E.P * (Invoke-Recovery).Value
}

$rate = $treasury + $erp
$testFactor = [decimal]1
foreach ($year in 1..2) { $testFactor *= [decimal]1.10 }
if ([decimal]121/$testFactor -ne 100) { throw 'Discount arithmetic failed' }
if (([decimal]$plans.A.P + [decimal]$plans.B.P + [decimal]$plans.C.P + [decimal]$plans.D.P + [decimal]$plans.E.P) -ne 1) { throw 'Probabilities fail' }

$recovery = Invoke-Recovery
$outputs = foreach ($id in 'A','B','C','D') { Invoke-Outcome $id $inputs $rate }
$summary = foreach ($outcome in $outputs) {
    $id = $outcome.ID
    [pscustomobject]@{ ID=$id; Name=$plans[$id].Name; P=$plans[$id].P; Value=$outcome.Value; Raw=$outcome.Raw; R=$outcome.R; Retention=$outcome.Retention
        NetAssets=$excess; InterimPV=$outcome.InterimPV; TerminalPV=$outcome.TermPV; Equity=$outcome.Equity; P5Sales=$outcome.Rows[4].Sales; P10Sales=$outcome.Rows[9].Sales }
}
$summary += [pscustomobject]@{ ID='E'; Name=$plans.E.Name; P=$plans.E.P; Value=$recovery.Value; Raw=$recovery.Raw/$shares; R=$null; Retention=$null; NetAssets=0; InterimPV=0; TerminalPV=0; Equity=$recovery.Raw; P5Sales=$null; P10Sales=$null }
$sensitivity = foreach ($id in 'A','B','C','D','E') {
    if ($id -eq 'E') {
        [pscustomobject]@{ID='E'; LowerRate=$recovery.Value; HigherRate=$recovery.Value; NoBorrowing=$recovery.Value; PreFade=$recovery.Value}
        continue
    }
    [pscustomobject]@{ID=$id; LowerRate=(Invoke-Outcome $id $inputs ($rate-[decimal]0.01)).Value
        HigherRate=(Invoke-Outcome $id $inputs ($rate+[decimal]0.01)).Value
        NoBorrowing=(Invoke-Outcome $id $inputs $rate $true).Value
        PreFade=(Invoke-Outcome $id $inputs $rate $false $true).Value }
}
$screens = if ($Screen) {
    foreach ($key in $ranges.Keys) {
        $low, $high = $ranges[$key]
        $lower = $inputs.Clone()
        $upper = $inputs.Clone()
        $lower[$key] = [decimal]$low
        $upper[$key] = [decimal]$high
        $lo = Weighted-Value $lower $rate
        $hi = Weighted-Value $upper $rate
        [pscustomobject]@{ID=$key; Base=$inputs[$key]; Low=$low; High=$high; ValueAtLow=$lo; ValueAtHigh=$hi; Span=[math]::Abs($hi-$lo)}
    }
}

$baseOpening = Get-Opening $inputs.OpeningRelease
$opening = [pscustomobject]@{Treasury=$treasury; ERP=$erp; DiscountRate=$rate; Date=$valuationDate.ToString('yyyy-MM-dd'); SharesMillions=$shares; Excess=$excess; CreditShare=$L
    SepWC=$q3WC; SepCapital=$q3Capital; SepDebt=$debtQ3; ElapsedFraction=$elapsedQ4; Q4GuidedNI=$q4NI; Q4EBIT=$q4Ebit; Q4NetInvestment=$baseOpening.Q4Investment
    Dividend=$dividendPaid; DebtSweep=$baseOpening.Sweep; OpeningCapital=$baseOpening.Capital; OpeningWC=$baseOpening.WC; OpeningPPE=$startPPE; OpeningDebt=$baseOpening.Debt; OpeningCommon=$baseOpening.Common }
$opening | Format-List
$summary | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
if ($Screen) { $screens | Sort-Object Span -Descending | Format-Table -AutoSize }
"Weighted fair value: {0:N4}" -f (Weighted-Value $inputs $rate)
if ($Export) {
    $tag = ''
    if ($Initial) { $tag = '-initial' }
    $prefix = Join-Path $PSScriptRoot "02-model$tag"
    $opening | Export-Csv "$prefix-opening.csv" -NoTypeInformation
    $summary | Export-Csv "$prefix-outcomes.csv" -NoTypeInformation
    $sensitivity | Export-Csv "$prefix-sensitivities.csv" -NoTypeInformation
    $outputs | Select-Object -ExcludeProperty Rows -Property * | Export-Csv "$prefix-terminal.csv" -NoTypeInformation
    $recovery.Rows | Export-Csv "$prefix-recovery.csv" -NoTypeInformation
    $recovery | Select-Object -ExcludeProperty Rows -Property * | Export-Csv "$prefix-recovery-summary.csv" -NoTypeInformation
    foreach ($outcome in $outputs) { $outcome.Rows | Export-Csv "$prefix-schedule-$($outcome.ID).csv" -NoTypeInformation }
    if ($Screen) { $screens | Sort-Object Span -Descending | Export-Csv "$prefix-ranges.csv" -NoTypeInformation }
}


