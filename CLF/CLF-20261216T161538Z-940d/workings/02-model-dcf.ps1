param(
    [ValidateSet('All','Base','Screen','Detail')][string]$Mode = 'All',
    [ValidateSet('A','B','C','D','E','F','All')][string]$Outcome = 'All',
    [hashtable]$Override = @{},
    [switch]$WriteTables
)
$ErrorActionPreference = 'Stop'

# USD millions except dollars per net ton, million tons, and million shares.
# Historical filing amounts and sourced market inputs are separate from model judgments.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$shares = [decimal]572.584966
$valuationDate = [datetime]'2026-12-16'
$priorBalanceDate = [datetime]'2026-09-30'
$fyEnd = [datetime]'2026-12-31'
$q4Days = ($fyEnd - $priorBalanceDate).Days
$preDays = ($valuationDate - $priorBalanceDate).Days
$preFraction = [decimal]$preDays / $q4Days
$remainingQ4 = 1 - $preFraction
$partOfFY27 = [decimal]($valuationDate.AddYears(1) - $fyEnd).Days / 365

$filed = @{
    Cash=77; Receivables=2159; Inventory=4694; OtherCurrentAssets=174
    PPE=9186; Goodwill=1782; Intangibles=1041; PensionAssets=589; OtherLongAssets=640
    Payables=2327; AccruedEmployment=527; AccruedExpenses=310; OtherCurrentLiabilities=628
    DebtFace=7712; DebtBook=7645; PensionLiabilities=593; DeferredTaxes=300
    ClosureEnvironmental=698; OtherLongLiabilities=1348; CommonEquity=5687; Minority=279
    LeaseDebt=402; CurrentLeaseDebt=67; VIEInventory=29; VIEPayables=22; VIEPPE=263
    VIEOtherNet=20; VIEMinority=290; Option=16
}
$baseAssumptions = @{
    Growth=[decimal]0.025; Price=0; VariableCost=0; FixedCost=0; Volume=0; Capex=0; Days=0
    OtherSales=0; Rate=0; TaxRate=0; NOL=0; Timing=[decimal]0.01; Close=0; Grant=1
    Excess=[decimal]16; Bridge=0; PartnerReinvestment=1; Wear=0; NonSteelMargin=0; Overhead=0
}
# Pre-review evidence bounds are deltas around the starting schedules except where specified.
$ranges = @(
    @{Key='Price'; Low=-85; High=70; Why='2024 to 2025 CLF realization fell $76; through-cycle contract reset and cyclical price evidence support roughly this change in dollars per ton.'},
    @{Key='VariableCost'; Low=-52; High=62; Why='Q3 blended cash cost changed $66 per ton YoY; net pass-through and fixed absorption leave a smaller variable move.'},
    @{Key='FixedCost'; Low=-350; High=480; Why='CLF idle charges $217 to $239m plus site labor and reline effects, or consolidation and continuous loading savings.'},
    @{Key='Volume'; Low=-1.25; High=1.0; Why='2022 to 2025 company shipment change and cost of restoring 20m of raw capacity; changed local awarded share.'},
    @{Key='Capex'; Low=-8; High=16; Why='Dollars per shipment ton, across disclosed historic capex and reline cost regimes.'},
    @{Key='Days'; Low=-9; High=12; Why='Potential reduction or extension of integrated inventory cycle relative to opening days and prior annual balances.'},
    @{Key='Growth'; Low=0.020; High=0.032; Why='Fed inflation target plus flat to modest physical end-market demand.'},
    @{Key='Rate'; Low=-0.0075; High=0.0125; Why='Existing coupons span 4.625% to 7.625%, with stressed single-B unsecured rollover possible above existing issues.'},
    @{Key='TaxRate'; Low=-0.015; High=0.015; Why='21% federal plus mix of taxed jurisdictions and state incidence.'},
    @{Key='NOL'; Low=-1100; High=850; Why='Book gross losses combine domestic and state carryforwards with valuation allowance and uncertain accessibility.'},
    @{Key='Timing'; Low=-0.02; High=0.04; Why='Peak-to-trough sectoral revenue bounds, fixed price lag and precedent in stress episodes.'},
    @{Key='OtherSales'; Low=-350; High=380; Why='About $310m scrap-driven non-steel variance in nine months 2026; scope for recurring mix or pass-through reversals.'},
    @{Key='Close'; Low=-35; High=100; Why='Historic cash exits, reclamation spending, and interim pension funding.'},
    @{Key='Grant'; Low=0.60; High=1; Why='Award conditions and projects rescoping; upside capped at disclosed awards.'},
    @{Key='Bridge'; Low=-175; High=175; Why='Q4 cash swing from maintenance, collections and management discussion of property proceeds.'},
    @{Key='PartnerReinvestment'; Low=0.75; High=1.40; Why='Brownfield re-use versus extra furnaces/finishing, with partner sharing.'},
    @{Key='Excess'; Low=0; High=16; Why='MinnTac expires January 31, 2027 and public updated option value is unavailable.'},
    @{Key='Wear'; Low=-75; High=110; Why='Replacement cycles and the observed FY2023 to FY2025 dispersion in depreciation.'},
    @{Key='NonSteelMargin'; Low=-0.025; High=0.018; Why='FY2024 and FY2025 Other Businesses EBITDA and direct contributions, and scrap spread variability.'},
    @{Key='Overhead'; Low=-55; High=90; Why='Comparable filed SG&A of $486 to $577m and partial fixed-cost inflation.'}
)

# Annual vectors begin with FY27; period 1 also has a 2026 stub. Costs are net of the VIE.
# A, B, C, D, F share the 2027 commercial book. A base physical path is adjusted in dollars or tons by cause.
$core = @{
    Tons=@(16.55,17.00,15.75,14.40,16.50,16.65,16.75,16.84,16.92,17.00)
    Price=@(1260,1265,1145,1055,1180,1205,1230,1255,1278,1300)
    Variable=@(765,772,748,702,744,761,777,791,804,817)
    Fixed=@(4580,4675,4725,4740,4730,4840,4935,5045,5155,5265)
    Metallics=@(1900,1970,1740,1580,1620,1725,1830,1870,1910,1970)
    Downstream=@(680,700,655,610,680,697,711,721,730,742)
    DSO=@(35,35,35,34,34,34,34,34,34,34)
    DIO=@(92,92,96,91,89,88,88,88,88,88)
    DPO=@(58,58,61,60,58,57,57,57,57,57)
    PPEwear=@(893,922,925,937,949,973,985,1007,1028,1049)
    Sustaining=@(620,660,725,730,790,960,980,1000,1020,1045)
    Projects=@(360,460,330,170,75,75,75,78,80,82)
    Grants=@(115,200,175,70,0,0,0,0,0,0)
    Legacy=@(75,80,84,95,85,65,56,47,44,42)
    Central=@(40,40,50,75,42,36,30,29,28,28)
    Rate=@(.071,.072,.074,.075,.073,.072,.071,.071,.071,.071)
    # Acquired intangible amortization from Q Note 6 through 2031, then remaining life judgment.
    IntangibleWear=@(80,80,80,79,79,75,72,69,63,57)
    SBCRate=.003
    SGAFixed=385
    SGASalesRate=.004
    MetallicsCostRate=.90
    DownstreamCostRate=.90
    PriceTail=@(0,0,0,0,.20,.40,.60,.80,.90,1)
    GradeShares=@(.46,.31,.15,.04,.04)
    GradeExtras=@(0,210,140,110,350)
    DownstreamWeights=@(.40,.35,.25)
    VariableShares=@(.47,.14,.18,.21)
}
$paths = [ordered]@{
    A=@{Name='Core Renewal'; Probability=.40; CanadaMix=.105}
    B=@{Name='Partner Expansion'; Probability=.15; CanadaMix=.105;
        Tons=@(0,.1,.2,.2,2.5,2.85,3.2,3.35,3.45,3.5)
        Price=@(0,0,8,5,70,78,90,98,104,110)
        Variable=@(0,0,10,10,42,48,54,55,57,59)
        Fixed=@(0,25,100,185,625,685,715,735,755,780)
        Metallics=@(0,0,25,30,330,415,485,540,590,650)
        Downstream=@(0,0,0,0,65,85,110,125,140,160)
        PPEwear=@(0,0,20,60,145,180,228,256,273,295)
        Sustaining=@(0,0,20,45,100,140,180,218,243,260)
        Projects=@(0,35,250,550,740,510,310,190,125,105)
        Central=@(0,0,20,40,35,18,8,4,2,0)
        Rate=@(0,0,.001,.002,.002,.002,.002,.002,.002,.002)}
    C=@{Name='Domestic Displacement'; Probability=.20; CanadaMix=.13;
        Tons=@(0,-.2,-.65,-.6,-3,-3.35,-3.6,-3.8,-3.9,-4)
        Price=@(0,-4,-18,-27,-130,-124,-119,-112,-106,-100)
        Variable=@(0,-5,-10,-20,-52,-55,-56,-56,-56,-59)
        Fixed=@(0,-30,-115,-210,-1250,-1340,-1400,-1430,-1455,-1480)
        Metallics=@(0,0,-25,-35,-10,-20,-35,-55,-75,-95)
        Downstream=@(0,0,-10,-10,-50,-60,-65,-70,-77,-85)
        PPEwear=@(0,0,-25,-70,-175,-215,-245,-255,-270,-280)
        Sustaining=@(0,-10,-55,-95,-145,-185,-215,-235,-252,-270)
        Projects=@(0,0,-10,-20,-45,-40,-30,-25,-20,-20)
        Legacy=@(0,5,45,80,95,50,35,20,15,10)
        Central=@(0,5,30,65,90,55,35,20,15,10)
        Rate=@(0,.001,.004,.009,.012,.012,.011,.011,.011,.011)}
    D=@{Name='Trade Reset'; Probability=.15; CanadaMix=.145;
        Tons=@(0,-.15,-.45,-.55,-1,-1,-.95,-.9,-.95,-1)
        Price=@(0,-25,-80,-105,-170,-179,-191,-196,-198,-200)
        Variable=@(0,-15,-35,-47,-94,-100,-111,-115,-118,-121)
        Fixed=@(0,-10,-40,-125,-310,-355,-425,-495,-555,-610)
        Metallics=@(0,0,-65,-75,-25,-65,-95,-130,-165,-196)
        Downstream=@(0,0,0,0,-5,0,5,10,16,26)
        PPEwear=@(0,0,-10,-35,-75,-105,-120,-132,-144,-155)
        Sustaining=@(0,-10,-25,-70,-120,-140,-145,-150,-152,-155)
        Projects=@(0,0,-5,-15,-30,-25,-20,-15,-15,-15)
        Legacy=@(0,5,15,35,45,35,22,15,10,10)
        Central=@(0,5,12,20,35,22,14,10,8,8)
        Rate=@(0,.001,.003,.007,.008,.008,.008,.008,.008,.008)}
    E=@{Name='Creditor Restructuring'; Probability=.05}
    F=@{Name='Electrical Substitution'; Probability=.05; CanadaMix=.105;
        Tons=@(0,0,0,-.05,-.1,-.14,-.17,-.20,-.22,-.25)
        Price=@(0,0,0,-4,-10,-13,-15,-17,-19,-20)
        Variable=@(0,0,0,-1,-4,-5,-6,-7,-8,-9)
        Fixed=@(0,0,0,8,20,15,5,-12,-22,-30)
        Projects=@(0,0,0,0,-15,-19,-20,-20,-20,-20)
        Legacy=@(0,0,0,5,14,12,7,5,3,3)
        Central=@(0,0,0,12,32,20,10,6,4,2)
        Rate=@(0,0,0,0,.002,.002,.002,.002,.002,.002)}
}
$q4 = @{
    Tons=4.02; Price=1250; Variable=752; Fixed=1190; Metallics=570; Downstream=165; SGASBC=158
    Central=10; PPEwear=225; IntangibleWear=20; Sustaining=165; Projects=74; Legacy=32; Grants=15
    Rate=.071; NetWCRelease=180; CanadaShare=.13; FixedPriceShare=.38; FixedPremium=140; CanadaSpread=-65
}
$taxOpening = @{ USNOL=2450; CanadaNOL=700; USInterest=650; CanadaInterest=120; USLegacyNOL=2450; CanadaLegacyNOL=700 }
$taxParameters = @{ US=.245; CA=.265; DeductionsUS=.80; DeductionsCA=1; InterestCeiling=.30; NewLossUse=.85 }
$defaultInputs = @{
    Cash=77; AR=2159; Inventory=4665; PPE=8923; Other=1170
    ARRecovery=.77; InventoryRecovery=.48; PPERecovery=.34; OtherRecovery=.15
    Admin=390; Priority=550; Trade=1100; Debt=8114
}

function MaxD([decimal]$first, [decimal]$second) { return [math]::Max($first,$second) }
function MinD([decimal]$first, [decimal]$second) { return [math]::Min($first,$second) }
function RoundD([decimal]$value, [int]$digits=0) { return [decimal]::Round($value,$digits) }

# Test exact arithmetic and year-end discounting before building any path.
$checkFactor = [decimal]1
foreach ($period in 1..2) { $checkFactor *= [decimal]1.10 }
if (([decimal]121 / $checkFactor) -ne 100 -or ([decimal]0.1+[decimal]0.2) -ne [decimal]0.3) {
    throw 'Decimal arithmetic check failed.'
}

function Get-StartingBalance {
    $ordinaryOtherAssets = [decimal]$filed.OtherLongAssets - $filed.VIEOtherNet + $filed.Goodwill + $filed.PensionAssets
    $operatingOtherLiabilities = [decimal]$filed.OtherCurrentLiabilities + $filed.OtherLongLiabilities - $filed.LeaseDebt +
        $filed.PensionLiabilities + $filed.DeferredTaxes + $filed.ClosureEnvironmental + $filed.Minority - $filed.VIEMinority
    return @{
        Cash=[decimal]$filed.Cash; AR=[decimal]$filed.Receivables
        Inventory=[decimal]$filed.Inventory-$filed.VIEInventory
        TradeLiabs=[decimal]$filed.Payables-$filed.VIEPayables+$filed.AccruedEmployment+$filed.AccruedExpenses
        PPE=[decimal]$filed.PPE-$filed.VIEPPE; Intangibles=[decimal]$filed.Intangibles
        OtherAssets=$ordinaryOtherAssets+[decimal]$filed.OtherCurrentAssets-$filed.Option
        OtherLiabs=$operatingOtherLiabilities
        Debt=[decimal]$filed.DebtFace+$filed.LeaseDebt
        Equity=[decimal]$filed.CommonEquity-($filed.DebtFace-$filed.DebtBook)-$filed.Option
    }
}

function Get-InvestedCapital($balance) {
    return $balance.Cash + $balance.AR + $balance.Inventory + $balance.PPE + $balance.Intangibles +
        $balance.OtherAssets - $balance.TradeLiabs - $balance.OtherLiabs
}

function Assert-Balance($balance, $period) {
    $difference = (Get-InvestedCapital $balance) - $balance.Debt - $balance.Equity
    if ([math]::Abs($difference) -gt [decimal]0.000001) { throw "Balance mismatch in ${period}: $difference" }
    if ($balance.PPE -lt 0 -or $balance.Intangibles -lt 0 -or $balance.Debt -lt 0) { throw "Invalid closing asset or debt in $period." }
}

function Get-OperatingPlan($id,[int]$index,$assumptions) {
    $path = $paths[$id]
    $plan = @{}
    foreach ($key in @('Tons','Price','Variable','Fixed','Metallics','Downstream','DSO','DIO','DPO','PPEwear','Sustaining','Projects','Grants','Legacy','Central','Rate','IntangibleWear')) {
        $plan[$key] = [decimal]$core[$key][$index]
        if ($path.ContainsKey($key)) { $plan[$key] += [decimal]$path[$key][$index] }
    }
    $ramp = [decimal]$core.PriceTail[$index]
    $plan.CanadaShare = [decimal]0.13 - $ramp * [decimal]0.02
    $plan.CanadaSpread = [decimal](-65)
    $plan.FixedPriceShare = [decimal]0.38
    $plan.FixedPremium = [decimal]140 + [decimal]20 * (1 - $ramp)
    switch ($id) {
        'B' { $plan.FixedPriceShare += [decimal]0.055 * $ramp; $plan.CanadaShare -= [decimal]0.02 * $ramp }
        'C' { $plan.FixedPriceShare -= [decimal]0.11 * $ramp; $plan.CanadaShare += [decimal]0.04 * $ramp }
        'D' { $plan.CanadaSpread += 90 * $ramp; $plan.CanadaShare += [decimal]0.04 * $ramp }
    }
    $plan.Price += $ramp * [decimal]$assumptions.Price
    $plan.Variable += $ramp * [decimal]$assumptions.VariableCost
    $plan.Fixed += $ramp * [decimal]$assumptions.FixedCost
    $plan.PPEwear += $ramp * [decimal]$assumptions.Wear
    $plan.NonSteelMargin = [decimal]$assumptions.NonSteelMargin * $ramp
    $plan.OverheadDelta = [decimal]$assumptions.Overhead * $ramp
    $baseTons = $plan.Tons
    $plan.Tons += $ramp * [decimal]$assumptions.Volume
    $plan.Sustaining = [decimal]$plan.Sustaining * $plan.Tons / $baseTons +
        $plan.Tons * $ramp * [decimal]$assumptions.Capex
    $plan.DIO += $ramp * [decimal]$assumptions.Days
    $plan.Metallics += $ramp * [decimal]$assumptions.OtherSales
    $plan.Rate += [decimal]$assumptions.Rate * [decimal]$index / 9
    $plan.Legacy += [decimal]$assumptions.Close * (1 - $ramp / 2)
    $plan.Grants *= [decimal]$assumptions.Grant
    if ($id -eq 'B') {
        $plan.Projects += [decimal]$path.Projects[$index] * ([decimal]$assumptions.PartnerReinvestment - 1)
    }
    # The stress sensitivity affects the common cycle, not the structural differences across paths.
    if ($index -in 2,3,4) {
        $stressScale = @(0,0,.5,1,.25)[$index]
        $plan.Price -= [decimal]$core.Price[1] * [decimal]$assumptions.Timing * [decimal]$stressScale
    }
    return $plan
}

function Get-Operations($plan, [decimal]$fraction, [bool]$stub) {
    # Calibrate an implied HRC price to the observed/assumed product blend; contract economics are undisclosed.
    $canadaTons = [decimal]$plan.Tons * [decimal]$plan.CanadaShare
    $usTons = [decimal]$plan.Tons - $canadaTons
    $fixedTons = $usTons * [decimal]$plan.FixedPriceShare
    $floatingTons = $usTons - $fixedTons
    $gradeSpread = [decimal]0
    for ($grade = 0; $grade -lt $core.GradeShares.Count; $grade++) {
        $gradeSpread += [decimal]$core.GradeShares[$grade] * [decimal]$core.GradeExtras[$grade]
    }
    $indexPrice = [decimal]$plan.Price - $gradeSpread - ($fixedTons*$plan.FixedPremium+$canadaTons*$plan.CanadaSpread)/$plan.Tons
    $floatingSales = $floatingTons * ($indexPrice + $gradeSpread)
    $fixedSales = $fixedTons * ($indexPrice + $gradeSpread + $plan.FixedPremium)
    $canadaSales = $canadaTons * ($indexPrice + $gradeSpread + $plan.CanadaSpread)
    $steel = $floatingSales + $fixedSales + $canadaSales
    # The three downstream activities have no disclosed segment volumes or realized prices.
    $tubeSales = [decimal]$plan.Downstream * [decimal]$core.DownstreamWeights[0]
    $toolingSales = [decimal]$plan.Downstream * [decimal]$core.DownstreamWeights[1]
    $europeSales = [decimal]$plan.Downstream * [decimal]$core.DownstreamWeights[2]
    $revenue = $steel + [decimal]$plan.Metallics + $tubeSales + $toolingSales + $europeSales
    $productVariable = [decimal]$plan.Tons * [decimal]$plan.Variable
    $cost = $productVariable + [decimal]$plan.Fixed +
        [decimal]$plan.Metallics*([decimal]$core.MetallicsCostRate-[decimal]$plan.NonSteelMargin) +
        [decimal]$plan.Downstream*([decimal]$core.DownstreamCostRate-[decimal]$plan.NonSteelMargin)
    $sbc = $revenue * [decimal]$core.SBCRate
    if ($stub) {
        $sga = [decimal]$plan.SGASBC - $sbc
    } else {
        $sga = [decimal]$core.SGAFixed * [decimal]$plan.OverheadInflation + $revenue * [decimal]$core.SGASalesRate + [decimal]$plan.OverheadDelta
    }
    $ebitda = $revenue - $cost - $sga - $sbc - [decimal]$plan.Central
    $values = [ordered]@{
        Tons=$plan.Tons; Steel=$steel; Metallics=$plan.Metallics; OtherSales=$plan.Downstream; Revenue=$revenue
        USTons=$usTons; CanadaTons=$canadaTons; FixedTons=$fixedTons; USIndexSales=$floatingSales; USFixedSales=$fixedSales; CanadaSteel=$canadaSales
        TubeSales=$tubeSales; ToolingSales=$toolingSales; EuropeSales=$europeSales
        VariableCOGS=$productVariable; FixedCOGS=$plan.Fixed; CashCOGS=$cost
        MetalsAndCoke=$productVariable*[decimal]$core.VariableShares[0]; Energy=$productVariable*[decimal]$core.VariableShares[1]
        VariableLabor=$productVariable*[decimal]$core.VariableShares[2]; AlloysFinishingFreight=$productVariable*[decimal]$core.VariableShares[3]
        SGA=$sga; SBC=$sbc; Central=$plan.Central; EBITDA=$ebitda
        PPEwear=$plan.PPEwear; IntangibleWear=$plan.IntangibleWear
        Sustaining=$plan.Sustaining; Projects=$plan.Projects; Grants=$plan.Grants; Legacy=$plan.Legacy
    }
    foreach ($key in @($values.Keys)) { $values[$key] = [decimal]$values[$key] * $fraction }
    return $values
}

function Get-CashTax([decimal]$ebitda,[decimal]$ebit,[decimal]$interest,[decimal]$canadaMix,$pools,$assumptions,[bool]$terminal) {
    $tax = [decimal]0
    $cashTaxBeforeLosses = [decimal]0
    foreach ($region in @('US','Canada')) {
        $mix = 1 - $canadaMix
        $rate = [decimal]$taxParameters.US + [decimal]$assumptions.TaxRate
        $lossLimit = [decimal]$taxParameters.DeductionsUS
        if ($region -eq 'Canada') {
            $mix = $canadaMix
            $rate = [decimal]$taxParameters.CA + [decimal]$assumptions.TaxRate
            $lossLimit = [decimal]$taxParameters.DeductionsCA
        }
        $loanInterest = $mix * $interest
        $capacity = MaxD 0 ($mix * $ebitda * [decimal]$taxParameters.InterestCeiling)
        $usedCurrentInterest = MinD $loanInterest $capacity
        $usedOldInterest = MinD $pools["${region}Interest"] (MaxD 0 ($capacity - $usedCurrentInterest))
        if ($terminal) { $usedOldInterest = 0 }
        $taxable = $ebit * $mix - $usedCurrentInterest - $usedOldInterest
        $usable = MinD $pools["${region}NOL"] ((MaxD 0 $taxable) * $lossLimit)
        if ($terminal) { $usable = 0 }
        $tax += (MaxD 0 ($taxable - $usable)) * $rate
        $cashTaxBeforeLosses += (MaxD 0 $taxable) * $rate
        if (-not $terminal) {
            $pools["${region}Interest"] += $loanInterest - $usedCurrentInterest - $usedOldInterest
            $pools["${region}NOL"] += (MaxD 0 (-$taxable)) * [decimal]$taxParameters.NewLossUse - $usable
            $pools["${region}LegacyNOL"] = MaxD 0 ($pools["${region}LegacyNOL"] - $usable)
        }
    }
    return @{Tax=$tax; NOLShield=$cashTaxBeforeLosses-$tax}
}

function Get-Default([decimal]$rate) {
    $gross = [decimal]$defaultInputs.Cash + [decimal]$defaultInputs.AR*[decimal]$defaultInputs.ARRecovery +
        [decimal]$defaultInputs.Inventory*[decimal]$defaultInputs.InventoryRecovery +
        [decimal]$defaultInputs.PPE*[decimal]$defaultInputs.PPERecovery +
        [decimal]$defaultInputs.Other*[decimal]$defaultInputs.OtherRecovery
    $claims = [decimal]$defaultInputs.Admin + $defaultInputs.Priority + $defaultInputs.Trade + $defaultInputs.Debt
    $factor = [decimal]1
    foreach ($period in 1..3) { $factor *= 1 + $rate }
    $unfloored = ($gross-$claims) / $factor / $shares
    return [pscustomobject]@{ID='E'; Name=$paths.E.Name; Probability=[decimal]$paths.E.Probability; Gross=$gross; Claims=$claims; Unfloored=$unfloored; Value=(MaxD 0 $unfloored); Rows=@()}
}

function Get-Valuation($id,$assumptions,[decimal]$discountShift=0,[bool]$noBorrow=$false,[bool]$holdRatios=$false) {
    $rate = $treasury + $erp + $discountShift
    if ($id -eq 'E') { return Get-Default $rate }
    $balance = Get-StartingBalance
    Assert-Balance $balance 'filed adjusted'
    $l = $balance.Debt / (Get-InvestedCapital $balance)
    $fundingShare = $l
    if ($noBorrow) { $fundingShare = 0 }
    $pools = $taxOpening.Clone()
    $pools.USNOL = [decimal]$pools.USNOL + [decimal]$assumptions.NOL
    $pools.USLegacyNOL = $pools.USNOL
    $canadaMix = [decimal]$paths[$id].CanadaMix
    $q4Before = Get-Operations $q4 $preFraction $true
    $q4After = Get-Operations $q4 $remainingQ4 $true
    $openingDebt = $balance.Debt
    $q4BeforeInterest = $balance.Debt * [decimal]$q4.Rate * $preDays / 365
    $q4BeforeEBIT = $q4Before.EBITDA - $q4Before.PPEwear - $q4Before.IntangibleWear
    $q4BeforeTax = Get-CashTax $q4Before.EBITDA $q4BeforeEBIT $q4BeforeInterest ([decimal]0.105) $pools $assumptions $false
    $beforeNI = $q4BeforeEBIT - $q4BeforeInterest - $q4BeforeTax.Tax
    $arRelease = [decimal]$q4.NetWCRelease * $preFraction
    $balance.AR -= $arRelease
    $balance.PPE += $q4Before.Sustaining + $q4Before.Projects - $q4Before.PPEwear
    $balance.Intangibles -= $q4Before.IntangibleWear
    $balance.OtherLiabs += $q4Before.Grants - $q4Before.Legacy
    $cashSweep = $beforeNI + $q4Before.PPEwear + $q4Before.IntangibleWear - $q4Before.Sustaining -
        $q4Before.Projects + $arRelease + $q4Before.Grants - $q4Before.Legacy + [decimal]$assumptions.Bridge
    $balance.Debt -= $cashSweep
    $balance.Equity += $beforeNI + [decimal]$assumptions.Bridge
    Assert-Balance $balance 'as of valuation'
    $bridge = [pscustomobject]@{ StartDebt=$openingDebt; CashSweep=$cashSweep; PartialCashTax=$q4BeforeTax.Tax; Debt=$balance.Debt; AR=$balance.AR; NWC=($balance.AR+$balance.Inventory-$balance.TradeLiabs); Capital=(Get-InvestedCapital $balance); Equity=$balance.Equity }

    $periodRows = @()
    $factor = [decimal]1
    $pv = [decimal]0
    $overheadInflation = [decimal]1
    for ($index=0; $index -lt 10; $index++) {
        # Vintage detail is unpublished. Remove any remaining selected opening losses conservatively
        # at the first disclosed federal/foreign expiry year. Model-generated losses have their own life.
        if ($index -eq 7) { $pools.USNOL -= $pools.USLegacyNOL; $pools.USLegacyNOL = 0 }
        if ($index -eq 8) { $pools.CanadaNOL -= $pools.CanadaLegacyNOL; $pools.CanadaLegacyNOL = 0 }
        $plan = Get-OperatingPlan $id $index $assumptions
        $plan.OverheadInflation = $overheadInflation
        $ops = Get-Operations $plan 1 $false
        $annualRevenue = $ops.Revenue
        $annualCost = $ops.CashCOGS
        if ($index -eq 0) {
            foreach ($key in @($ops.Keys)) { $ops[$key] = $q4After[$key] + $ops[$key] * $partOfFY27 }
        }
        $receivables = $annualRevenue * $plan.DSO / 365
        $inventory = $annualCost * $plan.DIO / 365
        $tradeLiabilities = $annualCost * $plan.DPO / 365
        $ebitda = $ops.EBITDA
        $ppeWear = $ops.PPEwear
        $intangibleWear = MinD $balance.Intangibles $ops.IntangibleWear
        $capex = $ops.Sustaining + $ops.Projects
        $otherReinvestment = $ops.Legacy - $ops.Grants
        if ($holdRatios -and $index -ge 7) {
            $preFade = $periodRows[6]
            $ebitda = $ops.Revenue * ($preFade.EBITDA / $preFade.Revenue)
            $ppeWear = $ops.Revenue * ($preFade.PPEwear / $preFade.Revenue)
            $intangibleWear = MinD $balance.Intangibles ($ops.Revenue * ($preFade.IntangibleWear / $preFade.Revenue))
            $capex = $ops.Revenue * ($preFade.Capex / $preFade.Revenue)
            $receivables = $ops.Revenue * ($preFade.AR / $preFade.Revenue)
            $inventory = $ops.Revenue * ($preFade.Inventory / $preFade.Revenue)
            $tradeLiabilities = $ops.Revenue * ($preFade.TradeLiabs / $preFade.Revenue)
        }
        $da = $ppeWear + $intangibleWear
        $ebit = $ebitda - $da
        $workingCapital = $receivables + $inventory - $tradeLiabilities
        $wcInvestment = $workingCapital - ($balance.AR + $balance.Inventory - $balance.TradeLiabs)
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $debtOpen = $balance.Debt
        $interestRate = $plan.Rate
        if ($index -eq 0) { $interestRate = $plan.Rate * $partOfFY27 + [decimal]$q4.Rate * 15 / 365 }
        $interest = $debtOpen * $interestRate
        $taxData = Get-CashTax $ebitda $ebit $interest $canadaMix $pools $assumptions $false
        $netIncome = $ebit - $interest - $taxData.Tax
        $borrowing = $fundingShare * $netInvestment
        $owner = $netIncome - $netInvestment + $borrowing
        $balance.PPE += $capex - $ppeWear
        $balance.Intangibles -= $intangibleWear
        $balance.AR = $receivables
        $balance.Inventory = $inventory
        $balance.TradeLiabs = $tradeLiabilities
        $balance.OtherLiabs -= $otherReinvestment
        $balance.Debt += $borrowing
        $balance.Equity += $netIncome - $owner
        Assert-Balance $balance "$id period $($index+1)"
        $factor *= 1 + $rate
        $discounted = $owner / $factor
        $pv += $discounted
        $periodRows += [pscustomobject][ordered]@{
            ID=$id; Period=($index+1); End=$valuationDate.AddYears($index+1).ToString('yyyy-MM-dd')
            Tons=$ops.Tons; ASP=($ops.Steel/$ops.Tons); Steel=$ops.Steel; Metallics=$ops.Metallics; OtherSales=$ops.OtherSales
            USTons=$ops.USTons; CanadaTons=$ops.CanadaTons; FixedTons=$ops.FixedTons
            USIndexSales=$ops.USIndexSales; USFixedSales=$ops.USFixedSales; CanadaSteel=$ops.CanadaSteel
            TubeSales=$ops.TubeSales; ToolingSales=$ops.ToolingSales; EuropeSales=$ops.EuropeSales
            Revenue=$ops.Revenue; VariableCost=$ops.VariableCOGS; FixedCost=$ops.FixedCOGS; CashCOGS=$ops.CashCOGS
            MetalsAndCoke=$ops.MetalsAndCoke; Energy=$ops.Energy; VariableLabor=$ops.VariableLabor; AlloysFinishingFreight=$ops.AlloysFinishingFreight
            SGA=$ops.SGA; SBC=$ops.SBC; Central=$ops.Central; EBITDA=$ebitda; EBIT=$ebit; Margin=($ebit/$ops.Revenue)
            Interest=$interest; CashTax=$taxData.Tax; NOLShield=$taxData.NOLShield; NetIncome=$netIncome
            PPEwear=$ppeWear; IntangibleWear=$intangibleWear; DA=$da; Capex=$capex
            Grants=$ops.Grants; Legacy=$ops.Legacy; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCF=$owner; PV=$discounted
            Cash=$balance.Cash; AR=$receivables; Inventory=$inventory; TradeLiabs=$tradeLiabilities; WC=$workingCapital
            PPE=$balance.PPE; Intangibles=$balance.Intangibles; OtherAssets=$balance.OtherAssets; OtherLiabs=$balance.OtherLiabs
            Capital=(Get-InvestedCapital $balance); OpenDebt=$debtOpen; Debt=$balance.Debt; Equity=$balance.Equity
            USNOL=$pools.USNOL; CanadaNOL=$pools.CanadaNOL; USInterestCF=$pools.USInterest; CAInterestCF=$pools.CanadaInterest
        }
        $overheadInflation *= [decimal]1.022
    }
    $last = $periodRows[-1]
    $growth = [decimal]$assumptions.Growth
    # Existing qualified programs and GOES do not support a company-wide excess return past P10.
    $return = $rate
    $termRevenue = $last.Revenue * (1 + $growth)
    $termEBIT = $last.EBIT * (1 + $growth)
    $termEBITDA = $last.EBITDA * (1 + $growth)
    $termInterest = $last.Debt * $plan.Rate
    $termTax = (Get-CashTax $termEBITDA $termEBIT $termInterest $canadaMix $pools $assumptions $true).Tax
    $termNI = $termEBIT - $termInterest - $termTax
    $operatingTaxRate = (1-$canadaMix)*[decimal]$taxParameters.US + $canadaMix*[decimal]$taxParameters.CA + [decimal]$assumptions.TaxRate
    $termNOPAT = $termEBIT * (1 - $operatingTaxRate)
    $termInvestment = $growth / $return * $termNOPAT
    $termBorrowing = $fundingShare * $termInvestment
    $termOwnerCF = $termNI - $termInvestment + $termBorrowing
    $terminalValue = $termOwnerCF / ($rate - $growth)
    $pvTerminal = $terminalValue / $factor
    $unfloored = ($pv + $pvTerminal + [decimal]$assumptions.Excess) / $shares
    return [pscustomobject]@{
        ID=$id; Name=$paths[$id].Name; Probability=[decimal]$paths[$id].Probability
        Unfloored=$unfloored; Value=(MaxD 0 $unfloored); PVExplicit=$pv; PVTerminal=$pvTerminal; TerminalValue=$terminalValue
        TerminalRevenue=$termRevenue; TerminalEBIT=$termEBIT; TerminalNOPAT=$termNOPAT
        TerminalTax=$termTax; TerminalInterest=$termInterest; TerminalNI=$termNI; TerminalInvestment=$termInvestment
        TerminalBorrowing=$termBorrowing; TerminalOwnerCF=$termOwnerCF; ReinvestShare=($growth/$return)
        R=$return; L=$l; Bridge=$bridge; Rows=$periodRows
    }
}

function Invoke-AllPaths($assumptions,[decimal]$discountShift=0,[bool]$noBorrow=$false,[bool]$holdRatios=$false) {
    foreach ($key in $paths.Keys) { Get-Valuation $key $assumptions $discountShift $noBorrow $holdRatios }
}

function Get-Weighted($valuations) {
    $weighted = [decimal]0
    foreach ($valuation in $valuations) { $weighted += $valuation.Value * $valuation.Probability }
    return $weighted
}

function Resolve-Assumptions($changes) {
    $resolved = $baseAssumptions.Clone()
    foreach ($key in $changes.Keys) {
        if (-not $resolved.ContainsKey($key)) { throw "Unknown assumption: $key" }
        $resolved[$key] = [decimal]$changes[$key]
    }
    return $resolved
}

$assumptions = Resolve-Assumptions $Override
$base = @(Invoke-AllPaths $assumptions)
$probabilities = [decimal]0
foreach ($item in $base) { $probabilities += $item.Probability }
if ($probabilities -ne 1) { throw 'Outcome probabilities do not sum to 1.' }
$weighted = Get-Weighted $base
$base | Select-Object ID,Name,Probability,Unfloored,Value,PVExplicit,PVTerminal,TerminalOwnerCF,R,L | ConvertTo-Csv -NoTypeInformation
"Weighted value: $(RoundD $weighted 5)"

if ($Mode -in @('Screen','All')) {
    $screen = foreach ($range in $ranges) {
        $low = $assumptions.Clone()
        $high = $assumptions.Clone()
        $low[$range.Key] = [decimal]$range.Low
        $high[$range.Key] = [decimal]$range.High
        $lowValue = Get-Weighted @(Invoke-AllPaths $low)
        $highValue = Get-Weighted @(Invoke-AllPaths $high)
        [pscustomobject]@{
            Driver=$range.Key; Low=$range.Low; High=$range.High; LowValue=(RoundD $lowValue 5); HighValue=(RoundD $highValue 5)
            Swing=(RoundD ([math]::Abs($highValue-$lowValue)) 5); Basis=$range.Why
        }
    }
    $ranked = $screen | Sort-Object Swing -Descending
    $ranked | ConvertTo-Csv -NoTypeInformation
    if ($WriteTables) { $ranked | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-screen.csv') }
}
if ($Mode -in @('Detail','All')) {
    'Bridge from filed balance to valuation date'
    $base[0].Bridge | Format-List
    $minus = @(Invoke-AllPaths $assumptions (-[decimal]0.01))
    $plus = @(Invoke-AllPaths $assumptions ([decimal]0.01))
    $noBorrow = @(Invoke-AllPaths $assumptions 0 $true)
    $preFade = @(Invoke-AllPaths $assumptions 0 $false $true)
    $sensitivity = for ($i=0; $i -lt $base.Count; $i++) {
        [pscustomobject]@{
            ID=$base[$i].ID; Minus100=(RoundD $minus[$i].Value 4); Plus100=(RoundD $plus[$i].Value 4)
            NoBorrow=(RoundD $noBorrow[$i].Value 4); PreFade=(RoundD $preFade[$i].Value 4)
        }
    }
    $sensitivity | ConvertTo-Csv -NoTypeInformation
    $selected = @($base | Where-Object { $Outcome -eq 'All' -or $Outcome -eq $_.ID })
    $selected | Select-Object ID,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalTax,TerminalNI,TerminalInvestment,TerminalBorrowing,TerminalOwnerCF,TerminalValue | ConvertTo-Csv -NoTypeInformation
    foreach ($valuation in $selected) {
        $valuation.Rows | Select-Object ID,Period,Tons,ASP,Steel,Metallics,OtherSales,Revenue,VariableCost,FixedCost,CashCOGS,SGA,SBC,Central,EBITDA,DA,EBIT,Margin,Interest,CashTax,NetIncome,Capex,WCInvestment,OtherReinvestment,Borrowing,OwnerCF,PV,WC,PPE,Intangibles,Capital,Debt,Equity | ConvertTo-Csv -NoTypeInformation
    }
    if ($WriteTables) {
        $scheduleRows = foreach ($valuation in $base) { $valuation.Rows }
        $scheduleRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-schedules.csv')
        $base | Select-Object ID,Name,Probability,PVExplicit,PVTerminal,Value,Unfloored,R,ReinvestShare,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalTax,TerminalNI,TerminalInvestment,TerminalBorrowing,TerminalOwnerCF,TerminalValue,Gross,Claims | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-valuation.csv')
        $base[0].Bridge | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-opening-bridge.csv')
        $sensitivity | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    }
}
