param([switch]$Full)

# Inputs transcribed from the filed sources and 03-model.md. This script does
# not execute the model or use any row of its forecast schedules.
$ErrorActionPreference = 'Stop'
$rf = [decimal]'.0493'
$erp = [decimal]'.0441'
$valuation = [datetime]'2026-11-30'
$quarterEnd = [datetime]'2026-09-27'
$spin = [datetime]'2027-06-30'
$basic = [decimal]'2.407310266'
$options = [decimal]'.0951'
$optionsRepurchased = [decimal]'.0561'
$prob = [ordered]@{A=[decimal]'.50'; B=[decimal]'.20'; C=[decimal]'.20'; D=[decimal]'.08'; E=[decimal]'.02'}
$sepDebt = [decimal]'2.70'
$sepAssets = [decimal[]]@(.35,2.20,5.00,.50)
$currentSecurities = [decimal]'.318'
$quotedEquities = [decimal]'.824'
$cashFiled = [decimal]'16.910'
$bankDebt = [decimal]'8.852' + [decimal]'35.799'
$regCash = [decimal]'5.000'
$otherAssets = [decimal]'15.096'
$bookEquity = [decimal]'81.529'
$bookTotalAssets = [decimal]'197.425'
$deferredTaxAssets = [decimal]'6.748'
$currentLiabs = [decimal]'55.457'
$currentLegacy = [decimal]'4.9'
$totalLegacy = [decimal]'9.9'
$grossWorkingAssets = [decimal]'18.987' + [decimal]'15.377' + [decimal]'4.759'
$fixedAssets = [decimal]'24.104'
$paidIntangibles = [decimal]'46.652' + [decimal]'48.474'
$repurchases = [decimal]'1.10'
$dividend = [decimal]'1.34'
$sbcRate = [decimal]'.014'
$salesGuide = [decimal]'101.20'
$drugNineTotal = [decimal]'48.567'
$deviceNineTotal = [decimal]'26.204'
$q4Drug = [decimal]'17.340'
$q4GrossDrug = [decimal]'.740'
$q4SellDrug = [decimal]'.190'
$q4RDD = [decimal]'.185'
$q4GrossDevice = [decimal]'.572'
$q4SellDevice = [decimal]'.336'
$q4RDDevice = [decimal]'.084'
$q4Corp = [decimal]'.011'
$q4DebtRate = [decimal]'.024'
$q4Tax = [decimal]'.175'
$q4Cost = [decimal]'.25'
$q4Capex = [decimal]'1.90'
$q4PpeDep = [decimal]'.87'
$q4Amort = [decimal]'1.27'
$q4WC = [decimal]'.20'
$q4License = [decimal]'.80'
$q3Sales = [decimal]'25.399'
$q3Gross = [decimal]'17.302'
$q3SGA = [decimal]'6.285'
$q3RD = [decimal]'4.652'
$q3Firefly = [decimal]'.964'
$q3TariffRecovery = [decimal]'.200'
$adjustedEPSGuide = [decimal]'11.10'
$nineMonthAdjustedEPS = [decimal]'8.19'
$netInterestGuidanceMid = [decimal]'.175'
$nineMonthNetInterest = [decimal]'.136'
$ollin = [decimal]'2.20'
$sailBefore = [decimal]'2.60'
$sailExact = [decimal]'2.58'
$beforeFireflyResidual = [decimal]'.70'
$firefly27AfterTaxEPS = [decimal]'.08'
$sailPotentialMilestones = [decimal]'.14'
$fy24Peer = [decimal[]]@(2.3489,16.5296,8.83)
$fy25Peer = [decimal[]]@(2.9455,17.9417,9.03)
$peerMinCash = [decimal]'.50'
$peerTax = [decimal]'.21'
$historicalCapitalRows = @(
    [decimal[]]@(68.774,29.332,22.927,4.25,21.207),
    [decimal[]]@(71.490,36.634,24.522,4.45,20.804),
    [decimal[]]@(81.544,47.933,20.102,4.70,25.287)
)

# Segment pools in order DARZALEX, TREMFYA, STELARA, growth drugs,
# remaining drugs, electrophysiology, remaining devices and Orthopaedics.
$nineProducts = [decimal[]]@(12.410,6.050,2.112,7.636,0,4.509,0,7.146)
$fourthProducts = [decimal[]]@(4.45,2.50,.60,2.90,0,1.57,0,2.45)
$renewalGrowth = @(
    [decimal[]]@(.12,.085,.045,-.05,-.12,-.09,-.055,-.03,-.02,-.01),
    [decimal[]]@(.25,.18,.13,.085,.03,-.045,-.045,-.02,-.005,.01),
    [decimal[]]@(.17,.145,.125,.105,.085,.072,.06,.05,.042,.035),
    [decimal[]]@(.05,.062,.069,.068,.062,.053,.046,.04,.035,.031)
)
$displacedGrowth = @(
    [decimal[]]@(.10,.05,-.025,-.25,-.28,-.19,-.10,-.055,-.025,-.01),
    [decimal[]]@(.21,.145,.105,.06,.01,-.09,-.075,-.035,-.015,.005),
    [decimal[]]@(.11,.09,.065,.05,.035,.035,.035,.03,.0275,.025),
    [decimal[]]@(.04,.044,.044,.039,.04,.039,.036,.033,.030,.028)
)
$stelara = [decimal[]]@(-.40,-.31,-.22,-.14,-.08,-.04,-.03,-.02,-.015,-.01)
$epRetained = [decimal[]]@(.065,.070,.065,.057,.050,.045,.040,.035,.031,.028)
$epLost = [decimal[]]@(.025,-.025,-.055,-.04,-.017,.002,.012,.018,.020,.021)
$otherDevices = [decimal[]]@(.045,.051,.052,.050,.048,.044,.040,.037,.034,.030)
$orthopaedics = [decimal[]]@(.036,.035,.034,.032,.030,.029,.028,.027,.026,.025)
$drugRenewalCosts = @(
    [decimal[]]@(.741,.744,.747,.744,.738,.737,.738,.740,.741,.742),
    [decimal[]]@(.188,.186,.184,.183,.183,.182,.182,.182,.181,.181),
    [decimal[]]@(.185,.183,.182,.185,.185,.185,.184,.183,.182,.182)
)
$drugLostCosts = @(
    [decimal[]]@(.728,.725,.716,.694,.682,.680,.681,.684,.688,.690),
    [decimal[]]@(.190,.190,.192,.195,.200,.200,.197,.195,.193,.192),
    [decimal[]]@(.188,.190,.193,.198,.200,.200,.197,.193,.190,.188)
)
$deviceRetainCosts = @(
    [decimal[]]@(.572,.577,.581,.586,.588,.589,.590,.591,.591,.591),
    [decimal[]]@(.337,.337,.335,.331,.327,.324,.322,.321,.320,.320),
    [decimal[]]@(.088,.090,.092,.093,.094,.095,.095,.095,.095,.095)
)
$deviceLostCosts = @(
    [decimal[]]@(.565,.555,.547,.540,.539,.539,.541,.543,.545,.548),
    [decimal[]]@(.342,.349,.351,.351,.349,.346,.343,.340,.339,.337),
    [decimal[]]@(.091,.094,.097,.097,.094,.092,.090,.089,.089,.089)
)
$corp = [decimal[]]@(.012,.012,.0115,.011,.0107,.0105,.0103,.0102,.0101,.010)
$separationCosts = [decimal[]]@(.65,.2,0,0,0,0,0,0,0,0)
$taxes = [decimal[]]@(.178,.18,.183,.185,.185,.185,.185,.185,.185,.185)
$claims = [decimal[]]@(4.4,2.5,2.1,1.0,.7,.4,0,0,0,0)
$phases = [ordered]@{
    A=@{g=[decimal]'.025'; target=[decimal]'.1075'; debt=[decimal[]]@(.027,.041)
        capex=[decimal[]]@(.055,.056,.055); da=[decimal[]]@(.081,.076,.064)
        wc=[decimal[]]@(.025,.027,.030); external=[decimal[]]@(.033,.043,.0675)}
    B=@{g=[decimal]'.024'; target=[decimal]0; debt=[decimal[]]@(.028,.042)
        capex=[decimal[]]@(.055,.054,.051); da=[decimal[]]@(.081,.075,.063)
        wc=[decimal[]]@(.026,.029,.033); external=[decimal[]]@(.033,.044,.0735)}
    C=@{g=[decimal]'.0225'; target=[decimal]'.1025'; debt=[decimal[]]@(.029,.043)
        capex=[decimal[]]@(.055,.055,.052); da=[decimal[]]@(.081,.074,.062)
        wc=[decimal[]]@(.026,.031,.036); external=[decimal[]]@(.033,.038,.054)}
    D=@{g=[decimal]'.02'; target=[decimal]0; debt=[decimal[]]@(.030,.045)
        capex=[decimal[]]@(.055,.052,.048); da=[decimal[]]@(.081,.073,.061)
        wc=[decimal[]]@(.027,.033,.039); external=[decimal[]]@(.033,.036,.053)}
}
$spinMargin = [decimal]'.150'
$spinTax = [decimal]'.19'
$spinG = [decimal]'.0225'
$spinCoupon = [decimal]'.050'
$spinWCfraction = [decimal]'.03'
$spinCapex = [decimal]'.05'
$spinDA = [decimal]'.052'
$spinExternal = [decimal]'.023'
$ppeFraction = [decimal]'.033'

# FY25, FY24, FY23, 9M26, 9M25. Filed in USD millions.
$reported = [ordered]@{
    Sales=[decimal[]]@(94193,88821,85159,74771,69629)
    ProductCost=[decimal[]]@(30256,27471,26553,24254,22288)
    Selling=[decimal[]]@(23676,22869,21512,18751,16923)
    RD=[decimal[]]@(14665,17232,15085,11832,10413)
    Impairments=[decimal[]]@(81,211,313,375,0)
    Restructuring=[decimal[]]@(228,234,489,247,144)
    OtherNetExpense=[decimal[]]@(-7209,4694,6634,6405,-7692)
    InterestPaid=[decimal[]]@(971,755,772,770,757)
    InterestIncome=[decimal[]]@(1056,1332,1261,634,819)
    Pretax=[decimal[]]@(32581,16687,15062,12771,27615)
    NIContinued=[decimal[]]@(26804,14066,13326,10979,21688)
    NITotal=[decimal[]]@(26804,14066,35153,10979,21688)
    DA=[decimal[]]@(7503,7339,7486,6080,5492)
    SBC=[decimal[]]@(1354,1176,1162,1115,1045)
    Capex=[decimal[]]@(4832,4424,4543,3732,2995)
    ARuse=[decimal[]]@(1781,406,624,1759,2172)
    InvUse=[decimal[]]@(1450,1128,1323,1152,1404)
    PayableSource=[decimal[]]@(2377,1621,2346,1449,1111)
    OtherAssetUse=[decimal[]]@(6167,-1717,3480,-1421,7653)
    OtherLiabSource=[decimal[]]@(-5697,33,5588,1084,-6196)
    CFO=[decimal[]]@(24530,24266,22791,18850,17221)
    Acquisitions=[decimal[]]@(17541,15146,0,352,14459)
    PurchasedRDCash=[decimal[]]@(385,1783,470,995,385)
    OtherInvestment=[decimal[]]@(162,174,-12,199,99)
    Disposals=[decimal[]]@(720,675,358,88,408)
    AcquiredRDExpense=[decimal[]]@(109,1841,483,964,109)
    DrugSales=[decimal[]]@(60401,56964,54759,48567,44638)
    DeviceSales=[decimal[]]@(33792,31857,30400,26204,24991)
    DrugPBT=[decimal[]]@(22266,18919,18246,16632,17208)
    DevicePBT=[decimal[]]@(4113,3740,4669,3192,3912)
    UnallocatedExpense=[decimal[]]@(-6202,5972,7853,7053,-6495)
    DilutedAverage=[decimal[]]@(2429.4,2429.4,2560.4,2445.8,2424.8)
}

function Total([decimal[]]$values) {
    $sum = [decimal]0
    foreach ($item in $values) { $sum += $item }
    return $sum
}

function Check([decimal]$actual, [decimal]$expected, [string]$label) {
    $difference = $actual - $expected
    if ($difference -lt [decimal]'-.00000001' -or $difference -gt [decimal]'.00000001') {
        throw "$label differs: $actual vs $expected"
    }
}

function WindowDays([datetime]$a, [datetime]$b, [datetime]$c, [datetime]$d) {
    $lo = $a
    $hi = $b
    if ($c -gt $a) { $lo = $c }
    if ($d -lt $b) { $hi = $d }
    if ($hi -le $lo) { return [decimal]0 }
    return [decimal]($hi - $lo).Days
}

function Anchor([decimal[]]$v, [int]$i) {
    if ($i -le 2) { return ($v[0] * (2-$i) + $v[1]*$i) / [decimal]2 }
    return ($v[1] * (9-$i) + $v[2]*($i-2)) / [decimal]7
}

Check ([math]::Round([decimal]100 / ([decimal]'1.1' * [decimal]'1.1'),4)) ([decimal]'82.6446') 'Known discount check'
$rate = $rf + $erp
$shareCount = $basic + $options - $optionsRepurchased
Check (Total @($prob.Values)) 1 'Probability sum'
$trailing = [ordered]@{}
foreach ($key in $reported.Keys) {
    $v = $reported[$key]
    $trailing[$key] = $v[3] + $v[0] - $v[4]
}
$trailing['DilutedAverage'] = $reported.DilutedAverage[0] + [decimal]'.75' *
    ($reported.DilutedAverage[3]-$reported.DilutedAverage[4])
$trailing['OperatingIncome'] = $trailing.Sales - $trailing.ProductCost - $trailing.Selling -
    $trailing.RD - $trailing.Impairments - $trailing.Restructuring
$trailing['WC'] = $trailing.ARuse + $trailing.InvUse - $trailing.PayableSource
$trailing['OtherBalanceSheetCashUse'] = $trailing.OtherAssetUse - $trailing.OtherLiabSource
foreach ($i in 0..4) {
    $earn = $reported.Sales[$i] - $reported.ProductCost[$i] - $reported.Selling[$i] - $reported.RD[$i] -
        $reported.Impairments[$i] - $reported.Restructuring[$i] - $reported.OtherNetExpense[$i] +
        $reported.InterestIncome[$i] - $reported.InterestPaid[$i]
    Check $earn $reported.Pretax[$i] "Earnings source period $i"
    Check ($reported.DrugPBT[$i]+$reported.DevicePBT[$i]-$reported.UnallocatedExpense[$i]) $earn "Segment bridge $i"
    Check ($reported.DrugSales[$i]+$reported.DeviceSales[$i]) $reported.Sales[$i] "Revenue segment bridge $i"
}

$boundaries = @{}
foreach ($fy in 2026..2036) {
    foreach ($offset in -3..3) {
        $date = ([datetime]::new($fy,12,31)).AddDays($offset)
        if ($date.DayOfWeek -eq [DayOfWeek]::Sunday) { $boundaries[$fy] = $date }
    }
}
$initialFyEnd = $boundaries[2026]
$q4days = [decimal]($initialFyEnd-$quarterEnd).Days
$beforeDays = [decimal]($valuation-$quarterEnd).Days
$laterDays = $q4days-$beforeDays
$q4Total = $salesGuide-$drugNineTotal-$deviceNineTotal
$q4Device = $q4Total-$q4Drug
$q4MarginDrug = $q4GrossDrug-$q4SellDrug-$q4RDD
$q4MarginDevice = $q4GrossDevice-$q4SellDevice-$q4RDDevice
$q4OperatingIncome = $q4Drug*$q4MarginDrug+$q4Device*$q4MarginDevice-$q4Total*$q4Corp-$q4Cost
$q4Interest = $bankDebt*$q4DebtRate*$q4days/[decimal]365
$q4CashInterest = $q4Interest - ($netInterestGuidanceMid - $nineMonthNetInterest)
$q4Earnings = ($q4OperatingIncome-$q4Interest)*(1-$q4Tax)
$q4OwnerCash = $q4Earnings+$q4PpeDep+$q4Amort-$q4Capex-$q4WC-$q4License
$q4SbcPortion = $q4Total*$sbcRate*$beforeDays/$q4days
$q4InterestPortion = $q4CashInterest*(1-$q4Tax)*$beforeDays/$q4days
$nineProducts[4] = $drugNineTotal - (Total @($nineProducts[0..3]))
$nineProducts[6] = $deviceNineTotal - $nineProducts[5] - $nineProducts[7]
$fourthProducts[4] = $q4Drug - (Total @($fourthProducts[0..3]))
$fourthProducts[6] = $q4Device - $fourthProducts[5] - $fourthProducts[7]
$periods = @(for ($i=0; $i -lt 10; $i++) {
    $begin = $valuation.AddYears($i)
    $end = $valuation.AddYears($i+1)
    $windows = @(foreach ($fy in 2027..2036) {
        $startFiscal = $boundaries[$fy-1]
        $endFiscal = $boundaries[$fy]
        $overlap = WindowDays $begin $end $startFiscal $endFiscal
        if ($overlap -eq 0) { continue }
        $lastParentDay = $endFiscal
        if ($spin -lt $endFiscal) { $lastParentDay = $spin }
        $parentDays = WindowDays $begin $end $startFiscal $lastParentDay
        [pscustomobject]@{Fy=$fy; Days=$overlap; OrthParent=$parentDays; OrthSeparate=$overlap-$parentDays}
    })
    $stubDays = WindowDays $begin $end $quarterEnd $initialFyEnd
    Check ((Total @($windows.Days))+$stubDays) ([decimal]($end-$begin).Days) "Period $i calendar"
    [pscustomobject]@{End=$end; Fiscal=$windows; Stub=$stubDays/$q4days}
})

function Curves([string]$id) {
    $drugCurves = $displacedGrowth
    $epCurve = $epLost
    if ($id -in @('A','B')) { $drugCurves = $renewalGrowth }
    if ($id -in @('A','C')) { $epCurve = $epRetained }
    $growth = @($drugCurves[0],$drugCurves[1],$stelara,$drugCurves[2],$drugCurves[3],$epCurve,$otherDevices,$orthopaedics)
    $fiscalSales = @{}
    $run = [decimal[]]@(0,0,0,0,0,0,0,0)
    foreach ($item in 0..7) {
        $run[$item] = ($nineProducts[$item]+$fourthProducts[$item])*[decimal]52/[decimal]53
    }
    foreach ($i in 0..9) {
        $next = [decimal[]]@(0,0,0,0,0,0,0,0)
        foreach ($j in 0..7) { $next[$j] = $run[$j]*(1+$growth[$j][$i]) }
        $run = $next
        $fiscalSales[2027+$i] = $next
    }
    foreach ($p in $periods) {
        $sales = [decimal[]]@(0,0,0,0,0,0,0,0)
        foreach ($j in 0..7) { $sales[$j]=$fourthProducts[$j]*$p.Stub }
        $spinSales = [decimal]0
        $spinRate = [decimal]0
        foreach ($w in $p.Fiscal) {
            $annual = $fiscalSales[$w.Fy]
            foreach ($j in 0..6) { $sales[$j] += $annual[$j]*$w.Days/[decimal]364 }
            $sales[7] += $annual[7]*$w.OrthParent/[decimal]364
            $spinSales += $annual[7]*$w.OrthSeparate/[decimal]364
            $spinRate = $annual[7]
        }
        [pscustomobject]@{Sales=$sales; SpinSales=$spinSales; SpinRunRate=$spinRate}
    }
}

function Opening([int]$revision) {
    $extraExcess = [decimal]0
    $openingCashAdjustment = [decimal]0
    if ($revision -ge 2) { $openingCashAdjustment=$q4SbcPortion+$q4InterestPortion }
    if ($revision -ge 3) { $extraExcess=$quotedEquities }
    $grossExcess = $cashFiled+$currentSecurities-$regCash+$extraExcess
    $opCL = $currentLiabs-[decimal]'8.852'-$currentLegacy
    $totalNonCurrentLiab = $bookTotalAssets-$bookEquity-$currentLiabs
    $opLongNet = $deferredTaxAssets+$otherAssets-$extraExcess -
        ($totalNonCurrentLiab-[decimal]'35.799'-($totalLegacy-$currentLegacy))
    $wc = $grossWorkingAssets+$regCash-$opCL
    $capital = $wc+$fixedAssets+$paidIntangibles+$opLongNet
    Check $capital ($bookEquity+$bankDebt-$grossExcess+$totalLegacy) 'Starting classification'
    $balance = [decimal[]]@(
        ($wc+$q4WC*$beforeDays/$q4days),
        ($fixedAssets+($q4Capex-$q4PpeDep)*$beforeDays/$q4days),
        ($paidIntangibles+($q4License-$q4Amort)*$beforeDays/$q4days),
        $opLongNet
    )
    [pscustomobject]@{
        L=$bankDebt/$capital; Capital=$capital; Assets=$balance
        Excess=$grossExcess+$q4OwnerCash*$beforeDays/$q4days+$openingCashAdjustment-$repurchases-$dividend*$basic
    }
}

function PresentValue([string]$id,[int]$revision,[decimal]$costOfEquity,[string]$test) {
    $open = Opening $revision
    $a = [decimal[]]$open.Assets.Clone()
    $s = $phases[$id]
    $discount = [decimal]1
    $oneYearDiscount = [decimal]1 / (1+$costOfEquity)
    $ws = $open.L
    if ($test -eq 'ZeroBorrow') { $ws=[decimal]0 }
    $return = $s.target
    if ($revision -ge 5 -and $id -eq 'A') { $return=$phases.C.target }
    if ($return -eq 0) { $return=$costOfEquity }
    $pdrug=$drugLostCosts
    $pdevice=$deviceLostCosts
    if ($id -in @('A','B')) { $pdrug=$drugRenewalCosts }
    if ($id -in @('A','C')) { $pdevice=$deviceRetainCosts }
    $seq=@(Curves $id)
    $loan=$bankDebt
    $owners=(Total $a)-$loan
    $legalPV=[decimal]0
    $opPV=[decimal]0
    $dePuyPV=[decimal]0
    $dePuyLoan=$sepDebt
    $dePuyWC=$sepAssets[0]
    $fireflyNetAnnual=$firefly27AfterTaxEPS*$shareCount
    $ledger=@(for ($i=0;$i -lt 10;$i++) {
        $p=$periods[$i]
        $q=$p.Stub
        $item=$seq[$i]
        $medicine=Total @($item.Sales[0..4])
        $devices=Total @($item.Sales[5..7])
        $revenue=$medicine+$devices
        $medicinePost=$medicine-$q*$q4Drug
        $devicePost=$devices-$q*$q4Device
        $marginMedicine=$pdrug[0][$i]-$pdrug[1][$i]-$pdrug[2][$i]
        $marginDevice=$pdevice[0][$i]-$pdevice[1][$i]-$pdevice[2][$i]
        $stubCorp=$corp[$i]
        if ($revision -ge 1) { $stubCorp=$q4Corp }
        $stubEBIT=$q*($q4Drug*$q4MarginDrug+$q4Device*$q4MarginDevice-$q4Total*$stubCorp-$q4Cost)
        $ebit=$medicinePost*$marginMedicine+$devicePost*$marginDevice-
            ($medicinePost+$devicePost)*$corp[$i]-$separationCosts[$i]+$stubEBIT
        $fireflyAfterTax=[decimal]0
        if ($revision -ge 4) {
            $fy2027days=($boundaries[2027]-$boundaries[2026]).Days
            $yearStart=$valuation.AddYears($i)
            $fireflyFraction=(WindowDays $yearStart $p.End $boundaries[2026] $boundaries[2027])/[decimal]$fy2027days
            $fireflyAfterTax=$fireflyNetAnnual*$fireflyFraction
            $ebit-=$fireflyAfterTax/(1-$taxes[$i])
        }
        $groupSalesOutsideQ4=$revenue-$q4Total*$q
        $capex=(Anchor $s.capex $i)*$groupSalesOutsideQ4+$q4Capex*$q
        $depreciation=$ppeFraction*$groupSalesOutsideQ4+$q4PpeDep*$q
        $da=(Anchor $s.da $i)*$groupSalesOutsideQ4+($q4PpeDep+$q4Amort)*$q
        $external=(Anchor $s.external $i)*$groupSalesOutsideQ4+$q4License*$q
        $wcPercent=Anchor $s.wc $i
        $transfer=[decimal[]]@(0,0,0,0)
        $transferDebt=[decimal]0
        if ($i -eq 0) {
            $external+=$ollin+$sailBefore+$beforeFireflyResidual
            if ($revision -ge 4) { $external+=$sailExact-$sailBefore-$beforeFireflyResidual }
            $transfer=$sepAssets
            $transferDebt=$sepDebt
        }
        if ($test -eq 'Freeze' -and $i -gt 2) {
            $ebit=$revenue*$pre[0]
            $capex=$revenue*$pre[1]
            $depreciation=$revenue*$pre[2]
            $da=$revenue*$pre[3]
            $wcPercent=$pre[4]
        }
        if ($i -eq 2) { $pre=[decimal[]]@(($ebit/$revenue),($capex/$revenue),($depreciation/$revenue),($da/$revenue),$wcPercent) }
        $endWC=($revenue-$item.Sales[7])*$wcPercent
        $wcUse=$endWC+$transfer[0]-$a[0]
        $coupon=($s.debt[0]*(9-$i)+$s.debt[1]*$i)/[decimal]9
        $stubInt=$q*$q4Interest
        $spinDays=[decimal]0
        if ($i -eq 0) { $spinDays=[decimal]($p.End-$spin).Days }
        $financingCost=$loan*$coupon + $stubInt - $loan*$coupon*$q*$q4days/[decimal]365 -
            $transferDebt*$coupon*$spinDays/[decimal]365
        $tax=($ebit-$financingCost)*$taxes[$i]
        if ($revision -ge 1) { $tax+=($stubEBIT-$stubInt)*($q4Tax-$taxes[$i]) }
        $earnings=$ebit-$financingCost-$tax
        $netInvest=$capex+$wcUse+$external-$da
        $debtRaised=$ws*$netInvest
        $ownerCash=$earnings-$netInvest+$debtRaised
        $loan+=$debtRaised-$transferDebt
        $owners+=$earnings-$ownerCash-(Total $transfer)+$transferDebt
        $a[0]=$endWC
        $a[1]+=$capex-$depreciation-$transfer[1]
        $a[2]+=$external-$da+$depreciation-$transfer[2]
        $a[3]-=$transfer[3]
        Check (Total $a) ($owners+$loan) "$id operating balance P$($i+1) revision $revision $test"
        $discount*=$oneYearDiscount
        $opPV+=$discount*$ownerCash
        $legalPV+=$discount*$claims[$i]
        $spinInterest=$dePuyLoan*$spinCoupon
        if ($i -eq 0) { $spinInterest=$spinInterest*$spinDays/[decimal]365 }
        $spinWCnow=$item.SpinRunRate*$spinWCfraction
        $spinInvestment=$item.SpinSales*($spinCapex-$spinDA+$spinExternal)+$spinWCnow-$dePuyWC
        $dePuyWC=$spinWCnow
        $separateCash=($item.SpinSales*$spinMargin-$spinInterest)*(1-$spinTax)-
            (1-$ws)*$spinInvestment
        $dePuyPV+=$discount*$separateCash
        $dePuyLoan+=$ws*$spinInvestment
        [pscustomobject]@{
            P=$i+1; Sales=$revenue; Drug=$medicine; Device=$devices; EBIT=$ebit; Tax=$tax
            Interest=$financingCost; NetIncome=$earnings; DA=$da; Capex=$capex; WCUse=$wcUse
            Other=$external; Reinvestment=$netInvest; Borrow=$debtRaised; FCFE=$ownerCash
            Capital=(Total $a); Debt=$loan; Equity=$owners; Discount=$discount; SpinCash=$separateCash
            WC=$a[0]; PPE=$a[1]; Intangibles=$a[2]; OtherOperating=$a[3]; FireflyAfterTax=$fireflyAfterTax
        }
    })
    $last=$ledger[-1]
    $nextEBIT=$last.EBIT*(1+$s.g)
    $nextNOPAT=$nextEBIT*(1-$taxes[-1])
    $forwardNetInvestment=$nextNOPAT*$s.g/$return
    $nextIncome=($nextEBIT-$loan*$s.debt[1])*(1-$taxes[-1])
    $nextBorrow=$ws*$forwardNetInvestment
    $tv=($nextIncome-$forwardNetInvestment+$nextBorrow)/($costOfEquity-$s.g)
    $spinFutureEBIT=$seq[-1].SpinSales*(1+$spinG)*$spinMargin
    $spinFutureWC=$spinFutureEBIT*(1-$spinTax)*$spinG/$costOfEquity
    $spinFutureNetInc=($spinFutureEBIT-$dePuyLoan*$spinCoupon)*(1-$spinTax)
    $spinTV=($spinFutureNetInc-(1-$ws)*$spinFutureWC)/($costOfEquity-$spinG)
    $spinValue=$dePuyPV+$spinTV*$discount
    $value=($open.Excess+$opPV-$legalPV+$spinValue+$tv*$discount)/$shareCount
    $profitAdded12=($nextEBIT*$s.g-$nextBorrow*$s.debt[1])*(1-$taxes[-1])
    $literalYear12InterestDrag=$nextIncome*$s.g-$profitAdded12
    [pscustomobject]@{
        ID=$id; Rev=$revision; Test=$test; Value=$value; L=$open.L; OpeningCapital=$open.Capital
        Excess=$open.Excess; PV10=$opPV; PVClaims=$legalPV; PVSpin=$spinValue; PVTerminal=$tv*$discount
        TV=$tv; NI11=$nextIncome; NOPAT11=$nextNOPAT; Invest11=$forwardNetInvestment
        ReinvestmentFraction=$s.g/$return; R=$return; g=$s.g; Borrow11=$nextBorrow
        Capital10=$last.Capital; EBIT10=$last.EBIT; Debt10=$loan; Revenue10=$last.Sales
        EP10=$seq[-1].Sales[5]; EPShare10=$seq[-1].Sales[5]/$last.Sales;
        NetInvest10=$last.Reinvestment; TerminalDebtGrowth=$nextBorrow/$loan
        IncrementalEBITMargin10=($last.EBIT-$ledger[-2].EBIT)/($last.Sales-$ledger[-2].Sales)
        LiteralYear12InterestDrag=$literalYear12InterestDrag; Rows=$ledger
    }
}

[pscustomobject]@{Trailing=$trailing; Rate=$rate; Shares=$shareCount; Q4Revenue=$q4Total; Q4EBIT=$q4OperatingIncome
    Q4Taxable=$q4OperatingIncome-$q4Interest; Q4NI=$q4Earnings; Q4Days=$q4days; StubDays=$laterDays
    CutoffCashBeforeSBC=$q4OwnerCash*$beforeDays/$q4days; CutoffSBC=$q4SbcPortion
    CutoffAfterTaxInterest=$q4InterestPortion
    Firefly27AfterTax=$firefly27AfterTaxEPS*$shareCount; ContingentSail=$sailPotentialMilestones
    Q3ComparableEBIT=$q3Gross-$q3SGA-$q3RD+$q3Firefly-$q3TariffRecovery
    Q3SalesPerWeek=$q3Sales/[decimal]13; Q4SalesPerWeek=$q4Total/[decimal]14
    Q4GuideImpliedEPS=$adjustedEPSGuide-$nineMonthAdjustedEPS
    ModelQ4EPSComparable=($q4Earnings+($q4Amort+$q4Cost+$q4CashInterest)*(1-$q4Tax))/$shareCount
    DisplacementConditionalEach=($prob.B+$prob.D)/(1-$prob.E)
    BothConditional=$prob.D/(1-$prob.E)
} |
    ConvertTo-Json -Compress -Depth 4

$historyIC=@(foreach ($h in $historicalCapitalRows) { $h[0]+$h[1]-$h[2]+$h[3] })
$peer24IC=$fy24Peer[1]-$fy24Peer[2]+$peerMinCash
$peer25IC=$fy25Peer[1]-$fy25Peer[2]+$peerMinCash
$peer25ROIC=$fy25Peer[0]*(1-$peerTax)/$peer25IC
[pscustomobject]@{
    HistoricalROIC24=$historicalCapitalRows[1][4]*[decimal]'.815'/(($historyIC[0]+$historyIC[1])/[decimal]2)
    HistoricalROIC25=$historicalCapitalRows[2][4]*[decimal]'.815'/(($historyIC[1]+$historyIC[2])/[decimal]2)
    IntuitiveROIC=$peer25ROIC
    IntuitiveOneYearIncremental=($fy25Peer[0]-$fy24Peer[0])*(1-$peerTax)/($peer25IC-$peer24IC)
    ImpliedPeerReturnAllocationA=($phases.A.target-$rate)/($peer25ROIC-$rate)
    ImpliedPeerReturnAllocationC=($phases.C.target-$rate)/($peer25ROIC-$rate)
} | ConvertTo-Json -Compress

$oldWeighted=[decimal]0
foreach ($revision in 0..5) {
    $weighted=[decimal]0
    foreach ($id in $phases.Keys) {
        $o=PresentValue $id $revision $rate 'Base'
        $weighted+=$o.Value*$prob[$id]
        $o | Select-Object * -ExcludeProperty Rows | ConvertTo-Json -Compress
        if ($Full -and $revision -in @(0,5)) {
            foreach ($row in $o.Rows) { $row | ConvertTo-Json -Compress }
        }
    }
    [pscustomobject]@{Revision=$revision; Weighted=$weighted; Delta=$weighted-$oldWeighted} | ConvertTo-Json -Compress
    $oldWeighted=$weighted
}
foreach ($revision in @(0,5)) {
    foreach ($id in $phases.Keys) {
        $minus=PresentValue $id $revision ($rate-[decimal]'.01') 'Minus'
        $plus=PresentValue $id $revision ($rate+[decimal]'.01') 'Plus'
        $zero=PresentValue $id $revision $rate 'ZeroBorrow'
        $frozen=PresentValue $id $revision $rate 'Freeze'
        [pscustomobject]@{ID=$id; SensRevision=$revision; Minus=$minus.Value; Plus=$plus.Value
            ZeroBorrow=$zero.Value; Frozen=$frozen.Value} | ConvertTo-Json -Compress
    }
}
