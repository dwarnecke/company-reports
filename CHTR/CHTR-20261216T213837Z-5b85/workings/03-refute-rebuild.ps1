param(
    [ValidateSet('Published','TerminalRule','PreferredTerms','LeaseBasis','ReturnHurdle','MaturityBasis','RateUpdate','CoxClaim','Corrected')][string]$Through = 'Corrected',
    [switch]$Export,
    [switch]$AllStages
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '03-refute-driver-inputs.ps1')

# September 10-Q balance sheet, debt note, August pro forma exhibit, Q3 earnings exhibit,
# December Treasury and NYU data, and the research's sourced ownership bridge.
$asOf = [datetime]'2026-12-16'
$rf = [decimal]'0.0484'
$erp = [decimal]'0.0462'
$rate = $rf+$erp
$growth = [decimal]'0.0225'
$tax = [decimal]'0.245'
$publicCommon = [decimal]114454220
$anUnits = [decimal]15511283
$coxUnits = [decimal]33586045
$planDilution = [decimal]1217542
$shares = ($publicCommon+$anUnits+$coxUnits+$planDilution)/1000000
$ordinaryFace = [decimal]'108.574'
$ordinaryBook = [decimal]'107.052'
$vendor = [decimal]'1.180'
$lease = [decimal]'0.737'
$leaseJune = [decimal]'0.717'
$equityBook = [decimal]'29.820'
$parentPreferred = [decimal]'0.159'
$parentDividend = [decimal]'0.011'
$parentIssueShares = [decimal]'7.183812'
$parentLegalDividend = $parentIssueShares*[decimal]'0.43750001'*4/1000
$parentLiquidation = $parentIssueShares*25/1000
$coxPreferred = [decimal]6
$coxDividend = $coxPreferred*[decimal]'0.06875'
$fy27RuralReduction = [decimal]'.77'
$fy27UpgradeReduction = [decimal]'.60'
$minimumCash = [decimal]'0.573'
$excessAssets = [decimal]0
$principal = $ordinaryFace+$vendor+$lease
$bookFunding = $ordinaryBook+$vendor+$lease
$leverageShare = $bookFunding/($bookFunding+$equityBook+$parentPreferred)
$initialRate = ($ordinaryFace*[decimal]'.053'+$vendor*[decimal]'.058'+$lease*[decimal]'.061')/$principal
$fixedNoncash = [decimal]'67.915'+[decimal]'29.748'
$priorSales = [decimal]'67.359'+[decimal]'49.720'-[decimal]'50.615'
$oldReceivables = [decimal]'2.700'-[decimal]'1.696'
$groupWeight = [ordered]@{ A=[decimal]'.20'; B=[decimal]'.50'; C=[decimal]'.25'; D=[decimal]'.05' }
$names = @{ A='Bundle Recovery'; B='Footprint Stabilization'; C='Access Displacement'; D='Refinancing Failure' }
$maturities = @(2.305,6.516,7.183,16.588,5.5,5.0,6.0,5.0,5.0,5.0)
# Replace the all-debt average when retiring the disclosed four legacy maturity buckets.
$fixedPrincipalMaturing = @(2.000,5.874,6.903,6.550)
$floatPrincipalMaturing = @(.305,.642,.280,10.038)
$fixedMaturityRates = @(.0431,.0477,.0517,.0431)
$floatMaturityRates = @(.0618,.0630,.0618,.0619)
$knownMaturityInterest = @()
for ($i=0; $i -lt 4; $i++) {
    if (([decimal]$fixedPrincipalMaturing[$i]+[decimal]$floatPrincipalMaturing[$i]) -ne [decimal]$maturities[$i]) { throw 'Maturities from Item 3 did not add up.' }
    $knownMaturityInterest += ([decimal]$fixedPrincipalMaturing[$i]*[decimal]$fixedMaturityRates[$i]+[decimal]$floatPrincipalMaturing[$i]*[decimal]$floatMaturityRates[$i])
}
# Issuer Q3 Debt Schedules, pp. 1–5, in millions of face amount and percent.
# Item 3 assigns $2.350bn of floating debt to 'thereafter'; the only loan due
# after 2030 is B-5 in 2031. Use Item 3's 7.02% for that floating bucket.
$longNotes = [ordered]@{
    '2031'=@(@(2975,4.250),@(1100,7.375),@(1329,2.800),@(800,2.600),@(829,5.750),@(2350,7.020))
    '2032'=@(@(1194,4.750),@(2747,4.500),@(846,2.300),@(1750,6.050))
    '2033'=@(@(1750,7.000),@(1567,4.500),@(1000,4.400),@(800,5.700),@(1000,8.375))
    '2034'=@(@(1851,4.250),@(900,6.650),@(1000,6.600),@(1500,6.550),@(750,5.450))
    '2035'=@(@(2000,6.384),@(1250,5.850),@(650,4.800))
    '2036'=@(@(1250,7.375),@(1000,6.950),@(191,6.450))
}
$filingMaturities = @($maturities[0..3] | ForEach-Object { [decimal]$_ })
foreach ($year in $longNotes.Keys) {
    $par = [decimal]0
    $couponDollars = [decimal]0
    foreach ($note in $longNotes[$year]) {
        $par += [decimal]$note[0]/1000
        $couponDollars += [decimal]$note[0]*[decimal]$note[1]/100000
    }
    $filingMaturities += $par
    $knownMaturityInterest += $couponDollars
}
$polAds = @(-.12,.15,-.12,.30,-.12,.14,-.12,.29,0,0)
$cashTiming = @(.53,.46,.34,.24,.13,.07,.03,0,0,0)
$carryUse = @(.12,.085,.05,.025,0,0,0,0,0,0)
$transition = @(.35,.20,.05,0,0,0,0,0,0,0)
$capPayables = @(-.15,-.08,-.04,0,0,0,0,0,0,0)
$salesLines = 'Internet','Mobile','Video','Voice','SMB','Enterprise','Ads','Devices','OtherFees'
$cashCostLines = 'Programming','MobileNetwork','DeviceCost','OtherDirect','Field','Care','Sales','Overhead','SBC','Transition'
$spendLines = 'CPE','Scalable','Upgrade','Support','Rural','Extension'

function Sum-Selected($Map,[string[]]$Keys) {
    $sum = [decimal]0
    foreach ($key in $Keys) { $sum += [decimal]$Map[$key] }
    return $sum
}
function Spread-Anchors($Raw) {
    $points = @(1,3,5,8,10)
    $schedule = @([decimal]$Raw[0])
    for ($p=1; $p -lt $points.Count; $p++) {
        $distance = $points[$p]-$points[$p-1]
        $delta = ([decimal]$Raw[$p]-[decimal]$Raw[$p-1])/$distance
        for ($step=1; $step -le $distance; $step++) { $schedule += [decimal]$Raw[$p-1]+$delta*$step }
    }
    return $schedule
}
function Get-CashAndEarnings($Lines,[decimal]$CostOfDebt,[decimal]$PreferredPayment) {
    $sales = Sum-Selected $Lines $salesLines
    $cashCost = (Sum-Selected $Lines $cashCostLines)-[decimal]$Lines.Savings
    $noncash = [decimal]$Lines.PlantDA+[decimal]$Lines.RelationshipDA
    $ebit = $sales-$cashCost-$noncash
    $beforeTax = $ebit-$CostOfDebt-[decimal]$Lines.OtherExpense
    $bookCharge = [math]::Max([decimal]0,$beforeTax*$tax)
    $timing = [math]::Min($bookCharge,[decimal]$Lines.DeferredShield+[decimal]$Lines.CarryUse)
    return @{ Sales=$sales; Ebit=$ebit; DA=$noncash; Taxes=$bookCharge; Timing=$timing; CommonIncome=$beforeTax-$bookCharge-$PreferredPayment; Capex=(Sum-Selected $Lines $spendLines) }
}
function Get-Funding([string]$Stage) {
    $usedLease = $lease
    if ($Stage -in 'LeaseBasis','ReturnHurdle','MaturityBasis','RateUpdate','CoxClaim','Corrected') { $usedLease = $leaseJune }
    $preferredCost = $parentDividend
    if ($Stage -notin 'Published','TerminalRule') { $preferredCost = $parentLegalDividend }
    $debtAtQuarter = $ordinaryFace+$vendor+$usedLease
    $interestAtQuarter = $ordinaryFace*[decimal]'.053'+$vendor*[decimal]'.058'+$usedLease*[decimal]'.061'
    $bookDebtUsed = $ordinaryBook+$vendor+$usedLease
    return @{ Lease=$usedLease; Debt=$debtAtQuarter; Interest=$interestAtQuarter; ParentService=$preferredCost; Share=$bookDebtUsed/($bookDebtUsed+$equityBook+$parentPreferred) }
}
function Get-Opening($Funding) {
    $q = Get-CashAndEarnings $q4 (($Funding.Interest+$Funding.ParentService)/4) ($coxDividend/4)
    $q4AllCash = $q.CommonIncome+$q.DA-$q.Capex-[decimal]$q4.WorkingInvestment+[decimal]$q4.VendorAccrualChange-[decimal]$q4.ContractInvestment+[decimal]$q4.Grants+$q.Timing
    $prorate = [decimal]($asOf-[datetime]'2026-09-30').Days / ([datetime]'2026-12-31'-[datetime]'2026-09-30').Days
    $wc = [decimal]'4.245'-[decimal]'12.009'+([decimal]$q4.WorkingInvestment-[decimal]$q4.VendorAccrualChange)*$prorate
    $other = [decimal]'4.407'-([decimal]'6.434'-$parentPreferred-$Funding.Lease)-[decimal]'1.455'+[decimal]$q4.ContractInvestment*$prorate
    return @{
        Portion=$prorate; Q4Revenue=$q.Sales; QuarterCash=$q4AllCash; PreDateCash=$q4AllCash*$prorate
        Debt=$Funding.Debt-$q4AllCash*$prorate; Eip=$oldReceivables; Wc=$wc; Other=$other
        TaxLiability=[decimal]'18.819'+$q.Timing*$prorate
        Network=[decimal]'62.786'+($q.Capex-[decimal]$q4.PlantDA-[decimal]$q4.Grants)*$prorate
        CustomerAsset=[decimal]'6.091'-[decimal]$q4.RelationshipDA*$prorate
    }
}
function Sales-From-Units([decimal]$Qty,[decimal]$Yield) { return $Qty*$Yield*[decimal]'.012' }
function Build-Drivers($S,[int]$Year) {
    $i = $Year-1
    $through = [decimal]$Year/10
    $unitPressure = 1+[decimal]'.012'*$i/9
    $inflation = [decimal]1
    for ($j=0; $j -lt $Year; $j++) { $inflation *= [decimal]'1.024' }
    $fixed = $S.Fixed[$i]/[decimal]'32.289'
    $passing = $S.Passings[$i]/[decimal]'70.706'
    $mobileRevenue = Sales-From-Units $S.Mobile[$i] $S.MobileYield[$i]
    $lines = @{
        Internet=(Sales-From-Units $S.Fixed[$i] ($S.FixedYield[$i]*(1-[decimal]'.030'*$through)))
        Mobile=$mobileRevenue
        Video=(Sales-From-Units $S.Video[$i] $S.VideoYield[$i])
        Voice=(Sales-From-Units $S.Voice[$i] $S.VoiceYield[$i])
        SMB=(Sales-From-Units $S.SMB[$i] ($S.SMBYield[$i]*(1-[decimal]'.020'*$through)))
        Enterprise=(Sales-From-Units $S.Enterprise[$i] ($S.EnterpriseYield[$i]*(1-[decimal]'.020'*$through)))
        Ads=$S.Ads[$i]+[decimal]$polAds[$i]
        Devices=$S.Devices[$i]*$S.DeviceYield[$i]/1000
        OtherFees=$S.OtherFees[$i]
        Programming=(Sales-From-Units ($S.Video[$i]+[decimal]'.49'*$fixed) (56+[decimal]'.8'*$Year))
        MobileNetwork=(Sales-From-Units $S.Mobile[$i] $S.Wholesale[$i])+[decimal]'.085'
        Field=[decimal]'6.72'*([decimal]'.64'*$passing+[decimal]'.36'*$fixed)*$inflation*$unitPressure
        Care=[decimal]'3.528'*([decimal]'.38'+[decimal]'.62'*$fixed)*$inflation*$unitPressure
        Sales=[decimal]'4.512'*([decimal]'.45'+[decimal]'.43'*$fixed+[decimal]'.12'*$mobileRevenue/[decimal]'4.632')*$inflation*$unitPressure
        SBC=[decimal]'.72'*$inflation
        Retention=$S.Retention[$i]; Savings=$S.CostSavingsRaw[$i]; Transition=[decimal]$transition[$i]
        OtherExpense=[decimal]'.06'; PlantDA=$S.PlantDA[$i]; RelationshipDA=$S.RelationshipDA[$i]
        Grants=$S.Rural[$i]*[decimal]'.16'; WorkingInvestment=$S.WCCharge[$i]; VendorAccrualChange=[decimal]$capPayables[$i]
        DeferredShield=[decimal]$cashTiming[$i]; CarryUse=[decimal]$carryUse[$i]
    }
    $b2b = $lines.SMB+$lines.Enterprise
    $lines.DeviceCost = $lines.Devices*[decimal]'.96'
    $lines.OtherDirect = [decimal]'.076'*($b2b+$lines.Internet+$lines.Voice+$lines.Ads)+[decimal]'.86'*$inflation
    $lines.Overhead = [decimal]'6.152'*([decimal]'.50'*$passing+[decimal]'.30'*$fixed+[decimal]'.20'*$b2b/[decimal]'10.764')*$inflation*$unitPressure
    $support = [decimal]1
    if ($S.ContainsKey('ActiveSupport')) { $support = $S.ActiveSupport[$i] }
    foreach ($cost in 'Field','Care','Sales','Overhead') { $lines[$cost] *= $support }
    $lines.Sales += $lines.Retention
    $lines.ContractInvestment = [decimal]'.045'+[decimal]'.002'*$b2b
    foreach ($key in $spendLines) { $lines[$key] = $S[$key][$i] }
    return $lines
}
function Rebuild-Case([string]$Id,[decimal]$DiscountRate,[string]$Stage,[string]$Sensitivity='Base') {
    $inputPath = $paths[$Id]
    $S = @{}
    foreach ($key in $inputPath.Keys) {
        if (@($inputPath[$key]).Count -eq 5) { $S[$key] = Spread-Anchors $inputPath[$key] }
    }
    $funding = Get-Funding $Stage
    $from = Get-Opening $funding
    $debt = $from.Debt
    $annualInterest = $debt*$funding.Interest/$funding.Debt
    $start = $from.Clone()
    $netCapital = $minimumCash+$fixedNoncash+$from.Network+$from.CustomerAsset+$from.Wc+$from.Eip+$from.Other-$from.TaxLiability
    $commonBook = $netCapital-$debt-$coxPreferred-$parentPreferred
    $previousRevenue = $priorSales
    $factor = [decimal]1
    $discountYear = [decimal]1/(1+$DiscountRate)
    $annuityPV = [decimal]0
    $records = @()
    for ($y=1; $y -le 10; $y++) {
        $i = $y-1
        $flow = Build-Drivers $S $y
        if ($y -eq 1) {
            if ($Stage -eq 'Corrected') {
                # The CFO's ex-transition guidance and the shortened rural build reduce FY27 project spending.
                $flow.Rural -= $fy27RuralReduction
                $flow.Upgrade -= $fy27UpgradeReduction
                $flow.Grants = $flow.Rural*[decimal]'.16'
            }
            foreach ($key in $q4.Keys) {
                $flow[$key] = [decimal]$q4[$key]*(1-$start.Portion)+[decimal]$flow[$key]*([decimal]350/365)
            }
        }
        $expense = $annualInterest+$funding.ParentService
        $totalDA = $flow.PlantDA+$flow.RelationshipDA
        if ($y -in @(4,5,6)) {
            $flow.RelationshipDA += [math]::Min([decimal]'.30',$from.CustomerAsset-$flow.RelationshipDA)
        }
        if ($y -eq 7) { $flow.RelationshipDA = $from.CustomerAsset }
        $flow.PlantDA = $totalDA-$flow.RelationshipDA
        $financial = Get-CashAndEarnings $flow $expense $coxDividend
        $serviceDelta = $flow.WorkingInvestment-$flow.VendorAccrualChange
        $eip = $oldReceivables*$flow.Devices/[decimal]'3.20'
        if ($Sensitivity -eq 'Fade' -and $y -gt 5) {
            $anchor = $records[4]
            $ratio = $financial.Sales/$anchor.Revenue
            $financial.Ebit = $anchor.EBIT*$ratio
            $financial.DA = $anchor.DA*$ratio
            $financial.Capex = $anchor.Capex*$ratio
            $flow.PlantDA = $financial.DA-$flow.RelationshipDA
            $pretax = $financial.Ebit-$expense-$flow.OtherExpense
            $financial.Taxes = [math]::Max([decimal]0,$pretax*$tax)
            $financial.Timing = [math]::Min($financial.Taxes,$flow.DeferredShield+$flow.CarryUse)
            $financial.CommonIncome = $pretax-$financial.Taxes-$coxDividend
            $serviceDelta = $anchor.ServiceWC*$ratio-$from.Wc
            $eip = $anchor.Eip*$ratio
        }
        $work = $serviceDelta+($eip-$from.Eip)
        $otherInvest = $flow.ContractInvestment-$flow.Grants-$financial.Timing
        $capitalUse = $financial.Capex-$financial.DA+$work+$otherInvest
        $beforeFinancing = $financial.CommonIncome-$capitalUse
        $sweepFraction = [decimal]'.65'
        if ($Id -eq 'C') { $sweepFraction = [decimal]'.88' }
        $discretionary = [math]::Min([decimal]$inputPath.Repay[$i],[math]::Max([decimal]0,$beforeFinancing*$sweepFraction))
        $netDebt = $funding.Share*$capitalUse-$discretionary
        if ($Sensitivity -eq 'NoBorrow') { $netDebt = [math]::Min([decimal]0,$netDebt) }
        $cashFlow = $beforeFinancing+$netDebt
        $dueSchedule = $maturities
        if ($Stage -in 'MaturityBasis','RateUpdate','CoxClaim','Corrected') { $dueSchedule = $filingMaturities }
        $amountDue = [math]::Min($debt,[decimal]$dueSchedule[$i])
        $repaidBeyondDue = [math]::Max([decimal]0,-$netDebt-$amountDue)
        $newDebt = $amountDue+$netDebt+$repaidBeyondDue
        $retiredInterest = $amountDue*$annualInterest/$debt
        if ($Stage -in 'MaturityBasis','RateUpdate','CoxClaim','Corrected') { $retiredInterest = $knownMaturityInterest[$i] }
        $annualInterest += $newDebt*[decimal]$inputPath.CreditCoupon-$retiredInterest-$repaidBeyondDue*$annualInterest/$debt
        $debt += $netDebt
        $from.Network += $financial.Capex-$flow.PlantDA-$flow.Grants
        $from.CustomerAsset -= $flow.RelationshipDA
        $from.Eip = $eip
        $from.Wc += $serviceDelta
        $from.Other += $flow.ContractInvestment
        $from.TaxLiability += $financial.Timing
        $netCapital = $minimumCash+$fixedNoncash+$from.Network+$from.CustomerAsset+$from.Eip+$from.Wc+$from.Other-$from.TaxLiability
        $commonBook += $financial.CommonIncome-$cashFlow
        $difference = $netCapital-($debt+$commonBook+$coxPreferred+$parentPreferred)
        if ([math]::Abs($difference) -gt [decimal]'.0000000001') { throw "Balance residual $Id $y $difference" }
        $factor *= $discountYear
        $annuityPV += $cashFlow*$factor
        $records += [pscustomobject]@{
            Period=$y; End=$asOf.AddYears($y).ToString('yyyy-MM-dd')
            Revenue=$financial.Sales; Growth=$financial.Sales/$previousRevenue-1; EBIT=$financial.Ebit; OperatingMargin=$financial.Ebit/$financial.Sales
            DA=$financial.DA; Interest=$expense; SBC=$flow.SBC; CommonIncome=$financial.CommonIncome; Capex=$financial.Capex
            Working=$work; OtherInvest=$otherInvest; Borrowing=$netDebt; OwnerCash=$cashFlow; PV=$cashFlow*$factor
            TotalCapital=$netCapital; EndingDebt=$debt; CommonBook=$commonBook; Check=$difference
            ServiceWC=$from.Wc; Eip=$from.Eip; Network=$from.Network; RelationshipAsset=$from.CustomerAsset
            Taxes=$financial.Taxes; CashTax=$financial.Taxes-$financial.Timing; OtherExpense=$flow.OtherExpense
        }
        $previousRevenue = $financial.Sales
    }
    $last = $records[-1]
    $R = $DiscountRate
    if ($Id -ne 'C' -and $Stage -in 'Published','TerminalRule','PreferredTerms','LeaseBasis') { $R = [math]::Max($R,[decimal]$inputPath.MoatReturn) }
    $termRevenue = $last.Revenue*(1+$growth)
    $termEBIT = $last.EBIT*(1+$growth)
    $nopat = $termEBIT*(1-$tax)
    $netInvestment = $growth/$R*$nopat
    if ($Stage -eq 'Published' -and $Sensitivity -eq 'Fade') {
        $netInvestment = ($last.Capex-$last.DA+$last.OtherInvest)*(1+$growth)+($last.ServiceWC+$last.Eip)*$growth
    }
    $termBorrow = $netInvestment*$funding.Share
    if ($Sensitivity -eq 'NoBorrow') { $termBorrow = [math]::Min([decimal]0,$termBorrow) }
    $termInterest = $annualInterest+$funding.ParentService
    $termPretax = $termEBIT-$termInterest-$last.OtherExpense*(1+$growth)
    $termNI = $termPretax-[math]::Max([decimal]0,$termPretax*$tax)-$coxDividend
    $termCash = $termNI-$netInvestment+$termBorrow
    $gordonValue = $termCash/($DiscountRate-$growth)
    $terminal = $gordonValue
    $parentAdjustment = [decimal]0
    $coxAdjustment = [decimal]0
    $conversionClaim = [decimal]0
    if ($Stage -notin 'Published','TerminalRule') {
        # Keep the model's GAAP interest tax convention. Apply the actual dated principal and finite coupon.
        $discount = [decimal]1/(1+$DiscountRate)
        $cashCoupon = $funding.ParentService*(1-$tax)
        $partCoupon = $cashCoupon*([decimal]'.25'+[decimal]53/365)
        $actualParentClaim = $cashCoupon*$discount+$cashCoupon*$discount*$discount+
            ($parentLiquidation+$partCoupon)*$discount*$discount*$discount
        $parentAdjustment = $cashCoupon/($DiscountRate-$growth)-$actualParentClaim
        $terminal += $parentAdjustment
    }
    if ($Stage -in 'CoxClaim','Corrected') {
        # Value the senior claim at the terminal date. Pay the larger of constant coupons or conversion.
        $conversionUnits = [decimal]'12.567840'
        $embeddedCouponValue = $coxDividend/($DiscountRate-$growth)
        $beforeCoxClaim = $terminal+$embeddedCouponValue
        $conversionClaim = [math]::Max([decimal]0,$beforeCoxClaim*$conversionUnits/($shares+$conversionUnits))
        $coxAdjustment = $embeddedCouponValue-[math]::Max($coxDividend/$DiscountRate,$conversionClaim)
        $terminal += $coxAdjustment
    }
    $value = $annuityPV+$terminal*$factor+$excessAssets
    return [pscustomobject]@{
        Name=$names[$Id]; ID=$Id; Lines=$records
        Value=[math]::Max([decimal]0,$value)*1000/$shares; Raw=$value*1000/$shares
        ExplicitPV=$annuityPV; TerminalPV=$terminal*$factor; TerminalValue=$terminal; GordonValue=$gordonValue; Opening=$start
        ParentAdjustment=$parentAdjustment; CoxAdjustment=$coxAdjustment; ConversionClaim=$conversionClaim
        TerminalRevenue=$termRevenue; TerminalEBIT=$termEBIT; TerminalNOPAT=$nopat; TermNI=$termNI
        R=$R; TermInvest=$netInvestment; TermBorrow=$termBorrow; TermInterest=$termInterest; TermCash=$termCash
        TerminalRuleResidual=$netInvestment-$growth/$R*$nopat
    }
}
function Get-Waterfall([decimal]$DiscountRate,[string]$Stage) {
    $available = [decimal]'15.5'*[decimal]'5.5'+$minimumCash-[decimal]'1.5'
    $leaseAtEvent = (Get-Funding $Stage).Lease
    $preferredAtEvent = $parentPreferred
    if ($Stage -notin 'Published','TerminalRule') { $preferredAtEvent = $parentLiquidation }
    $senior = ([decimal]'68.150'+[decimal]'13.690')+([decimal]'1.696'+$leaseAtEvent+$vendor)+[decimal]'26.734'+$coxPreferred+$preferredAtEvent
    $factor=[decimal]1
    $discountYear = [decimal]1/(1+$DiscountRate)
    foreach ($year in 1..4) { $factor *= $discountYear }
    return [pscustomobject]@{ ID='D'; Name=$names.D; Available=$available; Claims=$senior; Raw=($available-$senior)*$factor*1000/$shares; Value=[math]::Max([decimal]0,$available-$senior)*$factor*1000/$shares }
}

function Portfolio([string]$Stage,[decimal]$DiscountRate,[string]$Sensitivity='Base') {
    $results = @{}
    foreach ($id in 'A','B','C') { $results[$id] = Rebuild-Case $id $DiscountRate $Stage $Sensitivity }
    $results.D = Get-Waterfall $DiscountRate $Stage
    return $results
}
function CentWeighted($Results) {
    $result = [decimal]0
    foreach ($id in $groupWeight.Keys) { $result += [decimal]::Round($Results[$id].Value,2)*$groupWeight[$id] }
    return [decimal]::Round($result,2)
}
if ([decimal]'121'*([decimal]1/[decimal]'1.1')*([decimal]1/[decimal]'1.1') -lt [decimal]'99.99999999') { throw 'Discount recurrence test failed.' }
$weightSum = [decimal]0
foreach ($weight in $groupWeight.Values) {
    if ($weight -ge [decimal]'.1' -and $weight%[decimal]'.05' -ne 0) { throw 'Weight increment test failed.' }
    $weightSum += $weight
}
if ([math]::Abs($weightSum-1) -gt [decimal]'.000000001') { throw 'Probability sum test failed.' }

$published = Portfolio 'Published' $rate
$original = @{A=[decimal]'558.89';B=[decimal]'175.19';C=[decimal]'18.67';D=[decimal]0}
foreach ($id in 'A','B','C','D') {
    if ([decimal]::Round($published[$id].Value,2) -ne $original[$id]) { throw "Independent original reproduction failed: $id $($published[$id].Value)." }
}
$latestRate = [decimal]'.0490'+[decimal]'.0462'
$selectedRate = $rate
if ($Through -in 'RateUpdate','CoxClaim','Corrected') { $selectedRate = $latestRate }
$used = Portfolio $Through $selectedRate
$reportedOpening = $published.A.Opening
'Published r={0:P4} L={1:P8} shares={2:F6} PF revenue={3:F3} predate FCF={4:F6} starting debt={5:F6}' -f $rate,$leverageShare,$shares,$priorSales,$reportedOpening.PreDateCash,$reportedOpening.Debt
'Revised L={0:P8} predate FCF={1:F6} starting debt={2:F6}' -f (Get-Funding $Through).Share,$used.A.Opening.PreDateCash,$used.A.Opening.Debt
'Refinancing principal: ' + ($filingMaturities -join ', ')
'Retiring interest: ' + ($knownMaturityInterest -join ', ')
if ($AllStages) {
    foreach ($stage in 'Published','TerminalRule','PreferredTerms','LeaseBasis','ReturnHurdle','MaturityBasis','RateUpdate','CoxClaim','Corrected') {
        $stageRate = $rate
        if ($stage -in 'RateUpdate','CoxClaim','Corrected') { $stageRate = $latestRate }
        $st = Portfolio $stage $stageRate
        '{0,-15} {1,9:F2} {2,9:F2} {3,9:F2} {4,9:F2} | {5,8:F2}' -f $stage,$st.A.Value,$st.B.Value,$st.C.Value,$st.D.Value,(CentWeighted $st)
    }
}
$min = Portfolio $Through ($selectedRate-[decimal]'.01')
$max = Portfolio $Through ($selectedRate+[decimal]'.01')
$no = Portfolio $Through $selectedRate 'NoBorrow'
$fade = Portfolio $Through $selectedRate 'Fade'
$oldFade = Portfolio 'Published' $rate 'Fade'
foreach ($id in 'A','B','C','D') {
    '{0} base {1:F6} raw {2:F6}; sens {3:F4} {4:F4} {5:F4} {6:F4}' -f $id,$used[$id].Value,$used[$id].Raw,$min[$id].Value,$max[$id].Value,$no[$id].Value,$fade[$id].Value
    if ($id -ne 'D') {
        $c = $used[$id]
        '  explicit {0:F6} terminalpv {1:F6} R {2:P4} P11 EBIT {3:F6} NOPAT {4:F6} Interest {5:F6} NI {6:F6} Invest {7:F6} Borrow {8:F6} OwnerCF {9:F6} TV {10:F6}' -f $c.ExplicitPV,$c.TerminalPV,$c.R,$c.TerminalEBIT,$c.TerminalNOPAT,$c.TermInterest,$c.TermNI,$c.TermInvest,$c.TermBorrow,$c.TermCash,$c.TerminalValue
        '  old fade {0:F4} old fade terminal reinvestment {1:F6} residual from rule {2:F6}; new fade terminal reinvestment {3:F6}' -f $oldFade[$id].Value,$oldFade[$id].TermInvest,$oldFade[$id].TerminalRuleResidual,$fade[$id].TermInvest
        '  Gordon {0:F6}; finite parent adjust {1:F6}; Cox adjust {2:F6}; conversion claim {3:F6}' -f $c.GordonValue,$c.ParentAdjustment,$c.CoxAdjustment,$c.ConversionClaim
        if ($Export) { $c.Lines | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-rechecked.csv") -NoTypeInformation -Encoding UTF8 }
    }
    else { '  Available {0:F6}, claims {1:F6}, gap {2:F6}' -f $used.D.Available,$used.D.Claims,($used.D.Available-$used.D.Claims) }
}
'Final rounded-table weighted = {0:F2}' -f (CentWeighted $used)
if ($Export) {
    $outcomes = foreach ($id in 'A','B','C','D') {
        [ordered]@{ name=$names[$id]; probability=$groupWeight[$id]; fair_value=[decimal]::Round($used[$id].Value,2) }
    }
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    $items = foreach ($entry in $outcomes) {
        '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json $entry.name -Compress),$entry.probability.ToString('F2',$culture),$entry.fair_value.ToString('F2',$culture)
    }
    ("[" + [Environment]::NewLine + ($items -join (','+[Environment]::NewLine)) + [Environment]::NewLine + "]") | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Encoding UTF8
    $decoded = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Raw | ConvertFrom-Json
    if ($decoded.Count -ne 4) { throw 'Expected 4 bare array items.' }
    $recovered = [decimal]0
    for ($i=0;$i -lt $decoded.Count;$i++) {
        $row = $decoded[$i]
        if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON schema.' }
        if ($row.name -ne $outcomes[$i].name -or [decimal]$row.probability -ne $outcomes[$i].probability -or [decimal]$row.fair_value -ne $outcomes[$i].fair_value) { throw 'JSON row disagrees with outcome.' }
        $recovered += [decimal]$row.probability*[decimal]$row.fair_value
    }
    if ([decimal]::Round($recovered,2) -ne (CentWeighted $used)) { throw 'JSON weighting check failed.' }
}


