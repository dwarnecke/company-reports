param(
    [string]$Output = 'tables',
    [decimal]$DiscountShift = 0,
    [switch]$NoBorrow,
    [switch]$Freeze,
    [string]$Test = '',
    [decimal]$InputValue = 0
)

$ErrorActionPreference = 'Stop'
# All monetary inputs and calculations use USD billions, except USD/share.
$treasury = [decimal]'0.0508'
$erp = [decimal]'0.0462'
$r = $treasury + $erp + $DiscountShift
$shares = [decimal]'0.264469358'
$valueDate = [datetime]'2026-12-04'
$marketGrowth = [decimal]'0.026'
$moatReturn = [decimal]'0.14'
$tax = [decimal]'0.24'
$costOfRefinance = [decimal]'0.055'
$operatingCashMinimum = [decimal]'0.900'
$foreignLiquidityReserve = [decimal]'0.426'
$shareBridgePrice = [decimal]'318.18'
$novOperatingCash = [decimal]'0.250'
$mailNetProceeds = [decimal]'3.20'
$mailGoodwill = [decimal]'0.641'
$mailIntangibles = [decimal]'1.10'
$legacyIntangibleDA = [decimal[]]('0.640','0.621','0.601','0.598','0.514','0.460','0.390','0.325','0.270','0.190')
$smallAcq = [decimal]'0.005'
$sbcRateP1 = [decimal]'0.086'
$sbcRateP10 = [decimal]'0.081'
$engineeringSpend = [decimal]0
$distributionSpend = [decimal]'0.006'
$onlineRetention = [decimal]'-.006'
$turboYield = [decimal]0
$workforceAttach = [decimal]0
$directCostDelta = [decimal]0
$capexDelta = [decimal]0
$nwcDelta = [decimal]0

# P1 uses FY27 guidance midpoint, actual Q1, a Q2 mix estimate and the FY28 opening stub.
$fy27 = [decimal[]]('13.113','5.415','2.7735','0.6605','1.261')
$q1Fy27 = [decimal[]]('3.083','0.199','0.708','0.051','0.313')
$q2Fy27 = [decimal[]]('3.090','0.600','0.640','0.3025','0.310')
$stubGrowth = [decimal[]]('0.12','0.03','0.07','0.03','-0.02')
$fractionQ2 = [decimal]34 / 92
$mailRevenueUntilClosing = [decimal]'0.300'
# Opening balance sheet, Oct. FY27 Q1. Warehouse is included net against retained loans.
$filed = @{
    Cash=[decimal]'4.042'; CurrentInvest=[decimal]'1.279'; LongInvest=[decimal]'0.371'
    Equity=[decimal]'18.235'; GrossDebt=[decimal]'6.922'; Warehouse=[decimal]'0.970'
    Receivables=[decimal]'0.612'; Prepaid=[decimal]'0.714'; AP=[decimal]'0.912'
    Accrued=[decimal]'0.516'; Deferred=[decimal]'1.099'; Loans=[decimal]'1.658'
    PPE=[decimal]'1.054'; RightOfUse=[decimal]'0.652'; Lease=[decimal]'0.789'
    Goodwill=[decimal]'14.077'; Intangibles=[decimal]'4.517'; CustomerFunds=[decimal]'5.749'
}
$notesOpeningPrincipal = [decimal[]]('0.5','0.75','0.5','0.75','1.25','1','1.25')
$noteCoupons = [decimal[]]('0.0135','0.05125','0.0165','0.0495','0.052','0.055','0.055')
$noteMaturityPeriod = @(1,2,4,5,7,10,27)
$initialCompanyRevenue = [decimal]'21.917'
$openingWCRatios = [decimal[]]('0.028','0.033','0.042','0.024','0.050')
$gbsWeights = [decimal[]]('0.415','0.025','0.218','0.113','0.146','0.045','0.038')
$taxAssistedFractionP1 = [decimal]'0.55'
$streamNames = @('Online','Enterprise','Desktop','Payroll','Payments','Loan','Expert','DIY','Assisted','CreditKarma','ProTax','Mailchimp')
# Volume and yield inputs by stream. Each profile gives P2-6 annual unit and yield changes.
# Rates fade to sustainable P10 changes, with the downside disruption timed separately below.
$profiles = @{
    A = @{
        Volume=[decimal[]]('.063','.25','-.06','.077','.087','.104','.083','-.025','.078','.063','.011','-.015')
        Yield=[decimal[]]('.051','.037','.041','.045','.046','.016','.042','.026','.037','.044','.021','0')
        P6=[decimal[]]('.228','.141','.054','.985','.0100','-.054')
        P10=[decimal[]]('.232','.146','.055','.985','.0100','-.057')
    }
    B = @{
        Volume=[decimal[]]('.090','.51','-.066','.101','.132','.128','.120','-.018','.097','.070','.016','-.015')
        Yield=[decimal[]]('.057','.062','.044','.046','.056','.020','.048','.030','.046','.047','.022','0')
        P6=[decimal[]]('.221','.150','.052','.95','.0118','-.060')
        P10=[decimal[]]('.214','.149','.050','.955','.0115','-.064')
    }
    C = @{
        Volume=[decimal[]]('.011','.115','-.094','.025','.031','.043','.047','-.027','.054','.053','.009','-.015')
        Yield=[decimal[]]('.024','.025','.035','.024','.014','.010','.025','.024','.028','.030','.020','0')
        P6=[decimal[]]('.254','.156','.066','1.11','.0110','-.051')
        P10=[decimal[]]('.251','.157','.063','1.11','.0105','-.052')
    }
    D = @{
        Volume=[decimal[]]('.063','.25','-.06','.077','.087','.104','.083','-.108','.027','.063','.004','-.015')
        Yield=[decimal[]]('.051','.037','.041','.045','.046','.016','.042','-.042','.006','.044','.015','0')
        P6=[decimal[]]('.230','.145','.058','1.06','.0105','-.054')
        P10=[decimal[]]('.232','.148','.059','1.055','.0103','-.056')
    }
    E = @{
        Volume=[decimal[]]('-.022','.050','-.104','.002','.006','.015','.018','-.113','.023','-.011','.002','-.015')
        Yield=[decimal[]]('.003','.015','.028','.015','.010','.006','.018','-.040','.015','.010','.011','0')
        P6=[decimal[]]('.267','.160','.071','1.16','.0115','-.045')
        P10=[decimal[]]('.264','.160','.074','1.16','.0113','-.047')
    }
    H = @{
        Volume=[decimal[]]('.063','.25','-.06','.077','.087','.104','.083','-.025','.078','-.022','.011','-.015')
        Yield=[decimal[]]('.051','.037','.041','.045','.046','.016','.042','.026','.037','-.028','.021','0')
        P6=[decimal[]]('.236','.144','.056','1.02','.0102','-.054')
        P10=[decimal[]]('.236','.148','.058','1.03','.0102','-.056')
    }
}
# Direct cost percentages by stream in P1. Includes embedded SBC and warehouse interest.
$directCost = [decimal[]]('.118','.200','.100','.220','.326','.572','.346','.080','.288','.157','.102','.375')
# Order is sales and marketing, product development, G&A, direct-cost multiplier, capex, operating WC/revenue.
$openingCostRatios = [decimal[]]('.238','.149','.069','1','.012','.0')
$weights = [ordered]@{A=[decimal]'.45';B=[decimal]'.20';C=[decimal]'.15';D=[decimal]'.10';E=[decimal]'.02';F=[decimal]'.02';G=[decimal]'.01';H=[decimal]'.05'}
$startingTargets = @{A=@(33,47);B=@(40,65);C=@(25,30);D=@(30,41);E=@(22,23);F=@(34,48);H=@(31,43)}
$phaseNames = @('SalesMarketing','Development','GA','Direct','Capex','WorkingCapital')
$noteShareFrom = [decimal]'0.264551402'
$noteShareTo = [decimal]'0.263469358'
$sbcCostAllocation = [decimal[]]('.18','.24','.43','.15')

switch ($Test) {
    'G' { $marketGrowth = $InputValue }
    'R' { $moatReturn = $InputValue }
    'Eng' { $engineeringSpend = $InputValue }
    'Distribution' { $distributionSpend = $InputValue }
    'Online' { $onlineRetention = $InputValue }
    'TaxYield' { $turboYield = $InputValue }
    'Attach' { $workforceAttach = $InputValue }
    'Direct' { $directCostDelta = $InputValue }
    'Tax' { $tax = $InputValue }
    'Capex' { $capexDelta = $InputValue }
    'WC' { $nwcDelta = $InputValue }
    'Sale' { $mailNetProceeds = $InputValue }
    'Acq' { $smallAcq = $InputValue }
    'Cash' { $operatingCashMinimum = $InputValue }
    'SBC' { $sbcRateP10 = $InputValue }
    'Refi' { $costOfRefinance = $InputValue }
    '' {}
    default { throw "Unrecognized test $Test" }
}
if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Arithmetic check failed.' }
if ($r -le $marketGrowth) { throw 'Discount rate must exceed terminal growth.' }

$corporateDebt = $filed.GrossDebt - $filed.Warehouse
$reportedExcess = $filed.Cash + $filed.CurrentInvest + $filed.LongInvest - $operatingCashMinimum - $foreignLiquidityReserve
$invested = $filed.Equity + $corporateDebt - $reportedExcess
$lev = $corporateDebt / $invested
$buybackCash = ($noteShareFrom - $noteShareTo) * $shareBridgePrice
$excess = $reportedExcess - $buybackCash + $novOperatingCash
$openingAR = $filed.Receivables
$openingPrepaid = $filed.Prepaid
$openingWC = $openingAR + $openingPrepaid - $filed.AP - $filed.Accrued - $filed.Deferred
$openingLoans = $filed.Loans - $filed.Warehouse
$openingOperatingCash = $operatingCashMinimum + $foreignLiquidityReserve
$otherOperatingNet = $invested - ($openingOperatingCash + $openingWC + $openingLoans + $filed.PPE + $filed.RightOfUse - $filed.Lease + $filed.Goodwill + $filed.Intangibles)
$startPrincipal = [decimal]6
$oldNoteDifference = $startPrincipal - $corporateDebt
$historyIC25 = [decimal]'19.710' + [decimal]'4.959' - ([decimal]'4.552' + [decimal]'0.094' - $openingOperatingCash)
$historyIC26 = [decimal]'18.992' + [decimal]'6.699' - ([decimal]'7.200' + [decimal]'0.248' - $openingOperatingCash)
$historicalROIC = [decimal]'5.884' * ([decimal]1 - [decimal]'.24') / (($historyIC25 + $historyIC26) / 2)

function Blend([decimal]$first, [decimal]$last, [decimal]$weight) {
    return $first + ($last - $first) * $weight
}

function CorporateInterest([decimal]$opening, [int]$period) {
    $interest = [decimal]0
    $legacyPrincipal = [decimal]0
    for ($i=0; $i -lt $notesOpeningPrincipal.Count; $i++) {
        if ($noteMaturityPeriod[$i] -ge $period) {
            $legacyPrincipal += $notesOpeningPrincipal[$i]
            $interest += $notesOpeningPrincipal[$i] * $noteCoupons[$i]
        }
    }
    $aboveLegacy = $opening + $oldNoteDifference - $legacyPrincipal
    return $interest + $aboveLegacy * $costOfRefinance
}

function Build-Outcome([string]$id) {
    if ($id -eq 'G') {
        # Illustrative distressed sale recoveries before equity floor.
        $estate = [decimal]'2.2' + [decimal]'0.55' + [decimal]'3.60'
        $priorClaims = [decimal]'6.0' + [decimal]'1.0' + [decimal]'1.30'
        $recoveryDiscount = [decimal]1
        for ($period=1; $period -le 5; $period++) { $recoveryDiscount *= 1 + $r }
        return [pscustomobject]@{Id=$id; Rows=@(); PV=0; TVPV=0; ExAssets=0; Value=0; Raw=($estate-$priorClaims)/$shares/$recoveryDiscount; R=$r; Reinvest=0; TVOCF=0; TV=0}
    }
    $mode = $id
    if ($id -eq 'F') { $mode = 'A' }
    $config = $profiles[$mode]
    $segmentStart = [decimal[]]::new(5)
    for ($s=0; $s -lt 5; $s++) {
        $startStub = $q1Fy27[$s] + $q2Fy27[$s] * $fractionQ2
        $segmentStart[$s] = $fy27[$s] - $startStub + $startStub * (1 + $stubGrowth[$s])
    }
    if ($id -ne 'F') { $segmentStart[4] = $mailRevenueUntilClosing }
    $baseValues = [decimal[]]::new(12)
    for ($s=0; $s -lt 7; $s++) { $baseValues[$s] = $segmentStart[0] * $gbsWeights[$s] }
    $baseValues[7] = $segmentStart[1] * (1 - $taxAssistedFractionP1)
    $baseValues[8] = $segmentStart[1] * $taxAssistedFractionP1
    $baseValues[9] = $segmentStart[2]
    $baseValues[10] = $segmentStart[3]
    $baseValues[11] = $segmentStart[4]
    $units = [decimal[]]::new(12)
    $prices = [decimal[]]::new(12)
    for ($s=0; $s -lt 12; $s++) { $units[$s]=1; $prices[$s]=1 }
    $rows = [Collections.Generic.List[object]]::new()
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $prevDebt = $corporateDebt
    $loanNet = $openingLoans
    $prevWC = $openingWC
    $previousCash = $openingOperatingCash
    $previousROU = $filed.RightOfUse
    $previousLease = $filed.Lease
    $ppe = $filed.PPE
    $ia = $filed.Intangibles
    $gw = $filed.Goodwill
    $previousBookEquity = $invested - $corporateDebt
    $previousRevenue = $initialCompanyRevenue
    for ($t=1; $t -le 10; $t++) {
        $revenues = [decimal[]]::new(12)
        $year = [decimal]$t
        for ($s=0; $s -lt 12; $s++) {
            if ($t -gt 1) {
                $v = $config.Volume[$s]
                $y = $config.Yield[$s]
                if ($s -eq 0 -and $mode -in @('A','B','D','H')) { $v += $onlineRetention }
                if ($s -in @(3,4,6) -and $mode -in @('A','B','D','H')) { $v += $workforceAttach }
                if ($s -in @(7,8) -and $mode -in @('A','B','C','H')) { $y += $turboYield }
                if ($t -eq 3 -and $s -in @(4,5,9)) { $v -= [decimal]'.075' }
                if ($t -eq 4 -and $s -in @(4,5,9)) { $v += [decimal]'.055' }
                if ($t -ge 5) {
                    $lateVolume = $marketGrowth - [decimal]'.013'
                    $lateYield = [decimal]'.018'
                    if ($s -eq 1 -and $mode -in @('A','B','D','H')) { $lateVolume += [decimal]'.017' }
                    if ($s -eq 2 -or $s -eq 11) { $lateVolume -= [decimal]'.024' }
                    if ($s -eq 7 -and $mode -in @('D','E')) { $lateVolume -= [decimal]'.028' }
                    $fade = ($year - 4) / 6
                    $v = Blend $v $lateVolume $fade
                    $y = Blend $y $lateYield $fade
                }
                $units[$s] *= 1 + $v
                $prices[$s] *= 1 + $y
            }
            $revenues[$s] = $baseValues[$s] * $units[$s] * $prices[$s]
        }
        if ($t -gt 1 -and $id -ne 'F') { $revenues[11] = 0 }
        $gbs = [decimal]0
        $consumer = [decimal]0
        for ($s=0; $s -lt 7; $s++) { $gbs += $revenues[$s] }
        for ($s=7; $s -lt 11; $s++) { $consumer += $revenues[$s] }
        $revenue = $gbs + $consumer + $revenues[11]
        $costs = [decimal[]]::new(6)
        for ($s=0; $s -lt 6; $s++) {
            if ($t -le 6) { $costs[$s] = Blend $openingCostRatios[$s] $config.P6[$s] (($year-1)/5) }
            else { $costs[$s] = Blend $config.P6[$s] $config.P10[$s] (($year-6)/4) }
        }
        $costs[0] += $distributionSpend * (($year-1)/9)
        $costs[1] += $engineeringSpend * (($year-1)/9)
        $costs[3] += $directCostDelta * (($year-1)/9)
        $costs[4] += $capexDelta * (($year-1)/9)
        $costs[5] += $nwcDelta * (($year-1)/9)
        $closingMail = $t -eq 1 -and $id -ne 'F'
        $disposeGoodwill = [decimal]0
        $disposeIA = [decimal]0
        $sale = [decimal]0
        if ($closingMail) {
            $disposeGoodwill = $mailGoodwill
            $disposeIA = $mailIntangibles
            $sale = $mailNetProceeds
        }
        $coreAmort = $legacyIntangibleDA[$t-1]
        if ($id -ne 'F') {
            if ($t -eq 1) { $coreAmort -= [decimal]'.12' }
            else { $coreAmort *= [decimal]'.75' }
        }
        if ($coreAmort -gt ($ia - $disposeIA)) { $coreAmort = $ia - $disposeIA }
        $acquisition = $smallAcq * $revenue
        $coreAmort += [decimal]'.15' * $acquisition
        $depreciation = [decimal]'.0088' * $revenue
        $direct = [decimal]0
        for ($s=0; $s -lt 12; $s++) { $direct += $revenues[$s] * $directCost[$s] * $costs[3] }
        if ($t -eq 3) { $direct += [decimal]'.012' * $revenues[5] }
        $sbcRatio = Blend $sbcRateP1 $sbcRateP10 (($year-1)/9)
        # Profile operating cost categories embed the original SBC allowance. Allocate any update.
        $sbcAdjustment = ($sbcRateP10 - [decimal]'.072') * (($year-1)/9) * $revenue
        $direct += $sbcAdjustment * $sbcCostAllocation[0]
        $sm = $revenue * $costs[0] + $sbcAdjustment * $sbcCostAllocation[1]
        $rd = $revenue * $costs[1] + $sbcAdjustment * $sbcCostAllocation[2]
        $ga = $revenue * $costs[2] + $sbcAdjustment * $sbcCostAllocation[3]
        $ebit = $revenue - $direct - $sm - $rd - $ga - $coreAmort
        $da = $coreAmort + $depreciation
        $capex = $revenue * $costs[4]

        $ar = $revenue * $openingWCRatios[0]
        $prepaid = $revenue * $openingWCRatios[1]
        $ap = $revenue * $openingWCRatios[2]
        $accrued = $revenue * $openingWCRatios[3]
        $deferred = $revenue * $openingWCRatios[4]
        if ($t -ge 2) {
            $transition = ($year-1)/5
            if ($transition -gt 1) { $transition = [decimal]1 }
            $currentWC = $ar + $prepaid - $ap - $accrued - $deferred
            $targetWC = $costs[5] * $revenue
            $deferred += ($currentWC - $targetWC) * $transition
        }
        if ($Freeze -and $t -gt 6) {
            $anchor = $rows[5]
            $ebit = $anchor.Margin * $revenue
            $coreAmort = $anchor.Amort / $anchor.Revenue * $revenue
            if ($coreAmort -gt ($ia - $disposeIA + $acquisition)) {
                # Preserve the tested total D&A ratio through depreciation in this sensitivity.
                $coreAmort = $ia - $disposeIA + $acquisition
            }
            $da = $anchor.DA / $anchor.Revenue * $revenue
            $depreciation = $da - $coreAmort
            $capex = $anchor.Capex / $anchor.Revenue * $revenue
            $deferred = $ar + $prepaid - $ap - $accrued - $anchor.WC / $anchor.Revenue * $revenue
        }
        $wc = $ar + $prepaid - $ap - $accrued - $deferred
        $wcInvestment = $wc - $prevWC

        # Warehouse funding follows the eligible receivables. Forecast the net operating asset.
        $grossLoanBook = $revenues[5] / $baseValues[5] * $filed.Loans * [decimal]'.988'
        $warehouse = $grossLoanBook * ($filed.Warehouse / $filed.Loans)
        $nextLoanNet = $grossLoanBook - $warehouse
        $cash = $openingOperatingCash * (1 + [decimal]'.65' * ($revenue / $initialCompanyRevenue - 1))
        $rou = $filed.RightOfUse * $revenue / $initialCompanyRevenue
        $lease = $filed.Lease * $revenue / $initialCompanyRevenue
        $other = $acquisition + $nextLoanNet - $loanNet + $cash - $previousCash + ($rou - $lease) - ($previousROU - $previousLease)
        $netInvestment = $capex - $da + $wcInvestment + $other
        $borrow = $lev * $netInvestment
        if ($NoBorrow) { $borrow = [decimal]0 }
        $interest = CorporateInterest $prevDebt $t
        $taxExpense = ($ebit - $interest) * $tax
        # Cash benefits from usable legacy credits and timed deductions, above recurring tax rate credit.
        if ($t -eq 1) { $taxExpense -= [decimal]'.070' }
        if ($t -eq 2) { $taxExpense -= [decimal]'.035' }
        $netIncome = $ebit - $interest - $taxExpense
        $owner = $netIncome - $netInvestment + $borrow
        $discountFactor *= 1 + $r
        $periodPV = ($owner + $sale) / $discountFactor
        $pv += $periodPV

        $ppe += $capex - $depreciation
        $gw -= $disposeGoodwill
        $ia += $acquisition - $coreAmort - $disposeIA
        $debt = $prevDebt + $borrow
        # Model cash-equivalent SBC and implied distribution/funding, not GAAP share issuance.
        $bookEquity = $previousBookEquity + $netIncome - $owner - $disposeGoodwill - $disposeIA
        $assets = $cash + $ar + $prepaid + $grossLoanBook + $ppe + $rou + $gw + $ia + $filed.CustomerFunds
        $opLiabilities = $ap + $accrued + $deferred + $warehouse + $lease + $filed.CustomerFunds - $otherOperatingNet
        $balanced = $assets - $opLiabilities - $debt - $bookEquity
        if ([math]::Abs([decimal]$balanced) -gt [decimal]'.00000001') { throw "$id P$t balance error $balanced" }
        $rows.Add([pscustomobject]@{
            P=$t; End=$valueDate.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$revenue
            Growth=$revenue/$previousRevenue-1; GBS=$gbs; Consumer=$consumer; Mail=$revenues[11]; Streams=$revenues
            UnitIndex=$units.Clone(); YieldIndex=$prices.Clone()
            Direct=$direct; SM=$sm; RD=$rd; GA=$ga; SBC=$sbcRatio*$revenue; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$taxExpense; NI=$netIncome; DA=$da; Amort=$coreAmort; Capex=$capex; WC=$wc
            WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment; Borrow=$borrow; Owner=$owner; Sale=$sale; PV=$periodPV
            Cash=$cash; AR=$ar; Prepaid=$prepaid; NetLoans=$nextLoanNet; GrossLoans=$grossLoanBook; Warehouse=$warehouse
            PPE=$ppe; ROU=$rou; Goodwill=$gw; Intangible=$ia; CustomerFunds=$filed.CustomerFunds; Assets=$assets
            AP=$ap; Accrued=$accrued; Deferred=$deferred; Lease=$lease; OtherLiabilities=-$otherOperatingNet
            OpLiab=$opLiabilities; Debt=$debt; Equity=$bookEquity; BalanceError=$balanced
        })
        $prevDebt = $debt
        $previousBookEquity = $bookEquity
        $previousRevenue = $revenue
        $previousCash = $cash
        $previousROU = $rou
        $previousLease = $lease
        $prevWC = $wc
        $loanNet = $nextLoanNet
    }
    $last = $rows[9]
    $ret = $r
    if ($mode -notin @('C','E')) { $ret = $moatReturn }
    $reinvest = $marketGrowth / $ret
    $terminalEBIT = $last.EBIT * (1 + $marketGrowth)
    $terminalNopat = $terminalEBIT * (1 - $tax)
    $terminalNI = ($terminalEBIT - (CorporateInterest $last.Debt 11)) * (1 - $tax)
    $terminalInvestment = $reinvest * $terminalNopat
    $terminalBorrow = $lev * $terminalInvestment
    if ($NoBorrow) { $terminalBorrow = [decimal]0 }
    $terminalOCF = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOCF / ($r - $marketGrowth)
    $terminalPV = $terminalValue / $discountFactor
    $unfloored = ($pv + $terminalPV + $excess) / $shares
    return [pscustomobject]@{
        Id=$id; Rows=$rows.ToArray(); PV=$pv; TVPV=$terminalPV; ExAssets=$excess; Raw=$unfloored
        Value=[math]::Max([decimal]0,$unfloored); R=$ret; Reinvest=$reinvest; TVOCF=$terminalOCF; TV=$terminalValue
        TVEBIT=$terminalEBIT; TVNopat=$terminalNopat; TVNI=$terminalNI; TVNet=$terminalInvestment; TVBorrow=$terminalBorrow
    }
}

$weighted = [decimal]0
$probSum = [decimal]0
$results = foreach ($id in $weights.Keys) {
    $o = Build-Outcome $id
    $weighted += $weights[$id] * $o.Value
    $probSum += $weights[$id]
    $o
}
if ($probSum -ne 1) { throw 'Probabilities do not sum to one.' }
if ($Output -eq 'object') {
    [pscustomobject]@{Weighted=$weighted; R=$r; G=$marketGrowth; L=$lev; Excess=$excess; OpeningIC=$invested; HistoricalROIC=$historicalROIC; Results=@($results)}
    return
}
'Discount {0:P4}; terminal growth {1:P3}; L {2:P4}; excess {3:F6}; opening IC {4:F3}; FY26 ROIC {5:P2}; weighted USD/share {6:F4}' -f $r,$marketGrowth,$lev,$excess,$invested,$historicalROIC,$weighted
foreach ($o in $results) {
    '{0} | {1:F4} | {2:F4} | periods PV {3:F4} | terminal PV {4:F4} | R {5:P2} | reinvest {6:P2}' -f $o.Id,$o.Value,$o.Raw,$o.PV,$o.TVPV,$o.R,$o.Reinvest
    if ($o.Id -eq 'G') { continue }
    $p5=$o.Rows[4]; $last=$o.Rows[9]
    ' P5 {0:F2}, P10 {1:F2}; P10 growth {2:P2}; margin {3:P2}; terminal owner CF {4:F4}' -f $p5.Revenue,$last.Revenue,$last.Growth,$last.Margin,$o.TVOCF
}
