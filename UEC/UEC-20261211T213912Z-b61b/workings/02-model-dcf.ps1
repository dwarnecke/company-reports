param(
    [ValidateSet('Summary','Schedules','Ranges','Sensitivity','Objects')][string]$Mode = 'Summary',
    [string]$OverrideName = '',
    [decimal]$OverrideValue = 0,
    [switch]$Initial
)
$ErrorActionPreference = 'Stop'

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

# Evidence intervals were set before selection. Values adjust linked inputs once across all applicable paths.
$intervals = [ordered]@{
    UraniumPrice = @(0, -12, 12, 'A-E', 'USD/lb added to realized curve')
    ISRVariable = @(0, -5, 9, 'A-E', 'USD/lb variable ISR cost change')
    ExistingRamp = @(1, 0.75, 1.20, 'A,C,D,E', 'factor on regional deliveries from P3')
    ExistingBuild = @(1, 0.75, 1.30, 'A-E', 'factor on WY/TX growth capex')
    SiteFixed = @(1, 0.78, 1.30, 'A-E', 'factor on core site fixed cost')
    Office = @(1, 0.78, 1.20, 'A-E', 'factor on cash head-office overhead')
    StockComp = @(1, 0.70, 1.27, 'A-E', 'factor on expensed SBC')
    OtherStudies = @(1, 0.75, 1.25, 'A-E', 'factor on studies, exploration and readiness')
    Sustaining = @(9, 6, 14, 'A-E', 'USD/lb recurring U.S. field and plant capex')
    SweetwaterBuild = @(1, 0.72, 1.55, 'C,D', 'factor on Sweetwater growth capex')
    SweetwaterScale = @(1, 0.65, 1.25, 'C,D', 'factor on Sweetwater pounds')
    ConversionBuild = @(1, 0.72, 1.40, 'D', 'factor on conversion build capex')
    ConversionFee = @(30, 24, 47, 'D', 'USD/kgU conversion fee at P10')
    CanadaBuild = @(1, 0.74, 1.43, 'E', 'factor on Roughrider build capital')
    CanadaScale = @(1, 0.70, 1.12, 'E', 'factor on Roughrider delivered pounds')
    CanadaVariable = @(32, 25, 44, 'E', 'USD/lb Canadian variable cost')
    NwcDays = @(30, 15, 55, 'A-E', 'year-end receivable days')
    UsCarry = @(260.078, 150, 305, 'A-E', 'opening indefinite NOL million')
    LegacyClosure = @(2.5, 1.5, 5.0, 'A-E', 'USDm/year average legacy settlements')
    CycleDelivery = @(1, 0.70, 1.30, 'A-E', 'factor on P7 trough delivery volumes')
    EquityRealization = @(0.85, 0.65, 1.00, 'A-E', 'fraction of derived URC quote')
    Growth = @(0.025, 0.02, 0.035, 'A-E', 'terminal nominal growth')
    LiquidationOreRights = @(45, 15, 130, 'F', 'USDm liquidation rights and plant bids')
}
# Changes made after initial ranking and saved evidence questions.
$revised = @{ ExistingRamp = [decimal]0.92 }

function Get-ValueAt($values, [int]$index, [decimal]$fallback) {
    if ($index -lt $values.Count) { return [decimal]$values[$index] }
    return $fallback
}

function Get-Inputs([string]$name, [decimal]$value) {
    $assumptions = @{}
    foreach ($entry in $intervals.GetEnumerator()) { $assumptions[$entry.Key] = [decimal]$entry.Value[0] }
    if (!$Initial) {
        foreach ($entry in $revised.GetEnumerator()) { $assumptions[$entry.Key] = [decimal]$entry.Value }
    }
    if ($name) {
        if (!$assumptions.ContainsKey($name)) { throw "Unknown assumption $name" }
        $assumptions[$name] = $value
    }
    return $assumptions
}

function Get-Bridge($assumptions) {
    $stubOperating = $quarterOperatingUse * $elapsedDays / $stubQuarterDays
    $stubCapex = $quarterPpeUse * $elapsedDays / $stubQuarterDays
    $cash = $filedCash - $stubOperating - $stubCapex
    $urcQuote = $liquidHeadline - $filedCash - $listedSecurities - $openingBoughtPounds * $octUxCPrice
    $excess = $cash - $minimumCash + $listedSecurities + $urcQuote * $assumptions.EquityRealization
    $quarter2Pounds = [decimal]0.1175
    $stubPounds = $quarter2Pounds * $elapsedDays / $stubQuarterDays
    $period1Pounds = $quarter2Pounds * ($stubQuarterDays - $elapsedDays) / $stubQuarterDays +
        [decimal]0.1325 + [decimal]0.155 + [decimal]0.185 + [decimal]0.202 * $elapsedDays / $stubQuarterDays
    [pscustomobject]@{ Cash=$cash; StubCapex=$stubCapex; StubOperating=$stubOperating; Excess=$excess
        UrcQuote=$urcQuote; StubPounds=$stubPounds; Period1Pounds=$period1Pounds }
}

function Get-TaxCredit($taxBook, [decimal]$taxable, [int]$year) {
    for ($slot = 0; $slot -lt $taxBook.Count - 1; $slot++) {
        if ($slot + 1 -le $year) { $taxBook[$slot] = [decimal]0 }
    }
    if ($taxable -lt 0) {
        $taxBook[-1] -= $taxable
        return [decimal]0
    }
    $left = $taxable * $usNolLimit
    $used = [decimal]0
    for ($slot = 0; $slot -lt $taxBook.Count; $slot++) {
        $deduction = [Math]::Min([decimal]$taxBook[$slot], $left)
        $taxBook[$slot] -= $deduction
        $used += $deduction
        $left -= $deduction
    }
    return $used
}

function Get-Outcome([string]$id, $assumptions, [decimal]$rate, [switch]$NoBorrow, [switch]$LockRatios) {
    $path = $paths[$id]
    $bridge = Get-Bridge $assumptions
    if ($id -eq 'F') {
        # Conditional liquidation by P5. Collateral realizations included once within asset proceeds.
        $grossAssets = [decimal]10 + [decimal]25 + $assumptions.LiquidationOreRights
        $claims = [decimal]93.918 + [decimal]20 + [decimal]12
        $residual = $grossAssets - $claims
        $factor = [decimal]1
        for ($j = 0; $j -lt 5; $j++) { $factor /= (1 + $rate) }
        return [pscustomobject]@{ Id=$id; Name=$path.Name; Prob=[decimal]$path.Prob
            Raw=$residual * $factor / $shares; Value=[Math]::Max([decimal]0,$residual * $factor / $shares)
            RecoveryGross=$grossAssets; Claims=$claims; Residual=$residual; Rows=@() }
    }

    $loanShare = $openingDebt / ($roeBookLast - ($filedCash - $minimumCash) - $listedSecurities - [decimal]76.973)
    if ($NoBorrow) { $loanShare = [decimal]0 }
    $debt = $openingDebt
    $fixed = $openingFixed + $bridge.StubCapex
    $aro = $openingAro
    $wc = $minimumCash + $openingBoughtCost + $openingMineCost + $bridge.StubPounds * [decimal]30.91 +
        $openingSupplies + $openingOtherCurrent - $openingPayables - $openingOtherCurrentLiabilities
    $ownerCapital = $fixed + $openingOtherLongAssets + $wc - $openingOtherLongLiabilities - $aro - $debt
    $openingCapital = $ownerCapital
    $stockBought = $openingBoughtPounds
    $buyPerLb = $openingBoughtCost / $openingBoughtPounds

    $mineInventory = [ordered]@{
        WY=@{ Pounds=[decimal]0.389872 + $bridge.StubPounds * [decimal]0.67; Cost=[decimal]0 }
        TX=@{ Pounds=[decimal]0.049787 + $bridge.StubPounds * [decimal]0.33; Cost=[decimal]0 }
        SW=@{ Pounds=[decimal]0; Cost=[decimal]0 }
        CA=@{ Pounds=[decimal]0; Cost=[decimal]0 }
    }
    $mineInventory.WY.Cost = ($openingMineCost + $bridge.StubPounds * [decimal]30.91) * [decimal]0.87
    $mineInventory.TX.Cost = ($openingMineCost + $bridge.StubPounds * [decimal]30.91) * [decimal]0.13
    $canadaLosses = [decimal]0
    $taxBook = [decimal[]]::new(12)
    for ($j=0; $j -lt 5; $j++) { $taxBook[$j] = [decimal]$nearNol[$j] }
    for ($j=5; $j -lt 11; $j++) { $taxBook[$j] = $laterNol / 6 }
    $taxBook[11] = $assumptions.UsCarry

    $discount = [decimal]1
    $pvCash = [decimal]0
    $cumulativeSw = [decimal]0
    $cumulativeCa = [decimal]0
    $cumulativeCv = [decimal]0
    $longPrice = [decimal]90 + $assumptions.UraniumPrice
    $conversionFee = $assumptions.ConversionFee
    $lastRevenue = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $fadeRow = $null

    for ($p = 1; $p -le $path.Years; $p++) {
        $i = $p - 1
        $growth = $assumptions.Growth
        $price = Get-ValueAt $priceProfile $i ([decimal]0)
        if ($p -le 10) { $price += $assumptions.UraniumPrice }
        else {
            $longPrice *= 1 + $growth
            $conversionFee *= 1 + $growth
            $price = $longPrice
            if ($p -eq 15) { $price *= [decimal]0.93 }
            if ($p -eq 16) { $price *= [decimal]0.82 }
            if ($p -eq 17) { $price *= [decimal]0.91 }
        }

        $owned = Get-ValueAt $boughtProfile $i 0
        if ($id -eq 'B') { $owned = Get-ValueAt $path.OwnedBought $i 0 }
        $owned = [Math]::Min($stockBought,$owned)
        $stockBought -= $owned
        $trade = Get-ValueAt $path.BuyResell $i 0
        $sales = [ordered]@{
            WY=(Get-ValueAt $path.WY $i 0); TX=(Get-ValueAt $path.TX $i 0)
            SW=(Get-ValueAt $path.SW $i 0) * $assumptions.SweetwaterScale
            CA=(Get-ValueAt $path.CA $i 0) * $assumptions.CanadaScale
        }
        if ($p -ge 3 -and $id -ne 'B') {
            $sales.WY *= $assumptions.ExistingRamp
            $sales.TX *= $assumptions.ExistingRamp
        }
        if ($p -eq 7) {
            foreach ($site in @('WY','TX','SW','CA')) { $sales[$site] *= $assumptions.CycleDelivery }
            $trade *= $assumptions.CycleDelivery
        }

        $varRate = (Get-ValueAt $mineCashVar $i 25) + $assumptions.ISRVariable
        if ($p -gt 10) { $varRate += ($longPrice - 90 - $assumptions.UraniumPrice) * [decimal]0.28 }
        $rates = @{ WY=$varRate; TX=$varRate - [decimal]1; SW=$varRate + [decimal]2; CA=$assumptions.CanadaVariable }
        $mineSales = [decimal]0
        $mineProduced = [decimal]0
        $producedUs = [decimal]0
        $cashSoldMine = [decimal]0
        $mineInventoryEnd = [decimal]0
        $canadaCost = [decimal]0
        foreach ($site in @('WY','TX','SW','CA')) {
            $pounds = [decimal]$sales[$site]
            $balance = $mineInventory[$site]
            $stockRatio = [decimal]0.20
            if ($site -eq 'CA') { $stockRatio = [decimal]0.12 }
            $productionFloor = [decimal]0.65
            if ($id -eq 'B') { $productionFloor = [decimal]0.30 }
            $newPounds = [Math]::Max($pounds * $productionFloor, $pounds * (1 + $stockRatio) - $balance.Pounds)
            if ($p -eq 1 -and $site -eq 'WY') { $newPounds = $bridge.Period1Pounds * [decimal]0.69 }
            if ($p -eq 1 -and $site -eq 'TX') { $newPounds = $bridge.Period1Pounds * [decimal]0.31 }
            $available = $balance.Pounds + $newPounds
            $costAvailable = $balance.Cost + $newPounds * $rates[$site]
            $shippedCost = [decimal]0
            if ($available -gt 0) { $shippedCost = $costAvailable / $available * $pounds }
            $balance.Pounds = $available - $pounds
            $balance.Cost = $costAvailable - $shippedCost
            if ($balance.Pounds -lt 0 -or $balance.Cost -lt [decimal]-0.000001) { throw "Negative inventory $id / $p / $site" }
            $mineSales += $pounds
            $mineProduced += $newPounds
            if ($site -ne 'CA') { $producedUs += $newPounds }
            $cashSoldMine += $shippedCost
            $mineInventoryEnd += $balance.Cost
            if ($site -eq 'CA') { $canadaCost = $shippedCost }
        }

        $kg = Get-ValueAt $path.CV $i 0
        $cashTrade = $buyPerLb * $owned + ($price - $replenishSpread) * $trade
        $royalties = ($mineSales - $sales.CA) * $price * $baseRoyalty + $sales.CA * $price * $canadaRoyalty
        $mySite = $baseSite
        $myOffice = $baseOffice
        $mySbc = $baseSbc
        $myStudies = $baseStudies
        $myCap = $baseGrowthCapital
        if ($id -eq 'B') {
            $mySite = $path.Site
            $myOffice = $path.Office
            $mySbc = $path.Sbc
            $myStudies = $path.Studies
            $myCap = $path.Capital
        }
        $inflator = [decimal]1
        if ($p -gt 10) { $inflator = $longPrice / (90 + $assumptions.UraniumPrice) }
        $siteFixed = (Get-ValueAt $mySite $i 19) * $assumptions.SiteFixed * $inflator
        if ($sales.SW -gt 0) { $siteFixed += ($addOnSiteCost + $sales.SW * [decimal]2.2) * $inflator }
        $caFixed = [decimal]0
        if ($sales.CA -gt 0) { $caFixed = $canadaSite * [Math]::Min([decimal]1, $sales.CA / [decimal]2.5) * $inflator }
        if ($id -eq 'E' -and $p -eq 19) { $caFixed = [decimal]9 }
        $siteFixed += $caFixed
        $office = (Get-ValueAt $myOffice $i 26) * $assumptions.Office * $inflator
        if ($id -in @('C','D','E') -and $p -ge 4) { $office += [decimal]3 * $inflator }
        $sbc = (Get-ValueAt $mySbc $i 7.5) * $assumptions.StockComp * $inflator
        $studies = (Get-ValueAt $myStudies $i 8) * $assumptions.OtherStudies * $inflator
        $cvCost = [decimal]0
        if ($kg -gt 0) { $cvCost = ($kg * $conversionVariable + $conversionSite) * $inflator }
        if ($kg -eq 0 -and $p -le 2) { $cvCost = [decimal](10 - 3 * $p) }
        $cashCost = $cashSoldMine + $cashTrade + $royalties + $siteFixed + $office + $sbc + $studies + $cvCost

        $oreSales = ($mineSales + $owned + $trade) * $price
        $cvSales = $kg * $conversionFee
        $revenue = $oreSales + $cvSales
        $capSw = (Get-ValueAt $path.CapSW $i 0) * $assumptions.SweetwaterBuild
        $capCa = (Get-ValueAt $path.CapCA $i 0) * $assumptions.CanadaBuild
        $capCv = (Get-ValueAt $path.CapCV $i 0) * $assumptions.ConversionBuild
        $capExisting = (Get-ValueAt $myCap $i 5) * $assumptions.ExistingBuild
        $sustainUs = $producedUs * $assumptions.Sustaining * $inflator
        $sustainCa = $sales.CA * [decimal]7
        $sustainCv = $kg * $conversionSustain * $inflator
        $capex = $capExisting + $capSw + $capCa + $capCv + $sustainUs + $sustainCa + $sustainCv
        $daCore = [decimal]4 + ($sales.WY + $sales.TX) * $oreDaRate
        if ($id -eq 'B') { $daCore = [decimal]1.1 + ($sales.WY + $sales.TX) * [decimal]3.3 }
        $daSw = [Math]::Min($cumulativeSw / 12, $sales.SW * [decimal]10)
        $daCa = [Math]::Min($cumulativeCa, $sales.CA * [decimal]14)
        if ($id -eq 'E' -and $p -eq 19) { $daCa = $cumulativeCa }
        $daCv = [Math]::Min($cumulativeCv / 27, $kg * [decimal]6.5)
        $da = $daCore + $daSw + $daCa + $daCv
        $ebit = $revenue - $cashCost - $da

        $receivables = $revenue * $assumptions.NwcDays / 365
        $otherCurrent = [decimal]2.5 + $revenue * [decimal]0.018
        $supplies = [decimal]1.5 + $mineProduced * [decimal]0.7
        $inventory = $stockBought * $buyPerLb + $mineInventoryEnd + $supplies + $trade * ($price - $replenishSpread) * [decimal]0.15
        $payables = ($cashCost - $sbc) * [decimal]0.095 + [decimal]0.805
        $lastWc = $wc
        $wc = $minimumCash + $receivables + $otherCurrent + $inventory - $payables
        if ($LockRatios -and $p -gt $path.Fade) {
            $ebit = $revenue * $fadeRow.Margin
            $da = $revenue * $fadeRow.Da / $fadeRow.Revenue
            $capex = $revenue * $fadeRow.Capex / $fadeRow.Revenue
            $targetWc = $minimumCash + ($fadeRow.Wc - $minimumCash) * $revenue / $fadeRow.Revenue
            $wcDifference = $targetWc - $wc
            if ($wcDifference -gt 0) { $otherCurrent += $wcDifference } else { $payables -= $wcDifference }
            $wc = $targetWc
        }
        $deltaWc = $wc - $lastWc

        $otherNet = [Math]::Min($aro,$assumptions.LegacyClosure)
        if ($id -eq 'B' -and $p -ge 3 -and $p -le 7) { $otherNet = [Math]::Min($aro, $assumptions.LegacyClosure + [decimal]2) }
        if ($p -eq $path.Years) { $otherNet = $aro }
        $aro -= $otherNet
        $projectClosure = [decimal]0
        if ($id -eq 'E' -and $p -in @(16,17,18,19)) { $projectClosure = [decimal]8 }
        $ebit -= $projectClosure
        $canadaEbit = $sales.CA * $price * (1 - $canadaRoyalty) - $canadaCost - $caFixed - $daCa - $projectClosure
        if ($LockRatios -and $p -gt $path.Fade) {
            $canadaEbit = ($ebit + $projectClosure) * $sales.CA * $price / $revenue - $projectClosure
        }
        $usEbit = $ebit - $canadaEbit
        $interest = $debt * ($treasury + [decimal]0.04)
        $taxableUs = $usEbit - $interest + [decimal]0.45 * ($daCore + $daSw) -
            [decimal]0.55 * ($capExisting + $capSw + $sustainUs) - $otherNet
        $credit = Get-TaxCredit $taxBook $taxableUs $p
        $taxUS = [Math]::Max([decimal]0,$taxableUs - $credit) * $usTax
        $offsetCA = [Math]::Min($canadaLosses,[Math]::Max([decimal]0,$canadaEbit))
        $canadaLosses = $canadaLosses - $offsetCA + [Math]::Max([decimal]0,-$canadaEbit)
        $taxCA = [Math]::Max([decimal]0,$canadaEbit - $offsetCA) * $caTax
        $tax = $taxUS + $taxCA
        $income = $ebit - $interest - $tax
        $netInvestment = $capex - $da + $deltaWc + $otherNet
        $borrowing = [Math]::Max(-$debt,$loanShare * $netInvestment)
        $ownerFlow = $income - $netInvestment + $borrowing
        $debt += $borrowing
        $fixed += $capex - $da
        $cumulativeSw += $capSw - $daSw
        $cumulativeCa += $capCa - $daCa
        $cumulativeCv += $capCv - $daCv
        $ownerCapital += $income - $ownerFlow
        $assets = $minimumCash + $receivables + $otherCurrent + $inventory + $fixed + $openingOtherLongAssets
        $liabilities = $payables + $aro + $openingOtherLongLiabilities + $debt
        $balanceError = $assets - $liabilities - $ownerCapital
        if ([Math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Unbalanced $id / period $p, error $balanceError" }
        if ($fixed -lt 0 -or $tax -lt 0) { throw "Invalid balances in $id / period $p" }
        $discount /= 1 + $rate
        $pv = $ownerFlow * $discount
        $pvCash += $pv
        $yearGrowth = [decimal]0
        if ($lastRevenue -gt 0) { $yearGrowth = $revenue / $lastRevenue - 1 }
        $lastRevenue = $revenue
        $entry = [pscustomobject]@{
            P=$p; WY=$sales.WY; TX=$sales.TX; SW=$sales.SW; CA=$sales.CA; Trade=$owned+$trade; Kg=$kg
            OrePrice=$price; ConvFee=$conversionFee; Produced=$mineProduced; Revenue=$revenue
            SiteVariable=$cashSoldMine; TradeCost=$cashTrade; Royalty=$royalties; SiteFixed=$siteFixed
            Office=$office; Sbc=$sbc; Studies=$studies; ConvCost=$cvCost; Da=$da; Ebit=$ebit
            Margin=$ebit/$revenue; UsEbit=$usEbit; CaEbit=$canadaEbit; Tax=$tax; Credit=$credit
            Interest=$interest; Income=$income; Capex=$capex; DeltaWc=$deltaWc; Other=$otherNet; Borrow=$borrowing; Ocf=$ownerFlow; Pv=$pv
            Cash=$minimumCash; Receivables=$receivables; Inventory=$inventory; OtherCurrent=$otherCurrent; Payables=$payables
            Fixed=$fixed; OtherLongAssets=$openingOtherLongAssets; OtherLongLiabilities=$openingOtherLongLiabilities
            Aro=$aro; Debt=$debt; Equity=$ownerCapital; Assets=$assets; Liabilities=$liabilities
            Wc=$wc; Growth=$yearGrowth; Balance=$balanceError
        }
        if ($p -eq $path.Fade) { $fadeRow = $entry }
        $rows.Add($entry)
    }

    $last = $rows[$rows.Count - 1]
    $g = $assumptions.Growth
    $rNew = $rate
    $nextEbit = $last.Ebit * (1 + $g)
    $nextTax = [Math]::Max([decimal]0,$nextEbit) * $usTax
    $nextNopat = $nextEbit - $nextTax
    $nextIncome = $nextNopat - $debt * ($treasury + [decimal]0.04) * (1 - $usTax)
    $nextInvestment = $g / $rNew * $nextNopat
    $nextOwner = $nextIncome - $nextInvestment + $loanShare * $nextInvestment
    if ($rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $terminal = $nextOwner / ($rate - $g)
    $pvTerminal = $terminal * $discount
    $raw = ($pvCash + $pvTerminal + $bridge.Excess) / $shares
    [pscustomobject]@{ Id=$id; Name=$path.Name; Prob=[decimal]$path.Prob; Rows=$rows.ToArray()
        Years=$path.Years; Fade=$path.Fade; Rate=$rate; R=$rNew; G=$g; L=$loanShare; OpeningCapital=$openingCapital
        P5=$rows[4].Revenue; P10=$rows[9].Revenue; PV=$pvCash; PVTerminal=$pvTerminal; Excess=$bridge.Excess
        NextEbit=$nextEbit; NextTax=$nextTax; Nopat=$nextNopat; NextIncome=$nextIncome; Reinvestment=$nextInvestment
        NextOwner=$nextOwner; Terminal=$terminal; Raw=$raw; Value=[Math]::Max([decimal]0,$raw) }
}

function Get-All($assumptions, [decimal]$rate, [switch]$NoBorrow, [switch]$LockRatios) {
    foreach ($id in $paths.Keys) { Get-Outcome $id $assumptions $rate -NoBorrow:$NoBorrow -LockRatios:$LockRatios }
}
function Get-Weighted($values) {
    $total = [decimal]0
    foreach ($valuation in $values) { $total += $valuation.Prob * $valuation.Value }
    return $total
}

$check = [decimal]121
for ($j=0; $j -lt 2; $j++) { $check /= [decimal]1.1 }
if ([Math]::Abs($check - [decimal]100) -gt [decimal]0.000001) { throw 'Known discount check failed.' }
$prob = [decimal]0
foreach ($id in $paths.Keys) { $prob += [decimal]$paths[$id].Prob }
if ($prob -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$inputs = Get-Inputs $OverrideName $OverrideValue
$values = @(Get-All $inputs $baseRate)

switch ($Mode) {
    'Objects' { $values }
    'Summary' {
        $bridge = Get-Bridge $inputs
        'r={0:P4}; g={1:P3}; Cash={2:N6}; Cash bridge={3:N6}; URC quoted proxy={4:N6}; Excess={5:N6}; Shares={6:N6}' -f $baseRate,$inputs.Growth,$bridge.Cash,($bridge.StubOperating+$bridge.StubCapex),$bridge.UrcQuote,$bridge.Excess,$shares
        'Weighted {0:N8}' -f (Get-Weighted $values)
        foreach ($v in $values) {
            '{0} {1:P0} P5 {2:N3} P10 {3:N3} PV owner {4:N3} PV terminal {5:N3} raw {6:N6} floor {7:N6} E-term {8:N3} reinv {9:N3}' -f $v.Id,$v.Prob,$v.P5,$v.P10,$v.PV,$v.PVTerminal,$v.Raw,$v.Value,$v.Nopat,$v.Reinvestment
        }
    }
    'Schedules' {
        foreach ($v in $values) {
            if ($v.Id -eq 'F') { continue }
            "### $($v.Id) $($v.Name)"
            '| P | WY | TX | SW | CA | Trade | Conv kg | Ore $/lb | Revenue | EBIT | Margin | Tax | Net income | D&A | Capex | WC investment | Other | Net debt | Owner CF | PV |'
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($z in $v.Rows) {
                '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N1} | {9:N1} | {10:P1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N1} |' -f $z.P,$z.WY,$z.TX,$z.SW,$z.CA,$z.Trade,$z.Kg,$z.OrePrice,$z.Revenue,$z.Ebit,$z.Margin,$z.Tax,$z.Income,$z.Da,$z.Capex,$z.DeltaWc,$z.Other,$z.Borrow,$z.Ocf,$z.Pv
            }
            '| P | Net WC | Fixed/mineral net | Other op assets | Operating assets | Operating liabilities | ARO included | Owner capital | Closing debt |'
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($z in $v.Rows) {
                '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} |' -f $z.P,$z.Wc,$z.Fixed,$z.OtherLongAssets,$z.Assets,($z.Liabilities-$z.Debt),$z.Aro,$z.Equity,$z.Debt
            }
        }
    }
    'Ranges' {
        foreach ($entry in $intervals.GetEnumerator()) {
            $low = Get-Weighted @(Get-All (Get-Inputs $entry.Key $entry.Value[1]) $baseRate)
            $high = Get-Weighted @(Get-All (Get-Inputs $entry.Key $entry.Value[2]) $baseRate)
            [pscustomobject]@{ Assumption=$entry.Key; Outcomes=$entry.Value[3]; Base=$inputs[$entry.Key]
                Low=$entry.Value[1]; High=$entry.Value[2]; ValueLow=$low; ValueHigh=$high
                Swing=[Math]::Abs($high-$low) }
        }
    }
    'Sensitivity' {
        $down = @(Get-All $inputs ($baseRate - [decimal]0.01))
        $up = @(Get-All $inputs ($baseRate + [decimal]0.01))
        $unlevered = @(Get-All $inputs $baseRate -NoBorrow)
        $locked = @(Get-All $inputs $baseRate -LockRatios)
        for ($k=0; $k -lt $values.Count; $k++) {
            [pscustomobject]@{ ID=$values[$k].Id; Base=$values[$k].Value; Minus100=$down[$k].Value; Plus100=$up[$k].Value
                NoBorrow=$unlevered[$k].Value; Frozen=$locked[$k].Value; FrozenRaw=$locked[$k].Raw }
        }
        [pscustomobject]@{ ID='Weighted'; Base=(Get-Weighted $values); Minus100=(Get-Weighted $down); Plus100=(Get-Weighted $up)
            NoBorrow=(Get-Weighted $unlevered); Frozen=(Get-Weighted $locked) }
    }
}



