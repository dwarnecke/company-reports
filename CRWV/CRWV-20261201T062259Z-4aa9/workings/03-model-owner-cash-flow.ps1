[CmdletBinding()]
param([switch]$AsJson,[switch]$AsObject,[switch]$BaseOnly,[hashtable]$Overrides=@{})
$ErrorActionPreference = 'Stop'

# Amounts in nominal USD billions, shares in billions, rates as decimals.
$valuationDate = [datetime]'2026-12-01'
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0462
$shares = [decimal]0.6121101406666666666666666667
$discountRateStep = [decimal]0.01
$preFadeYear = 7
$minimumCash = [decimal]3
$operatingCashFraction = [decimal]0.06
$restrictedCashFraction = [decimal]0.03
$privateInvestmentRecovery = [decimal]0.50
$normalTaxRate = [decimal]0.24
$federalTaxRate = [decimal]0.21
$taxFloorOnRevenue = [decimal]0.002
$nolUtilizationLimit = [decimal]0.80
$interestDeductibilityLimit = [decimal]0.30
$initialNOL = [decimal]4.30
$initialFederalCredits = [decimal]0.063
$positiveDrawLimitAsShareOfCapex = $null
$creditLimitFraction = [decimal]0.75
$taxTailLimitYears = 100
$equipmentShareOfOpeningInServicePPE = [decimal]0.84
$operatingLeasePVMultiple = [decimal]6
$operatingLeaseImputedRate = [decimal]0.10
$operatingLeaseNetAssetDecay = [decimal]0.70
$financeLeasePrincipal = [decimal]0.649
$openingEquipmentAge = @(
    @{Fraction=[decimal]0.05; Life=[decimal]2.50},
    @{Fraction=[decimal]0.20; Life=[decimal]4.25},
    @{Fraction=[decimal]0.75; Life=[decimal]5.50}
)
$openingSiteLife = [decimal]8.50

# September 30 Form 10-Q. Net other liabilities exclude financing interest payable.
$filing = @{
    Cash=[decimal]4.122; Securities=[decimal]0.062; Strategic=[decimal]0.356
    Restricted=[decimal]2.282; AR=[decimal]4.280; Prepaid=[decimal]0.937
    AP=[decimal]2.928; Accrued=[decimal]5.641; InterestPayable=[decimal]0.618
    CustomerFunding=[decimal]11.917; TotalPPE=[decimal]56.778; CIP=[decimal]9.339
    LeaseROU=[decimal]18.922; LeaseLiab=[decimal]18.697
    Goodwill=[decimal]1.101; Intangible=[decimal]0.233
    OtherAssets=[decimal]2.764; DeferredTaxLiab=[decimal]0.332
    OtherCurrentLiab=[decimal]0.100; OtherNoncurrentLiab=[decimal]0.319
    BookDebt=[decimal]46.873; FaceDebt=[decimal]47.505; FinanceLease=$financeLeasePrincipal
    Equity=[decimal]4.025; TotalAssets=[decimal]91.481; TotalLiab=[decimal]87.456
}

# 2026 guidance and a modeled October-November bridge. The bridge keeps bank cash
# constant and treats the residual funding as a draw against contracted projects.
$fullYearRevenueMid = [decimal]13.15
$nineMonthRevenue = [decimal]8.314
$decemberRunRateMid = [decimal]20.50
$decemberCapex = [decimal]2.45
$q4InterestMid = [decimal]1.10
$stub = @{
    Capex=[decimal]5; Depreciation=[decimal]1.55; IntangibleAmort=[decimal]0.008
    EBIT=[decimal]0.36; Tax=[decimal]0.02; ARChange=[decimal]0.40; PrepaidChange=[decimal]0.10
    APChange=[decimal]0.60; AdvanceChange=[decimal]1.50; OtherChange=[decimal]0.25
    CloseCIP=[decimal]9.00; CloseLeaseLiab=[decimal]20.90; CloseLeaseNet=[decimal]0.19
}

# Annual assumptions in period order. Capacity in GW and yield in USDm/MW-year.
# P1 capacity/yield and capex refer to Jan-Nov 2027. December is added separately.
# Costs are expense fractions excluding D&A and the separately stated SBC.
$scenarios = @(
    @{
        ID='A'; Name='Workflow Franchise'; Probability=[decimal]0.20; Growth=[decimal]0.030; MoatReturn=[decimal]0.12
        Capacity=@(2.20,3.10,3.90,4.55,5.15,5.65,6.05,6.40,6.65,6.85)
        Yield=@(13.2,13.5,13.7,14,14.2,14.4,14.4,14.4,14.4,14.4)
        Capex=@(38.05,38,35,33,32,31,30,30.5,32.2,34.1)
        Advances=@(20,24,28,30,31,31,31,30,29,28)
        Receivables=@(.23,.22,.21,.20,.19,.18,.18,.18,.18,.18)
        Payables=@(.27,.25,.23,.21,.19,.18,.17,.16,.16,.16)
        Rent=@(.174,.175,.175,.176,.178,.178,.179,.180,.180,.180)
        Site=@(.092,.099,.106,.113,.119,.123,.126,.128,.130,.132)
        Platform=@(.038,.043,.048,.052,.055,.058,.060,.061,.062,.063)
        RD=@(.034,.036,.038,.040,.042,.044,.046,.047,.048,.049)
        Sales=@(.018,.020,.022,.024,.026,.027,.028,.029,.030,.031)
        GA=@(.030,.029,.029,.030,.030,.030,.031,.031,.031,.031)
        SBC=@(.043,.040,.037,.035,.034,.034,.034,.034,.034,.034)
        Other=@(.90,.90,.70,.60,.50,.40,.35,.30,.25,.20)
        Interest=@(.083,.082,.080,.078,.076,.074,.073,.072,.071,.070)
        EquipmentShare=[decimal]0.80; EquipmentLife=[decimal]6; SiteLife=[decimal]10
    },
    @{
        ID='B'; Name='Independent Supplier'; Probability=[decimal]0.40; Growth=[decimal]0.025; MoatReturn=$null
        Capacity=@(2.10,2.90,3.55,4.05,4.45,4.75,4.97,5.16,5.32,5.48)
        Yield=@(12.7,12.8,12.8,12.65,12.50,12.40,12.35,12.30,12.25,12.25)
        Capex=@(34.85,34,32,29,27,26,25,25.7,27.1,28.9)
        Advances=@(19,21,23,23,23,23,22.5,22,21.5,21.5)
        Receivables=@(.23,.22,.21,.20,.19,.18,.18,.18,.18,.18)
        Payables=@(.27,.25,.23,.21,.19,.18,.17,.16,.16,.16)
        Rent=@(.180,.181,.181,.181,.182,.183,.184,.185,.185,.185)
        Site=@(.096,.103,.109,.114,.118,.121,.124,.125,.126,.127)
        Platform=@(.035,.037,.040,.042,.044,.045,.046,.046,.047,.047)
        RD=@(.033,.033,.034,.034,.034,.034,.034,.034,.034,.034)
        Sales=@(.017,.018,.020,.021,.022,.022,.023,.023,.023,.023)
        GA=@(.031,.030,.028,.027,.027,.027,.026,.026,.026,.026)
        SBC=@(.043,.040,.037,.034,.032,.031,.030,.029,.028,.028)
        Other=@(.80,.70,.60,.45,.35,.30,.25,.20,.18,.15)
        Interest=@(.085,.085,.084,.083,.081,.079,.078,.077,.076,.075)
        EquipmentShare=[decimal]0.84; EquipmentLife=[decimal]6; SiteLife=[decimal]10
    },
    @{
        ID='C'; Name='Contract Runoff'; Probability=[decimal]0.20; Growth=[decimal]0.020; MoatReturn=$null
        Capacity=@(2.00,2.55,2.90,3.02,2.98,2.82,2.66,2.58,2.58,2.63)
        Yield=@(12,12,11.8,11.25,10.75,10.4,10.2,10.2,10.25,10.35)
        Capex=@(31.05,27,19,14,10,8,7.8,8.4,9.3,10.8)
        Advances=@(17.5,17.5,16,14.5,12.5,10.5,8.5,7.5,7,7)
        Receivables=@(.24,.23,.22,.21,.20,.19,.18,.18,.18,.18)
        Payables=@(.28,.25,.22,.19,.17,.16,.16,.16,.16,.16)
        Rent=@(.185,.195,.215,.226,.232,.233,.226,.215,.205,.200)
        Site=@(.101,.113,.125,.136,.145,.149,.148,.141,.137,.134)
        Platform=@(.035,.038,.041,.043,.045,.046,.047,.048,.049,.050)
        RD=@(.034,.035,.036,.036,.035,.034,.032,.031,.030,.029)
        Sales=@(.018,.019,.020,.021,.021,.021,.020,.020,.019,.019)
        GA=@(.035,.036,.038,.039,.039,.038,.036,.035,.034,.034)
        SBC=@(.044,.042,.040,.038,.036,.034,.031,.029,.027,.025)
        Other=@(.65,.35,.15,0,-.15,-.20,-.20,-.15,0,.10)
        Interest=@(.087,.091,.095,.095,.093,.090,.087,.084,.082,.080)
        EquipmentShare=[decimal]0.87; EquipmentLife=[decimal]6; SiteLife=[decimal]10
    }
)
$prepaidFraction = [decimal]0.035
$cipFraction = @([decimal]0.20,[decimal]0.17,[decimal]0.15,[decimal]0.12,[decimal]0.10,[decimal]0.09,[decimal]0.085,[decimal]0.08,[decimal]0.08,[decimal]0.08)
$legacyAmort = @([decimal]0.046,[decimal]0.043,[decimal]0.043,[decimal]0.023,[decimal]0.012,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.004,[decimal]0)

$quarterCapexMidPlacedInService = [decimal]38 - [decimal]30.650

# Historical ROIC sources are the 2025 10-K and March 2025 S-1/A, and the
# benchmark is DigitalOcean's FY 2025 10-K. Dates run from oldest to latest.
$historical = @(
    @{Debt=[decimal]1.523254; Lease=[decimal]0.004044; Equity=[decimal](-.596591); Preferred=[decimal]0.464690; InterestPayable=[decimal]0; Cash=[decimal]0.217147; Sec=[decimal]0.002368; Strategic=[decimal]0.042; EBIT=[decimal](-.014451)},
    @{Debt=[decimal]7.926; Lease=[decimal]0.092; Equity=[decimal](-.414); Preferred=[decimal]1.722; InterestPayable=[decimal]0.157; Cash=[decimal]1.361; Sec=[decimal]0; Strategic=[decimal]0.102; EBIT=[decimal]0.324},
    @{Debt=[decimal]21.373; Lease=[decimal]0.254; Equity=[decimal]3.335; Preferred=[decimal]0; InterestPayable=[decimal]0.332; Cash=[decimal]3.127; Sec=[decimal]0.034; Strategic=[decimal]0.117; EBIT=[decimal](-.046)}
)
$historicalMinimumCash = @([decimal]0.20,[decimal]1,[decimal]2)
$peer = @{
    EBIT=[decimal]0.156989; Revenue=[decimal]0.901427
    Debt25=[decimal]1.295762; Debt24=[decimal]1.485366
    Finance25=[decimal]0.130514; Finance24=[decimal]0.004645
    Equity25=[decimal](-.028690); Equity24=[decimal](-.202955)
    Cash25=[decimal]0.254475; Cash24=[decimal]0.428446
    Securities25=[decimal]0; Securities24=[decimal]0
}

# D is a pooling approximation at the end of P2. Recoveries and incremental
# lease/admin claims are judgments, not market quotes or legal estimates.
$distress = @{
    Probability=[decimal]0.20; Year=2
    InServicePPERecovery=[decimal]0.56; CIPRecovery=[decimal]0.30
    ReceivableRecovery=[decimal]0.75; PrepaidRecovery=[decimal]0.20
    OtherAssetRecovery=[decimal]0.25; IntangibleRecovery=[decimal]0.10
    PrivateInvestmentRecovery=[decimal]0.45
    CustomerClaimFraction=[decimal]0.45; IncrementalLeaseClaims=[decimal]5
    AdminCost=[decimal]1.50
}

# Optional inputs for subsequent valuation stages. Defaults reproduce Model.
foreach ($name in $Overrides.Common.Keys) {
    Set-Variable -Scope Script -Name $name -Value $Overrides.Common[$name]
}
foreach ($name in $Overrides.Stub.Keys) {
    if (-not $stub.ContainsKey($name)) { throw "Unknown stub input: $name" }
    $stub[$name] = $Overrides.Stub[$name]
}
foreach ($scenario in $scenarios) {
    $configuredCase = $null
    if ($Overrides.Cases) { $configuredCase = $Overrides.Cases[$scenario.ID] }
    foreach ($name in $configuredCase.Keys) {
        if (-not $scenario.ContainsKey($name)) { throw "Unknown scenario input: $name" }
        $scenario[$name] = $configuredCase[$name]
    }
}
foreach ($name in $Overrides.Distress.Keys) {
    if (-not $distress.ContainsKey($name)) { throw "Unknown distress input: $name" }
    $distress[$name] = $Overrides.Distress[$name]
}

function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) {return $a}; return $b }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) {return $a}; return $b }
function Get-Capital($s) {
    return $s.PPE + $s.CIP + $s.SitePPE + $s.Intangible + $filing.Goodwill +
        $s.Restricted + $s.Other + $s.LeaseNet + $s.Cash + $s.AR + $s.Prepaid - $s.AP - $s.Advances
}
function Confirm-Capital($s) {
    $difference = (Get-Capital $s) - $s.Debt - $filing.InterestPayable - $s.Equity
    if ([math]::Abs([decimal]$difference) -gt [decimal]0.000000001) { throw "Balance sheet mismatch: $difference" }
}
function Add-Vintage($pool,[decimal]$amount,[decimal]$life) {
    $pool.Add([pscustomobject]@{ Remaining=$amount; Annual=$amount/$life })
}
function Get-VintageDepreciation($pool,[decimal]$addition,[decimal]$life) {
    $expense = [decimal]0
    foreach ($vintage in $pool) {
        $charge = MinD $vintage.Remaining $vintage.Annual
        $vintage.Remaining -= $charge
        $expense += $charge
    }
    Add-Vintage $pool $addition $life
    $latest = $pool[$pool.Count-1]
    $halfCharge = $latest.Annual / 2
    $latest.Remaining -= $halfCharge
    return $expense + $halfCharge
}
function Get-LegacyTaxTail([decimal]$revenues,[decimal]$ebit,[decimal]$da,[decimal]$interest,
    [decimal]$g,[decimal]$rate,[decimal]$nol,[decimal]$credits,[decimal]$disallowedInterest) {
    $factor = [decimal]1
    $growthFactor = [decimal]1
    $taxTail = [decimal]0
    for ($year=1; $year -le $taxTailLimitYears; $year++) {
        if ($nol + $credits + $disallowedInterest -le 0) { break }
        $factor *= 1 + $rate
        $limit = MaxD 0 ($interestDeductibilityLimit * ($ebit + $da) * $growthFactor)
        $recurringDeduction = MinD ($interest*$growthFactor) $limit
        $carryInterestUsed = MinD $disallowedInterest ($limit-$recurringDeduction)
        $disallowedInterest -= $carryInterestUsed
        $normalTaxable = $ebit*$growthFactor-$recurringDeduction
        $taxable = $normalTaxable-$carryInterestUsed
        $nolUsed = MinD $nol (MaxD 0 ($taxable*$nolUtilizationLimit))
        $nol -= $nolUsed
        $creditUsed = MinD $credits (MaxD 0 (($taxable-$nolUsed)*$federalTaxRate*$creditLimitFraction))
        $credits -= $creditUsed
        $floor = $revenues*$growthFactor*$taxFloorOnRevenue
        $normalTax = MaxD $floor ($normalTaxable*$normalTaxRate)
        $cashTax = MaxD $floor (($taxable-$nolUsed)*$normalTaxRate-$creditUsed)
        $taxTail += ($normalTax-$cashTax)/$factor
        $growthFactor *= 1+$g
    }
    return $taxTail
}

$r = $treasuryYield + $equityRiskPremium
$testFactor = [decimal]1
for ($j=0; $j -lt 2; $j++) { $testFactor *= 1 + [decimal]0.10 }
if ([decimal]121 / $testFactor -ne [decimal]100) { throw 'Discount check failed.' }
$marketableExcess = $filing.Cash - $minimumCash + $filing.Securities
$bookExcess = $marketableExcess + $filing.Strategic
$excessAssets = $marketableExcess + $privateInvestmentRecovery * $filing.Strategic
$debtBook = $filing.BookDebt + $filing.FinanceLease
$icAtFiling = $debtBook + $filing.InterestPayable + $filing.Equity - $bookExcess
$lendShare = $debtBook / $icAtFiling
$q4Revenue = $fullYearRevenueMid - $nineMonthRevenue
$decemberRevenue = $decemberRunRateMid / 12
$stubRevenue = $q4Revenue - $decemberRevenue
$ownedInService = $filing.TotalPPE - $filing.CIP
$filingOps = @{
    PPE=$ownedInService * $equipmentShareOfOpeningInServicePPE; CIP=$filing.CIP
    SitePPE=$ownedInService * (1-$equipmentShareOfOpeningInServicePPE)
    Intangible=$filing.Intangible; Restricted=$filing.Restricted
    Other=$filing.OtherAssets-$filing.Strategic-$filing.DeferredTaxLiab-$filing.OtherNoncurrentLiab-$filing.OtherCurrentLiab
    LeaseNet=$filing.LeaseROU-$filing.LeaseLiab; LeaseLiab=$filing.LeaseLiab
    Cash=$minimumCash; AR=$filing.AR; Prepaid=$filing.Prepaid
    AP=$filing.AP+$filing.Accrued-$filing.InterestPayable; Advances=$filing.CustomerFunding
    Debt=$filing.FaceDebt+$filing.FinanceLease
    Equity=$filing.Equity-$bookExcess-($filing.FaceDebt-$filing.BookDebt)
}
Confirm-Capital $filingOps
if ((Get-Capital $filingOps) -ne $icAtFiling) { throw 'Filing capital bridge does not reconcile.' }
$opening = $filingOps.Clone()
$stubInServiceChange = $stub.Capex - $stub.Depreciation + $filingOps.CIP - $stub.CloseCIP
$opening.PPE += $stubInServiceChange * $equipmentShareOfOpeningInServicePPE
$opening.SitePPE += $stubInServiceChange * (1-$equipmentShareOfOpeningInServicePPE)
$opening.CIP = $stub.CloseCIP
$opening.Intangible -= $stub.IntangibleAmort
$opening.AR += $stub.ARChange
$opening.Prepaid += $stub.PrepaidChange
$opening.AP += $stub.APChange
$opening.Advances += $stub.AdvanceChange
$opening.Other += $stub.OtherChange
$opening.LeaseLiab = $stub.CloseLeaseLiab
$opening.LeaseNet = $stub.CloseLeaseNet
$stubNI = $stub.EBIT - $q4InterestMid * 2 / 3 - $stub.Tax
$opening.Equity += $stubNI
$stubNetInvestment = (Get-Capital $opening) - $icAtFiling
$stubBorrow = $stubNetInvestment - $stubNI
$opening.Debt += $stubBorrow
Confirm-Capital $opening

function Get-Scenario($scenario,[decimal]$rate,[string]$mode='Base') {
    $state = $opening.Clone()
    $equipmentVintages = New-Object 'System.Collections.Generic.List[object]'
    $siteVintages = New-Object 'System.Collections.Generic.List[object]'
    foreach ($ageGroup in $openingEquipmentAge) {
        Add-Vintage $equipmentVintages ($state.PPE*$ageGroup.Fraction) $ageGroup.Life
    }
    Add-Vintage $siteVintages $state.SitePPE $openingSiteLife
    $factor = [decimal]1
    $pv = [decimal]0
    $nol = $initialNOL
    $credits = $initialFederalCredits
    $disallowedInterest = [decimal]0
    $annual = @()
    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $revenue = [decimal]$scenario.Capacity[$i] * [decimal]$scenario.Yield[$i]
        if ($i -eq 0) { $revenue = $decemberRevenue + $revenue * 11 / 12 }
        $capex = [decimal]$scenario.Capex[$i]
        if ($i -eq 0) { $capex += $decemberCapex }
        $workingRatioIndex = $i
        $lockedRatios = $mode -eq 'PreFade' -and $year -gt $preFadeYear
        if ($lockedRatios) {
            $anchor = $annual[$preFadeYear-1]
            $workingRatioIndex = $preFadeYear - 1
            $capex = $revenue * $anchor.Capex / $anchor.Revenue
        }
        $closingCIP = $capex * $cipFraction[$workingRatioIndex]
        $placed = $capex + $state.CIP - $closingCIP
        $equipmentAdded = $placed * $scenario.EquipmentShare
        $siteAdded = $placed - $equipmentAdded
        $depEquipment = Get-VintageDepreciation $equipmentVintages $equipmentAdded $scenario.EquipmentLife
        $depSite = Get-VintageDepreciation $siteVintages $siteAdded $scenario.SiteLife
        $amort = MinD $legacyAmort[$i] ($state.Intangible-[decimal]0.030)
        if ($lockedRatios) {
            $targetPpeDA = $anchor.DA * $revenue / $anchor.Revenue - $amort
            $depRatio = $depEquipment / ($depEquipment + $depSite)
            $depEquipment = $targetPpeDA * $depRatio
            $depSite = $targetPpeDA - $depEquipment
        }
        $da = $depEquipment + $depSite + $amort
        $rent = $revenue * [decimal]$scenario.Rent[$i]
        $siteCost = $revenue * [decimal]$scenario.Site[$i]
        $platformCost = $revenue * [decimal]$scenario.Platform[$i]
        $rd = $revenue * [decimal]$scenario.RD[$i]
        $sales = $revenue * [decimal]$scenario.Sales[$i]
        $ga = $revenue * [decimal]$scenario.GA[$i]
        $sbc = $revenue * [decimal]$scenario.SBC[$i]
        $ebit = $revenue - $da - $rent - $siteCost - $platformCost - $rd - $sales - $ga - $sbc
        if ($lockedRatios) { $ebit = $revenue * $anchor.Margin }
        $interest = [decimal]$scenario.Interest[$i] * $state.Debt
        $interestAvailable = $interest + $disallowedInterest
        $interestDeducted = MinD $interestAvailable (MaxD 0 ($interestDeductibilityLimit * ($ebit + $da)))
        $disallowedInterest = $interestAvailable - $interestDeducted
        $taxable = $ebit - $interestDeducted
        $nolUsed = MinD $nol (MaxD 0 ($taxable * $nolUtilizationLimit))
        $nol = $nol - $nolUsed + (MaxD 0 (-$taxable))
        $creditUsed = MinD $credits (MaxD 0 (($taxable - $nolUsed) * $federalTaxRate * $creditLimitFraction))
        $credits -= $creditUsed
        $tax = MaxD ($taxFloorOnRevenue * $revenue) (($taxable - $nolUsed) * $normalTaxRate - $creditUsed)
        $netIncome = $ebit - $interest - $tax

        $next = @{
            PPE=$state.PPE+$equipmentAdded-$depEquipment
            SitePPE=$state.SitePPE+$siteAdded-$depSite
            CIP=$closingCIP
            Intangible=$state.Intangible-$amort
            Restricted=(MaxD $filing.Restricted ($revenue * $restrictedCashFraction))
            Other=$state.Other+[decimal]$scenario.Other[$i]
            LeaseNet=$state.LeaseNet*$operatingLeaseNetAssetDecay
            LeaseLiab=$rent*$operatingLeasePVMultiple
            Cash=(MaxD $minimumCash ($revenue * $operatingCashFraction))
            AR=$revenue*[decimal]$scenario.Receivables[$workingRatioIndex]
            Prepaid=$revenue*$prepaidFraction
            AP=$revenue*[decimal]$scenario.Payables[$workingRatioIndex]
            Advances=[decimal]$scenario.Advances[$i]
        }
        if ($lockedRatios) {
            $next.Cash = $revenue * $anchor.Cash / $anchor.Revenue
            $next.Advances = $revenue * $anchor.Advances / $anchor.Revenue
        }
        $leaseCash = $rent + $next.LeaseNet - $state.LeaseNet
        $leaseInterest = $state.LeaseLiab * $operatingLeaseImputedRate
        $netLeaseAdds = $next.LeaseLiab - $state.LeaseLiab + $leaseCash - $leaseInterest
        $operatingWC = $next.Cash + $next.AR + $next.Prepaid - $next.AP - $next.Advances
        $openingWC = $state.Cash + $state.AR + $state.Prepaid - $state.AP - $state.Advances
        $workingInvestment = $operatingWC - $openingWC
        $otherInvestment = $next.Other - $state.Other + $next.Restricted - $state.Restricted + $next.LeaseNet - $state.LeaseNet
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $borrow = $lendShare * $netInvestment
        if ($null -ne $positiveDrawLimitAsShareOfCapex) {
            $borrow = MinD $borrow ($capex * $positiveDrawLimitAsShareOfCapex)
        }
        if ($mode -eq 'NoNewBorrowing') { $borrow = MinD 0 $borrow }
        $borrow = MaxD (-$state.Debt) $borrow
        $ownerCF = $netIncome - $netInvestment + $borrow
        $next.Debt = $state.Debt + $borrow
        $next.Equity = $state.Equity + $netIncome - $ownerCF
        Confirm-Capital $next
        if ([math]::Abs([decimal]((Get-Capital $next) - (Get-Capital $state) - $netInvestment)) -gt [decimal]0.000000001) { throw 'Investment bridge failed.' }
        $factor *= 1 + $rate
        $pv += $ownerCF / $factor
        $annual += [pscustomobject][ordered]@{
            Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Capacity=$scenario.Capacity[$i]; Yield=$scenario.Yield[$i]; Revenue=$revenue
            Rent=$rent; Site=$siteCost; Platform=$platformCost; RD=$rd; Sales=$sales; GA=$ga; SBC=$sbc; DA=$da
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NI=$netIncome
            Taxable=$taxable; NOL=$nol; Credits=$credits; DeferredInterest=$disallowedInterest
            Capex=$capex; WCInvestment=$workingInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$ownerCF; PV=$ownerCF/$factor
            Cash=$next.Cash; AR=$next.AR; Prepaid=$next.Prepaid; AP=$next.AP; Advances=$next.Advances; WC=$operatingWC
            EquipmentPPE=$next.PPE; SitePPE=$next.SitePPE; CIP=$next.CIP; PPE=$next.PPE+$next.SitePPE+$next.CIP
            LeaseROU=$next.LeaseLiab+$next.LeaseNet; LeaseLiab=$next.LeaseLiab; LeaseCash=$leaseCash; NetLeaseAdds=$netLeaseAdds
            Intangible=$next.Intangible; Restricted=$next.Restricted; Other=$next.Other
            Capital=(Get-Capital $next); Debt=$next.Debt; Equity=$next.Equity
        }
        $state = $next
    }
    $last = $annual[9]
    $g = $scenario.Growth
    $newReturn = $rate
    if ($null -ne $scenario.MoatReturn) { $newReturn = $scenario.MoatReturn }
    $rev11 = $last.Revenue * (1 + $g)
    $ebit11 = $rev11 * $last.Margin
    $nopat = $ebit11 * (1 - $normalTaxRate)
    $terminalInterest = $state.Debt * [decimal]$scenario.Interest[9]
    $terminalDA = $last.DA * (1+$g)
    $terminalDeduction = MinD $terminalInterest (MaxD 0 ($interestDeductibilityLimit * ($ebit11 + $terminalDA)))
    $terminalTax = MaxD ($taxFloorOnRevenue * $rev11) ($normalTaxRate * ($ebit11 - $terminalDeduction))
    $endValueTaxTail = Get-LegacyTaxTail $rev11 $ebit11 $terminalDA $terminalInterest $g $rate $nol $credits $disallowedInterest
    # Express finite carryforward value as an equivalent period-11 cash-flow
    # amount for the Gordon formula. It does not change recurring NOPAT.
    $terminalTaxEquivalent = $terminalTax - ($rate-$g)*$endValueTaxTail
    $terminalNI = $ebit11 - $terminalInterest - $terminalTaxEquivalent
    $terminalInvestment = ($g / $newReturn) * $nopat
    $terminalWorkingInvestment = $g * $last.WC
    $terminalOtherInvestment = $g * ($state.Other + $state.Restricted + $state.LeaseNet)
    $terminalCapex = $terminalDA + $terminalInvestment - $terminalWorkingInvestment - $terminalOtherInvestment
    $terminalBorrow = $lendShare * $terminalInvestment
    if ($null -ne $positiveDrawLimitAsShareOfCapex) {
        $terminalBorrow = MinD $terminalBorrow ($terminalCapex * $positiveDrawLimitAsShareOfCapex)
    }
    if ($mode -eq 'NoNewBorrowing') { $terminalBorrow = MinD 0 $terminalBorrow }
    $terminalOwnerCF = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwnerCF / ($rate - $g)
    $pvTerminal = $terminalValue / $factor
    $unfloored = ($pv + $pvTerminal + $excessAssets) / $shares
    return [pscustomobject][ordered]@{
        ID=$scenario.ID; Name=$scenario.Name; Probability=$scenario.Probability; Mode=$mode; Rate=$rate
        Annual=$annual; Growth=$g; Return=$newReturn; ReinvestmentRate=$g/$newReturn
        Revenue11=$rev11; EBIT11=$ebit11; NOPAT11=$nopat; DA11=$terminalDA; Interest11=$terminalInterest
        Tax11=$terminalTax; TaxEquivalent11=$terminalTaxEquivalent; TaxTailAt10=$endValueTaxTail
        NI11=$terminalNI; NetInvestment11=$terminalInvestment; Borrow11=$terminalBorrow
        Capex11=$terminalCapex; WCInvestment11=$terminalWorkingInvestment; OtherInvestment11=$terminalOtherInvestment
        OwnerCF11=$terminalOwnerCF; TV=$terminalValue; PVOwnerCF=$pv; PVTV=$pvTerminal
        Unfloored=$unfloored; Value=(MaxD 0 $unfloored)
    }
}

$base = @()
$sensitivity = @()
foreach ($scenario in $scenarios) {
    $base += Get-Scenario $scenario $r
    if (-not $BaseOnly) {
        $sensitivity += [pscustomobject][ordered]@{
            ID=$scenario.ID
            Minus=(Get-Scenario $scenario ($r-$discountRateStep))
            Plus=(Get-Scenario $scenario ($r+$discountRateStep))
            NoNew=(Get-Scenario $scenario $r 'NoNewBorrowing')
            PreFade=(Get-Scenario $scenario $r 'PreFade')
        }
    }
}

$recoveries = [ordered]@{
    InServicePPE=$ownedInService*$distress.InServicePPERecovery; CIP=$filing.CIP*$distress.CIPRecovery
    Receivables=$filing.AR*$distress.ReceivableRecovery; Prepaid=$filing.Prepaid*$distress.PrepaidRecovery
    CashAndSecurities=$filing.Cash+$filing.Securities; RestrictedCash=$filing.Restricted
    OtherOperatingAssets=($filing.OtherAssets-$filing.Strategic)*$distress.OtherAssetRecovery
    Intangible=$filing.Intangible*$distress.IntangibleRecovery; PrivateInvestments=$filing.Strategic*$distress.PrivateInvestmentRecovery
}
$claims = [ordered]@{
    Debt=$filing.FaceDebt+$filing.FinanceLease; APAndAccruals=$filing.AP+$filing.Accrued
    CustomerClaims=$filing.CustomerFunding*$distress.CustomerClaimFraction
    LeaseClaims=$distress.IncrementalLeaseClaims; OtherClaims=$filing.OtherCurrentLiab+$filing.OtherNoncurrentLiab
    Admin=$distress.AdminCost
}
$grossRecovery = [decimal]0
foreach ($amount in $recoveries.Values) { $grossRecovery += $amount }
$grossClaims = [decimal]0
foreach ($amount in $claims.Values) { $grossClaims += $amount }
$dFactor = [decimal]1
for ($j=0; $j -lt $distress.Year; $j++) { $dFactor *= 1 + $r }
$dUnfloored = ($grossRecovery-$grossClaims) / $dFactor / $shares
$dValue = MaxD 0 $dUnfloored
$d = [pscustomobject][ordered]@{
    ID='D'; Name='Creditor Restructuring'; Probability=$distress.Probability; Recoveries=$recoveries; Claims=$claims
    GrossRecovery=$grossRecovery; GrossClaims=$grossClaims; Unfloored=$dUnfloored; Value=$dValue
}

$pastCapital = @()
for ($i=0; $i -lt $historical.Count; $i++) {
    $h = $historical[$i]
    $pastCapital += $h.Debt + $h.Lease + $h.Equity + $h.Preferred + $h.InterestPayable -
        (MaxD 0 ($h.Cash-$historicalMinimumCash[$i])) - $h.Sec - $h.Strategic
}
$avg24 = ($pastCapital[0]+$pastCapital[1])/2
$avg25 = ($pastCapital[1]+$pastCapital[2])/2
$iroic24 = $historical[1].EBIT * (1-$normalTaxRate)/$avg24
$iroic25 = $historical[2].EBIT/$avg25
$adjustedIROIC25 = ($historical[2].EBIT+[decimal]0.177)*(1-$normalTaxRate)/$avg25
$peerIC24 = $peer.Debt24+$peer.Finance24+$peer.Equity24-$peer.Cash24-$peer.Securities24
$peerIC25 = $peer.Debt25+$peer.Finance25+$peer.Equity25-$peer.Cash25-$peer.Securities25
$peerROIC = $peer.EBIT*(1-$normalTaxRate)/(($peerIC24+$peerIC25)/2)
$weight = $d.Probability
$weightedValue = $d.Probability * $d.Value
foreach ($value in $base) {
    $weight += $value.Probability
    $weightedValue += $value.Probability * $value.Value
}
if ($weight -ne [decimal]1) { throw 'Probability total failed.' }
$report = [pscustomobject][ordered]@{
    DiscountCheckPassed=$true
    Rate=$r; BookDebt=$debtBook; BookInvestedCapital=$icAtFiling; L=$lendShare; Shares=$shares; ExcessAssets=$excessAssets
    BalanceAtFiling=$filingOps; Opening=$opening; OpeningCapital=(Get-Capital $opening)
    Q4Revenue=$q4Revenue; Q4PlacedInServiceCapex=$quarterCapexMidPlacedInService; StubRevenue=$stubRevenue
    DecRevenue=$decemberRevenue; DecCapex=$decemberCapex; StubNI=$stubNI; StubBorrow=$stubBorrow
    StubNetInvestment=$stubNetInvestment; Base=$base; Sensitivities=$sensitivity; Distress=$d
    HistoricalCapital=$pastCapital; HistoricalROIC24=$iroic24; HistoricalROIC25=$iroic25
    AdjustedROIC25=$adjustedIROIC25; PeerIC24=$peerIC24; PeerIC25=$peerIC25; PeerROIC=$peerROIC
    PeerOpmargin=$peer.EBIT/$peer.Revenue; WeightedValue=$weightedValue; Inputs=$scenarios
}
if ($AsObject) {
    $report
} elseif ($AsJson) {
    $report | ConvertTo-Json -Depth 12 -Compress
} else {
    $report | Format-List -Property Rate,BookDebt,BookInvestedCapital,L,Shares,ExcessAssets,OpeningCapital,StubNI,StubBorrow,WeightedValue
    foreach ($value in $base) {
        $value.Annual | Format-Table Year,Revenue,EBIT,NI,DA,Capex,WCInvestment,OtherInvestment,Borrow,OwnerCF,Capital,Debt
        $value | Format-List ID,Growth,Return,ReinvestmentRate,NetInvestment11,OwnerCF11,PVOwnerCF,PVTV,Unfloored,Value
    }
    $sensitivity | ForEach-Object { [pscustomobject]@{ ID=$_.ID; Minus=$_.Minus.Value; Plus=$_.Plus.Value; NoNew=$_.NoNew.Value; PreFade=$_.PreFade.Value } } | Format-Table
    $d | Format-List
    $report | Format-List DiscountCheckPassed,HistoricalROIC24,HistoricalROIC25,AdjustedROIC25,PeerROIC
}
