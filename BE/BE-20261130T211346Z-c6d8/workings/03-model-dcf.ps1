$ErrorActionPreference = 'Stop'

# USD millions, millions of shares, MW and USD millions per MW.
# U.S. Treasury daily 10-year par, 2026-11-30; Damodaran adjusted-payout ERP, 2026-11-01.
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$discountRate = $treasury + $premium
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]309.52492435880395276725185741
$probabilities = [decimal[]]@(0.35, 0.40, 0.15, 0.05, 0.05)

# September 2026 Form 10-Q, balance sheet and Notes 6–11.
$reportedCash = [decimal]2486.702
$koreanCash = [decimal]18.662
$minimumParentCash = [decimal]250
$koreanDebt = [decimal]2.950
$reportedEquity = [decimal]1963.110
$minorityEquity = [decimal]30.233
$reportedFundedDebt = [decimal]2476.449
$debtPrincipal = [decimal]2525.721
$financeLeases = [decimal]4.619
$managedCashPrincipal = [decimal]35.694
$managedCarryingAmount = [decimal]184.995
$tradeReceivables = [decimal]634.743
$contractAssets = [decimal]858.646
$tradeAssets = $tradeReceivables + $contractAssets
$inventoryOtherWC = [decimal]1550.538
$tradeLiabilities = [decimal]1041.695
$deposits = [decimal]754.380
$ppe = [decimal]539.726
$consideration = [decimal]306.500
$affiliateAssets = [decimal]28.236
$otherOpAssets = [decimal]166.492
$otherOpLiabilities = [decimal]295.636
$facilityMaximum = [decimal]510
$serviceFleetNov = [decimal]2550
$minorityRate = [decimal]0.0014

# FY2026 guidance midpoint less reported 9M revenue, with allocated Q4 categories.
# The product figure is derived after allocating the other categories.
$guidanceMidpoint = [decimal]4500
$nineMonthRevenue = [decimal]3052.256
$q4Install = [decimal]100
$q4Service = [decimal]79
$q4Electric = [decimal]11
$q4Oracle = [decimal]45
$q4P = $guidanceMidpoint - $nineMonthRevenue - $q4Install - $q4Service - $q4Electric
$q4PBeforeOracle = $q4P + $q4Oracle
$q4Price = [decimal]3.00
$q4GM = [decimal[]]@(0.38, 0.00, 0.19, 0.30)
$q4Expenses = [decimal[]]@(64, 58, 78)
$q4DAndA = [decimal]15
$q4Capex = [decimal]170
$q4PaymentsTaxRate = [decimal]0.02
$twoMonthWc = [decimal]105
$twoMonthJV = [decimal]8
$twoMonthInterest = [decimal]1
$cashYieldBeforeValuation = [decimal]0.035
$twoMonthWcSplit = [decimal[]]@(65, 65, 15, 10)

# Normalized cash tax model. NOL and credit balances are judgments as of November 30.
$matureTax = [decimal]0.25
$federalTax = [decimal]0.21
$usProfitShare = [decimal]0.90
$stateNolBenefit = [decimal]0.02
$initialLegacyNol = [decimal]450
$initialCappedNol = [decimal]1000
$initialCredits = [decimal]25
$nolLimit = [decimal]0.80
$creditLimit = [decimal]0.50
$legacyExpireAfter = 8
$creditExpireAfter = 8

# FY23–FY25 historical ROIC check. Denominator uses closing book equity plus
# reported loan debt less unrestricted cash above the same parent cash reserve.
# This standardized history excludes both lease categories and managed-services financing.
$history = @(
    @{ Year='2023'; EBIT=-208.907; Debt=846.633; Equity=520.670; Cash=664.593 },
    @{ Year='2024'; EBIT=22.909; Debt=1128.792; Equity=585.216; Cash=802.851 },
    @{ Year='2025'; EBIT=72.802; Debt=2617.879; Equity=792.963; Cash=2454.108 },
    @{ Year='TTM Sep-26'; EBIT=567.405; Debt=2476.449; Equity=1963.110; Cash=2486.702 }
)

# Indexed by modeled periods. First MW and price apply to calendar FY2027;
# the script uses Jan–Nov 2027 plus the separate December 2026 inputs.
# Gross margins are before the Oracle warrant amortization. Opex/BS ratios are fractions.
$paths = [ordered]@{
    A = @{
        Name='Repeat Deployments'; G=0.030; MoatReturn=0.14; Freeze=3; LenderCap=510; RefiSpread=0.0175
        MW=@(2050,2650,3350,3950,4400,4775,5100,5380,5580,5750)
        Price=@(3.05,3.05,3.04,3.03,3.02,3.02,3.035,3.05,3.065,3.08)
        PM=@(.39,.397,.405,.400,.395,.390,.385,.382,.378,.375)
        IM=@(.045,.055,.06,.06,.06,.06,.06,.06,.06,.06)
        SM=@(.19,.22,.24,.25,.26,.265,.27,.27,.27,.27)
        RD=@(.052,.050,.048,.047,.046,.046,.046,.045,.045,.045)
        Sales=@(.039,.037,.035,.034,.033,.033,.033,.032,.032,.032)
        GA=@(.055,.049,.045,.043,.042,.041,.040,.040,.040,.040)
        SBC=@(.050,.047,.044,.042,.040,.039,.038,.037,.036,.035)
        Install=@(.057,.055,.054,.053,.052,.051,.050,.050,.050,.050)
        ServiceFee=.108; Attach=.82; Retire=.055
        Oracle=@(125,110,41.5,0,0,0,0,0,0,0)
        AR=@(.33,.32,.30,.29,.28,.27,.26,.26,.25,.25)
        Inventory=@(.32,.30,.29,.27,.26,.25,.24,.23,.23,.23)
        Pay=.21; Deposit=.15
        Capex=@(.058,.051,.045,.046,.047,.048,.049,.050,.051,0)
        DA=@(.014,.014,.0145,.015,.015,.0155,.0155,.0155,.0155,.0155)
        JV=@(.008,.0075,.007,.0065,.006,.0055,.005,.0045,.004,.004)
    }
    B = @{
        Name='Competitive Market'; G=0.020; MoatReturn=0; Freeze=2; LenderCap=510; RefiSpread=0.025
        MW=@(1780,2200,2540,2710,2840,2940,3000,3050,3090,3130)
        Price=@(2.92,2.85,2.78,2.73,2.70,2.70,2.71,2.72,2.73,2.75)
        PM=@(.373,.376,.361,.349,.339,.332,.326,.322,.318,.315)
        IM=@(.01,.025,.025,.02,.02,.02,.02,.02,.02,.02)
        SM=@(.17,.195,.201,.202,.198,.193,.188,.184,.180,.177)
        RD=@(.056,.053,.052,.051,.050,.050,.050,.050,.050,.050)
        Sales=@(.044,.042,.043,.044,.044,.044,.044,.044,.044,.044)
        GA=@(.057,.052,.049,.047,.046,.045,.045,.045,.045,.045)
        SBC=@(.052,.049,.047,.044,.043,.042,.041,.041,.040,.040)
        Install=@(.064,.061,.060,.060,.060,.060,.060,.060,.060,.060)
        ServiceFee=.101; Attach=.78; Retire=.065
        Oracle=@(105,90,65,16.5,0,0,0,0,0,0)
        AR=@(.34,.33,.32,.31,.30,.29,.29,.28,.28,.28)
        Inventory=@(.33,.31,.30,.29,.28,.27,.27,.26,.26,.26)
        Pay=.21; Deposit=.15
        Capex=@(.050,.039,.043,.041,.040,.039,.038,.038,.038,0)
        DA=@(.014,.0145,.015,.0155,.016,.016,.016,.016,.016,.016)
        JV=@(.007,.0065,.006,.0055,.005,.0045,.004,.0035,.003,.003)
    }
    C = @{
        Name='Financing Retrenchment'; G=0.020; MoatReturn=0; Freeze=6; LenderCap=255; RefiSpread=0.040
        MW=@(1340,1160,1230,1310,1390,1450,1500,1550,1590,1625)
        Price=@(2.89,2.85,2.84,2.85,2.86,2.87,2.88,2.89,2.90,2.91)
        PM=@(.35,.31,.326,.342,.353,.360,.352,.346,.340,.336)
        IM=@(-.055,-.09,-.05,-.025,0,.01,.01,.01,.01,.01)
        SM=@(.15,.13,.15,.17,.18,.19,.187,.183,.181,.18)
        RD=@(.061,.064,.061,.058,.057,.055,.055,.055,.055,.055)
        Sales=@(.048,.050,.048,.045,.043,.041,.042,.043,.043,.043)
        GA=@(.068,.071,.062,.057,.052,.049,.049,.049,.049,.049)
        SBC=@(.057,.060,.055,.051,.047,.044,.043,.043,.042,.042)
        Install=@(.075,.072,.068,.065,.065,.065,.065,.065,.065,.065)
        ServiceFee=.099; Attach=.72; Retire=.075
        Oracle=@(80,65,60,50,21.5,0,0,0,0,0)
        AR=@(.40,.42,.40,.34,.29,.27,.26,.25,.25,.25)
        Inventory=@(.38,.40,.37,.32,.29,.27,.26,.25,.25,.25)
        Pay=.19; Deposit=.14
        Capex=@(.032,.024,.027,.031,.036,.037,.038,.038,.039,0)
        DA=@(.017,.018,.019,.019,.019,.019,.019,.019,.019,.019)
        JV=@(.006,.004,.0035,.003,.0025,.0025,.0025,.002,.002,.002)
    }
    D = @{
        Name='Input Shortfall'; G=0.020; MoatReturn=0; Freeze=7; LenderCap=255; RefiSpread=0.0375
        MW=@(1050,960,1280,1530,1740,1880,1970,2040,2100,2150)
        Price=@(2.96,2.93,2.87,2.83,2.80,2.78,2.77,2.77,2.78,2.79)
        PM=@(.285,.235,.278,.312,.338,.350,.357,.346,.339,.335)
        IM=@(-.065,-.10,-.065,-.03,-.01,.01,.015,.015,.015,.015)
        SM=@(.125,.095,.12,.145,.16,.175,.185,.182,.180,.179)
        RD=@(.068,.075,.070,.064,.059,.056,.055,.055,.055,.055)
        Sales=@(.051,.057,.052,.047,.044,.042,.041,.041,.041,.041)
        GA=@(.071,.080,.073,.064,.057,.052,.049,.049,.049,.049)
        SBC=@(.060,.065,.059,.054,.048,.046,.044,.043,.042,.042)
        Install=@(.071,.069,.066,.063,.061,.060,.060,.060,.060,.060)
        ServiceFee=.100; Attach=.73; Retire=.078
        Oracle=@(65,60,58,55,38.5,0,0,0,0,0)
        AR=@(.36,.40,.36,.33,.31,.30,.29,.29,.28,.28)
        Inventory=@(.43,.44,.39,.35,.33,.30,.29,.28,.28,.27)
        Pay=.20; Deposit=.14
        Capex=@(.035,.030,.035,.039,.041,.042,.041,.041,.041,0)
        DA=@(.019,.020,.020,.020,.019,.019,.018,.018,.018,.018)
        JV=@(.004,.003,.003,.003,.0025,.0025,.002,.002,.002,.002)
    }
}

# Financing costs during the existing notes' remaining lives, with the maturity
# stub in P4. Drawn revolver priced off Treasury as a proxy plus 1.75 points.
$coreInterestBeforeRefi = [decimal]6
$refiDaysInPeriod4 = [decimal]15
$revolverRate = $treasury + [decimal]0.0175
$interestCoverageMultiple = [decimal]3
$securedLeverageMultiple = [decimal]3.25
$electricFY27 = [decimal]39
$electricAnnualRunoff = [decimal]0.08
$firstYearFY27Fraction = [decimal]11 / [decimal]12

# Distress, valuation date to P4. Recovery percentages apply to September
# reference balances. Cash drawdown is a judgment about the distress path.
$distressPeriod = 4
$distressCashSpent = [decimal]1650
$distressReceivableRecovery = [decimal]0.70
$distressContractRecovery = [decimal]0.35
$distressSupplyRecovery = [decimal]0.30
$distressPpeRecovery = [decimal]0.45
$distressJvRecovery = [decimal]0.50
$distressTradeClaimFraction = [decimal]0.85
$distressDepositClaimFraction = [decimal]0.40
$distressOtherPriority = [decimal]125

$checkDiscount = [decimal]1
foreach ($period in 1..2) { $checkDiscount *= [decimal]1.10 }
if ([decimal]121 / $checkDiscount -ne [decimal]100) { throw 'Known DCF check failed.' }

$septExcess = $reportedCash - $minimumParentCash - $koreanCash
$septDebt = $reportedFundedDebt + $financeLeases + $managedCashPrincipal
$septIC = $reportedEquity + $septDebt - $septExcess
$bookL = $septDebt / $septIC
$q4Revenue = $q4P + $q4Install + $q4Service + $q4Electric
$q4Gross = $q4PBeforeOracle * $q4GM[0] + $q4Install * $q4GM[1] + $q4Service * $q4GM[2] + $q4Electric * $q4GM[3] - $q4Oracle
$q4EBIT = $q4Gross - $q4Expenses[0] - $q4Expenses[1] - $q4Expenses[2]
$twoThirds = [decimal]2 / [decimal]3
$twoMonthPBT = $q4EBIT * $twoThirds - $twoMonthInterest
$twoMonthNI = $twoMonthPBT * ([decimal]1 - $q4PaymentsTaxRate) - $q4Revenue * $twoThirds * $minorityRate
$twoMonthCash = $twoMonthNI + $twoThirds * ($q4DAndA + $q4Oracle - $q4Capex) - $twoMonthWc - $twoMonthJV
$twoMonthExcessInterest = $septExcess*$cashYieldBeforeValuation/[decimal]6*([decimal]1-$q4PaymentsTaxRate)
$excess = $septExcess + $twoMonthCash + $twoMonthExcessInterest
$operatingCash = $minimumParentCash + $koreanCash - $koreanDebt
$coreDebt = $debtPrincipal + $financeLeases + $managedCashPrincipal - $koreanDebt
$opening = @{
    Trade=$tradeAssets+$twoMonthWcSplit[0]; Inventory=$inventoryOtherWC+$twoMonthWcSplit[1]
    Pay=$tradeLiabilities+$twoMonthWcSplit[2]; Deposits=$deposits+$twoMonthWcSplit[3]
    PPE=$ppe+($q4Capex-$q4DAndA)*$twoThirds; Oracle=$consideration-$q4Oracle*$twoThirds
    JV=$affiliateAssets+$twoMonthJV
    Common=$reportedEquity-$minorityEquity-$septExcess-($debtPrincipal-$reportedFundedDebt)+$twoMonthNI-$twoMonthCash
}
$openingWC = $opening.Trade+$opening.Inventory-$opening.Pay-$opening.Deposits
$openingIC = $operatingCash+$openingWC+$opening.PPE+$opening.Oracle+$opening.JV+$otherOpAssets-$otherOpLiabilities
if ([math]::Abs($openingIC-$coreDebt-$opening.Common-$minorityEquity) -gt [decimal]0.000001) { throw 'Opening balance sheet failed.' }

function Get-PresentValue([decimal]$amount,[decimal]$rate,[int]$period) {
    $factor = [decimal]1
    foreach ($step in 1..$period) { $factor *= [decimal]1 + $rate }
    return $amount / $factor
}

function Get-Outcome($path,[decimal]$rate,[bool]$noBorrow,[bool]$freeze) {
    $growth = [decimal]$path.G
    $return = $rate
    $baseReturn = $discountRate
    if ($path.MoatReturn -gt 0) { $return = [decimal]$path.MoatReturn; $baseReturn = $return }
    $rows = [System.Collections.Generic.List[object]]::new()
    $cashPV = [decimal]0
    $draw = [decimal]0
    $priorWc = $openingWC
    $netPpe = $opening.PPE
    $warrant = $opening.Oracle
    $jv = $opening.JV
    $equity = $opening.Common
    $legacy = $initialLegacyNol
    $nol = $initialCappedNol
    $credits = $initialCredits
    $fleet = $serviceFleetNov
    $lastRevenue = [decimal]0
    $electric = $electricFY27
    $factor = [decimal]1
    foreach ($yr in 1..10) {
        $i=$yr-1
        $factor *= [decimal]1 + $rate
        $mw=[decimal]$path.MW[$i]
        $pGrossRevenue=$mw*[decimal]$path.Price[$i]
        $install=$pGrossRevenue*[decimal]$path.Install[$i]
        $oracle=[decimal]$path.Oracle[$i]
        $power=$electric
        if ($yr -gt 1) { $electric *= [decimal]1-$electricAnnualRunoff; $power=$electric }
        if ($yr -eq 1) {
            $mw=$mw*$firstYearFY27Fraction+$q4PBeforeOracle/[decimal]3/$q4Price
            $pGrossRevenue=$pGrossRevenue*$firstYearFY27Fraction+$q4PBeforeOracle/[decimal]3
            $install=$install*$firstYearFY27Fraction+$q4Install/[decimal]3
            $power=$power*$firstYearFY27Fraction+$q4Electric/[decimal]3
        }
        $fleetClose=$fleet*([decimal]1-[decimal]$path.Retire)+$mw*[decimal]$path.Attach
        $service=($fleet+$fleetClose)/[decimal]2*[decimal]$path.ServiceFee
        if ($yr -eq 1) { $service=$service*$firstYearFY27Fraction+$q4Service/[decimal]3 }
        $fleet=$fleetClose
        $product=$pGrossRevenue-$oracle
        $revenue=$product+$install+$service+$power
        $gm=$pGrossRevenue*[decimal]$path.PM[$i]+$install*[decimal]$path.IM[$i]+$service*[decimal]$path.SM[$i]+$power*[decimal]0.30-$oracle
        $rd=$revenue*[decimal]$path.RD[$i]
        $selling=$revenue*[decimal]$path.Sales[$i]
        $ga=$revenue*[decimal]$path.GA[$i]
        if ($yr -eq 1) {
            $decRevenue=$q4Revenue/[decimal]3
            $decGross=$q4Gross/[decimal]3
            $decAtForecastMargins=($q4PBeforeOracle*$path.PM[$i]+$q4Install*$path.IM[$i]+$q4Service*$path.SM[$i]+$q4Electric*[decimal]0.30-$q4Oracle)/[decimal]3
            $gm += $decGross - $decAtForecastMargins
            $rd=($revenue-$decRevenue)*[decimal]$path.RD[$i]+$q4Expenses[0]/[decimal]3
            $selling=($revenue-$decRevenue)*[decimal]$path.Sales[$i]+$q4Expenses[1]/[decimal]3
            $ga=($revenue-$decRevenue)*[decimal]$path.GA[$i]+$q4Expenses[2]/[decimal]3
        }
        $ebit=$gm-$rd-$selling-$ga
        $arRatio=[decimal]$path.AR[$i]; $invRatio=[decimal]$path.Inventory[$i]
        $payRatio=[decimal]$path.Pay; $depositRatio=[decimal]$path.Deposit
        $capexRatio=[decimal]$path.Capex[$i]; $daRatio=[decimal]$path.DA[$i]
        $jvRatio=[decimal]$path.JV[$i]
        $netWcRatio=$arRatio+$invRatio-$payRatio-$depositRatio
        if ($yr -eq 10) {
            # Set P10 capex so steady-state amounts at g reproduce the required total investment.
            $capexRatio=$daRatio+$growth/$baseReturn*($ebit/$revenue)*([decimal]1-$matureTax)-$netWcRatio*$growth/([decimal]1+$growth)-$jvRatio
        }
        if ($freeze -and $yr -gt $path.Freeze) {
            $anchor=$rows[$path.Freeze-1]
            $gm=$revenue*$anchor.GrossRatio
            $rd=$revenue*$anchor.RDRatio; $selling=$revenue*$anchor.SalesRatio; $ga=$revenue*$anchor.GARatio
            $ebit=$revenue*$anchor.Margin
            $arRatio=$anchor.ARRatio; $invRatio=$anchor.InventoryRatio
            $payRatio=$anchor.PayRatio; $depositRatio=$anchor.DepositRatio
            $capexRatio=$anchor.CapexRatio; $daRatio=$anchor.DARatio
        }
        $ar=$revenue*$arRatio; $inventory=$revenue*$invRatio
        $ap=$revenue*$payRatio; $customer=$revenue*$depositRatio
        $wc=$ar+$inventory-$ap-$customer
        $wcUse=$wc-$priorWc
        $priorWc=$wc
        $capex=$revenue*$capexRatio; $ordinaryDA=$revenue*$daRatio
        if ($yr -eq 1) {
            $capex=$capex-$q4Revenue/[decimal]3*$capexRatio+$q4Capex/[decimal]3
            $ordinaryDA=$ordinaryDA-$q4Revenue/[decimal]3*$daRatio+$q4DAndA/[decimal]3
        }
        $da=$ordinaryDA+$oracle
        $otherInvestment=$revenue*$jvRatio
        $netInvestment=$capex-$da+$wcUse+$otherInvestment
        $interest=$coreInterestBeforeRefi+$draw*$revolverRate
        $newCoreRate=$treasury+[decimal]$path.RefiSpread
        if ($yr -eq 4) { $interest += ($coreDebt*$newCoreRate-$coreInterestBeforeRefi)*$refiDaysInPeriod4/[decimal]365 }
        if ($yr -ge 5) { $interest=$coreDebt*$newCoreRate }
        $pbt=$ebit-$interest
        $positivePbt=[math]::Max([decimal]0,$pbt)
        $domestic=$positivePbt*$usProfitShare
        $legacyUsed=[math]::Min($domestic,$legacy)
        $nolUsed=[math]::Min(($domestic-$legacyUsed)*$nolLimit,$nol)
        $legacy-=$legacyUsed; $nol-=$nolUsed
        if ($pbt -lt 0) { $nol-=$pbt*$usProfitShare }
        $eligibleTax=[math]::Max([decimal]0,$positivePbt*$matureTax-($legacyUsed+$nolUsed)*($federalTax+$stateNolBenefit))
        $creditUsed=[math]::Min($eligibleTax*$creditLimit,$credits)
        $credits-=$creditUsed
        $tax=$eligibleTax-$creditUsed
        if ($yr -eq $legacyExpireAfter) { $legacy=[decimal]0 }
        if ($yr -eq $creditExpireAfter) { $credits=[decimal]0 }
        $minority=$revenue*$minorityRate
        $ni=$pbt-$tax-$minority
        $newBorrow=[decimal]0
        if (-not $noBorrow -and $yr -le 3) {
            # Pretax EBIT coverage and EBIT secured leverage are conservative
            # proxies for the contractual covenant measures. Repay draws that
            # exceed the modeled available limit.
            $coverageRoom=[math]::Max([decimal]0,($ebit/$interestCoverageMultiple-$coreInterestBeforeRefi)/$revolverRate)
            $leverageRoom=[math]::Max([decimal]0,$ebit*$securedLeverageMultiple)
            $limit=[math]::Min([decimal]$path.LenderCap,[math]::Min($coverageRoom,$leverageRoom))
            $targetDraw=[math]::Max([decimal]0,[math]::Min($limit,$draw+$bookL*$netInvestment))
            $newBorrow=$targetDraw-$draw
        }
        if ($yr -eq 4) { $newBorrow=-$draw }
        $draw+=$newBorrow
        $owner=$ni-$netInvestment+$newBorrow
        $px=$owner/$factor
        $cashPV+=$px
        $netPpe+=$capex-$ordinaryDA
        $warrant-=$oracle
        $jv+=$otherInvestment
        $equity+=$ni-$owner
        $debt=$coreDebt+$draw
        $opAssets=$operatingCash+$ar+$inventory+$netPpe+$warrant+$jv+$otherOpAssets
        $opLiab=$ap+$customer+$otherOpLiabilities
        if ([math]::Abs($opAssets-$opLiab-$debt-$equity-$minorityEquity) -gt [decimal]0.000001) {
            throw "Closing balance sheet failed for $($path.Name), period $yr."
        }
        $salesGrowth='—'
        if ($yr -gt 1) { $salesGrowth=$revenue/$lastRevenue-[decimal]1 }
        $lastRevenue=$revenue
        $rows.Add([pscustomobject][ordered]@{
            Y=$yr; Date=$valuationDate.AddYears($yr).ToString('yyyy-MM-dd'); MW=$mw; Fleet=$fleet
            Product=$product; Installation=$install; Service=$service; Power=$power; Revenue=$revenue; Growth=$salesGrowth
            Gross=$gm; RD=$rd; Sales=$selling; GA=$ga; EBIT=$ebit; Margin=$ebit/$revenue; SBC=$revenue*[decimal]$path.SBC[$i]
            Interest=$interest; Tax=$tax; Minority=$minority; NI=$ni; LegacyNOL=$legacy; CappedNOL=$nol; Credit=$credits
            DA=$da; OrdinaryDA=$ordinaryDA; Capex=$capex; WCUse=$wcUse; OtherInv=$otherInvestment
            NetInv=$netInvestment; Borrow=$newBorrow; Owner=$owner; PV=$px
            AR=$ar; Inventory=$inventory; AP=$ap; Deposit=$customer; WC=$wc; PPE=$netPpe
            Warrant=$warrant; JV=$jv; Assets=$opAssets; OpLiab=$opLiab; Debt=$debt; Common=$equity
            GrossRatio=$gm/$revenue; RDRatio=$rd/$revenue; SalesRatio=$selling/$revenue; GARatio=$ga/$revenue
            ARRatio=$arRatio; InventoryRatio=$invRatio; PayRatio=$payRatio; DepositRatio=$depositRatio
            CapexRatio=$capex/$revenue; DARatio=$ordinaryDA/$revenue
        })
    }
    $last=$rows[9]
    if ([math]::Abs($last.Warrant) -gt [decimal]0.000001) { throw 'Oracle warrant consideration did not amortize to zero.' }
    if ([math]::Abs($last.Growth-$growth) -gt [decimal]0.02) { throw 'Period 10 growth is outside the terminal tolerance.' }
    $rev11=$last.Revenue*([decimal]1+$growth)
    $ebit11=$last.Margin*$rev11
    $nopat=$ebit11*([decimal]1-$matureTax)
    $interest11=$coreDebt*($treasury+[decimal]$path.RefiSpread)
    $ni11=($ebit11-$interest11)*([decimal]1-$matureTax)-$rev11*$minorityRate
    $reinvestment=$nopat*$growth/$return
    $terminalOther=$reinvestment-($rev11*($last.CapexRatio-$last.DARatio)+$last.WC*$growth)
    if (-not $freeze -and $rate -eq $discountRate -and [math]::Abs($terminalOther-$rev11*[decimal]$path.JV[9]) -gt [decimal]0.000001) {
        throw 'Terminal investment does not reconcile to the stable ratios.'
    }
    # Only a finite revolver is evidenced for additional lending, so terminal marginal L is zero.
    $owner11=$ni11-$reinvestment
    $tv=$owner11/($rate-$growth)
    $tvPV=$tv/$factor
    $unfloored=($cashPV+$tvPV+$excess)/$shares
    return [pscustomobject][ordered]@{
        Rows=$rows; Rate=$rate; R=$return; G=$growth; ReinvestShare=$growth/$return
        PVExplicit=$cashPV; Rev11=$rev11; NOPAT11=$nopat; Interest11=$interest11; NI11=$ni11
        Invest11=$reinvestment; Other11=$terminalOther; Owner11=$owner11; TV=$tv; PVTV=$tvPV
        Unfloored=$unfloored; Price=[math]::Max([decimal]0,$unfloored)
    }
}

function Show-Table($rows,[string[]]$columns,[string[]]$decimal2=@()) {
    '| '+($columns -join ' | ')+' |'
    '| '+(($columns | ForEach-Object { '---' }) -join ' | ')+' |'
    foreach ($row in $rows) {
        $cells = foreach ($key in $columns) {
            $value=$row.$key
            if ($value -is [decimal]) {
                if ($key -in $decimal2) { '{0:0.00}' -f $value }
                elseif ($key -match 'Ratio|Margin|Growth') { '{0:0.00%}' -f $value }
                else { '{0:0.0}' -f $value }
            } else { $value }
        }
        '| '+($cells -join ' | ')+' |'
    }
}

$q4Summary = [pscustomobject][ordered]@{
    Rate=$discountRate; Shares=$shares; SeptBookDebt=$septDebt; SeptIC=$septIC; RawL=$bookL
    ExcessSep=$septExcess; Q4Revenue=$q4Revenue; Q4Product=$q4P; Q4Gross=$q4Gross; Q4EBIT=$q4EBIT
    TwoMonthCash=$twoMonthCash; TwoMonthExcessInterest=$twoMonthExcessInterest; ExcessNov=$excess; OperatingCash=$operatingCash; OpeningTrade=$opening.Trade
    OpeningInventory=$opening.Inventory; OpeningPay=$opening.Pay; OpeningDeposits=$opening.Deposits; OpeningWC=$openingWC
    OpeningPPE=$opening.PPE; OpeningOracle=$opening.Oracle; OpeningJV=$opening.JV
    OtherOpAssets=$otherOpAssets; OtherOpLiabilities=$otherOpLiabilities
    OpeningDebt=$coreDebt; OpeningCommon=$opening.Common; OpeningNCI=$minorityEquity; OpeningIC=$openingIC
}
$q4Summary | Format-List
foreach ($h in $history) {
    $historicIC=[decimal]$h.Equity+[decimal]$h.Debt-([decimal]$h.Cash-$minimumParentCash)
    '{0}  IC {1:0.000}  ROIC {2:0.00%}' -f $h.Year,$historicIC,([decimal]$h.EBIT*([decimal]1-$matureTax)/$historicIC)
}

$prices = [System.Collections.Generic.List[decimal]]::new()
foreach ($entry in $paths.GetEnumerator()) {
    $p=$entry.Value
    $base=Get-Outcome $p $discountRate $false $false
    $lo=Get-Outcome $p ($discountRate-[decimal]0.01) $false $false
    $hi=Get-Outcome $p ($discountRate+[decimal]0.01) $false $false
    $nd=Get-Outcome $p $discountRate $true $false
    $fr=Get-Outcome $p $discountRate $false $true
    $prices.Add($base.Price)
    "OUTCOME $($entry.Key) $($p.Name)"
    Show-Table $base.Rows @('Y','MW','Product','Installation','Service','Power','Revenue','Growth','Gross','RD','Sales','GA','EBIT','Margin','SBC','Interest','Tax','NI')
    Show-Table $base.Rows @('Y','DA','Capex','WCUse','OtherInv','Borrow','Owner','PV')
    Show-Table $base.Rows @('Y','AR','Inventory','AP','Deposit','PPE','Warrant','JV','Assets','OpLiab','Debt','Common')
    'Term  R {0:0.00%} | g {1:0.00%} | NOPAT reinvested {2:0.00%} | Rev11 {3:0.000} | NOPAT11 {4:0.000} | Int11 {5:0.000} | NI11 {6:0.000} | I11 {7:0.000} | Other11 {8:0.000} | OCF11 {9:0.000} | TV {10:0.000}' -f $base.R,$base.G,$base.ReinvestShare,$base.Rev11,$base.NOPAT11,$base.Interest11,$base.NI11,$base.Invest11,$base.Other11,$base.Owner11,$base.TV
    'PV explicit {0:0.000} | PV TV {1:0.000} | Unfloored {2:0.0000} | Value {3:0.0000} | minus100 {4:0.0000} | plus100 {5:0.0000} | no debt {6:0.0000} | freeze {7:0.0000} | freeze other11 {8:0.0000}' -f $base.PVExplicit,$base.PVTV,$base.Unfloored,$base.Price,$lo.Price,$hi.Price,$nd.Price,$fr.Price,$fr.Other11
    'P10 capex {0:0.000%} | DA {1:0.000%} | WC {2:0.000%} | P1 minority {3:0.000} | Freeze anchor {4} | terminal debt {5:0.000}' -f $base.Rows[9].CapexRatio,$base.Rows[9].DARatio,($base.Rows[9].WC/$base.Rows[9].Revenue),$base.Rows[0].Minority,$p.Freeze,$base.Rows[9].Debt
}

$distressCash=[math]::Max([decimal]0,$excess+$minimumParentCash-$distressCashSpent)
$recoveryAssets=$distressCash+$tradeReceivables*$distressReceivableRecovery+$contractAssets*$distressContractRecovery+$inventoryOtherWC*$distressSupplyRecovery+$ppe*$distressPpeRecovery+$affiliateAssets*$distressJvRecovery
$recoveryClaims=$coreDebt+$tradeLiabilities*$distressTradeClaimFraction+$deposits*$distressDepositClaimFraction+$distressOtherPriority
$unflooredDistress=(Get-PresentValue ($recoveryAssets-$recoveryClaims) $discountRate $distressPeriod)/$shares
$prices.Add([math]::Max([decimal]0,$unflooredDistress))
'E cash {0:0.000} | Gross recovery {1:0.000} | Senior claims {2:0.000} | Unfloored {3:0.0000} | Value {4:0.0000}' -f $distressCash,$recoveryAssets,$recoveryClaims,$unflooredDistress,$prices[4]
$weighted=[decimal]0
foreach ($i in 0..4) { $weighted += $prices[$i]*$probabilities[$i] }
'Probability-weighted value {0:0.0000}' -f $weighted
