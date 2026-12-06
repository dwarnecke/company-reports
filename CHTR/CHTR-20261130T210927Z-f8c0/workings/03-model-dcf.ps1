param([switch]$Json)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/03-model-inputs.ps1"

[decimal]$r = $treasury + $erp
[decimal]$knownFactor = 1
for ($i = 0; $i -lt 2; $i++) { $knownFactor *= 1.10d }
if (121d / $knownFactor -ne 100d) { throw 'Decimal discount check failed.' }

function Get-Blend([decimal]$previous, [decimal]$current) {
    return ($previous + 11d * $current) / 12d
}

# Recast capital on a carrying-value basis for L, then convert the borrowing sleeve to face.
[decimal]$sepDebtForL = $sep.BookDebt + $sep.VendorDebt + $financeLeaseCurrent + $financeLeaseLong + $sep.Swap + $sep.ParentPrefBook
[decimal]$sepExcessCash = [Math]::Max(0d, $sep.Cash - $minimumCash)
[decimal]$sepIC = $sepDebtForL + $sep.Equity + $sep.AccruedInterest - $standaloneInvestments - $sepExcessCash
[decimal]$L = $sepDebtForL / $sepIC
[decimal]$historicIC24 = 93933d + 19707d - 459d - 142d
[decimal]$historicIC25 = 94756d + 20519d - 477d - 94d
[decimal]$historicROIC = 12908d * (1d - $nominalTax) / (($historicIC24 + $historicIC25) / 2d)
[decimal]$pfNOPAT = (27299d - 12035d - 661d) * (1d - $nominalTax)
[decimal]$pfROIC = $pfNOPAT / $sepIC

[decimal]$parentPrefDividend = $parentPrefFace * $parentPrefCoupon
[decimal]$coxPrefDividend = $coxPrefFace * $coxPrefCoupon
[decimal]$tenderFace = 0
[decimal]$tenderCost = $tenderCostAllowance
[decimal]$tenderCoupon = 0
foreach ($note in $tender) {
    $tenderFace += $note.Face
    $tenderCost += $note.Face * $note.Price / 1000d
    $tenderCoupon += $note.Face * $note.Coupon
}

[decimal[]]$quarterPrices = @(0d,0d,0d,0d)
[decimal[]]$q3Average = @(0d,0d,0d,0d)
$q4Product = [ordered]@{}
for ($i=0; $i -lt 4; $i++) {
    $q3Average[$i] = ($q2Units[$i] + $q3Units[$i]) / 2d
    $quarterPrices[$i] = $q3Product[$i] / (3d * $q3Average[$i]) * $q4PriceAdj[$i]
    $q4Product[$productKeys[$i]] = 3d * $quarterPrices[$i] * ($q3Units[$i] + $decUnits[$i]) / 2d
}
for ($i=4; $i -lt 9; $i++) { $q4Product[$productKeys[$i]] = $q4B2BOther[$i-4] }
[decimal]$q4Revenue = 0
foreach ($value in $q4Product.Values) { $q4Revenue += $value }
[decimal]$q4Opex = 0
foreach ($value in $q4Costs) { $q4Opex += $value }
[decimal]$q4EBIT = $q4Revenue - $q4Opex - $q4TangibleDA - $q4CustomerDA - $sep.EIPFunding*0.0486d/4d
[decimal]$q4Interest = ($sep.FaceDebt * $legacyWeightedInterest + ($sep.VendorDebt + $financeLeaseCurrent + $financeLeaseLong) * $vendorLeaseInterest) / 4d
[decimal]$q4BookTax = ($q4EBIT - $q4Interest) * $nominalTax
[decimal]$q4PreDebtFCFE = $q4EBIT - $q4Interest - $stubCashTax - ($parentPrefDividend + $coxPrefDividend) / 4d + $q4TangibleDA + $q4CustomerDA - $q4Capex - $stubNetWorkingInvestment - $stubStrategicSpend
[decimal]$stubFraction = 2d / 3d
[decimal]$cashEarned = $stubFraction * $q4PreDebtFCFE
[decimal]$stubDraw = [Math]::Max(0d, $tenderCost + $minimumCash - $sep.Cash - $cashEarned)
[decimal]$closingCash = $sep.Cash + $cashEarned + $stubDraw - $tenderCost
[decimal]$excessCash = [Math]::Max(0d, $closingCash - $minimumCash)
[decimal]$excess = $standaloneInvestments + $excessCash

[decimal]$legacyFace = $sep.FaceDebt - $tenderFace
[decimal]$legacyRate = ($sep.FaceDebt * $legacyWeightedInterest - $tenderCoupon) / $legacyFace
[decimal]$replacementDebt = $stubDraw
[decimal]$fixedDebt = $sep.VendorDebt + $financeLeaseCurrent + $financeLeaseLong
[decimal]$baseDebt = $legacyFace + $replacementDebt + $fixedDebt
[decimal]$startPPE = $sep.PPE + $stubFraction * ($q4Capex - $q4TangibleDA)
[decimal]$startCustomer = $sep.Customers - $stubFraction * $q4CustomerDA
[decimal]$sepTrade = $sep.AR - $sep.EIPCurrent + $sep.Prepaids - $sep.Restricted - ($sep.CurrentAccruals - $sep.VendorDebt - $sep.CapexPayables - $sep.AccruedInterest - $financeLeaseCurrent)
[decimal]$sepDevice = $sep.EIPCurrent + $sep.EIPLong + $sep.Restricted - $sep.EIPFunding
[decimal]$startDevice = $sepDevice + 80d
[decimal]$startTrade = $sepTrade + $stubFraction * $stubNetWorkingInvestment - ($startDevice - $sepDevice)
[decimal]$startWC = $startTrade + $startDevice
[decimal]$startDTL = $sep.DeferredTax + $stubFraction * ($q4BookTax - $stubCashTax)
[decimal]$otherNetOperating = $sep.OtherAssets - $sep.EIPLong - $standaloneInvestments - ($sep.OtherLiabilities - $sep.Swap - $sep.ParentPrefBook - $financeLeaseLong) - $sep.CapexPayables + $stubFraction * $stubStrategicSpend
[decimal]$fixedAssets = $sep.Franchises + $sep.Goodwill
[decimal]$fixedFinance = $sep.AccruedInterest + $sep.Swap + $parentPrefFace + $coxPrefFace
[decimal]$startNetAssets = $minimumCash + $startPPE + $startCustomer + $fixedAssets + $otherNetOperating + $startWC - $startDTL
[decimal]$startCommon = $startNetAssets - $baseDebt - $fixedFinance
[decimal]$sepNetAssets = $minimumCash + $sep.PPE + $sep.Customers + $fixedAssets + ($otherNetOperating - $stubFraction*$stubStrategicSpend) + $sepTrade + $sepDevice - $sep.DeferredTax
if ($sepNetAssets -ne $sepIC) { throw 'September balance sheet recast does not agree with capital.' }

# Year-of-maturity proxy from September debt schedule. Include the then undrawn term on 2026.
[decimal[]]$maturities = @(2380,6516,7183,16588,9383,6537,6117,6001,3900,2441)

function Get-FiscalForecast($config) {
    [decimal[]]$units = $decUnits.Clone()
    [decimal[]]$prices = $quarterPrices.Clone()
    [decimal]$mobileCostIndex = 1
    [decimal]$programIndex = 1
    [decimal]$ads = $baselineAds
    [decimal]$otherCore = (1d - $equipmentRevenueShare) * ($q3Product[8] * 4d)
    [decimal]$handsets = $equipmentRevenueShare * ($q3Product[8] * 4d)
    [decimal]$small = $q3Product[4] * 4d
    [decimal]$enterprise = $q3Product[5] * 4d
    [decimal]$cox = $q3Product[6] * 4d
    [decimal[]]$shared = $sharedCostBase.Clone()
    [decimal]$wirelineCostIndex = 1
    [decimal]$videoCostIndex = 1
    for ($y=0;$y -lt 10;$y++) {
        $product = [ordered]@{}
        [decimal[]]$average = @(0d,0d,0d,0d)
        $volKeys = @('InternetVol','MobileVol','VideoVol','VoiceVol')
        $priceKeys = @('InternetPrice','MobilePrice','VideoPrice')
        for ($j=0;$j -lt 4;$j++) {
            [decimal]$newUnits = $units[$j] * (1d + [decimal]$config[$volKeys[$j]][$y] / 10000d)
            $average[$j] = ($units[$j] + $newUnits) / 2d
            $units[$j] = $newUnits
            [decimal]$priceGrowth = 0.02
            if ($j -lt 3) { $priceGrowth = [decimal]$config[$priceKeys[$j]][$y] / 10000d }
            $prices[$j] *= 1d + $priceGrowth
            $product[$productKeys[$j]] = 12d * $average[$j] * $prices[$j]
        }
        $small *= 1d + [decimal]$config.SmallGrowth[$y] / 10000d
        $enterprise *= 1d + [decimal]$config.BusinessGrowth[$y] / 10000d
        $cox *= 1d + ([decimal]$config.BusinessGrowth[$y] - 40d) / 10000d
        $ads *= 1d + $adsCoreGrowth
        $otherCore *= 1d + $otherCoreGrowth
        $product.Small = $small
        $product.Enterprise = $enterprise
        $product.CoxBusiness = $cox
        $product.Ads = $ads + $electionIncrement[$y]
        $product.Other = $handsets * [Math]::Min($average[1] / $q3Average[1], 1.85d) + $otherCore - $ruralSubsidyRunoff[$y]
        [decimal]$revenue = 0
        foreach ($value in $product.Values) { $revenue += $value }
        $programIndex *= 1d + $config.ProgramInfl
        $mobileCostIndex *= 1d + [decimal]$config.MobileUnitCost[$y] / 10000d
        $wirelineCostIndex *= 1.018d
        $videoCostIndex *= 1.015d
        [decimal]$program = $programCostBase * $programIndex * $average[2] / $q3Average[2]
        [decimal]$direct = $directCostBase[0] * $wirelineCostIndex * $average[0] / $q3Average[0]
        $direct += $directCostBase[1] * $mobileCostIndex * $average[1] / $q3Average[1]
        $direct += $directCostBase[2] * $videoCostIndex * $average[2] / $q3Average[2]
        $direct += $directCostBase[3] * ($product.Other + $product.Ads) / (4d * ($q3Product[7] + $q3Product[8]))
        [decimal[]]$scaledShared = @(0d,0d,0d,0d)
        for ($j=0;$j -lt 4;$j++) {
            $shared[$j] *= 1d + $sharedCostEscalators[$j]
            $scaledShared[$j] = $shared[$j] * ((1d-$volumeShareOfSharedCosts[$j]) + $volumeShareOfSharedCosts[$j] * $average[0] / $q3Average[0])
        }
        [pscustomobject]@{
            Product=$product; Revenue=$revenue; Average=$average; EndUnits=$units.Clone(); Prices=$prices.Clone()
            Program=$program; Direct=$direct; Field=$scaledShared[0]; Care=$scaledShared[1]
            Sales=$scaledShared[2]+$config.Defense[$y]; Overhead=$scaledShared[3]-$config.Savings[$y]
            Transition=[decimal]$config.Transition[$y]; SBC=$revenue*$sbcRates[$y]
        }
    }
}

function Get-Dcf($config, [decimal]$discount, [bool]$noBorrow, [bool]$holdRatios) {
    $fiscal = @(Get-FiscalForecast $config)
    $quarterAnnualProduct = [ordered]@{}
    foreach ($key in $productKeys) { $quarterAnnualProduct[$key] = 4d * $q4Product[$key] }
    $prior = [pscustomobject]@{
        Program=4d*$q4Costs[0]; Direct=4d*$q4Costs[1]; Field=4d*$q4Costs[2]; Care=4d*$q4Costs[3]
        Sales=4d*$q4Costs[4]; Overhead=4d*$q4Costs[5]; Transition=4d*$q4Costs[6]; SBC=4d*$q4Costs[7]
    }
    $priorProduct = $quarterAnnualProduct
    [decimal]$prevRev = 16744d / 3d + 49720d + $q4Revenue * 2d / 3d
    [decimal]$prevCapex = 4d * $q4Capex
    [decimal]$prevOther = 4d * $stubStrategicSpend
    [decimal]$prevAmort = 4d * $q4CustomerDA
    [decimal]$ppe = $startPPE
    [decimal]$customer = $startCustomer
    [decimal]$otherAssets = $otherNetOperating
    [decimal]$wc = $startWC
    [decimal]$trade = $startTrade
    [decimal]$device = $startDevice
    [decimal]$dtl = $startDTL
    [decimal]$legacy = $legacyFace
    [decimal]$newDebt = $replacementDebt
    [decimal]$common = $startCommon
    [decimal]$factor = 1
    [decimal]$pv = 0
    $anchor = $null
    $forecast = for ($y=0;$y -lt 10;$y++) {
        $f = $fiscal[$y]
        $product = [ordered]@{}
        [decimal]$rev = 0
        foreach ($key in $productKeys) {
            $product[$key] = Get-Blend $priorProduct[$key] $f.Product[$key]
            $rev += $product[$key]
        }
        $cost = @{}
        [decimal]$totalCost = 0
        foreach ($key in @('Program','Direct','Field','Care','Sales','Overhead','Transition','SBC')) {
            $cost[$key] = Get-Blend $prior.$key $f.$key
            $totalCost += $cost[$key]
        }
        [decimal]$capex = Get-Blend $prevCapex $config.Capex[$y]
        [decimal]$other = Get-Blend $prevOther $strategicSpend[$y]
        [decimal]$amortization = [Math]::Min($customer, (Get-Blend $prevAmort $amort[$y]))
        [decimal]$depreciation = $ppe * $ppeDepRate
        [decimal]$da = $amortization + $depreciation
        [decimal]$deviceInterest = $sep.EIPFunding * 0.0486d * $device / $startDevice
        [decimal]$ebit = $rev - $totalCost - $da - $deviceInterest
        [decimal]$newTrade = $startTrade + $tradeWCShare * ($rev - (4d * $q4Revenue))
        [decimal]$endLines = $f.EndUnits[1] - ($f.EndUnits[1] - $(if($y -eq 0){$decUnits[1]}else{$fiscal[$y-1].EndUnits[1]})) / 12d
        [decimal]$newDevice = $startDevice * $endLines / ($q3Units[1]+$stubFraction*($decUnits[1]-$q3Units[1]))
        if ($holdRatios -and $y -ge $preFade) {
            $ebit = $anchor.Margin * $rev
            $capex = $anchor.Capex / $anchor.Revenue * $rev
            $da = $anchor.DA / $anchor.Revenue * $rev
            $depreciation = $da - $amortization
            $newTrade = $anchor.Trade / $anchor.Revenue * $rev
            $newDevice = $anchor.Device / $anchor.Revenue * $rev
        }
        [decimal]$newWC = $newTrade + $newDevice
        [decimal]$wcInvest = $newWC - $wc
        if (-not $holdRatios -and $y -ge $preFade) {
            [decimal]$baseReturn = $config.R
            if ($baseReturn -eq 0d) { $baseReturn = $r }
            [decimal]$targetNet = $config.G / $baseReturn * $ebit * (1d-$nominalTax)
            [decimal]$steadyCapex = $da + $targetNet - $config.G*$newWC - $other
            [decimal]$fade = ($y + 1 - $preFade) / [decimal](10 - $preFade)
            $capex = $capex + $fade * ($steadyCapex - $capex)
        }
        [decimal]$openingDebt = $legacy + $newDebt + $fixedDebt
        [decimal]$interest = $legacy * $legacyRate + $newDebt * $config.Refinancing[$y] + $fixedDebt * $vendorLeaseInterest
        [decimal]$adjEbitda = $ebit + $da + $cost.SBC + $cost.Transition + $deviceInterest
        [decimal]$pretaxIncome = $ebit - $interest
        [decimal]$deductibleInterest = [Math]::Min($interest, [Math]::Max(0d,($ebit+$da)*$interestDeductionLimit))
        [decimal]$taxableIncome = $ebit - $deductibleInterest
        [decimal]$tax = [Math]::Max(0d,$taxableIncome) * $nominalTax
        [decimal]$cashTax = [Math]::Max(0d, $taxableIncome * $cashTaxRates[$y] - $carryforwardCashUse[$y])
        [decimal]$taxTiming = $tax - $cashTax
        [decimal]$netIncome = $pretaxIncome - $tax - $coxPrefDividend - $parentPrefDividend
        [decimal]$netInvestment = $capex - $da + $wcInvest + $other - $taxTiming
        [decimal]$fcfeBeforeDebt = $netIncome - $netInvestment
        [decimal]$debtRoom = $config.DebtCeiling[$y] * $adjEbitda + $minimumCash - ($openingDebt - $fixedDebt)
        [decimal]$netBorrow = $L * $netInvestment
        if ($debtRoom -ge 0) {
            $netBorrow = [Math]::Min($netBorrow, $debtRoom)
        } else {
            [decimal]$affordablePaydown = [Math]::Min(-$debtRoom, [Math]::Max(0d,$fcfeBeforeDebt)*0.80d)
            $netBorrow = [Math]::Min($netBorrow, -$affordablePaydown)
        }
        if ($noBorrow) { $netBorrow = [Math]::Min($netBorrow,0d) }
        [decimal]$roll = [Math]::Min($legacy,[decimal]$maturities[$y])
        $legacy -= $roll
        $newDebt += $roll + $netBorrow
        if ($newDebt -lt 0) {
            $legacy += $newDebt
            $newDebt = 0d
        }
        [decimal]$debt = $legacy + $newDebt + $fixedDebt
        [decimal]$owner = $fcfeBeforeDebt + $netBorrow
        $factor *= 1d + $discount
        [decimal]$present = $owner / $factor
        $pv += $present
        $ppe += $capex - $depreciation
        $customer -= $amortization
        $otherAssets += $other
        $dtl += $taxTiming
        $wc = $newWC
        $trade = $newTrade
        $device = $newDevice
        [decimal]$netAssets = $minimumCash + $ppe + $customer + $fixedAssets + $otherAssets + $wc - $dtl
        $common += $netIncome - $owner
        [decimal]$check = $netAssets - $debt - $fixedFinance - $common
        if ([Math]::Abs($check) -gt 0.000001d) { throw "Unbalanced at period $($y+1): $check" }
        [decimal]$margin = $ebit / $rev
        [decimal]$marginBeforeDeviceInterest = ($ebit+$deviceInterest) / $rev
        [decimal]$growth = $rev / $prevRev - 1d
        $row = [pscustomobject]@{
            P=$y+1; Ending=$valuationDate.AddYears($y+1).ToString('yyyy-MM-dd')
            Product=$product; Revenue=$rev; Growth=$growth; Margin=$margin; AdjustedMargin=$marginBeforeDeviceInterest
            Programming=$cost.Program; Direct=$cost.Direct; Field=$cost.Field; Care=$cost.Care; Sales=$cost.Sales
            Overhead=$cost.Overhead; Transition=$cost.Transition; SBC=$cost.SBC; DeviceInterest=$deviceInterest
            EBIT=$ebit; EBITDA=$adjEbitda; DA=$da; Interest=$interest; Tax=$tax; CashTax=$cashTax; Timing=$taxTiming
            Pref=$coxPrefDividend+$parentPrefDividend; NI=$netIncome
            Capex=$capex; WCInvest=$wcInvest; Other=$other; NetInvest=$netInvestment; Borrow=$netBorrow; FCFE=$owner
            DF=1d/$factor; PV=$present; PPE=$ppe; CustomerAsset=$customer; Trade=$trade; Device=$device; WC=$wc
            OtherNet=$otherAssets; DTL=$dtl; NetAssets=$netAssets; Debt=$debt; LegacyDebt=$legacy; ReplacementDebt=$newDebt
            Common=$common; Error=$check
        }
        if ($y+1 -eq $preFade) {
            $anchor = @{
                Margin=$margin; Capex=$capex; DA=$da; Revenue=$rev
                Trade=$trade; Device=$device
            }
        }
        $row
        $prevRev = $rev; $priorProduct = $f.Product; $prior = $f
        $prevCapex = $config.Capex[$y]; $prevOther = $strategicSpend[$y]; $prevAmort = $amort[$y]
    }
    $final = $forecast[-1]
    [decimal]$g = $config.G
    [decimal]$capitalReturn = $config.R
    if ($capitalReturn -eq 0d) { $capitalReturn = $discount }
    [decimal]$revenue11 = $final.Revenue * (1d+$g)
    [decimal]$ebit11 = $revenue11 * $final.Margin
    [decimal]$interest11 = $legacy*$legacyRate + $newDebt*$config.Refinancing[9] + $fixedDebt*$vendorLeaseInterest
    [decimal]$da11 = $final.DA * (1d+$g)
    [decimal]$deductibleInterest11 = [Math]::Min($interest11, [Math]::Max(0d,($ebit11+$da11)*$interestDeductionLimit))
    [decimal]$normalizedTax11 = [Math]::Max(0d,$ebit11-$deductibleInterest11)*$nominalTax
    [decimal]$nopat11 = $ebit11 * (1d-$nominalTax)
    [decimal]$reinvest = $g / $capitalReturn
    [decimal]$net11 = $reinvest * $nopat11
    [decimal]$borrow11 = 0
    if (-not $noBorrow) { $borrow11 = $L * $net11 }
    [decimal]$beforeCoxNI11 = $ebit11 - $interest11 - $normalizedTax11 - $parentPrefDividend
    [decimal]$conversionShare = $coxConversionUnits / ($shares + $coxConversionUnits)
    [decimal]$conversionValue = $conversionShare * ($beforeCoxNI11 - $net11 + $borrow11) / ($discount-$g)
    [decimal]$coxCharge11 = $coxPrefDividend
    if ($conversionValue -gt [Math]::Max($coxPrefFace, $coxPrefDividend/($discount-$g))) {
        # Express terminal dilution as a cash-equivalent allocation to keep the common denominator fixed.
        $coxCharge11 = $conversionValue * ($discount-$g)
    }
    [decimal]$ni11 = $beforeCoxNI11 - $coxCharge11
    [decimal]$owner11 = $ni11 - $net11 + $borrow11
    [decimal]$tv = $owner11 / ($discount - $g)
    [decimal]$tvPV = $tv / $factor
    [decimal]$raw = ($pv + $tvPV + $excess) / $shares
    [decimal]$terminalCapex = $final.DA * (1d+$g) + $net11 - $final.WC*$g - $final.Other*(1d+$g)
    return [pscustomobject]@{
        Schedule=$forecast; PVPrior=$pv; PVTV=$tvPV; TV=$tv; R=$capitalReturn; G=$g; ShareReinvested=$reinvest
        Revenue11=$revenue11; EBIT11=$ebit11; Tax11=$normalizedTax11; Interest11=$interest11; NI11=$ni11; NOPAT11=$nopat11
        NetInvest11=$net11; Borrow11=$borrow11; Owner11=$owner11; CoxCharge11=$coxCharge11; ConversionValue=$conversionValue
        Capex11=$terminalCapex; Raw=$raw; Value=[Math]::Max(0d,$raw)
    }
}

$base = [ordered]@{}
$sensitivity = [ordered]@{}
[decimal]$totalWeight = 0
foreach ($weight in $weights.Values) { $totalWeight += $weight }
if ($totalWeight -ne 1d) { throw 'Outcome probabilities must sum to one.' }
[decimal]$combined = 0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base[$id] = Get-Dcf $case $r $false $false
    $minus = Get-Dcf $case ($r-$minimumRateSensitivity) $false $false
    $plus = Get-Dcf $case ($r+$minimumRateSensitivity) $false $false
    $zeroBorrow = Get-Dcf $case $r $true $false
    $noFade = Get-Dcf $case $r $false $true
    $sensitivity[$id] = [ordered]@{
        Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$zeroBorrow.Value; NoFade=$noFade.Value
        RawMinus=$minus.Raw; RawPlus=$plus.Raw; RawNoBorrow=$zeroBorrow.Raw; RawNoFade=$noFade.Raw
    }
    $combined += $weights[$id]*$base[$id].Value
}
$stress = $base.C.Schedule[$distressPeriod-1]
[decimal]$stressEBITDA = $stress.EBITDA * (1d-$distressEarningsHaircut)
[decimal]$stressMultiple = $distressHistoricEV / $distressHistoricEBITDA
[decimal]$stressEV = $stressEBITDA * $stressMultiple
[decimal]$stressRaw = $stressEV + $excess - $stress.Debt - $fixedFinance - $distressCosts
[decimal]$stressPV = $stressRaw * $stress.DF / $shares
[decimal]$stressValue = [Math]::Max(0d,$stressPV)
$combined += $weights.D * $stressValue
[decimal]$stressMinusFactor = 1
[decimal]$stressPlusFactor = 1
for ($i=0;$i -lt $distressPeriod;$i++) {
    $stressMinusFactor *= 1d+$r-$minimumRateSensitivity
    $stressPlusFactor *= 1d+$r+$minimumRateSensitivity
}

$result = [pscustomobject]@{
    Check=121d/$knownFactor; Rate=$r; Treasury=$treasury; ERP=$erp; Shares=$shares; L=$L; LDebt=$sepDebtForL; LIC=$sepIC
    HistoricIC24=$historicIC24; HistoricIC25=$historicIC25; HistoricROIC=$historicROIC; CurrentROIC=$pfROIC
    Excess=$excess; ExcessCash=$excessCash; TenderFace=$tenderFace; TenderCash=$tenderCost; RemovedCoupon=$tenderCoupon
    Q4Products=$q4Product; Q4Rev=$q4Revenue; Q4DA=$q4TangibleDA+$q4CustomerDA; Q4EBIT=$q4EBIT; Q4CashTax=$stubCashTax
    Q4FCFE=$q4PreDebtFCFE; StubCashEarned=$cashEarned; Draw=$stubDraw; Cash=$closingCash; StartDebt=$baseDebt
    CashInBS=$minimumCash; FranchisesAndGoodwill=$fixedAssets; FixedFinance=$fixedFinance
    StartPPE=$startPPE; StartCustomer=$startCustomer; StartTrade=$startTrade; StartDevice=$startDevice; StartWC=$startWC
    StartDTL=$startDTL; StartOther=$otherNetOperating; StartNetAssets=$startNetAssets; StartCommon=$startCommon
    Cases=$base; Sensitivities=$sensitivity; Weighted=$combined
    D=[ordered]@{ EBITDA=$stressEBITDA; Multiple=$stressMultiple; Enterprise=$stressEV
        Debt=$stress.Debt; FixedFinance=$fixedFinance; Costs=$distressCosts; RawTotal=$stressRaw; Raw=$stressPV; Value=$stressValue
        RawMinus=$stressRaw/$shares/$stressMinusFactor; RawPlus=$stressRaw/$shares/$stressPlusFactor }
}

if ($Json) {
    $result | ConvertTo-Json -Depth 12 -Compress
} else {
    $result | Select-Object -Property * -ExcludeProperty Cases,Sensitivities,D,Q4Products | Format-List
    foreach ($id in $base.Keys) {
        Write-Output "$id $($cases[$id].Name)"
        $base[$id] | Select-Object -Property * -ExcludeProperty Schedule | Format-List
        $base[$id].Schedule | Format-Table P,Revenue,EBIT,NI,DA,Capex,WCInvest,NetInvest,Borrow,FCFE,PV,NetAssets,Debt,Common -AutoSize
        $sensitivity[$id] | Format-Table
    }
    $result.D | Format-Table
}
