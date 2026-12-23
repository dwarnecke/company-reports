[CmdletBinding()]
param([switch]$Compact)

$ErrorActionPreference = 'Stop'

# All financial amounts in USD billions except shares in billions and amounts per share.
# Financial statements: FY26 10-K and FY27 Q3 10-Q. Rates: Treasury and NYU Stern.
$valuationDate = [datetime]'2026-12-21'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$r = [double]($treasury + $premium)
$shares = 0.8311
$cashOct = 6.624
$securities = 0.702
$strategicBook = 12.226
$anthropicBook = 5.100
$anthropicRealization = 0.80
$otherPortfolioRealization = 0.65
$equityOct = 40.963
$carryingDebt = 39.295
$principal = 39.500
$financeLeaseOct = 0.560
$leasePrincipalStubPaid = 0.030
$minimumCash = 2.500
$identifiedTrappedCash = 0.000
$listenCash = 1.900
$preDateCapex = 0.150
$earlyQ4CashFraction = 0.28
$declaredDividend = 0.44
$dividendBasicShares = 0.796
$fy26Revenue = 41.525
$fy26Q4Revenue = 11.201
$fy26Cfo = 14.996
$fy27NineCfo = 9.604
$fy27CfoGrowth = 0.045
$fy27Revenue = 46.325
$fy27AnnualMargin = 0.200
$fy27NineEbit = 7.335
$fy27NineProducts = @(21.499, 10.994, 1.595, 0.020)
$fy27Q4Mix = @(0.635, 0.322, 0.043)
$beforeDateQ4Days = 51
$q4Days = 92
$openAr = 8.300
$openPrepaids = 2.350
$openApExFinance = 7.050
$openDeferred = 19.000
$openCommission = 4.900
$openPpe = 2.800
$openFinite = 7.400
$openGoodwill = 64.145
$operatingRou = 1.754
$operatingLeaseLiability = 2.408
$otherOperatingAssets = 3.106
$otherOperatingLiabilities = 3.419
$cashTaxRate = 0.240
$carryoverTaxBenefit = @(0.12, 0.10, 0.08, 0.06, 0.00)
$commissionLife = 2.40
$equipmentLife = 4.25
$acquiredAssetFiniteShare = 0.30
$newIntangibleLife = 7.00
# Q3 Note 7: remaining FY27, FY28-31, then $1.754B allocated as below. Listen Labs finite allocation is judgment.
$legacyAmortFiscal = @(0.489,1.779,1.456,1.020,0.707,0.600,0.460,0.320,0.220,0.154)
$listenFinite = 0.450
$listenLife = 6.0
$stubFiscalTail = 41/365
$revenueCycle = @(0.000, 0.000, 0.042, 0.026, 0.010, 0.000, 0.000)
$costCycle = @(0.000, 0.000, 0.048, 0.027, 0.016, 0.007, 0.000)
$matureCycleAllowance = 0.010
$balanceCycle = @(0.000, 0.000, 0.026, 0.018, 0.008, 0.000)
$exitRevenue = 27.0
$exitCashEbitdaMargin = 0.065
$exitMultiple = 6.0
$exitAssetProceeds = 8.0
$exitAdministrationAndOtherClaims = 2.0
$exitYears = 3
$revolverCapacity = 5.0
$revolverExpiry = [datetime]'2029-10-31'

# Revenue input arrays are annual percentage points, indexed to fiscal years from FY28.
# Apps = retained base and net new seat/edition volume + realized price/mix + incremental paid agent attach.
# Data = seed platform/licence growth + net new consumption contribution. Signed deals add revenue separately.
$cases = [ordered]@{
    A = @{
        Name='Paid Attach'; Probability=[decimal]0.50; Periods=10; Size=@(66,90); G=0.0325; Return=0.130
        Seats=@(6.0,6.0,5.8,5.4,5.1,4.6,4.1,3.6,3.1,2.8); Price=@(1.2,1.2,1.2,1.2,1.1,1.1,1.0,1.0,1.0,0.9)
        Agents=@(1.0,1.3,1.5,1.6,1.6,1.5,1.3,1.2,1.1,1.0)
        DataBase=@(6.5,6.2,6.0,5.7,5.4,5.0,4.7,4.2,3.8,3.5); DataUse=@(4.5,4.4,4.2,4.0,3.6,3.3,3.0,2.8,2.4,1.5)
        Deals=@(5.7,2.7); Fee=0.0; Costs='A'
    }
    B = @{
        Name='Workflow Expansion'; Probability=[decimal]0.25; Periods=20; Size=@(76,125); G=0.0375; Return=0.150
        Seats=@(7.1,6.9,6.9,6.7,6.5,6.1,5.6,5.2,4.9,4.7,4.4,4.2,4.0,3.8,3.6,3.4,3.2,3.0,2.9,2.8)
        Price=@(1.2,1.3,1.3,1.3,1.3,1.2,1.2,1.1,1.1,1.1,1.1,1.0,1.0,1.0,1.0,0.9,0.9,0.9,0.9,0.9)
        Agents=@(1.8,2.6,3.3,3.8,4.0,3.8,3.5,3.1,2.9,2.7,2.5,2.3,2.1,2.0,1.8,1.6,1.4,1.2,1.05,0.9)
        DataBase=@(7.5,7.8,8.0,7.8,7.5,7.0,6.6,6.2,5.9,5.6,5.3,5.0,4.7,4.4,4.2,4.0,3.8,3.6,3.4,3.3)
        DataUse=@(6.0,6.5,7.0,7.2,7.1,6.5,6.0,5.6,5.3,5.0,4.7,4.4,4.0,3.6,3.2,2.8,2.4,2.0,1.7,1.4)
        Deals=@(5.7,2.7); Fee=0.0; Costs='B'
    }
    C = @{
        Name='Portable Workflows'; Probability=[decimal]0.15; Periods=10; Size=@(46,52); G=0.0225; Return=0.0
        Seats=@(4.0,1.0,-0.5,-2.5,-2.1,-1.0,0.5,1.4,1.8,1.9); Price=@(0.5,-0.5,-1.4,-1.7,-1.5,-1.0,-0.5,0.0,0.4,0.5)
        Agents=@(0.4,0.3,0.2,0.1,0.1,0.1,0.2,0.2,0.2,0.3)
        DataBase=@(5.5,4.7,3.2,2.2,2.1,2.5,2.6,2.8,2.7,2.5); DataUse=@(1.6,1.3,1.1,0.8,1,1.1,1.2,1.2,1.0,0.9)
        Deals=@(5.7,2.7); Fee=0.0; Costs='C'
    }
    D = @{
        Name='Trust Failure'; Probability=[decimal]0.04; Periods=10; Size=@(56,74); G=0.030; Return=0.115
        Seats=@(6.0,-3.6,-2.3,1.9,4.9,5.5,5.4,4.9,4.2,3.1); Price=@(1.0,-1.5,-1.5,0.2,0.7,1.0,1.0,0.9,0.9,0.9)
        Agents=@(1.0,0.4,0.4,0.7,0.9,1.0,1.1,1.0,0.9,0.8)
        DataBase=@(6.6,1.0,1.5,3.4,4.8,5.1,5,4.5,4.0,3.4); DataUse=@(4.0,0.2,0.6,1.6,2.2,2.9,2.8,2.5,2,1.4)
        Deals=@(5.7,2.7); Fee=0.0; Costs='D'
    }
    F = @{
        Name='Braze Blocked'; Probability=[decimal]0.05; Periods=10; Size=@(64,87); G=0.0325; Return=0.130
        Seats=@(5.9,5.9,5.6,5.3,5.0,4.6,4.1,3.6,3.1,2.8); Price=@(1.2,1.2,1.2,1.2,1.1,1.1,1.0,1.0,1.0,0.9)
        Agents=@(1.0,1.2,1.4,1.5,1.5,1.4,1.3,1.2,1.1,1.0)
        DataBase=@(6.5,6.2,6.0,5.7,5.4,5.0,4.7,4.2,3.8,3.5); DataUse=@(4.4,4.3,4.1,3.9,3.5,3.2,3.0,2.8,2.4,1.5)
        Deals=@(0.0,2.7); Fee=0.30; Costs='F'
    }
}
$distressProbability = [decimal]0.01

# Five forecast knots: P1, P2, P5, P10, P20. All expense and balance inputs are ratios.
# Direct delivery pools exclude SBC and modeled equipment/purchased-intangible amortization.
# Role splits: 13% / 33% / 40% / 14% of SBC for cost of sales / R&D / selling / G&A.
$costInputs = @{
    A = @{
        Apps=@(.129,.130,.132,.126,.126); Data=@(.216,.218,.222,.212,.212); Services=@(1.13,1.13,1.10,1.08,1.08)
        Rd=@(.119,.118,.114,.109,.109); Sales=@(.247,.245,.233,.223,.223); Ga=@(.054,.053,.050,.047,.047)
        Sbc=@(.083,.080,.070,.063,.063); Resize=@(.010,.009,.008,.006,.006); ExtraWork=@(.000,.000,.000,.000,.000)
        Capex=@(.022,.022,.020,.018,.018); AddComm=@(.064,.062,.056,.051,.051); Bought=@(.010,.013,.020,.020,.020)
        Ar=@(.181,.181,.178,.175,.175); Prepaid=@(.051,.050,.047,.045,.045); Ap=@(.150,.149,.141,.133,.133)
        Deferred=@(.425,.424,.407,.385,.385); Interest=@(.0475,.0475,.050,.051,.051)
    }
    B = @{
        Apps=@(.137,.140,.144,.135,.124); Data=@(.237,.248,.252,.233,.213); Services=@(1.15,1.15,1.12,1.10,1.08)
        Rd=@(.128,.128,.125,.117,.111); Sales=@(.250,.248,.229,.211,.202); Ga=@(.055,.054,.050,.046,.042)
        Sbc=@(.088,.087,.080,.072,.065); Resize=@(.011,.010,.008,.007,.006); ExtraWork=@(.000,.000,.000,.000,.000)
        Capex=@(.027,.028,.028,.025,.021); AddComm=@(.067,.066,.060,.052,.050); Bought=@(.015,.020,.031,.033,.027)
        Ar=@(.184,.185,.187,.183,.177); Prepaid=@(.052,.052,.050,.047,.045); Ap=@(.151,.150,.144,.135,.132)
        Deferred=@(.422,.415,.384,.347,.337); Interest=@(.0475,.048,.050,.051,.051)
    }
    C = @{
        Apps=@(.134,.137,.152,.145,.145); Data=@(.223,.235,.250,.231,.231); Services=@(1.14,1.15,1.16,1.10,1.10)
        Rd=@(.117,.119,.114,.112,.112); Sales=@(.251,.255,.248,.240,.240); Ga=@(.055,.057,.057,.053,.053)
        Sbc=@(.083,.080,.069,.061,.061); Resize=@(.012,.016,.013,.009,.009); ExtraWork=@(.000,.000,.000,.000,.000)
        Capex=@(.021,.019,.017,.017,.017); AddComm=@(.064,.064,.060,.055,.055); Bought=@(.008,.007,.009,.012,.012)
        Ar=@(.182,.189,.198,.187,.187); Prepaid=@(.051,.052,.051,.047,.047); Ap=@(.150,.148,.142,.134,.134)
        Deferred=@(.419,.406,.357,.338,.338); Interest=@(.0475,.049,.056,.058,.058)
    }
    D = @{
        Apps=@(.131,.145,.143,.131,.131); Data=@(.220,.242,.239,.219,.219); Services=@(1.13,1.19,1.15,1.09,1.09)
        Rd=@(.120,.128,.124,.115,.115); Sales=@(.247,.257,.246,.233,.233); Ga=@(.054,.060,.056,.050,.050)
        Sbc=@(.083,.081,.072,.065,.065); Resize=@(.011,.013,.010,.007,.007); ExtraWork=@(.000,.032,.010,.000,.000)
        Capex=@(.022,.026,.023,.020,.020); AddComm=@(.064,.066,.060,.053,.053); Bought=@(.009,.009,.017,.019,.019)
        Ar=@(.182,.205,.200,.181,.181); Prepaid=@(.051,.055,.050,.046,.046); Ap=@(.150,.148,.142,.134,.134)
        Deferred=@(.422,.375,.361,.370,.370); Interest=@(.0475,.052,.056,.055,.055)
    }
    F = @{
        Apps=@(.129,.130,.131,.127,.127); Data=@(.216,.218,.221,.212,.212); Services=@(1.13,1.13,1.10,1.08,1.08)
        Rd=@(.122,.122,.116,.110,.110); Sales=@(.246,.246,.234,.224,.224); Ga=@(.053,.053,.050,.047,.047)
        Sbc=@(.082,.080,.070,.063,.063); Resize=@(.009,.009,.008,.006,.006); ExtraWork=@(.000,.000,.000,.000,.000)
        Capex=@(.022,.022,.020,.018,.018); AddComm=@(.064,.062,.056,.051,.051); Bought=@(.010,.014,.021,.020,.020)
        Ar=@(.181,.181,.179,.175,.175); Prepaid=@(.051,.050,.047,.045,.045); Ap=@(.150,.149,.141,.133,.133)
        Deferred=@(.425,.423,.405,.383,.383); Interest=@(.0475,.0475,.050,.051,.051)
    }
}

$fy27NineRevenue = ($fy27NineProducts | Measure-Object -Sum).Sum
$fy27Q4Revenue = $fy27Revenue - $fy27NineRevenue
$fy27Q4Ebit = $fy27Revenue * $fy27AnnualMargin - $fy27NineEbit
$fy27Q4Cfo = $fy26Cfo * (1 + $fy27CfoGrowth) - $fy27NineCfo
$preDateCfo = $fy27Q4Cfo * $earlyQ4CashFraction
$q4Elapsed = $beforeDateQ4Days / $q4Days
$p0Revenue = $fy27Revenue - ($fy27Q4Revenue - $fy26Q4Revenue) * (1 - $q4Elapsed)
$dividendPayable = $declaredDividend * $dividendBasicShares
$openingDebt = $principal + $financeLeaseOct - $leasePrincipalStubPaid
$investedCapitalOct = $equityOct + $carryingDebt + $financeLeaseOct - $cashOct - $securities - $strategicBook + $minimumCash
$L = ($carryingDebt + $financeLeaseOct) / $investedCapitalOct
$cashBridge = $cashOct + $securities + $preDateCfo - $preDateCapex - $leasePrincipalStubPaid - $listenCash - $dividendPayable
$excessCash = [math]::Max(0.0, $cashBridge - $minimumCash - $identifiedTrappedCash)
$portfolio = $anthropicBook * $anthropicRealization + ($strategicBook - $anthropicBook) * $otherPortfolioRealization
$excessAssets = $excessCash + $portfolio
$openWc = $openAr + $openPrepaids - $openApExFinance - $openDeferred

function Get-IndexedValue {
    param([double[]]$Values, [int]$Index)
    if ($Index -ge $Values.Length) { return 0.0 }
    return $Values[$Index]
}

function Get-KnotValue {
    param([double[]]$Values, [int]$Year)
    $years = @(1,2,5,10,20)
    for ($i = 1; $i -lt $years.Length; $i++) {
        if ($Year -le $years[$i]) {
            $weight = ($Year - $years[$i-1]) / ($years[$i] - $years[$i-1])
            return ($Values[$i-1] * (1-$weight) + $Values[$i] * $weight)
        }
    }
    return $Values[-1]
}

function Get-RevenuePath {
    param([hashtable]$Case)
    $fiscalApps = $fy27NineProducts[0] + $fy27NineProducts[3] + $fy27Q4Revenue * $fy27Q4Mix[0]
    $fiscalData = $fy27NineProducts[1] + $fy27Q4Revenue * $fy27Q4Mix[1]
    $fiscalServices = $fy27NineProducts[2] + $fy27Q4Revenue * $fy27Q4Mix[2]
    $lastQ4 = @(($fy27Q4Revenue*$fy27Q4Mix[0]), ($fy27Q4Revenue*$fy27Q4Mix[1]), ($fy27Q4Revenue*$fy27Q4Mix[2]))
    $q4Season = @(($lastQ4[0]/$fiscalApps), ($lastQ4[1]/$fiscalData), ($lastQ4[2]/$fiscalServices))
    for ($index = 0; $index -lt $Case.Periods; $index++) {
        $cycle = Get-IndexedValue $revenueCycle $index
        $appsGrowth = ($Case.Seats[$index] + $Case.Price[$index] + $Case.Agents[$index])/100 - $cycle
        $dataGrowth = ($Case.DataBase[$index] + $Case.DataUse[$index])/100 - $cycle*0.80
        $servicesGrowth = [math]::Max(-0.08, [math]::Min(0.055, 0.010 + 0.35*$appsGrowth))
        # Annualization of closed Fin/Qualified, Listen Labs and pending Cresta. Braze modeled only on closing.
        $newApps = Get-IndexedValue @(0.29,0.09) $index
        $newData = Get-IndexedValue @(0.12,0.04) $index
        if ($Case.Deals[0] -gt 0) { $newApps += Get-IndexedValue @(0.78,0.32) $index }
        $fiscalApps = $fiscalApps*(1+$appsGrowth) + $newApps
        $fiscalData = $fiscalData*(1+$dataGrowth) + $newData
        $fiscalServices *= (1+$servicesGrowth)
        $newQ4 = @(($fiscalApps*$q4Season[0]), ($fiscalData*$q4Season[1]), ($fiscalServices*$q4Season[2]))
        $stub = 1-$q4Elapsed
        [pscustomobject]@{
            Apps = $fiscalApps + ($lastQ4[0]-$newQ4[0])*$stub
            Data = $fiscalData + ($lastQ4[1]-$newQ4[1])*$stub
            Services = $fiscalServices + ($lastQ4[2]-$newQ4[2])*$stub
        }
        $lastQ4 = $newQ4
    }
}

function Invoke-Forecast {
    param([string]$Id, [double]$Rate = $r, [switch]$NoBorrow, $Peak, $BaseRows)
    $case = $cases[$Id]
    $cost = $costInputs[$case.Costs]
    $return = if ($case.Return -gt 0) { $case.Return } else { $Rate }
    $forecastReturn = if ($case.Return -gt 0) { $case.Return } else { $r }
    $borrowShare = if ($NoBorrow) { 0.0 } else { $L }
    $revenuePath = @(Get-RevenuePath $case)
    $rows = [System.Collections.Generic.List[object]]::new()
    $assets = $minimumCash+$openAr+$openPrepaids+$openCommission+$openPpe+$openFinite+$openGoodwill+$operatingRou+$otherOperatingAssets
    $opLiabilities = $openApExFinance+$openDeferred+$operatingLeaseLiability+$otherOperatingLiabilities
    $prev = @{ Revenue=$p0Revenue; MinCash=$minimumCash; Wc=$openWc; Commission=$openCommission; Ppe=$openPpe
        NetFinite=$openFinite; Goodwill=$openGoodwill; Debt=$openingDebt; Equity=$assets-$opLiabilities-$openingDebt }
    $purchasedCohorts = [System.Collections.Generic.List[object]]::new()
    $revolverDrawn = 0.0
    $pvFlow = 0.0
    for ($year = 1; $year -le $case.Periods; $year++) {
        $idx = $year-1
        $products = $revenuePath[$idx]
        $rev = $products.Apps + $products.Data + $products.Services
        $k = @{}
        foreach ($key in $cost.Keys) { $k[$key] = Get-KnotValue $cost[$key] $year }
        $opShock = Get-IndexedValue $costCycle $idx
        $opShock += $matureCycleAllowance * [math]::Max(0.0,[math]::Min(1.0,($year-6)/4))
        $wcShock = Get-IndexedValue $balanceCycle $idx
        $payBraze = if ($year -eq 1) { $case.Deals[0] } else { 0.0 }
        $payCresta = if ($year -eq 1) { $case.Deals[1] } else { 0.0 }
        $deal = $payBraze + $payCresta
        $fee = if ($year -eq 1) { $case.Fee } else { 0.0 }
        $bought = $rev*$k.Bought
        $capex = $rev*$k.Capex
        $leftFiscalWeight = if ($year -eq 1) { 1-$q4Elapsed } else { $stubFiscalTail }
        $legacyAmort = (Get-IndexedValue $legacyAmortFiscal $idx)*$leftFiscalWeight + (Get-IndexedValue $legacyAmortFiscal $year)*(1-$stubFiscalTail)
        if ($year -le $listenLife) { $legacyAmort += $listenFinite/$listenLife }
        $newAmort = $deal*$acquiredAssetFiniteShare*0.5/$newIntangibleLife
        foreach ($cohort in $purchasedCohorts) {
            $charge = [math]::Min($cohort.Remaining,$cohort.Annual)
            $newAmort += $charge
            $cohort.Remaining -= $charge
        }
        $intAmort = [math]::Min($prev.NetFinite, $legacyAmort+$newAmort)
        $tangibleDa = ($prev.Ppe/$equipmentLife) + 0.10*$capex
        $commissionAdds = $rev*$k.AddComm
        $commAmort = ($prev.Commission + 0.5*$commissionAdds)/$commissionLife
        $sbc = $rev*$k.Sbc
        $directCash = $products.Apps*$k.Apps + $products.Data*$k.Data + $products.Services*$k.Services
        $rd = $rev*$k.Rd + 0.33*$sbc
        $sales = $rev*($k.Sales+0.35*$opShock) + 0.40*$sbc + $commAmort + 0.55*$intAmort
        $ga = $rev*($k.Ga+0.20*$opShock+$k.ExtraWork) + 0.14*$sbc + 0.20*$tangibleDa
        $direct = $directCash + 0.13*$sbc + 0.45*$intAmort + 0.80*$tangibleDa + $rev*0.45*$opShock
        $resize = $rev*$k.Resize
        $ebit = $rev - $direct - $rd - $sales - $ga - $resize
        if ($year -eq 1) {
            # Swap the FY28 estimate for the remaining FY27 Q4 based on the issued GAAP guide.
            $stubRevenue = $fy27Q4Revenue * (1-$q4Elapsed)
            $stubDelta = $fy27Q4Ebit*(1-$q4Elapsed) - $stubRevenue*$ebit/$rev
            $resize -= $stubDelta
            $ebit += $stubDelta
        }
        $ar = $rev*($k.Ar + 0.40*$wcShock)
        $pre = $rev*$k.Prepaid
        $ap = $rev*$k.Ap
        $deferred = $rev*($k.Deferred - 0.60*$wcShock)
        $minCash = $minimumCash*$rev/$p0Revenue
        if ($Peak) {
            $capex = $rev*$Peak.CapexRatio
            $tangibleDa = $rev*$Peak.TangibleRatio
            $intAmort = $rev*$Peak.IntangibleRatio
            $ar = $rev*$Peak.ArRatio
            $pre = $rev*$Peak.PrepaidRatio
            $ap = $rev*$Peak.ApRatio
            $deferred = $rev*$Peak.DeferredRatio
            $ebit = $rev*$Peak.Margin
            $bought = $BaseRows[$idx].Bought
        }
        $wc = $ar+$pre-$ap-$deferred
        $wcInvestment = $wc-$prev.Wc+$minCash-$prev.MinCash
        $da = $tangibleDa+$intAmort
        $commInvestment = $commissionAdds-$commAmort
        $preTax = $ebit-$prev.Debt*$k.Interest
        $taxBenefit = Get-IndexedValue $carryoverTaxBenefit $idx
        $tax = [math]::Max(0.0, $preTax*$cashTaxRate-$taxBenefit)
        $ni = $preTax-$tax-$fee
        $nopat = $ebit*(1-$cashTaxRate)

        # Phase remaining productive capital additions into the terminal investment implied by g / R.
        # This incremental spend goes to acquired technology and durable distribution rights, not to payroll.
        $phase = [math]::Max(0.0, ($year - ($case.Periods-3))/3)
        if ($phase -gt 0 -and -not $Peak) {
            $investmentTarget = $case.G/$forecastReturn*$nopat
            $ordinaryInvestment = $capex-$da+$wcInvestment+$commInvestment+$deal+$bought
            $bought = [math]::Max(0.0, $bought + $phase*($investmentTarget-$ordinaryInvestment))
        }
        $other = $deal+$bought+$commInvestment
        $netInvestment = $capex-$da+$wcInvestment+$other
        $borrowing = $borrowShare*$netInvestment
        if ($Id -eq 'D' -and $year -le 3) {
            # Match the pre-incident acquisition and stressed-period funding to committed revolving headroom.
            if ($borrowing -gt 0) {
                $available = if ($valuationDate.AddYears($year) -lt $revolverExpiry) { $revolverCapacity-$revolverDrawn } else { 0.0 }
                $borrowing = [math]::Min($borrowing,[math]::Max(0.0,$available))
            }
            $revolverDrawn = [math]::Max(0.0,$revolverDrawn+$borrowing)
        }
        $fcfe = $ni-$netInvestment+$borrowing
        $pvFlow += $fcfe/[math]::Pow(1+$Rate,$year)
        $debt = $prev.Debt+$borrowing
        $commission = $prev.Commission+$commInvestment
        $ppe = $prev.Ppe+$capex-$tangibleDa
        $newPurchased = ($deal+$bought)*$acquiredAssetFiniteShare
        $purchasedCohorts.Add(@{ Annual=$newPurchased/$newIntangibleLife
            Remaining=$newPurchased-$deal*$acquiredAssetFiniteShare*0.5/$newIntangibleLife })
        $finite = $prev.NetFinite+$newPurchased-$intAmort
        $goodwill = $prev.Goodwill+($deal+$bought)*(1-$acquiredAssetFiniteShare)
        $opAssets = $minCash+$ar+$pre+$commission+$ppe+$finite+$goodwill+$operatingRou+$otherOperatingAssets
        $opLiab = $ap+$deferred+$operatingLeaseLiability+$otherOperatingLiabilities
        $opEquity = $prev.Equity+$ni-$fcfe
        if ([math]::Abs($opAssets-$opLiab-$debt-$opEquity) -gt 0.000001) { throw "Operating balance sheet failed for $Id P$year." }
        if ($ppe -lt 0 -or $finite -lt 0 -or $commission -lt 0) { throw "An operating asset became negative for $Id P$year." }
        $row = [pscustomobject]@{
            Year=$year; Date=$valuationDate.AddYears($year); Apps=$products.Apps; Data=$products.Data; Services=$products.Services
            Revenue=$rev; Growth=$rev/$prev.Revenue-1; GrossProfit=$rev-$direct; Direct=$direct; Rd=$rd; Sales=$sales; Ga=$ga; Resize=$resize
            Ebit=$ebit; Margin=$ebit/$rev; Sbc=$sbc; Interest=$prev.Debt*$k.Interest; Tax=$tax; Fee=$fee; Ni=$ni; Nopat=$nopat
            Capex=$capex; Da=$da; WcInvestment=$wcInvestment; Other=$other; CommAdds=$commissionAdds; CommAmort=$commAmort
            Deal=$deal; Bought=$bought; NetInv=$netInvestment; NewDebt=$borrowing; OwnerCf=$fcfe; Debt=$debt
            OpAssets=$opAssets; OpLiabilities=$opLiab; Equity=$opEquity; MinCash=$minCash; Commission=$commission
            Ppe=$ppe; NetFinite=$finite; Goodwill=$goodwill; Ar=$ar; Prepaid=$pre; Ap=$ap; Deferred=$deferred
            CapexRatio=$capex/$rev; TangibleRatio=$tangibleDa/$rev; IntangibleRatio=$intAmort/$rev
            ArRatio=$ar/$rev; PrepaidRatio=$pre/$rev; ApRatio=$ap/$rev; DeferredRatio=$deferred/$rev
        }
        $rows.Add($row)
        $prev = @{ Revenue=$rev; MinCash=$minCash; Wc=$wc; Commission=$commission; Ppe=$ppe; NetFinite=$finite; Goodwill=$goodwill; Debt=$debt; Equity=$opEquity }
    }
    $last = $rows[-1]
    $g = $case.G
    $terminalRev = $last.Revenue*(1+$g)
    $terminalEbit = $terminalRev*$last.Margin
    $terminalInterest = $last.Debt*(Get-KnotValue $cost.Interest $case.Periods)
    $terminalNopat = $terminalEbit*(1-$cashTaxRate)
    $terminalNi = ($terminalEbit-$terminalInterest)*(1-$cashTaxRate)
    $terminalInv = $g/$return*$terminalNopat
    $terminalCf = $terminalNi-$terminalInv+$borrowShare*$terminalInv
    $terminalValue = $terminalCf/($Rate-$g)
    $terminalPv = $terminalValue/[math]::Pow(1+$Rate,$case.Periods)
    [pscustomobject]@{ Rows=$rows; Value=($pvFlow+$terminalPv+$excessAssets)/$shares; PvFlow=$pvFlow; PvTerminal=$terminalPv
        G=$g; Return=$return; TerminalRev=$terminalRev; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest
        TerminalNopat=$terminalNopat; TerminalNi=$terminalNi; TerminalInv=$terminalInv; TerminalBorrow=$borrowShare*$terminalInv
        TerminalCf=$terminalCf; TerminalValue=$terminalValue; ReinvestShare=$g/$return }
}

'| r | Treasury | ERP | L | Invested capital | Excess assets | Shares (billions) |'
'|---:|---:|---:|---:|---:|---:|---:|'
'| {0:P2} | {1:P2} | {2:P2} | {3:P4} | {4:N3} | {5:N3} | {6:N4} |' -f $r, $treasury, $premium, $L, $investedCapitalOct, $excessAssets, $shares
'Cash bridge before operating cash reserve: {0:N3}; excess cash: {1:N3}; realizable portfolio: {2:N3}; estimated pre-date CFO: {3:N3}; opening face debt including finance leases: {4:N3}; prior December revenue: {5:N3}; FY27 Q4 implied EBIT/revenue/CFO: {6:N3}/{7:N3}/{8:N3}' -f $cashBridge,$excessCash,$portfolio,$preDateCfo,$openingDebt,$p0Revenue,$fy27Q4Ebit,$fy27Q4Revenue,$fy27Q4Cfo
''
$summary = [ordered]@{}
$sensitivity = [ordered]@{}
$weighted = 0.0
$probability = $distressProbability
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Invoke-Forecast -Id $id
    $peak = $base.Rows | Sort-Object @{ Expression = 'Margin'; Descending=$true }, Year | Select-Object -First 1
    $minus = Invoke-Forecast -Id $id -Rate ($r-0.01)
    $plus = Invoke-Forecast -Id $id -Rate ($r+0.01)
    $without = Invoke-Forecast -Id $id -NoBorrow
    $atPeak = Invoke-Forecast -Id $id -Peak $peak -BaseRows $base.Rows
    $probability += $case.Probability
    $weighted += [double]$case.Probability*$base.Value
    $summary[$id] = $base
    $sensitivity[$id] = @($minus.Value,$plus.Value,$without.Value,$atPeak.Value,$peak.Year)
    '### {0}. {1}' -f $id,$case.Name
    if ($Compact) {
        '| P | Apps/Data/Services | Sales | Growth/EBIT % | Costs C/R/S/G/X | Interest/Tax/SBC/NI | Capex/D&A/WC/Other | Net Inv/Borrow/CF | BS Assets/OpL/Debt/Eq |'
        '|---:|---|---:|---|---|---|---|---|---|'
    } else {
        '| P | Apps | Data | Svcs | Revenue | Grow % | EBIT % | SBC | NI | Capex | D&A | dWC | Other | Net inv | Net debt | Owner CF | Op assets | Op liab | Debt | Equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    }
    foreach ($row in $base.Rows) {
        if ($Compact) {
            '| {0} | {1:N1}/{2:N1}/{3:N1} | {4:N1} | {5:N1}/{6:N1} | {7:N1}/{8:N1}/{9:N1}/{10:N1}/{11:N1} | {12:N1}/{13:N1}/{14:N1}/{15:N1} | {16:N1}/{17:N1}/{18:N1}/{19:N1} | {20:N1}/{21:N1}/{22:N1} | {23:N1}/{24:N1}/{25:N1}/{26:N1} |' -f $row.Year,$row.Apps,$row.Data,$row.Services,$row.Revenue,($row.Growth*100),($row.Margin*100),$row.Direct,$row.Rd,$row.Sales,$row.Ga,$row.Resize,$row.Interest,$row.Tax,$row.Sbc,$row.Ni,$row.Capex,$row.Da,$row.WcInvestment,$row.Other,$row.NetInv,$row.NewDebt,$row.OwnerCf,$row.OpAssets,$row.OpLiabilities,$row.Debt,$row.Equity
        } else {
            '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N1} | {6:N1} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15:N2} | {16:N2} | {17:N2} | {18:N2} | {19:N2} |' -f $row.Year,$row.Apps,$row.Data,$row.Services,$row.Revenue,($row.Growth*100),($row.Margin*100),$row.Sbc,$row.Ni,$row.Capex,$row.Da,$row.WcInvestment,$row.Other,$row.NetInv,$row.NewDebt,$row.OwnerCf,$row.OpAssets,$row.OpLiabilities,$row.Debt,$row.Equity
        }
    }
    ''
    'Period 5 and 10 deviations from research: {0:P1}, {1:P1}. PV period flows {2:N3}; PV terminal {3:N3}; per share {4:N2}.' -f ($base.Rows[4].Revenue/$case.Size[0]-1),($base.Rows[9].Revenue/$case.Size[1]-1),$base.PvFlow,$base.PvTerminal,$base.Value
    'Terminal g {0:P2}, R {1:P2}, investment / NOPAT {2:P2}; revenue {3:N3}, EBIT {4:N3}, interest {5:N3}, NOPAT {6:N3}, NI {7:N3}, investment {8:N3}, borrowing {9:N3}, owner CF {10:N3}, undiscounted TV {11:N3}.' -f $base.G,$base.Return,$base.ReinvestShare,$base.TerminalRev,$base.TerminalEbit,$base.TerminalInterest,$base.TerminalNopat,$base.TerminalNi,$base.TerminalInv,$base.TerminalBorrow,$base.TerminalCf,$base.TerminalValue
    'P1/P2/P3 margin {0:P2}/{1:P2}/{2:P2}; P5 and P10 shares of research market {3:P2} (midpoint using geometric interpolation) / {4:P2}.' -f $base.Rows[0].Margin,$base.Rows[1].Margin,$base.Rows[2].Margin,($base.Rows[4].Revenue/[math]::Sqrt(250*$(if ($id -eq 'B') { 535 } else { 465 }))),($base.Rows[9].Revenue/$(if ($id -eq 'B') { 535 } else { 465 }))
    $end = $base.Rows[-1]
    'Last P: consolidated gross {0:P2}, R&D including SBC {1:P2}, capex {2:P2}, SBC {3:P2}, productive rights and technology {4:N3}, net operating noncash working capital {5:N3}, terminal net borrowing / last debt {6:P2}.' -f ($end.GrossProfit/$end.Revenue),($end.Rd/$end.Revenue),($end.Capex/$end.Revenue),($end.Sbc/$end.Revenue),$end.Bought,($end.Ar+$end.Prepaid-$end.Ap-$end.Deferred),($base.TerminalBorrow/$end.Debt)
    ''
}
$exitEV = $exitRevenue*$exitCashEbitdaMargin*$exitMultiple
$exitRaw = $exitEV+$exitAssetProceeds-$openingDebt-$exitAdministrationAndOtherClaims
$exitValue = [math]::Max(0.0, $exitRaw)/[math]::Pow(1+$r,$exitYears)/$shares
'### E. Liquidity Restructuring'
'Operating proceeds {0:N3}; cash and other proceeds {1:N3}; debt claims {2:N3}; administration and other priority {3:N3}; unfloored equity {4:N3}; unfloored PV per share {5:N2}; floored PV per share {6:N2}.' -f $exitEV,$exitAssetProceeds,$openingDebt,$exitAdministrationAndOtherClaims,$exitRaw,($exitRaw/[math]::Pow(1+$r,$exitYears)/$shares),$exitValue
if ($probability -ne 1) { throw "Probabilities sum to $probability." }
$weighted += [double]$distressProbability*$exitValue
''
'| ID | r - 100 bp | r + 100 bp | No new borrowing | Peak ratios | Peak period |'
'|---|---:|---:|---:|---:|---:|'
foreach ($id in $sensitivity.Keys) { '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5} |' -f $id,$sensitivity[$id][0],$sensitivity[$id][1],$sensitivity[$id][2],$sensitivity[$id][3],$sensitivity[$id][4] }
'| E | 0.00 | 0.00 | 0.00 | 0.00 | n/a |'
''
'| ID | Name | Probability | Value per share |'
'|---|---|---:|---:|'
foreach ($id in @('A','B','C','D','E','F')) {
    if ($id -eq 'E') { '| E | Liquidity Restructuring | {0:F2} | {1:N2} |' -f $distressProbability,$exitValue; continue }
    '| {0} | {1} | {2:F2} | {3:N2} |' -f $id,$cases[$id].Name,$cases[$id].Probability,$summary[$id].Value
}
'| | Weighted | {0:F2} | {1:N2} |' -f $probability,$weighted
