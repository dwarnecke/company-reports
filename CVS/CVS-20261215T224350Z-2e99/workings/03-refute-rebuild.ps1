param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
# Read only the scenario judgments. The original valuation engine and forecast
# rows are not used to construct these results.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$valuationDate = [datetime]'2026-12-15'
$rate = [decimal]'0.0484' + [decimal]'0.0462'
$terminalGrowth = [decimal]'0.035'
$float = ([decimal]1279474188 + [decimal]9000000) / 1000000000
$initialDebt = [decimal]'3.457' + [decimal]'57.223'
$pension = [decimal]'0.022' + [decimal]'0.165' + [decimal]'0.151'
$dividend = ([decimal]1279474188 / 1000000000) * [decimal]'0.665'
$minParentCash = [decimal]4
$unrestricted = [decimal]'5.9'
$sepExcess = $unrestricted - $minParentCash
$capital0 = $initialDebt + [decimal]'80.689' + $pension + $dividend - $sepExcess
$leverage = $initialDebt / $capital0
$q4Fraction = [decimal]16/92
$corporateQ4Revenue = [decimal]'0.65' - [decimal]'0.478'
$q4Amort = [decimal]'1.75' - [decimal]'1.298'
$q4Ebit = [ordered]@{
    Benefits = [decimal]'5.4' - [decimal]'6.379' - $q4Amort * [decimal]'.54'
    Services = [decimal]'7.25' - [decimal]'5.328' - $q4Amort * [decimal]'.32'
    Pharmacy = [decimal]'6.5' - [decimal]'4.307' - $q4Amort * [decimal]'.14'
    Corporate = [decimal]'-2.1' + [decimal]'1.513' - [decimal]'.023'
}
$q4Rev = [ordered]@{
    Benefits = [decimal]146 - [decimal]'110.364'
    Services = [decimal]'206.6' - [decimal]'153.996'
    Pharmacy = [decimal]138 - [decimal]'101.303'
    Corporate = $corporateQ4Revenue
    Eliminated = [decimal]'70.25' - [decimal]'51.220'
}
$q4Dep = [decimal]'2.85' - [decimal]'2.075'
$q4Cap = [decimal]'3.20' - [decimal]'2.357'
$q4Cfo = [decimal]'16.0' - [decimal]'15.318'
$q4Sbc = [decimal]'.83' - [decimal]'.61'
$controlledSubstances = [decimal]'.126' + [decimal]'.189'
$interestOnSettlement = [decimal]'.189' * [decimal]'.0363' * [decimal]45/365

$startCash = [decimal]'11.738' - $sepExcess
$startInvestments = [decimal]'3.149' + [decimal]'34.066'
$startInsuranceLt = [decimal]'4.231'
$operatingRights = [decimal]'14.226' - [decimal]'1.920' - [decimal]'12.697'
$openingOtherCurrent = [decimal]'4.192' - [decimal]'25.787' + $dividend
$startWC = [decimal]'42.073' + [decimal]'18.240' - [decimal]'17.875' - [decimal]'26.296' -
    [decimal]'16.858' - [decimal]'.904' + $openingOtherCurrent
$openingOtherLong = [decimal]'7.367' - [decimal]'6.272' - [decimal]'3.866' + $pension
$goodwill = [decimal]'85.478'
$anchorSales = [decimal]421
$normalizedTax = [decimal]'.248'
$initialPremium = [decimal]136
$purchaseFileBase = [decimal]'.15'

function Total([decimal[]]$items) {
    [decimal]$out = 0
    foreach ($item in $items) { $out += $item }
    return $out
}

function Close-Enough([decimal]$lhs, [decimal]$rhs, [string]$description) {
    if ([math]::Abs($lhs - $rhs) -gt [decimal]'.000001') { throw "$description $lhs vs $rhs" }
}

function Path-Unit($points, [decimal]$last, [int]$year) {
    if ($year -eq 10) { return [decimal]$points[2] }
    if ($year -le 5) {
        return ((5-$year)*[decimal]$points[0] + ($year-1)*[decimal]$points[1])/4
    }
    return ((9-$year)*[decimal]$points[1] + ($year-5)*([decimal]$points[2]/(1+$last)))/4
}

function Price-Index([decimal]$firstRate, [decimal]$lastRate, [int]$year) {
    [decimal]$index = 1
    for ($i=1; $i -le $year; $i++) {
        [decimal]$weight = [math]::Max(0, $i-5)/[decimal]5
        $index *= 1 + $firstRate*(1-$weight) + $lastRate*$weight
    }
    return $index
}

function Get-Sales($scenario, [int]$year, [decimal]$openingPortfolio, [int]$corrections) {
    [decimal]$phase = [math]::Min(4, $year-1)/[decimal]4
    [decimal]$lastFade = [math]::Max(0, $year-5)/[decimal]5
    $maPriceIndex = Price-Index .052 .027 $year
    $maRealized = if ($scenario.Id -eq 'S5') { 1 - [decimal]'.07' * $phase } else { [decimal]1 }
    $premium = Total @(
        ((Path-Unit $scenario.MA .012 $year) * [decimal]78/[decimal]'4.23' * $maPriceIndex * $maRealized)
        ((Path-Unit $scenario.PDP -.005 $year) * [decimal]11/[decimal]'3.858' * (Price-Index .05 .025 $year))
        ((Path-Unit @(1.12,0.99,0.92) -.008 $year) * [decimal]3/[decimal]'1.164' * (Price-Index .045 .03 $year))
        ((Path-Unit $scenario.Medicaid -.005 $year) * [decimal]19/[decimal]'1.96' * (Price-Index .048 .03 $year))
        ((Path-Unit $scenario.Commercial .006 $year) * [decimal]25/[decimal]'2.565' * (Price-Index .06 .03 $year))
    )
    $asc = Path-Unit $scenario.ASC .012 $year
    $portfolio = $startInvestments + ($premium/$initialPremium - 1) *
        ([decimal]'16.858' + [decimal]'.904' + [decimal]'4.231' + [decimal]'.14' * $initialPremium)
    $earningPortfolio = $portfolio
    if ($corrections -ge 2) { $earningPortfolio = ($openingPortfolio + $portfolio)/2 }
    $yieldIncome = ($earningPortfolio - [decimal]'4.215') * [decimal]'.059'
    $benefits = $premium + $asc * [decimal]'7.85'/[decimal]'16.2' * (Price-Index .033 .025 $year) + $yieldIncome
    $mbr = [decimal](@(.889,.894,.890,.889,.888,.889,.890,.892,.893,.894)[$year-1]) + [decimal]$scenario.MbrShift*$phase
    if ($scenario.Id -eq 'S5' -and $year -in @(2,3)) { $mbr += [decimal]'.004' }
    $incurred = $premium * $mbr
    $costIndex = Price-Index .023 .022 $year
    $admin = $premium*([decimal]'.109' - [decimal]'.004' * $phase) + $asc*[decimal]'.142'*$costIndex

    $carve = $scenario.Id -eq 'S3'
    $claimMove = if ($carve) { [decimal]'-.005' } else { [decimal]'.012' }
    $fillMove = if ($carve) { [decimal]'.005' } else { [decimal]'.012' }
    $claimAnchors = $scenario.Claims
    if ($corrections -ge 4) { $claimAnchors = @([decimal]'1.920', $scenario.Claims[1], $scenario.Claims[2]) }
    $claims = Path-Unit $claimAnchors $claimMove $year
    $fills = Path-Unit $scenario.Fills $fillMove $year
    $grossFactor = if ($carve) { 1 - [decimal]'.13'*$phase } else { [decimal]1 }
    $billings = $claims/[decimal]'1.905' * $grossFactor * (
        [decimal]'106.9'*(Price-Index .034 .026 $year) +
        [decimal]'89.3'*(Price-Index ([decimal]'.053' + [decimal]$scenario.SpecialtyAdd) .031 $year))
    $pbmGross = $claims * [decimal]'5.45' * $costIndex * (1 + ([decimal]$scenario.PbmFactor - 1) * $phase)
    $pbmCost = $billings - $pbmGross
    $pbmProcessing = $claims * [decimal]'1.55' * $costIndex
    $patients = Path-Unit $scenario.Care .012 $year
    $otherCareIndex = Price-Index .027 .023 $year
    $riskFees = $patients * [decimal]'13.2' * $maPriceIndex * $maRealized
    $assessmentFees = (Path-Unit $scenario.Assess .012 $year) * [decimal]'.45' * $otherCareIndex
    $otherCareFees = [decimal]'2.18' * $otherCareIndex
    $services = $billings + $riskFees + $assessmentFees + $otherCareFees
    $careCostRatio = if ($scenario.Id -eq 'S5') { [decimal]'.90'+[decimal]'.025'*(1-$lastFade) } else { [decimal]'.90' }
    $careCost = $riskFees*$careCostRatio + $patients*[decimal]'1.73' * $costIndex +
        $assessmentFees*[decimal]'.78' + $otherCareFees*[decimal]'.85'

    $rx = [decimal]'114.8'*$fills/[decimal]'1.865'*(Price-Index .035 .026 $year)
    $front = [decimal]'20.75' * (Price-Index ([decimal]'.002'+([decimal]$scenario.RetailFactor-1)*[decimal]'.12') `
        ([decimal]'.002'+([decimal]$scenario.RetailFactor-1)*[decimal]'.12') $year) * $otherCareIndex
    $ancillary = [decimal]'2.45' * (Price-Index .012 .012 $year) * $costIndex
    $rxGross = $fills * [decimal]'11.55' * $costIndex * (1 + ([decimal]$scenario.RetailFactor-1)*$phase)
    $pharmacy = $rx + $front + $ancillary
    $retailCost = $rx - $rxGross + $front*[decimal]'.69'
    $storeExpense = ([decimal]'12.70'*(1 + [decimal]'.43'*($fills/[decimal]'1.865'-1)) +
        [decimal]4*$fills + [decimal]'.79') * $costIndex + $ancillary*[decimal]'.67'
    $corporate = [decimal]'.30'*(Price-Index -.025 -.025 $year) + [decimal]'.31'
    $corporateCost = [decimal]'2.4' * $costIndex
    if ($scenario.Id -ne 'S4' -and $year -ge 2) { $corporateCost += [decimal]'.55' * $costIndex }
    $netting = [decimal]'70.25'*(1 + [decimal]$scenario.ElimEnd*($rx/[decimal]'114.8'-1)) *
        (1 + [decimal]'.27'*($claims/[decimal]'1.905'-1))
    if ($carve) { $netting *= 1 - [decimal]'.10' * $phase }
    $revenue = $benefits + $services + $pharmacy + $corporate - $netting
    $capRatio = [decimal]'.0076' + [decimal]'.0002' * $lastFade + [decimal]$scenario.CapexAdd * $phase
    if ($scenario.Id -ne 'S4' -and $year -in @(2,3)) { $capRatio += [decimal]'.00065' }
    $capex = $revenue * $capRatio
    $dep = $revenue * ([decimal]'.0067' + [decimal]'.0003' * $lastFade)
    $amort = [decimal](@(1.65,1.53,1.42,1.30,1.17,1.03,.90,.76,.62,.52)[$year-1])
    $sbc = $revenue * [decimal]'.00194'
    $benefitProfit = $benefits - $incurred - $admin - [decimal]'.18' * $dep - [decimal]'.54' * $amort - [decimal]'.23' * $sbc
    $serviceProfit = $services - $pbmCost - $pbmProcessing - $careCost - [decimal]'.29' * $dep - [decimal]'.32' * $amort - [decimal]'.24' * $sbc
    $retailProfit = $pharmacy - $retailCost - $storeExpense - [decimal]'.46' * $dep - [decimal]'.14' * $amort - [decimal]'.28' * $sbc
    $corporateProfit = $corporate - $corporateCost - [decimal]'.07' * $dep - [decimal]'.25' * $sbc
    return @{
        Rev=$revenue; Benefits=$benefits; Services=$services; Pharmacy=$pharmacy; Corporate=$corporate; Eliminated=$netting
        BP=$benefitProfit; SP=$serviceProfit; PP=$retailProfit; CP=$corporateProfit; YieldIncome=$yieldIncome
        Dep=$dep; Amort=$amort; Capex=$capex; SBC=$sbc; Premium=$premium; Medical=$incurred
        DrugCost=$pbmCost + $retailCost - $netting; PbmBillings=$billings; Portfolio=$portfolio
        InsuranceLong=$startInsuranceLt * $premium/$initialPremium; ClaimsVolume=$claims
    }
}

function Get-Transition([string]$id, [int]$year) {
    [decimal]$transitionCost = 0
    if ($id -eq 'S4' -and $year -le 2) { $transitionCost = [decimal]'.224' }
    if ($id -ne 'S4' -and $year -le 4) { $transitionCost = [decimal]'1.4' * [decimal](@(.18,.50,.25,.07)[$year-1]) }
    if ($id -eq 'S3' -and $year -in @(2,3,4,5)) { $transitionCost += [decimal]'.24' }
    if ($id -eq 'S5' -and $year -in @(2,3,4)) { $transitionCost += [decimal]'.16' }
    $transitionCost
}

function Get-AccrualPayments([int]$year) {
    switch ($year) {
        1 { return [decimal]'.51' }
        2 { return [decimal]'.443' }
        3 { return [decimal]'.671' }
        9 { return [decimal]'.25' }
        10 { return [decimal]'.25' }
        default { return [decimal]'.38' }
    }
}

function Solve-Case($scenario, [int]$corrections, [decimal]$r, [string]$mode) {
    $endingCash = $startCash
    $endingDebt = $initialDebt
    $endingEquity = $capital0 - $endingDebt - $pension
    $endingInvestments = $startInvestments
    $longClaim = $startInsuranceLt
    $working = $startWC
    $otherLong = $openingOtherLong
    $intang = [decimal]'24.224'
    $property = [decimal]'13.322'
    $lastRevenue = $anchorSales
    $pv = [decimal]0
    $discount = [decimal]1
    $historicalWeights = @(1,.94,.86,.80,.73,.66,.60,.54,.48,.42,.37)
    $quarterSales = $q4Rev.Benefits + $q4Rev.Services + $q4Rev.Pharmacy + $q4Rev.Corporate - $q4Rev.Eliminated
    $lastCalendar = @{Rev=$quarterSales; Benefits=$q4Rev.Benefits; Services=$q4Rev.Services; Pharmacy=$q4Rev.Pharmacy
        Corporate=$q4Rev.Corporate; Eliminated=$q4Rev.Eliminated; BP=$q4Ebit.Benefits; SP=$q4Ebit.Services
        PP=$q4Ebit.Pharmacy; CP=$q4Ebit.Corporate; Dep=$q4Dep; Amort=$q4Amort; Capex=$q4Cap; SBC=$q4Sbc}
    $rows = @()
    Close-Enough ($endingCash+$endingInvestments-$longClaim+$working+$otherLong+$intang+$property+$operatingRights+$goodwill) $capital0 'Opening balance'
    for ($period=1; $period -le 10; $period++) {
        $calendar = Get-Sales $scenario $period $endingInvestments $corrections
        $weightNew = [decimal]349/365
        $weightOld = if ($period -eq 1) { $q4Fraction } else { [decimal]16/365 }
        if ($corrections -ge 3) {
            $year = $valuationDate.Year + $period
            $daysNew = if ([datetime]::IsLeapYear($year)) { 366 } else { 365 }
            $daysOld = if ([datetime]::IsLeapYear($year - 1)) { 366 } else { 365 }
            $weightNew = [decimal]($daysNew - 16)/$daysNew
            if ($period -gt 1) { $weightOld = [decimal]16/$daysOld }
        }
        $periodFlows = @{}
        foreach ($k in $lastCalendar.Keys) {
            if ($k -in @('Portfolio','InsuranceLong','PbmBillings','DrugCost','Medical','Premium','YieldIncome','ClaimsVolume')) { continue }
            $periodFlows[$k] = $weightOld*$lastCalendar[$k] + $weightNew*$calendar[$k]
        }
        $sales = $periodFlows.Rev
        $recurringEbit = $periodFlows.BP + $periodFlows.SP + $periodFlows.PP + $periodFlows.CP
        $depreciation = $periodFlows.Dep
        $amortization = $periodFlows.Amort
        $investmentInProperty = $periodFlows.Capex
        $ar = $sales*[decimal]'36.5'/365
        $netTrade = ([decimal]'18.240' - [decimal]'17.875') * $calendar.DrugCost / 234
        $pharmacyClaims = [decimal]'26.296' * $calendar.PbmBillings/[decimal]'196.2'
        $medicalClaims = [decimal]'16.858' * $calendar.Medical / ($initialPremium * [decimal]'.8965')
        $insuranceCurrent = [decimal]'.904' * $calendar.Premium/$initialPremium
        $otherCurrent = $openingOtherCurrent * ([decimal]'.38' + [decimal]'.62' * $sales/$anchorSales)
        $cashTiming = if ($period -eq 1) { [decimal]'.455' } else { [decimal]'.65' }
        $nextWC = $ar + $netTrade - $pharmacyClaims - $medicalClaims - $insuranceCurrent + $otherCurrent + $cashTiming
        if ($mode -eq 'PreFade' -and $period -gt 5) {
            $fifth = $rows[4]
            $scale = $sales/$fifth.Revenue
            $recurringEbit = $fifth.RecurringEBIT*$scale
            $depreciation = $fifth.Dep*$scale
            $amortization = $fifth.Amort*$scale
            $investmentInProperty = $fifth.Capex*$scale
            $nextWC = $fifth.WC*$scale
        }
        $wcUse = $nextWC - $working
        $cashAdd = $startCash * ($sales - $lastRevenue)/$anchorSales
        $buyFiles = $purchaseFileBase * $sales/$anchorSales
        if ($scenario.Id -eq 'S2' -and $period -in @(2,3,4,5)) { $buyFiles += [decimal]'.12' }
        $accruedPayments = Get-AccrualPayments $period
        $otherUse = ($calendar.Portfolio-$endingInvestments) - ($calendar.InsuranceLong-$longClaim) +
            $buyFiles + $accruedPayments + $cashAdd
        $da = $depreciation + $amortization
        $increment = $investmentInProperty - $da + $wcUse + $otherUse
        $draw = if ($mode -eq 'NoNewDebt') { [decimal]0 } else { $leverage * $increment }
        $newRate = [decimal]'.058' + [decimal]$scenario.DebtAdd
        $legacyWeight = [decimal]$historicalWeights[$period-1]
        $debtCoupon = $legacyWeight*[decimal]'.05075'+(1-$legacyWeight)*$newRate
        $interest = $endingDebt * $debtCoupon
        $transition = Get-Transition $scenario.Id $period
        $ebit = $recurringEbit - $transition
        $minority = [decimal]'.034'*$sales/$anchorSales
        $ni = ($ebit - $interest)*(1-$normalizedTax) - $minority
        $taxAsset = switch ($period) { 1 { [decimal]'.132' } 2 { [decimal]'.088' } default { [decimal]0 } }
        $owner = $ni + $taxAsset + $da - $investmentInProperty - $wcUse - $otherUse + $draw

        $working = $nextWC
        $endingCash += $cashAdd
        $endingInvestments = $calendar.Portfolio
        $longClaim = $calendar.InsuranceLong
        $property += $investmentInProperty - $depreciation
        $intang += $buyFiles - $amortization
        $otherLong += $accruedPayments
        $endingDebt += $draw
        $endingEquity += $ni + $taxAsset - $owner
        $totalAssets = $endingCash + $endingInvestments - $longClaim + $working + $property + $intang + $otherLong + $operatingRights + $goodwill
        Close-Enough $totalAssets ($endingDebt + $endingEquity + $pension) "Balance $($scenario.Id) year $period"
        Close-Enough $sales ($periodFlows.Benefits+$periodFlows.Services+$periodFlows.Pharmacy+$periodFlows.Corporate-$periodFlows.Eliminated) "Revenue $($scenario.Id) year $period"
        $discount *= 1/(1+$r)
        $pv += $owner*$discount
        $rows += [pscustomobject]@{
            ID=$scenario.Id; Period=$period; Revenue=$sales; Growth=$sales/$lastRevenue-1; EBIT=$ebit; RecurringEBIT=$recurringEbit
            Margin=$ebit/$sales; Benefits=$periodFlows.Benefits; Services=$periodFlows.Services; Pharmacy=$periodFlows.Pharmacy
            CorpNet=$periodFlows.Corporate-$periodFlows.Eliminated; Interest=$interest; CashTaxRelief=$taxAsset
            Tax=($ebit-$interest)*$normalizedTax; NI=$ni; CashNI=$ni+$taxAsset; SBC=$periodFlows.SBC
            DA=$da; Dep=$depreciation; Amort=$amortization; Capex=$investmentInProperty; WC=$working; WCUse=$wcUse
            Other=$otherUse; NetInvestment=$increment; Borrow=$draw; OwnerCF=$owner; DF=$discount
            Assets=$totalAssets; Debt=$endingDebt; Equity=$endingEquity; Portfolio=$endingInvestments
            CalendarRevenue=$calendar.Rev; CalendarEBIT=$calendar.BP+$calendar.SP+$calendar.PP+$calendar.CP
            CalendarClaims=$calendar.ClaimsVolume; CalendarAdjHealthServices=$calendar.SP+$calendar.Amort*[decimal]'.32'
        }
        $lastRevenue = $sales
        $lastCalendar = $calendar
    }
    $last = $rows[9]
    $terminalEBIT = $last.RecurringEBIT * (1+$terminalGrowth)
    $terminalNOPAT = $terminalEBIT * (1-$normalizedTax)
    $requiredInvestment = $terminalGrowth/$r * $terminalNOPAT
    Close-Enough $requiredInvestment ($terminalNOPAT * ($terminalGrowth/$r)) 'Terminal reinvestment'
    $coupon = [decimal]$historicalWeights[10]*[decimal]'.05075' + (1-[decimal]$historicalWeights[10])*$newRate
    $terminalNI = ($terminalEBIT - $endingDebt*$coupon) * (1-$normalizedTax) -
        [decimal]'.034' * $last.Revenue/$anchorSales * (1+$terminalGrowth)
    $terminalDraw = if ($mode -eq 'NoNewDebt') { [decimal]0 } else { $leverage*$requiredInvestment }
    $terminalFCFE = $terminalNI - $requiredInvestment + $terminalDraw
    $terminalPV = $terminalFCFE/($r-$terminalGrowth)*$discount
    $parentCash = $unrestricted + ($q4Cfo-$q4Cap)*(1-$q4Fraction) - $dividend
    if ($corrections -ge 1) {
        $contractuallyDatedCash = $controlledSubstances + $interestOnSettlement
        $parentCash += $contractuallyDatedCash*(1-$q4Fraction) - $contractuallyDatedCash
    }
    $excess = $parentCash - $minParentCash
    $raw = ($terminalPV+$pv+$excess-$pension)/$float
    $probability = [decimal]$scenario.P
    if ($corrections -ge 5) {
        if ($scenario.Id -eq 'S1') { $probability -= [decimal]'.05' }
        if ($scenario.Id -eq 'S5') { $probability += [decimal]'.05' }
    }
    [pscustomobject]@{ ID=$scenario.Id; Name=$scenario.Name; Probability=$probability
        Price=[math]::Max([decimal]0,$raw); Raw=$raw; Retention=$terminalGrowth/$r; NOPAT=$terminalNOPAT
        TerminalInvest=$requiredInvestment; TerminalNI=$terminalNI; TerminalOwner=$terminalFCFE
        TerminalPV=$terminalPV; ExplicitPV=$pv; Excess=$excess; Rows=$rows }
}

if ([decimal]100/[decimal]'1.21' -ne [decimal]100/([decimal]'1.10'*[decimal]'1.10')) { throw 'Decimal control' }
$zeroRaw = (([decimal]14*[decimal]'3.75') - $initialDebt - $pension - [decimal]'2.50') /
    ((1+$rate)*(1+$rate))/$float
$zero = [pscustomobject]@{ID='S6';Name='Creditor Restructuring';Probability=[decimal]'.02';Price=[decimal]0;Raw=$zeroRaw}
Close-Enough ((Total @($cases | ForEach-Object { [decimal]$_.P })) + $zero.Probability) 1 'Probabilities'
$versions = foreach ($stage in 0..5) {
    $run = foreach ($scenario in $cases) { Solve-Case $scenario $stage $rate 'Base' }
    Close-Enough ((Total @($run | ForEach-Object { $_.Probability })) + $zero.Probability) 1 "Stage $stage probabilities"
    [pscustomobject]@{Stage=$stage; Cases=$run; Weighted=Total @($run | ForEach-Object { $_.Price * $_.Probability })}
}
$recomputed = $versions[0].Cases
$final = $versions[5].Cases
if ($WriteFiles) {
    # These prior CSV files enter only after all independent forecasts finish.
    $prior = Import-Csv (Join-Path $PSScriptRoot '02-model-values-Final.csv')
    for ($i=0; $i -lt $prior.Count; $i++) { Close-Enough $recomputed[$i].Price ([decimal]$prior[$i].Price) "Original $($prior[$i].ID)" }
    $oldRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules-Final.csv')
    $reRows = @($recomputed | ForEach-Object { $_.Rows })
    for ($i=0; $i -lt $oldRows.Count; $i++) {
        Close-Enough $reRows[$i].Revenue ([decimal]$oldRows[$i].Revenue) "Revenue $i"
        Close-Enough $reRows[$i].OwnerCF ([decimal]$oldRows[$i].OwnerCF) "FCFE $i"
        Close-Enough $reRows[$i].Assets ([decimal]$oldRows[$i].NetOperatingAssets) "Assets $i"
    }
    $final | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation -Encoding UTF8
    $final | Select-Object -Property * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation -Encoding UTF8
}

$chain = foreach ($stage in 0..5) {
    $casesAtStage = $versions[$stage].Cases + @($zero)
    foreach ($caseAtStage in $casesAtStage) {
        [pscustomobject]@{Stage=$stage; ID=$caseAtStage.ID; Name=$caseAtStage.Name; Probability=$caseAtStage.Probability
            Value=$caseAtStage.Price; Raw=$caseAtStage.Raw; Weighted=$versions[$stage].Weighted}
    }
}
$sensitivity = foreach ($scenario in $cases) {
    $low = Solve-Case $scenario 5 ($rate-[decimal]'.01') 'Base'
    $high = Solve-Case $scenario 5 ($rate+[decimal]'.01') 'Base'
    $noDraw = Solve-Case $scenario 5 $rate 'NoNewDebt'
    $noFade = Solve-Case $scenario 5 $rate 'PreFade'
    [pscustomobject]@{ID=$scenario.ID; Minus100=$low.Price; Plus100=$high.Price; NoBorrow=$noDraw.Price; PreFade=$noFade.Price}
}
if ($WriteFiles) {
    $chain | Export-Csv (Join-Path $PSScriptRoot '03-refute-chain.csv') -NoTypeInformation -Encoding UTF8
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
}
'Verified r {0}; L {1}; shares {2}; Q4 revenue {3:N3}; Q4 EBIT {4:N3}; S6 raw {5:N4}' -f `
    $rate,$leverage,$float,($q4Rev.Benefits+$q4Rev.Services+$q4Rev.Pharmacy+$q4Rev.Corporate-$q4Rev.Eliminated),(Total @($q4Ebit.Values)),$zeroRaw
$chain | Format-Table Stage,ID,Probability,@{N='Value';E={'{0:F6}' -f $_.Value}},@{N='Weighted';E={'{0:F6}' -f $_.Weighted}}
$sensitivity | Format-Table -AutoSize
