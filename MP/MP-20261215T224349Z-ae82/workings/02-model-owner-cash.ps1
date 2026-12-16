param([switch]$PreEvidence)
# MP Materials owner cash flow. USD million, million shares, kt and USD/kg.
# CY operating inputs are shown before conversion to December 15 periods.
$ErrorActionPreference = 'Stop'
[decimal]$treasury = ([decimal]0.0484)
[decimal]$erp = ([decimal]0.0462)
[decimal]$r = $treasury + $erp
[decimal]$shares = ([decimal]197.545980)
[decimal]$sepCash = ([decimal]1337.911)
[decimal]$sepBookDebt = ([decimal]966.593)
[decimal]$sepDebt = ([decimal]1043.140)
[decimal]$sepCommonAndPreferred = ([decimal]2363.710)
[decimal]$sepPPE = ([decimal]1757.949)
[decimal]$sepPPA = ([decimal]176.759)
# Receivables, inventory, prepaids less supplier/accrual and customer financing balances, including long-term stocks and prepayments.
[decimal]$sepWC = ([decimal]293.171) + ([decimal]64.074) + ([decimal]57.638) + ([decimal]19.082) - ([decimal]80.184) - ([decimal]109.650) - ([decimal]120.425)
$prob = [ordered]@{ A = [decimal]0.50; B = [decimal]0.15; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05; F = [decimal]0.05 }
$names = @{ A='Contracted Scale'; B='Commercial Expansion'; C='Commissioning Ceiling'; D='Federal Support Break'; E='Financial Restructuring'; F='Motor Substitution' }
$base = [ordered]@{
    Growth = [decimal]0.025
    OperatingCash = [decimal]150
    MagnetASP = [decimal]85
    MagnetConversion = [decimal]29
    ProjectCapex = [decimal]1200
    MagnetUtilization = [decimal]1
    MaterialsCost = [decimal]24
    OxidePrice = [decimal]95
    Corporate = [decimal]48
    Maintenance = [decimal]95
    WorkingCapital = [decimal]0.19
    Refinance = [decimal]0.066
    TaxState = [decimal]0.045
    FederalNOL = [decimal]390.7
    TaxCredits = [decimal]22
    ProtectedR = [decimal]0.105
    GuaranteeCollection = [decimal]1
    MagnetFeed = [decimal]0.40
    StartSBC = [decimal]46
    DoWBuyShift = [decimal]0
    Byproducts = [decimal]66.5
}
# One-variable ranges before new evidence. ASP and oxide are normalization references, not uniform spot prices.
$ranges = [ordered]@{
    Growth = @(([decimal]0.02),([decimal]0.034))
    OperatingCash = @(105,225)
    MagnetASP = @(70,99)
    MagnetConversion = @(23,37)
    ProjectCapex = @(1030,1500)
    MagnetUtilization = @(([decimal]0.86),([decimal]1.08))
    MaterialsCost = @(17,33)
    OxidePrice = @(78,112)
    Corporate = @(35,68)
    Maintenance = @(72,125)
    WorkingCapital = @(([decimal]0.13),([decimal]0.28))
    Refinance = @(([decimal]0.054),([decimal]0.085))
    TaxState = @(([decimal]0.023),([decimal]0.061))
    FederalNOL = @(340,490)
    TaxCredits = @(10,42)
    ProtectedR = @(([decimal]0.0946),([decimal]0.1304))
    GuaranteeCollection = @(([decimal]0.88),1)
    MagnetFeed = @([decimal]0.34,[decimal]0.48)
    StartSBC = @(36,60)
    DoWBuyShift = @([decimal]-0.15,[decimal]0.20)
    Byproducts = @(48,87)
}
# Independence and 10X finished kt, external NdPr and total eligible output kt, realized base $/kg and other Materials revenue.
# Last ten columns are CY27 through CY36. Other A/B/C/D/F magnet revenue begins with the GM precursor runoff.
$paths = @{
 A = @{
 I=@(([decimal]0.55),([decimal]1.40),([decimal]2.00),([decimal]2.45),([decimal]2.65),([decimal]2.72),([decimal]2.77),([decimal]2.80),([decimal]2.85),([decimal]2.90)); X=@(0,0,([decimal]1.40),([decimal]3.65),([decimal]5.35),([decimal]5.68),([decimal]5.83),([decimal]5.95),([decimal]6.05),([decimal]6.10))
 O=@(([decimal]3.80),([decimal]4.20),([decimal]3.80),([decimal]3.00),([decimal]2.20),([decimal]2.22),([decimal]2.24),([decimal]2.26),([decimal]2.29),([decimal]2.30)); Q=@(([decimal]4.0),([decimal]4.65),([decimal]5.0),([decimal]5.35),([decimal]5.48),([decimal]5.70),([decimal]5.80),([decimal]5.90),([decimal]6.00),([decimal]6.00))
 M=@(81,82,83,76,80,81,82,83,84,85); P=@(100,115,75,55,90,92,94,94,95,95); U=@(27,33,42,48,62,63,64,65,66,([decimal]66.5))
 K=@(270,465,335,100,30,20,15,12,8,5); H=@(115,89,53,29,24,16,13,11,8,7); XCap=7; End=10; CustomerGov=([decimal]0.30)
 }
 B = @{
 I=@(([decimal]0.55),([decimal]1.50),([decimal]2.25),([decimal]2.61),([decimal]2.82),([decimal]2.90),([decimal]2.95),([decimal]2.98),([decimal]3.00),([decimal]3.00)); X=@(0,0,([decimal]1.8),([decimal]4.35),([decimal]6.18),([decimal]6.80),([decimal]7.05),([decimal]7.10),([decimal]7.18),([decimal]7.25))
 O=@(([decimal]3.80),([decimal]4.25),([decimal]3.90),([decimal]3.20),([decimal]2.60),([decimal]2.62),([decimal]2.62),([decimal]2.62),([decimal]2.61),([decimal]2.60)); Q=@(([decimal]4.0),([decimal]4.7),([decimal]5.25),([decimal]5.70),([decimal]6.0),([decimal]6.0),([decimal]6.0),([decimal]6.0),([decimal]6.0),([decimal]6.0))
 M=@(81,83,85,78,85,86,86,87,88,88); P=@(100,117,75,55,100,100,100,100,100,100); U=@(27,35,50,60,75,83,90,99,110,120)
 New=@(0,0,0,0,0,([decimal]0.3),([decimal]1.25),([decimal]2.30),([decimal]3.55),([decimal]4.75)); K=@(270,465,335,100,30,20,15,12,8,5)
 H=@(118,98,68,49,45,185,211,190,141,125); XCap=7; End=20; CustomerGov=([decimal]0.20)
 }
 C = @{
 I=@(([decimal]0.55),([decimal]1.25),([decimal]1.60),([decimal]1.80),([decimal]1.95),([decimal]2.02),([decimal]2.10),([decimal]2.16),([decimal]2.20),([decimal]2.23)); X=@(0,0,0,([decimal]0.35),([decimal]0.75),([decimal]0.94),([decimal]1.00),([decimal]1.05),([decimal]1.10),([decimal]1.17))
 O=@(([decimal]3.80),([decimal]4.10),([decimal]3.65),([decimal]3.4),([decimal]3.30),([decimal]3.25),([decimal]3.24),([decimal]3.22),([decimal]3.20),([decimal]3.20)); Q=@(([decimal]4.0),([decimal]4.50),([decimal]4.65),([decimal]4.67),([decimal]4.60),([decimal]4.55),([decimal]4.55),([decimal]4.57),([decimal]4.60),([decimal]4.60))
 M=@(81,82,83,74,80,81,82,83,84,85); P=@(100,115,75,55,90,90,90,90,90,90); U=@(27,31,35,36,37,39,41,44,46,48)
 K=@(270,380,255,94,65,34,26,18,10,7); H=@(108,72,45,31,21,15,12,8,6,5); XCap=([decimal]2.7); End=10; CustomerGov=([decimal]0.55)
 }
 D = @{
 I=@(([decimal]0.55),([decimal]1.12),([decimal]1.33),([decimal]1.40),([decimal]1.50),([decimal]1.60),([decimal]1.66),([decimal]1.70),([decimal]1.76),([decimal]1.80)); X=@(0,0,0,0,0,0,0,0,0,0)
 O=@(([decimal]3.80),([decimal]4.10),([decimal]3.95),([decimal]3.75),([decimal]3.80),([decimal]3.85),([decimal]3.88),([decimal]3.92),([decimal]3.97),([decimal]4.00)); Q=@(([decimal]4.0),([decimal]4.5),([decimal]4.65),([decimal]4.65),([decimal]4.65),([decimal]4.70),([decimal]4.73),([decimal]4.77),([decimal]4.80),([decimal]4.83))
 M=@(81,81,75,66,70,70,71,72,73,75); P=@(100,112,72,55,80,80,80,80,80,80); U=@(26,30,35,36,41,42,43,44,45,45)
 K=@(142,95,25,0,0,0,0,0,0,0); H=@(93,50,31,20,13,11,10,8,7,6); XCap=0; End=10; CustomerGov=0
 }
 F = @{
 I=@(([decimal]0.55),([decimal]1.40),([decimal]2.00),([decimal]2.45),([decimal]2.50),([decimal]2.47),([decimal]2.40),([decimal]2.34),([decimal]2.28),([decimal]2.20)); X=@(0,0,([decimal]1.40),([decimal]3.65),([decimal]4.70),([decimal]5.20),([decimal]5.35),([decimal]5.43),([decimal]5.51),([decimal]5.60))
 O=@(([decimal]3.80),([decimal]4.20),([decimal]3.80),([decimal]2.90),([decimal]2.30),([decimal]2.29),([decimal]2.27),([decimal]2.24),([decimal]2.22),([decimal]2.20)); Q=@(([decimal]4.0),([decimal]4.65),([decimal]5.0),([decimal]5.35),([decimal]5.48),([decimal]5.55),([decimal]5.53),([decimal]5.49),([decimal]5.45),([decimal]5.40))
 M=@(81,82,83,76,76,75,74,72,71,72); P=@(100,115,75,55,85,81,78,76,74,75); U=@(27,33,42,48,([decimal]57.3),60,63,66,70,([decimal]73.4))
 K=@(270,465,335,100,30,20,15,12,8,5); H=@(115,89,53,29,20,15,12,9,7,6); XCap=7; End=10; CustomerGov=([decimal]0.64)
 }
}
# 10X allocations and net grants. Q4 in-place cash capex includes 10X spending.
[decimal]$q4Cap = ([decimal]136.250)
[decimal]$q4CashOperating = 28
[decimal]$q4OtherReinvestment = 3
[decimal]$q4CashInterestIncome = 12
[decimal]$q4MatRevenue = ([decimal]107.9)
[decimal]$q4MagRevenue = ([decimal]19.4)
[decimal]$q4Debit = 2
[decimal]$q4PhysicalDA = 22
[decimal]$q4PpaDA = 13
[decimal]$q4WC = 10
$projectGrants = @(47,10,3,0,0,0,0,0,0,0)
$precursors = @([decimal]12.6,0,0,0,0,0,0,0,0,0)
$benchmark = @(100,124,78,55,91,96,98,101,100,97)
$reeThroughput = @(48,54,56,57,58,59,59,60,60,60)
$incrementB = @(([decimal]0.08),([decimal]0.07),([decimal]0.063),([decimal]0.054),([decimal]0.046),([decimal]0.039),([decimal]0.034),([decimal]0.030),([decimal]0.028),([decimal]0.025))
# Default disposal inputs: realisable cash, trade receivables, inventory, PP&E, other,
# then senior debt, other priority claims and wind-down cash costs.
$defaultInputs = @(245,58,131,795,32,1260,191,83)
# Latest-verifiable preference; quarterly accumulation to model date.
[decimal]$preferredFloor = ([decimal]435.580)


function MaxD([decimal]$a,[decimal]$b) { return [math]::Max($a,$b) }
function MinD([decimal]$a,[decimal]$b) { return [math]::Min($a,$b) }
function Factor([decimal]$rate,[int]$periods) {
    [decimal]$f = 1
    for ($i=1; $i -le $periods; $i++) { $f *= 1+$rate }
    return $f
}
function Opening($p) {
    [decimal]$spent = [decimal]76 / 92
    [decimal]$capital = $sepCommonAndPreferred + $sepDebt - $sepCash + $p.OperatingCash
    [decimal]$cash = $sepCash + $spent * ($q4CashOperating + $q4CashInterestIncome - $q4Cap - $q4OtherReinvestment - $q4Debit)
    [decimal]$ppe = $sepPPE + $spent * ($q4Cap - $q4PhysicalDA)
    [decimal]$ppa = $sepPPA - $spent * $q4PpaDA
    [decimal]$wc = $sepWC + $spent * $q4WC
    [decimal]$other = $capital - $p.OperatingCash - $sepPPE - $sepPPA - $sepWC + $spent * $q4OtherReinvestment
    return @{
        L=$sepDebt/$capital; Cash=$cash; Excess=$cash-$p.OperatingCash; PPE=$ppe
        PPA=$ppa; WC=$wc; Other=$other; Debt=$sepDebt-$spent*$q4Debit
        IC=$p.OperatingCash+$ppe+$ppa+$wc+$other
    }
}
function Blend([decimal]$prev,[decimal]$current,[int]$yr) {
    [decimal]$prevDays = 365 + [int][datetime]::IsLeapYear($yr-1)
    if ($yr -eq 2027) { $prevDays = 92 }
    [decimal]$days = 365 + [int][datetime]::IsLeapYear($yr)
    return $prev*16/$prevDays + $current*(1-16/$days)
}
function Calendar($id,$p,[int]$yr,$recent) {
    $a=$paths[$id]
    [int]$i=$yr-2027
    [decimal]$u=$p.MagnetUtilization
    if ($i -lt 10) {
        [decimal]$iKt = $a.I[$i]
        [decimal]$xKt = $a.X[$i]
        [decimal]$newKt = 0
        if ($a.ContainsKey('New')) { $newKt=$a.New[$i] }
        [decimal]$eKt=$a.O[$i]
        [decimal]$qKt=$a.Q[$i]
        [decimal]$magPrice=$a.M[$i]
        [decimal]$oxide=$a.P[$i]
        [decimal]$otherSales=$a.U[$i]*(1+(MinD 1 ($i/[decimal]4))*($p.Byproducts/[decimal]66.5-1))
        [decimal]$ref=$benchmark[$i]
        [decimal]$reo=$reeThroughput[$i]
        [decimal]$preSales=$precursors[$i]
        [decimal]$build=$a.K[$i]*$p.ProjectCapex/1200+$a.H[$i]
        [decimal]$grant=$projectGrants[$i]
        if ($id -eq 'D') { $grant *= ([decimal]0.36) }
        elseif ($id -eq 'C' -and $i -ge 3) { $grant *= ([decimal]0.5) }
        [decimal]$wcExtra=@(75,123,141,109,80,56,39,24,11,0)[$i]
        if ($id -eq 'D') { $wcExtra*=([decimal]0.55) }
        if ($id -eq 'B' -and $i -ge 5) { $wcExtra+=36 }
        [decimal]$corporate=$p.Corporate + @(0,3,6,7,4,2,1,0,0,0)[$i]
        [decimal]$sbc=$p.StartSBC+($i*([decimal]1.25))
        [decimal]$matFixed=@(88,93,97,100,96,92,91,91,91,91)[$i]
        [decimal]$indFixed=@(23,26,29,31,32,33,33,33,33,33)[$i]
        [decimal]$xFixed=0
        if ($a.XCap -gt 0) { $xFixed=@(3,10,27,35,39,42,43,43,43,43)[$i] }
        if ($id -eq 'C') { $xFixed *= ([decimal]0.80) }
        if ($id -eq 'D') { $matFixed -= 7; $indFixed -= 4; $corporate -= 8 }
        [decimal]$xDA=@(0,0,20,50,66,71,74,77,79,80)[$i]
        if ($id -eq 'C') { $xDA=@(0,0,0,22,31,36,40,44,46,46)[$i] }
        if ($id -eq 'D') { $xDA=0 }
        [decimal]$da=79+([decimal]$i*4)+$xDA
        if ($id -eq 'B' -and $i -ge 5) { $da+=($i-4)*9 }
        [decimal]$maintenance=$p.Maintenance*([decimal]0.73 + $i*[decimal]0.023) + ([decimal]0.62)*$xDA
        [decimal]$otherNet=@(8,13,17,13,10,9,9,8,8,8)[$i]
    } else {
        [decimal]$scale=1+$incrementB[$i-10]
        [decimal]$iKt=$recent.IKt
        [decimal]$xKt=$recent.XKt
        [decimal]$newKt=$recent.NewKt*$scale
        [decimal]$eKt=$recent.EKt*$scale
        [decimal]$qKt=$recent.QKt
        [decimal]$magPrice=$recent.BaseMag*(1+($scale-1)*([decimal]0.68))
        [decimal]$oxide=$recent.BaseOx*(1+($scale-1)*([decimal]0.60))
        [decimal]$otherSales=$recent.OtherSales*$scale
        [decimal]$ref=$recent.Ref
        [decimal]$reo=$recent.REO
        [decimal]$preSales=0
        [decimal]$build=@(135,110,100,82,64,57,51,46,37,35)[$i-10]
        [decimal]$grant=0
        [decimal]$wcExtra=@(36,34,31,28,22,18,13,9,5,0)[$i-10]
        [decimal]$corporate=$recent.Corporate*(1+($scale-1)*([decimal]0.52))
        [decimal]$sbc=$recent.SBC*(1+($scale-1)*([decimal]0.55))
        [decimal]$matFixed=$recent.MatFixed*(1+($scale-1)*([decimal]0.66))
        [decimal]$indFixed=$recent.IndFixed*(1+($scale-1)*([decimal]0.55))
        [decimal]$xFixed=$recent.XFixed*(1+($scale-1)*([decimal]0.55))
        [decimal]$da=$recent.PhysDA*(1+($scale-1)*([decimal]0.60))
        [decimal]$maintenance=$recent.Maint*(1+($scale-1)*([decimal]0.65))
        [decimal]$otherNet=$recent.OtherNet*(1+($scale-1)*([decimal]0.70))
    }
    # Avoidable costs and impaired-capacity depreciation are removed from the persistent asset base.
    if ($i -ge 2 -and ($id -eq 'C' -or $id -eq 'D' -or $id -eq 'F')) {
        [decimal]$rightSize = MinD 1 (($i-1)/[decimal]5)
        if ($id -eq 'D') {
            $reo -= 17*$rightSize
            $matFixed -= 23*$rightSize
            $indFixed -= 9*$rightSize
            $sbc -= 23*$rightSize
            $corporate -= 9*$rightSize
            $da -= 27*$rightSize
            $maintenance -= 19*$rightSize
        } elseif ($id -eq 'C') {
            $reo -= 12*$rightSize
            $matFixed -= 18*$rightSize
            $indFixed -= 7*$rightSize
            $xFixed -= 13*$rightSize
            $sbc -= 18*$rightSize
            $corporate -= 8*$rightSize
            $da -= 46*$rightSize
            $maintenance -= 15*$rightSize
        } else {
            $reo -= 7*$rightSize
            $matFixed -= 14*$rightSize
            $indFixed -= 8*$rightSize
            $xFixed -= 10*$rightSize
            $sbc -= 16*$rightSize
            $corporate -= 8*$rightSize
            $da -= 35*$rightSize
            $maintenance -= 12*$rightSize
        }
    }
    # Installed presses, furnaces and separation capacity require a replacement budget.
    # Phase in the cash replacement allowance after first commissioning cycles.
    if ($i -ge 5) {
        [decimal]$replacementRatio = MinD ([decimal]0.94) ([decimal]0.78 + ([decimal]0.04)*($i-5))
        $maintenance=MaxD $maintenance ($da*$replacementRatio)
    }
    # Floored output is limited to eligible manufactured or sold kg. Feedstock is 0.40 kg NdPr per finished kg.
    [decimal]$useRamp=MinD 1 ([decimal]$i/3)
    [decimal]$ind=$iKt*(1+($u-1)*$useRamp)
    [decimal]$ten=$xKt*(1+($u-1)*$useRamp)
    [decimal]$new=$newKt*(1+($u-1)*$useRamp)
    [decimal]$magKt=$ind+$ten+$new
    [decimal]$feed=$p.MagnetFeed*$magKt
    [decimal]$mountainFeed=MinD $feed (MaxD 0 ($qKt-$eKt))
    [decimal]$boughtFeed=MaxD 0 ($feed-$mountainFeed)
    [decimal]$actualOx=$oxide*$p.OxidePrice/95
    [decimal]$actualMag=$magPrice*$p.MagnetASP/85
    [decimal]$cy=$(if ($i -lt 10) { $ref } else { 97 })
    [decimal]$mined=MinD $qKt ($eKt+$mountainFeed+$(if ($i -lt 4) {([decimal]0.17)} else {([decimal]0.04)}))
    [decimal]$materialsRevenue=$eKt*$actualOx+$otherSales
    [decimal]$magRevenue=$magKt*$actualMag+$preSales
    [decimal]$matUnit=$p.MaterialsCost + @(10,6,4,2,0,0,0,0,0,0)[(MinD 9 $i)]
    if ($i -ge 10) { $matUnit *= $actualOx / ($p.OxidePrice*100/95) }
    # A $1.45/kg concentrate stream includes mine/flotation cash costs. Separation variable charge
    # represents conversion, reagents, residue, freight and power on NdPr passing the circuit.
    [decimal]$mineCost=$reo*([decimal]1.45)
    if ($i -ge 10) { $mineCost*=$matUnit/$p.MaterialsCost }
    [decimal]$matSeparate=$mined*$matUnit
    [decimal]$matOtherCost=$otherSales*([decimal]0.50)
    [decimal]$conversion=$p.MagnetConversion+@(13,8,5,3,1,0,0,0,0,0)[(MinD 9 $i)]
    if ($i -ge 10) { $conversion*=$actualMag/($p.MagnetASP*88/85) }
    [decimal]$boughtPrice=$actualOx + 8
    [decimal]$magCashCost=$magKt*$conversion+$boughtFeed*$boughtPrice+$indFixed+$xFixed+$preSales*([decimal]0.73)
    [decimal]$corpCost=$corporate+$sbc
    [decimal]$ppa=0
    if ($i -lt 9 -and ($id -ne 'D' -or $i -eq 0)) {
        [decimal]$ppaBenchmark=$cy*$p.OxidePrice/95
        [decimal]$ppa=(MaxD 0 (110-$ppaBenchmark))*$mined*$p.GuaranteeCollection
        if ($a.XCap -ge 7 -and $i -ge 4) { $ppa-=(MaxD 0 ($ppaBenchmark-110))*$mined*([decimal]0.30) }
        if ($id -eq 'D') { $ppa *= ([decimal]0.5) }
    }
    [decimal]$xPremium=0
    [decimal]$xSettle=0
    [decimal]$allowedEBITDA=0
    [decimal]$xTerm=0
    if ($id -eq 'C') { if ($yr -ge 2030 -and $yr -lt 2040) { $xTerm=1 } }
    elseif ($id -ne 'D' -and $yr -ge 2029 -and $yr -lt 2039) { $xTerm=1 }
    if ($ten -gt 0 -and $xTerm -gt 0) {
        [decimal]$shareIntFeed=$mountainFeed/$magKt
        [decimal]$xCostPer=$conversion+($shareIntFeed*($matUnit+9)) + ($p.MagnetFeed-$shareIntFeed)*$boughtPrice + $xFixed/$ten
        [decimal]$invoice=$xCostPer
        $xPremium=($invoice-$actualMag)*$ten*(MinD 1 (MaxD 0 ($a.CustomerGov+$p.DoWBuyShift)))
        # Eligible results include product cash margin, production credit and an allowance for shared services.
        $allowedEBITDA=$ten*($actualMag-$xCostPer)+$xPremium-7
        [decimal]$floor=140*(Factor ([decimal]0.02) ($yr-2025))*(MinD 1 ($a.XCap/[decimal]7))
        if ($i -le 3 -and $id -ne 'C') { $floor *= $(if ($i -eq 2) {([decimal]0.55)} else {([decimal]0.84)}) }
        if ($id -eq 'C' -and $i -eq 3) { $floor *= ([decimal]0.7) }
        if ($allowedEBITDA -lt $floor) { $xSettle=($floor-$allowedEBITDA)*$p.GuaranteeCollection }
        elseif ($a.XCap -ge 7 -and $i -ge 4) {
            [decimal]$over=$allowedEBITDA-$floor
            $xSettle=-(MinD 30 $over)-(MaxD 0 ($over-30))*([decimal]0.50)
        }
    }
    [decimal]$credit=0
    if ($yr -le 2033) {
        $credit=([decimal]0.10) * ($mined*$matUnit+$mineCost+([decimal]0.8)*$matFixed) * ([decimal]0.96)
        if ($yr -ge 2031) { $credit *= (2034-$yr)/[decimal]4 }
    }
    # Underlying working capital includes long-lived safety stock, receivables and trade/customer funding.
    [decimal]$wa=$p.WorkingCapital*($materialsRevenue+$magRevenue+$xPremium)+$wcExtra+20
    # Settlement lags assumed 50 calendar days NdPr and 90 days 10X.
    $wa += $ppa*50/365 - $xSettle*90/365 + ([decimal]0.75)*$credit
    # Apple milestone cash netted against WC. Existing deferrals unwind as earned.
    [decimal]$apple=@(95,125,144,136,109,75,47,16,0,0)[(MinD 9 $i)]
    if ($id -eq 'D' -or $id -eq 'C') { $apple = MaxD (70-8*$i) ($apple*[decimal]0.42) }
    $wa -= $apple
    return [ordered]@{
        MatRev=$materialsRevenue; MagRev=$magRevenue; XP=$xPremium; XS=$xSettle; PPA=$ppa; Credit=$credit
        Mine=$mineCost; Sep=$matSeparate; MatOther=$matOtherCost; MatFixed=$matFixed; MagCost=$magCashCost
        Corporate=$corporate; SBC=$sbc; PhysDA=$da; GrossCap=$build+$maintenance; Grants=$grant
        OtherNet=$otherNet; WC=$wa; REO=$reo; NdMade=$mined; NdSold=$eKt; NdPrice=$actualOx
        Ind=$ind; X=$ten; New=$new; MagPrice=$actualMag; IntFeed=$mountainFeed; ExtFeed=$boughtFeed
        IKt=$iKt; XKt=$xKt; NewKt=$newKt; EKt=$eKt; QKt=$qKt; BaseMag=$magPrice; BaseOx=$oxide
        OtherSales=$otherSales; Ref=$ref; IndFixed=$indFixed; XFixed=$xFixed; Maint=$maintenance
        EligEBITDA=$allowedEBITDA; MagConversion=$conversion; SepUnit=$matUnit
    }
}


function Tax($p,[decimal]$ebit,[decimal]$ebitda,[decimal]$interest,[decimal]$n,[decimal]$sn,[decimal]$carry,[decimal]$c,[decimal]$ppaDA,[decimal]$bonus) {
    [decimal]$ded=MinD ($interest+$carry) (MaxD 0 (($ebitda*([decimal]0.30))))
    [decimal]$carry=$carry+$interest-$ded
    [decimal]$stateIncome=$ebit-$interest+$ppaDA-$bonus
    [decimal]$stateUsed=MinD $sn (MaxD 0 ($stateIncome*([decimal]0.65)))
    [decimal]$stateTax=(MaxD 0 ($stateIncome-$stateUsed))*$p.TaxState
    [decimal]$sn=$sn-$stateUsed+(MaxD 0 (-$stateIncome))
    [decimal]$taxable=$ebit-$ded-$stateTax+$ppaDA-$bonus
    [decimal]$used=MinD $n (MaxD 0 ($taxable*([decimal]0.80)))
    [decimal]$n=$n-$used+(MaxD 0 (-$taxable))
    [decimal]$f=MaxD 0 (($taxable-$used)*([decimal]0.21))
    [decimal]$ct=MinD $c ($f*([decimal]0.75))
    return @{ Cash=$stateTax+$f-$ct; N=$n; SN=$sn; Carry=$carry; C=$c-$ct }
}
function Interest($p,[int]$year,[decimal]$debt,$id) {
    [decimal]$ref=$p.Refinance
    if ($id -eq 'C') { $ref+=([decimal]0.010) }
    if ($id -eq 'D') { $ref+=([decimal]0.017) }
    if ($id -eq 'F') { $ref+=([decimal]0.006) }
    [decimal]$d2030=0
    if ($year -lt 2030) { $d2030=MinD ([decimal]862.8) $debt }
    elseif ($year -eq 2030) { $d2030=MinD (([decimal]862.8)*75/365) $debt }
    [decimal]$fed=0
    if ($year -lt 2037) { $fed=MinD 150 ($debt-$d2030) }
    elseif ($year -eq 2037) { $fed=MinD (150*228/365) ($debt-$d2030) }
    [decimal]$equip=[decimal]0
    if ($year -lt 2031) { $equip=MinD (MaxD 0 (([decimal]30.34)-5*($year-2027))) ($debt-$d2030-$fed) }
    return $d2030*([decimal]0.03)+$fed*([decimal]0.0538)+$equip*([decimal]0.0725)+($debt-$d2030-$fed-$equip)*$ref
}
function Evaluate($id,$p,[decimal]$rate,[bool]$noBorrow=$false,[bool]$freeze=$false) {
    $opening=Opening $p
    [decimal]$L=$opening.L
    if ($noBorrow) { $L=0 }
    if ($id -eq 'E') {
        [decimal]$gross=$defaultInputs[0]+$defaultInputs[1]+$defaultInputs[2]+$defaultInputs[3]+$defaultInputs[4]
        [decimal]$costs=$defaultInputs[5]+$defaultInputs[6]+$defaultInputs[7]
        [decimal]$pref=$preferredFloor*(Factor ([decimal]0.0175) 17)
        [decimal]$raw=($gross-$costs-$pref)/(Factor $rate 4)/$shares
        return [pscustomobject]@{ ID=$id; Name=$names[$id]; Probability=$prob[$id]; Gross=$gross; Claims=$costs; Preference=$pref; Raw=$raw; Value=(MaxD 0 $raw) }
    }
    $a=$paths[$id]
    [decimal]$q4Ppa=11
    [decimal]$q4Credit=8
    $prior=[ordered]@{
        MatRev=$q4MatRevenue; MagRev=$q4MagRevenue; XP=0; XS=0; PPA=$q4Ppa; Credit=$q4Credit
        Mine=19; Sep=23; MatOther=3; MatFixed=25; MagCost=15; Corporate=13; SBC=13
        PhysDA=$q4PhysicalDA; GrossCap=$q4Cap; Grants=0; OtherNet=$q4OtherReinvestment; WC=$sepWC+$q4WC
        REO=12; NdMade=([decimal]1.08); NdSold=([decimal]1.05); NdPrice=98; Ind=([decimal]0.055); X=0; New=0; MagPrice=80; IntFeed=([decimal]0.022)
        ExtFeed=0; OtherSales=5; EligEBITDA=0
    }
    [decimal]$oldPPE=$opening.PPE
    [decimal]$oldPPA=$opening.PPA
    [decimal]$oldWC=$opening.WC
    [decimal]$oldOther=$opening.Other
    [decimal]$oldDebt=$opening.Debt
    [decimal]$oldEq=$opening.IC-$opening.Debt
    [decimal]$n=$p.FederalNOL
    [decimal]$sn=([decimal]106.6)
    [decimal]$icf=0
    [decimal]$cr=$p.TaxCredits
    [decimal]$df=1
    [decimal]$pv=0
    [decimal]$lastRev=([decimal]399.479)
    [decimal]$cumFunding=0
    [decimal]$minCumFunding=0
    [decimal]$previousWC=$prior.WC
    $rows=[System.Collections.Generic.List[object]]::new()
    $flowKeys=@('MatRev','MagRev','XP','XS','PPA','Credit','Mine','Sep','MatOther','MatFixed','MagCost','Corporate','SBC',
                 'PhysDA','GrossCap','Grants','OtherNet','REO','NdMade','NdSold','Ind','X','New','IntFeed','ExtFeed','OtherSales','EligEBITDA')
    for ($t=1; $t -le $a.End; $t++) {
        [int]$yr=2026+$t
        $cur=Calendar $id $p $yr $prior
        $f=[ordered]@{}
        foreach ($key in $flowKeys) { $f[$key]=Blend $prior[$key] $cur[$key] $yr }
        [decimal]$xClass=$(if ($id -eq 'D' -and $t -eq 2) { $oldPPA } else { 0 })
        [decimal]$ppaDA=MinD $oldPPA (Blend $q4PpaDA $(if ($t -lt 5) { 45 } else { 0 }) $yr)
        if ($t -gt 1) { $ppaDA=MinD $oldPPA 45 }
        if ($xClass -gt 0) { $ppaDA=$xClass }
        [decimal]$reven=$f.MatRev+$f.MagRev+$f.XP
        [decimal]$matCash=$f.Mine+$f.Sep+$f.MatOther+$f.MatFixed
        [decimal]$ebitda=$reven+$f.PPA+$f.XS+$f.Credit-$matCash-$f.MagCost-$f.Corporate-$f.SBC
        [decimal]$underRev=$reven-$f.XP
        [decimal]$underEbit=$ebitda-$f.PhysDA-$f.PPA-$f.XS-$f.Credit-$f.XP
        [decimal]$cap=$f.GrossCap-$f.Grants
        [decimal]$costDep=$f.PhysDA
        [decimal]$riskWorking=$cur.WC
        [decimal]$blendWeight=16/[decimal](365+[int][datetime]::IsLeapYear($yr))
        [decimal]$wc=$riskWorking*(1-$blendWeight)+$previousWC*$blendWeight
        [decimal]$other=$f.OtherNet
        [int]$preFade=$(if ($id -eq 'B') { 15 } else { 7 })
        if ($freeze -and $t -gt $preFade) {
            $pre=$rows[$preFade-1]
            $underEbit=$pre.UnderMargin*$underRev
            $costDep=$pre.PhysDA/$pre.UnderRev*$underRev
            $cap=$pre.Cap/$pre.UnderRev*$underRev
            [decimal]$coreWC=$pre.CoreWC/$pre.UnderRev*$underRev
            $wc=$coreWC+$f.PPA*50/365-$f.XS*90/365
            $ebitda=$underEbit+$costDep+$f.PPA+$f.XS+$f.Credit+$f.XP
        }
        [decimal]$ebit=$ebitda-$costDep-$ppaDA
        [decimal]$int=Interest $p $yr $oldDebt $id
        [decimal]$extraTaxDA=0
        # Eligible accelerated basis estimate declines after commissioning, never caps the federal credit pool.
        if ($t -le 5) { $extraTaxDA=(MaxD 0 ($cap-$costDep))*([decimal]0.22) }
        $tax=Tax $p $ebit $ebitda $int $n $sn $icf $cr $ppaDA $extraTaxDA
        $n=$tax.N
        $sn=$tax.SN
        $icf=$tax.Carry
        $cr=$tax.C
        [decimal]$net=$ebit-$int-$tax.Cash
        [decimal]$inv=$cap-$costDep-$ppaDA+($wc-$oldWC)+$other
        [decimal]$borrow=$L*$inv
        # Required paydown from owners/treasury when rolling the convertible in stressed paths.
        if ($id -eq 'D') {
            $borrow=0
            if ($t -eq 4) { $borrow=-520 }
        } elseif ($id -eq 'C' -or $id -eq 'F') {
            $borrow=(MinD $L ([decimal]0.28))*$inv
            if ($t -eq 4) { $borrow-=280 }
        }
        [decimal]$fcfe=$net-$inv+$borrow
        [decimal]$endPPE=$oldPPE+$cap-$costDep
        [decimal]$endPPA=$oldPPA-$ppaDA
        [decimal]$endOther=$oldOther+$other
        [decimal]$endDebt=$oldDebt+$borrow
        [decimal]$endEquity=$oldEq+$net-$fcfe
        [decimal]$capital=$p.OperatingCash+$endPPE+$endPPA+$wc+$endOther
        if ([math]::Abs($capital-$endDebt-$endEquity) -gt ([decimal]0.0000001)) { throw "Unbalanced $id year $t" }
        $df*=1+$rate
        $pv+=$fcfe/$df
        $cumFunding+=$fcfe
        $minCumFunding=MinD $minCumFunding $cumFunding
        $rows.Add([pscustomobject][ordered]@{
            ID=$id; Period=$t; Date="$yr-12-15"; MatRev=$f.MatRev; MagRev=$f.MagRev+$f.XP; Revenue=$reven
            YoY=$reven/$lastRev-1; NdSold=$f.NdSold; NdMade=$f.NdMade; NdASP=($f.MatRev-$f.OtherSales)/$f.NdSold
            Indep=$f.Ind; TenX=$f.X; OtherMag=$f.New; REO=$f.REO; IntFeed=$f.IntFeed; ExtFeed=$f.ExtFeed
            Mine=$f.Mine; Separation=$f.Sep; MatFixed=$f.MatFixed; MatOther=$f.MatOther; MagCost=$f.MagCost
            Corporate=$f.Corporate; SBC=$f.SBC; PPA=$f.PPA; Credit=$f.Credit; XS=$f.XS; XP=$f.XP; EBITDA=$ebitda
            DA=$costDep+$ppaDA; PhysDA=$costDep; PpaDA=$ppaDA; EBIT=$ebit; Margin=$ebit/$reven
            Interest=$int; Tax=$tax.Cash; Net=$net; GrossCap=$f.GrossCap; Grants=$f.Grants; Cap=$cap; dWC=$wc-$oldWC
            Other=$other; Invest=$inv; Borrow=$borrow; OwnerCF=$fcfe; DF=1/$df; PV=$fcfe/$df
            OpCash=$p.OperatingCash; PPE=$endPPE; PPAAsset=$endPPA; WC=$wc; OtherAssets=$endOther
            InvestedCapital=$capital; Debt=$endDebt; Equity=$endEquity; FederalNOL=$n; StateNOL=$sn; InterestCarry=$icf
            TaxCreditCarry=$cr; UnderRev=$underRev; UnderEBIT=$underEbit; UnderMargin=$underEbit/$underRev
            CoreWC=$wc-$f.PPA*50/365+$f.XS*90/365; EligibleEBITDA=$f.EligEBITDA
        })
        $oldEq=$endEquity
        $oldDebt=$endDebt
        $oldPPE=$endPPE
        $oldPPA=$endPPA
        $oldWC=$wc
        $oldOther=$endOther
        $lastRev=$reven
        $previousWC=$riskWorking
        $prior=$cur
    }
    $last=$rows[$rows.Count-1]
    [decimal]$ret=$rate
    if ($id -eq 'C' -or $id -eq 'D') { $ret=MaxD $rate $p.ProtectedR }
    if ($id -eq 'D') { $L=0 }
    if ($id -eq 'C' -or $id -eq 'F') { $L=MinD $L ([decimal]0.28) }
    [decimal]$g=$p.Growth
    [decimal]$taxRate=([decimal]0.21)+(1-([decimal]0.21))*$p.TaxState
    [decimal]$tEbit=$last.UnderEBIT*(1+$g)
    [decimal]$nopat=$tEbit-(MaxD 0 ($tEbit*$taxRate))
    # Apply the requested terminal formula even to signed downside NOPAT.
    [decimal]$tInvest=$nopat*$g/$ret
    [decimal]$steadyDebt=$last.Debt
    if ($id -eq 'C') { [decimal]$steadyRate=$p.Refinance+([decimal]0.010) }
    elseif ($id -eq 'D') { [decimal]$steadyRate=$p.Refinance+([decimal]0.017) }
    elseif ($id -eq 'F') { [decimal]$steadyRate=$p.Refinance+([decimal]0.006) }
    else { [decimal]$steadyRate=$p.Refinance }
    [decimal]$tInt=$steadyDebt*$steadyRate
    [decimal]$tNet=$tEbit-$tInt-(MaxD 0 (($tEbit-$tInt)*$taxRate))
    [decimal]$tFCFE=$tNet-(1-$L)*$tInvest
    [decimal]$tv=$tFCFE/($rate-$g)
    # Finite tail after final explicit year. Add incremental contract economics and remaining usable
    # tax attributes only, then release settlement receivables in the year after expiry.
    [decimal]$tailPV=0
    [decimal]$obligation=-$last.XS*90/365
    $tailRows=[System.Collections.Generic.List[object]]::new()
    for ($j=1; $j -le 12; $j++) {
        [decimal]$mult=Factor $g ($j-1)
        [int]$tyr=2026+$a.End+$j
        [decimal]$xp=0
        [decimal]$xs=0
        [decimal]$ppa=0
        if ($a.End -eq 10 -and ($id -eq 'A' -or $id -eq 'C' -or $id -eq 'F')) {
            [int]$exp=$(if ($id -eq 'C') {2040} else {2039})
            [decimal]$supportYearFraction=0
            if ($tyr -lt $exp) { $supportYearFraction=1 }
            elseif ($tyr -eq $exp) { $supportYearFraction=16/[decimal]365 }
            if ($supportYearFraction -gt 0) {
                [decimal]$xp=$last.XP*$mult*$supportYearFraction
                $xs=($last.XS+($a.XCap/7)*140*(Factor ([decimal]0.02) 11)*((Factor ([decimal]0.02) $j)-1))*$supportYearFraction
            }

        }
        [decimal]$next=-$xs*90/365
        [decimal]$dwc=$next-$obligation
        $obligation=$next
        [decimal]$tailEbit=$tEbit*$mult
        [decimal]$tailInt=$tInt*$mult
        [decimal]$tailDA=$last.PhysDA*(1+$g)*$mult
        [decimal]$noAttributeCash=(MaxD 0 (($tailEbit-$tailInt)*$taxRate))
        $adjTax=Tax $p ($tailEbit+$xp+$xs+$ppa) ($tailEbit+$tailDA+$xp+$xs+$ppa) $tailInt $n $sn $icf $cr 0 0
        $n=$adjTax.N
        $sn=$adjTax.SN
        $icf=$adjTax.Carry
        $cr=$adjTax.C
        [decimal]$adj=$xp+$xs+$ppa-($adjTax.Cash-$noAttributeCash)-(1-$L)*$dwc
        # Only use positive attribute benefit where available. No ongoing 163(j) difference is
        # included in the tail beyond the contract or the usable opening tax attributes.
        if ($xp+$xs+$ppa -eq 0 -and $adj -lt 0) { $adj=-(1-$L)*$dwc }
        if ([math]::Abs($adj) -gt ([decimal]0.001)) {
            [decimal]$apv=$adj/(Factor $rate ($a.End+$j))
            $tailPV+=$apv
            $tailRows.Add([pscustomobject]@{ID=$id; Year=$tyr; Premium=$xp; Settlement=$xs; TaxDelta=$adjTax.Cash-$noAttributeCash; dWC=$dwc; OwnerCF=$adj; PV=$apv})
        }
    }
    [decimal]$pvTV=$tv/$df
    [decimal]$total=$pv+$pvTV+$tailPV+$opening.Excess
    [decimal]$raw=$total/$shares
    return [pscustomobject][ordered]@{
        ID=$id; Name=$names[$id]; Probability=$prob[$id]; Rows=$rows; TailRows=$tailRows
        R=$ret; G=$g; Rein=$g/$ret; TRevenue=$last.UnderRev*(1+$g); TEBIT=$tEbit; NOPAT=$nopat; TNet=$tNet
        TInterest=$tInt; TInvest=$tInvest; TBorrow=$L*$tInvest; TFCFE=$tFCFE; TV=$tv; PVFlows=$pv
        PVTV=$pvTV; PVTail=$tailPV; Excess=$opening.Excess; CommonEquity=$total; Raw=$raw; Value=(MaxD 0 $raw)
        PeakFunding=-$minCumFunding; Room=$opening.Excess+$p.OperatingCash+$minCumFunding
    }
}
function Weighted($p,[decimal]$rate) {
    [decimal]$v=0
    foreach ($id in $prob.Keys) { $v += $prob[$id]*(Evaluate $id $p $rate).Value }
    return $v
}
function Reset-Inputs {
    $p=[ordered]@{}
    foreach ($key in $base.Keys) { $p[$key]=$base[$key] }
    return $p
}
if ((Factor ([decimal]0.10) 2) -ne [decimal]1.21 -or [math]::Round(100/(Factor ([decimal]0.10) 2),4) -ne ([decimal]82.6446)) {
    throw 'Decimal discount check failed.'
}
[decimal]$pTotal=0
foreach ($val in $prob.Values) { $pTotal+=$val }
if ($pTotal -ne 1) { throw 'Probabilities do not sum to one.' }
if (-not $PreEvidence) {
    $base.Refinance = [decimal]0.070
    $base.Corporate = [decimal]46
}
$p=Reset-Inputs
$opening=Opening $p
'Opening  | Liquidity {0:F3} | Excess {1:F3} | L {2:P6} | PPE {3:F3} | PPA {4:F3} | WC {5:F3} | Other {6:F3} | IC {7:F3} | Debt {8:F3} | Eq {9:F3}' -f $opening.Cash,$opening.Excess,$opening.L,$opening.PPE,$opening.PPA,$opening.WC,$opening.Other,$opening.IC,$opening.Debt,($opening.IC-$opening.Debt)
$runs=[ordered]@{}
foreach ($id in $prob.Keys) {
    $runs[$id]=Evaluate $id $p $r
    $m=$runs[$id]
    if ($id -eq 'E') { '{0} | Gross {1:F2} | Claims {2:F2} | Preferred {3:F2} | Raw {4:F3} | Floor {5:F3}' -f $id,$m.Gross,$m.Claims,$m.Preference,$m.Raw,$m.Value }
    else {
        $l=$m.Rows[$m.Rows.Count-1]
        '{0} | P1 {1:F2} | P5 {2:F2} | P10 {3:F2} | End growth {4:P2} | End margins {5:P2}/{6:P2} | PV flow {7:F2} | PV TV {8:F2} | Tail {9:F2} | Eq {10:F2} | Raw {11:F3} | Floor {12:F3} | Funding {13:F2}' -f $id,$m.Rows[0].Revenue,$m.Rows[4].Revenue,$m.Rows[9].Revenue,$l.YoY,$l.Margin,$l.UnderMargin,$m.PVFlows,$m.PVTV,$m.PVTail,$m.CommonEquity,$m.Raw,$m.Value,$m.PeakFunding
    }
}
'Weighted {0:F6}' -f (Weighted $p $r)
$sens=[System.Collections.Generic.List[object]]::new()
foreach ($id in $prob.Keys) {
    $sens.Add([pscustomobject]@{ ID=$id; Low=(Evaluate $id $p ($r-([decimal]0.01))).Value; High=(Evaluate $id $p ($r+([decimal]0.01))).Value
                               NoNew=(Evaluate $id $p $r $true).Value; Frozen=(Evaluate $id $p $r $false $true).Value })
}
$sens | Format-Table
$ranking=[System.Collections.Generic.List[object]]::new()
foreach ($key in $ranges.Keys) {
    $p=Reset-Inputs
    $p[$key]=[decimal]$ranges[$key][0]
    $low=Weighted $p $r
    $p[$key]=[decimal]$ranges[$key][1]
    $high=Weighted $p $r
    $ranking.Add([pscustomobject]@{ Input=$key; Base=$base[$key]; Lower=$ranges[$key][0]; Upper=$ranges[$key][1]
                                  LowValue=$low; HighValue=$high; Span=[math]::Abs($high-$low) })
}
$ranking | Sort-Object Span -Descending | Format-Table
$ranking | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-range-results.csv')
$runs.Values | Where-Object ID -NE 'E' | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$runs.Values | Where-Object ID -NE 'E' | ForEach-Object { $_.TailRows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-finite-tail.csv')





function MarkdownTable([string]$title,[string[]]$heads,$rows,[string[]]$fields) {
    "### $title"
    ''
    '| ' + ($heads -join ' | ') + ' |'
    '| ' + (($heads | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($item in $rows) {
        $cells=foreach ($name in $fields) {
            $v=$item.$name
            if ($name -in 'Margin','UnderMargin','YoY','Probability','Rein','R') { '{0:P2}' -f $v }
            elseif ($name -in 'Raw','Value','Low','High','NoNew','Frozen') { '{0:F3}' -f $v }
            elseif ($v -is [decimal]) { if ($name -in 'NdSold','Indep','TenX','OtherMag','DF') { '{0:F2}' -f $v } else { '{0:F1}' -f $v } }
            else { "$v" }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
}
$docs=@(
    '# Forecast and valuation schedules'
    ''
    'All periods end December 15. USD millions except per share, percentages, factors and kt. Operating cash is 150 in every base balance sheet.'
    ''
    foreach ($id in $prob.Keys) {
        $m=$runs[$id]
        "## $id $($names[$id])"
        ''
        if ($id -eq 'E') {
            MarkdownTable 'Liquidation' @('Gross proceeds','Debt and priority/costs','Preference','Unfloored per share','Per-share value') @($m) @('Gross','Claims','Preference','Raw','Value')
            continue
        }
        MarkdownTable 'Operations' @('P','Materials','Magnetics','PPA','10X settlement','45X','SBC','EBIT','Margin','Interest','Tax','Net common') $m.Rows @('Period','MatRev','MagRev','PPA','XS','Credit','SBC','EBIT','Margin','Interest','Tax','Net')
        MarkdownTable 'Owner cash and funded asset balances' @('P','D&A','Capex net','Change WC','Other inv.','Net debt raised','Owner CF','PP&E','WC','PPA asset','Other net op.','IC','Debt','Equity') $m.Rows @('Period','DA','Cap','dWC','Other','Borrow','OwnerCF','PPE','WC','PPAAsset','OtherAssets','InvestedCapital','Debt','Equity')
        MarkdownTable 'Physical volume and gross cost' @('P','NdPr made kt','NdPr sold kt','NdPr $/kg','Indep. kt','10X kt','Other kt','Mine','Separation','Materials fixed','Materials other','Mag. cash costs','Corporate cash','Gross capex','Grant') $m.Rows @('Period','NdMade','NdSold','NdASP','Indep','TenX','OtherMag','Mine','Separation','MatFixed','MatOther','MagCost','Corporate','GrossCap','Grants')
        MarkdownTable 'Terminal-year calculations' @('Revenue','EBIT','NOPAT','Interest','NI to common','R','Reinv. share','Net inv.','Net borrowing','Owner CF','Terminal value') @($m) @('TRevenue','TEBIT','NOPAT','TInterest','TNet','R','Rein','TInvest','TBorrow','TFCFE','TV')
        MarkdownTable 'Valuation' @('PV forecast','PV terminal','PV finite tail','Excess','Unfloored common equity','Unfloored per share','Value per share') @($m) @('PVFlows','PVTV','PVTail','Excess','CommonEquity','Raw','Value')
        if ($m.TailRows.Count -gt 0) {
            MarkdownTable 'Finite contract and tax cash flows after forecast' @('Year','Cost-price adjustment','10X settlement','Incremental tax','Change WC','Owner CF','PV') $m.TailRows @('Year','Premium','Settlement','TaxDelta','dWC','OwnerCF','PV')
        }
    }
    MarkdownTable 'Sensitivities' @('ID','Base minus 100 bp','Base plus 100 bp','Without new borrowing','Ratios held at pre-fade year') $sens @('ID','Low','High','NoNew','Frozen')
    MarkdownTable 'Outcome table' @('ID','Name','Probability','Per-share value') $runs.Values @('ID','Name','Probability','Value')
)
$docs | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

$past=@(
    @(2022, [decimal]1312.634,0,[decimal]678.444,[decimal]1182.345,[decimal]327.411),
    @(2023, [decimal]1365.779,0,[decimal]681.980,[decimal]997.844,[decimal]-17.719),
    @(2024, [decimal]1054.880,0,[decimal]908.729,[decimal]850.868,[decimal]-169.426),
    @(2025, [decimal]1978.757,[decimal]413.611,[decimal]998.741,[decimal]1830.286,[decimal]-149.374),
    @('TTM',[decimal]1950.099,[decimal]413.611,$sepBookDebt,$sepCash,[decimal]-81.9)
)
foreach ($row in $past) {
    $pastCapital=$row[1]+$row[2]+$row[3]-$row[4]+$base.OperatingCash
    $pastReturn=$row[5]*([decimal]1-([decimal]0.21+([decimal]1-[decimal]0.21)*$base.TaxState))/$pastCapital
    '{0} past invested capital {1:F3} and ROIC {2:P2}' -f $row[0],$pastCapital,$pastReturn
}




