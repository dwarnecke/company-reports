param([switch]$Json)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/03-model-inputs.ps1"

# Scenario drivers come from the prior input manifest. No prior engine or schedules are read.
[decimal]$rate = $treasury + $erp
[decimal]$discountTest = 1
1..2 | ForEach-Object { $discountTest *= 1.10d }
if (121d / $discountTest -ne 100d) { throw 'Known present value failed.' }
if (($weights.Values | Measure-Object -Sum).Sum -ne 1) { throw 'Probability check failed.' }

# Correction inputs in USD millions. Cox is the quarter-end accrued distribution.
[decimal]$coxOctober = 48
[decimal]$parentOctober = 3.15
[decimal]$deviceRate = 0.0486
[decimal]$latestSOFR = 0.0398
[decimal]$revolverSpread = 0.0125
[decimal]$openingRevolverRate = $latestSOFR+$revolverSpread
$lastRevision = 9
[decimal[]]$calendarMaturities = @(2380,6516,7183,16588,9383,6537,6117,6001,3900,2441)
# Shift known December bullets beyond the November 30 cutoff. Quarterly interest uses opening principal.
[decimal]$decemberB4 = 1945d-16d*(20d/4d)
[decimal]$decemberB5 = 2456d-20d*(25d/4d)
[decimal[]]$moveDecember = @(0,0,0,$decemberB4,$decemberB5,0,0,0,1250,191)

# Face multiplied by its cash coupon. Residual bank debt uses opening SOFR plus the stated or blended spread.
[decimal]$genericBankRate = $latestSOFR+0.0175d
[decimal]$bankB4Rate = $latestSOFR+0.02d
[decimal]$bankB5Rate = $latestSOFR+0.0225d
[decimal[]]$decemberCoupon = @(0d,0d,0d,($decemberB4*$bankB4Rate),($decemberB5*$bankB5Rate),0d,0d,0d,(1250d*0.0585d),(191d*0.0645d))

function Sum-Decimal($items) {
    [decimal]$total = 0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}
function Discount-Factor([decimal]$discount, [int]$periods) {
    [decimal]$compound = 1
    for ($p=1; $p -le $periods; $p++) { $compound *= 1d + $discount }
    1d / $compound
}
function Blend([decimal]$last, [decimal]$current) { ($last+11d*$current)/12d }

[decimal]$nonMarketDebt = $sep.VendorDebt + $financeLeaseCurrent + $financeLeaseLong
[decimal]$lDebt = $sep.BookDebt + $nonMarketDebt + $sep.Swap + $sep.ParentPrefBook
[decimal]$lCapital = $lDebt+$sep.Equity+$sep.AccruedInterest-$standaloneInvestments-($sep.Cash-$minimumCash)
[decimal]$leverageShare = $lDebt/$lCapital
[decimal]$annualCox = $coxPrefFace*$coxPrefCoupon
[decimal]$annualParent = $parentPrefFace*$parentPrefCoupon
[decimal]$constantClaims = $coxPrefFace+$parentPrefFace+$sep.AccruedInterest+$sep.Swap
[decimal]$goodwillFranchises = $sep.Franchises+$sep.Goodwill
[decimal]$tenderCash = $tenderCostAllowance+(Sum-Decimal ($tender | ForEach-Object { $_.Face*$_.Price/1000d }))
[decimal]$oldDebt = $sep.FaceDebt-(Sum-Decimal ($tender | ForEach-Object { $_.Face }))
[decimal]$oldCoupon = ($sep.FaceDebt*$legacyWeightedInterest-(Sum-Decimal ($tender | ForEach-Object { $_.Face*$_.Coupon })))/$oldDebt
[decimal[]]$calendarCoupons = @(
    (1000d*0.05125d+1000d*0.035d+227d*$openingRevolverRate+153d*$genericBankRate),
    (2500d*0.05d+1000d*0.0375d+1250d*0.042d+82d*0.0695d+192d*0.068d+850d*0.0545d+227d*$openingRevolverRate+415d*$genericBankRate),
    (1500d*0.05375d+1500d*0.06375d+1153d*0.0225d+1250d*0.0505d+1500d*0.061d+227d*$openingRevolverRate+53d*$genericBankRate),
    (3050d*0.0475d+2750d*0.045d+750d*0.018d+7434d*$openingRevolverRate+$decemberB4*$bankB4Rate+739d*$bankB5Rate),
    (2975d*0.0425d+1100d*0.07375d+1329d*0.028d+829d*$oldCoupon+800d*0.026d+2350d*$bankB5Rate),
    (1194d*0.0475d+2747d*0.045d+846d*0.023d+1750d*0.0605d),
    (1750d*0.07d+1567d*0.045d+1000d*0.044d+1000d*0.08375d+800d*0.057d),
    (1851d*0.0425d+900d*0.0665d+1000d*0.066d+1500d*0.0655d+750d*0.0545d),
    (2000d*0.06384d+1250d*0.0585d+650d*0.048d),
    (1250d*0.07375d+1000d*0.0695d+191d*0.0645d)
)
[decimal[]]$referenceVolumes = for ($i=0; $i -lt 4; $i++) { ($q2Units[$i]+$q3Units[$i])/2d }
[decimal[]]$startingPrices = for ($i=0; $i -lt 4; $i++) { $q3Product[$i]/(3d*$referenceVolumes[$i])*$q4PriceAdj[$i] }
[decimal[]]$decemberProducts = @(
    for ($i=0; $i -lt 4; $i++) { 3d*$startingPrices[$i]*($q3Units[$i]+$decUnits[$i])/2d }
    $q4B2BOther
)
[decimal]$decemberRevenue = Sum-Decimal $decemberProducts
[decimal]$decemberEBIT = $decemberRevenue-(Sum-Decimal $q4Costs)-$q4TangibleDA-$q4CustomerDA-$sep.EIPFunding*$deviceRate/4d
[decimal]$decemberInterest = ($sep.FaceDebt*$legacyWeightedInterest+$nonMarketDebt*$vendorLeaseInterest)/4d
[decimal]$decemberTax = ($decemberEBIT-$decemberInterest)*$nominalTax
[decimal]$cashBeforePref = ($decemberEBIT-$decemberInterest-$stubCashTax+$q4TangibleDA+$q4CustomerDA-$q4Capex-$stubNetWorkingInvestment-$stubStrategicSpend)*2d/3d
[decimal]$tradeSep = $sep.AR-$sep.EIPCurrent+$sep.Prepaids-$sep.Restricted-($sep.CurrentAccruals-$sep.VendorDebt-$sep.CapexPayables-$sep.AccruedInterest-$financeLeaseCurrent)
[decimal]$deviceSep = $sep.EIPCurrent+$sep.EIPLong+$sep.Restricted-$sep.EIPFunding
[decimal]$openingTrade = $tradeSep+$stubNetWorkingInvestment*2d/3d-80d
[decimal]$openingDevice = $deviceSep+80d
[decimal]$openingPPE = $sep.PPE+($q4Capex-$q4TangibleDA)*2d/3d
[decimal]$openingCustomer = $sep.Customers-$q4CustomerDA*2d/3d
[decimal]$openingDTL = $sep.DeferredTax+($decemberTax-$stubCashTax)*2d/3d
[decimal]$openingOther = $sep.OtherAssets-$sep.EIPLong-$standaloneInvestments-($sep.OtherLiabilities-$sep.Swap-$sep.ParentPrefBook-$financeLeaseLong)-$sep.CapexPayables+$stubStrategicSpend*2d/3d
if ([Math]::Abs($lCapital-($minimumCash+$sep.PPE+$sep.Customers+$goodwillFranchises+$tradeSep+$deviceSep+$openingOther-$stubStrategicSpend*2d/3d-$sep.DeferredTax)) -gt 0.000001d) {
    throw 'September recast does not reconcile.'
}

function Get-FiscalRows($case) {
    [decimal[]]$volume = $decUnits.Clone()
    [decimal[]]$price = $startingPrices.Clone()
    [decimal[]]$rest = @(($q3Product[4]*4d),($q3Product[5]*4d),($q3Product[6]*4d),$baselineAds,($q3Product[8]*4d*(1d-$equipmentRevenueShare)))
    [decimal]$programIndex = 1
    [decimal[]]$directIndex = @(1d,1d,1d)
    [decimal[]]$sharedIndex = @(1d,1d,1d,1d)
    for ($p=0; $p -lt 10; $p++) {
        [decimal[]]$vg = @($case.InternetVol[$p],$case.MobileVol[$p],$case.VideoVol[$p],$case.VoiceVol[$p])
        [decimal[]]$pg = @($case.InternetPrice[$p],$case.MobilePrice[$p],$case.VideoPrice[$p],200d)
        [decimal[]]$average = @(0d,0d,0d,0d)
        [decimal[]]$sales = @(0d,0d,0d,0d,0d,0d,0d,0d,0d)
        for ($i=0; $i -lt 4; $i++) {
            $end = $volume[$i]*(1d+$vg[$i]/10000d)
            $average[$i] = ($volume[$i]+$end)/2d
            $volume[$i] = $end
            $price[$i] *= 1d+$pg[$i]/10000d
            $sales[$i] = 12d*$average[$i]*$price[$i]
        }
        [decimal[]]$businessGrowth = @(($case.SmallGrowth[$p]/10000d),($case.BusinessGrowth[$p]/10000d),(($case.BusinessGrowth[$p]-40d)/10000d),$adsCoreGrowth,$otherCoreGrowth)
        for ($i=0; $i -lt 5; $i++) { $rest[$i] *= 1d+$businessGrowth[$i] }
        $sales[4],$sales[5],$sales[6] = $rest[0],$rest[1],$rest[2]
        $sales[7] = $rest[3]+$electionIncrement[$p]
        $sales[8] = $rest[4]+$q3Product[8]*4d*$equipmentRevenueShare*[Math]::Min($average[1]/$referenceVolumes[1],1.85d)-$ruralSubsidyRunoff[$p]
        [decimal]$salesTotal = Sum-Decimal $sales
        [decimal[]]$unitScale = for ($i=0; $i -lt 3; $i++) { $average[$i]/$referenceVolumes[$i] }
        $programIndex *= 1d+$case.ProgramInfl
        $directIndex[0] *= 1.018d
        $directIndex[1] *= 1d+$case.MobileUnitCost[$p]/10000d
        $directIndex[2] *= 1.015d
        [decimal]$direct = $directCostBase[3]*($sales[7]+$sales[8])/(4d*($q3Product[7]+$q3Product[8]))
        for ($i=0; $i -lt 3; $i++) { $direct += $directCostBase[$i]*$directIndex[$i]*$unitScale[$i] }
        [decimal[]]$shared = for ($i=0; $i -lt 4; $i++) {
            $sharedIndex[$i] *= 1d+$sharedCostEscalators[$i]
            $sharedCostBase[$i]*$sharedIndex[$i]*(1d+$volumeShareOfSharedCosts[$i]*($unitScale[0]-1d))
        }
        [pscustomobject]@{
            Sales=$sales; Lines=$volume[1]
            Costs=@(($programCostBase*$programIndex*$unitScale[2]),$direct,$shared[0],$shared[1],($shared[2]+$case.Defense[$p]),($shared[3]-$case.Savings[$p]),$case.Transition[$p],($salesTotal*$sbcRates[$p]))
        }
    }
}

function Get-Taxable([decimal]$ebit,[decimal]$da,[decimal]$interest,[decimal]$deviceInterest,[bool]$fix) {
    [decimal]$interestInOperations = 0
    if ($fix) { $interestInOperations = $deviceInterest }
    [decimal]$ati = $ebit+$da+$interestInOperations
    $ebit+$interestInOperations-[Math]::Min($interest+$interestInOperations,[Math]::Max(0d,$interestDeductionLimit*$ati))
}

function Get-Outcome($id,[decimal]$discount,[int]$revision,[bool]$zeroDraw,[bool]$frozen) {
    $case = $cases[$id]
    $calendar = @(Get-FiscalRows $case)
    [decimal]$stubCash = $cashBeforePref-($annualCox+$annualParent)/6d
    if ($revision -ge 1) { $stubCash = $cashBeforePref-$coxOctober-$parentOctober }
    [decimal]$revolver = [Math]::Max(0d,$tenderCash+$minimumCash-$sep.Cash-$stubCash)
    [decimal]$marketDebt = $oldDebt
    [decimal]$marketCouponBill = $oldDebt*$oldCoupon
    [decimal]$replacements = $revolver
    [decimal]$couponBill = $revolver*$openingRevolverRate
    [decimal]$cashExcess = $standaloneInvestments+[Math]::Max(0d,$sep.Cash+$stubCash+$revolver-$tenderCash-$minimumCash)
    [decimal]$ppe = $openingPPE
    [decimal]$customer = $openingCustomer
    [decimal]$dtl = $openingDTL
    [decimal]$trade = $openingTrade
    [decimal]$device = $openingDevice
    [decimal]$otherAsset = $openingOther
    [decimal]$common = $minimumCash+$ppe+$customer+$goodwillFranchises+$trade+$device+$otherAsset-$dtl-$oldDebt-$revolver-$nonMarketDebt-$constantClaims
    [decimal[]]$lastSales = $decemberProducts | ForEach-Object { 4d*$_ }
    [decimal[]]$lastCosts = $q4Costs | ForEach-Object { 4d*$_ }
    [decimal]$lastCapex = 4d*$q4Capex
    [decimal]$lastSpend = 4d*$stubStrategicSpend
    [decimal]$lastAmort = 4d*$q4CustomerDA
    [decimal]$lastLines = $decUnits[1]
    [decimal]$lastRevenue = 16744d/3d+49720d+$decemberRevenue*2d/3d
    [decimal]$openingLines = $q3Units[1]+($decUnits[1]-$q3Units[1])*2d/3d
    $anchor = $null
    $rows = @(for ($p=0; $p -lt 10; $p++) {
        $fiscal = $calendar[$p]
        [decimal[]]$sales = for ($i=0; $i -lt 9; $i++) { Blend $lastSales[$i] $fiscal.Sales[$i] }
        [decimal[]]$costs = for ($i=0; $i -lt 8; $i++) { Blend $lastCosts[$i] $fiscal.Costs[$i] }
        [decimal]$revenue = Sum-Decimal $sales
        [decimal]$programSpend = Blend $lastSpend $strategicSpend[$p]
        [decimal]$capex = Blend $lastCapex $case.Capex[$p]
        [decimal]$amortization = [Math]::Min($customer,(Blend $lastAmort $amort[$p]))
        [decimal]$dep = $ppe*$ppeDepRate
        [decimal]$da = $dep+$amortization
        [decimal]$deviceCost = $sep.EIPFunding*$deviceRate*$device/$openingDevice
        [decimal]$ebit = $revenue-(Sum-Decimal $costs)-$da-$deviceCost
        [decimal]$newTrade = $openingTrade+$tradeWCShare*($revenue-4d*$decemberRevenue)
        [decimal]$newDevice = $openingDevice*(Blend $lastLines $fiscal.Lines)/$openingLines
        if ($p -ge $preFade) {
            if ($frozen) {
                $capex = $anchor.Capex/$anchor.Revenue*$revenue
                $da = $anchor.DA/$anchor.Revenue*$revenue
                $dep = $da-$amortization
                $ebit = $anchor.EBIT/$anchor.Revenue*$revenue
                $newTrade = $anchor.Trade/$anchor.Revenue*$revenue
                $newDevice = $anchor.Device/$anchor.Revenue*$revenue
            } else {
                [decimal]$backTo = $case.R
                if ($backTo -eq 0d) {
                    $backTo = $rate
                    if ($revision -ge 8) { $backTo = $discount }
                }
                [decimal]$target = $da+$case.G/$backTo*$ebit*(1d-$nominalTax)-$case.G*($newTrade+$newDevice)-$programSpend
                [decimal]$shareFaded = ($p+1-$preFade)/[decimal](10-$preFade)
                $capex = (1d-$shareFaded)*$capex+$shareFaded*$target
            }
        }
        [decimal]$wcInvestment = ($newTrade-$trade)+($newDevice-$device)
        [decimal]$openingDebt = $marketDebt+$replacements+$nonMarketDebt
        [decimal]$currentCoupon = $case.Refinancing[$p]
        [decimal]$replacementInterest = $replacements*$currentCoupon
        if ($revision -eq 2 -and $p -eq 0) { $replacementInterest = $revolver*$stubRevolverCoupon }
        if ($revision -eq 3 -and $p -eq 0) { $replacementInterest = $revolver*$openingRevolverRate }
        if ($revision -ge 4) { $replacementInterest = $couponBill }
        [decimal]$legacyInterest = $marketDebt*$oldCoupon
        if ($revision -ge 9) { $legacyInterest = $marketCouponBill }
        [decimal]$interest = $legacyInterest+$replacementInterest+$nonMarketDebt*$vendorLeaseInterest
        [decimal]$taxable = Get-Taxable $ebit $da $interest $deviceCost ($revision -ge 5)
        [decimal]$tax = [Math]::Max(0d,$taxable)*$nominalTax
        [decimal]$paid = [Math]::Max(0d,$taxable*$cashTaxRates[$p]-$carryforwardCashUse[$p])
        [decimal]$timing = $tax-$paid
        [decimal]$ni = $ebit-$interest-$tax-$annualCox-$annualParent
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$programSpend-$timing
        [decimal]$unfunded = $ni-$netInvestment
        [decimal]$ebitda = $ebit+$da+$costs[6]+$costs[7]+$deviceCost
        [decimal]$headroom = $case.DebtCeiling[$p]*$ebitda+$minimumCash-$openingDebt+$nonMarketDebt
        [decimal]$fundingLimit = $headroom
        if ($headroom -lt 0d) { $fundingLimit = -[Math]::Min(-$headroom,0.80d*[Math]::Max(0d,$unfunded)) }
        [decimal]$draw = [Math]::Min($leverageShare*$netInvestment,$fundingLimit)
        if ($zeroDraw) { $draw = [Math]::Min(0d,$draw) }
        [decimal]$maturity = $calendarMaturities[$p]
        if ($revision -ge 7) {
            $maturity -= $moveDecember[$p]
            if ($p -gt 0) { $maturity += $moveDecember[$p-1] }
        }
        [decimal]$roll = [Math]::Min($marketDebt,$maturity)
        if ($revision -ge 9) {
            [decimal]$maturityCoupon = $calendarCoupons[$p]-$decemberCoupon[$p]
            if ($p -gt 0) { $maturityCoupon += $decemberCoupon[$p-1] }
            $marketCouponBill -= $maturityCoupon*$roll/$maturity
        }
        $marketDebt -= $roll
        [decimal]$issuance = $roll+[Math]::Max(0d,$draw)
        [decimal]$repay = -[Math]::Min(0d,$draw)
        [decimal]$stubRetired = 0
        if ($p -eq 0 -and $revision -ge 4) {
            $stubRetired = [Math]::Min($revolver,$repay)
            $replacements -= $stubRetired
            $couponBill -= $stubRetired*$openingRevolverRate
        }
        $replacements += $issuance
        $couponBill += $currentCoupon*$issuance
        $repay -= $stubRetired
        if ($replacements -gt 0d) {
            $couponBill *= 1d-[Math]::Min($repay,$replacements)/$replacements
        }
        $replacements -= $repay
        if ($replacements -lt 0d) {
            if ($marketDebt -gt 0d) { $marketCouponBill *= ($marketDebt+$replacements)/$marketDebt }
            $marketDebt += $replacements
            $replacements = 0d
        }
        [decimal]$debt = $marketDebt+$replacements+$nonMarketDebt
        [decimal]$owner = $unfunded+$draw
        [decimal]$factor = Discount-Factor $discount ($p+1)
        $ppe += $capex-$dep
        $customer -= $amortization
        $otherAsset += $programSpend
        $trade = $newTrade
        $device = $newDevice
        $dtl += $timing
        $common += $ni-$owner
        [decimal]$assets = $minimumCash+$ppe+$customer+$goodwillFranchises+$trade+$device+$otherAsset-$dtl
        [decimal]$bsError = $assets-$debt-$constantClaims-$common
        if ([Math]::Abs($bsError) -gt 0.000001d) { throw "Balance sheet fails in $id period $($p+1): $bsError" }
        if ([Math]::Abs($debt-$openingDebt-$draw) -gt 0.000001d) { throw 'Debt roll fails.' }
        $row = [pscustomobject]@{
            P=$p+1; Date=$valuationDate.AddYears($p+1).ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$revenue/$lastRevenue-1d
            Sales=$sales; Costs=$costs; EBIT=$ebit; DA=$da; EBITDA=$ebitda; Interest=$interest; DeviceInterest=$deviceCost; Tax=$tax; CashTax=$paid
            NI=$ni; Capex=$capex; Trade=$trade; Device=$device; WC=$trade+$device; WCInvestment=$wcInvestment; Other=$programSpend
            NetInvestment=$netInvestment; Borrowing=$draw; FCFE=$owner; Discount=$factor; PV=$owner*$factor; Debt=$debt; Assets=$assets
            PPE=$ppe; Customer=$customer; DTL=$dtl; OtherAsset=$otherAsset; Common=$common; Error=$bsError; Refinance=$roll; Headroom=$headroom
        }
        if ($p+1 -eq $preFade) { $anchor = $row }
        $row
        $lastSales=$fiscal.Sales; $lastCosts=$fiscal.Costs; $lastLines=$fiscal.Lines; $lastRevenue=$revenue
        $lastCapex=$case.Capex[$p]; $lastSpend=$strategicSpend[$p]; $lastAmort=$amort[$p]
    })
    $end = $rows[-1]
    [decimal]$g = $case.G
    [decimal]$Rnew = $case.R
    if ($Rnew -eq 0d) { $Rnew = $discount }
    [decimal]$ebit11 = $end.EBIT*(1d+$g)
    [decimal]$da11 = $end.DA*(1d+$g)
    [decimal]$replacement11 = $replacements*$case.Refinancing[9]
    if ($revision -ge 4) { $replacement11 = $couponBill }
    [decimal]$legacy11 = $marketDebt*$oldCoupon
    if ($revision -ge 9) { $legacy11 = $marketCouponBill }
    [decimal]$interest11 = $legacy11+$replacement11+$nonMarketDebt*$vendorLeaseInterest
    [decimal]$taxable11 = Get-Taxable $ebit11 $da11 $interest11 ($end.DeviceInterest*(1d+$g)) ($revision -ge 5)
    [decimal]$nopat11 = $ebit11*(1d-$nominalTax)
    [decimal]$investment11 = $g/$Rnew*$nopat11
    if ($discount -le $g -or [Math]::Abs($investment11*$Rnew-$g*$nopat11) -gt 0.000001d) { throw 'Terminal return check failed.' }
    [decimal]$draw11 = $leverageShare*$investment11
    [decimal]$headroom11 = $case.DebtCeiling[9]*$end.EBITDA*(1d+$g)+$minimumCash-$end.Debt+$nonMarketDebt
    if ($zeroDraw) { $draw11 = 0d }
    if ($revision -ge 6 -and $id -eq 'C' -and $headroom11 -lt 0d) { $draw11 = 0d }
    [decimal]$preCox = $ebit11-$interest11-[Math]::Max(0d,$taxable11)*$nominalTax-$annualParent
    [decimal]$converted = $coxConversionUnits/($shares+$coxConversionUnits)*($preCox-$investment11+$draw11)
    [decimal]$prefCost = $annualCox
    if ($converted/($discount-$g) -gt [Math]::Max($coxPrefFace,$annualCox/($discount-$g))) { $prefCost = $converted }
    [decimal]$fcfe11 = $preCox-$prefCost-$investment11+$draw11
    [decimal]$terminal = $fcfe11/($discount-$g)
    [decimal]$pvFlows = Sum-Decimal $rows.PV
    [decimal]$presentTerminal = $terminal*$end.Discount
    [decimal]$raw = ($pvFlows+$presentTerminal+$cashExcess)/$shares
    [pscustomobject]@{
        Rows=$rows; OpeningRevolver=$revolver; StubCash=$stubCash; OpeningDebt=$oldDebt+$revolver+$nonMarketDebt
        Excess=$cashExcess; FutureValue=$terminal; PVTerminal=$presentTerminal; PVFlows=$pvFlows; Raw=$raw; Value=[Math]::Max(0d,$raw)
        NOPAT11=$nopat11; R=$Rnew; G=$g; EBIT11=$ebit11; Interest11=$interest11; Tax11=[Math]::Max(0d,$taxable11)*$nominalTax
        NI11=$preCox-$prefCost; Pref11=$prefCost; NetInvestment11=$investment11; Borrowing11=$draw11; FCFE11=$fcfe11; Headroom11=$headroom11
        Capex11=$da11+$investment11-$end.WC*$g-$end.Other*(1d+$g)
    }
}

function Get-Recovery($caseC,[decimal]$discount) {
    $row = $caseC.Rows[$distressPeriod-1]
    [decimal]$ebitda = $row.EBITDA*(1d-$distressEarningsHaircut)
    [decimal]$enterprise = $ebitda*$distressHistoricEV/$distressHistoricEBITDA
    [decimal]$residual = $enterprise+$caseC.Excess-$row.Debt-$constantClaims-$distressCosts
    [decimal]$perShare = $residual*(Discount-Factor $discount $distressPeriod)/$shares
    [pscustomobject]@{Raw=$perShare; Value=[Math]::Max(0d,$perShare); EBITDA=$ebitda; Enterprise=$enterprise; Debt=$row.Debt; RawTotal=$residual}
}

$stages = @(for ($revision=0; $revision -le $lastRevision; $revision++) {
    $outcomes = [ordered]@{}
    foreach ($id in $cases.Keys) { $outcomes[$id] = Get-Outcome $id $rate $revision $false $false }
    $outcomes.D = Get-Recovery $outcomes.C $rate
    [decimal]$weighted = Sum-Decimal @(foreach ($id in $weights.Keys) { $weights[$id]*$outcomes[$id].Value })
    [pscustomobject]@{Revision=$revision; Results=$outcomes; Weighted=$weighted}
})
function Get-Sensitivity([int]$revision) {
    $scenarios = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $scenarios[$id] = [ordered]@{
            Minus=Get-Outcome $id ($rate-$minimumRateSensitivity) $revision $false $false
            Plus=Get-Outcome $id ($rate+$minimumRateSensitivity) $revision $false $false
            NoBorrow=Get-Outcome $id $rate $revision $true $false
            PreFade=Get-Outcome $id $rate $revision $false $true
        }
    }
    $scenarios.D = [ordered]@{
        Minus=Get-Recovery $scenarios.C.Minus ($rate-$minimumRateSensitivity)
        Plus=Get-Recovery $scenarios.C.Plus ($rate+$minimumRateSensitivity)
        NoBorrow=Get-Recovery $scenarios.C.NoBorrow $rate
        PreFade=Get-Recovery $scenarios.C.PreFade $rate
    }
    $scenarios
}
$originalSensitivity = Get-Sensitivity 0
$sensitivity = Get-Sensitivity $lastRevision
$result = [pscustomobject]@{
    KnownPV=121d/$discountTest; Rate=$rate; LeveredShare=$leverageShare; LCapital=$lCapital; LDebt=$lDebt
    Q4Sales=$decemberProducts; Q4Revenue=$decemberRevenue; Q4EBIT=$decemberEBIT; TenderCash=$tenderCash
    Stages=$stages; Sensitivity=$sensitivity; OriginalSensitivity=$originalSensitivity
}
if ($Json) {
    $result | ConvertTo-Json -Depth 14 -Compress
} else {
    $result | Format-List KnownPV,Rate,LeveredShare,LCapital,LDebt,Q4Sales,Q4Revenue,Q4EBIT,TenderCash
    foreach ($stage in $stages) {
        "Revision $($stage.Revision), weighted $($stage.Weighted)"
        foreach ($id in $weights.Keys) { "$id : $($stage.Results[$id].Value), raw $($stage.Results[$id].Raw)" }
    }
    foreach ($id in $cases.Keys) {
        "Corrected $id"
        $stages[-1].Results[$id].Rows | Format-Table P,Revenue,EBIT,DA,NI,Capex,WCInvestment,Borrowing,FCFE,PV,Assets,Debt,Common,Error
        foreach ($name in $sensitivity[$id].Keys) { "$name : $($sensitivity[$id][$name].Value), raw $($sensitivity[$id][$name].Raw)" }
    }
}
