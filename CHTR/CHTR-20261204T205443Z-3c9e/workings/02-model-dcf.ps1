param([switch]$Sweep, [switch]$ExportSchedules)
$ErrorActionPreference = 'Stop'
$treasury = [decimal]'0.0508'
$erp = [decimal]'0.0462'
$baseRate = $treasury + $erp
$growth = [decimal]'.020'
$bookTaxRate = [decimal]'.240'
$cashTaxRates = '.177','.185','.195','.205','.215','.225','.232','.238','.240','.240'
$shareCount = [decimal]'164.783045'
$listedCash = [decimal]'.573'
$minimumCash = [decimal]'.573'
$excess = $listedCash - $minimumCash
$principal = [decimal]'108.574'
$carryingDebt = [decimal]'107.052'
$vendorDebt = [decimal]'1.180'
$financeLeases = [decimal]'1.000'
$reportedEquity = [decimal]'29.820'
$seriesAPreferred = [decimal]'.159'
$coxPreferredBook = [decimal]'5.852'
$coxPreferredFace = [decimal]'6.000'
$coxPreferredCash = [decimal]'.4125'
$coxConversionPrice = [decimal]'477.41'
$coxAsConvertedUnits = $coxPreferredFace*[decimal]1000/$coxConversionPrice
$coxConversionClaimShare = $coxAsConvertedUnits/($shareCount+$coxAsConvertedUnits)
$otherFinancing = [decimal]'1.842'  # accrued interest 1.455 plus currency debt hedges 0.387
$initialBookDebt = $carryingDebt + $vendorDebt + $financeLeases
$investedCapital = $initialBookDebt + $reportedEquity + $seriesAPreferred + $otherFinancing - $excess
$debtShare = $initialBookDebt / $investedCapital
$quarter4Amort = [decimal]'.870'
$legacyIntangAmort = '.135','.120','.100','.070','.045','.025','.015','.010','.005','.000'
$openingPPE = [decimal]'62.786'
$openingIntang = [decimal]'6.091'
$openingFranchiseGoodwill = [decimal]'97.663'
$openingOwc = [decimal]'4.396' + [decimal]'1.249' - ([decimal]'14.644' - $vendorDebt - [decimal]'1.455')
$openingTaxLiab = [decimal]'18.819'
$legacyRate = [decimal]'.0535'
$seriesACouponCash = [decimal]'.0126'
$seriesAFace = [decimal]'.180'
$fiscalMaturities = '2.305','6.516','7.183','16.588','9.383','6.537','6.117','6.001','3.900','2.441'
$info = @{
    A = @{Probability=[decimal]'.25'; Refinance=[decimal]'.061'; Return=[decimal]'.106'}
    B = @{Probability=[decimal]'.50'; Refinance=[decimal]'.066'; Return=[decimal]'.101'}
    C = @{Probability=[decimal]'.20'; Refinance=[decimal]'.074'; Return=$null}
    D = @{Probability=[decimal]'.05'}
}
$driverRows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-drivers.csv'))
$periods = 10
$freezeAfter = 6
$closingStub = [decimal]65 / [decimal]92
$remainingQ4 = [decimal]27 / [decimal]92
$newYearPart = [decimal]338 / [decimal]365
$nwcRevenueCoefficient = [decimal]'.080'
$nwcHandsetCoefficient = [decimal]'.140'
$distressEbitda = [decimal]'16.0'
$distressCapex = [decimal]'7.0'
$distressCashTax = [decimal]'2.0'
$distressFriction = [decimal]'2.0'
$distressPeriod = 4
$usdPerShareScale = [decimal]1000
$stressedTotalLimit = [decimal]'5.75'
$stressedFirstLienLimit = [decimal]'3.90'
$openingFirstLien = [decimal]'81.840'
$comcastEbit2024 = [decimal]'23.297'
$comcastCapital2024 = [decimal]'4.907' + [decimal]'94.186' + [decimal]'86.038' - [decimal]'7.322'
$comcastCapital2023 = [decimal]'2.069' + [decimal]'95.021' + [decimal]'83.226' - [decimal]'6.215'
$comcastAvgInvestments = ([decimal]'8.647' + [decimal]'9.385') / [decimal]2
$ranges = [ordered]@{
    Price=@('-7.5','6.5'); Accounts=@('-3.4','2.7'); Savings=@('-1.05','1.10'); Capex=@('-1.35','1.65')
    Refinance=@('-.009','.012'); Mobile=@('-2.0','4.0'); Growth=@('.015','.025'); Tax=@('-.018','.025')
    Working=@('-.065','.115'); Return=@('-.003','.013')
    MobileAttach=@('-3.1','3.6'); Commercial=@('-.055','.065'); VideoMix=@('-1.5','1.2')
    Depreciation=@('-.63','.70'); Programming=@('-.05','.06'); DistressCF=@('-1.5','1.5')
}

$check = [decimal]'1.10' * [decimal]'1.10'
if ([decimal]121 / $check -ne [decimal]100) { throw 'Decimal sanity check failed' }

function Get-Drivers([object[]]$anchors, [int]$year) {
    $lower = $anchors[0]
    $upper = $anchors[-1]
    foreach ($anchor in $anchors) {
        if ([int]$anchor.Year -le $year) { $lower = $anchor }
        if ([int]$anchor.Year -ge $year) { $upper = $anchor; break }
    }
    $fraction = [decimal]0
    if ($lower.Year -ne $upper.Year) {
        $fraction = ([decimal]$year - [decimal]$lower.Year) / ([decimal]$upper.Year - [decimal]$lower.Year)
    }
    $result = @{}
    foreach ($column in $lower.PSObject.Properties.Name) {
        if ($column -in 'ID','Year') { continue }
        $a = [decimal]$lower.$column
        $b = [decimal]$upper.$column
        $result[$column] = $a + $fraction * ($b - $a)
    }
    $lowerTake = [decimal]$lower.InternetAccounts / [decimal]$lower.Passings
    $upperTake = [decimal]$upper.InternetAccounts / [decimal]$upper.Passings
    $result.InternetAccounts = $result.Passings * ($lowerTake + $fraction*($upperTake-$lowerTake))
    return $result
}

function Get-Operations([hashtable]$d, [decimal]$amort, [decimal]$capexShift) {
    $monthFactor = [decimal]12 / [decimal]1000
    $internet = $d.InternetAccounts * $d.InternetYield * $monthFactor
    $mobile = $d.MobileLines * $d.MobileYield * $monthFactor
    $video = $d.VideoAccounts * $d.VideoYield * $monthFactor
    $voice = $d.VoiceAccounts * $d.VoiceYield * $monthFactor
    $small = $d.SmallAccounts * $d.SmallYield * $monthFactor
    $enterprise = $d.EnterpriseSites * $d.EnterpriseYield * $monthFactor
    $devices = $d.Devices * $d.DevicePrice / [decimal]1000
    $revenue = $internet+$mobile+$video+$voice+$small+$enterprise+$d.Ads+$devices+$d.OtherRevenue
    $programming = $video * $d.VideoCostPct
    $mobileDirect = $d.MobileLines * $d.MobileCost * $monthFactor
    $direct = $mobileDirect + $devices*[decimal]'.70' + ($small+$enterprise)*[decimal]'.25' +
        ($d.Ads+$d.OtherRevenue)*[decimal]'.54' + $d.InternetAccounts*[decimal]'2.4'*$monthFactor
    $field = [decimal]'6.72' * $d.FieldIndex
    $care = ($d.InternetAccounts+$d.SmallAccounts+[decimal]'1.3')*$d.CareCost*$monthFactor
    $sales = $d.InternetAccounts*$d.SalesCost*$monthFactor
    $sbc = $revenue*$d.SbcPct
    $expense = $programming+$direct+$field+$care+$sales+$d.Overhead+$sbc-$d.NetSaving
    $capex = $d.CustomerEquipment+$d.Scalable+$d.Upgrade+$d.Support+$d.Extensions+$capexShift
    $da = $d.TangibleDA+$amort
    [ordered]@{
        Internet=$internet; Mobile=$mobile; Video=$video; Voice=$voice; Small=$small; Enterprise=$enterprise
        Advertising=$d.Ads; Devices=$devices; OtherRevenue=$d.OtherRevenue; Revenue=$revenue
        Programming=$programming; MobileDirect=$mobileDirect; Direct=$direct; Field=$field; Care=$care; Sales=$sales
        Overhead=$d.Overhead; Savings=$d.NetSaving; Sbc=$sbc; Expense=$expense; EBIT=$revenue-$expense-$da
        Capex=$capex; EquipmentCapex=$d.CustomerEquipment; ScalableCapex=$d.Scalable; UpgradeCapex=$d.Upgrade+$capexShift
        SupportCapex=$d.Support; ExtensionCapex=$d.Extensions; DA=$da; Amort=$amort; OtherCapital=$d.OtherCapital
        Integration=$d.Integration; InternetAccounts=$d.InternetAccounts; InternetYield=$d.InternetYield
        Passings=$d.Passings; MobileLines=$d.MobileLines; MobileYield=$d.MobileYield
        VideoAccounts=$d.VideoAccounts; VoiceAccounts=$d.VoiceAccounts; EnterpriseSites=$d.EnterpriseSites
    }
}

$qDrivers = Get-Drivers @($driverRows | Where-Object ID -eq 'Q') 0
$q = Get-Operations $qDrivers $quarter4Amort 0
$qPreTax = $q.EBIT/[decimal]4 - ($principal+$vendorDebt+$financeLeases)*$legacyRate/[decimal]4
$qBookedTax = $qPreTax*$bookTaxRate
$qCashTax = $qPreTax*[decimal]'.16'
$qOperatingWCUse = [decimal]'.22'
$qOtherCashUses = ($q.OtherCapital+$q.Integration+$coxPreferredCash+$seriesACouponCash)/[decimal]4
$qOwnerBeforeFinancing = $qPreTax-$qCashTax+($q.DA-$q.Capex)/[decimal]4-$qOperatingWCUse-$qOtherCashUses
$debtAtDate = $principal+$vendorDebt+$financeLeases-$qOwnerBeforeFinancing*$closingStub

function Get-Value([string]$id, [decimal]$rate, [hashtable]$shock, [string]$mode) {
    $scenario = $info[$id]
    if ($id -eq 'D') {
        $estate = ($distressEbitda-$distressCapex-$distressCashTax+[decimal]$shock.DistressCF)/$rate
        $claims = $debtAtDate+$otherFinancing+$coxPreferredFace+$seriesAFace+$distressFriction
        $factor = [decimal]1
        for ($index=1; $index -le $distressPeriod; $index++) { $factor *= [decimal]1+$rate }
        $raw = ($estate-$claims)/$factor/$shareCount*$usdPerShareScale
        return [pscustomobject]@{ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Estate=$estate; Claims=$claims}
    }
    $taxRate = $bookTaxRate + [decimal]$shock.Tax
    $terminalGrowth = $growth
    if ($shock.ContainsKey('Growth')) { $terminalGrowth = [decimal]$shock.Growth }
    $terminalReturn = $rate
    if ($null -ne $scenario.Return) { $terminalReturn = [math]::Max($rate,[decimal]($scenario.Return+[decimal]$shock.Return)) }
    $refinance = $scenario.Refinance+[decimal]$shock.Refinance
    $leverage = $debtShare
    if ($mode -eq 'CashOnly') { $leverage = [decimal]0 }
    $anchors = @($driverRows | Where-Object ID -eq $id)
    $debt = $debtAtDate
    $firstLien = $openingFirstLien
    $interestRunRate = $debt*$legacyRate
    $ppe = $openingPPE+($q.Capex-$q.DA+$q.Amort)/[decimal]4*$closingStub
    $intang = $openingIntang-$q.Amort/[decimal]4*$closingStub
    $wc = $openingOwc+$qOperatingWCUse*$closingStub
    $otherCap = $investedCapital-$openingPPE-$openingIntang-$openingFranchiseGoodwill-$openingOwc+$openingTaxLiab
    $otherCap += $q.OtherCapital/[decimal]4*$closingStub
    $taxLiab = $openingTaxLiab+($qBookedTax-$qCashTax)*$closingStub
    $openingCapital = $ppe+$intang+$openingFranchiseGoodwill+$wc+$otherCap-$taxLiab
    $common = $openingCapital-$debt-$otherFinancing-$coxPreferredBook-$seriesAPreferred
    $factor = [decimal]1
    $pv = [decimal]0
    $schedule = New-Object System.Collections.Generic.List[object]
    $frozen = @{}
    for ($year=1; $year -le $periods; $year++) {
        $d = Get-Drivers $anchors $year
        $phase = [decimal]($year-1)/[decimal]9
        $d.InternetYield += [decimal]$shock.Price*$phase
        $d.InternetAccounts += [decimal]$shock.Accounts*$phase
        $d.NetSaving += [decimal]$shock.Savings*$phase
        $d.MobileCost += [decimal]$shock.Mobile*$phase
        $d.MobileLines += [decimal]$shock.MobileAttach*$phase
        $d.SmallYield *= [decimal]1+[decimal]$shock.Commercial*$phase
        $d.EnterpriseYield *= [decimal]1+[decimal]$shock.Commercial*$phase
        $d.VideoAccounts += [decimal]$shock.VideoMix*$phase
        $d.TangibleDA += [decimal]$shock.Depreciation*$phase
        $d.VideoCostPct += [decimal]$shock.Programming*$phase
        $capexAdjustment = [decimal]$shock.Capex*[math]::Min([decimal]1,([decimal]($year-1)/[decimal]4))
        $plannedAmort = [decimal]$legacyIntangAmort[$year-1]
        if ($year -le 6) { $plannedAmort += $quarter4Amort }
        if ($year -eq 7) { $plannedAmort += [decimal]'.620' }
        $amort = [math]::Min($intang,$plannedAmort)
        $op = Get-Operations $d $amort $capexAdjustment
        if ($year -eq 1) {
            foreach ($key in @($op.Keys)) {
                if ($key -in 'InternetAccounts','InternetYield','Passings','MobileLines','MobileYield','VideoAccounts','VoiceAccounts','EnterpriseSites') { continue }
                $op[$key] = $op[$key]*$newYearPart+($q[$key]/[decimal]4)*$remainingQ4
            }
        }
        $revenue = $op.Revenue
        $handsetWorking = $nwcHandsetCoefficient+[decimal]$shock.Working
        $targetWc = $openingOwc+$qOperatingWCUse+($revenue-$q.Revenue)*$nwcRevenueCoefficient +
            ($op.MobileLines-$q.MobileLines)*$handsetWorking
        if ($year -eq $freezeAfter) {
            $frozen = @{Margin=$op.EBIT/$revenue; Capex=$op.Capex/$revenue; DA=$op.DA/$revenue
                WC=$targetWc/$revenue; Other=$op.OtherCapital/$revenue; Expense=$op.Expense/$revenue}
        }
        if ($mode -eq 'Freeze' -and $year -gt $freezeAfter) {
            $op.EBIT = $revenue*$frozen.Margin
            $op.Capex = $revenue*$frozen.Capex
            $op.DA = $revenue*$frozen.DA
            $op.Expense = $revenue*$frozen.Expense
            $targetWc = $revenue*$frozen.WC
        }
        $wcChange = $targetWc-$wc
        $interest = $interestRunRate+$seriesACouponCash
        $pretax = $op.EBIT-$interest
        $bookTax = [math]::Max([decimal]0,$pretax)*$taxRate
        $cashTax = [math]::Max([decimal]0,$pretax)*([decimal]$cashTaxRates[$year-1]+[decimal]$shock.Tax)
        $taxDeferral = $bookTax-$cashTax
        $commonIncome = $pretax-$bookTax-$coxPreferredCash
        $otherInvestment = $op.OtherCapital+$op.Integration-$taxDeferral
        $netInvestment = $op.Capex-$op.DA+$wcChange+$otherInvestment
        $borrowing = $leverage*$netInvestment
        if ($id -eq 'C') {
            $lendableEbitda = $op.EBIT + $op.DA
            $firstLienPaydown = [math]::Max([decimal]0,$firstLien-$stressedFirstLienLimit*$lendableEbitda)
            $totalPaydown = [math]::Max([decimal]0,$debt-$stressedTotalLimit*$lendableEbitda)
            $requiredPaydown = [math]::Max($firstLienPaydown,$totalPaydown)
            if ($requiredPaydown -gt 0) { $borrowing = [math]::Min($borrowing,-$requiredPaydown) }
            $firstLien = [math]::Max([decimal]0,$firstLien+[math]::Min([decimal]0,$borrowing))
        }
        $cf = $commonIncome-$netInvestment+$borrowing
        $newDebt = $debt+$borrowing
        $scheduled = [decimal]$fiscalMaturities[$year-1]
        $retired = $scheduled+[math]::Max([decimal]0,-$borrowing-$scheduled)
        $issued = [math]::Max([decimal]0,$scheduled+$borrowing)
        $interestRunRate += $issued*$refinance-$retired*$legacyRate
        $ppe += $op.Capex-($op.DA-$op.Amort)
        $intang -= $op.Amort
        $wc = $targetWc
        $otherCap += $op.OtherCapital
        $taxLiab += $taxDeferral
        $assetSide = $ppe+$intang+$openingFranchiseGoodwill+$wc+$otherCap-$taxLiab
        $common += $commonIncome-$op.Integration-$cf
        $fundingSide = $newDebt+$otherFinancing+$coxPreferredBook+$seriesAPreferred+$common
        if ([math]::Abs($assetSide-$fundingSide) -gt [decimal]'.0000001') { throw "Balance sheet fails: $id period $year" }
        $factor *= [decimal]1+$rate
        $pv += $cf/$factor
        $row = [ordered]@{ID=$id; Period=$year; Date=("{0}-12-04" -f (2026+$year))}
        foreach ($key in $op.Keys) { $row[$key] = $op[$key] }
        $row.Margin=$op.EBIT/$revenue; $row.NOPAT=$op.EBIT*([decimal]1-$taxRate)
        $row.OpenDebt=$debt; $row.Interest=$interest; $row.Pretax=$pretax; $row.BookTax=$bookTax; $row.CashTax=$cashTax
        $row.CommonNI=$commonIncome; $row.DeltaWC=$wcChange; $row.OtherInv=$otherInvestment; $row.NetInv=$netInvestment
        $row.NewBorrow=$borrowing; $row.OwnerCF=$cf; $row.PV=$cf/$factor
        $row.PPE=$ppe; $row.Intang=$intang; $row.GoodwillFranchises=$openingFranchiseGoodwill; $row.OperatingWC=$wc
        $row.OtherNetOp=$otherCap; $row.DeferredTaxLiability=$taxLiab; $row.InvestedCapital=$assetSide
        $row.Debt=$newDebt; $row.OtherFinancing=$otherFinancing; $row.Preferred=$coxPreferredBook+$seriesAPreferred
        $row.CommonBook=$common; $row.BalanceDifference=$assetSide-$fundingSide
        $schedule.Add([pscustomobject]$row)
        $debt = $newDebt
    }
    $last = $schedule[-1]
    $terminalRevenue = $last.Revenue*([decimal]1+$terminalGrowth)
    $terminalEBIT = $last.Margin*$terminalRevenue
    $terminalInterest = $interestRunRate+$seriesACouponCash
    $terminalTax = [math]::Max([decimal]0,$terminalEBIT-$terminalInterest)*$taxRate
    $terminalNI = $terminalEBIT-$terminalInterest-$terminalTax-$coxPreferredCash
    $terminalNOPAT = $terminalEBIT*([decimal]1-$taxRate)
    $fraction = $terminalGrowth/$terminalReturn
    $terminalInvestment = $fraction*$terminalNOPAT
    if ($mode -eq 'Freeze') {
        $terminalInvestment = $terminalRevenue*($frozen.Capex-$frozen.DA+$frozen.Other) +
            ($terminalRevenue-$last.Revenue)*$frozen.WC
    }
    $terminalBorrow = $terminalInvestment*$leverage
    $terminalCF = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalCF/($rate-$terminalGrowth)
    # Replace the CHTRP perpetuity implicit in the terminal year with redemption and remaining coupons.
    $seriesAFactor = [decimal]1
    $seriesAPV = [decimal]0
    for ($j=1; $j -le 3; $j++) {
        $seriesAFactor *= [decimal]1+$rate
        $seriesAPV += $seriesACouponCash/$seriesAFactor
    }
    $seriesAPV += $seriesAFace/$seriesAFactor
    $seriesAAdjustment = ($seriesACouponCash/($rate-$terminalGrowth)-$seriesAPV)/$factor
    $pvTerminal = $terminalValue/$factor
    # Value the preferred's fixed coupon consistently, then allocate the incremental
    # exercise value of its common conversion right without changing the legacy denominator.
    $coxFixedCouponAdjustment = ($coxPreferredCash/($rate-$terminalGrowth)-$coxPreferredCash/$rate)/$factor
    $commonBeforeOption = $pv+$pvTerminal+$excess+$seriesAAdjustment+$coxFixedCouponAdjustment
    $remainingCommon = $commonBeforeOption
    $exerciseFactor = [decimal]1
    $optionPV = [decimal]0
    $optionYear = $null
    for ($exerciseYear=0; $exerciseYear -le $periods; $exerciseYear++) {
        $preferredRemaining = $coxPreferredCash/$rate/$exerciseFactor
        $conversionProceeds = ($remainingCommon+$preferredRemaining)*$coxConversionClaimShare
        $netTransfer = $conversionProceeds-$preferredRemaining
        if ($netTransfer -gt $optionPV -and $conversionProceeds*$exerciseFactor -gt $coxPreferredFace) {
            $optionPV = $netTransfer
            $optionYear = $exerciseYear
        }
        if ($exerciseYear -lt $periods) {
            $remainingCommon -= $schedule[$exerciseYear].PV
            $exerciseFactor *= [decimal]1+$rate
        }
    }
    $raw = ($commonBeforeOption-$optionPV)/$shareCount*$usdPerShareScale
    return [pscustomobject]@{
        ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Schedule=$schedule; PV=$pv; TV=$terminalValue
        PVTV=$pvTerminal; R=$terminalReturn; ReinvestPct=$fraction; TerminalRevenue=$terminalRevenue
        TerminalNI=$terminalNI; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest
        TerminalTax=$terminalTax; TerminalNOPAT=$terminalNOPAT; TerminalInv=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; PrefAdjustment=$seriesAAdjustment
        CoxFixedAdjustment=$coxFixedCouponAdjustment; CoxOptionPV=$optionPV; CoxOptionYear=$optionYear
    }
}

$base = @{}
$weighted = [decimal]0
foreach ($id in 'A','B','C','D') {
    $case = Get-Value $id $baseRate @{} 'Base'
    $base[$id] = $case
    $weighted += $case.Value*$info[$id].Probability
}
'Constants r={0:P2}; g={1:P2}; shares={2}; excess={3:N3}; IC={4:N3}; L={5:P6}; opening debt={6:N3}' -f $baseRate,$growth,$shareCount,$excess,$investedCapital,$debtShare,$debtAtDate
'Q4 combined revenue={0:N3}; EBIT={1:N3}; capex={2:N3}; D&A={3:N3}; FCF after modeled claims={4:N3}; prior-date sweep={5:N3}' -f ($q.Revenue/4),($q.EBIT/4),($q.Capex/4),($q.DA/4),$qOwnerBeforeFinancing,($qOwnerBeforeFinancing*$closingStub)
$comcastAvgCapital = ($comcastCapital2024+$comcastCapital2023)/[decimal]2
'Comcast 2024 peer ROIC: {0:P2} excluding cash; {1:P2} excluding cash and investments' -f ($comcastEbit2024*([decimal]1-$bookTaxRate)/$comcastAvgCapital),($comcastEbit2024*([decimal]1-$bookTaxRate)/($comcastAvgCapital-$comcastAvgInvestments))
foreach ($id in 'A','B','C','D') {
    $case = $base[$id]
    $minus = (Get-Value $id ($baseRate-[decimal]'.01') @{} 'Base').Value
    $plus = (Get-Value $id ($baseRate+[decimal]'.01') @{} 'Base').Value
    $cash = (Get-Value $id $baseRate @{} 'CashOnly').Value
    $freeze = (Get-Value $id $baseRate @{} 'Freeze').Value
    '{0}: Value={1:N2} Raw={2:N2} Minus={3:N2} Plus={4:N2} Cash-only={5:N2} Freeze={6:N2}' -f $id,$case.Value,$case.Raw,$minus,$plus,$cash,$freeze
    if ($id -eq 'D') {
        'Distressed EV={0:N3}; Claims={1:N3}' -f $case.Estate,$case.Claims
        continue
    }
    '  PV={0:N3}; TV={1:N3}; PVTV={2:N3}; R={3:P2}; g/R={4:P2}; P11 Revenue={5:N3}; EBIT={6:N3}; Interest={7:N3}; Taxes={8:N3}; NI={9:N3}; NOPAT={10:N3}; NetInv={11:N3}; Borrow={12:N3}; OCF={13:N3}; PrefAdj={14:N3}' -f $case.PV,$case.TV,$case.PVTV,$case.R,$case.ReinvestPct,$case.TerminalRevenue,$case.TerminalEBIT,$case.TerminalInterest,$case.TerminalTax,$case.TerminalNI,$case.TerminalNOPAT,$case.TerminalInv,$case.TerminalBorrow,$case.TerminalCF,$case.PrefAdjustment
    '  Cox fixed preferred adjustment={0:N3}; option transfer present value={1:N3}; exercise proxy in period {2}' -f $case.CoxFixedAdjustment,$case.CoxOptionPV,$case.CoxOptionYear
    if ($ExportSchedules) {
        $case.Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    }
}
'Weighted value: {0:N4}' -f $weighted
if ($Sweep) {
    $ranking = foreach ($assumption in $ranges.Keys) {
        $endValues = foreach ($end in $ranges[$assumption]) {
            $testWeight = [decimal]0
            foreach ($id in 'A','B','C','D') {
                $v = Get-Value $id $baseRate @{$assumption=[decimal]$end} 'Base'
                $testWeight += $v.Value*$info[$id].Probability
            }
            $testWeight
        }
        [pscustomobject]@{Assumption=$assumption; Low=$endValues[0]; High=$endValues[1]; Span=[math]::Abs($endValues[1]-$endValues[0])}
    }
    $ranking | Sort-Object Span -Descending | ForEach-Object {
        '{0}: low {1:N2}; high {2:N2}; span {3:N2}' -f $_.Assumption,$_.Low,$_.High,$_.Span
    }
}
