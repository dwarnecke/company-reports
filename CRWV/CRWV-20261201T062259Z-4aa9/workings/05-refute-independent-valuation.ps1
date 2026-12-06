[CmdletBinding()]
param([switch]$AsObject,[ValidateRange(0,1)][decimal]$DomesticEquipmentEligibility=1d)
$ErrorActionPreference = 'Stop'

# Filed amounts and Model/Reinforce driver inputs in USD billions, except GW,
# USDm per MW-year, shares and the historical flow table in USD millions.
$date = [datetime]'2026-12-01'
$rate = [decimal]0.0493 + [decimal]0.0462
$basic = [decimal]465847732 + [decimal]90277992
$shareReference = [decimal]48 # Inherited Research dilution input.
$shares = ($basic + 30000000 + 23000000*(1-[decimal]1.85/$shareReference) + 4000000*(1-[decimal]1.5495/$shareReference))/1000000000
$history = [ordered]@{
    Revenue=@(5131,8314,3559); EBIT=@(-46,14,44); NetIncome=@(-1167,-2075,-715)
    DA=@(2454,4429,1633); Capex=@(10309,23558,6249); SBC=@(630,478,473)
    Receivables=@(-2749,-1134,-1253); PrepaidOther=@(-784,-1053,-516)
    Payables=@(253,613,333); DeferredRevenue=@(4174,3492,1402)
    CFO=@(3058,5638,1499); Acquisitions=@(108,0,56); OtherReinvestment=@(104,1177,123)
    ManagementCapex=@(14886,30650,6645); CapitalizedInterest=@(182,230,98)
}
$bs = @{
    Cash=4.122d; ShortTermSecurities=.062d; PrivateInvestment=.356d; Restricted=2.282d
    AR=4.280d; Prepaids=.937d; AP=2.928d; Accrued=5.641d; InterestAccrued=.618d
    DeferredCurrent=2.269d; DeferredLong=7.733d; OtherCurrent=2.015d; ResidualCurrent=.100d
    PPENet=56.778d; CIP=9.339d; ROU=18.922d; Lease=18.697d; Goodwill=1.101d; Intangible=.233d
    OtherAssets=2.764d; DeferredTax=.332d; OtherLong=.319d; Equity=4.025d
    BookDebt=46.873d; FaceDebt=47.505d; FinanceLease=.649d; TotalAssets=91.481d; TotalLiabilities=87.456d
}
$minCash = 3d
$stub = @{
    GuidanceRevenue=13.15d; NineMonthRevenue=8.314d; DecARR=20.50d; DecCapex=2.45d
    Capex=5d; BookDep=1.55d; Amort=.008d; EBIT=.36d; Q4Interest=1.10d; Tax=.02d
    AR=.40d; Prepaids=.10d; AP=.60d; Advances=1.50d; Other=.25d; CIP=9d; Lease=20.90d; LeaseNet=.19d
}
$openingEquipmentShare = .84d
$openingWeights = @(.05d,.20d,.75d)
$openingLives = @(2.50d,4.25d,5.50d)
$openingSiteLife = 8.50d
$cipRatios = @(.20d,.17d,.15d,.12d,.10d,.09d,.085d,.08d,.08d,.08d)
$amortization = @(.046d,.043d,.043d,.023d,.012d,.010d,.008d,.006d,.004d,0d)
$renewal = @(.15d,.40d,.50d,.30d,.10d,0d,0d,0d,0d,0d)
$siteRevision = @(0d,.002d,.004d,.006d,.008d,.010d,.012d,.012d,.012d,.012d)
$fadeYear = 7
$loanInterestLimit = .30d
$creditLimit = .75d
$nolLimit = .80d
$normalTax = .24d
$federalTax = .21d
$taxFloor = .002d
$openingNOL = 4.3d
$openingCredits = .063d
$domesticFleetFraction = .89d
$qualifiedEquipmentFraction = $domesticFleetFraction*$DomesticEquipmentEligibility
$ppAndETaxLiability2025 = 1.330d
$netInServicePPE2025 = 30.557d - 9.376d
$capitalizedInterestOnCIP = .03d

$cases = @(
    @{
        ID='A'; Name='Workflow Franchise'; P=.20d; G=.03d; Equipment=.80d
        GW=@(2.20,3.10,3.90,4.55,5.15,5.65,6.05,6.40,6.65,6.85)
        Yield=@(13.2,13.5,13.7,14,14.2,14.4,14.4,14.4,14.4,14.4)
        Spend=@(38.05,38,35,33,32,31,30,30.5,32.2,34.1)
        Advances=@(20,24,28,30,31,31,31,30,29,28)
        AR=@(.23,.22,.21,.20,.19,.18,.18,.18,.18,.18)
        AP=@(.27,.25,.23,.21,.19,.18,.17,.16,.16,.16)
        Rent=@(.174,.175,.175,.176,.178,.178,.179,.180,.180,.180)
        Site=@(.092,.099,.106,.113,.119,.123,.126,.128,.130,.132)
        Platform=@(.038,.043,.048,.052,.055,.058,.060,.061,.062,.063)
        RD=@(.034,.036,.038,.040,.042,.044,.046,.047,.048,.049)
        Sales=@(.018,.020,.022,.024,.026,.027,.028,.029,.030,.031)
        GA=@(.030,.029,.029,.030,.030,.030,.031,.031,.031,.031)
        SBC=@(.043,.040,.037,.035,.034,.034,.034,.034,.034,.034)
        Other=@(.90,.90,.70,.60,.50,.40,.35,.30,.25,.20)
        Interest=@(.083,.082,.080,.078,.076,.074,.073,.072,.071,.070)
    },
    @{
        ID='B'; Name='Independent Supplier'; P=.40d; G=.025d; Equipment=.84d
        GW=@(2.10,2.90,3.55,4.05,4.45,4.75,4.97,5.16,5.32,5.48)
        Yield=@(12.7,12.8,12.8,12.65,12.50,12.40,12.35,12.30,12.25,12.25)
        Spend=@(34.85,34,32,29,27,26,25,25.7,27.1,28.9)
        Advances=@(19,21,23,23,23,23,22.5,22,21.5,21.5)
        AR=@(.23,.22,.21,.20,.19,.18,.18,.18,.18,.18)
        AP=@(.27,.25,.23,.21,.19,.18,.17,.16,.16,.16)
        Rent=@(.180,.181,.181,.181,.182,.183,.184,.185,.185,.185)
        Site=@(.096,.103,.109,.114,.118,.121,.124,.125,.126,.127)
        Platform=@(.035,.037,.040,.042,.044,.045,.046,.046,.047,.047)
        RD=@(.033,.033,.034,.034,.034,.034,.034,.034,.034,.034)
        Sales=@(.017,.018,.020,.021,.022,.022,.023,.023,.023,.023)
        GA=@(.031,.030,.028,.027,.027,.027,.026,.026,.026,.026)
        SBC=@(.043,.040,.037,.034,.032,.031,.030,.029,.028,.028)
        Other=@(.80,.70,.60,.45,.35,.30,.25,.20,.18,.15)
        Interest=@(.085,.085,.084,.083,.081,.079,.078,.077,.076,.075)
    },
    @{
        ID='C'; Name='Contract Runoff'; P=.20d; G=.02d; Equipment=.87d
        GW=@(2.00,2.55,2.90,3.02,2.98,2.82,2.66,2.58,2.58,2.63)
        Yield=@(12,12,11.8,11.25,10.75,10.4,10.2,10.2,10.25,10.35)
        Spend=@(31.05,27,19,14,10,8,7.8,8.4,9.3,10.8)
        Advances=@(17.5,17.5,16,14.5,12.5,10.5,8.5,7.5,7,7)
        AR=@(.24,.23,.22,.21,.20,.19,.18,.18,.18,.18)
        AP=@(.28,.25,.22,.19,.17,.16,.16,.16,.16,.16)
        Rent=@(.185,.195,.215,.226,.232,.233,.226,.215,.205,.200)
        Site=@(.101,.113,.125,.136,.145,.149,.148,.141,.137,.134)
        Platform=@(.035,.038,.041,.043,.045,.046,.047,.048,.049,.050)
        RD=@(.034,.035,.036,.036,.035,.034,.032,.031,.030,.029)
        Sales=@(.018,.019,.020,.021,.021,.021,.020,.020,.019,.019)
        GA=@(.035,.036,.038,.039,.039,.038,.036,.035,.034,.034)
        SBC=@(.044,.042,.040,.038,.036,.034,.031,.029,.027,.025)
        Other=@(.65,.35,.15,0,-.15,-.20,-.20,-.15,0,.10)
        Interest=@(.087,.091,.095,.095,.093,.090,.087,.084,.082,.080)
    }
)
$distress = @{
    ID='D'; Name='Creditor Restructuring'; P=.20d; Year=2
    InService=.56d; CIP=.30d; Receivables=.75d; Prepaids=.20d; Other=.25d; Intangible=.10d; Private=.45d
    Refund=.45d; AdditionalLeaseClaims=5d; Administration=1.50d
}

function Assert-Near([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual-$expected) -gt .000000001d) { throw "$label differs: $actual vs $expected" }
}
function Positive([decimal]$x) { return [math]::Max(0d,$x) }
function WorkingCapital($x) { return $x.Cash + $x.AR + $x.Prepaids - $x.AP - $x.Advances }
function OperatingCapital($x) {
    return $x.Equipment + $x.Site + $x.CIP + $x.Intangible + $bs.Goodwill + $x.Other + $x.Restricted + $x.LeaseNet + (WorkingCapital $x)
}

# Check a known decimal discount before the valuations.
$known = 1d
foreach ($period in 1..2) { $known *= 1.10d }
Assert-Near (121d/$known) 100d 'Known discount'
$ttm = [ordered]@{}
foreach ($line in $history.Keys) {
    $pair = $history[$line]
    $ttm[$line] = [decimal]$pair[0] + [decimal]$pair[1] - [decimal]$pair[2]
}
$ttm.WCInvestment = -($ttm.Receivables+$ttm.PrepaidOther+$ttm.Payables+$ttm.DeferredRevenue)
$ttm.CFOlessCapex = $ttm.CFO - $ttm.Capex

# Independently reconcile the filed assets and liabilities, then adjust to an operating presentation.
$customerFunding = $bs.DeferredCurrent+$bs.DeferredLong+$bs.OtherCurrent-$bs.ResidualCurrent
$sumAssets = $bs.Cash+$bs.ShortTermSecurities+$bs.Restricted+$bs.AR+$bs.Prepaids+$bs.PPENet+$bs.ROU+$bs.Goodwill+$bs.Intangible+$bs.OtherAssets
$sumLiabilities = $bs.AP+$bs.Accrued+$bs.BookDebt+$bs.FinanceLease+$customerFunding+$bs.Lease+$bs.ResidualCurrent+$bs.DeferredTax+$bs.OtherLong
Assert-Near $sumAssets $bs.TotalAssets 'Filed assets'
Assert-Near $sumLiabilities $bs.TotalLiabilities 'Filed liabilities'
Assert-Near ($sumLiabilities+$bs.Equity) $sumAssets 'Filed balance sheet'
$marketableExcess = $bs.Cash+$bs.ShortTermSecurities-$minCash
$bookExcess = $marketableExcess+$bs.PrivateInvestment
$excess = $marketableExcess+.50d*$bs.PrivateInvestment
$carryingDebt = $bs.BookDebt+$bs.FinanceLease
$bookCapital = $carryingDebt+$bs.Equity+$bs.InterestAccrued-$bookExcess
$L = $carryingDebt/$bookCapital
$decRevenue = $stub.DecARR/12
$q4Revenue = $stub.GuidanceRevenue-$stub.NineMonthRevenue
$stubNI = $stub.EBIT-$stub.Q4Interest*2/3-$stub.Tax
$opening = @{
    Equipment=($bs.PPENet-$bs.CIP+$stub.Capex-$stub.BookDep+$bs.CIP-$stub.CIP)*$openingEquipmentShare
    Site=($bs.PPENet-$bs.CIP+$stub.Capex-$stub.BookDep+$bs.CIP-$stub.CIP)*(1-$openingEquipmentShare)
    CIP=$stub.CIP; Intangible=$bs.Intangible-$stub.Amort; Restricted=$bs.Restricted
    Other=$bs.OtherAssets-$bs.PrivateInvestment-$bs.ResidualCurrent-$bs.DeferredTax-$bs.OtherLong+$stub.Other
    LeaseNet=$stub.LeaseNet; Lease=$stub.Lease; Cash=$minCash; AR=$bs.AR+$stub.AR; Prepaids=$bs.Prepaids+$stub.Prepaids
    AP=$bs.AP+$bs.Accrued-$bs.InterestAccrued+$stub.AP; Advances=$customerFunding+$stub.Advances
    Equity=$bs.Equity-$bookExcess-($bs.FaceDebt-$bs.BookDebt)+$stubNI
}
$openingCapital = OperatingCapital $opening
$openingDebt = $bs.FaceDebt+$bs.FinanceLease+($openingCapital-$bookCapital)-$stubNI
$opening.Debt = $openingDebt
Assert-Near ($openingDebt+$opening.Equity+$bs.InterestAccrued) $openingCapital 'Opening capital'

# Sum applicable half-year vintage charges directly. No dependency on Model's schedule or functions.
function VintageCharge([decimal]$basis,[decimal]$life,[decimal]$elapsed,[decimal]$serviceThisYear) {
    return $basis/$life*[math]::Min($serviceThisYear,(Positive ($life-$elapsed)))
}
function DiscountTaxAttributes([decimal]$taxBase,[decimal]$rawInterest,[decimal]$deductionLimit,[decimal]$sales,
    [decimal]$g,[decimal]$discount,[decimal]$nol,[decimal]$credits,[decimal]$interestBank,[bool]$cashBasis,[decimal]$otherTax) {
    $periodFactor=1d
    $scale=1d
    $total=0d
    for ($t=1; $t -le 100 -and $nol+$credits+$interestBank -gt 0; $t++) {
        $periodFactor *= 1+$discount
        $ordinaryAllowance = [math]::Min($rawInterest,$deductionLimit)*$scale
        $bankUsed = [math]::Min($interestBank,$deductionLimit*$scale-$ordinaryAllowance)
        $interestBank -= $bankUsed
        $ordinaryTaxable = $taxBase*$scale
        $taxableAfterInterest = $ordinaryTaxable-$bankUsed
        $useNOL = [math]::Min($nol,(Positive ($taxableAfterInterest*$nolLimit)))
        $nol -= $useNOL
        $useCredit = [math]::Min($credits,(Positive (($taxableAfterInterest-$useNOL)*$federalTax*$creditLimit)))
        $credits -= $useCredit
        if ($cashBasis) {
            $ordinaryTax = $otherTax*$scale + $federalTax*(Positive $ordinaryTaxable)
            $cashTax = $otherTax*$scale + (Positive (($taxableAfterInterest-$useNOL)*$federalTax-$useCredit))
        } else {
            $minimum = $sales*$scale*$taxFloor
            $ordinaryTax = [math]::Max($minimum,$ordinaryTaxable*$normalTax)
            $cashTax = [math]::Max($minimum,($taxableAfterInterest-$useNOL)*$normalTax-$useCredit)
        }
        $total += ($ordinaryTax-$cashTax)/$periodFactor
        $scale *= 1+$g
    }
    return $total
}

function ValueGoingConcern($case,[decimal]$discount,[string]$sensitivity,[bool]$moatGate,[bool]$fixedRent,[bool]$cashBasis,[bool]$netCapitalizedInterest) {
    $begin = $opening.Clone()
    $equipmentVintages = @()
    $siteVintages = @()
    $years = @()
    $factor = 1d
    $pv = 0d
    $nol = $openingNOL
    $credits = $openingCredits
    $interestBank = 0d
    $funding = 0d
    for ($p=0; $p -lt 10; $p++) {
        $yield = [decimal]$case.Yield[$p]
        $oldRevenue = [decimal]$case.GW[$p]*$yield
        $siteRatio = [decimal]$case.Site[$p]
        if ($case.ID -in @('A','B')) { $yield += $renewal[$p] }
        if ($case.ID -eq 'A') { $siteRatio -= $siteRevision[$p] }
        $sales = [decimal]$case.GW[$p]*$yield
        $capex = [decimal]$case.Spend[$p]
        if ($p -eq 0) {
            $sales = $decRevenue+$sales*11/12
            $oldRevenue = $decRevenue+$oldRevenue*11/12
            $capex += $stub.DecCapex
        }
        $ratioIndex = $p
        $fade = $sensitivity -eq 'PreFade' -and $p -ge $fadeYear
        if ($fade) {
            $ratioIndex = $fadeYear-1
            $anchor = $years[$ratioIndex]
            $capex = $sales*$anchor.Capex/$anchor.Revenue
        }
        $closingCIP = $capex*$cipRatios[$ratioIndex]
        $placed = $capex+$begin.CIP-$closingCIP
        $newEquipment = $placed*$case.Equipment
        $equipmentVintages += $newEquipment
        $siteVintages += $placed-$newEquipment
        $originalEquipmentDep = 0d
        for ($j=0; $j -lt $openingWeights.Count; $j++) {
            $originalEquipmentDep += VintageCharge ($opening.Equipment*$openingWeights[$j]) $openingLives[$j] $p 1d
        }
        $equipmentDep = $originalEquipmentDep
        $siteDep = VintageCharge $opening.Site $openingSiteLife $p 1d
        for ($j=0; $j -le $p; $j++) {
            $age = 0d
            $service = .5d
            if ($j -lt $p) { $age = [decimal]($p-$j)-.5d; $service = 1d }
            $equipmentDep += VintageCharge $equipmentVintages[$j] 6d $age $service
            $siteDep += VintageCharge $siteVintages[$j] 10d $age $service
        }
        $amort = [math]::Min($amortization[$p],$begin.Intangible-.030d)
        if ($fade) {
            $propertyDep = $sales*$anchor.DA/$anchor.Revenue-$amort
            $equipmentDep = $propertyDep*$equipmentDep/($equipmentDep+$siteDep)
            $siteDep = $propertyDep-$equipmentDep
        }
        $da = $equipmentDep+$siteDep+$amort
        $rentBasis = $sales
        if ($fixedRent) { $rentBasis = $oldRevenue }
        $rent = $rentBasis*[decimal]$case.Rent[$p]
        $otherRatio = $siteRatio+[decimal]$case.Platform[$p]+[decimal]$case.RD[$p]+[decimal]$case.Sales[$p]+[decimal]$case.GA[$p]+[decimal]$case.SBC[$p]
        $ebit = $sales*(1-$otherRatio)-$rent-$da
        if ($fade) { $ebit = $sales*$anchor.EBIT/$anchor.Revenue }
        $grossInterest = $begin.Debt*[decimal]$case.Interest[$p]
        $capitalizedInterest = 0d
        if ($netCapitalizedInterest) { $capitalizedInterest=[math]::Min($grossInterest,$capitalizedInterestOnCIP*($begin.CIP+$closingCIP)/2) }
        $interest = $grossInterest-$capitalizedInterest
        $interestDeductible = [math]::Min($interest+$interestBank,(Positive (($ebit+$da)*$loanInterestLimit)))
        $interestBank += $interest-$interestDeductible
        $preAdjustmentTaxable = $ebit-$interestDeductible
        $taxable = $preAdjustmentTaxable
        $taxDepAdjustment = 0d
        if ($cashBasis) {
            # Reconcile immediate eligible domestic equipment write-offs with book D&A.
            # Opening book-to-tax basis uses the disclosed FY25 PP&E tax liability ratio.
            $gapFraction = ($ppAndETaxLiability2025/$federalTax)/$netInServicePPE2025
            $taxDepAdjustment = $qualifiedEquipmentFraction*($newEquipment-$equipmentDep+$originalEquipmentDep) - $originalEquipmentDep*$gapFraction
            $taxable = $domesticFleetFraction*$preAdjustmentTaxable-$taxDepAdjustment
        }
        $deductNOL = [math]::Min($nol,(Positive ($taxable*$nolLimit)))
        $nol += (Positive (-$taxable))-$deductNOL
        $deductCredit = [math]::Min($credits,(Positive (($taxable-$deductNOL)*$federalTax*$creditLimit)))
        $credits -= $deductCredit
        $minTax = $taxFloor*$sales
        $tax = [math]::Max($minTax,($taxable-$deductNOL)*$normalTax-$deductCredit)
        if ($cashBasis) {
            $otherTax = [math]::Max($minTax,(Positive ($preAdjustmentTaxable*($normalTax-$federalTax*$domesticFleetFraction))))
            $tax = $otherTax+(Positive (($taxable-$deductNOL)*$federalTax-$deductCredit))
        }
        $ni = $ebit-$interest-$tax
        $end = @{
            Equipment=$begin.Equipment+$newEquipment-$equipmentDep
            Site=$begin.Site+$placed-$newEquipment-$siteDep; CIP=$closingCIP; Intangible=$begin.Intangible-$amort
            Restricted=[math]::Max($bs.Restricted,.03d*$sales); Other=$begin.Other+[decimal]$case.Other[$p]
            LeaseNet=$begin.LeaseNet*.70d; Lease=6d*$rent; Cash=[math]::Max($minCash,.06d*$sales)
            AR=$sales*[decimal]$case.AR[$ratioIndex]; Prepaids=$sales*.035d
            AP=$sales*[decimal]$case.AP[$ratioIndex]; Advances=[decimal]$case.Advances[$p]
        }
        if ($fade) { $end.Cash=$anchor.Cash*$sales/$anchor.Revenue; $end.Advances=$anchor.Advances*$sales/$anchor.Revenue }
        $wc = WorkingCapital $end
        if ($fade) {
            Assert-Near ($ebit/$sales) $anchor.Margin 'Pre-fade operating margin'
            Assert-Near ($capex/$sales) ($anchor.Capex/$anchor.Revenue) 'Pre-fade capex'
            Assert-Near ($da/$sales) ($anchor.DA/$anchor.Revenue) 'Pre-fade D&A'
            Assert-Near ($wc/$sales) ($anchor.WC/$anchor.Revenue) 'Pre-fade operating working capital'
        }
        $wcInvestment = $wc-(WorkingCapital $begin)
        $otherInvestment = $end.Other+$end.Restricted+$end.LeaseNet-$begin.Other-$begin.Restricted-$begin.LeaseNet
        $invest = $capex-$da+$wcInvestment+$otherInvestment
        $draw = $L*$invest
        if ($sensitivity -eq 'NoNew') { $draw=[math]::Min(0d,$draw) }
        $draw = [math]::Max(-$begin.Debt,$draw)
        $owner = $ni-$invest+$draw
        $end.Debt=$begin.Debt+$draw
        $end.Equity=$begin.Equity+$ni-$owner
        $capital = OperatingCapital $end
        Assert-Near ($end.Debt+$end.Equity+$bs.InterestAccrued) $capital "$($case.ID) P$($p+1) balance sheet"
        Assert-Near ($capital-(OperatingCapital $begin)) $invest "$($case.ID) P$($p+1) investment"
        $factor *= 1+$discount
        $pv += $owner/$factor
        $funding += Positive (-$owner)
        $years += [pscustomobject]@{
            Period=$p+1; End=$date.AddYears($p+1).ToString('yyyy-MM-dd'); Revenue=$sales; Rent=$rent; SiteCost=$sales*$siteRatio
            EBIT=$ebit; Margin=$ebit/$sales; DA=$da; EquipmentDA=$equipmentDep; EquipmentPlaced=$newEquipment
            Interest=$interest; CapitalizedInterest=$capitalizedInterest; Tax=$tax; NOL=$nol; Credits=$credits; TaxDepAdjustment=$taxDepAdjustment; NI=$ni
            Capex=$capex; CIP=$closingCIP; WC=$wc; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; Invest=$invest; Draw=$draw
            OtherOperatingStock=$wc+$end.Other+$end.Restricted+$end.LeaseNet
            DomesticInterestCarry=$interestBank*$domesticFleetFraction
            OwnerCF=$owner; PV=$owner/$factor; Cash=$end.Cash; Advances=$end.Advances; Capital=$capital; Debt=$end.Debt; Equity=$end.Equity
        }
        $begin=$end
    }
    $last=$years[-1]
    $g=$case.G
    $return=$discount
    if ($case.ID -eq 'A' -and -not $moatGate) { $return=.12d }
    $sales11=$last.Revenue*(1+$g)
    $ebit11=$last.EBIT*(1+$g)
    $da11=$last.DA*(1+$g)
    $nopat=$ebit11*(1-$normalTax)
    $newInvestment=$g/$return*$nopat
    $capex11=$da11+$newInvestment-$g*($last.WC+$begin.Other+$begin.Restricted+$begin.LeaseNet)
    $interest11=$begin.Debt*[decimal]$case.Interest[9]
    $capitalizedInterest11=0d
    if ($netCapitalizedInterest) {
        $capitalizedInterest11=[math]::Min($interest11,$capitalizedInterestOnCIP*$begin.CIP*(1+$g/2))
        $interest11-=$capitalizedInterest11
    }
    $deduction11=Positive (($ebit11+$da11)*$loanInterestLimit)
    $interestEligible=[math]::Min($interest11,$deduction11)
    $recurringTaxBase=$ebit11-$interestEligible
    $terminalOtherTax=0d
    $taxDelta11=0d
    $scaledInterest11=$interest11
    $terminalInterestBank=$interestBank
    if ($cashBasis) {
        $placed11=$capex11-$g*$begin.CIP
        $taxDelta11=$qualifiedEquipmentFraction*($placed11*$case.Equipment-$last.EquipmentDA*(1+$g))
        $terminalOtherTax=[math]::Max($taxFloor*$sales11,(Positive ($recurringTaxBase*($normalTax-$federalTax*$domesticFleetFraction))))
        $recurringTaxBase=$domesticFleetFraction*$recurringTaxBase-$taxDelta11
        $deduction11 *= $domesticFleetFraction
        $scaledInterest11 *= $domesticFleetFraction
        $terminalInterestBank *= $domesticFleetFraction
    }
    $normalTax11=[math]::Max($taxFloor*$sales11,$recurringTaxBase*$normalTax)
    if ($cashBasis) { $normalTax11=$terminalOtherTax+$federalTax*(Positive $recurringTaxBase) }
    $tail = DiscountTaxAttributes $recurringTaxBase $scaledInterest11 $deduction11 $sales11 $g $discount $nol $credits $terminalInterestBank $cashBasis $terminalOtherTax
    $cashTax11=$normalTax11-($discount-$g)*$tail
    $ni11=$ebit11-$interest11-$cashTax11
    $borrow11=$L*$newInvestment
    if ($sensitivity -eq 'NoNew') { $borrow11=[math]::Min(0d,$borrow11) }
    $owner11=$ni11-$newInvestment+$borrow11
    Assert-Near ($capex11-$da11+$g*($last.WC+$begin.Other+$begin.Restricted+$begin.LeaseNet)) $newInvestment 'Terminal investment bridge'
    Assert-Near ($newInvestment*$return) ($g*$nopat) 'Terminal reinvestment and NOPAT'
    $terminal=$owner11/($discount-$g)
    $pvt=$terminal/$factor
    $raw=($pv+$pvt+$excess)/$shares
    return [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.P; Annual=$years; Rate=$discount; G=$g; R=$return; NOPAT11=$nopat
        TerminalInvestment=$newInvestment; TerminalCapex=$capex11; TerminalDA=$da11; TerminalDebtDraw=$borrow11; TerminalCash=$owner11
        TerminalRevenue=$sales11; TerminalEBIT=$ebit11; TerminalInterest=$interest11
        TerminalCapitalizedInterest=$capitalizedInterest11; TerminalNI=$ni11
        TerminalTax=$normalTax11; TerminalTaxEquivalent=$cashTax11; TaxDepAdjustment11=$taxDelta11; Tail=$tail
        TerminalInterestBank=$terminalInterestBank
        Terminal=$terminal; PVTerminal=$pvt; PVExplicit=$pv; Funding=$funding; Raw=$raw; Value=(Positive $raw)
    }
}

$assetProceeds = ($bs.PPENet-$bs.CIP)*$distress.InService+$bs.CIP*$distress.CIP+$bs.AR*$distress.Receivables+
    $bs.Prepaids*$distress.Prepaids+$bs.Cash+$bs.ShortTermSecurities+$bs.Restricted+
    ($bs.OtherAssets-$bs.PrivateInvestment)*$distress.Other+$bs.Intangible*$distress.Intangible+$bs.PrivateInvestment*$distress.Private
$priorityClaims = $bs.FaceDebt+$bs.FinanceLease+$bs.AP+$bs.Accrued+$customerFunding*$distress.Refund+
    $distress.AdditionalLeaseClaims+$bs.ResidualCurrent+$bs.OtherLong+$distress.Administration
$distressDiscount=1d
foreach ($period in 1..$distress.Year) { $distressDiscount *= 1+$rate }
$distressRaw=($assetProceeds-$priorityClaims)/$distressDiscount/$shares
$D=[pscustomobject]@{ID='D'; Name=$distress.Name; Probability=$distress.P; Proceeds=$assetProceeds; Claims=$priorityClaims; Raw=$distressRaw; Value=(Positive $distressRaw)}

function Run-Valuation([bool]$moatGate,[bool]$fixedRent,[bool]$cashBasis,[bool]$netCapitalizedInterest) {
    $values = @(foreach ($case in $cases) { ValueGoingConcern $case $rate 'Base' $moatGate $fixedRent $cashBasis $netCapitalizedInterest }) + @($D)
    $weighted = 0d
    $total = 0d
    foreach ($value in $values) { $total += $value.Probability; $weighted += $value.Probability*$value.Value }
    Assert-Near $total 1d 'Probability total'
    return [pscustomobject]@{Values=$values; Weighted=$weighted}
}

$before = Run-Valuation $false $false $false $false
$afterR1 = Run-Valuation $true $false $false $false
$afterR2 = Run-Valuation $true $true $false $false
$afterR3 = Run-Valuation $true $true $true $false
$corrected = Run-Valuation $true $true $true $true
function Run-Sensitivities([bool]$correctedInputs) {
    foreach ($case in $cases) {
        $minus=ValueGoingConcern $case ($rate-.01d) 'Base' $correctedInputs $correctedInputs $correctedInputs $correctedInputs
        $plus=ValueGoingConcern $case ($rate+.01d) 'Base' $correctedInputs $correctedInputs $correctedInputs $correctedInputs
        $noNew=ValueGoingConcern $case $rate 'NoNew' $correctedInputs $correctedInputs $correctedInputs $correctedInputs
        $preFade=ValueGoingConcern $case $rate 'PreFade' $correctedInputs $correctedInputs $correctedInputs $correctedInputs
        [pscustomobject]@{ID=$case.ID; Minus=$minus; Plus=$plus; NoNew=$noNew; PreFade=$preFade}
    }
}
$originalSensitivities = @(Run-Sensitivities $false)
$sensitivities = @(Run-Sensitivities $true)
$peer2024=1.485366d+.004645d-.202955d-.428446d
$peer2025=1.295762d+.130514d-.028690d-.254475d
$peerROIC=.156989d*(1-$normalTax)/(($peer2024+$peer2025)/2)
$result = [pscustomobject]@{
    Date=$date; Rate=$rate; Shares=$shares; L=$L; OpeningCapital=$openingCapital; OpeningDebt=$openingDebt
    Excess=$excess; TTM=$ttm; Q4Revenue=$q4Revenue; StubRevenue=$q4Revenue-$decRevenue; DecRevenue=$decRevenue
    PeerROIC=$peerROIC; Before=$before; AfterR1=$afterR1; AfterR2=$afterR2; AfterR3=$afterR3; Corrected=$corrected
    OriginalSensitivities=$originalSensitivities; Sensitivities=$sensitivities
}
if ($AsObject) { $result } else {
    $result | Format-List Date,Rate,Shares,L,OpeningCapital,OpeningDebt,Excess,Q4Revenue,StubRevenue,DecRevenue,PeerROIC
    $ttm.GetEnumerator() | Format-Table Key,Value -AutoSize
    $labels = @('Reinforce replication','R1 return gate','R2 fixed rent','R3 cash tax basis','R4 capitalized interest')
    $stages = @($before,$afterR1,$afterR2,$afterR3,$corrected)
    for ($index=0; $index -lt $stages.Count; $index++) {
        $stage = $stages[$index]
        "$($labels[$index]) weighted USD/share: $($stage.Weighted.ToString('F6'))"
        $stage.Values | Format-Table ID,Probability,@{L='Value';E={$_.Value.ToString('F4')}},@{L='Raw';E={$_.Raw.ToString('F4')}}
    }
    foreach ($value in ($corrected.Values | Where-Object { $_.ID -ne 'D' })) {
        "Corrected $($value.ID) in USD billions"
        $value.Annual | Format-Table Period,@{L='Revenue';E={$_.Revenue.ToString('F3')}},
            @{L='Net inv.';E={$_.Invest.ToString('F3')}},@{L='Net borrowing';E={$_.Draw.ToString('F3')}},
            @{L='Owner cash';E={$_.OwnerCF.ToString('F3')}},@{L='Capital';E={$_.Capital.ToString('F3')}} -AutoSize
        $value | Format-List G,R,NOPAT11,TerminalInvestment,TerminalCash,PVExplicit,PVTerminal,Funding
    }
    $sensitivities | ForEach-Object {
        [pscustomobject]@{ID=$_.ID; Minus=$_.Minus.Raw.ToString('F4'); Plus=$_.Plus.Raw.ToString('F4'); NoNew=$_.NoNew.Raw.ToString('F4'); PreFade=$_.PreFade.Raw.ToString('F4')}
    } | Format-Table -AutoSize
}
