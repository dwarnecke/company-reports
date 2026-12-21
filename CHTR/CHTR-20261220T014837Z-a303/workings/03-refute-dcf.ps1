param([switch]$SaveSchedules,[switch]$Original,[switch]$TerminalFixOnly,[switch]$NoTaxCorrection,[switch]$NoAssetCorrection)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Core calendar-year spending, before transition capex. 2027 is anchored to the
# Nov 6 interim CFO outlook. 2028-29 extend it using the disclosed legacy run-rate
# and scenario-specific Cox and maintenance allowances.
$CoreCapex = @{
    'Managed Erosion'      = @(11.00,9.55,9.55)
    'Bundle Adoption'      = @(11.00,10.15,10.35)
    'Access Parity'        = @(10.80,9.25,9.00)
    'Cox Integration Stall'= @(11.00,9.85,9.70)
    'Wholesale Reset'      = @(10.95,9.45,9.40)
}
$ApplyTerminalDebtFix = -not $Original
$ApplyCapexCorrection = -not ($Original -or $TerminalFixOnly)
$ApplyTaxCorrection = $ApplyCapexCorrection -and -not $NoTaxCorrection
$ApplyAssetCorrection = $ApplyTaxCorrection -and -not $NoAssetCorrection
$CashTaxes2026ThroughQ3 = 0.064+0.101+0.431
$CashTaxGuide2026High = 0.800
$ComscorePayment = 0.004
$ComscoreYears = (([datetime]'2028-06-30')-([datetime]'2026-12-19')).TotalDays/365.25
$ComscoreBookProxy = 0.0049*2/3
if($ApplyAssetCorrection){
    $InvestedCapital-=$ComscoreBookProxy
    $L=$BookDebt/$InvestedCapital
    $OtherLongAssets-=$ComscoreBookProxy
}

function Get-ExcessValue([double]$Rate,$OperatingExcess) {
    if($ApplyAssetCorrection){return $OperatingExcess+$ComscorePayment/[math]::Pow(1+$Rate,$ComscoreYears)}
    return $OperatingExcess
}

function Get-Sum($Values) {
    return ($Values | Measure-Object -Sum).Sum
}

function Get-Interpolated($Values, [int]$Year) {
    for ($i = 1; $i -lt $ProfileYears.Count; $i++) {
        if ($Year -le $ProfileYears[$i]) {
            $weight = ($Year - $ProfileYears[$i-1]) / ($ProfileYears[$i] - $ProfileYears[$i-1])
            return $Values[$i-1] + ($Values[$i] - $Values[$i-1]) * $weight
        }
    }
    return $Values[-1]
}

function Get-PeriodFlows($Map, $PreviousQuarter, [int]$Year, $Season) {
    $flows = [ordered]@{}
    foreach ($key in $Map.Keys) {
        $flows[$key] = [double]($Map[$key] - $StubShare * $Map[$key] * $Season[$key] + $StubShare * $PreviousQuarter[$key])
    }
    return $flows
}

$q4RevenueTotal = Get-Sum $Q4Revenue.Values
$q4DepAmort = $Q4Costs.Dep + $Q4Costs.Amort
$q4OperatingIncome = $q4RevenueTotal - (Get-Sum $Q4Costs.Values) - $EipDebt*$EipOperatingCost/4
$q4CapexTotal = Get-Sum $Q4Capex.Values
$q4BookTax = [math]::Max(0.0,($q4OperatingIncome-$Q4FinancingInterest)*$BookTaxRate)
$q4CashTax = [math]::Max(0.0,$q4BookTax-$NormalizedQ4Deductions)
if ($ApplyTaxCorrection) {
    $q4CashTax=[math]::Min($q4CashTax,$CashTaxGuide2026High-$CashTaxes2026ThroughQ3)
}
$q4Investment = $q4CapexTotal-$q4DepAmort+$Q4OperatingWc+$Q4OtherOperating
$q4CashToCommon = $q4OperatingIncome - $Q4FinancingInterest - $CoxPreferredDividend/4 - $q4CashTax - $q4Investment
$cashBeforeDraw = $ReportedCash + $ElapsedQuarter*$q4CashToCommon - $TenderCash - $TenderAccruedFees - $Q4NonIncomeDebtCashUse
$bridgeRevolver = [math]::Max(0.0,$MinimumCash-$cashBeforeDraw)
$openCash = $cashBeforeDraw+$bridgeRevolver
$excess = [math]::Max(0.0,$openCash-$MinimumCash)+$NonOperatingAsset
$principalAtSep = $PrincipalDebt+$FinanceLeases+$VendorFinancing+$RedeemablePreferred
$openDebt = $principalAtSep-$TenderPrincipal-$Q4NonIncomeDebtCashUse+$bridgeRevolver
$openInterest = $principalAtSep*$BaseCoupon-$TenderCoupon-$Q4NonIncomeDebtCashUse*$BaseCoupon+$bridgeRevolver*0.054
$unrestrictedWorkingCash = $openCash - [math]::Max(0.0,$openCash-$MinimumCash)
$openPpe = $PpeOpen+$ElapsedQuarter*($q4CapexTotal-$Q4Costs.Dep)
$openRelationships = $IntangiblesOpen-$ElapsedQuarter*$Q4Costs.Amort
$openCurrent = $OrdinaryReceivables+$OperatingCurrentOther+$ElapsedQuarter*$Q4OperatingWc
$openOther = $OtherLongAssets+$ElapsedQuarter*$Q4OtherOperating
$openDeferredTax = $DeferredTaxOpen+$ElapsedQuarter*($q4BookTax-$q4CashTax)
$openOpAssets = $unrestrictedWorkingCash+$openCurrent+$NetEip+$openPpe+$openRelationships+$GoodwillFranchises+$openOther
$openOpLiab = $OpAccountsPayable+$OtherLongLiabilities+$openDeferredTax
$financeMisc = $HedgeLiability+$InterestAccrual+$PensionDeficit
$openCommon = $openOpAssets-$openOpLiab-$openDebt-$financeMisc-$CoxPreferredBook

function New-OperatingPlan($Case) {
    $lastVolumes = $OpenVolumes
    $priorRevQuarter = $Q4Revenue
    $priorCostQuarter = @{}
    foreach ($key in $Q4Costs.Keys) { $priorCostQuarter[$key]=$Q4Costs[$key] }
    $priorCapQuarter = $Q4Capex
    $depreciationBase = 10.9
    $previousCalendarRevenue = 49.720+$q4RevenueTotal
    $previousEipDebt = $EipDebt
    for ($year = 1; $year -le 10; $year++) {
        $volume = [ordered]@{}
        $average = [ordered]@{}
        foreach ($key in $lastVolumes.Keys) {
            $volume[$key] = Get-Interpolated $Case[$key] $year
            $average[$key] = ($volume[$key]+$lastVolumes[$key])/2
        }
        $netMonths = 12.0/1000
        $resInternet = $average.Legacy+$average.Cox
        $dataYield = Get-Interpolated $Case.InternetYield $year
        $coxYield = Get-Interpolated $Case.CoxYield $year
        $mobileYield = Get-Interpolated $Case.MobileYield $year
        $videoGross = $average.Video * (Get-Interpolated $Case.VideoGross $year) * $netMonths
        $appUnitAllocation = 7.5 + 0.34 * [math]::Min($year,7)
        $appAllocation = $average.Video*$appUnitAllocation*$netMonths
        $enterpriseYield = [math]::Pow(1.018,$year)
        $coxBusinessYield = [math]::Pow(1.013,$year)
        $equipment = $average.Mobile*0.39*550*[math]::Pow(1.011,$year)/1000
        $ancillary = 1.08*[math]::Pow(1.012,$year)
        $linearImpressions = [math]::Pow($average.Video/$OpenVolumes.Video,0.85)
        $linearFill = [math]::Pow(0.988,$year)
        $linearPrice = [math]::Pow(1.022,$year)
        $linearAd = 1.10*$linearImpressions*$linearFill*$linearPrice
        $digitalImpressions = [math]::Pow(1.105,[math]::Min($year,5))*[math]::Pow(1.042,[math]::Max(0,$year-5))
        $digitalAd = 0.47*$digitalImpressions*[math]::Pow(1.015,$year)
        $political = if ($year -le 7) {
            (@{ 1=0.035; 2=0.40; 3=0.04; 4=0.30; 5=0.045; 6=0.41; 7=0.05 })[$year]
        } else { 0.22 }
        $shock = if ($year -eq $AdTroughYear) { $AdTrough } else { 0.0 }
        $calendarRev = [ordered]@{
            Internet=($average.Legacy*$dataYield+$average.Cox*$coxYield)*$netMonths
            Mobile=$average.Mobile*$mobileYield*$netMonths
            Video=$videoGross-$appAllocation
            Voice=$average.Voice*(Get-Interpolated $Case.VoiceYield $year)*$netMonths
            Small=$average.Small*(Get-Interpolated $Case.SmallYield $year)*$netMonths*(1-0.012*($year -eq $AdTroughYear))
            Enterprise=3.035*$average.Enterprise*$enterpriseYield*(1-0.006*($year -eq $AdTroughYear))
            Cox=3.385*$average.CoxBusiness*$coxBusinessYield
            Ad=($linearAd+$digitalAd)*(1-$shock)+$political
            Other=$equipment+$ancillary
        }
        $calendarSales = Get-Sum $calendarRev.Values
        $season = @{ Internet=.25; Mobile=.26; Video=.248; Voice=.248; Small=.249; Enterprise=.255; Cox=.257; Ad=.283; Other=.276 }
        $revenue = Get-PeriodFlows $calendarRev $priorRevQuarter $year $season
        $newRevQuarter = @{}
        foreach ($key in $calendarRev.Keys) { $newRevQuarter[$key]=$calendarRev[$key]*$season[$key] }
        $priorRevQuarter = $newRevQuarter
        $sales = Get-Sum $revenue.Values
        $prices = [math]::Pow(1+$GrowthInflation,$year)
        $passingFactor = $average.Passings/$OpenVolumes.Passings
        $serviceFactor = ($resInternet+$average.Small)/($OpenVolumes.Legacy+$OpenVolumes.Cox+$OpenVolumes.Small)
        $productActivity = ($resInternet+$average.Small+0.32*$average.Mobile+0.25*$average.Video)/
            ($OpenVolumes.Legacy+$OpenVolumes.Cox+$OpenVolumes.Small+0.32*$OpenVolumes.Mobile+0.25*$OpenVolumes.Video)
        $program = $average.Video*67.5*[math]::Pow(1.031,$year)*(Get-Interpolated $Case.ProgramMix $year)*$netMonths - $appAllocation
        $equipmentDebt = $EipDebt*$equipment/($OpenVolumes.Mobile*0.39*550/1000)
        $mobileDirect = $average.Mobile*(Get-Interpolated $Case.MobileUnitCost $year)*$netMonths
        $direct = $mobileDirect+0.915*$equipment+0.40*$calendarRev.Ad+
            0.151*($calendarRev.Small+$calendarRev.Enterprise+$calendarRev.Cox)+0.98*$prices+
            $previousEipDebt*$EipOperatingCost
        $previousEipDebt = $equipmentDebt
        $savings = (Get-Interpolated $Case.Saving $year) + (Get-Interpolated $Case.Consolidation $year)
        $promo = Get-Interpolated $Case.Promo $year
        $transition = Get-Interpolated $Case.Transition $year
        $depreciationBase = 0.79*$depreciationBase+0.21*(9.55*(0.66*$passingFactor+0.34*$productActivity)*[math]::Pow(1.012,$year))
        $amort = (@(0.89,0.83,0.78,0.74,0.69,0.65,0.61,0.51,0.32,0.07))[$year-1]
        $calendarCosts = [ordered]@{
            Programming=$program; Direct=$direct
            Field=6.52*$prices*(0.79*$passingFactor+0.21*$serviceFactor)-0.35*$savings+
                (Get-Interpolated $Case.ServiceInvestment $year)
            Care=3.50*$prices*(0.30+0.70*$productActivity)-0.25*$savings
            Sales=4.38*$prices*(0.40+0.60*$serviceFactor)+$promo-0.12*$savings
            Overhead=6.23*$prices*(0.75+0.25*$calendarSales/66.2)-0.28*$savings+$StreamingFundingExpense*$prices
            Transition=$transition; SBC=0.68*[math]::Pow(1.02,$year)
            Dep=$depreciationBase; Amort=$amort
        }
        $priorCostQuarter.Direct += $(if ($year -eq 1) { $EipDebt*$EipOperatingCost/4 } else { 0 })
        $costSeason = @{}
        foreach ($key in $calendarCosts.Keys) { $costSeason[$key]=0.25 }
        $costSeason.Direct=0.265
        $costs = Get-PeriodFlows $calendarCosts $priorCostQuarter $year $costSeason
        $priorCostQuarter = @{}
        foreach ($key in $calendarCosts.Keys) { $priorCostQuarter[$key]=$calendarCosts[$key]*$costSeason[$key] }
        $calendarCap = [ordered]@{
            Equipment=2.75*$productActivity*[math]::Pow(1.013,$year)
            Scale=1.67*(0.55*$passingFactor+0.45*$productActivity)*[math]::Pow(1.018,$year)
            Rebuild=(Get-Interpolated $Case.Rebuild $year)+$Case.LateReplacement*[math]::Pow([math]::Max(0.0,($year-7)/3.0),1.6)
            Support=2.04*(0.67+0.33*$productActivity)*[math]::Pow(1.018,$year)+0.17*$transition
            Rural=(Get-Interpolated $Case.Rural $year)
            Extensions=(Get-Interpolated $Case.Ext $year)
        }
        if ($year -eq $AdTroughYear) { $calendarCap.Extensions-=0.16 }
        if ($ApplyCapexCorrection -and $year -le 3) {
            $transitionCapital=0.17*$transition
            $target=$CoreCapex[$Case.Name][$year-1]+$transitionCapital
            if ($year -eq $AdTroughYear) { $target-=0.16 }
            $reduction=(Get-Sum $calendarCap.Values)-$target
            $calendarCap.Extensions-=0.50*$reduction
            $calendarCap.Rebuild-=0.30*$reduction
            $calendarCap.Rural-=0.20*$reduction
            if ($calendarCap.Rural -lt 0.0) {
                $calendarCap.Extensions+=$calendarCap.Rural
                $calendarCap.Rural=0.0
            }
            if ($calendarCap.Extensions -lt 0.0 -or $calendarCap.Rebuild -lt 0.0) {
                throw "Capex phasing produced negative spend for $($Case.Name) in $year."
            }
        }
        $capSeason = @{}
        foreach ($key in $calendarCap.Keys) { $capSeason[$key]=0.25 }
        $capexLines = Get-PeriodFlows $calendarCap $priorCapQuarter $year $capSeason
        $priorCapQuarter = @{}
        foreach ($key in $calendarCap.Keys) { $priorCapQuarter[$key]=$calendarCap[$key]*$capSeason[$key] }
        $depreciation = $costs.Dep
        $amortization = $costs.Amort
        $beforeDa = $sales - (Get-Sum $costs.Values) + $depreciation + $amortization
        $ebit = $beforeDa - $depreciation - $amortization
        $planDebtCap = Get-Interpolated $Case.DebtCap $year
        [pscustomobject]@{
            P=$year; Sales=$sales; Product=$revenue; Costs=$costs; CapexLines=$capexLines; Capex=(Get-Sum $capexLines.Values)
            Margin=$ebit/$sales; EBIT=$ebit; AdjustedEbitda=$beforeDa+$costs.SBC; D=$depreciation; A=$amortization
            SmallShock=($year -eq $AdTroughYear); MobileDevice=$equipment; EipDebt=$equipmentDebt
            NetFixed=$volume.Legacy+$volume.Cox+0.919*$volume.Small; Lines=$volume.Mobile
            Legacy=$volume.Legacy; Cox=$volume.Cox; VideoSubs=$volume.Video; Price=$revenue.Internet/(12*$resInternet)*1000
            EffectiveMobileYield=$revenue.Mobile/(12*$average.Mobile)*1000
            Volume=$volume; PlanDebtCap=$planDebtCap
        }
        $lastVolumes=$volume
        $previousCalendarRevenue=$calendarSales
    }
}

function Get-Value($Case, $Operating, [double]$Rate, [switch]$NoBorrow, [switch]$Peak, [switch]$Convert) {
    $debt=$openDebt
    $coupon=$openInterest/$openDebt
    $ppe=$openPpe
    $intangibles=$openRelationships
    $current=$openCurrent
    $payables=$OpAccountsPayable
    $netInstallment=$NetEip
    $otherAssets=$openOther
    $otherLiab=$OtherLongLiabilities
    $deferred=$openDeferredTax
    $common=$openCommon
    $taxCarry=$DtaCarryforwardPool
    $constantFinanceMisc=$financeMisc
    $preferredBook=$CoxPreferredBook
    $dividend=$CoxPreferredDividend
    $shareCount=$Shares
    if ($Convert) {
        $dividend=0
        $common+=$preferredBook
        $preferredBook=0
        $shareCount=$ConvertedShares
    }
    $output = [System.Collections.Generic.List[object]]::new()
    $lastWc=$unrestrictedWorkingCash+$current+$netInstallment-$payables
    $baseTtm=49.720+$q4RevenueTotal
    $lastRevenue=$baseTtm
    $pvFlow=0.0
    $peakRecord=$null
    $peakMargin=-[double]::MaxValue
    $remainingFinite=$openRelationships
    foreach ($candidate in $Operating) {
        $actualAmort=[math]::Min($remainingFinite,$candidate.A)
        $actualMargin=($candidate.EBIT+$candidate.A-$actualAmort)/$candidate.Sales
        if ($actualMargin -gt $peakMargin) {
            $peakRecord=$candidate
            $peakMargin=$actualMargin
            $peakAmort=$actualAmort
            $peakDA=$candidate.D+$actualAmort
        }
        $remainingFinite-=$actualAmort
    }
    $wcAssetsRatio=($OrdinaryReceivables+$OperatingCurrentOther)/$baseTtm
    $wcLiabilityRatio=$OpAccountsPayable/$baseTtm
    $rNew=$Rate+$Case.PremiumR
    foreach ($row in $Operating) {
        $period=$row.P
        $sales=$row.Sales
        $fixedRatios=$Peak -and $period -ge $peakRecord.P
        $growthRate=$sales/$lastRevenue-1
        $ebit=$row.EBIT
        $addbacks=$row.Costs.SBC
        $dep=$row.D
        $amort=[math]::Min($intangibles,$row.A)
        $ebit+=$row.A-$amort
        $capex=$row.Capex
        if ($fixedRatios) {
            $ebit=$peakMargin*$sales
            $dep=$peakDA/$peakRecord.Sales*$sales
            $amort=[math]::Min($intangibles,$peakAmort/$peakRecord.Sales*$sales)
            $dep-=$amort
            $capex=$peakRecord.Capex/$peakRecord.Sales*$sales
            $addbacks=$peakRecord.Costs.SBC/$peakRecord.Sales*$sales
        }
        $ebitda=$ebit+$dep+$amort
        $lenderEbitda=$ebitda+$addbacks+$row.Costs.Transition
        $openPeriodDebt=$debt
        $interest=$debt*$coupon
        $taxableEarnings=[math]::Max(0.0,$ebit-$interest)
        $limitedInterest=[math]::Max(0.0,$interest-0.30*$ebitda)
        $statTax=$taxableEarnings*$BookTaxRate
        $taxDeferral=[math]::Max(-0.16,[math]::Min(0.64,($capex-$dep)*0.15))
        $taxDeferral*=[math]::Min(1.0,(11-$period)/4)
        $carryUsed=[math]::Min($taxCarry,[math]::Min(0.075,[math]::Max(0.0,$statTax-$taxDeferral)))
        $taxCarry-=$carryUsed
        $bookTax=$statTax+$limitedInterest*$BookTaxRate
        $cashTax=[math]::Max(0.0,$bookTax-$carryUsed-$taxDeferral)
        $taxTiming=$bookTax-$cashTax
        $netIncome=$ebit-$interest-$dividend-$bookTax
        $badDebtLock=if ($row.SmallShock) { 0.15 } else { 0 }
        $current=$wcAssetsRatio*$sales+$badDebtLock
        $payables=$wcLiabilityRatio*$sales
        $netInstallment=($EipGross+$RestrictedCash-$EipDebt)*$row.EipDebt/$EipDebt
        $wc=$unrestrictedWorkingCash+$current+$netInstallment-$payables
        if ($fixedRatios) {
            $peakWc = $unrestrictedWorkingCash+($wcAssetsRatio-$wcLiabilityRatio)*$peakRecord.Sales+
                ($EipGross+$RestrictedCash-$EipDebt)*$peakRecord.EipDebt/$EipDebt
            if ($peakRecord.SmallShock) { $peakWc+=0.15 }
            $wc=$peakWc/$peakRecord.Sales*$sales
            $payables=$unrestrictedWorkingCash+$current+$netInstallment-$wc
        }
        $wcInvestment=$wc-$lastWc
        $lastWc=$wc
        $otherOperating=0.12*([math]::Max(0.50,$sales/$baseTtm))
        $otherReinvestment=$otherOperating-$taxTiming
        $investment=$capex-$dep-$amort+$wcInvestment+$otherReinvestment
        $normalBorrow=$L*$investment
        $ceiling=$row.PlanDebtCap*$lenderEbitda+$unrestrictedWorkingCash
        $maturity=[math]::Min($debt,$Maturities[$period-1])
        $netBorrow=[math]::Max(-$maturity,[math]::Min($normalBorrow,$ceiling-$debt))
        if ($NoBorrow) { $netBorrow=[math]::Min(0.0,$netBorrow) }
        $oldRetired=$maturity
        $reissued=[math]::Max(0.0,$maturity+$netBorrow)
        $newCoupon=$Case.Refi
        if ($period -eq $AdTroughYear -or $period -eq ($AdTroughYear+1)) { $newCoupon+=0.008 }
        $interestRunRate=$debt*$coupon-$oldRetired*$BaseCoupon+$reissued*$newCoupon
        $debt+=$netBorrow
        $coupon=$interestRunRate/$debt
        $ownerFlow=$netIncome-$investment+$netBorrow
        $pv=$ownerFlow/[math]::Pow(1+$Rate,$period)
        $pvFlow+=$pv
        $ppe+=$capex-$dep
        $intangibles-=$amort
        $otherAssets+=$otherOperating
        $deferred+=$taxTiming
        $opAssets=$unrestrictedWorkingCash+$current+$netInstallment+$ppe+$intangibles+$GoodwillFranchises+$otherAssets
        $opLiabs=$payables+$otherLiab+$deferred
        $common+=$netIncome-$ownerFlow
        $balance=$opAssets-$opLiabs-$debt-$constantFinanceMisc-$preferredBook-$common
        if ([math]::Abs($balance) -gt 0.0000001) {
            throw ('Balance failed for {0}, period {1}: {2}' -f $Case.Name,$period,$balance)
        }
        $output.Add([pscustomobject]@{
            P=$period; Sales=$sales; Growth=$growthRate; Margin=$ebit/$sales; EBIT=$ebit; EBITDA=$ebitda
            Interest=$interest; Preferred=$dividend; BookTax=$bookTax; CashTax=$cashTax; NI=$netIncome
            Capex=$capex; DA=$dep+$amort; WC=$wcInvestment; OtherRe=$otherReinvestment; Invest=$investment
            Borrow=$netBorrow; Flow=$ownerFlow; PV=$pv; Debt=$debt; OpeningDebt=$openPeriodDebt
            Maturity=$maturity; Reissue=$reissued; Coupon=$coupon; Ratio=$debt/$lenderEbitda; RequiredPay=$normalBorrow-$netBorrow
            PPE=$ppe; FiniteIntangible=$intangibles; GoodwillFranchise=$GoodwillFranchises
            Cash=$unrestrictedWorkingCash; Current=$current; NetInstallment=$netInstallment; OtherAsset=$otherAssets
            Payables=$payables; OtherLiabs=$otherLiab; DeferredTax=$deferred; NetWC=$wc
            Assets=$opAssets; Liabilities=$opLiabs; MiscFinance=$constantFinanceMisc; PreferredBook=$preferredBook
            Common=$common; Balanced=$balance; Product=$row.Product; Costs=$row.Costs; CapexLines=$row.CapexLines
            Fixed=$row.NetFixed; MobileLines=$row.Lines; Legacy=$row.Legacy; Cox=$row.Cox; VideoSubs=$row.VideoSubs
            Price=$row.Price; MobileYield=$row.EffectiveMobileYield
        })
        $lastRevenue=$sales
    }
    $last=$output[$output.Count-1]
    $terminalSales=$last.Sales*(1+$Growth)
    $terminalEbit=$last.Margin*$terminalSales
    $terminalNopat=$terminalEbit*(1-$BookTaxRate)
    $terminalInterest=$debt*$coupon
    $terminalTax=([math]::Max(0.0,$terminalEbit-$terminalInterest)+
        [math]::Max(0.0,$terminalInterest-0.30*($terminalEbit+$last.DA*(1+$Growth))))*$BookTaxRate
    $terminalNet=$terminalEbit-$terminalInterest-$dividend-$terminalTax
    $terminalNetInvestment=$Growth/$rNew*$terminalNopat
    $terminalBorrow=$L*$terminalNetInvestment
    if ($NoBorrow) { $terminalBorrow=0 }
    $terminalOther=0.12*([math]::Max(0.50,$terminalSales/$baseTtm))
    $terminalWc=$last.NetWC*$Growth
    $terminalDA=$last.DA*(1+$Growth)
    $terminalCapex=$terminalNetInvestment+$terminalDA-$terminalWc-$terminalOther
    $terminalFlow=$terminalNet-$terminalNetInvestment+$terminalBorrow
    $terminalValue=$terminalFlow/($Rate-$Growth)
    $terminalDiscount=[math]::Pow(1+$Rate,10)
    $pvTerminal=$terminalValue/$terminalDiscount
    $pvPreferredFix=$dividend*(1/($Rate-$Growth)-1/$Rate)/$terminalDiscount
    $fixedDebtInterest=0.0
    if ($ApplyTerminalDebtFix) {
        # At constant c and growing new borrowing B, debt in year n is
        # [D - B/g] + (B/g)*(1+g)^n. Only the second component's coupon grows.
        $fixedDebtInterest=$coupon*($debt-$terminalBorrow/$Growth)
    }
    # The suffix PV also handles Access Parity crossing the interest deduction
    # threshold in the tail. Six hundred growth periods bound the omitted PV
    # below one billionth of a dollar per share in all modeled sensitivities.
    $suffix=[double[]]::new(601)
    for($n=599;$n -ge 0;$n--) {
        $scale=[math]::Pow(1+$Growth,$n)
        $actualInterest=($terminalInterest-$fixedDebtInterest)*$scale+$fixedDebtInterest
        $earnings=$terminalEbit*$scale-$actualInterest
        $limited=[math]::Max(0.0,$actualInterest-0.30*($terminalEbit+$terminalDA)*$scale)
        $tax=([math]::Max(0.0,$earnings)+$limited)*$BookTaxRate
        $flow=$earnings-$tax-$dividend+($terminalBorrow-$terminalNetInvestment)*$scale
        $suffix[$n]=$suffix[$n+1]+$flow/[math]::Pow(1+$Rate,11+$n)
    }
    $pvDebtFix=$suffix[0]-$pvTerminal-$pvPreferredFix
    $unfloored=($pvFlow+$suffix[0]+(Get-ExcessValue $Rate $excess))/$shareCount
    return [pscustomobject]@{
        Rows=$output; Raw=$unfloored; Value=[math]::Max(0.0,$unfloored); PVFlow=$pvFlow; PVTerm=$pvTerminal; PVPrefFix=$pvPreferredFix; R=$rNew
        PVDebtFix=$pvDebtFix; TailPV=$suffix; FixedDebtInterest=$fixedDebtInterest
        TS=$terminalSales; TE=$terminalEbit; TD=$terminalDA; TI=$terminalInterest; TT=$terminalTax; TN=$terminalNet
        TNOPAT=$terminalNopat; TR=$terminalNetInvestment; TB=$terminalBorrow; TF=$terminalFlow; TV=$terminalValue
        TCap=$terminalCapex; Twc=$terminalWc; Tother=$terminalOther; Peak=$peakRecord.P
    }
}

function Get-Default([double]$Rate) {
    $ev=$DefaultCase.Ebitda*$DefaultCase.Multiple
    $claimCash=$ev+$DefaultCase.Cash-$DefaultCase.PriorityCosts
    $seniorSurplus=$claimCash-$DefaultCase.DebtAtEvent-$CoxPreference
    $stub=[math]::Max(0.0,$claimCash-$DefaultCase.RecapDebt)*$DefaultCase.StubFraction
    $dateFactor=[math]::Pow(1+$Rate,$DefaultCase.Year)
    [pscustomobject]@{
        EV=$ev; Available=$claimCash; Unfloored=$seniorSurplus; Stub=$stub
        Raw=$seniorSurplus/$Shares/$dateFactor
        Value=([math]::Max(0.0,$seniorSurplus)+$stub)/$Shares/$dateFactor
    }
}

function Get-CommonValue($Case, $Operating, [double]$Rate, [switch]$NoBorrow, [switch]$Peak) {
    $base = Get-Value $Case $Operating $Rate -NoBorrow:$NoBorrow -Peak:$Peak
    $converted = Get-Value $Case $Operating $Rate -NoBorrow:$NoBorrow -Peak:$Peak -Convert
    $legacyFraction=$Shares/$ConvertedShares
    $preferredFraction=1-$legacyFraction
    $couponValue=$CoxPreferredDividend/$Rate
    $bestPreferred=$couponValue
    $exercise=$null
    $bestCommon=$base.Raw*$Shares
    $basePaid=0.0
    $convertedPaid=0.0
    for ($at=0; $at -le 65; $at++) {
        $discountAt=[math]::Pow(1+$Rate,$at)
        $couponsToDate=$couponValue*(1-1/$discountAt)
        if ($at -le 10) {
            if ($at -gt 0) {
                $basePaid+=$base.Rows[$at-1].PV
                $convertedPaid+=$converted.Rows[$at-1].PV
            }
            $remainderAll=$converted.PVFlow+$converted.TailPV[0]-$convertedPaid
            $priorCommon=$basePaid
        } else {
            $remainderAll=$converted.TailPV[$at-10]
            $couponsAfterForecast=$couponValue*(1/[math]::Pow(1+$Rate,10)-1/$discountAt)
            $priorCommon=$base.PVFlow+$converted.TailPV[0]-$remainderAll-$couponsAfterForecast
        }
        $preferredIfExercise=$couponsToDate+$preferredFraction*$remainderAll
        if ($preferredIfExercise -gt $bestPreferred) {
            $bestPreferred=$preferredIfExercise
            $exercise=$at
            $bestCommon=$priorCommon+$legacyFraction*$remainderAll+(Get-ExcessValue $Rate $excess)
        }
        $intrinsicShareAt=$remainderAll*$discountAt/$ConvertedShares
        # The August 2031 call condition is proxied at whole forecast-year ends.
        if ($at -ge 5 -and $intrinsicShareAt -ge 1.30*$CoxConversionPrice) { break }
    }
    $optionDelta=$bestCommon-$base.Raw*$Shares
    $base | Add-Member -NotePropertyName BeforeOption -NotePropertyValue $base.Raw
    $base | Add-Member -NotePropertyName OptionDelta -NotePropertyValue $optionDelta
    $base | Add-Member -NotePropertyName Exercise -NotePropertyValue $exercise
    $base | Add-Member -NotePropertyName IfConverted -NotePropertyValue $converted.Value
    $base.Raw=$bestCommon/$Shares
    $base.Value=[math]::Max(0.0,$base.Raw)
    return $base
}

$valuation = [ordered]@{}
$summary = [System.Collections.Generic.List[object]]::new()
$weighted = 0.0
foreach ($id in $Cases.Keys) {
    $case = $Cases[$id]
    $operating = @(New-OperatingPlan $case)
    $base = Get-CommonValue $case $operating $Discount
    $valuation[$id]=$base
    $minus=(Get-CommonValue $case $operating ($Discount-0.01)).Value
    $plus=(Get-CommonValue $case $operating ($Discount+0.01)).Value
    $noNew=(Get-CommonValue $case $operating $Discount -NoBorrow).Value
    $peak=(Get-CommonValue $case $operating $Discount -Peak).Value
    $weighted+=$case.Prob*$base.Value
    $summary.Add([pscustomobject]@{
        ID=$id; Name=$case.Name; P=$case.Prob; Value=$base.Value; Raw=$base.Raw
        Before=$minus; After=$plus; NoBorrow=$noNew; Peak=$peak; Exercise=$base.Exercise; ClaimDelta=$base.OptionDelta
        Gap5=$base.Rows[4].Sales/$case.Research[0]-1; Gap10=$base.Rows[9].Sales/$case.Research[1]-1
    })
}
$resultF=Get-Default $Discount
$summary.Add([pscustomobject]@{
    ID='F'; Name=$DefaultCase.Name; P=$DefaultCase.Prob; Value=$resultF.Value; Raw=$resultF.Raw
    Before=(Get-Default ($Discount-0.01)).Value; After=(Get-Default ($Discount+0.01)).Value
    NoBorrow=$resultF.Value; Peak=$resultF.Value; Exercise=$null; ClaimDelta=$null; Gap5=$null; Gap10=$null
})
$weighted+=$DefaultCase.Prob*$resultF.Value
if ([math]::Abs((Get-Sum ($summary | ForEach-Object { $_.P })) - 1) -gt 0.000000001) { throw 'Outcome probabilities must sum to one.' }
'r {0:P2}; equity fractions r_f={1}, ERP={2}; L {3:P4}; capital {4:N3}; September funded book debt {5:N3}; excess assets {6:N6}' -f $Discount,$Treasury,$Premium,$L,$InvestedCapital,$BookDebt,(Get-ExcessValue $Discount $excess)
'Bridge: Q4 sales {0:N3}; EBIT {1:N3}; DA {2:N3}; capex {3:N3}; book/cash taxes {4:N3}/{5:N3}; pre-financing common cash {6:N3}' -f $q4RevenueTotal,$q4OperatingIncome,$q4DepAmort,$q4CapexTotal,$q4BookTax,$q4CashTax,$q4CashToCommon
'Opening: tender cash {0:N3}; modeled draw {1:N3}; cash {2:N3}; funded debt {3:N3}; opening coupon {4:P3}; asset {5:N3}; op liabilities {6:N3}; common {7:N3}' -f $TenderCash,$bridgeRevolver,$openCash,$openDebt,($openInterest/$openDebt),$openOpAssets,$openOpLiab,$openCommon
$summary | Format-Table ID,Name,P,Value,Raw,Before,After,NoBorrow,Peak,Gap5,Gap10,Exercise,ClaimDelta -AutoSize | Out-String -Width 240
'Probability-weighted {0:N4}; F enterprise {1:N3}; F distributable {2:N3}; F unfloored residual {3:N3}; F stub {4:N3}' -f $weighted,$resultF.EV,$resultF.Available,$resultF.Unfloored,$resultF.Stub

function New-Line($Label, $Values) {
    return '| '+$Label+' | '+(($Values | ForEach-Object { '{0:F2}' -f $_ }) -join ' | ')+' |'
}

$modelText=[System.Collections.Generic.List[string]]::new()
foreach ($id in $valuation.Keys) {
    $v=$valuation[$id]
    $s=$summary | Where-Object ID -eq $id
    $modelText.Add(('## {0} — {1}' -f $id,$s.Name))
    $modelText.Add('')
    $exerciseLabel = if ($null -eq $v.Exercise) { 'none' } else { 'P'+$v.Exercise }
    $modelText.Add(('Value {0:F2}; raw {1:F2}; PV interim {2:F3}; PV terminal {3:F3}; peak P{4}; exercise {5}; common option adjustment {6:F3}.' -f $s.Value,$s.Raw,$v.PVFlow,$v.PVTerm,$v.Peak,$exerciseLabel,$v.OptionDelta))
    $modelText.Add(('PV fixed preferred coupon adjustment {0:F3}. PV terminal debt interest correction {1:F3}.' -f $v.PVPrefFix,$v.PVDebtFix))
    $modelText.Add('')
    $modelText.Add('| USD bn except as noted | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |')
    $modelText.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($key in $v.Rows[0].Product.Keys) { $modelText.Add((New-Line $key ($v.Rows | ForEach-Object { $_.Product[$key] }))) }
    foreach ($key in $v.Rows[0].Costs.Keys) { $modelText.Add((New-Line ('Cost '+$key) ($v.Rows | ForEach-Object { $_.Costs[$key] }))) }
    foreach ($key in $v.Rows[0].CapexLines.Keys) { $modelText.Add((New-Line ('Capex '+$key) ($v.Rows | ForEach-Object { $_.CapexLines[$key] }))) }
    foreach ($key in @('Fixed','Legacy','Cox','VideoSubs','MobileLines','Price','MobileYield','Sales','Growth','EBIT','Margin','EBITDA','Interest','Preferred','BookTax','CashTax','NI','Capex','DA','WC','OtherRe','Invest','Borrow','Flow','PV','OpeningDebt','Debt','Maturity','Reissue','Coupon','Ratio','RequiredPay','Cash','PPE','FiniteIntangible','GoodwillFranchise','Current','NetInstallment','OtherAsset','Assets','Payables','DeferredTax','OtherLiabs','Liabilities','MiscFinance','PreferredBook','Common','Balanced')) {
        if ($key -in @('Margin','Growth','Coupon')) {
            $modelText.Add((New-Line ($key+' %') ($v.Rows | ForEach-Object { 100*$_.$key })))
        } else {
            $modelText.Add((New-Line $key ($v.Rows | ForEach-Object { $_.$key })))
        }
    }
    $modelText.Add('')
    $modelText.Add(('Terminal sales {0:F2}; EBIT {1:F2}; D&A {2:F2}; capex {3:F2}; WC abs. {4:F2}; other {5:F2}; NOPAT {6:F2}; interest {7:F2}; tax {8:F2}; NI {9:F2}; net investment {10:F2}; new debt {11:F2}; owner cash {12:F2}; terminal value {13:F2}.' -f
        $v.TS,$v.TE,$v.TD,$v.TCap,$v.Twc,$v.Tother,$v.TNOPAT,$v.TI,$v.TT,$v.TN,$v.TR,$v.TB,$v.TF,$v.TV))
    $modelText.Add('')
}
$modelText.Add('## Recovery')
$modelText.Add('')
$modelText.Add(('Reorganized EV {0:F2}; distributable {1:F2}; unfloored prepetition equity {2:F2}; negotiated stub {3:F2}; discounted per share raw {4:F2}, floored {5:F2}.' -f $resultF.EV,$resultF.Available,$resultF.Unfloored,$resultF.Stub,$resultF.Raw,$resultF.Value))
$modelText.Add('')
$modelText.Add('| ID | Outcome | Probability | Value/share | r minus 100 bp | r plus 100 bp | No new borrowing | Peak margin ratios |')
$modelText.Add('|---|---|---:|---:|---:|---:|---:|---:|')
foreach ($line in $summary) {
    $modelText.Add(('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $line.ID,$line.Name,$line.P,$line.Value,$line.Before,$line.After,$line.NoBorrow,$line.Peak))
}
$modelText.Add(('| | **Weighted** | **1.00** | **{0:F2}** | | | | |' -f $weighted))
if ($SaveSchedules) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.md') -Encoding UTF8 -Value $modelText }
else { $modelText }
