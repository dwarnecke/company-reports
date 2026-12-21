[CmdletBinding()]
param(
    [ValidateSet('Initial','Final')][string]$Version = 'Final',
    [switch]$WriteTables
)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$rate = $treasury + $erp
$shares = [decimal]572.584966
$minimumCash = [decimal]77
$excessAssets = [decimal]0
$debtCarrying = [decimal]7645
$debtPrincipal = [decimal]7712
$financeLeases = [decimal]402
$supplierFinancing = [decimal]19
$mineOption = [decimal]16
$reportedEquity = [decimal]5966
$minorityEquity = [decimal]279
$currentFinanceLease = [decimal]67
$openingWorking = [decimal](2159 + 4694 + 174 - 2327 - 527 - 310 - 628) + $currentFinanceLease + $supplierFinancing - $mineOption
$openingPpe = [decimal]9186
$openingIntangible = [decimal]1041
$capital = $debtCarrying + $financeLeases + $supplierFinancing + $reportedEquity - $mineOption
$leverage = ($debtCarrying + $financeLeases + $supplierFinancing) / $capital
$stub = [decimal]15 / 92
$yearWeight = [decimal]350 / 365
$q4 = @{ Volume=4.10d; Hrc=1110d; SteelPrice=1240d; Revenue=5720d; Other=170d; Ebit=465d; Dep=250d; Intang=30d; Capex=215d; Wc=0d; OtherCash=30d }
$remainingHedgeWeight = [decimal]273 / 365
$salesHedge = 130d * $remainingHedgeWeight
$purchaseHedge = 51d * $remainingHedgeWeight

$base = [ordered]@{
    DomesticPrice=0d; ImportPrice=0d; ScarcityPrice=0d; SurplusPrice=0d
    FeedCost=350d; ConversionCost=268d; FixedCost=2940d; QualitySpread=235d
    VolumeScale=1d; Maintenance=1d; Cycle=1d; CouponShift=0d; Growth=0.02d
    NOL=1050d; InventoryDays=94d; Grants=575d; Bridge=230d
    ConversionFade=1d; CycleReserve=275d; LegacyScale=1d; AllianceFunding=250d; DomesticTax=.257d
}
$ranges = [ordered]@{
    DomesticPrice=@(-65d,75d); ImportPrice=@(-70d,65d); ScarcityPrice=@(-90d,100d)
    SurplusPrice=@(-75d,70d); FeedCost=@(320d,385d); ConversionCost=@(243d,303d)
    FixedCost=@(2650d,3250d); QualitySpread=@(195d,280d); VolumeScale=@(0.94d,1.07d)
    Maintenance=@(0.86d,1.18d); Cycle=@(0.83d,1.18d); CouponShift=@(-0.0075d,0.0125d)
    Growth=@(0.015d,0.025d); NOL=@(650d,1450d); InventoryDays=@(85d,102d)
    Grants=@(75d,575d); Bridge=@(80d,390d)
    ConversionFade=@(.86d,1.14d); CycleReserve=@(175d,425d); LegacyScale=@(.7d,1.3d)
    AllianceFunding=@(125d,375d); DomesticTax=@(.245d,.275d)
}

# End-of-window sales/cost drivers for P1 to P10. P1 represents the 2027
# component and is combined with the last 15 days of Q4 2026 below.
# Steel tons are short tons. HRC, auto premium and cost adjustments are USD/ton.
# Canada share affects both regional pricing and the BF/EAF input recipe.
$cases = [ordered]@{
 A=@{ Name='Domestic Replacement'; Probability=.40d; Price='DomesticPrice'; Target=@(20480d,22038d)
     Vol=17,16.3,14.45,15.55,16.5,16.62,17.05,17.1,17.13,17.25
     Hrc=1135,965,825,895,942,955,1002,1005,1015,1035
     Auto=.29,.29,.30,.30,.30,.30,.30,.30,.30,.30; Can=.16,.16,.15,.15,.15,.15,.15,.15,.15,.15
     Mix=3,22,82,23,14,14,15,10,0,0; Input=7,0,-18,-10,-4,-5,-7,-9,-11,-12
     Fixed=0,90,120,75,0,-20,-35,-58,-75,-95; Gross=800,1050,1070,845,845,860,875,0,0,0
     Other=20,23,35,30,20,20,20,20,20,20; Ext=1480,1250,1090,1275,1420,1450,1550,1510,1520,1540
     Tool=665,620,555,610,655,665,680,690,700,715; Spread=.069,.070,.071,.071,.070,.070,.069,.069,.069,.069 }
 B=@{ Name='Import Parity'; Probability=.20d; Price='ImportPrice'; Target=@(16693d,16850d)
     Vol=17,15.9,14.2,14.95,15.25,15.05,15.05,14.98,14.95,15
     Hrc=1135,920,775,818,845,853,866,875,884,897
     Auto=.29,.30,.31,.32,.32,.32,.32,.32,.32,.32; Can=.16,.15,.15,.15,.15,.15,.14,.14,.14,.14
     Mix=3,28,84,22,3,0,0,-2,-3,-4; Input=7,-8,-30,-28,-32,-35,-40,-46,-49,-52
     Fixed=0,120,130,60,-190,-340,-490,-645,-785,-885; Gross=795,1035,960,750,730,740,755,0,0,0
     Other=20,30,100,95,40,25,20,20,20,20; Ext=1480,1180,1040,1170,1250,1260,1280,1300,1320,1340
     Tool=665,605,530,590,630,640,645,660,665,680; Spread=.069,.076,.087,.088,.086,.085,.084,.083,.083,.083 }
 C=@{ Name='Constrained Supply'; Probability=.10d; Price='ScarcityPrice'; Target=@(24870d,26780d)
     Vol=17,16.9,14.9,16.25,17.25,17.5,17.8,17.92,17.99,18
     Hrc=1135,1090,825,1010,1180,1190,1220,1240,1260,1280
     Auto=.29,.29,.30,.29,.29,.29,.29,.29,.29,.29; Can=.16,.16,.15,.15,.15,.15,.15,.15,.15,.15
     Mix=3,16,78,24,0,3,6,3,0,-4; Input=7,30,0,19,36,40,48,49,50,51
     Fixed=0,125,150,130,150,165,180,186,191,196; Gross=845,1135,1160,970,1055,1080,1095,0,0,0
     Other=20,23,35,27,23,23,23,23,23,23; Ext=1480,1390,1120,1410,1510,1540,1580,1620,1660,1700
     Tool=665,650,565,635,685,695,710,720,730,745; Spread=.069,.070,.071,.069,.067,.066,.066,.066,.066,.066 }
 D=@{ Name='Qualification Erodes'; Probability=.10d; Price='DomesticPrice'; Target=@(17452d,16430d)
     Vol=17,16.15,14.15,14.6,14.4,14.05,13.75,13.48,13.28,13.30
     Hrc=1135,965,825,895,942,955,1002,1005,1015,1035
     Auto=.29,.27,.27,.24,.22,.20,.18,.16,.14,.14; Can=.16,.16,.15,.15,.15,.15,.15,.15,.15,.15
     Mix=3,20,72,15,0,-6,-13,-18,-22,-24; Input=7,2,-15,-13,-7,-8,-11,-13,-16,-17
     Fixed=0,120,175,100,-75,-235,-415,-575,-710,-810; Gross=800,975,1000,785,750,735,725,0,0,0
     Other=20,25,90,125,125,115,95,75,45,29; Ext=1480,1240,1030,1150,1230,1200,1195,1180,1170,1185
     Tool=665,615,535,580,610,600,595,605,615,625; Spread=.069,.074,.080,.082,.082,.082,.081,.081,.081,.081 }
 E=@{ Name='Commercial Alliance'; Probability=.05d; Price='DomesticPrice'; Target=@(22284d,24960d)
     Vol=17,16.55,14.65,16.3,17.4,17.95,18.45,18.72,18.89,19
     Hrc=1135,965,825,895,942,955,1002,1005,1015,1035
     Auto=.29,.29,.31,.32,.32,.33,.34,.34,.34,.34; Can=.16,.16,.15,.15,.15,.15,.15,.15,.15,.15
     Mix=3,25,88,46,45,44,38,36,29,25; Input=7,0,-18,-13,-11,-12,-14,-15,-17,-18
     Fixed=0,100,135,138,116,103,102,87,75,64; Gross=825,1090,1150,965,925,925,905,0,0,0
     Other=20,28,35,30,24,22,22,22,22,22; Ext=1480,1255,1100,1335,1495,1550,1610,1650,1690,1710
     Tool=665,622,575,665,695,710,730,750,765,780; Spread=.069,.071,.071,.070,.069,.068,.068,.068,.068,.068 }
 F=@{ Name='Creditor Restructuring'; Probability=.05d }
 G=@{ Name='Canadian Curtailment'; Probability=.05d; Price='DomesticPrice'; Target=@(18278d,19200d)
     Vol=17,15.95,14.1,14.25,14.8,14.8,14.9,14.95,14.98,15
     Hrc=1135,965,825,895,942,955,1002,1005,1015,1035
     Auto=.29,.30,.32,.32,.33,.33,.33,.33,.33,.33; Can=.16,.13,.10,.085,.08,.08,.08,.08,.08,.08
     Mix=3,15,72,8,-8,-8,-8,-10,-10,-10; Input=7,5,-8,0,-1,-9,-13,-16,-20,-23
     Fixed=0,150,130,-60,-285,-380,-455,-520,-580,-615; Gross=800,940,950,750,755,770,790,0,0,0
     Other=20,120,150,115,70,52,40,36,34,34; Ext=1480,1200,950,1120,1200,1220,1240,1260,1280,1300
     Tool=665,605,545,580,615,635,650,660,675,690; Spread=.069,.075,.081,.083,.081,.080,.079,.079,.079,.079 }
 H=@{ Name='Domestic Surplus'; Probability=.05d; Price='SurplusPrice'; Target=@(18590d,18218d)
     Vol=17,16.2,14.4,15.1,15.8,15.75,15.55,15.38,15.28,15.30
     Hrc=1135,965,820,872,903,901,910,915,924,941
     Auto=.29,.29,.30,.30,.31,.31,.31,.31,.31,.31; Can=.16,.16,.15,.15,.15,.15,.15,.15,.15,.15
     Mix=3,24,82,23,1,-3,-5,-8,-9,-11; Input=7,0,-20,-14,-19,-24,-28,-30,-34,-38
     Fixed=0,90,120,55,-95,-210,-335,-475,-600,-685; Gross=800,1000,980,790,785,790,795,0,0,0
     Other=20,23,38,38,80,70,60,45,30,25; Ext=1480,1240,1070,1240,1340,1350,1350,1345,1350,1360
     Tool=665,615,545,600,640,650,655,660,675,690; Spread=.069,.072,.076,.077,.078,.078,.078,.078,.078,.078 }
}

# Reconcile the recipe to Q3 2026 segment cash COGS. The residual covers
# shop/finishing labor, non-recipe consumables, purchased semifinished steel,
# freight and insurance that public filings do not break out per ton.
# The downsized cases sell a greater proportion from efficient retained lines.
$millCost = @{
 A=@(224d,200d,158d,149d,134d,128d,123d,117d,112d,108d)
 B=@(224d,191d,146d,119d,96d,83d,75d,65d,59d,55d)
 C=@(224d,205d,158d,165d,154d,149d,146d,145d,144d,142d)
 D=@(224d,199d,153d,130d,109d,91d,81d,71d,62d,56d)
 E=@(224d,205d,157d,146d,131d,121d,117d,111d,107d,104d)
 G=@(224d,196d,154d,128d,110d,97d,88d,81d,76d,72d)
 H=@(224d,197d,155d,138d,115d,102d,92d,79d,72d,67d)
}

# Final evidence revisions. First execute and retain the Initial screening.
if ($Version -eq 'Final') {
    # Benchmarked to the disclosed BF recipe and indications for delivered coal,
    # scrap and gas. Captive pellet cost remains an estimate.
    $base.FeedCost = 360d
}

function Copy-Inputs($inputs) {
    $copy = @{}
    foreach ($key in $inputs.Keys) { $copy[$key] = $inputs[$key] }
    return $copy
}

function Get-Recovery([decimal]$r) {
    # Stressed, 2029 estate in USD millions. Net realizable amounts before
    # distribution, with liabilities/administration excluded from asset marks.
    $assets = [decimal](85 + 1200 + 1900 + 4000 + 200)
    $claims = [decimal](8700 + 620 + 740)
    return [pscustomobject]@{
        Assets=$assets; Claims=$claims; Residual=$assets-$claims
        Raw=($assets-$claims) / ($shares * (1d+$r) * (1d+$r) * (1d+$r))
    }
}

function Get-Scenario($id, $inputs, [decimal]$r, [bool]$noNewDebt, [bool]$holdRatios) {
    $c = $cases[$id]
    if ($id -eq 'F') {
        $recovery = Get-Recovery $r
        return [pscustomobject]@{ Id=$id; Raw=$recovery.Raw; Value=0d; Recovery=$recovery }
    }
    $debt = $debtPrincipal + $financeLeases + $supplierFinancing - $inputs.Bridge
    $working = $openingWorking
    $ppe = $openingPpe + (1d-$stub)*($q4.Capex-($q4.Dep-$q4.Intang))
    $intang = $openingIntangible - (1d-$stub)*$q4.Intang
    $otherNet = $capital + ($debtPrincipal-$debtCarrying) - $minimumCash - $openingWorking - $openingPpe - $openingIntangible
    $otherNet += (1d-$stub)*$q4.OtherCash
    $common = $minimumCash + $working + $ppe + $intang + $otherNet - $debt - $minorityEquity
    $nol = $inputs.NOL
    $discount = 1d
    $priceLevel = 1d
    $pv = 0d
    $unleveredPv = 0d
    $rows = @()
    $lend = $leverage
    if ($noNewDebt) { $lend = 0d }

    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $cycleWeight = @(0d,.55d,1d,.55d,0d,0d,0d,0d,0d,0d)[$i]
        $matureWeight = @(0d,.15d,.35d,.65d,1d,1d,1d,1d,1d,1d)[$i]
        $priceLevel *= 1.02d
        $tons = [decimal]$c.Vol[$i] * (1d+($inputs.VolumeScale-1d)*$matureWeight)
        $tons -= 2.55d*$cycleWeight*($inputs.Cycle-1d)
        $hrc = [decimal]$c.Hrc[$i] + $inputs[$c.Price]*$matureWeight - 290d*$cycleWeight*($inputs.Cycle-1d)
        $autoShare = [decimal]$c.Auto[$i]
        $canadaShare = [decimal]$c.Can[$i]
        $otherGrade = 101d + [decimal]$c.Mix[$i]
        $canadaDiscount = 75d
        if ($id -eq 'G' -and $p -in 2,3,4) { $canadaDiscount = 115d }
        $autoTons = $tons*$autoShare
        $canadaTons = $tons*$canadaShare
        $usOtherTons = $tons-$autoTons-$canadaTons
        $resetLag = @(0d,35d,115d,40d,0d,0d,0d,0d,0d,0d)[$i]
        $autoRevenue = $autoTons*($hrc+$otherGrade+$inputs.QualitySpread+$resetLag)
        $usOtherRevenue = $usOtherTons*($hrc+$otherGrade)-$autoTons*$resetLag
        $canadaRevenue = $canadaTons*($hrc+$otherGrade-$canadaDiscount)
        $steelSales = $autoRevenue+$usOtherRevenue+$canadaRevenue
        $metallics = [decimal]$c.Ext[$i] * (1d+($inputs.VolumeScale-1d)*$matureWeight*0.55d)
        $metallics -= $metallics * .23d*$cycleWeight*($inputs.Cycle-1d)
        # Category tons are delivery proxies, calibrated to the disclosed
        # aggregate third-party sales. Price ratios are estimates, not quotes.
        $pelletPrice = 126d*$priceLevel
        $hbiPrice = 380d*$priceLevel
        $scrapPrice = 360d*$priceLevel+[decimal]$c.Input[$i] / 2d
        $cokePrice = 380d*$priceLevel
        $pelletTons = $metallics*.20d/$pelletPrice
        $hbiTons = $metallics*.22d/$hbiPrice
        $scrapTons = $metallics*.34d/$scrapPrice
        $cokeTons = $metallics*.15d/$cokePrice
        $otherFeed = $metallics*.09d
        $metallics = $pelletTons*$pelletPrice+$hbiTons*$hbiPrice+$scrapTons*$scrapPrice+$cokeTons*$cokePrice+$otherFeed
        $tool = [decimal]$c.Tool[$i]
        $sales = $steelSales+$metallics+$tool
        $otherMargin = 0.052d
        if ($p -in 2,3,4) { $otherMargin = .035d }
        $toolEbit = $tool*$otherMargin
        $bfFraction = 0.91d + ($canadaShare-.15d)*0.35d - ([decimal]$i*.005d)
        $bfInput = $inputs.FeedCost
        $eafInput = $inputs.FeedCost-31d
        $feed = $tons*(($bfFraction*$bfInput + (1d-$bfFraction)*$eafInput)*$priceLevel+[decimal]$c.Input[$i])
        $residualCost = $millCost[$id][0] - ($millCost[$id][0]-$millCost[$id][$i])*$inputs.ConversionFade
        $costBasis = $tons*$residualCost
        $conversion = $tons*$inputs.ConversionCost*$priceLevel + $costBasis
        $fixed = $inputs.FixedCost*$priceLevel+[decimal]$c.Fixed[$i]
        $costMetallics = $metallics*.895d
        $sbc = 62d*$priceLevel
        $overhead = 389d*$priceLevel+$sbc
        $cycleReserve = @(0d,0d,0d,0d,0d,0d,0d,115d,210d,275d)[$i]*$inputs.CycleReserve/275d
        $coreDda = 745d + .024d*$ppe
        $intAm = 126d
        if ($intAm -gt $intang) { $intAm = $intang }
        $dda = $coreDda + $intAm
        $gross = [decimal]$c.Gross[$i]
        $otherCash = [decimal]$c.Other[$i]*$inputs.LegacyScale
        $maintenanceShare = @(650d,720d,690d,705d,715d,735d,760d,790d,820d,850d)[$i]
        $grant = @(0d,.30d,.40d,.30d,0d,0d,0d,0d,0d,0d)[$i]*$inputs.Grants
        # Partner funding is in contractual net project outlay, with no sale proceeds.
        $partner = 0d
        if ($id -eq 'E') { $partner = @(0d,60d,85d,65d,40d,0d,0d,0d,0d,0d)[$i]*$inputs.AllianceFunding/250d }
        $otherCash -= $grant + $partner
        $ebit = $steelSales+$metallics-$feed-$conversion-$fixed-$costMetallics-$overhead-$cycleReserve-$dda+$toolEbit
        $interestRate = [decimal]$c.Spread[$i]
        if ($p -ge 2) { $interestRate += $inputs.CouponShift }

        if ($p -eq 1) {
            $tons = $tons*$yearWeight + $q4.Volume*$stub
            $hrc = $hrc*$yearWeight + $q4.Hrc*15d/365d
            $autoTons = $autoTons*$yearWeight + $q4.Volume*$stub*.29d
            $canadaTons = $canadaTons*$yearWeight + $q4.Volume*$stub*.16d
            $usOtherTons = $tons-$autoTons-$canadaTons
            $autoRevenue = $autoRevenue*$yearWeight + $q4.Volume*$stub*.29d*($q4.SteelPrice+170d)
            $canadaRevenue = $canadaRevenue*$yearWeight + $q4.Volume*$stub*.16d*($q4.SteelPrice-100d)
            $steelSales = $steelSales*$yearWeight + $q4.Volume*$q4.SteelPrice*$stub
            $usOtherRevenue = $steelSales-$autoRevenue-$canadaRevenue
            $periodMetallics = $metallics*$yearWeight + ($q4.Revenue-$q4.Other-$q4.Volume*$q4.SteelPrice)*$stub
            $periodMixFactor = $periodMetallics/$metallics
            $pelletTons *= $periodMixFactor
            $hbiTons *= $periodMixFactor
            $scrapTons *= $periodMixFactor
            $cokeTons *= $periodMixFactor
            $otherFeed *= $periodMixFactor
            $metallics = $periodMetallics
            $tool = $tool*$yearWeight + $q4.Other*$stub
            $toolEbit = $toolEbit*$yearWeight + $q4.Other*.052d*$stub
            $sales = $steelSales+$metallics+$tool
            $ebit = $ebit*$yearWeight + $q4.Ebit*$stub
            $dda = $dda*$yearWeight + $q4.Dep*$stub
            $intAm = $intAm*$yearWeight + $q4.Intang*$stub
            $gross = $gross*$yearWeight + $q4.Capex*$stub
            $maintenanceShare *= $yearWeight
            $otherCash = $otherCash*$yearWeight + $q4.OtherCash*$stub
            $feed *= $yearWeight
            $conversion *= $yearWeight
            $costBasis *= $yearWeight
            $fixed *= $yearWeight
            $sbc *= $yearWeight
            $overhead *= $yearWeight
            $costMetallics *= $yearWeight
            # Allocate the Q4 steel costs using P1 cost mix, preserving filed guidance anchor.
            $stubCosts = ($q4.Revenue-$q4.Other-($q4.Ebit-$q4.Other*.052d)-$q4.Dep)*$stub
            $currentCosts = $feed+$conversion+$fixed+$overhead+$costMetallics
            $stubMultiplier = 1d+$stubCosts/$currentCosts
            $feed *= $stubMultiplier
            $conversion *= $stubMultiplier
            $costBasis *= $stubMultiplier
            $fixed *= $stubMultiplier
            $overhead *= $stubMultiplier
            $sbc *= $stubMultiplier
            $costMetallics *= $stubMultiplier
            # Q4 guidance incorporates then-current hedges. Charge the remaining
            # estimated cash reclassifications for January to September.
            $usOtherRevenue -= $salesHedge
            $steelSales -= $salesHedge
            $sales -= $salesHedge
            $feed += $purchaseHedge
            $ebit -= $salesHedge+$purchaseHedge
        }

        # Domestic tooling/stamping, tubular and Europe use volume indices
        # because the filing reports no separately priced unit series.
        $toolIndex = $tool*.50d/(332.5d*$priceLevel)
        $tubeIndex = $tool*.25d/(166.25d*$priceLevel)
        $europeIndex = $tool*.25d/(166.25d*$priceLevel)
        $toolingSales = $toolIndex*332.5d*$priceLevel
        $tubularSales = $tubeIndex*166.25d*$priceLevel
        $europeSales = $europeIndex*166.25d*$priceLevel

        $variableCashCost = $feed+$conversion+$costMetallics+$tool*(1d-$otherMargin)
        $inventoryDays = $inputs.InventoryDays + 6d*$cycleWeight
        $ar = $sales*39d/365d
        $inventory = ($variableCashCost+$fixed)*$inventoryDays/365d
        $payables = ($variableCashCost+$fixed)*46d/365d
        $otherWorking = -$sales*.06433d
        $nextWorking = $ar+$inventory-$payables+$otherWorking
        if ($holdRatios -and $p -ge 8) {
            $prior = $rows[6]
            $ebit = $sales*$prior.Ebit/$prior.Sales
            $dda = $sales*$prior.Dda/$prior.Sales
            $gross = $sales*$prior.Capex/$prior.Sales
            $heldWorking = $sales*$prior.Working/$prior.Sales
            $otherWorking += $heldWorking-$nextWorking
            $nextWorking = $heldWorking
        }
        $wcInvestment = $nextWorking-$working

        $taxRate = $inputs.DomesticTax
        $taxableInterest = $debt*$interestRate
        $pretax = $ebit-$taxableInterest
        # Shield restrictions, local levies and valuation allowances make tax
        # payable even while the forecast uses a model US NOL balance.
        $usIncome = $pretax*(1d-$canadaShare)
        $caIncome = $pretax*$canadaShare
        $potentialShield = [math]::Max(0d,$usIncome*.65d)
        $shield = [math]::Min($nol,$potentialShield)
        $nol -= $shield
        if ($usIncome -lt 0d -and $p -lt 7) { $nol += -$usIncome*.55d }
        if ($p -eq 10) { $nol = 0d }
        $tax = [math]::Max(0d,($usIncome-$shield)*$taxRate+[math]::Max(0d,$caIncome)*.265d)
        $nci = 44d*$priceLevel
        $ni = $pretax-$tax-$nci
        if (-not ($holdRatios -and $p -ge 8)) {
            $gross += $maintenanceShare*($inputs.Maintenance-1d)
            if ($p -ge 8) {
                # Phase to the chosen return on capital and cycle-average cash
                # economics. Prevent shrinking real plant through the endpoint.
                $cycleNopat = [math]::Max(0d,$ebit*(1d-$taxRate))
                $terminalInvestment = $cycleNopat*$inputs.Growth/$r
                $blend = @(0d,0d,0d,0d,0d,0d,0d,.50d,.75d,1d)[$i]
                $floorCapex = $dda + [math]::Max(0d,$terminalInvestment-$wcInvestment-$otherCash)
                $normalCapex = $maintenanceShare*$inputs.Maintenance + 90d
                $gross = $normalCapex*(1d-$blend) + $floorCapex*$blend
            }
        }
        $investment = $gross-$dda+$wcInvestment+$otherCash
        $borrowing = $lend*$investment
        $ownerCash = $ni-$investment+$borrowing
        $discount *= 1d+$r
        $periodPv = $ownerCash/$discount
        $pv += $periodPv
        $operatingCash = $ebit-[math]::Max(0d,$ebit*$taxRate)-$nci-$investment
        $unleveredPv += $operatingCash/$discount
        $ppe += $gross-($dda-$intAm)
        $intang -= $intAm
        $working = $nextWorking
        $otherNet += $otherCash
        $debt += $borrowing
        $common += $ni-$ownerCash
        $bookAssets = $minimumCash+$working+$ppe+$intang+$otherNet
        $bookFunding = $debt+$common+$minorityEquity
        if ([math]::Abs($bookAssets-$bookFunding) -gt .000001d) { throw "Unbalanced $id $p" }
        if ([math]::Abs($ebit-($steelSales+$metallics-$feed-$conversion-$fixed-$costMetallics-$overhead-$cycleReserve-$dda+$toolEbit)) -gt .001d -and -not ($holdRatios -and $p -ge 8)) { throw "Margin does not build for $id $p" }
        $rows += [pscustomobject]@{
            Case=$id; P=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Tons=$tons; Hrc=$hrc; Price=$steelSales/$tons; AutoTons=$autoTons; CanadaTons=$canadaTons; USOtherTons=$usOtherTons
            AutoRevenue=$autoRevenue; CanadaRevenue=$canadaRevenue; USOtherRevenue=$usOtherRevenue
            PelletTons=$pelletTons; PelletPrice=$pelletPrice; HbiTons=$hbiTons; HbiPrice=$hbiPrice
            ScrapTons=$scrapTons; ScrapPrice=$scrapPrice; CokeTons=$cokeTons; CokePrice=$cokePrice; OtherFeed=$otherFeed
            Tooling=$toolingSales; Tubular=$tubularSales; Europe=$europeSales
            SteelProducts=$steelSales; Metallics=$metallics; Steelmaking=$steelSales+$metallics; OtherBus=$tool; Sales=$sales
            Feed=$feed; Conversion=$conversion; MillBasis=$costBasis; Fixed=$fixed; MetalCosts=$costMetallics; Overhead=$overhead; SBC=$sbc
            CycleReserve=$cycleReserve; ToolEbit=$toolEbit; Ebit=$ebit; Margin=$ebit/$sales; Dda=$dda; Capex=$gross
            Receivables=$ar; Inventory=$inventory; Payables=$payables; OtherWorking=$otherWorking
            Working=$working; WC=$wcInvestment; Other=$otherCash; Grant=$grant; Partner=$partner
            Cash=$minimumCash; PPE=$ppe; Intangible=$intang; OtherNet=$otherNet; Minority=$minorityEquity
            Invested=$bookAssets; Debt=$debt; Equity=$common; Interest=$taxableInterest; Tax=$tax; NCI=$nci; NI=$ni
            Investment=$investment; Borrow=$borrowing; Owner=$ownerCash; Discount=$discount; PV=$periodPv
        }
    }
    $last = $rows[-1]
    $g = $inputs.Growth
    $terminalRevenue = $last.Sales*(1d+$g)
    $tebit = $last.Ebit*(1d+$g)
    $terminalTaxRate = $inputs.DomesticTax
    $nopat = $tebit*(1d-$terminalTaxRate)
    $terminalInterest = $last.Debt*([decimal]$c.Spread[-1]+$inputs.CouponShift)
    $terminalTax = [math]::Max(0d,($tebit-$terminalInterest)*$terminalTaxRate)
    $terminalNi = $tebit-$terminalInterest-$terminalTax-$last.NCI*(1d+$g)
    $terminalInvestment = ($g/$r)*$nopat
    $terminalBorrowing = $lend*$terminalInvestment
    $terminalOwner = $terminalNi-$terminalInvestment+$terminalBorrowing
    $terminal = $terminalOwner/($r-$g)
    $tvPv = $terminal/$discount
    $operatingPv = $unleveredPv + ($nopat-$last.NCI*(1d+$g)-$terminalInvestment)/($r-$g)/$discount
    $raw = ($pv+$tvPv+$excessAssets)/$shares
    return [pscustomobject]@{
        Id=$id; Rows=$rows; PeriodPV=$pv; Raw=$raw; Value=[math]::Max(0d,$raw); Last=$last; OperatingPV=$operatingPv
        TS=$terminalRevenue; TE=$tebit; TNopat=$nopat; TI=$terminalInterest; TTax=$terminalTax
        TNI=$terminalNi; TInvestment=$terminalInvestment; TBorrow=$terminalBorrowing
        TOwner=$terminalOwner; Terminal=$terminal; TerminalPV=$tvPv
        Delta5=$rows[4].Sales/$c.Target[0]-1d; Delta10=$last.Sales/$c.Target[1]-1d
        P10Growth=$last.Sales/$rows[8].Sales-1d
    }
}

function Get-Portfolio($inputs, [decimal]$r, [bool]$noDebt, [bool]$held) {
    $out = @()
    $weighted = 0d
    foreach ($id in $cases.Keys) {
        $result = Get-Scenario $id $inputs $r $noDebt $held
        $out += $result
        $weighted += $result.Value*$cases[$id].Probability
    }
    return [pscustomobject]@{ Results=$out; Weighted=$weighted }
}

function Format-Value([decimal]$d) { return $d.ToString('0.00',[cultureinfo]::InvariantCulture) }
function Format-M([decimal]$d) { return $d.ToString('0',[cultureinfo]::InvariantCulture) }

$known = 121d/((1d+.1d)*(1d+.1d))
if ($known -ne 100d -or (3d+4d-2d-1d-1d+.5d) -ne 3.5d) { throw 'Known calculation check failed' }
$probability = 0d
foreach ($id in $cases.Keys) { $probability += $cases[$id].Probability }
if ($probability -ne 1d) { throw 'Probabilities must sum to exactly one' }
$mid = Get-Portfolio $base $rate $false $false
$minus = Get-Portfolio $base ($rate-.01d) $false $false
$plus = Get-Portfolio $base ($rate+.01d) $false $false
$noDebt = Get-Portfolio $base $rate $true $false
$held = Get-Portfolio $base $rate $false $true
$screen = foreach ($name in $ranges.Keys) {
    $lowerInputs = Copy-Inputs $base
    $upperInputs = Copy-Inputs $base
    $lowerInputs[$name] = $ranges[$name][0]
    $upperInputs[$name] = $ranges[$name][1]
    $lo = (Get-Portfolio $lowerInputs $rate $false $false).Weighted
    $hi = (Get-Portfolio $upperInputs $rate $false $false).Weighted
    [pscustomobject]@{ Input=$name; Low=$ranges[$name][0]; Base=$base[$name]; High=$ranges[$name][1]
        ValueLow=$lo; ValueHigh=$hi; Span=[math]::Abs($hi-$lo) }
}
$rank = @($screen | Sort-Object Span -Descending)
$summary = for ($j=0; $j -lt $mid.Results.Count; $j++) {
    $scenario = $mid.Results[$j]
    $id = $scenario.Id
    [pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Prob=$cases[$id].Probability
        Raw=(Format-Value $scenario.Raw); Value=(Format-Value $scenario.Value)
        PV10=(Format-M $scenario.PeriodPV); PVTerm=(Format-M $scenario.TerminalPV)
        OpPV=(Format-M $scenario.OperatingPV)
        P5Gap=(Format-Value (100d*$scenario.Delta5)); P10Gap=(Format-Value (100d*$scenario.Delta10))
        P10Growth=(Format-Value (100d*$scenario.P10Growth))
        Minus100=(Format-Value $minus.Results[$j].Value); Plus100=(Format-Value $plus.Results[$j].Value)
        NoDebt=(Format-Value $noDebt.Results[$j].Value); Held=(Format-Value $held.Results[$j].Value)
    }
    if ($id -ne 'F') {
        if ([math]::Abs($scenario.Delta5) -gt .25d -or [math]::Abs($scenario.Delta10) -gt .25d) { throw "Size variance for $id" }
        if ([math]::Abs($scenario.P10Growth-$base.Growth) -gt .02d) { throw "Terminal fade for $id" }
    }
}

Write-Output "Version $Version. USD million, million net tons and million shares. Known calculations and all annual balance checks passed."
Write-Output ("Rate {0}; shares {1}; L {2}; excess assets {3}; weighted value {4}" -f $rate,$shares,$leverage,$excessAssets,(Format-Value $mid.Weighted))
Write-Output ($summary | Format-Table | Out-String -Width 240)
Write-Output ($rank | Select-Object Input,Low,Base,High,@{n='WeightedLow';e={Format-Value $_.ValueLow}},@{n='WeightedHigh';e={Format-Value $_.ValueHigh}},@{n='Span';e={Format-Value $_.Span}} | Format-Table | Out-String -Width 240)

if ($WriteTables) {
    $label = $Version.ToLowerInvariant()
    $table = @("# $Version CLF model","",('USD million. r {0}, g {1}, L {2}, shares {3}, weighted value ${4}.' -f $rate,$base.Growth,$leverage,$shares,(Format-Value $mid.Weighted)))
    foreach ($scenario in $mid.Results) {
        $id = $scenario.Id
        $table += '',"## $id $($cases[$id].Name)",''
        if ($id -eq 'F') {
            $table += "Estate $($scenario.Recovery.Assets); claims $($scenario.Recovery.Claims); undiscounted residual $($scenario.Recovery.Residual)."
            continue
        }
        $table += '| P | Tons | ASP | Steelmaking | Other sales | EBIT | Interest | Tax | Common NI | D&A | Capex | Î”WC | Other | Net debt | Owner CF | PV | Invested | Closing debt |'
        $table += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $scenario.Rows) {
            $values = @($row.P,(Format-Value $row.Tons),(Format-M $row.Price))
            $values += @('Steelmaking','OtherBus','Ebit','Interest','Tax','NI','Dda','Capex','WC','Other','Borrow','Owner','PV','Invested','Debt') | ForEach-Object { Format-M $row.$_ }
            $table += '| '+($values -join ' | ')+' |'
        }
        $table += '', '| Terminal revenue | EBIT | NOPAT | Interest | Tax | Common NI | Net investment | Net debt | Owner CF | Terminal value | PV terminal |',
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        $values = @('TS','TE','TNopat','TI','TTax','TNI','TInvestment','TBorrow','TOwner','Terminal','TerminalPV') | ForEach-Object { Format-M $scenario.$_ }
        $table += '| '+($values -join ' | ')+' |'
    }
    $table | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-schedules-$label.md")
    $mid.Results | ForEach-Object { $_.Rows } | Where-Object { $_ } | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-annual-$label.csv")
    $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-valuation-$label.csv")
    $rank | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-screen-$label.csv")
}

