param([switch]$WriteSchedules, [switch]$Initial, [switch]$SummaryOnly)

$ErrorActionPreference = 'Stop'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$shares = [decimal]206.3
$gBase = [decimal]0.0325
$moatReturn = [decimal]0.14
$q4Revenue = [decimal]1015
$q4Other = [decimal]51
$priorQ4Revenue = [decimal]725.607
$q4UsAdShare = [decimal]0.78
$q4AdjEbitda = [decimal]495
$q4Sbc = [decimal]146
$q4SbcTax = [decimal]6
$q4Da = [decimal]4.4
$q4Tax = [decimal]10
$q4TreasuryIncome = [decimal]27
$q4Capex = [decimal]3
$q4Withholding = [decimal]20
$q4Repurchase = [decimal]100
$q4ArChange = [decimal]115
$q4OtherAssetsChange = [decimal]8
$q4PayablesChange = [decimal]12
$q4AccrualChange = [decimal]22
$q4Days = [decimal]92
$priorDays = [decimal]65
$fy27Q4ShareAds = [decimal]0.29
$fy27Q4ShareOther = [decimal]0.25
$q3CashSecurities = [decimal]3033.432
$q3Ar = [decimal]730.083
$q3OtherOperatingAssets = [decimal]106.735
$q3Ap = [decimal]110.246
$q3Accrual = [decimal]238.666
$q3Ppe = [decimal]11.489
$q3Intangible = [decimal]10.086
$q3LeaseAsset = [decimal]28.030
$q3LeaseLiability = [decimal]31.409
$q3Goodwill = [decimal]42.174
$openingDebt = [decimal]0
$startingCashFloor = [decimal]150
$foreignReserve = [decimal]90
$icoFine = [decimal]14.47 * [decimal]1.0801 / [decimal]0.83413
$cashDays = [decimal]25
$adCrisisDecline = [decimal]1 - [decimal]6010 / [decimal]8087
$ordinaryTaxRate = [decimal]0.25
$fedNol = [decimal]1125
$stateNol = [decimal]575
$fedCredit = [decimal]110
$stateCredit = [decimal]35
$distressYear = 6
$distressAssets = [decimal]525
$distressClaims = [decimal]1000

# Driver points P1 through P10, followed by B extension assumptions.
# Mix is modeled direct/app share. Fill and CPM are weighted across all formats.
$paths = [ordered]@{
    A = @{
        Name='Direct Habit'; Prob=[decimal]0.50; Years=10; Freeze=7
        Us=49,48,50,53,56,58,59.5,61,62,63; Int=72,73,75,77,79,84,89,94,98,102
        UsMix=.55,.57,.61,.64,.67,.69,.72,.74,.76,.78; IntMix=.40,.42,.45,.48,.52,.54,.56,.58,.59,.60
        UsCpm=15.1,15.4,15.6,15.8,15.3,15.8,16.1,16.3,16.5,16.6
        IntCpm=6.0,6.4,6.9,7.3,7.4,8.1,8.6,9.0,9.35,9.55
        UsFill=.90; IntFill=.82; Other=150,155,164,172,180,195,208,222,236,250
        Rnd=.215,.217,.217,.211,.204,.199,.195,.199,.203,.205
        Sell=.194,.197,.199,.194,.188,.184,.180,.184,.190,.195
        Admin=.065,.069,.071,.065,.061,.058,.056,.058,.060,.062
        Sbc=.124,.124,.118,.113,.109,.103,.098,.097,.096,.095
        Capex=.0032,.0032,.0033,.0035,.0037,.0040,.0043,.0044,.0044,.0044
        ArDays=73,79,76,74,73,72,71,71,71,71; Hosting=1.90; OtherCost=.10
    }
    B = @{
        Name='Local Networks'; Prob=[decimal]0.20; Years=20; Freeze=15
        Us=51,51,55,61,67,71,74,77,79,80; Int=78,89,106,125,148,165,182,200,218,235
        UsMix=.56,.58,.62,.66,.70,.73,.76,.78,.80,.82; IntMix=.42,.45,.49,.53,.57,.60,.63,.66,.69,.72
        UsCpm=15.2,15.6,16.0,16.5,16.9,17.4,17.8,18.3,18.6,19.0
        IntCpm=6.1,6.5,6.9,7.25,7.6,8.1,8.65,9.15,9.65,10.15
        UsFill=.92; IntFill=.85; Other=155,165,178,190,205,233,266,306,350,400
        Rnd=.222,.228,.230,.226,.218,.208,.200,.192,.188,.184
        Sell=.203,.211,.218,.216,.207,.197,.190,.182,.177,.173
        Admin=.066,.070,.071,.067,.061,.057,.054,.052,.050,.049
        Sbc=.126,.126,.123,.117,.111,.106,.101,.097,.094,.091
        Capex=.0033,.0035,.0038,.0040,.0043,.0046,.0049,.0051,.0052,.0053
        ArDays=74,80,78,77,76,75,74,73,72,72; Hosting=1.93; OtherCost=.10
        GrowthUs=.031,.028,.025,.023,.021,.020,.019,.018,.016,.015
        GrowthInt=.071,.064,.056,.050,.044,.039,.033,.028,.022,.017
        GrowthCpm=.043,.039,.036,.033,.031,.029,.027,.025,.023,.022
        GrowthOther=.105,.095,.085,.075,.065,.059,.053,.049,.045,.042
    }
    C = @{
        Name='Community Erosion'; Prob=[decimal]0.25; Years=10; Freeze=7
        Us=47,45,44,43.5,43,41,39,37,37.4,38; Int=66,61,56,50,45,42,39,36.1,36.5,37
        UsMix=.52,.53,.54,.55,.56,.56,.56,.56,.57,.57; IntMix=.37,.37,.38,.39,.40,.40,.40,.40,.40,.40
        UsCpm=14.5,14.4,14.5,14.55,14.6,14.5,14.4,14.35,14.4,14.55
        IntCpm=5.9,6.15,6.4,6.7,7.0,7.15,7.25,7.35,7.45,7.5
        UsFill=.87; IntFill=.74; Other=142,131,125,122,120,115,110,104,102,100
        Rnd=.230,.240,.254,.252,.250,.251,.252,.256,.261,.265
        Sell=.203,.222,.231,.230,.230,.231,.233,.236,.238,.240
        Admin=.072,.084,.097,.101,.104,.107,.110,.112,.114,.115
        Sbc=.125,.123,.120,.116,.113,.109,.105,.101,.098,.095
        Capex=.0030,.0029,.0028,.0028,.0027,.0027,.0027,.0028,.0029,.0030
        ArDays=76,83,82,80,78,77,76,76,76,76; Hosting=2.09; OtherCost=.14
    }
    D = @{
        Name='Paid Syndication'; Prob=[decimal]0.04; Years=10; Freeze=7
        Us=48,47,49,51,53,54,55,56,56.6,57; Int=70,69,70,71,72,77,82,87,90,93
        UsMix=.53,.55,.58,.61,.64,.67,.70,.72,.74,.76; IntMix=.40,.41,.44,.48,.52,.54,.57,.59,.61,.62
        UsCpm=15.0,15.2,15.4,15.5,15.65,15.85,16.0,16.15,16.3,16.45
        IntCpm=6.0,6.4,6.75,7.15,7.6,8.15,8.65,9.0,9.3,9.45
        UsFill=.89; IntFill=.82; Other=178,235,320,425,550,760,990,1190,1325,1400
        Rnd=.219,.221,.220,.217,.212,.204,.196,.197,.198,.200
        Sell=.191,.192,.190,.185,.179,.172,.167,.172,.175,.178
        Admin=.069,.074,.077,.077,.075,.073,.070,.071,.072,.073
        Sbc=.125,.123,.119,.114,.110,.105,.100,.098,.097,.096
        Capex=.0035,.0038,.0041,.0044,.0048,.0052,.0055,.0058,.0060,.0060
        ArDays=74,79,77,76,75,75,74,74,74,74; Hosting=1.93; OtherCost=.21
    }
}

# Absolute hypothesis ranges expressed as changes to the common reference input.
$first = @{
    G=$gBase; MoatR=$moatReturn; UsYield=[decimal]1; IntYield=[decimal]1
    LocalUsers=[decimal]1; CoreUsers=[decimal]1; ProductCost=[decimal]0
    SalesCost=[decimal]0; PaidRevenue=[decimal]1; TaxAssets=[decimal]1
    CashBridge=[decimal]0; WorkDays=[decimal]0; OrdinaryTax=$ordinaryTaxRate
    DeliveryScale=[decimal]1; CapexScale=[decimal]1
}
$final = $first.Clone()
# Q3 2026 reported geographic yield at Snap and Pinterest lowers the common
# international yield assumption while preserving the local-user path.
$final.IntYield = [decimal]0.96
$ranges = [ordered]@{
    IntYield = @([decimal]0.79,[decimal]1.21)
    UsYield = @([decimal]0.83,[decimal]1.17)
    G = @([decimal]0.025,[decimal]0.039)
    ProductCost = @([decimal]-0.033,[decimal]0.045)
    SalesCost = @([decimal]-0.027,[decimal]0.045)
    MoatR = @([decimal]0.111,[decimal]0.18)
    LocalUsers = @([decimal]0.77,[decimal]1.28)
    CoreUsers = @([decimal]0.84,[decimal]1.21)
    PaidRevenue = @([decimal]0.56,[decimal]1.44)
    TaxAssets = @([decimal]0.4,[decimal]1.4)
    CashBridge = @([decimal]-130,[decimal]145)
    WorkDays = @([decimal]-12,[decimal]13)
    OrdinaryTax = @([decimal]0.23,[decimal]0.28)
    DeliveryScale = @([decimal]0.90,[decimal]1.15)
    CapexScale = @([decimal]0.65,[decimal]1.70)
}

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($year=1; $year -le $Periods; $year++) { $factor /= 1 + $Rate }
    $factor
}
if ((Get-DiscountFactor ([decimal]0.25) 2) -ne [decimal]0.64) { throw 'Discount factor check failed.' }
function Get-AdSales([decimal]$Users,[decimal]$Mix,[decimal]$Fill,[decimal]$Cpm,[decimal]$DirectSlots,[decimal]$ReferralSlots) {
    $Users * ($Mix*$DirectSlots + (1-$Mix)*$ReferralSlots) * $Fill * $Cpm * 365 / 1000
}
if ((Get-AdSales 100 1 1 10 10 0) -ne [decimal]3650) { throw 'Ad units check failed.' }

$before = $priorDays / $q4Days
$after = 1 - $before
$fy27AdFactor = 1 - $after*$fy27Q4ShareAds
$fy27OtherFactor = 1 - $after*$fy27Q4ShareOther
$q4Ad = $q4Revenue - $q4Other
$q4Ebit = $q4AdjEbitda - $q4Sbc - $q4SbcTax - $q4Da
$q4Wc = $q4ArChange + $q4OtherAssetsChange - $q4PayablesChange - $q4AccrualChange
$cashAdded = ($q4Ebit + $q4Sbc + $q4Da - $q4Tax + $q4TreasuryIncome - $q4Capex - $q4Wc - $q4Withholding - $q4Repurchase) * $before
$openingAr = $q3Ar + $q4ArChange*$before
$openingOa = $q3OtherOperatingAssets + $q4OtherAssetsChange*$before
$openingAp = $q3Ap + $q4PayablesChange*$before
$openingAccruals = $q3Accrual + $q4AccrualChange*$before
$openingPpe = $q3Ppe + ($q4Capex-[decimal]1.6)*$before
$openingIntangible = $q3Intangible - ($q4Da-[decimal]1.6)*$before
$openingWc = $openingAr + $openingOa - $openingAp - $openingAccruals + $startingCashFloor
$fixedNet = $q3Goodwill + $q3LeaseAsset - $q3LeaseLiability
$latestInvestedCapital = [decimal]3581.708 - $q3CashSecurities + $startingCashFloor
$leverage = $openingDebt / $latestInvestedCapital
$excess = $q3CashSecurities + $cashAdded - $startingCashFloor - $foreignReserve - $icoFine
$sep25Capital = [decimal]2610.663 - [decimal]911.653 - [decimal]1314.170 + $startingCashFloor
$historicRoic = [decimal]908.042*(1-$ordinaryTaxRate)/(($sep25Capital+$latestInvestedCapital)/2)

function Invoke-Outcome([string]$Id, [hashtable]$Inputs, [decimal]$Rate, [bool]$ZeroDebt=$false, [bool]$Freeze=$false) {
    if ($Id -eq 'E') {
        $claims = $distressClaims
        if ($ZeroDebt) { $claims -= [decimal]250 }
        $failure = ($distressAssets-$claims)*(Get-DiscountFactor $Rate $distressYear)/$shares
        return [pscustomobject]@{ Id='E'; Prob=[decimal]0.01; Value=[math]::Max([decimal]0,$failure); Raw=$failure; TerminalPV=[decimal]0; CashPV=[decimal]0 }
    }
    $path = $paths[$Id]
    $L = $leverage
    if ($ZeroDebt) { $L = [decimal]0 }
    $R = $Inputs.MoatR
    if ($Id -eq 'C') { $R = $Rate }
    $rows = [System.Collections.Generic.List[object]]::new()
    $fNol = $fedNol*$Inputs.TaxAssets
    $sNol = $stateNol*$Inputs.TaxAssets
    $fCredit = $fedCredit*$Inputs.TaxAssets
    $sCredit = $stateCredit*$Inputs.TaxAssets
    $ppe = $openingPpe
    $intang = $openingIntangible
    $wc = $openingWc
    $opEquity = $wc + $ppe + $intang + $fixedNet - $openingDebt
    $debt = $openingDebt
    $oldRevenue = [decimal]2363.273 + $q4Revenue*$before + $priorQ4Revenue*$after
    $p1Ad = [decimal]0
    $discount = [decimal]1
    $cashPv = [decimal]0
    $freezeRow = $null
    $us = $intl = $usMix = $intlMix = $usCpm = $intlCpm = $other = [decimal]0
    $rnd = $sell = $admin = $sbc = $capRate = $arDays = [decimal]0
    for ($year=1; $year -le $path.Years; $year++) {
        $i = $year-1
        if ($year -le 10) {
            $us = [decimal]$path.Us[$i]
            $intl = [decimal]$path.Int[$i]
            $usMix = [decimal]$path.UsMix[$i]
            $intlMix = [decimal]$path.IntMix[$i]
            $usCpm = [decimal]$path.UsCpm[$i]
            $intlCpm = [decimal]$path.IntCpm[$i]
            $other = [decimal]$path.Other[$i]
            $rnd = [decimal]$path.Rnd[$i]
            $sell = [decimal]$path.Sell[$i]
            $admin = [decimal]$path.Admin[$i]
            $sbc = [decimal]$path.Sbc[$i]
            $capRate = [decimal]$path.Capex[$i]
            $arDays = [decimal]$path.ArDays[$i]
        } else {
            $j = $year-11
            $us *= 1 + [decimal]$path.GrowthUs[$j]
            $intl *= 1 + [decimal]$path.GrowthInt[$j]
            $usMix += [decimal]0.002
            $intlMix += [decimal]0.003
            $usCpm *= 1 + [decimal]$path.GrowthCpm[$j]
            $intlCpm *= 1 + [decimal]$path.GrowthCpm[$j]
            $other *= 1 + [decimal]$path.GrowthOther[$j]
            $fade = [decimal]([math]::Max(0,$year-15))/5
            $rnd = [decimal]0.184 + $fade*[decimal]0.013
            $sell = [decimal]0.173 + $fade*[decimal]0.018
            $admin = [decimal]0.049 + $fade*[decimal]0.008
            $sbc = [decimal]0.091 + $fade*[decimal]0.002
            $capRate = [decimal]0.0053 + $fade*[decimal]0.0012
        }
        $ramp = [decimal]([math]::Min($year-1,9))/9
        $volumeUs = $us
        $volumeInt = $intl
        if ($Id -eq 'A') { $volumeUs *= 1 + $ramp*($Inputs.CoreUsers-1) }
        if ($Id -eq 'B') { $volumeInt *= 1 + $ramp*($Inputs.LocalUsers-1) }
        $priceUs = $usCpm
        $priceInt = $intlCpm
        if ($Id -ne 'C') {
            $priceUs *= 1 + $ramp*($Inputs.UsYield-1)
            $priceInt *= 1 + $ramp*($Inputs.IntYield-1)
        }
        $usAd = Get-AdSales $volumeUs $usMix ([decimal]$path.UsFill) $priceUs ([decimal]16.8) 3
        $intlAd = Get-AdSales $volumeInt $intlMix ([decimal]$path.IntFill) $priceInt ([decimal]14.4) ([decimal]2.8)
        $otherSales = $other
        if ($Id -eq 'D') { $otherSales += ($other-[decimal]120)*$ramp*($Inputs.PaidRevenue-1) }
        $noCycleAd = $usAd+$intlAd
        $cycleCostGap = [decimal]0
        if ($year -eq 1) {
            $usAd = $usAd*$fy27AdFactor + $q4Ad*$q4UsAdShare*$after
            $intlAd = $intlAd*$fy27AdFactor + $q4Ad*(1-$q4UsAdShare)*$after
            $otherSales = $otherSales*$fy27OtherFactor + $q4Other*$after
            $p1Ad = $usAd+$intlAd
        }
        if ($year -eq 2) {
            $shock = $p1Ad*(1-$adCrisisDecline)/$noCycleAd
            $usAd *= $shock
            $intlAd *= $shock
            $cycleCostGap = ($noCycleAd-$usAd-$intlAd)*[decimal]0.65
        }
        if ($year -eq 3) {
            $usAd *= [decimal]0.91
            $intlAd *= [decimal]0.91
            $cycleCostGap = ($noCycleAd-$usAd-$intlAd)*[decimal]0.40
        }
        $ad = $usAd+$intlAd
        $revenue = $ad+$otherSales
        $costBase = $revenue+$cycleCostGap
        $delivery = ($volumeUs*[decimal]1.25+$volumeInt*[decimal]0.75)*[decimal]$path.Hosting + $ad*[decimal]0.017 + $otherSales*[decimal]$path.OtherCost
        $delivery *= 1 - [decimal]0.10*$ramp
        $delivery *= 1 + $ramp*($Inputs.DeliveryScale-1)
        $product = $costBase*($rnd+$ramp*$Inputs.ProductCost)
        $sales = $costBase*($sell+$ramp*$Inputs.SalesCost)
        $corporate = $costBase*$admin
        $equityComp = $costBase*$sbc
        $capex = $revenue*$capRate*(1+$ramp*($Inputs.CapexScale-1))
        $depreciation = [decimal]0.22*$ppe
        $amortization = [decimal][math]::Min($intang,[decimal]5.5)
        $da = $depreciation+$amortization
        $ar = $revenue*[decimal]1.12*($arDays+$Inputs.WorkDays*$ramp)/365
        $oa = $revenue*[decimal]0.032
        $ap = $revenue*[decimal]0.037
        $accruals = $revenue*[decimal]0.075
        if ($Id -eq 'D') { $accruals += $otherSales*[decimal]0.055 }
        $opCash = ($delivery+$product+$sales+$corporate)*$cashDays/365
        if ($year -eq 1) {
            $forecastFraction = $revenue-$q4Revenue*$after
            $share = $forecastFraction/$revenue
            $delivery = $delivery*$share + [decimal]91*$after
            $product = $product*$share + [decimal]190*$after
            $sales = $sales*$share + [decimal]180*$after
            $corporate = $corporate*$share + [decimal]65*$after
            $equityComp = $equityComp*$share + $q4Sbc*$after
            $capex = $capex*$share + $q4Capex*$after
            $opCash = ($delivery+$product+$sales+$corporate)*$cashDays/365
        }
        $ebit = $revenue-$delivery-$product-$sales-$corporate-$equityComp-$da
        if ($Freeze -and $year -gt $path.Freeze) {
            $scale = $revenue/$freezeRow.Revenue
            $capex = $freezeRow.Capex*$scale
            $da = $freezeRow.Da*$scale
            $amortization = [decimal]0
            $depreciation = $da
            $ebit = $freezeRow.Ebit*$scale
            $ar = $freezeRow.AR*$scale
            $oa = $freezeRow.OA*$scale
            $ap = $freezeRow.AP*$scale
            $accruals = $freezeRow.Accrual*$scale
            $opCash = $freezeRow.OpCash*$scale
        }
        $interest = $debt*($treasury+[decimal]0.0125)
        $ebt = $ebit-$interest
        $positive = [decimal][math]::Max([decimal]0,$ebt)
        $domestic = $positive*[decimal]0.88
        $fedUsed = [decimal][math]::Min($fNol,$domestic*[decimal]0.80)
        $stateUsed = [decimal][math]::Min($sNol,$domestic*[decimal]0.65)
        $fNol -= $fedUsed
        $sNol -= $stateUsed
        $fTax = ($domestic-$fedUsed)*[decimal]0.21
        $sTax = ($domestic-$stateUsed)*[decimal]0.04
        $fedCreditUsed = [decimal][math]::Min($fCredit,$fTax*[decimal]0.75)
        $stateCreditUsed = [decimal][math]::Min($sCredit,$sTax*[decimal]0.70)
        $fCredit -= $fedCreditUsed
        $sCredit -= $stateCreditUsed
        $additionalTax = $positive*($Inputs.OrdinaryTax-$ordinaryTaxRate)*$ramp
        $cashTax = [decimal][math]::Max($positive*[decimal]0.02,$fTax+$sTax-$fedCreditUsed-$stateCreditUsed+$positive*[decimal]0.03+$additionalTax)
        $fNol += [decimal][math]::Max([decimal]0,-$ebt)*[decimal]0.88
        $sNol += [decimal][math]::Max([decimal]0,-$ebt)*[decimal]0.65
        $income = $ebt-$cashTax
        $newWc = $ar+$oa+$opCash-$ap-$accruals
        $wcChange = $newWc-$wc
        $otherInvestment = [decimal]0
        $netInvestment = $capex-$da+$wcChange+$otherInvestment
        $newBorrowing = $L*$netInvestment
        $ownerCash = $income-$netInvestment+$newBorrowing
        $debt += $newBorrowing
        $ppe += $capex-$depreciation
        $intang -= $amortization
        $wc = $newWc
        $opAssets = $ar+$oa+$opCash+$ppe+$intang+$q3Goodwill+$q3LeaseAsset
        $opLiabs = $ap+$accruals+$q3LeaseLiability
        $opEquity += $income-$ownerCash
        if ([decimal][math]::Abs($opAssets-$opLiabs-$debt-$opEquity) -gt [decimal]0.000001) {
            throw "Balance sheet does not balance for $Id year $year."
        }
        $discount /= 1+$Rate
        $pv = $discount*$ownerCash
        $cashPv += $pv
        $row = [pscustomobject]@{
            P=$year; Us=$volumeUs; Intl=$volumeInt; UsMix=$usMix; IntMix=$intlMix
            UsCpm=$priceUs; IntCpm=$priceInt; USAd=$usAd; IntAd=$intlAd; Other=$otherSales
            Revenue=$revenue; Growth=$revenue/$oldRevenue-1; Delivery=$delivery
            Product=$product; Sales=$sales; Admin=$corporate; SBC=$equityComp; Da=$da
            Ebit=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$cashTax; Income=$income
            Capex=$capex; WCInvestment=$wcChange; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; Borrowing=$newBorrowing; OwnerCash=$ownerCash; PV=$pv
            AR=$ar; OA=$oa; OpCash=$opCash; AP=$ap; Accrual=$accruals; PPE=$ppe
            Intangible=$intang; Goodwill=$q3Goodwill; LeaseAsset=$q3LeaseAsset
            LeaseLiability=$q3LeaseLiability; OpAssets=$opAssets; OpLiabs=$opLiabs
            OpEquity=$opEquity; Debt=$debt; FedNOL=$fNol; StateNOL=$sNol
            FedCredit=$fCredit; StateCredit=$sCredit
        }
        $rows.Add($row)
        if ($year -eq $path.Freeze) { $freezeRow = $row }
        $oldRevenue = $revenue
    }
    $last = $rows[$rows.Count-1]
    $terminalRevenue = $last.Revenue*(1+$Inputs.G)
    $terminalEbit = $terminalRevenue*$last.Margin
    $nopat = $terminalEbit*(1-$Inputs.OrdinaryTax)
    $terminalIncome = ($terminalEbit-$debt*($treasury+[decimal]0.0125))*(1-$Inputs.OrdinaryTax)
    $reinvest = $Inputs.G/$R
    $terminalInvestment = $nopat*$reinvest
    $terminalOwner = $terminalIncome-$terminalInvestment+$L*$terminalInvestment
    $terminalValue = $terminalOwner/($Rate-$Inputs.G)
    $terminalPv = $terminalValue*$discount
    $raw = ($cashPv+$terminalPv+$excess+$Inputs.CashBridge)/$shares
    [pscustomobject]@{
        Id=$Id; Prob=$path.Prob; Rows=$rows.ToArray(); R=$R; Reinvest=$reinvest
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; Nopat=$nopat
        TerminalIncome=$terminalIncome; TerminalInvestment=$terminalInvestment
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; TerminalPV=$terminalPv
        CashPV=$cashPv; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

function Get-WeightedValue([hashtable]$Inputs) {
    $total = [decimal]0
    foreach ($id in @('A','B','C','D','E')) {
        $result = Invoke-Outcome $id $Inputs $discountRate
        $total += $result.Prob*$result.Value
    }
    $total
}

$inputs = $final
if ($Initial) { $inputs = $first }
$base = @(foreach ($id in @('A','B','C','D','E')) { Invoke-Outcome $id $inputs $discountRate })
$totalProbability = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $base) {
    $totalProbability += $outcome.Prob
    $weighted += $outcome.Prob*$outcome.Value
}
if ($totalProbability -ne 1) { throw 'Weights must sum to one.' }
'Constants r={0}; g={1}; shares={2}; L={3}; excess={4:F3}; cash accrual={5:F3}; opening operating capital={6:F3}; TTM ROIC={7:P2}' -f $discountRate,$inputs.G,$shares,$leverage,($excess+$inputs.CashBridge),$cashAdded,($openingWc+$openingPpe+$openingIntangible+$fixedNet),$historicRoic
'Opening AR={0:F3}; OA={1:F3}; AP={2:F3}; accruals={3:F3}; PPE={4:F3}; intangible={5:F3}; working capital incl. minimum cash={6:F3}' -f $openingAr,$openingOa,$openingAp,$openingAccruals,$openingPpe,$openingIntangible,$openingWc
'Weighted: {0:F5}' -f $weighted
$results = @(foreach ($outcome in $base) {
    $id = $outcome.Id
    $lo = Invoke-Outcome $id $inputs ($discountRate-[decimal]0.01)
    $hi = Invoke-Outcome $id $inputs ($discountRate+[decimal]0.01)
    $cashUnlevered = Invoke-Outcome $id $inputs $discountRate $true
    $frozen = Invoke-Outcome $id $inputs $discountRate $false $true
    [pscustomobject]@{
        ID=$id; Prob=$outcome.Prob; Value=$outcome.Value; Raw=$outcome.Raw; Minus100=$lo.Value
        Plus100=$hi.Value; NoBorrowing=$cashUnlevered.Value; PreFade=$frozen.Value
        ExplicitPV=$outcome.CashPV; TerminalPV=$outcome.TerminalPV; R=$outcome.R
        Reinvest=$outcome.Reinvest; TRevenue=$outcome.TerminalRevenue; TEbit=$outcome.TerminalEbit
        TNopat=$outcome.Nopat; TNetInvestment=$outcome.TerminalInvestment
        TOwnerCash=$outcome.TerminalOwner; Terminal=$outcome.TerminalValue
    }
})
$results | ConvertTo-Csv -NoTypeInformation
$tested = @(foreach ($name in $ranges.Keys) {
    $lowInputs = $inputs.Clone()
    $highInputs = $inputs.Clone()
    $lowInputs[$name] = $ranges[$name][0]
    $highInputs[$name] = $ranges[$name][1]
    $low = Get-WeightedValue $lowInputs
    $high = Get-WeightedValue $highInputs
    [pscustomobject]@{ Input=$name; Low=$ranges[$name][0]; High=$ranges[$name][1]
        WeightedLow=[math]::Round($low,4); WeightedHigh=[math]::Round($high,4)
        Swing=[math]::Round([math]::Abs($high-$low),4) }
})
$tested = $tested | Sort-Object Swing -Descending
$tested | ConvertTo-Csv -NoTypeInformation
if ($WriteSchedules) {
    $results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    $tested | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv')
}
if (!$SummaryOnly -or $WriteSchedules) {
    $reportRows = @()
    foreach ($outcome in $base | Where-Object Id -ne 'E') {
        $reportRows += "Outcome $($outcome.Id)"
        foreach ($row in $outcome.Rows) {
            $display = @($row.P,$row.USAd,$row.IntAd,$row.Other,$row.Revenue,(100*$row.Growth),
                $row.Delivery,$row.Product,$row.Sales,$row.Admin,$row.SBC,$row.Ebit,(100*$row.Margin),
                $row.Tax,$row.Income,$row.Da,$row.Capex,$row.WCInvestment,$row.OwnerCash,$row.PV,
                $row.OpAssets,$row.OpLiabs,$row.OpEquity) | ForEach-Object { '{0:F1}' -f $_ }
            $reportRows += $display -join ' | '
        }
        if ($WriteSchedules) {
            $fileName = '02-model-schedule-' + $outcome.Id + '.csv'
            $outcome.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot $fileName)
        }
    }
    $reportRows
}
