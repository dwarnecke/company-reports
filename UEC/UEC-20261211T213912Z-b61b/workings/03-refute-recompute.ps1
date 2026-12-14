param([ValidateSet('Audit','Schedules','Objects','Sensitivity','Changes')][string]$Mode='Audit',
      [ValidateRange(0,9)][int]$Stage=9)
$ErrorActionPreference='Stop'
# Driver arrays transcribed from the model's input block. No forecast output is used by the replay.
# Nominal U.S. dollars millions, Mlb of U3O8 and MkgU of external conversion.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$shares = [decimal]503.825325

# UEC October 2026 10-Q, balance sheet, CF, Notes 3, 7, 8, 9 and release, liquidity footnote.
$filedCash = [decimal]434.672
$quarterOperatingUse = [decimal]53.381
$quarterPpeUse = [decimal]2.616
$elapsedDays = [decimal]41
$stubQuarterDays = [decimal]92
$minimumCash = [decimal]25
$listedSecurities = [decimal]36.808
$liquidHeadline = [decimal]686
$octUxCPrice = [decimal]92.65
$openingBoughtPounds = [decimal]1.256
$openingBoughtCost = [decimal]63.770
$openingMineCost = [decimal]17.078
$openingSupplies = [decimal]1.544
$openingOtherCurrent = [decimal]8.527
$openingPayables = [decimal]16.663
$openingOtherCurrentLiabilities = [decimal]0.805
$openingFixed = [decimal]74.222 + [decimal]707.555
$openingOtherLongAssets = [decimal]2.960 + [decimal]1.904 + [decimal]16.937
$openingOtherLongLiabilities = [decimal]1.705 + [decimal]58.851
$openingAro = [decimal]43.721
$openingDebt = [decimal]0
# Filed U.S. NOL expiry by July 2027-31, followed by 2032-37 (annual split undisclosed).
$nearNol = @(3.171, 2.798, 10.332, 9.183, 18.348)
$laterNol = [decimal]127.698
$usTax = [decimal]0.22
$caTax = [decimal]0.27
$usNolLimit = [decimal]0.80

# Volume and capital profiles are underwriting judgments, not company guidance.
$priceProfile = @(85,88,91,90,85,78,65.7,82,88,90)
$boughtProfile = @(0.150,0.200,0.200,0.200,0.200,0.306,0,0,0,0)
$baseWy = @(0.22,0.40,0.57,0.65,0.74,0.94,0.40,0.95,1.38,1.45)
$baseTx = @(0.06,0.13,0.18,0.25,0.26,0.34,0.16,0.46,0.79,0.75)
$baseGrowthCapital = @(68,53,41,28,19,14,3,8,8,5)
$baseOffice = @(29,29,28,27,26,25,24,24,24,24)
$baseSbc = @(12.5,11.5,10,9,8,8,7.5,7.5,7.5,7.5)
$baseStudies = @(33,25,20,15,12,10,7,8,8,8)
$baseSite = @(13,15,16,17,18,18,14,17,19,19)
$baseRoyalty = [decimal]0.045
$canadaRoyalty = [decimal]0.09
$addOnSiteCost = [decimal]5
$mineCashVar = @(28,28,27,26,25,25,26,25,25,25)
# Segment tax, cash cost and term anchors, in addition to per-path amortization and overhead allocations.
$oreDaRate = [decimal]6.50
$canadaVariable = [decimal]32
$canadaSite = [decimal]30
$conversionVariable = [decimal]11
$conversionSite = [decimal]24
$conversionSustain = [decimal]3.2
$replenishSpread = [decimal]5
$roeBookLast = [decimal]1321.205

$paths = [ordered]@{
    A = @{ Name='Staged ISR'; Prob=0.45; Years=10; Fade=9; WY=$baseWy; TX=$baseTx; SW=@(); CA=@(); CV=@(); CapSW=@(); CapCA=@(); CapCV=@() }
    B = @{ Name='Hub Economics Fail'; Prob=0.20; Years=10; Fade=8
        WY=@(.22,.25,.19,.11,.035,.03,.0405,.12,.145,.15); TX=@(.06,.10,.11,.09,.015,.01,.01,.02,.025,.03)
        SW=@(); CA=@(); CV=@(); CapSW=@(); CapCA=@(); CapCV=@()
        OwnedBought=@(.15,.25,.30,.30,.20,.056,0,0,0,0); BuyResell=@(0,0,0,0,0,0,.03,.045,.03,.02)
        Capital=@(54,30,15,6,2,1,0.4,0.35,0.35,0.35)
        Office=@(29,25,18,13,9,7,6,5,4.7,4.7)
        Sbc=@(12.5,10,7,4,2,1.5,1,.8,.7,.7)
        Site=@(13,13,11,8,5,4,3,2.7,2.5,2.5)
        Studies=@(27,18,12,7,4,2,1.5,1,.9,.9) }
    C = @{ Name='Sweetwater Opens'; Prob=0.15; Years=10; Fade=9
        WY=@(.22,.40,.62,.74,.88,1.20,.53,1.30,1.60,1.65); TX=@(.06,.13,.18,.30,.32,.45,.20,.60,.94,.95)
        SW=@(0,0,.15,.45,.80,1.10,.39,1.35,2.13,2.10); CA=@(); CV=@()
        CapSW=@(8,28,61,52,30,20,4,30,16,11); CapCA=@(); CapCV=@() }
    D = @{ Name='Conversion Commissioned'; Prob=0.10; Years=20; Fade=13
        WY=@(.22,.40,.60,.70,.80,1.05,.49,1.20,1.40,1.45,1.53,1.58,1.60,1.64,1.47,1.18,1.45,1.60,1.66,1.66)
        TX=@(.06,.13,.18,.25,.35,.42,.20,.61,.79,.85,.91,.94,.96,.99,.86,.70,.90,.98,1.02,1.02)
        SW=@(0,0,0,0,.05,.20,.115,.50,1.05,1.40,1.46,1.49,1.54,1.57,1.35,1.12,1.44,1.56,1.62,1.62)
        CA=@(); CV=@(0,0,0,0,0,0,0,.30,1.80,4.00,4.80,5.45,5.80,6.00,5.80,5.50,6.15,6.30,6.40,6.40)
        CapSW=@(5,10,17,18,25,25,4,28,29,14,12,10,10,8,5,3,7,7,7,7); CapCA=@()
        CapCV=@(4,8,20,45,100,175,200,180,110,50,25,15,10,0,0,0,0,0,0,0) }
    E = @{ Name='Roughrider Produces'; Prob=0.07; Years=20; Fade=13
        WY=$baseWy + @(1.48,1.53,1.55,1.57,1.40,1.20,1.46,1.54,1.60,1.60)
        TX=$baseTx + @(.75,.77,.80,.83,.75,.62,.74,.81,.85,.85)
        SW=@(); CA=@(0,0,0,0,0,0,0,0,.70,3.50,4.70,5.80,6.20,6.30,6.00,3.60,3.70,1.80,0,0); CV=@()
        CapSW=@(); CapCA=@(15,28,50,82,130,164,155,90,75,30,4,0,0,0,0,0,0,0,0,0); CapCV=@() }
    F = @{ Name='Balance Sheet Break'; Prob=0.03 }
}

# Verified inputs and conventions for the correction waterfall.
$g = [decimal]0.025
$ramp = [decimal]0.92
$reportedRoyaltyMark = [decimal]97.04
$royaltyShares = [decimal]28.967375
$royaltyQuote = [decimal]1.91
$royaltyHaircut = [decimal]0.15
$anfieldShares = 6.500737D
$anfieldQuote = 1.91D
$filedAnfieldMark = 19.76D + 0.34D
$anfieldBlockDiscount = 0.15D
$restrictedCash = [decimal]1.904
$filedAroCash = [decimal]93.918
$firstAro = [decimal[]]@(2.277,2.649,2.649,5.945,5.945)
$aroBookRate = [decimal]0.05
$expensedShare = [decimal]0.55
$fxCad = [decimal]1.4371
$jcuBook = [decimal]16.937
$phoenixInterest = [decimal]0.05
$phoenixLifetimePounds = [decimal]54.7
$phoenixFrontPounds = [decimal]41.9 * $phoenixLifetimePounds / [decimal]56.7
$phoenixCostCad = [decimal]8.51 * [decimal]1.20
$phoenixBuildCad = [decimal]550
$phoenixSustainCad = ([decimal]24.92 - [decimal]8.51) * [decimal]56.7 - [decimal]600
$phoenixProfitRoyalty = [decimal]0.15
$phoenixDistributionDiscount = [decimal]0.25

# Alto Paraná indicated-only case, TZMI Tables 11-16, 18-1, 18-2 and 19-3.
$altoOwnership = 0.40D
$altoProbability = 0.05D
$altoBuild2022 = 338.390D
$altoFullTonnage = [decimal[]]@(0.1185,0.0193,0.0885)
$altoPrices2026 = [decimal[]]@(900,650,550)
$altoVariable2022 = 64.5D
$altoFixed2022 = 23D
$altoSustain2022 = 5.9D
$altoMove2022 = 20D
$altoClosure2022 = 12D
$altoTax = 0.10D
$altoDistributionTax = 0.15D

function Read-Driver($Series, [int]$Index, [decimal]$Last = 0) {
    if ($Series.Count -gt $Index) { return [decimal]$Series[$Index] }
    return $Last
}

function Discount-At([int]$Year,[decimal]$Rate) {
    $factor = [decimal]1
    for ($n=0;$n -lt $Year;$n++) { $factor *= [decimal]1 / (1 + $Rate) }
    return $factor
}

function Get-ClosureCash([string]$Id) {
    $schedule = [decimal[]]::new(35)
    $firstPv = [decimal]0
    $firstTotal = [decimal]0
    $midPvPerDollar = [decimal]0
    $latePvPerDollar = [decimal]0
    for ($i=0;$i -lt $schedule.Count;$i++) {
        $factor = Discount-At ($i+1) $aroBookRate
        if ($i -lt 5) {
            $schedule[$i] = $firstAro[$i]
            $firstPv += $schedule[$i] * $factor
            $firstTotal += $schedule[$i]
        } elseif ($i -lt 20) { $midPvPerDollar += $factor / 15 }
        else { $latePvPerDollar += $factor / 15 }
    }
    $afterFive = $filedAroCash - $firstTotal
    $middle = ($openingAro - $firstPv - $afterFive * $latePvPerDollar) / ($midPvPerDollar - $latePvPerDollar)
    for ($i=5;$i -lt 20;$i++) { $schedule[$i] = $middle / 15 }
    for ($i=20;$i -lt 35;$i++) { $schedule[$i] = ($afterFive - $middle) / 15 }
    if ($Id -eq 'B') {
        # The failure path has earlier work. Transfer, rather than duplicate, ten million of settlements.
        for ($i=0;$i -lt 5;$i++) {
            $schedule[($i+2)] += [decimal]2
            $schedule[($i+10)] -= [decimal]2
        }
    }
    $cashTotal = 0D
    foreach ($amount in $schedule) { $cashTotal += $amount }
    if ([Math]::Abs($cashTotal-$filedAroCash) -gt 0.00000001D) { throw 'Closure cash total failed' }
    return ,$schedule
}

function Apply-Losses([decimal[]]$Book,[decimal]$Taxable,[int]$Period,[bool]$CorrectNol) {
    if (!$CorrectNol) {
        for ($i=0;$i -lt 11;$i++) { if ($i -lt $Period) { $Book[$i] = 0 } }
    }
    if ($Taxable -le 0) {
        if ($CorrectNol -and $Period -le 11) { $Book[($Period-1)] = 0 }
        $Book[11] -= $Taxable
        return [decimal]0
    }
    $remaining = $Taxable
    if (!$CorrectNol) { $remaining *= $usNolLimit }
    $claimed = [decimal]0
    for ($i=0;$i -lt $Book.Count;$i++) {
        if ($CorrectNol -and $i -eq 11) { $remaining *= $usNolLimit }
        $available = $remaining
        if ($CorrectNol -and $i -eq ($Period-1) -and $i -lt 11) {
            $available = [Math]::Min($remaining,$Taxable * [decimal]232 / 365)
        }
        $apply = [Math]::Min($available,$Book[$i])
        $Book[$i] -= $apply
        if ($CorrectNol -and $i -eq ($Period-1) -and $i -lt 11) { $Book[$i] = 0 }
        $remaining -= $apply
        $claimed += $apply
    }
    return $claimed
}

function Get-PhoenixValue([decimal]$Rate) {
    # Operating joint-venture cash flow, using this run's price curve and tax burden judgment.
    $pvBuild = [decimal]0
    $pvOperations = [decimal]0
    $results = foreach ($p in 1..12) {
        $factor = Discount-At $p $Rate
        $ore = [decimal]0
        if ($p -eq 2) { $ore = $phoenixFrontPounds / 10 }
        elseif ($p -in 3..6) { $ore = $phoenixFrontPounds / 5 }
        elseif ($p -eq 7) { $ore = $phoenixLifetimePounds / 10 }
        elseif ($p -in 8..11) { $ore = ($phoenixLifetimePounds - $phoenixFrontPounds) / 5 }
        elseif ($p -eq 12) { $ore = ($phoenixLifetimePounds - $phoenixFrontPounds) / 10 }
        $price = Read-Driver $priceProfile ($p-1) 90
        for ($j=10;$j -lt $p;$j++) { $price *= (1+$g) }
        $build = [decimal]0
        if ($p -eq 1) { $build = $phoenixBuildCad * [decimal]0.65 / $fxCad }
        if ($p -eq 2) { $build = $phoenixBuildCad * [decimal]0.35 / $fxCad }
        $revenue = $ore * $price
        $op = $ore * $phoenixCostCad / $fxCad
        $sustain = $ore * $phoenixSustainCad / $phoenixLifetimePounds / $fxCad
        $operatingCash = ($revenue - $op - $sustain) * (1-$phoenixProfitRoyalty) * (1-$caTax)
        $pvBuild += $build * $factor * $phoenixInterest
        $pvOperations += $operatingCash * $factor * $phoenixInterest
        [pscustomobject]@{P=$p; Ore=$ore; Price=$price; Build=$build; Revenue=$revenue; Cost=$op; Sustain=$sustain; OwnerCash=($operatingCash-$build)*$phoenixInterest}
    }
    [pscustomobject]@{Rows=@($results); PvBuild=$pvBuild; PvOperations=$pvOperations
        Value=($pvOperations*(1-$phoenixDistributionDiscount)-$pvBuild)}
}

function Get-AltoValue([decimal]$Rate,[bool]$Freeze) {
    $costInflation = 1D
    for ($i=0;$i -lt 4;$i++) { $costInflation *= 1+$g }
    $priceInflation = 1D
    $fixed = 0D
    $investedEquity = 0D
    $wc = 0D
    $constructionCost = 0D
    $pv = 0D
    $freezeAt = $null
    $rows = foreach ($p in 1..20) {
        $costInflation *= 1+$g
        $priceInflation *= 1+$g
        $utilization = 0D
        if ($p -in 8..19) { $utilization = 1D }
        if ($p -eq 8) { $utilization = 0.65D }
        if ($p -eq 9) { $utilization = 0.90D }
        if ($p -eq 14) { $utilization = 0.75D }
        $priceScale = $priceInflation
        if ($p -eq 14) { $priceScale *= 0.84D }
        $revenue = 0D
        for ($i=0;$i -lt $altoFullTonnage.Count;$i++) { $revenue += $altoFullTonnage[$i]*$utilization*$altoPrices2026[$i]*$priceScale }
        $study = 0D
        if ($p -in 3..5) { $study = 5D*$priceInflation }
        $regularCosts = $study
        $sustain = $altoSustain2022*$utilization*$costInflation
        if ($p -in 8..19) { $regularCosts += ($altoFixed2022+$altoVariable2022*$utilization)*$costInflation+$revenue*0.01D }
        $build = 0D
        if ($p -in 6..7) { $build = $altoBuild2022*0.50D*$costInflation }
        $constructionCost += $build
        $move = 0D
        if ($p -eq 13) { $move = $altoMove2022*$costInflation }
        $closure = 0D
        if ($p -eq 20) { $closure = $altoClosure2022*$costInflation }
        $depr = 0D
        if ($p -in 8..19) { $depr = [Math]::Min($fixed+$sustain,$constructionCost/12+$sustain) }
        $endingWc = $revenue*60D/365D
        if ($Freeze -and $p -gt 9 -and $p -lt 20) {
            $regularCosts = $revenue*$freezeAt.CashRatio
            $sustain = $revenue*$freezeAt.SustainRatio
            $depr = [Math]::Min($fixed+$sustain,$revenue*$freezeAt.DaRatio)
            $endingWc = $revenue*$freezeAt.WcRatio
        }
        if ($p -eq 20) { $depr = $fixed }
        $ebit = $revenue-$regularCosts-$depr-$closure
        $tax = [Math]::Max(0D,$ebit)*$altoTax
        $income = $ebit-$tax
        $wcUse = $endingWc-$wc
        $wc = $endingWc
        $investment = $build+$sustain+$move
        $flow = $income+$depr-$investment-$wcUse
        $withholding = [Math]::Min([Math]::Max(0D,$income),[Math]::Max(0D,$flow))*$altoDistributionTax
        $toUec = ($flow-$withholding)*$altoOwnership
        $present = $toUec*(Discount-At $p $Rate)
        $pv += $present
        $fixed += $investment-$depr
        $investedEquity += $income-$flow
        if ([Math]::Abs($fixed+$wc-$investedEquity) -gt 0.000000001D) { throw "Alto Paraná P$p balance failed" }
        if ($p -eq 9) {
            $freezeAt = @{CashRatio=$regularCosts/$revenue; SustainRatio=$sustain/$revenue; DaRatio=$depr/$revenue; WcRatio=$wc/$revenue}
        }
        [pscustomobject]@{P=$p; Utilization=$utilization; Slag=$altoFullTonnage[0]*$utilization; Fines=$altoFullTonnage[1]*$utilization
            PigIron=$altoFullTonnage[2]*$utilization; Revenue=$revenue; CashCost=$regularCosts; Da=$depr; Closure=$closure; EBIT=$ebit; Tax=$tax
            Income=$income; Capex=$investment; DeltaWC=$wcUse; Fixed=$fixed; Wc=$wc; Equity=$investedEquity; ProjectCF=$flow; UecCF=$toUec; PV=$present}
    }
    [pscustomobject]@{Rows=@($rows); Value=$pv}
}

function Invoke-Replay([string]$Id,[decimal]$Rate,[int]$Stage,[bool]$Freeze=$false) {
    $scenario = $paths[$Id]
    if ($Id -eq 'F') {
        $gross = [decimal](10+25+45)
        $claims = $filedAroCash + [decimal](20+12)
        $raw = ($gross-$claims) * (Discount-At 5 $Rate) / $shares
        return [pscustomobject]@{Id=$Id; Name=$scenario.Name; Probability=[decimal]$scenario.Prob; Raw=$raw; Value=[Math]::Max(0D,$raw); Rows=@()}
    }
    $stub = $elapsedDays/$stubQuarterDays
    $stubCap = $quarterPpeUse*$stub
    $preValProduction = [decimal]0.1175*$stub
    $p1Production = [decimal]0.1175*(1-$stub)+[decimal]0.1325+[decimal]0.155+[decimal]0.185+[decimal]0.202*$stub
    $cash = $filedCash - ($quarterOperatingUse+$quarterPpeUse)*$stub
    $urc = $liquidHeadline-$filedCash-$listedSecurities-$openingBoughtPounds*$octUxCPrice
    if ($Stage -ge 1) { $urc = $royaltyShares*$royaltyQuote }
    $securities = $listedSecurities
    if ($Stage -ge 9) {
        $securities += $anfieldShares*$anfieldQuote*(1-$anfieldBlockDiscount)-$filedAnfieldMark
    }
    $excess = $cash-$minimumCash+$securities+$urc*(1-$royaltyHaircut)
    $minePounds = [decimal[]]@((0.389872D+0.67D*$preValProduction),(0.049787D+0.33D*$preValProduction),0,0)
    $mineCostOpen = $openingMineCost+$preValProduction*30.91D
    $mineCosts = [decimal[]]@((0.87D*$mineCostOpen),(0.13D*$mineCostOpen),0,0)
    $bought = $openingBoughtPounds
    $boughtUnit = $openingBoughtCost/$bought
    $working = $minimumCash+$openingBoughtCost+$mineCostOpen+$openingSupplies+$openingOtherCurrent-$openingPayables-$openingOtherCurrentLiabilities
    $fixed = $openingFixed+$stubCap
    $otherAssets = $openingOtherLongAssets
    if ($Stage -ge 7) { $otherAssets -= $jcuBook }
    $retire = $openingAro
    $capital = $working+$fixed+$otherAssets-$openingOtherLongLiabilities-$retire
    $openingCapital = $capital
    $maturity = Get-ClosureCash $Id
    $newAro = [decimal]0
    if ($Stage -ge 2 -and $Id -eq 'B') {
        for ($i=0;$i -lt $maturity.Count;$i++) { $newAro += $maturity[$i]*(Discount-At ($i+1) $aroBookRate) }
        $newAro -= $openingAro
    }
    $losses = [decimal[]]::new(12)
    for ($i=0;$i -lt 11;$i++) { $losses[$i] = Read-Driver $nearNol $i ($laterNol/6) }
    $losses[11] = [decimal]260.078
    $canLoss = [decimal]0
    $swBook = [decimal]0
    $caBook = [decimal]0
    $cvBook = [decimal]0
    $regularPrice = [decimal]90
    $fee = [decimal]30
    $frozen = $null
    $pv = [decimal]0
    $cashCumulative = [decimal]0
    $peakFunding = [decimal]0
    $rows = foreach ($p in 1..$scenario.Years) {
        $i = $p-1
        $inflation = [decimal]1
        $price = Read-Driver $priceProfile $i
        if ($p -gt 10) {
            $regularPrice *= 1+$g
            $fee *= 1+$g
            $inflation = $regularPrice/90
            $price = $regularPrice
            if ($p -in 15..17) { $price *= [decimal](@(0.93,0.82,0.91)[($p-15)]) }
        }
        $wy = Read-Driver $scenario.WY $i
        $tx = Read-Driver $scenario.TX $i
        if ($Id -ne 'B' -and $p -ge 3) { $wy *= $ramp; $tx *= $ramp }
        $sw = Read-Driver $scenario.SW $i
        $ca = Read-Driver $scenario.CA $i
        $kg = Read-Driver $scenario.CV $i
        $dispatch = [decimal[]]@($wy,$tx,$sw,$ca)
        $unitCost = (Read-Driver $mineCashVar $i 25)+($regularPrice-90)*0.28D
        $unitCosts = [decimal[]]@($unitCost,($unitCost-1),($unitCost+2),$canadaVariable)
        $productionFloor = [decimal]0.65
        $site = Read-Driver $baseSite $i 19
        $office = Read-Driver $baseOffice $i 26
        $sbc = Read-Driver $baseSbc $i 7.5
        $study = Read-Driver $baseStudies $i 8
        $coreCap = Read-Driver $baseGrowthCapital $i 5
        $owned = Read-Driver $boughtProfile $i
        $trade = Read-Driver $scenario.BuyResell $i
        if ($Id -eq 'B') {
            $productionFloor = [decimal]0.30
            $site = Read-Driver $scenario.Site $i
            $office = Read-Driver $scenario.Office $i
            $sbc = Read-Driver $scenario.Sbc $i
            $study = Read-Driver $scenario.Studies $i
            $coreCap = Read-Driver $scenario.Capital $i
            $owned = Read-Driver $scenario.OwnedBought $i
        }
        $owned = [Math]::Min($bought,$owned)
        $bought -= $owned
        $made = [decimal]0
        $usMade = [decimal]0
        $mineCogs = [decimal]0
        $caCogs = [decimal]0
        $sumStock = [decimal]0
        for ($siteIndex=0;$siteIndex -lt 4;$siteIndex++) {
            $send = $dispatch[$siteIndex]
            $target = [decimal]1.20
            if ($siteIndex -eq 3) { $target = [decimal]1.12 }
            $make = [Math]::Max($send*$productionFloor,$send*$target-$minePounds[$siteIndex])
            if ($p -eq 1 -and $siteIndex -lt 2) { $make = $p1Production*[decimal](@(0.69,0.31)[$siteIndex]) }
            $available = $minePounds[$siteIndex]+$make
            $spend = $mineCosts[$siteIndex]+$make*$unitCosts[$siteIndex]
            $shipCost = [decimal]0
            if ($available -gt 0) { $shipCost = $send*$spend/$available }
            $minePounds[$siteIndex] = $available-$send
            $mineCosts[$siteIndex] = $spend-$shipCost
            if ($minePounds[$siteIndex] -lt -0.00000001D -or $mineCosts[$siteIndex] -lt -0.00000001D) { throw "Negative stock: $Id P$p" }
            $sumStock += $mineCosts[$siteIndex]
            $made += $make
            $mineCogs += $shipCost
            if ($siteIndex -lt 3) { $usMade += $make } else { $caCogs = $shipCost }
        }
        $canSite = $canadaSite*[Math]::Min(1D,$ca/2.5D)*$inflation
        if ($Id -eq 'E' -and $p -eq 19) { $canSite = 9D }
        $site *= $inflation
        if ($sw -gt 0) { $site += ($addOnSiteCost+2.2D*$sw)*$inflation }
        $site += $canSite
        if ($Id -in @('C','D','E') -and $p -ge 4) { $office += 3D }
        $office *= $inflation
        $sbc *= $inflation
        $study *= $inflation
        $cvCash = [decimal]0
        if ($kg -gt 0) { $cvCash = ($conversionSite+$kg*$conversionVariable)*$inflation }
        elseif ($p -le 2) { $cvCash = 10D-3D*$p }
        $tradeCogs = $owned*$boughtUnit+$trade*($price-$replenishSpread)
        $royalty = (($wy+$tx+$sw)*$baseRoyalty+$ca*$canadaRoyalty)*$price
        $cost = $mineCogs+$tradeCogs+$royalty+$site+$office+$sbc+$study+$cvCash
        $revenue = ($wy+$tx+$sw+$ca+$owned+$trade)*$price+$kg*$fee
        $caRevenue = $ca*$price
        $swCap = Read-Driver $scenario.CapSW $i
        $caCap = Read-Driver $scenario.CapCA $i
        $cvCap = Read-Driver $scenario.CapCV $i
        $isrCap = $coreCap+$swCap+$usMade*9D*$inflation
        $caTotalCap = $caCap+$ca*7D
        $capitalSpend = $isrCap+$caTotalCap+$cvCap+$kg*$conversionSustain*$inflation
        $coreDa = 4D+($wy+$tx)*$oreDaRate
        if ($Id -eq 'B') { $coreDa = 1.1D+($wy+$tx)*3.3D }
        $swDa = [Math]::Min($swBook/12,$sw*10D)
        $caDa = [Math]::Min($caBook,$ca*14D)
        if ($Id -eq 'E' -and $p -eq 19) { $caDa = $caBook }
        $cvDa = [Math]::Min($cvBook/27,$kg*6.5D)
        $isrDa = $coreDa+$swDa
        $depr = $isrDa+$caDa+$cvDa
        $ebit = $revenue-$cost-$depr
        $receivable = $revenue*30D/365D
        $otherCurrent = 2.5D+$revenue*0.018D
        $inventory = $sumStock+$bought*$boughtUnit+1.5D+$made*0.7D+$trade*($price-$replenishSpread)*0.15D
        $payables = ($cost-$sbc)*0.095D+0.805D
        if ($Freeze -and $p -gt $scenario.Fade) {
            $ebit = $revenue*$frozen.Margin
            $depr = $revenue*$frozen.Da/$frozen.Revenue
            $capitalSpend = $revenue*$frozen.Capex/$frozen.Revenue
            $targetWc = $minimumCash+($frozen.Wc-$minimumCash)*$revenue/$frozen.Revenue
            $plug = $targetWc-($minimumCash+$receivable+$otherCurrent+$inventory-$payables)
            if ($plug -gt 0) { $otherCurrent += $plug } else { $payables -= $plug }
            if ($Stage -ge 5) {
                $actualCapex = $isrCap+$caTotalCap+$cvCap+$kg*$conversionSustain*$inflation
                $actualDa = $isrDa+$caDa+$cvDa
                $isrCap *= $capitalSpend/$actualCapex
                $isrDa *= $depr/$actualDa
            }
        }
        $newWorking = $minimumCash+$receivable+$otherCurrent+$inventory-$payables
        $wcUse = $newWorking-$working
        $working = $newWorking
        $closure = [decimal]0
        if ($Id -eq 'E' -and $p -in 16..19) { $closure = 8D }
        $ebit -= $closure
        $caEbit = $caRevenue*(1-$canadaRoyalty)-$caCogs-$canSite-$caDa-$closure
        if ($Freeze -and $p -gt $scenario.Fade) { $caEbit = ($ebit+$closure)*$caRevenue/$revenue-$closure }
        $usEbit = $ebit-$caEbit
        $accretion = [decimal]0
        if ($Stage -ge 2) {
            if ($p -eq 1) { $accretion = $newAro }
            $accretion += ($retire+$accretion)*$aroBookRate
            $settlement = $maturity[$i]
        } else {
            $settlement = [Math]::Min($retire,2.5D)
            if ($Id -eq 'B' -and $p -in 3..7) { $settlement = [Math]::Min($retire,4.5D) }
            if ($p -eq $scenario.Years) { $settlement = $retire }
        }
        $retire += $accretion-$settlement
        $deprAddBack = 0.45D
        if ($Stage -ge 4) { $deprAddBack = $expensedShare }
        $usTaxable = $usEbit+$deprAddBack*$isrDa-$expensedShare*$isrCap-$settlement
        $usTaxDue = [Math]::Max(0D,$usTaxable-(Apply-Losses $losses $usTaxable $p ($Stage -ge 3)))*$usTax
        $caDeduction = [Math]::Min([Math]::Max(0D,$caEbit),$canLoss)
        $canLoss = $canLoss-$caDeduction+[Math]::Max(0D,-$caEbit)
        $tax = $usTaxDue+[Math]::Max(0D,$caEbit-$caDeduction)*$caTax
        $income = $ebit-$tax-$accretion
        $otherUse = $settlement-$accretion
        $flow = $income+$depr-$capitalSpend-$wcUse-$otherUse
        $fixed += $capitalSpend-$depr
        $swBook += $swCap-$swDa
        $caBook += $caCap-$caDa
        $cvBook += $cvCap-$cvDa
        $capital += $income-$flow
        $assets = $minimumCash+$receivable+$otherCurrent+$inventory+$fixed+$otherAssets
        $liabilities = $payables+$retire+$openingOtherLongLiabilities
        if ([Math]::Abs($assets-$liabilities-$capital) -gt 0.000000001D) { throw "Unbalanced $Id P$p" }
        $present = $flow*(Discount-At $p $Rate)
        $pv += $present
        $cashCumulative += $flow
        $peakFunding = [Math]::Max($peakFunding,-$cashCumulative)
        $record = [pscustomobject]@{P=$p; WY=$wy; TX=$tx; SW=$sw; CA=$ca; KG=$kg; Trade=$owned+$trade; OrePrice=$price; Feed=$made
            Revenue=$revenue; MineCost=$mineCogs; TradeCost=$tradeCogs; Royalty=$royalty; Site=$site; Office=$office; SBC=$sbc; Studies=$study; Conversion=$cvCash
            EBIT=$ebit; Margin=$ebit/$revenue; DAndA=$depr; Da=$depr; Tax=$tax; AroAccretion=$accretion; Income=$income; Capex=$capitalSpend; DeltaWC=$wcUse
            AroPaid=$settlement; Other=$otherUse; Borrow=0D; Flow=$flow; PV=$present; Wc=$working; Fixed=$fixed; OtherAssets=$otherAssets; ARO=$retire
            Assets=$assets; Liabilities=$liabilities; Equity=$capital; NOL=$losses[11]}
        if ($p -eq $scenario.Fade) { $frozen = $record }
        $record
    }
    $termEbit = $rows[-1].EBIT*(1+$g)
    $nopat = $termEbit-[Math]::Max(0D,$termEbit)*$usTax
    $investment = $g/$Rate*$nopat
    $termCash = $nopat-$investment
    $pvTv = $termCash/($Rate-$g)*(Discount-At $scenario.Years $Rate)
    $closureTail = [decimal]0
    $lossTail = [decimal]0
    if ($Stage -ge 2) {
        $operatingTaxBase = $termEbit
        $factor = Discount-At $scenario.Years $Rate
        for ($p=$scenario.Years+1;$p -le 500;$p++) {
            $factor /= 1+$Rate
            $aroCash = Read-Driver $maturity ($p-1)
            $closureTail -= $aroCash*$factor
            if ($p -le 35) { $closureTail += [Math]::Min([Math]::Max(0D,$operatingTaxBase),$aroCash)*$usTax*$factor }
            if ($p -eq 35) { $closureTail += $restrictedCash*$factor }
            if ($Stage -ge 6) {
                $taxBaseAfterClosure = $operatingTaxBase-$aroCash
                $credit = Apply-Losses $losses $taxBaseAfterClosure $p $true
                $lossTail += $credit*$usTax*$factor
            }
            if ($p -ge 35 -and ($Stage -lt 6 -or $losses[11] -lt 0.00000001D -or $factor -lt 0.0000000000000001D)) { break }
            $operatingTaxBase *= 1+$g
        }
    }
    $jcu = 0D
    if ($Stage -ge 7) { $jcu = (Get-PhoenixValue $Rate).Value }
    $raw = ($pv+$pvTv+$excess+$closureTail+$lossTail+$jcu)/$shares
    [pscustomobject]@{Id=$Id; Name=$scenario.Name; Probability=[decimal]$scenario.Prob; Raw=$raw; Value=[Math]::Max(0D,$raw); Rows=@($rows)
        OpeningCapital=$openingCapital; PV=$pv; TV=$pvTv; Nopat=$nopat; Reinvestment=$investment; TerminalOwner=$termCash
        AroTail=$closureTail; NOLTail=$lossTail; Jcu=$jcu; Excess=$excess; URC=$urc; P5=$rows[4].Revenue; P10=$rows[9].Revenue
        PeakFunding=$peakFunding; Fade=$scenario.Fade; Years=$scenario.Years; Cash=$cash}
}

function Get-Run([int]$Stage,[decimal]$Rate=$baseRate,[bool]$Lock=$false) {
    $core = $null
    foreach ($key in $paths.Keys) {
        $outcome = Invoke-Replay $key $Rate $Stage $Lock
        if ($Stage -ge 8 -and $key -eq 'A') {
            $core = $outcome
            $outcome.Probability -= $altoProbability
        }
        $outcome
    }
    if ($Stage -ge 8) {
        $jointVenture = Get-AltoValue $Rate $Lock
        $raw = $core.Raw+$jointVenture.Value/$shares
        [pscustomobject]@{Id='G'; Name='Alto Paraná Partnered'; Probability=$altoProbability; Value=[Math]::Max(0D,$raw); Raw=$raw
            Rows=$core.Rows; Alto=$jointVenture; PV=$core.PV; TV=$core.TV; Nopat=$core.Nopat; Reinvestment=$core.Reinvestment
            OpeningCapital=$core.OpeningCapital; AroTail=$core.AroTail; NOLTail=$core.NOLTail; Jcu=$core.Jcu; Excess=$core.Excess
            P5=$core.P5; P10=$core.P10; PeakFunding=$core.PeakFunding; Years=$core.Years; Fade=$core.Fade; URC=$core.URC; Cash=$core.Cash}
    }
}

function Get-Weighted($Run) {
    $result = 0D
    foreach ($outcome in $Run) { $result += $outcome.Probability*$outcome.Value }
    return $result
}

if ([Math]::Abs(121D*(Discount-At 2 0.10D)-100D) -gt 0.00000000001D) { throw 'Known calculation failed' }
$run = @(Get-Run $Stage)
switch ($Mode) {
    Objects { $run }
    Audit {
        $run | Select-Object Id,Probability,Value,Raw,PV,TV,Nopat,Reinvestment,AroTail,NOLTail,Jcu,Excess,P5,P10,PeakFunding,OpeningCapital
        'Weighted: {0:N12}' -f (Get-Weighted $run)
    }
    Sensitivity {
        $minus = @(Get-Run $Stage ($baseRate-0.01D))
        $plus = @(Get-Run $Stage ($baseRate+0.01D))
        $frozen = @(Get-Run $Stage $baseRate $true)
        for ($i=0;$i -lt $run.Count;$i++) {
            [pscustomobject]@{Id=$run[$i].Id; Minus100=$minus[$i].Value; Plus100=$plus[$i].Value; NoBorrow=$run[$i].Value; Frozen=$frozen[$i].Value}
        }
    }
    Schedules {
        foreach ($outcome in $run) {
            if ($outcome.Id -in @('F','G')) { continue }
            $outcome.Rows | Export-Csv "03-refute-schedule-$($outcome.Id).csv" -NoTypeInformation
            "### $($outcome.Id) $($outcome.Name)"
            '| P | Revenue | EBIT | Tax | ARO accretion | Net income | D&A | Capex | ΔWC | ARO paid | Owner CF | PV | Assets | Liabilities | Equity | ARO |'
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($line in $outcome.Rows) {
                '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15:N2} |' -f $line.P,$line.Revenue,$line.EBIT,$line.Tax,$line.AroAccretion,$line.Income,$line.Da,$line.Capex,$line.DeltaWC,$line.AroPaid,$line.Flow,$line.Pv,$line.Assets,$line.Liabilities,$line.Equity,$line.Aro
            }
        }
        (Get-PhoenixValue $baseRate).Rows | Export-Csv '03-refute-phoenix-cashflows.csv' -NoTypeInformation
        if ($Stage -ge 8) {
            ($run | Where-Object Id -eq 'G').Alto.Rows | Export-Csv '03-refute-alto-cashflows.csv' -NoTypeInformation
        }
    }
    Changes {
        for ($stageIndex=0;$stageIndex -le $Stage;$stageIndex++) {
            $batch = @(Get-Run $stageIndex)
            foreach ($item in $batch) { [pscustomobject]@{Stage=$stageIndex; Id=$item.Id; Value=$item.Value; Probability=$item.Probability} }
            [pscustomobject]@{Stage=$stageIndex; Id='Weighted'; Value=(Get-Weighted $batch); Probability=1D}
        }
    }
}



