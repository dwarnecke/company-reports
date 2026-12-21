param(
    [ValidateSet('Base','Rank','All','One')][string]$Mode = 'All',
    [string]$Assumption,
    [decimal]$Value,
    [switch]$Schedules
)
$ErrorActionPreference = 'Stop'

# Sources are documented in the model report. Dollar amounts and shares are in billions.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]'0.0498'
$erp = [decimal]'0.0462'
$discountRate = $treasury + $erp
$shares = [decimal]12.455
$q4stub = [decimal]12 / [decimal]92
$elapsedQ4 = 1 - $q4stub
$baseP = [ordered]@{ Growth=0.035d; SearchYield=0.975d; SearchServing=1.08d
    CloudYield=[decimal]1; CloudCost=0.36d; ComputeCapital=[decimal]1
    Content=0.50d; Sbc=[decimal]1; Tax=0.205d
    Return=[decimal]1; PrivateMark=0.76d; DebtCost=0.052d
    Conversion=[decimal]1; WcDays=[decimal]50; FleetCapital=0.48d
    BoltOns=0.005d; ServerLife=6; TacSearch=0.161d; SharedRAndD=1d
    EarlyCloud=1d; EarlySearch=1d }
$ranges = [ordered]@{
    Growth=.025,.043; SearchYield=.84,1.13; SearchServing=.72,1.45
    CloudYield=.82,1.18; CloudCost=.27,.49; ComputeCapital=.79,1.22
    Content=.45,.57; Sbc=.86,1.15; Tax=.178,.235; Return=.55,1.55
    PrivateMark=.57,.91; DebtCost=.043,.066; Conversion=.55,1.32
    WcDays=42,59; FleetCapital=.32,.72; BoltOns=.0025,.009
    ServerLife=5,7; TacSearch=.132,.196; SharedRAndD=.78,1.27
    EarlyCloud=.89,1.14; EarlySearch=.93,1.06
}
$names = [ordered]@{ A='Search Adapts'; B='Assistant Bypass'; C='Distribution Opens'; D='TPU Platform'
    E='Compute Commoditizes'; F='Commerce Interface'; G='Waymo Scales'; H='Funding Break' }
$prob = @{ A=0.30d; B=0.20d; C=0.10d; D=0.15d
    E=0.10d; F=0.10d; G=0.04d; H=0.01d }
$anchors = @{ A=785,1165; B=625,850; C=685,980; D=880,1455; E=725,1020; F=855,1350; G=801,1260 }
$length = @{ A=10; B=10; C=10; D=20; E=10; F=10; G=10 }
$preFade = @{ A=7; B=7; C=7; D=15; E=7; F=7; G=7 }
# No-moat cases B and C use the discount rate. Others use a spread over the base rate.
$returnPremium = @{ A=0.029d; B=[decimal]0; C=[decimal]0; D=0.044d
    E=0.019d; F=0.044d; G=0.024d }
$refund = @{ A=0.014d; B=0.014d; C=0.017d; D=0.017d
    E=0.025d; F=0.014d; G=0.014d }
# P5 and P10 indexes are two sets per row. Search = query count, eligible/paid action, price.
$search = @{ A=@(1.22,.88,1.05,1.57,.88,1.08); B=@(1.02,.61,.98,1.10,.45,.93)
    C=@(1.06,.73,1.02,1.24,.66,1.02); F=@(1.25,.97,1.08,1.62,1.02,1.15) }
# Cloud = core usage and price, accelerator usage and price, TPU shipments and ASP, seats and ARPU.
$cloud = @{
    A=@(1.50,.96,2.77,.66,1.04,.74,1.32,1.12, 2.32,.90,7.10,.46,1.35,.60,1.65,1.16)
    D=@(1.65,.98,3.15,.68,2.00,.85,1.42,1.12, 2.60,.93,10.80,.56,3.83,.62,1.85,1.16)
    E=@(1.34,.91,2.22,.54,.60,.68,1.32,1.12, 2.03,.83,5.60,.34,.60,.58,1.65,1.16)
}
# P1 component bases are the two fiscal stubs, calculated below. Ordered names match both vectors.
$products = @('Search','Video','Network','Subs','Play','Devices','Core','AI','Systems','Apps','Waymo','Other','Merchant')
$q3 = @(63.350,11.207,7.455,14.290,30.709,.372)
$q4fy26 = @(69.0,13.0,7.70,8.95,4.35,2.50,13.5,16.1,5.9,4.0,.33,.20,0)
$fy27 = @(312,55,30,37,18,10,57,80,26,16,1.83,.35,0)
$q4fy27Shares = @(.265,.279,.252,.268,.270,.330,.285,.290,.330,.276,.29,.25,0)
$q4PpeCapex = [decimal]200 - [decimal]131.953
$fy27Capex = [decimal]260
$fy27Q4CapexShare = 0.30d
$q4Ebit = [decimal]44
$q4Interest = [decimal]2.0
$q4CashTax = [decimal]8
$q4DA = [decimal]9.50
$q4Sbc = [decimal]8.8
$q4WorkingCash = [decimal]6
$q4OtherUse = 0.60d
$parentNewBorrow = [decimal]6 * [decimal]1.0704 * (1 + 1/[decimal]1.5453)
$waymoNewBorrow = [decimal]5
$preferredFace = [decimal]19.25
$annualPreferredDividend = $preferredFace * 0.0625d
$sepCommon = [decimal]12.294
$sepLiquidDebtAndCash = [decimal]174.714
$sepMarketableEquities = [decimal]90.384
$sepPrivateInvestments = [decimal]135.230
$liquidEquityMark = 0.81d
$leaseNet = [decimal]20.273 - [decimal]20.508
$sepFinancialDebt = [decimal]126.118 + [decimal]3.705
$initialPpe = [decimal]372.827
$equipmentPayables = [decimal]35.921
$initialWip = [decimal]145.270
$initialIntangibles = [decimal]58.117 + [decimal]8.817
$minimumCash = [decimal]16
$legalClaims = [decimal]13.807 + [decimal]1.0
$privateCommitmentReserve = [decimal]7
$gFiberClaim = [decimal]4.0
$outsideOther = [decimal]2.0
$parentPensionDeficit = [decimal]0
$netOperatingTaxLiability = [decimal]0
# Core WC excludes capital payables, financed leases, tax, nonoperating claims and held-for-sale assets.
$sepWc = [decimal]72.784 + [decimal]13.308 + [decimal]10.370 -
    ([decimal]21.975 - ([decimal]35.921-[decimal]21.398)) -
    [decimal]17.729 - [decimal]11.051 - [decimal]12.600 - [decimal]5.328
$q4Ocf = $q4Ebit - $q4Interest - $q4CashTax + $q4DA + $q4Sbc - $q4WorkingCash
$startCash = $sepLiquidDebtAndCash + $elapsedQ4 * ($q4Ocf - $q4PpeCapex - $q4OtherUse) +
    $parentNewBorrow + $waymoNewBorrow - $sepCommon*0.22d - $annualPreferredDividend/4
$startDebt = $sepFinancialDebt + $parentNewBorrow + $waymoNewBorrow + $parentPensionDeficit
$startPpe = $initialPpe + $elapsedQ4 * ($q4PpeCapex - ($q4DA - 0.4d))
$startIntang = $initialIntangibles - $elapsedQ4 * 0.4d
$startWc = $sepWc + $elapsedQ4 * $q4WorkingCash
$startWip = $initialWip + $elapsedQ4 * $q4PpeCapex * 0.48d - [decimal]10
$sepIC = $initialPpe - $equipmentPayables + $initialIntangibles + $sepWc + $leaseNet + $minimumCash
$leverage = $sepFinancialDebt / $sepIC
$startIC = $startPpe - $equipmentPayables + $startIntang + $startWc + $leaseNet + $minimumCash
# Historical comparable IC, reconstructed on the same core balance-sheet convention.
# PPE, goodwill/intangibles, net lease book value, core WC including AP net of equipment creditors, minimum cash.
# Finance-side historical check: equity plus debt and finance leases, less financial investments, plus operating cash.
# FY24 financing balance includes $11.882B notes, $2.3B commercial paper and $1.677B finance leases.
$capital24 = 325.084d + 11.882d + 2.300d + 1.677d - 95.657d - 37.982d + 12d
$capital25 = 415.265d + 48.543d + 2.500d - 126.843d - 68.687d + 13d
$historyRoic25 = ([decimal]129.039 + [decimal]3.5 + [decimal]2.1) * (1 - 0.168d) / (($capital24+$capital25)/2)

# Small exact checks for discounting and balance sheet mechanics.
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Decimal discount check failed' }
if ($discountRate -ne [decimal]'0.0960') { throw 'Source rate check failed' }
$psum = [decimal]0
foreach ($key in $names.Keys) { $psum += $prob[$key] }
if ($psum -ne 1) { throw 'Probabilities must total one' }

function Power-Decimal([decimal]$factor,[int]$count) {
    $out = [decimal]1
    for ($i=0; $i -lt $count; $i++) { $out *= $factor }
    return $out
}
function Root-Growth([decimal]$first,[decimal]$last,[int]$count) {
    $lo = 0.05d
    $hi = [decimal]4
    for ($i=0; $i -lt 47; $i++) {
        $mid = ($lo + $hi) / 2
        if ((Power-Decimal $mid $count) * $first -lt $last) { $lo=$mid } else { $hi=$mid }
    }
    return ($lo + $hi) / 2
}
function Interpolate([decimal]$first,[decimal]$last,[int]$step,[int]$count) {
    return $first + ($last-$first)*$step/$count
}
function Max-D([decimal]$a,[decimal]$b) { if($a -gt $b){return $a}; return $b }
function Min-D([decimal]$a,[decimal]$b) { if($a -lt $b){return $a}; return $b }
function Mix([decimal]$a,[decimal]$b,[decimal]$weight) { return $a*(1-$weight)+$b*$weight }

$first = @{}
for ($i=0;$i -lt $products.Count;$i++) {
    $first[$products[$i]] = [decimal]$fy27[$i] + $q4stub*([decimal]$q4fy26[$i]-[decimal]$fy27[$i]*[decimal]$q4fy27Shares[$i])
}

function Get-ProductAnchors([string]$id,[hashtable]$p,[int]$end) {
    $keyS = if ($search.ContainsKey($id)) { $id } else { 'A' }
    $keyC = if ($cloud.ContainsKey($id)) { $id } else { 'A' }
    $s = $search[$keyS]
    $c = $cloud[$keyC]
    $ss = if($id -eq 'B'){ 0.90d } elseif($id -eq 'C'){ 0.96d } else { [decimal]1 }
    $ps = if($id -eq 'B'){ 0.90d } elseif($id -eq 'C'){ 0.92d } else { [decimal]1 }
    $a5 = @{
        Search=$first.Search*[decimal]$s[0]*[decimal]$s[1]*[decimal]$s[2]*$p.SearchYield
        Video=$first.Video*[decimal]1.42*[decimal]1.10; Network=$first.Network*0.83d*[decimal]1.14
        Subs=$first.Subs*[decimal]1.52*[decimal]1.12*$ss; Play=$first.Play*[decimal]1.23*0.92d*$ps
        Devices=$first.Devices*[decimal]1.15*[decimal]1.03
        Core=$first.Core*[decimal]$c[0]*[decimal]$c[1]
        AI=$first.AI*[decimal]$c[2]*[decimal]$c[3]*$p.CloudYield
        Systems=$first.Systems*[decimal]$c[4]*[decimal]$c[5]
        Apps=$first.Apps*[decimal]$c[6]*[decimal]$c[7]
        Waymo=0.48d*17; Other=[decimal]1.65; Merchant=[decimal]0
    }
    $a10 = @{
        Search=$first.Search*[decimal]$s[3]*[decimal]$s[4]*[decimal]$s[5]*$p.SearchYield
        Video=$first.Video*[decimal]1.83*[decimal]1.18; Network=$first.Network*0.71d*[decimal]1.22
        Subs=$first.Subs*[decimal]2.33*[decimal]1.14*$ss; Play=$first.Play*[decimal]1.60*0.89d*$ps
        Devices=$first.Devices*[decimal]1.28*[decimal]1.03
        Core=$first.Core*[decimal]$c[8]*[decimal]$c[9]
        AI=$first.AI*[decimal]$c[10]*[decimal]$c[11]*$p.CloudYield
        Systems=$first.Systems*[decimal]$c[12]*[decimal]$c[13]
        Apps=$first.Apps*[decimal]$c[14]*[decimal]$c[15]
        Waymo=[decimal]1*18; Other=[decimal]2; Merchant=[decimal]0
    }
    if($id -eq 'F'){
        $a5.Merchant = [decimal]250*0.02d*$p.Conversion
        $a10.Merchant = [decimal]1500*0.02d*$p.Conversion
        $a5.Search -= ($p.Conversion-1)*[decimal]-48
        $a10.Search -= ($p.Conversion-1)*[decimal]-124
    }
    if($id -eq 'G'){ $a5.Waymo=[decimal]1.4*17; $a10.Waymo=[decimal]6.1*18 }
    $firstPeriod=$first.Clone()
    foreach($part in @('Core','AI','Systems','Apps')){ $firstPeriod[$part] *= $p.EarlyCloud }
    $firstPeriod.Search *= $p.EarlySearch
    $out = @{ 1=$firstPeriod; 5=$a5; 10=$a10 }
    if ($end -eq 20) {
        $a15=@{}; $a20=@{}
        foreach ($k in $products) { $a15[$k]=$a10[$k]*1.28d; $a20[$k]=$a10[$k]*1.48d }
        $a15.AI=$a10.AI*1.53d
        $a15.Core=$a10.Core*1.35d
        $a15.Systems=$a10.Systems*1.23d
        $a15.Network=$a10.Network*1.06d
        $out[15]=$a15
        $a20.AI=$a10.AI*[decimal]1.81
        $a20.Core=$a10.Core*[decimal]1.58
        $a20.Systems=$a10.Systems*[decimal]1.45
        $a20.Network=$a10.Network*[decimal]1.11
        $out[20]=$a20
    }
    return $out
}

function Get-Path([hashtable]$points,[int]$end,[string]$id,[decimal]$growth) {
    $result = @{}
    $result[1] = $points[1].Clone()
    $intervals = @(@{From=1;To=5},@{From=5;To=10})
    if($end -gt 10){$intervals += @(@{From=10;To=15},@{From=15;To=$end})}
    foreach ($interval in $intervals) {
        $from=$interval.From; $to=$interval.To
        for ($t=$from+1;$t -le $to;$t++) { $result[$t]=@{} }
        foreach ($product in $products) {
            $begin=[decimal]$points[$from][$product]; $finish=[decimal]$points[$to][$product]
            $steps=$to-$from
            if ($begin -le 0 -or $finish -le 0) {
                for($t=$from+1;$t -le $to;$t++) { $result[$t][$product]=Interpolate $begin $finish ($t-$from) $steps }
                continue
            }
            $finishGrowth = $null
            if ($to -eq $end) {
                $extra = if ($product -in @('AI','Waymo','Merchant')) { 0.018d } else { 0.006d }
                if ($product -in @('Network','Systems')) { $extra = -0.010d }
                if ($id -eq 'D') { $extra = if($product -eq 'AI'){0.006d}else{0.001d} }
                if ($id -eq 'B' -and $product -eq 'Search') { $extra = -$growth-0.025d }
                $finishGrowth=1+$growth+$extra
            } elseif ($to -eq 10 -and $product -in @('Core','AI','Apps')) { $finishGrowth=[decimal]1.095 }
            if ($null -eq $finishGrowth) {
                $factor=Root-Growth $begin $finish $steps
                for($t=$from+1;$t -le $to;$t++) { $result[$t][$product]=$begin*(Power-Decimal $factor ($t-$from)) }
            } else {
                $penultimate=$finish/$finishGrowth
                $factor=Root-Growth $begin $penultimate ($steps-1)
                for($t=$from+1;$t -lt $to;$t++) { $result[$t][$product]=$begin*(Power-Decimal $factor ($t-$from)) }
                $result[$to][$product]=$finish
            }
        }
    }
    $adTwo=$result[2].Search+$result[2].Video+$result[2].Network
    $adThree=$result[3].Search+$result[3].Video+$result[3].Network
    # Prevent secular weakness from being cushioned by the cycle adjustment.
    $cycScale=Min-D ($adTwo*0.95d/$adThree) (0.95d)
    foreach($k in @('Search','Video','Network')) {
        $result[3][$k] *= $cycScale
        $result[4][$k] *= 0.99d
    }
    return $result
}

function Get-Assets([hashtable]$p) {
    return $startCash - $minimumCash + $sepMarketableEquities*$liquidEquityMark +
        $sepPrivateInvestments*$p.PrivateMark + $gFiberClaim - $legalClaims - $privateCommitmentReserve - $outsideOther
}

function Get-Discounted([string]$id,[hashtable]$p,[decimal]$rate,[bool]$noNew,[bool]$freeze) {
    $assets = Get-Assets $p
    if ($id -eq 'H') {
        # Conditional recovery waterfall stated in USD billions, at a P5 filing date.
        $estate = [decimal]370 + [decimal]105 + [decimal]85 + [decimal]45
        $claims = [decimal]245 + [decimal]230 + [decimal]135 + [decimal]25
        $unfloored = ($estate-$claims)/(Power-Decimal (1+$rate) 5)/$shares
        return @{ Id=$id; Value=(Max-D 0 $unfloored); Raw=$unfloored; Estate=$estate; Claims=$claims }
    }
    $end=$length[$id]; $hold=$preFade[$id]
    $rNew = if($returnPremium[$id] -eq 0){ $rate } else { $discountRate+$returnPremium[$id]*$p.Return }
    $points=Get-ProductAnchors $id $p $end
    $path=Get-Path $points $end $id $p.Growth
    $g=$p.Growth
    $ppe=$startPpe; $intang=$startIntang; $wc=$startWc; $opCash=$minimumCash; $opDtax=$netOperatingTaxLiability
    $debt=$startDebt; $equity=$startIC-$startDebt
    $pv=[decimal]0; $discount=[decimal]1; $priorRevenue=[decimal]0; $priorCapex=@{}; $placements=@{}
    $rows=New-Object 'System.Collections.Generic.List[object]'
    $legacy=@(0,35,34,31,27,22,17,13,11,10,9,8,7,6,5,5,4,4,4,3,3)
    $startWipRelease=@(0,.42,.33,.18,.07)
    $capitalCurve=@(0,1.45,1.38,1.18,1.04,.93,.80,.72,.64,.58,.54)
    $serverWeight=0.62d
    $life=[int]$p.ServerLife
    $serverRate=$serverWeight/$life
    $facilityRate=(1-$serverWeight)/24
    $depreciationCurrent = 0.45d/2 * ($serverRate+$facilityRate)
    for($t=1;$t -le $end;$t++){
        $y=$path[$t]
        $ads=$y.Search+$y.Video+$y.Network
        $services=$ads+$y.Subs+$y.Play+$y.Devices+$y.Merchant
        $cl=$y.Core+$y.AI+$y.Systems+$y.Apps
        $bets=$y.Waymo+$y.Other
        $rev=$services+$cl+$bets
        $buildFade=Max-D 0 (([decimal]$t-$hold)/($end-$hold))
        $throughTen=Min-D 1 (([decimal]$t-1)/9)
        $wcScale=Mix 0 1 (Min-D 1 (([decimal]$t-1)/4))
        $cashTaxGap = if($t -le 3){ 0.022d } elseif($t -le 5) { 0.009d } elseif($t -le 7){ -0.006d } else { [decimal]0 }
        $taxRate=Mix (0.19d) $p.Tax (Min-D 1 (([decimal]$t-1)/7))
        $oldDebt=$debt
        $borrowRate=Mix (0.054d) $p.DebtCost (Min-D 1 (([decimal]$t-1)/7))
        if($id -eq 'E' -and $t -in 3,4,5){$borrowRate += 0.004d}
        $interest=$oldDebt*$borrowRate
        $pref = if($t -le 2){$annualPreferredDividend} elseif($t -eq 3){$annualPreferredDividend*0.50d} else {[decimal]0}
        $distribution=Mix 0.169d $p.TacSearch $throughTen
        if($id -eq 'B'){$distribution += 0.018d*$throughTen}
        if($id -eq 'C'){$distribution -= 0.037d*$throughTen}
        $tac=$y.Search*$distribution+$y.Network*0.68d
        $content=$p.Content*($y.Video+0.27d*$y.Subs)
        $volumeProxy=(1+0.44d*$throughTen)
        if($id -eq 'B'){$volumeProxy-= 0.19d*$throughTen}
        if($id -eq 'C'){$volumeProxy-= 0.12d*$throughTen}
        $searchServing=([decimal]22*$volumeProxy+$y.Search*(Mix (0.011d) (0.036d) $throughTen))*
            (Mix 1 $p.SearchServing $throughTen)
        $serviceStaff=([decimal]35*(1+0.032d*($t-1)))+$services*(Mix (0.128d) (0.109d) $throughTen)
        # Devices and Play carry different cost sets. Checkout support grows with recognized merchant receipts.
        $serviceOther=$y.Devices*0.79d+$y.Play*0.16d+$y.Merchant*0.36d+$y.Subs*0.14d
        $sbcSvc=$services*(Mix (0.046d) (0.040d) $throughTen)*$p.Sbc
        $sbcCloud=$cl*(Mix (0.060d) (0.048d) $throughTen)*$p.Sbc
        $sbcBets=(0.82d+0.028d*$bets)*$p.Sbc
        $sbcShared=$rev*(Mix (0.0085d) (0.0060d) $throughTen)*$p.Sbc
        # Scale accelerator power, rental and serving from a fixed usage proxy. Price sensitivity is separate.
        $cloudAiCost=Mix (0.365d) $p.CloudCost $throughTen
        if($id -eq 'D'){$cloudAiCost-= 0.057d*$throughTen}
        if($id -eq 'E'){$cloudAiCost+= 0.113d*$throughTen}
        $aiRealization=Mix 1 $p.CloudYield (Min-D 1 (([decimal]$t-1)/4))
        $cloudRun=$y.Core*0.285d + ($y.AI/$aiRealization)*$cloudAiCost +
            $y.Systems*(Mix (0.79d) (0.74d) $throughTen)+$y.Apps*0.26d
        $cloudStaff=[decimal]7.5*(1+0.035d*($t-1))+$cl*(Mix (0.085d) (0.071d) $throughTen)
        $fleetRatio = if($id -eq 'G'){ Mix ([decimal]1.18) (0.63d) $throughTen } else { Mix ([decimal]1.18) (0.82d) $throughTen }
        $betsCosts=$y.Waymo*$fleetRatio+$y.Other*0.85d+[decimal]4.5*(1+0.035d*($t-1))
        $sharedCosts=$rev*(Mix 0.044d (0.026d*$p.SharedRAndD) $throughTen)
        $serviceBeforeDa=$services-$tac-$content-$searchServing-$serviceStaff-$serviceOther-$sbcSvc
        $cloudBeforeDa=$cl-$cloudRun-$cloudStaff-$sbcCloud
        $betsBeforeDa=$bets-$betsCosts-$sbcBets
        $sharedBeforeDa=-$sharedCosts-$sbcShared
        $beforeDa=$serviceBeforeDa+$cloudBeforeDa+$betsBeforeDa+$sharedBeforeDa

        $ar=$rev*(Mix ([decimal]53) $p.WcDays $wcScale)/365
        $inventory=($y.Systems+$y.Devices)*(Mix (0.365d) (0.29d) $wcScale)+$rev*0.003d
        $otherOperating=$rev*0.019d
        $rollingCost=$tac+$content+$searchServing+$serviceOther+$cloudRun+$betsCosts
        $tradeAp=$rollingCost*(Mix (0.061d) (0.071d) $wcScale)
        $compAccrual=$rev*(Mix (0.032d) (0.030d) $wcScale)
        $accruedShare=($tac+$content)*0.114d
        $deferredRevenue=$cl*0.077d+$y.Subs*0.095d
        $customerLiab=$rev*0.010d
        $endWc=$ar+$inventory+$otherOperating-$tradeAp-$compAccrual-$accruedShare-$deferredRevenue-$customerLiab
        $endOpCash=$minimumCash*$rev/([decimal]625)
        if($t -eq 1){$endOpCash=Max-D $minimumCash $endOpCash}
        $wcSpend=$endWc-$wc+$endOpCash-$opCash

        $otherGross=$p.BoltOns*$rev
        $amort=[decimal]1.31*(Power-Decimal (0.89d) ($t-1))+($intang-$startIntang)*0.055d
        $amort=Max-D (0.4d) $amort
        $futureImpliedTax=Max-D 0 (($beforeDa-$interest)*$cashTaxGap)
        if($cashTaxGap -lt 0){$futureImpliedTax=($beforeDa-$interest)*$cashTaxGap}
        # Limited utilization of carryforwards beyond ordinary credits in the effective rate.
        $taxCredit=if($t -le 4){0.15d}else{[decimal]0}
        $deferredFlow=$futureImpliedTax+$taxCredit
        $otherNet=$otherGross-$deferredFlow

        $oldPlacement=[decimal]0
        if($t -le 4){$oldPlacement += $startWip*[decimal]$startWipRelease[$t]}
        if($t -gt 1){$oldPlacement += $priorCapex[$t-1]*0.40d}
        if($t -gt 2){$oldPlacement += $priorCapex[$t-2]*0.15d}
        $legacyDep=[decimal]$legacy[$t]
        $priorDep=$legacyDep + ($oldPlacement/[decimal]2)*($serverRate+$facilityRate)
        foreach($openingYear in $placements.Keys) {
            $age=$t-$openingYear
            if($age -le $life){
                $serverYear = if($age -eq $life){0.5d}else{[decimal]1}
                $priorDep += $placements[$openingYear]*$serverRate*$serverYear
            }
            $priorDep += $placements[$openingYear]*$facilityRate
        }
        $depBase=$priorDep+$amort
        $curveYear=[int](Min-D 10 $t)
        $computeCoef=[decimal]$capitalCurve[$curveYear]
        if ($id -eq 'D'){ $computeCoef*=1+0.12d*$throughTen }
        if ($id -eq 'E'){ $computeCoef*=1-0.19d*$throughTen }
        $fleetK = if($id -eq 'G'){ $p.FleetCapital } else { 0.35d }
        $capacityCapex=$services*(Mix (0.090d) (0.067d) $throughTen)+
            ($y.Core+0.90d*$y.AI)*$computeCoef*$p.ComputeCapital+
            $rev*(Mix (0.035d) (0.020d) $throughTen)+$y.Waymo*$fleetK
        if($t -eq 1){
            $baseP1=$fy27Capex+$q4stub*($q4PpeCapex-$fy27Capex*$fy27Q4CapexShare)
            $capacityCapex=$baseP1*(Mix 1 $p.ComputeCapital (0.62d))
        }
        if($id -eq 'E' -and $t -eq 2){ $capacityCapex=Max-D 217 $capacityCapex }
        $netInvestmentFactor=($g/$rNew)*(1-$taxRate)
        $steadyCapex=($depBase+($beforeDa-$depBase)*$netInvestmentFactor-$wcSpend-$otherNet)/
            (1-$depreciationCurrent+$depreciationCurrent*$netInvestmentFactor)
        $capex=Mix $capacityCapex $steadyCapex $buildFade
        $da=$depBase+$capex*$depreciationCurrent
        $dep=$da-$amort
        $lossStress = if($t -eq 3){$refund[$id]*$rev}else{[decimal]0}
        $serviceDepShare=Mix (0.38d) (0.28d) $throughTen
        $betsDepShare=if($id -eq 'G'){Mix (0.021d) (0.075d) $throughTen}else{0.021d}
        $sharedDepShare=0.091d
        $serviceEbit=$serviceBeforeDa-$dep*$serviceDepShare-$lossStress
        $betsEbit=$betsBeforeDa-$dep*$betsDepShare
        $sharedEbit=$sharedBeforeDa-$dep*$sharedDepShare
        $cloudEbit=$cloudBeforeDa-$dep*(1-$serviceDepShare-$betsDepShare-$sharedDepShare)-$amort
        $ebit=$serviceEbit+$betsEbit+$sharedEbit+$cloudEbit

        if($freeze -and $t -gt $hold){
            $ref=$rows[$hold-1]
            $capex=$rev*$ref.Capex/$ref.Revenue
            $da=$rev*$ref.DA/$ref.Revenue
            $dep=$da-$amort
            $ebit=$rev*$ref.Margin
            $serviceEbit=$rev*$ref.ServiceEbit/$ref.Revenue
            $cloudEbit=$rev*$ref.CloudEbit/$ref.Revenue
            $betsEbit=$rev*$ref.BetsEbit/$ref.Revenue
            $sharedEbit=$ebit-$serviceEbit-$cloudEbit-$betsEbit
            $endWc=$rev*$ref.Wc/$ref.Revenue
            $endOpCash=$rev*$ref.OpCash/$ref.Revenue
            $wcSpend=$endWc-$wc+$endOpCash-$opCash
        }
        $priorCapex[$t]=$capex; $placements[$t]=$oldPlacement+$capex*0.45d
        $tax=Max-D 0 (($ebit-$interest)*$taxRate)
        $cashTax=$tax-$deferredFlow
        $nci=Max-D 0 (($betsEbit+(Max-D 0 ($y.Other*0.04d)))*(1-$taxRate)*0.12d)
        $ni=$ebit-$interest-$tax-$pref-$nci
        $netInvestment=$capex-$da+$wcSpend+$otherNet
        $nb=if($noNew){[decimal]0}else{$leverage*$netInvestment}
        $fcfe=$ni-$netInvestment+$nb

        $ppe += $capex-$dep
        $intang += $otherGross-$amort
        $opDtax += $deferredFlow
        $ic=$ppe-$equipmentPayables+$intang+$leaseNet+$endWc+$endOpCash-$opDtax
        $debt += $nb
        $equity += $ni-$fcfe
        if ((Max-D ($ic-$debt-$equity) (-($ic-$debt-$equity))) -gt 0.00000001d) {
            throw "Operating balance sheet does not balance for $id year $t"
        }
        if($ppe -lt 0){throw "Negative plant for $id year $t"}
        $discount *= 1+$rate
        $pvcf=$fcfe/$discount
        $pv += $pvcf
        $grossGrowth=if($priorRevenue -gt 0){$rev/$priorRevenue-1}else{[decimal]0}
        $rows.Add([pscustomobject]@{
            T=$t; End=$valuationDate.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$rev; Growth=$grossGrowth
            Search=$y.Search; YouTube=$y.Video; Network=$y.Network; Subscriptions=$y.Subs; Play=$y.Play; Devices=$y.Devices; Merchant=$y.Merchant
            Core=$y.Core; Ai=$y.AI; Systems=$y.Systems; Apps=$y.Apps; Waymo=$y.Waymo; Other=$y.Other
            Ads=$ads; Services=$services; Cloud=$cl; Bets=$bets
            Tac=$tac; Content=$content; Serve=$searchServing; SvcOther=$serviceStaff+$serviceOther; CloudRun=$cloudRun; CloudStaff=$cloudStaff
            BetsCosts=$betsCosts; SharedCosts=$sharedCosts; Sbc=$sbcSvc+$sbcCloud+$sbcBets+$sbcShared
            ServiceEbit=$serviceEbit; CloudEbit=$cloudEbit; BetsEbit=$betsEbit; SharedEbit=$sharedEbit
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Tax=$tax; CashTax=$cashTax; Preferred=$pref; Nci=$nci; NI=$ni
            DA=$da; Capex=$capex; WcSpend=$wcSpend; OtherNet=$otherNet; OtherGross=$otherGross; NetInvest=$netInvestment
            Borrow=$nb; Fcfe=$fcfe; Pv=$pvcf; PPE=$ppe; Intang=$intang; Ar=$ar; Inventory=$inventory; OperatingOther=$otherOperating
            TradeAp=$tradeAp; Accrued=$compAccrual+$accruedShare+$customerLiab; Deferred=$deferredRevenue
            Wc=$endWc; OpCash=$endOpCash; OperatingDtax=$opDtax; Capital=$ic; Debt=$debt; OpEquity=$equity
        })
        $wc=$endWc; $opCash=$endOpCash; $priorRevenue=$rev
    }
    $last=$rows[$end-1]
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalNopat=$terminalEbit*(1-$taxRate)
    $terminalInterest=$debt*$p.DebtCost
    $terminalNi=($terminalEbit-$terminalInterest)*(1-$taxRate)-$last.Nci*(1+$g)
    $terminalInvest=$terminalNopat*$g/$rNew
    $terminalBorrow=if($noNew){[decimal]0}else{$leverage*$terminalInvest}
    $terminalFcfe=$terminalNi-$terminalInvest+$terminalBorrow
    $tv=$terminalFcfe/($rate-$g)
    $pvTerminal=$tv/$discount
    $raw=($pv+$pvTerminal+$assets)/$shares
    return @{
        Id=$id; Value=(Max-D 0 $raw); Raw=$raw; AnnualPv=$pv; TerminalPv=$pvTerminal; Assets=$assets; R=$rNew; Reinvest=$g/$rNew
        TerminalSales=$last.Revenue*(1+$g); TerminalNi=$terminalNi; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalInvest=$terminalInvest; TerminalBor=$terminalBorrow; TerminalFcfe=$terminalFcfe; TerminalValue=$tv; Rows=$rows
    }
}

function Get-All([hashtable]$p,[decimal]$rate=$discountRate,[bool]$noNew=$false,[bool]$freeze=$false){
    $weighted=[decimal]0
    $v=@{}
    foreach($key in $names.Keys){
        $model=Get-Discounted $key $p $rate $noNew $freeze
        $weighted += $prob[$key]*$model.Value
        $v[$key]=$model
    }
    return @{ Weighted=$weighted; Values=$v }
}
function Print-Base($base,$runP){
    'r={0:P2} g={1:P2} shares={2:F3} L={3:P5} excess={4:F3}; Q4 modeled OCF={5:F3}; opening cash/debt securities={6:F3}; opening debt={7:F3}; Sept IC={8:F3}; Dec IC={9:F3}; historical FY25 ROIC={10:P2}' -f $discountRate,$runP.Growth,$shares,$leverage,(Get-Assets $runP),$q4Ocf,$startCash,$startDebt,$sepIC,$startIC,$historyRoic25
    'Opening BS: PPE {0:F3}, intang {1:F3}, wc {2:F3}, min cash {3:F3}, capital credit {4:F3}, net rent asset {5:F3}, OpEq {6:F3}; WIP {7:F3}' -f $startPpe,$startIntang,$startWc,$minimumCash,$equipmentPayables,$leaseNet,($startIC-$startDebt),$startWip
    'Weighted {0:F4}' -f $base.Weighted
    foreach($key in $names.Keys){
        $v=$base.Values[$key]
        if($key -eq 'H'){
            'H: {0:F4} / unfloored {1:F4}; estate {2:F1} claims {3:F1}' -f $v.Value,$v.Raw,$v.Estate,$v.Claims
            continue
        }
        $last=$v.Rows[$length[$key]-1]
        $p5=$v.Rows[4].Revenue; $p10=$v.Rows[9].Revenue
        '{0}: share {1:F4}, raw {2:F4}, annual PV {3:F2}, terminal PV {4:F2}, P1/P5/P10 {5:F1}/{6:F1}/{7:F1}, vs anchor {8:P1}/{9:P1}, last year {10}, margin {11:P2}, g {12:P2}, R {13:P2}, NOPAT reinvest {14:P2}' -f $key,$v.Value,$v.Raw,$v.AnnualPv,$v.TerminalPv,$v.Rows[0].Revenue,$p5,$p10,($p5/[decimal]$anchors[$key][0]-1),($p10/[decimal]$anchors[$key][1]-1),$length[$key],$last.Margin,$last.Growth,$v.R,$v.Reinvest
        '  T: Sales {0:F2} NI {1:F2} NOPAT {2:F2} interest {3:F2} NIvest {4:F2} borrowing {5:F2} FCFE {6:F2} TV {7:F2}; P2/P3 ads {8:F1}/{9:F1}; Pre ratios {10:P2}/{11:P2}/{12:P2}/{13:P2}' -f $v.TerminalSales,$v.TerminalNi,$v.TerminalNopat,$v.TerminalInterest,$v.TerminalInvest,$v.TerminalBor,$v.TerminalFcfe,$v.TerminalValue,$v.Rows[1].Ads,$v.Rows[2].Ads,$v.Rows[$preFade[$key]-1].Margin,($v.Rows[$preFade[$key]-1].Capex/$v.Rows[$preFade[$key]-1].Revenue),($v.Rows[$preFade[$key]-1].DA/$v.Rows[$preFade[$key]-1].Revenue),(($v.Rows[$preFade[$key]-1].Wc+$v.Rows[$preFade[$key]-1].OpCash)/$v.Rows[$preFade[$key]-1].Revenue)
        if($Schedules){ $v.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-schedule-$key.csv") }
    }
}
if($Mode -eq 'One'){
    if(!$baseP.Contains($Assumption)){throw "Unknown assumption $Assumption"}
    $p=@{}; foreach($k in $baseP.Keys){$p[$k]=$baseP[$k]}
    $p[$Assumption]=$Value
    Print-Base (Get-All $p) $p
    return
}
$base=Get-All $baseP
Print-Base $base $baseP
if($Mode -in @('All','Rank')){
    $results=foreach($key in $ranges.Keys){
        $p=@{}; foreach($param in $baseP.Keys){$p[$param]=$baseP[$param]}
        $p[$key]=[decimal]$ranges[$key][0]; $lo=(Get-All $p).Weighted
        $p[$key]=[decimal]$ranges[$key][1]; $hi=(Get-All $p).Weighted
        [pscustomobject]@{Assumption=$key; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=[decimal]::Round($lo,4)
            HighValue=[decimal]::Round($hi,4); Span=[decimal]::Round((Max-D ($hi-$lo) ($lo-$hi)),4)}
    }
    $results | Sort-Object Span -Descending | Format-Table -AutoSize
}
if($Mode -eq 'All'){
    $low=Get-All $baseP ($discountRate-0.01d)
    $high=Get-All $baseP ($discountRate+0.01d)
    $zero=Get-All $baseP $discountRate $true
    $lock=Get-All $baseP $discountRate $false $true
    foreach($key in $names.Keys){
        '{0} sensitivity: {1:F4} | {2:F4} | {3:F4} | {4:F4}' -f $key,$low.Values[$key].Value,$high.Values[$key].Value,$zero.Values[$key].Value,$lock.Values[$key].Value
    }
    'Weighted sensitivities: {0:F4} | {1:F4} | {2:F4} | {3:F4}' -f $low.Weighted,$high.Weighted,$zero.Weighted,$lock.Weighted
}
