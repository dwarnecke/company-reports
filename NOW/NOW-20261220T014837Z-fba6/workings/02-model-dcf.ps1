param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# USD billions, shares in billions. Source statements are in USD millions.
$valuation = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$discountRate = [double]($treasury + $premium)
$shares = 1.045986
$liquidReported = 2.393 + 2.214 + 2.354
$privateAssets = 2.050
$privateRecovery = .70
$reserveReported = .800
$qSeptember = @{
    Reserve=.800; AR=2.222; Commission=1.764; Prepaid=1.042; AP=.231
    Accrued=1.760; Deferred=7.733; PPE=2.145; ROU=.779; Lease=.891
    Acquired=3.594; NewIntangibles=0; Goodwill=10.012; DTA=.804
    OtherAsset=.457; OtherLiability=.595
}
$debtFaces = @(2.100, .750, 1.500, .600, .650, 1.250, .750)
$debtCoupons = @(.0405, .0425, .0140, .0470, .0505, .0540, .0630)
$refinanceYear = @(2027, 2028, 2030, 2031, 2033, 2036, 2056)
$assumedRefi = .055
$taxFederal = .21
$legacyAmortization = @( .197, .783, .730, .702, .649, .400, .110, .023 )
$fy26SubNineMonths = 11.536
$fy26ServicesNineMonths = .327
$q4Sub = 4.250
$q4Services = .125
$fy26AiNet = .80
$fy26PurchasedSecurity = .55
$fy26Customers = 9400.0
$q4GaapOperatingMargin = .12
$q4GaapSbcRate = .14
$fy26GuidedCfoRate = .37
$fy26GuidedCapexRate = .03
$fy26NineMonthCfo = 3.096
$fy26NineMonthCapex = .346
$q4CfoRealizedAtDate = .65
$preDateAwardCashTax = .150
$preDatePurchasePlanCash = .050
$q4PhysicalDA = .162
$q4CashTax = .085
$q4Interest = .081
$forecastQ4RevenueFraction = .270
$acquiredSecuritySalePeriod = 4
$securitySaleNetProceeds = 2.20
$saleGoodwill = 4.60
$saleIntangibles = .72
$settlementCosts = @( .32, .14, .04 )
$legalTaxDeductible = .50
$usableDta = @( .18, .15, .10, .07 )
$newPurchasedTechnologyRate = .003
$baseOtherAssetsRate = .028
$baseOtherLiabRate = .035
$bookTaxStart = .25
$baseFixedAssetDecay = .23
$newIntangibleDecay = .20
$inferenceCostPerPaidTask = .12
$aiCostPerRevenueExInference = .20
$coreNewLogoFirstYearShare = .55
$logoChurnNormal = .023
$normalDebtFee = .002

# Five paths. Rates and share fractions are decimal. Curves list observations at
# explicit periods, and the values between observations are interpolated.
# Payers are modeled paid-deployment equivalents, not disclosed customer counts.
$scenarios = [ordered]@{
 A=@{Name='Workflow Compounding'; Prob=.45; Years=10; G=.035; Moat=$true; R=.125; P5=33; P10=52
     Knots=@(1,3,5,8,10); Ret=@(.980,.979,.978,.976,.975); New=@(.095,.088,.078,.061,.050); Volume=@(.103,.097,.088,.062,.030); Price=@(.028,.027,.025,.021,.019)
     AiAttach=@(.21,.28,.34,.41,.43); AiYield=@(.64,.72,.82,.93,.97); TaskPrice=@(.70,.67,.65,.62,.60); SecGrowth=@(.42,.26,.20,.13,.058); Services=@(.027,.025,.023,.021,.020)
     Delivery=@(.174,.173,.171,.170,.170); Sales=@(.269,.254,.240,.225,.222); RD=@(.153,.152,.149,.144,.143); GA=@(.058,.055,.052,.049,.049); SBC=@(.144,.119,.103,.092,.091); Capex=@(.033,.034,.034,.035,.035); Bill=@(.565,.565,.565,.565,.565)}
 B=@{Name='Independent Control Layer'; Prob=.25; Years=20; G=.0375; Moat=$true; R=.135; P5=42; P10=75
     Knots=@(1,3,5,8,10,15,20); Ret=@(.983,.984,.984,.983,.982,.980,.978); New=@(.102,.106,.100,.083,.072,.048,.040); Volume=@(.111,.113,.105,.075,.062,.042,.028); Price=@(.029,.029,.026,.023,.022,.019,.015)
     AiAttach=@(.22,.36,.46,.56,.60,.69,.73); AiYield=@(.66,.89,1.23,1.38,1.42,1.59,1.75); TaskPrice=@(.75,.72,.69,.65,.63,.58,.53); SecGrowth=@(.46,.32,.26,.19,.13,.065,.053); Services=@(.027,.024,.022,.020,.019,.018,.018)
     Delivery=@(.178,.176,.171,.165,.164,.169,.173); Sales=@(.270,.249,.224,.201,.192,.185,.185); RD=@(.159,.163,.157,.151,.149,.147,.146); GA=@(.058,.054,.050,.045,.042,.042,.043); SBC=@(.146,.118,.100,.090,.087,.084,.084); Capex=@(.036,.038,.043,.043,.043,.041,.039); Bill=@(.560,.550,.545,.535,.530,.525,.520)}
 C=@{Name='Workflow Displacement'; Prob=.15; Years=10; G=.025; Moat=$false; R=$discountRate; P5=19; P10=20
     Knots=@(1,3,5,8,10); Ret=@(.976,.938,.920,.941,.955); New=@(.085,.057,.035,.035,.038); Volume=@(.097,.070,.045,.038,.035); Price=@(.021,-.010,-.029,.001,.017); Churn=@(.026,.053,.075,.059,.043)
     AiAttach=@(.19,.20,.21,.21,.22); AiYield=@(.60,.60,.58,.58,.61); TaskPrice=@(.65,.58,.53,.51,.50); SecGrowth=@(.36,.22,.09,.060,.040); Services=@(.027,.026,.025,.023,.022)
     Delivery=@(.177,.204,.212,.206,.200); Sales=@(.271,.286,.270,.251,.247); RD=@(.155,.166,.168,.160,.155); GA=@(.061,.067,.070,.064,.061); SBC=@(.149,.148,.142,.127,.122); Capex=@(.033,.035,.028,.028,.029); Bill=@(.560,.533,.505,.490,.490)}
 D=@{Name='Security Portfolio Unwinds'; Prob=.10; Years=10; G=.035; Moat=$true; R=.125; P5=31; P10=48
     Knots=@(1,3,5,8,10); Ret=@(.979,.977,.978,.976,.975); New=@(.093,.085,.074,.059,.048); Volume=@(.100,.093,.084,.059,.028); Price=@(.027,.026,.024,.021,.018)
     AiAttach=@(.20,.26,.31,.39,.41); AiYield=@(.63,.70,.79,.91,.96); TaskPrice=@(.70,.66,.64,.61,.58); SecGrowth=@(.36,.14,.14,.08,.045); Services=@(.027,.026,.024,.021,.021)
     Delivery=@(.175,.177,.173,.170,.170); Sales=@(.272,.255,.241,.226,.222); RD=@(.155,.155,.150,.143,.143); GA=@(.062,.061,.054,.050,.049); SBC=@(.146,.125,.107,.095,.093); Capex=@(.035,.035,.034,.035,.035); Bill=@(.564,.562,.565,.565,.565)}
 E=@{Name='Federal Access Restricted'; Prob=.04; Years=10; G=.035; Moat=$true; R=.125; P5=31; P10=50
     Knots=@(1,3,5,8,10); Ret=@(.981,.979,.980,.976,.975); New=@(.093,.086,.076,.061,.050); Volume=@(.101,.096,.089,.062,.027); Price=@(.027,.026,.025,.021,.019)
     AiAttach=@(.20,.27,.33,.40,.42); AiYield=@(.64,.72,.81,.92,.96); TaskPrice=@(.70,.67,.64,.61,.60); SecGrowth=@(.40,.25,.19,.12,.054); Services=@(.027,.025,.023,.021,.020)
     Delivery=@(.175,.174,.172,.170,.170); Sales=@(.270,.255,.242,.226,.223); RD=@(.154,.152,.149,.144,.143); GA=@(.060,.057,.053,.050,.049); SBC=@(.145,.121,.105,.094,.092); Capex=@(.033,.034,.034,.035,.035); Bill=@(.543,.540,.549,.559,.564)}
}
$federalRevenueLoss = @(.025,.062,.070,.062,.050,.040,.033,.028,.024,.024)
$distress = @{Prob=.01; Event=3; Revenue=6.50; CashOpMargin=.10; Reinvestment=.100; Cash=1.10; Priority=.45; OtherRetainedClaims=.75}
$peerCRM = @{EBIT=8.331; Equity=@(59.142,61.173); Debt=@(14.439,8.433); CashAndSecurities=@(9.565,14.032); Strategic=@(7.591,4.852)}

function Get-Point($years,$points,[int]$period) {
    if ($period -le $years[0]) { return $points[0] }
    for ($i=1; $i -lt $years.Count; $i++) {
        if ($period -le $years[$i]) {
            $fraction = ($period-$years[$i-1])/($years[$i]-$years[$i-1])
            return ($points[$i-1]+($points[$i]-$points[$i-1])*$fraction)
        }
    }
    return $points[-1]
}

function Get-OperatingBalance($b) {
    $assets = $b.Reserve+$b.AR+$b.Commission+$b.Prepaid+$b.PPE+$b.ROU+$b.Acquired+$b.NewIntangibles+$b.Goodwill+$b.DTA+$b.OtherAsset
    $liab = $b.AP+$b.Accrued+$b.Deferred+$b.Lease+$b.OtherLiability
    return @{Assets=$assets; Liab=$liab; Capital=($assets-$liab); WC=($b.Reserve+$b.AR+$b.Commission+$b.Prepaid-$b.AP-$b.Accrued-$b.Deferred)}
}

$fy26Sub = $fy26SubNineMonths+$q4Sub
$fy26Services = $fy26ServicesNineMonths+$q4Services
$fy26Revenue = $fy26Sub+$fy26Services
$fy26Core = $fy26Sub-$fy26AiNet-$fy26PurchasedSecurity
$q4Revenue = $q4Sub+$q4Services
$q4Days = ([datetime]'2026-12-31'-[datetime]'2026-09-30').Days
$q4DaysBefore = ($valuation-[datetime]'2026-09-30').Days
$elapsedFraction = $q4DaysBefore/$q4Days
$stubDays = $q4Days-$q4DaysBefore
$remainingFraction = $stubDays/$q4Days
$q4Capex = $fy26Revenue*$fy26GuidedCapexRate-$fy26NineMonthCapex
$dateCfo = ($fy26Revenue*$fy26GuidedCfoRate-$fy26NineMonthCfo)*$q4CfoRealizedAtDate
$dateCashGain = $dateCfo-$q4Capex*$elapsedFraction-$preDateAwardCashTax+$preDatePurchasePlanCash
$dateCfoBeforeWC = ($q4Revenue*($q4GaapOperatingMargin+$q4GaapSbcRate)+$legacyAmortization[0]+$q4PhysicalDA-$q4CashTax-$q4Interest)*$elapsedFraction
$sepBalance = Get-OperatingBalance $qSeptember
$faceDebt = ($debtFaces | Measure-Object -Sum).Sum
$debtShare = $faceDebt/$sepBalance.Capital
$excessAssets = $liquidReported+$dateCashGain-$reserveReported+$privateAssets*$privateRecovery
$balances0 = $qSeptember.Clone()
$balances0.AR = 2.580
$balances0.Commission = 1.900
$balances0.Prepaid = 1.070
$balances0.AP = .265
$balances0.Accrued = 1.840
$balances0.Deferred = $balances0.Reserve+$balances0.AR+$balances0.Commission+$balances0.Prepaid-$balances0.AP-$balances0.Accrued-($sepBalance.WC+$dateCfoBeforeWC-$dateCfo)
$balances0.PPE += ($q4Capex-$q4PhysicalDA)*$elapsedFraction
$balances0.Acquired -= $legacyAmortization[0]*$elapsedFraction
$openingBalance = Get-OperatingBalance $balances0

function Get-AnnualSales($s,$id) {
    $output = @([pscustomobject]@{Core=$fy26Core; AI=$fy26AiNet; Security=$fy26PurchasedSecurity; Services=$fy26Services; Customers=$fy26Customers; FederalLoss=0; Attach=0; Yield=0; Tasks=0; NewLogos=0; Volume=0; Price=0; Retention=0})
    $coreGross=$fy26Core
    $secure=$fy26PurchasedSecurity
    $customers=$fy26Customers
    for ($p=1; $p -le $s.Years; $p++) {
        $k=$s.Knots
        $ret = Get-Point $k $s.Ret $p
        $volume = Get-Point $k $s.Volume $p
        $price = Get-Point $k $s.Price $p
        $newRate = Get-Point $k $s.New $p
        $newLogos = $customers*$newRate
        $churn = $logoChurnNormal
        if ($s.ContainsKey('Churn')) { $churn = Get-Point $k $s.Churn $p }
        $coreGross = $coreGross*$ret*(1+$volume)*(1+$price)+$newLogos*$coreNewLogoFirstYearShare*$coreGross/$customers
        $customers = $customers*(1-$churn)+$newLogos
        $attach = Get-Point $k $s.AiAttach $p
        $yield = Get-Point $k $s.AiYield $p
        $ai = $customers*$attach*$yield/1000
        $secure *= 1+(Get-Point $k $s.SecGrowth $p)
        if ($id -eq 'D' -and $p -eq $acquiredSecuritySalePeriod) { $secure *= .30 }
        $core = $coreGross
        $federalLoss = 0
        if ($id -eq 'E') {
            $federalLoss = ($core+$ai+$secure)*$federalRevenueLoss[$p-1]
            $core *= 1-$federalRevenueLoss[$p-1]
            $ai *= 1-$federalRevenueLoss[$p-1]
            $secureReported = $secure*(1-$federalRevenueLoss[$p-1])
        } else { $secureReported=$secure }
        $svcShare = Get-Point $k $s.Services $p
        $svc = ($core+$ai+$secureReported)*$svcShare/(1-$svcShare)
        $output += [pscustomobject]@{Core=$core; AI=$ai; Security=$secureReported; Services=$svc; Customers=$customers; FederalLoss=$federalLoss; Attach=$attach; Yield=$yield; Tasks=($ai/(Get-Point $k $s.TaskPrice $p)); NewLogos=$newLogos; Volume=$volume; Price=$price; Retention=$ret}
    }
    return $output
}

function Get-OpeningInterest([double]$debt,[int]$year) {
    $legacyInterest=0.0
    for ($i=0;$i -lt $debtFaces.Count;$i++) {
        $coupon=$debtCoupons[$i]
        if ($year -gt $refinanceYear[$i]) { $coupon=$assumedRefi }
        $legacyInterest += $debtFaces[$i]*$coupon
    }
    $retained = [math]::Min($faceDebt,$debt)
    return ($retained*($legacyInterest/$faceDebt)+($debt-$retained)*$assumedRefi+$debt*$normalDebtFee)
}

function Get-Forecast($s,$id,[double]$rate,[double]$leverage,$peak) {
    $annual = @(Get-AnnualSales $s $id)
    $b = $balances0.Clone()
    $operating = Get-OperatingBalance $b
    $debt=$faceDebt
    $bookEquity=$operating.Capital-$debt
    $lastRevenue=$fy26Revenue
    $rows = for ($p=1;$p -le $s.Years;$p++) {
        $year=2026+$p
        $k=$s.Knots
        $prev=$annual[$p-1]
        $cur=$annual[$p]
        $days=([datetime]::new($year,12,31)-[datetime]::new($year,10,1)).Days+1
        $weightNew=1-$forecastQ4RevenueFraction*$stubDays/$days
        $weightPrior=1-$weightNew
        if ($p -eq 1) {
            $weightPrior=$q4Revenue*$remainingFraction/$fy26Revenue
        }
        $core=$cur.Core*$weightNew+$prev.Core*$weightPrior
        $ai=$cur.AI*$weightNew+$prev.AI*$weightPrior
        $security=$cur.Security*$weightNew+$prev.Security*$weightPrior
        $services=$cur.Services*$weightNew+$prev.Services*$weightPrior
        $subscription=$core+$ai+$security
        $revenue=$subscription+$services
        $growth=$revenue/$lastRevenue-1
        $aiTaskPrice = Get-Point $k $s.TaskPrice $p
        $aiInfrastructure= $ai/$aiTaskPrice*$inferenceCostPerPaidTask
        $hostDelivery=$core*(Get-Point $k $s.Delivery $p)+$ai*$aiCostPerRevenueExInference+$aiInfrastructure+$security*.235
        $serviceCost=$services*(1.08+[math]::Max(0.0,.11-.024*$p))
        $sales=$revenue*(Get-Point $k $s.Sales $p)
        $rd=$revenue*(Get-Point $k $s.RD $p)
        $ga=$revenue*(Get-Point $k $s.GA $p)
        $sbc=$revenue*(Get-Point $k $s.SBC $p)
        $capex=$revenue*(Get-Point $k $s.Capex $p)
        $next=$b.Clone()
        $next.Reserve=$reserveReported*$revenue/$fy26Revenue
        $next.AR=$revenue*.158
        if ($id -eq 'E') { $next.AR += $revenue*$federalRevenueLoss[$p-1]*.37 }
        $next.Commission=$revenue*.117
        $next.Prepaid=$revenue*.064
        $next.AP=$revenue*.017
        $next.Accrued=$revenue*.114
        $next.Deferred=$core*(Get-Point $k $s.Bill $p)+$ai*.29+$security*.48
        $next.ROU=$revenue*.048
        $next.Lease=$revenue*.055
        $next.OtherAsset=$revenue*$baseOtherAssetsRate
        $next.OtherLiability=$revenue*$baseOtherLiabRate
        $taxUse=0
        if ($p -le $usableDta.Count) { $taxUse=$usableDta[$p-1] }
        $next.DTA=$b.DTA-$taxUse
        $physicalDA=$b.PPE*$baseFixedAssetDecay+$capex*$baseFixedAssetDecay/2
        $purchasedSpend=$revenue*$newPurchasedTechnologyRate
        $newDA=($b.NewIntangibles+$purchasedSpend/2)*$newIntangibleDecay
        $legacyDA=0.0
        if ($p -lt $legacyAmortization.Count) {
            $legacyDA=$legacyAmortization[$p]*(365-$stubDays)/365+$legacyAmortization[$p-1]*$stubDays/365
            if ($p -eq 1) { $legacyDA=$legacyAmortization[1]*(365-$stubDays)/365+$legacyAmortization[0]*$remainingFraction }
        } elseif ($p -eq $legacyAmortization.Count) { $legacyDA=$legacyAmortization[-1]*$stubDays/365 }
        if ($id -eq 'D' -and $p -gt $acquiredSecuritySalePeriod) { $legacyDA *= .53 }
        $legacyDA=[math]::Min($b.Acquired,$legacyDA)
        $jointCosts=$revenue*(.004+[math]::Max(0.0,.008-.002*$p))
        $actionCost=0
        $nonDeductible=0
        if ($id -eq 'E' -and $p -le $settlementCosts.Count) {
            $actionCost=$settlementCosts[$p-1]
            $nonDeductible=$actionCost*(1-$legalTaxDeductible)
        }
        if ($id -eq 'C' -and $p -ge 2 -and $p -le 5) { $actionCost=.13 }
        if ($id -eq 'D' -and $p -ge 2 -and $p -le $acquiredSecuritySalePeriod) { $actionCost=.16 }
        $next.Acquired=$b.Acquired-$legacyDA
        $saleGain=0
        $saleCash=0
        if ($id -eq 'D' -and $p -eq $acquiredSecuritySalePeriod) {
            $dispose=[math]::Min($next.Acquired,$saleIntangibles)
            $next.Acquired-=$dispose
            $next.Goodwill-=$saleGoodwill
            $saleCash=$securitySaleNetProceeds
            $saleGain=$saleCash-$dispose-$saleGoodwill
            $nonDeductible-=$saleGain
        }
        $da=$physicalDA+$legacyDA+$newDA
        if ($null -ne $peak -and $p -ge $peak.P) {
            $capex=$peak.Capex/$peak.Revenue*$revenue
            $physicalDA=$peak.PhysicalDA/$peak.Revenue*$revenue
            $legacyDA=$peak.LegacyDA/$peak.Revenue*$revenue
            $newDA=$peak.NewDA/$peak.Revenue*$revenue
            $next.Acquired=$b.Acquired-$legacyDA
            foreach ($key in @('Reserve','AR','Commission','Prepaid','AP','Accrued','Deferred')) {
                $next[$key]=$peak.Balance[$key]/$peak.Revenue*$revenue
            }
            $da=$physicalDA+$legacyDA+$newDA
        }
        $next.PPE=$b.PPE+$capex-$physicalDA
        $next.NewIntangibles=$b.NewIntangibles+$purchasedSpend-$newDA
        $ebit=$revenue-$hostDelivery-$serviceCost-$sales-$rd-$ga-$sbc-$da-$jointCosts-$actionCost
        if ($null -ne $peak -and $p -ge $peak.P) { $ebit=$peak.Margin*$revenue }
        $interest = Get-OpeningInterest $debt $year
        $profit=$ebit-$interest+$saleGain
        $taxRate=$bookTaxStart
        if ($p -ge 4) { $taxRate=.26 }
        $bookTax=[math]::Max(0.0,($profit+$nonDeductible)*$taxRate)
        $taxUse=[math]::Min($taxUse,$bookTax)
        $next.DTA=$b.DTA-$taxUse
        $cashTax=$bookTax-$taxUse
        $bookIncome=$profit-$bookTax
        $netIncome=$bookIncome-$saleGain
        $nextOp = Get-OperatingBalance $next
        $wcInvestment=$nextOp.WC-$operating.WC
        # Disposition is net cash proceeds in the owner schedule. The loss
        # remains in book earnings, so operating equity still reconciles.
        $netInvestment=$nextOp.Capital-$operating.Capital-$saleGain
        $other=$netInvestment-($capex-$da+$wcInvestment)
        $newDebt=[math]::Max(-$debt,$leverage*$netInvestment)
        $ownerCash=$netIncome-$netInvestment+$newDebt
        $nextDebt=$debt+$newDebt
        $bookEquity+=$bookIncome-$ownerCash
        if ([math]::Abs($nextOp.Assets-$nextOp.Liab-$nextDebt-$bookEquity) -gt .0000001) { throw "Balance check failed for $id period $p" }
        [pscustomobject]@{
            P=$p; Year=$year; Revenue=$revenue; Growth=$growth; Core=$core; AI=$ai; Sec=$security; Services=$services
            Customers=$cur.Customers; NewLogos=$cur.NewLogos; Retention=$cur.Retention; Volume=$cur.Volume; Price=$cur.Price; AiAttach=$cur.Attach; AiYield=$cur.Yield; TaskPrice=$aiTaskPrice; PaidTasks=($ai/$aiTaskPrice)
            Hosting=$hostDelivery; Inference=$aiInfrastructure; ServicesCost=$serviceCost; Sales=$sales; RD=$rd; GA=$ga; SBC=$sbc; DealCost=$jointCosts; EventCost=$actionCost
            DA=$da; PhysicalDA=$physicalDA; LegacyDA=$legacyDA; NewDA=$newDA; EBIT=$ebit; Margin=($ebit/$revenue); NetIncome=$netIncome; BookIncome=$bookIncome
            Interest=$interest; OpeningDebt=$debt; RefinancingRate=$assumedRefi; BookTax=$bookTax; CashTax=$cashTax; SaleGain=$saleGain; SaleProceeds=$saleCash; TaxRate=$taxRate
            Capex=$capex; WC=$nextOp.WC; WCI=$wcInvestment; Other=$other; NetInvestment=$netInvestment; NewDebt=$newDebt; Debt=$nextDebt
            Capital=$nextOp.Capital; Assets=$nextOp.Assets; OpLiab=$nextOp.Liab; Equity=$bookEquity; Balance=$next; OwnerCash=$ownerCash; PV=($ownerCash/[math]::Pow(1+$rate,$p))
        }
        $b=$next
        $operating=$nextOp
        $debt=$nextDebt
        $lastRevenue=$revenue
    }
    $last=$rows[-1]
    $terminalRevenue=$last.Revenue*(1+$s.G)
    $terminalEbit=$terminalRevenue*$last.Margin
    $terminalInterest=Get-OpeningInterest $last.Debt (2027+$last.P)
    $terminalIncome=($terminalEbit-$terminalInterest)*(1-$last.TaxRate)
    $terminalNopat=$terminalEbit*(1-$last.TaxRate)
    $incrementalReturn=$s.R
    if (!$s.Moat) { $incrementalReturn=$rate }
    $terminalInvestment=$s.G/$incrementalReturn*$terminalNopat
    $terminalDebt=$leverage*$terminalInvestment
    $terminalCash=$terminalIncome-$terminalInvestment+$terminalDebt
    $terminalValue=$terminalCash/($rate-$s.G)
    $pvTerminal=$terminalValue/[math]::Pow(1+$rate,$last.P)
    # Diagnostic only. If the terminal debt advances were rolled forward
    # independently, the incremental interest would not always grow at g.
    $steadyDebt=$terminalDebt/$s.G
    $ongoingIssueRate=$assumedRefi+$normalDebtFee
    $interestDriftPV=($steadyDebt-$last.Debt)*$ongoingIssueRate*(1-$last.TaxRate)*
        (1/($rate-$s.G)-1/$rate)/[math]::Pow(1+$rate,$last.P)
    $pvFlow=($rows.PV | Measure-Object -Sum).Sum
    $raw=($pvFlow+$pvTerminal+$excessAssets)/$shares
    $peakPeriod=($rows | Sort-Object -Property @{Expression='Margin';Descending=$true},'P' | Select-Object -First 1).P
    $terminalOther=$terminalInvestment-($last.Capex-$last.DA)*(1+$s.G)-$last.WC*$s.G
    return [pscustomobject]@{
        Id=$id; Rows=$rows; Last=$last; Peak=$peakPeriod; Growth=$s.G; R=$incrementalReturn; ReinvestmentShare=($s.G/$incrementalReturn)
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNopat=$terminalNopat; TerminalIncome=$terminalIncome
        TerminalInvestment=$terminalInvestment; TerminalOther=$terminalOther; TerminalDebt=$terminalDebt; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        PVFlows=$pvFlow; PVTerminal=$pvTerminal; InterestDriftPerShare=($interestDriftPV/$shares); Unfloored=$raw; Value=[math]::Max(0.0,$raw)
    }
}

function Get-Distress([double]$rate) {
    $saleCash=($distress.Revenue*$distress.CashOpMargin*(1-.26)-$distress.Reinvestment)/$rate
    $estate=$distress.Cash+$saleCash-$distress.Priority-$distress.OtherRetainedClaims-$faceDebt
    $raw=$estate/[math]::Pow(1+$rate,$distress.Event)/$shares
    return [pscustomobject]@{Sale=$saleCash; Estate=$estate; Unfloored=$raw; Value=[math]::Max(0.0,$raw)}
}

$summary = foreach ($entry in $scenarios.GetEnumerator()) {
    $s=$entry.Value
    $id=$entry.Key
    $base=Get-Forecast $s $id $discountRate $debtShare $null
    $lower=Get-Forecast $s $id ($discountRate-.01) $debtShare $null
    $upper=Get-Forecast $s $id ($discountRate+.01) $debtShare $null
    $unleveredGrowth=Get-Forecast $s $id $discountRate 0 $null
    $peakHold=Get-Forecast $s $id $discountRate $debtShare $base.Rows[$base.Peak-1]
    [pscustomobject]@{Id=$id; Name=$s.Name; Probability=$s.Prob; Base=$base; Lower=$lower.Value; Upper=$upper.Value; Unborrowed=$unleveredGrowth.Value; Peak=$peakHold.Value}
}
$recovery = Get-Distress $discountRate
$weighted=0
foreach ($line in $summary) {
    $weighted+=$line.Base.Value*$line.Probability
    $s=$scenarios[$line.Id]
    if ([math]::Abs($line.Base.Last.Growth-$s.G) -gt .020001) { throw "Terminal growth for $($line.Id) is outside convergence band." }
    if ([math]::Abs($line.Base.Rows[4].Revenue/$s.P5-1) -gt .25 -or [math]::Abs($line.Base.Rows[9].Revenue/$s.P10-1) -gt .25) { throw "Revenue anchor for $($line.Id) needs review." }
}
$weighted += $recovery.Value*$distress.Prob

$peerCap = for ($i=0;$i -lt 2;$i++) {
    $peerCRM.Equity[$i]+$peerCRM.Debt[$i]-$peerCRM.CashAndSecurities[$i]-$peerCRM.Strategic[$i]
}
$peerReturn=$peerCRM.EBIT*(1-$bookTaxStart)/(($peerCap | Measure-Object -Average).Average)

function Format-N([double]$n,[int]$places=2) {
    return $n.ToString("F$places",[cultureinfo]::InvariantCulture)
}

if ($WriteTables) {
    $out = [System.Collections.Generic.List[string]]::new()
    foreach ($line in $summary) {
        $base=$line.Base
        $out.Add("### $($line.Id). $($line.Name)")
        $out.Add('')
        $out.Add('| P | Core | AI | Sec | Svc | Sales | Growth % | Delivery | S&M | R&D | G&A | SBC | D&A | Event + deal | EBIT | EBIT % | Int. | Book tax | Common NI |')
        $out.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $base.Rows) {
            $fields=@($row.P,$row.Core,$row.AI,$row.Sec,$row.Services,$row.Revenue,($row.Growth*100),($row.Hosting+$row.ServicesCost),$row.Sales,$row.RD,$row.GA,$row.SBC,$row.DA,($row.EventCost+$row.DealCost),$row.EBIT,($row.Margin*100),$row.Interest,$row.BookTax,$row.NetIncome)
            $out.Add('| '+(($fields | ForEach-Object { Format-N $_ }) -join ' | ')+' |')
        }
        $out.Add('')
        $out.Add('| P | Capex | Change WC | Other | Net inv. | New debt | Owner CF | PV flow | Op. assets | Op. liab. | Debt | Book equity |')
        $out.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $base.Rows) {
            $fields=@($row.P,$row.Capex,$row.WCI,$row.Other,$row.NetInvestment,$row.NewDebt,$row.OwnerCash,$row.PV,$row.Assets,$row.OpLiab,$row.Debt,$row.Equity)
            $out.Add('| '+(($fields | ForEach-Object { Format-N $_ }) -join ' | ')+' |')
        }
        $out.Add('')
    }
    $out.Add('### Terminal cash flow and value')
    $out.Add('')
    $out.Add('| ID | Revenue | NOPAT | Interest | Common NI | Net inv. | Other inv. implied | Borrowing | Owner CF | Terminal value | PV owner flows | PV terminal | Raw $/sh | Floored $/sh |')
    $out.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($line in $summary) {
        $b=$line.Base
        $fields=@($b.TerminalRevenue,$b.TerminalNopat,$b.TerminalInterest,$b.TerminalIncome,$b.TerminalInvestment,$b.TerminalOther,$b.TerminalDebt,$b.TerminalCash,$b.TerminalValue,$b.PVFlows,$b.PVTerminal,$b.Unfloored,$b.Value)
        $out.Add('| '+$line.Id+' | '+(($fields | ForEach-Object { Format-N $_ }) -join ' | ')+' |')
    }
    $out.Add('')
    $out.Add('### Revenue compared with research')
    $out.Add('')
    $out.Add('| ID | P5 | P5 anchor | Gap % | P10 | P10 anchor | Gap % | Implied P10 market share % |')
    $out.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
    $markets=@{A=750;B=875;C=650;D=750;E=750}
    foreach ($line in $summary) {
        $l=$line.Base
        $s=$scenarios[$line.Id]
        $r5=$l.Rows[4].Revenue
        $r10=$l.Rows[9].Revenue
        $fields=@($r5,$s.P5,(100*($r5/$s.P5-1)),$r10,$s.P10,(100*($r10/$s.P10-1)),(100*$r10/$markets[$line.Id]))
        $out.Add('| '+$line.Id+' | '+(($fields | ForEach-Object { Format-N $_ }) -join ' | ')+' |')
    }
    $out.Add('')
    $out.Add('### Sensitivities')
    $out.Add('')
    $out.Add('| ID | r - 100 bp | r + 100 bp | Without new borrowing | Ratios held at peak |')
    $out.Add('|---|---:|---:|---:|---:|')
    foreach ($line in $summary) {
        $out.Add('| '+$line.Id+' | '+((@($line.Lower,$line.Upper,$line.Unborrowed,$line.Peak) | ForEach-Object { Format-N $_ }) -join ' | ')+' |')
    }
    $out.Add('| F | 0.00 | 0.00 | 0.00 | 0.00 |')
    $out.Add('')
    $out.Add('### Outcome table')
    $out.Add('')
    $out.Add('| ID | Name | Probability | Per-share value |')
    $out.Add('|---|---|---:|---:|')
    foreach ($line in $summary) {
        $out.Add("| $($line.Id) | $($line.Name) | $(Format-N $line.Probability) | $(Format-N $line.Base.Value) |")
    }
    $out.Add('| F | Creditor Restructuring | 0.01 | 0.00 |')
    $out.Add("| | **Probability-weighted** | **1.00** | **$(Format-N $weighted)** |")
    $out | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

    $csv = foreach ($line in $summary) {
        foreach ($row in $line.Base.Rows) {
            $flat=[ordered]@{ ID=$line.Id }
            foreach ($prop in $row.PSObject.Properties) {
                if ($prop.Name -ne 'Balance') { $flat[$prop.Name]=$prop.Value }
            }
            foreach ($key in $row.Balance.Keys) { $flat["Closing_$key"]=$row.Balance[$key] }
            [pscustomobject]$flat
        }
    }
    $csv | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -Encoding UTF8 -NoTypeInformation
}

[pscustomobject]@{r=$discountRate; DebtShare=$debtShare; SepCapital=$sepBalance.Capital; DateAssets=$openingBalance.Assets; DateLiab=$openingBalance.Liab; DateWC=$openingBalance.WC; DateCapital=$openingBalance.Capital; DateOpEquity=($openingBalance.Capital-$faceDebt); DateCFO=$dateCfo; DateCashIncrease=$dateCashGain; Excess=$excessAssets; FY26Total=$fy26Revenue; FY26Subs=$fy26Sub; StubRevenue=($q4Revenue*$remainingFraction); SalesforceFundedReturn=$peerReturn; F_Sale=$recovery.Sale; F_Waterfall=$recovery.Estate; F_RawPerShare=$recovery.Unfloored; Weighted=$weighted} | Format-List
foreach ($line in $summary) {
    $b=$line.Base
    [pscustomobject]@{Id=$line.Id; Years=$b.Last.P; P1=$b.Rows[0].Revenue; P5=$b.Rows[4].Revenue; P10=$b.Rows[9].Revenue; EndGrowth=$b.Last.Growth; EndMargin=$b.Last.Margin; Peak=$b.Peak; EndCapex=($b.Last.Capex/$b.Last.Revenue); EndRD=($b.Last.RD/$b.Last.Revenue); EndSales=($b.Last.Sales/$b.Last.Revenue); EndSBC=($b.Last.SBC/$b.Last.Revenue); EndDebt=$b.Last.Debt; R=$b.R; Reinvestment=$b.ReinvestmentShare; Base=$b.Value; Low=$line.Lower; High=$line.Upper; NoBorrow=$line.Unborrowed; PeakHold=$line.Peak; InterestDriftPerShare=$b.InterestDriftPerShare}
}
