$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# Load the frozen input declarations only. No model functions, valuation, or forecast output are used.
$source = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$inputSection = [IO.File]::ReadAllText($source) -split '(?m)^function New-ForecastYear',2
. ([scriptblock]::Create($inputSection[0]))

# Q3 2026 earnings release, consolidated GAAP/non-GAAP reconciliation and annual guidance.
$nineMonthIntangibleExclusion = 0.381
$originalPublished = [ordered]@{A=554.18; B=765.32; C=347.77; D=349.43; E=327.08; F=241.19; G=0.00}
# Lilly debt securities page, outstanding principal and displayed coupons, originally in denomination.
# FX is Banque de France daily reference December 18, 2026, units per euro.
$perEuro = @{EUR=1.0; USD=1.0704; CHF=0.9293; JPY=172.8700; GBP=0.8365}
$bondText = @'
Year,Denomination,Principal,CouponPct
2027,USD,1000000000,4.50
2027,USD,364324000,5.50
2027,USD,401450000,3.10
2027,USD,750000000,4.15
2028,USD,1000000000,4.55
2028,USD,750000000,3.95
2028,CHF,400000000,0.45
2028,USD,750000000,4.16
2028,USD,1000000000,4.00
2029,USD,1000000000,4.50
2029,USD,930564000,3.38
2029,USD,500000000,4.06
2029,USD,750000000,4.15
2029,USD,1000000000,4.20
2029,JPY,22921500000,0.42
2030,USD,1250000000,4.75
2030,EUR,750000000,2.13
2031,USD,750000000,4.25
2031,USD,1500000000,4.38
2031,EUR,600000000,0.63
2032,USD,1000000000,4.90
2032,USD,1000000000,4.55
2033,USD,1000000000,4.70
2033,USD,1250000000,4.65
2033,EUR,600000000,0.50
2034,USD,1500000000,4.70
2034,USD,1250000000,4.60
2034,JPY,9277750000,0.56
2035,USD,1250000000,5.10
2035,USD,1250000000,4.90
2036,USD,158565000,6.77
2036,USD,1500000000,4.85
2037,USD,444732000,5.55
2037,USD,266828000,5.95
2039,USD,240253000,3.88
2043,GBP,250000000,1.63
2044,USD,38336000,4.65
2045,USD,386799000,3.70
2047,USD,346952000,3.95
2049,USD,958153000,3.95
2049,EUR,1000000000,1.70
2049,JPY,7640500000,0.97
2050,USD,1250000000,2.25
2051,EUR,500000000,1.13
2053,USD,1250000000,4.88
2054,USD,1500000000,5.00
2054,USD,1250000000,5.05
2055,USD,1250000000,5.50
2055,USD,1000000000,5.55
2056,USD,1750000000,5.60
2059,USD,591286000,4.15
2060,USD,850000000,2.50
2061,EUR,700000000,1.38
2063,USD,1000000000,4.95
2064,USD,1500000000,5.10
2064,USD,750000000,5.20
2065,USD,750000000,5.60
2065,USD,1000000000,5.65
2066,USD,1000000000,5.70
'@
$incretinMarket = @{
 A=@(85.0,2.40); B=@(100.0,2.70); C=@(70.0,1.95); D=@(85.0,2.40); E=@(80.0,2.00); F=@(45.0,1.70)
}

$bonds = @($bondText | ConvertFrom-Csv | ForEach-Object {
    $face = [double]$_.Principal * $perEuro.USD / $perEuro[$_.Denomination] / 1e9
    [pscustomobject]@{ Year=[int]$_.Year; Face=$face; Coupon=$face*[double]$_.CouponPct/100 }
})
$faceTotal = ($bonds | Measure-Object -Property Face -Sum).Sum
$couponTotal = ($bonds | Measure-Object -Property Coupon -Sum).Sum
$bookFactor = $latest.Debt/$faceTotal
$contractCoupon = $couponTotal*$bookFactor
$maturities = @{}
for ($y=2027; $y -le 2036; $y++) {
    $tranches = @($bonds | Where-Object Year -eq $y)
    $maturities[$y]=@{
        Face=($tranches | Measure-Object -Property Face -Sum).Sum
        Coupon=($tranches | Measure-Object -Property Coupon -Sum).Sum
    }
}

$financingFraction = $latest.Debt / ($latest.Debt+$latest.Equity-$latest.PublicInvestments-($latest.Cash-$minimumCash))
$assetStartFixed = $latest.PPE+($daysElapsed/$daysInQuarter)*($q4.Capex-$q4.DA+$q4.IPDA)
$assetStartRights = $latest.Intangibles+($daysElapsed/$daysInQuarter)*($q4.OtherInvestment-$q4.IPDA)+$q4.Merida
$assetStartOther = $latest.OtherLongAssets+$latest.DeferredTaxAsset+$latest.StrategicInvestments
$startReceivable = $latest.Receivables+($daysElapsed/$daysInQuarter)*$q4.ReceivableIncrease
$startInventory = $latest.Inventory+($daysElapsed/$daysInQuarter)*$q4.InventoryIncrease
$startPrepaid = $latest.PrepaidOther+($daysElapsed/$daysInQuarter)*($q4.ChangeWC-$q4.ReceivableIncrease-$q4.InventoryIncrease)
$beginningClaims = $latest.Rebates+$latest.CurrentOtherLiabilities
$products = @(
    @('TU','TP',$cost.TirzUS,$cost.TDist,'TUS'),
    @('TX','XP',$cost.TirzEX,$cost.TDist,'TEX'),
    @('OU','OP',$cost.Oral,$cost.OralRoyaltyDist,'OralUS'),
    @('OX','QP',$cost.Oral,$cost.OralRoyaltyDist,'OralEX'),
    @('SU','SP',$cost.Successor,$cost.SuccessorDist,'SucUS'),
    @('SX','RP',$cost.Successor,$cost.SuccessorDist,'SucEX')
)

function Interpolate([double]$first,[double]$last,[double]$fraction) {
    (1-$fraction)*$first+$fraction*$last
}

function Get-QuarterBridge([bool]$correctBasis) {
    $amortDifference = if ($correctBasis) { $nineMonthIntangibleExclusion + $q4.IPDA } else { 0.0 }
    $adjustedEbit = $calendar26.Revenue*$calendar26.NormalizedPerformanceMargin-$calendar26.FirstNineMonthNormalizedEBIT-$amortDifference
    $earnings = ($adjustedEbit-$q4.Interest)*(1-$q4.CashTaxRate)
    $cashFlow = $earnings+$q4.DA+$q4.SBC-$q4.ChangeWC
    $cash = $latest.Cash+($daysElapsed/$daysInQuarter)*($cashFlow-$q4.Capex-$q4.OtherInvestment)-$q4.Merida-$q4.Dividends-$q4.Buybacks+$q4.NetDebt
    $opCash = [Math]::Min($cash,$minimumCash)
    @{
        Ebit=$adjustedEbit; Cash=$cash; CFO=$cashFlow; OperatingCash=$opCash
        Excess=$latest.PublicInvestments+$cash-$opCash
        AddToStubCOGS=$amortDifference
        NWC=$opCash+$startReceivable+$startInventory+$startPrepaid-$beginningClaims
    }
}

function Rebuild-Fiscal($case) {
    $rows = @($case.Grid | ConvertFrom-Csv)
    $all = @()
    for ($year=1; $year -le 10; $year++) {
        $next = 0
        while ([int]$rows[$next].P -lt $year) { $next++ }
        $right = $rows[$next]
        $left = if ($next -gt 0 -and [int]$right.P -gt $year) { $rows[$next-1] } else { $right }
        $mix = if ($left.P -eq $right.P) { 0.0 } else { ($year-[int]$left.P)/([int]$right.P-[int]$left.P) }
        $fraction = ($year-1)/9.0
        $productCostIndex = [Math]::Pow(1+$cost.Inflation-$cost.ProductProductivity,$year-1)
        $line = @{Sales=0.0; CashCosts=0.0; Courses=0.0; Core=0.0}
        foreach ($p in $products) {
            $volume = Interpolate $left.($p[0]) $right.($p[0]) $mix
            $price = Interpolate $left.($p[1]) $right.($p[1]) $mix
            $receipts = $volume*$price
            $line[$p[4]] = $receipts
            $line.Courses += $volume
            $line.Core += $receipts
            $line.CashCosts += $volume*$p[2]*$productCostIndex+$receipts*$p[3]
        }
        $line.Sales = $line.Core
        foreach ($pair in @(@('L','Legacy',$cost.Legacy),@('OL','OtherLegacy',$cost.OtherOld),@('ON','OtherNew',$cost.OtherNew))) {
            $revenue = Interpolate $left.($pair[0]) $right.($pair[0]) $mix
            $line[$pair[1]] = $revenue
            $line.Sales += $revenue
            $line.CashCosts += $revenue*$pair[2]
        }
        $trialIncrement = if ($case.Name -eq 'Clinical Expansion' -and $year -ge 2 -and $year -le 7) { 0.01 } else { 0.0 }
        $line.Rnd = $line.Sales*((Interpolate 0.174 $case.RDEnd $fraction)+$trialIncrement)
        $line.Sga = $line.Sales*$case.SGA+$cost.FixedSGA*[Math]::Pow(1+$cost.FixedSGAGrowth,$year-1)
        $line.Stress = $line.Sales*$case.Stress[$year-1]
        $fixedRatio = Interpolate 0.127 $case.CapEnd ([Math]::Min(1.0,($year-1)/7.0))
        $externalRatio = Interpolate 0.060 $case.OtherEnd $fraction
        if ($case.Cycle -le 6) {
            if ($year -ge $case.Cycle) { $fixedRatio = [Math]::Max([double]$case.CapEnd,$fixedRatio-0.023) }
            if ($year -eq $case.Cycle) { $externalRatio -= 0.015 }
        }
        $line.FixedAdd = $fixedRatio*$line.Sales
        $line.External = $externalRatio*$line.Sales
        $all += $line
    }
    return $all
}

function Audit-Schedule($case, $fiscal, [bool]$knownCoupon, [bool]$q4Basis, [bool]$noDebt, $peak) {
    $bridge = Get-QuarterBridge $q4Basis
    $quarter = @{
        Sales=$q4.Revenue; CashCosts=$q4.Cost-$q4.DA+$bridge.AddToStubCOGS; Rnd=$q4.RD; Sga=$q4.SGA; Stress=0.0; FixedAdd=$q4.Capex; External=$q4.OtherInvestment
        TUS=$q4.TUS; TEX=$q4.TEX; OralUS=$q4.OralUS; OralEX=$q4.OralEX; SucUS=0.0; SucEX=0.0; Legacy=$q4.Legacy; OtherLegacy=$q4.OtherLegacy; OtherNew=$q4.OtherNew
    }
    $fixed = $assetStartFixed
    $rights = $assetStartRights
    $nwc = $bridge.NWC
    $taxLiability = $latest.LongTax
    $longNet = $assetStartOther-$taxLiability-$latest.OtherLongLiab
    $fundedDebt = $latest.Debt+$q4.NetDebt
    $openingInterest = if ($knownCoupon) { $contractCoupon } else { $fundedDebt*$openingCoupon }
    $equity = $nwc+$longNet+$fixed+$rights+$latest.Goodwill-$fundedDebt
    $output = @()
    for ($period=1; $period -le 10; $period++) {
        $year = 2026+$period
        $prior = if ($period -eq 1) { $quarter } else { $fiscal[$period-2] }
        $priorDays = if ($period -eq 1) { 92.0 } elseif ([DateTime]::IsLeapYear($year-1)) { 366.0 } else { 365.0 }
        $days = if ([DateTime]::IsLeapYear($year)) { 366.0 } else { 365.0 }
        $current = $fiscal[$period-1]
        $flow = @{}
        foreach ($key in $prior.Keys) {
            if ($key -in @('Courses','Core')) { continue }
            $flow[$key] = (12/$priorDays)*$prior[$key]+(1-12/$days)*$current[$key]
        }
        $rev = $flow.Sales
        $f = ($period-1)/9.0
        $adjustment = if ($period -eq 1) { $wc.KnownLongTax } elseif ($period -le 5) { $wc.AnnualLongTaxRunoff } else { 0.0 }
        $taxLiability -= $adjustment
        $nextLongNet = $assetStartOther-$taxLiability-$latest.OtherLongLiab
        $nextOpCash = $minimumCash*[Math]::Pow($rev/$calendar26.Revenue,0.65)
        $nextAR = $rev*(Interpolate $wc.ReceivableEarly $wc.ReceivableLate $f)
        $nextInventory = $flow.CashCosts*((Interpolate $wc.InventoryEarly $case.InventoryEnd $f)+0.60*$case.Stress[$period-1])
        $nextPrepaid = $rev*(Interpolate $wc.PrepaidEarly $wc.PrepaidLate $f)
        $nextRebates = $rev*(Interpolate $wc.RebatesEarly $case.RebateEnd $f)
        $nextLiab = $rev*(Interpolate $wc.OtherLiabilityEarly $wc.OtherLiabilityLate $f)
        $fixedAdd = $flow.FixedAdd
        $fixedCharge = $cost.FixedDA*($fixed+0.5*$fixedAdd)
        $rightsCharge = [Math]::Max(0.0,(1-$cost.NonAmortizingNewIP)*$rights+$cost.NonAmortizingNewIP*$assetStartRights)*(Interpolate $cost.IPDAEarly $cost.IPDALate $f)
        if ($null -ne $peak -and $period -gt $peak.P) {
            $m = $rev/$peak.Revenue
            $fixedAdd = $m*$peak.Capex
            $fixedCharge = $m*$peak.FixedCharge
            $rightsCharge = $m*$peak.RightsCharge
            $nextOpCash = $m*$peak.OpCash
            $nextAR = $m*$peak.AR
            $nextInventory = $m*$peak.Inventory
            $nextPrepaid = $m*$peak.Prepaid
            $nextRebates = $m*$peak.Rebates
            $nextLiab = $m*$peak.CurrentLiab
        }
        $nextNwc = $nextOpCash+$nextAR+$nextInventory+$nextPrepaid-$nextRebates-$nextLiab
        $fixed += $fixedAdd-$fixedCharge
        $rights += $flow.External-$rightsCharge
        $totalDA = $fixedCharge+$rightsCharge
        $changeWC = $nextNwc+$nextLongNet-$nwc-$longNet
        $invest = $fixedAdd-$totalDA+$changeWC+$flow.External
        $nwc = $nextNwc
        $longNet = $nextLongNet
        $cogs = $flow.CashCosts+$totalDA
        $operating = $rev-$cogs-$flow.Rnd-$flow.Sga-$flow.Stress
        if ($null -ne $peak -and $period -gt $peak.P) { $operating = $rev*$peak.Ebit/$peak.Revenue }
        $pretax = $operating-$openingInterest
        $rate = if ($period -eq 1) { $tax.P1 } elseif ($period -eq 2) { $tax.P2 } else { $tax.Mature }
        $credit = if ($period -eq 1) { $tax.Credit1 } elseif ($period -eq 2) { $tax.Credit2 } else { 0.0 }
        $provision = [Math]::Max(0.0,$pretax*$rate-$credit)
        $profit = $pretax-$provision
        $newDebt = if ($noDebt) { 0.0 } else { $financingFraction*$invest }
        $owner = $profit-$invest+$newDebt
        $equity += $invest-$newDebt
        $refi = if ($knownCoupon) { $maturities[$year].Face*$bookFactor } else { $datedMaturities[$period-1] }
        $retiringInterest = if ($knownCoupon) { $maturities[$year].Coupon*$bookFactor } else { $refi*$openingInterest/$fundedDebt }
        $newRate = if ($newDebt -lt 0) { $openingInterest/$fundedDebt } else { $case.Funding }
        $closingInterest = $openingInterest-$retiringInterest+$refi*$case.Funding+$newDebt*$newRate
        $fundedDebt += $newDebt
        $opCapital = $nwc+$longNet+$fixed+$rights+$latest.Goodwill
        if ([Math]::Abs($opCapital-$fundedDebt-$equity) -gt 1e-8) { throw "Period $period balance check failed" }
        $output += [pscustomobject]@{
            P=$period; Revenue=$rev;TUS=$flow.TUS;TEX=$flow.TEX;OralUS=$flow.OralUS;OralEX=$flow.OralEX;SucUS=$flow.SucUS;SucEX=$flow.SucEX
            Legacy=$flow.Legacy;Other=$flow.OtherLegacy+$flow.OtherNew;COGS=$cogs;RD=$flow.Rnd;SGA=$flow.Sga;Stress=$flow.Stress;EBIT=$operating
            Margin=$operating/$rev;Interest=$openingInterest;Tax=$provision;NI=$profit;Capex=$fixedAdd;DA=$totalDA;DeltaWC=$changeWC
            External=$flow.External;NetInvest=$invest;NetBorrow=$newDebt;OCF=$owner;Debt=$fundedDebt;Eq=$equity;CloseInterest=$closingInterest
            NWC=$nwc;Fixed=$fixed;Rights=$rights+$latest.Goodwill;LongNet=$longNet;Capital=$opCapital;FixedCharge=$fixedCharge;RightsCharge=$rightsCharge
            OpCash=$nextOpCash;AR=$nextAR;Inventory=$nextInventory;Prepaid=$nextPrepaid;Rebates=$nextRebates;CurrentLiab=$nextLiab
        }
        $openingInterest = $closingInterest
    }
    return $output
}

function Discount-Equity($series,[double]$yield,[double]$excess,[bool]$noDebt) {
    $last = $series[-1]
    $nopat = $last.EBIT*(1+$g)*(1-$tax.Mature)
    $termNi = $nopat-$last.CloseInterest*(1-$tax.Mature)
    $termInvest = $nopat*$g/$yield
    $termDebt = if ($noDebt) { 0.0 } else { $termInvest*$financingFraction }
    $terminal = ($termNi-$termInvest+$termDebt)/($yield-$g)
    $termPV = $terminal*[Math]::Pow(1+$yield,-10)
    $explicit = 0.0
    foreach ($obs in $series) { $explicit += $obs.OCF*[Math]::Pow(1+$yield,-$obs.P) }
    return @{Price=($excess+$explicit+$termPV)/$shares; Explicit=$explicit; TermPV=$termPV; TermValue=$terminal; Nopat=$nopat; TermNi=$termNi; TermDebt=$termDebt; TermInvest=$termInvest; TermCF=$termNi-$termInvest+$termDebt; TerminalInterest=$last.CloseInterest}
}

function Get-Recovery($bridge, [double]$yield) {
    $assets = @{
        Cash=$bridge.Cash;PublicInvestments=$latest.PublicInvestments;Receivables=$startReceivable;Inventory=$startInventory
        PrepaidOther=$startPrepaid;Fixed=$assetStartFixed;Rights=$assetStartRights;OtherAssets=$assetStartOther
    }
    $gross = 0.0
    foreach ($key in $assets.Keys) { $gross += $assets[$key]*$recoveryFractions[$key] }
    $claims = ($recoveryClaims.Values | Measure-Object -Sum).Sum
    $residual = $gross-$claims
    $rawPV = $residual*[math]::Pow(1+$yield,-$recoveryPeriod)/$shares
    return @{ Raw=$residual; RawPV=$rawPV; Price=[Math]::Max(0.0,$rawPV); Gross=$gross }
}

function Round-Cents([double]$number) { [decimal]::Round([decimal]$number,2,[MidpointRounding]::AwayFromZero) }

$originalBridge = Get-QuarterBridge $false
$correctedBridge = Get-QuarterBridge $true
Write-Output ('Coupon face {0:F6}, contractual face cash coupon {1:F6}, opening book-scaled coupon {2:F6}, rate {3:P5}, original {4:F6}' -f $faceTotal,$couponTotal,$contractCoupon,($contractCoupon/$latest.Debt),($latest.Debt*$openingCoupon))
Write-Output ('Q4 operating income {0:F6} -> {1:F6}; CFO {2:F6} -> {3:F6}; cash {4:F6} -> {5:F6}; excess {6:F6} -> {7:F6}; opening NWC {8:F6} -> {9:F6}' -f $originalBridge.Ebit,$correctedBridge.Ebit,$originalBridge.CFO,$correctedBridge.CFO,$originalBridge.Cash,$correctedBridge.Cash,$originalBridge.Excess,$correctedBridge.Excess,$originalBridge.NWC,$correctedBridge.NWC)
$totals=@{Original=[decimal]0; Rebuild=[decimal]0; Coupon=[decimal]0; Final=[decimal]0; Probs=[decimal]0}
$weightedEarly=@(@{Sales=0.0;NI=0.0},@{Sales=0.0;NI=0.0})
$result = @()
$allRows = @()
foreach ($key in $valuationCases.Keys) {
    $case=$valuationCases[$key]
    $p = [decimal]$case.P
    if ($p -lt 0.01 -or ($p -ge 0.10 -and $p % 0.05 -ne 0)) { throw "Invalid probability for $key" }
    $totals.Probs += $p
    $totals.Original += $p*[decimal]$originalPublished[$key]
    if ($key -eq 'G') {
        $a=Get-Recovery $originalBridge $discount
        $b=Get-Recovery $correctedBridge $discount
        $low=Get-Recovery $correctedBridge ($discount-0.01)
        $high=Get-Recovery $correctedBridge ($discount+0.01)
        Write-Output ('G recovery {0:F6} -> {1:F6}; raw {2:F6} -> {3:F6}; raw PV per share {4:F6} -> {5:F6}' -f $a.Gross,$b.Gross,$a.Raw,$b.Raw,$a.RawPV,$b.RawPV)
        $v0Round=Round-Cents $a.Price
        $v2Round=Round-Cents $b.Price
        if ($v0Round -ne [decimal]$originalPublished[$key]) { throw "Independent replication disagrees for $key at $($a.Price)" }
        $totals.Rebuild += $p*$v0Round
        $totals.Coupon += $p*$v0Round
        $totals.Final += $p*$v2Round
        $result += [pscustomobject]@{ ID=$key; Name=$case.Name; Probability=$p; Original=$originalPublished[$key]; Rebuild=$v0Round; F1=$v0Round; Final=$v2Round; Low=(Round-Cents $low.Price); High=(Round-Cents $high.Price); NoBorrow=$v2Round; Peak=$v2Round }
        continue
    }
    $fiscal = @(Rebuild-Fiscal $case)
    $base = @(Audit-Schedule $case $fiscal $false $false $false $null)
    $debtFix = @(Audit-Schedule $case $fiscal $true $false $false $null)
    $corrected = @(Audit-Schedule $case $fiscal $true $true $false $null)
    $peak = $corrected | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='P';Descending=$false} | Select-Object -First 1
    $nob = @(Audit-Schedule $case $fiscal $true $true $true $null)
    $held = @(Audit-Schedule $case $fiscal $true $true $false $peak)
    $v0 = Discount-Equity $base $discount $originalBridge.Excess $false
    $v1 = Discount-Equity $debtFix $discount $originalBridge.Excess $false
    $v2 = Discount-Equity $corrected $discount $correctedBridge.Excess $false
    $low = Discount-Equity $corrected ($discount-0.01) $correctedBridge.Excess $false
    $high = Discount-Equity $corrected ($discount+0.01) $correctedBridge.Excess $false
    $noBorrow = Discount-Equity $nob $discount $correctedBridge.Excess $true
    $peakValue = Discount-Equity $held $discount $correctedBridge.Excess $false
    if ((Round-Cents $v0.Price) -ne [decimal]$originalPublished[$key]) { throw "Independent replication disagrees for $key at $($v0.Price)" }
    $v0Round=Round-Cents $v0.Price
    $v1Round=Round-Cents $v1.Price
    $v2Round=Round-Cents $v2.Price
    $totals.Rebuild += $p*$v0Round
    $totals.Coupon += $p*$v1Round
    $totals.Final += $p*$v2Round
    $result += [pscustomobject]@{ ID=$key; Name=$case.Name; Probability=$p; Original=$originalPublished[$key]; Rebuild=$v0Round; F1=$v1Round; Final=$v2Round; Low=(Round-Cents $low.Price); High=(Round-Cents $high.Price); NoBorrow=(Round-Cents $noBorrow.Price); Peak=(Round-Cents $peakValue.Price) }
    for ($i=0; $i -le 1; $i++) {
        $weightedEarly[$i].Sales += [double]$p*$corrected[$i].Revenue
        $weightedEarly[$i].NI += [double]$p*$corrected[$i].NI
    }
    $gap5=$corrected[4].Revenue/$case.Research5-1
    $gap10=$corrected[-1].Revenue/$case.Research10-1
    if ([Math]::Abs($gap5) -gt 0.25 -or [Math]::Abs($gap10) -gt 0.25) { throw "Research size difference exceeds tolerance for $key" }
    $terminalActivity=$fiscal[-1]
    $market=$incretinMarket[$key]
    $outsideCourses=$market[0]-$terminalActivity.Courses
    $outsideReceipts=$market[0]*$market[1]-$terminalActivity.Core
    $oldImplied=$outsideReceipts/$outsideCourses
    $correctedTotal=$terminalActivity.Courses+$outsideReceipts/$market[1]
    Write-Output ('{0} P1 {1:F4}/{2:F4}; P2 {3:F4}/{4:F4}; P5 {5:F3} ({6:P2}), P10 {7:F3} ({8:P2}); terminal {9:F4}/{10:F4}/{11:F4}/{12:F4}; PV {13:F4}/{14:F4}; peak P{15}' -f $key,$corrected[0].Revenue,$corrected[0].NI,$corrected[1].Revenue,$corrected[1].NI,$corrected[4].Revenue,$gap5,$corrected[-1].Revenue,$gap10,$v2.TerminalInterest,$v2.TermNi,$v2.TermCF,$v2.TermValue,$v2.Explicit,$v2.TermPV,$peak.P)
    Write-Output ('{0} course reconciliation: Lilly {1:F2}m at {2:F3}k, residual {3:F3}bn/{4:F2}m={5:F3}k, coherent course illustration {6:F2}m at {7:F3}k' -f $key,$terminalActivity.Courses,($terminalActivity.Core/$terminalActivity.Courses),$outsideReceipts,$outsideCourses,$oldImplied,$correctedTotal,($market[0]*$market[1]/$correctedTotal))
    $allRows += @($corrected | Select-Object @{N='ID';E={$key}},*)
}
if ($totals.Probs -ne 1.0) { throw 'Probability mismatch' }
$jsonRows = @($result | ForEach-Object {
    '  {"name": "' + $_.Name + '", "probability": ' + ('{0:F2}' -f $_.Probability) + ', "fair_value": ' + ('{0:F2}' -f $_.Final) + '}'
})
Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8 -Value ("[" + [Environment]::NewLine + ($jsonRows -join (','+[Environment]::NewLine)) + [Environment]::NewLine + "]")
$jsonBack = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$roundTrip = [decimal]0
foreach ($row in $jsonBack) { $roundTrip += [decimal]$row.probability*[decimal]$row.fair_value }
if ($roundTrip -ne $totals.Final) { throw 'JSON and rounded weighted outcomes disagree' }
$result | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -Encoding UTF8 -NoTypeInformation
$allRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv') -Encoding UTF8 -NoTypeInformation
Write-Output ('Weights {0:F2}; old {1:F5}; replicated {2:F5}; F1 {3:F5}; final {4:F5}; effects {5:F2}, {6:F2}' -f $totals.Probs,$totals.Original,$totals.Rebuild,$totals.Coupon,$totals.Final,((Round-Cents $totals.Coupon)-(Round-Cents $totals.Original)),((Round-Cents $totals.Final)-(Round-Cents $totals.Coupon)))
Write-Output ('Weighted P1 {0:F4}/{1:F4}/{2:F4}; P2 {3:F4}/{4:F4}/{5:F4}' -f $weightedEarly[0].Sales,$weightedEarly[0].NI,($weightedEarly[0].NI/$shares),$weightedEarly[1].Sales,$weightedEarly[1].NI,($weightedEarly[1].NI/$shares))
foreach ($row in $result) {
    Write-Output ('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} |' -f $row.ID,$row.Original,$row.Rebuild,$row.F1,$row.Final,$row.Low,$row.High,$row.NoBorrow,$row.Peak)
}
