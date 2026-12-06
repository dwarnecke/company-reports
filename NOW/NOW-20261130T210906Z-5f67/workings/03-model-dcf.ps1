param([switch]$Full)
$ErrorActionPreference = 'Stop'

# Sources: Treasury daily curve 2026-11-30; Damodaran 2026-11-01 ERP;
# ServiceNow 2026-Q3 Form 10-Q and amended earnings exhibit; share proxy from research.
# USD millions, shares in millions. Decimal scenario arrays are percent or points.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$discountRate = $treasury + $erp
$shareCount = [decimal]1045.986
$minimumCashRatio = [decimal]0.03
$strategicRecovery = [decimal]0.75
$normalizedTax = [decimal]0.25
$taxAssetUse = [decimal[]](75,60,40,25,0,0,0,0,0,0)
$refinancingMaturityPeriods = @(2,4,5,7,10,99)
$fixedPrincipal = [decimal[]](750,1500,600,650,1250,750)
$fixedRates = [decimal[]](0.0425,0.014,0.047,0.0505,0.054,0.063)
$commercialPaper = [decimal]2100
$paperRate = [decimal]0.0405
$faceDebt = [decimal]7600
$sepLiquid = [decimal]6961
$strategicBook = [decimal]2050
$sepEquity = [decimal]13096
$sepTtmRevenue = [decimal]15431
$sepAR = [decimal]2222
$sepCommissions = [decimal]1764
$sepPrepaid = [decimal]1042
$sepAP = [decimal]231
$sepAccruals = [decimal]1760
$sepDeferredRevenue = [decimal]7733
$sepPPE = [decimal]2145
$sepIntangibles = [decimal]3594
$sepGoodwill = [decimal]10012
$sepOtherOpAssets = [decimal](779 + 804 + 457)
$sepOtherOpLiabilities = [decimal](891 + 595)
$acquiredAmort = [decimal[]](197,783,730,702,649,300,180,53,0,0,0)

$nineMonthSub = [decimal]11536
$nineMonthServices = [decimal]327
$nineMonthCfo = [decimal]3096
$nineMonthCapex = [decimal]346
$q4Sub = [decimal]4250
$q4Services = [decimal]120
$priorQ4Revenue = [decimal]3568
$q4GaapMargin = [decimal]0.12
$q4Severance = [decimal]0.01
$q4Sbc = [decimal]0.14
$q4SubGrossMarginBeforeAmort = [decimal]0.792
$q4ServicesGrossMargin = [decimal]-0.25
$q4Sales = [decimal]0.307
$q4Rd = [decimal]0.216
$q4PpeDa = [decimal]160
$q4LeaseDa = [decimal]32
$yearCfoMargin = [decimal]0.37
$yearCapexRatio = [decimal]0.03
$q4CfoBeforeDecember = [decimal]1 / 3
$q4CapexBeforeDecember = [decimal]2 / 3
$q4CashTaxRate = [decimal]0.25
$q4InterestIncome = [decimal]65

$prepaidRatio = [decimal]0.065
$apRatio = [decimal]0.015
$accrualsRatio = [decimal]0.111
$leaseDaRatio = [decimal]0.008
$purchaseIntangibleShare = [decimal]0.55
$newPurchaseAmortRate = [decimal]0.20
$carryInGrowth = [decimal[]](1,0,0,0,0,0,0,0,0,0)
$preFadePeriod = 5

$scenarios = [ordered]@{
    A = @{
        Probability = [decimal]0.50; Growth = [decimal]0.03; Return = [decimal]0.15; Refinance = [decimal]0.055
        Core = [decimal[]](9,7.5,6.5,5.5,4.5,3.5,3,2.4,2,1.8)
        New = [decimal[]](4.5,4,3.5,3,2.7,2.3,1.8,1.5,1.2,1)
        Attach = [decimal[]](3,3.5,3,2.7,2.3,2,1.7,1.3,1,.7)
        Services = [decimal[]](8,8,7,6,5,5,4,4,3.5,3)
        SubGross = [decimal[]](78.7,79.4,80,80.3,80.4,80.3,80,79.5,79,78.6)
        ServiceGross = [decimal[]](-18,-14.5,-11,-8,-7,-7,-8,-8,-9,-9)
        Sales = [decimal[]](30.6,29.5,28.5,27.5,26.8,26.6,26.6,26.7,26.9,27.1)
        Rd = [decimal[]](21.9,21.1,20.6,20.2,19.9,20,20.2,20.4,20.6,20.7)
        Ga = [decimal[]](8,7.5,7.3,7.1,7,7,7,7,7.1,7.1)
        Sbc = [decimal[]](14.5,14,13.5,13,12.6,12.4,12.3,12.2,12.2,12.2)
        Capex = [decimal[]](4.6,4.8,5,5.2,5.4,5.4,5.4,5.4,5.4,5.4)
        PpeDa = [decimal[]](3.85,3.8,3.8,3.8,3.9,4,4,4.1,4.1,4.1)
        Ar = [decimal[]](15.2,15.1,15,15,15,15,15,15,15,15)
        Commission = [decimal[]](11.5,11.5,11.4,11.3,11.2,11.2,11.1,11.1,11,11)
        Defer = [decimal[]](49,49.4,49.7,50,50.1,50.1,50,49.8,49.7,49.5)
        Tech = [decimal[]](.7,.8,1,1.2,1.35,1.5,1.7,2,2.2,2.3)
    }
    B = @{
        Probability = [decimal]0.25; Growth = [decimal]0.035; Return = [decimal]0.20; Refinance = [decimal]0.0525
        Core = [decimal[]](10,9.5,9,8,7,6,5,4,3.3,2.6)
        New = [decimal[]](5.5,5,4.8,4.5,4,3.5,3,2.3,1.8,1.4)
        Attach = [decimal[]](5,7,6.5,5.5,4.8,3.7,3,2.5,1.8,1.2)
        Services = [decimal[]](12,13,12,10,8,7,6,5,4,3.5)
        SubGross = [decimal[]](78.8,79.7,80.7,81.7,82.2,82.2,82,81.6,81.1,80.7)
        ServiceGross = [decimal[]](-23,-18,-11,-6,-2,0,0,0,0,0)
        Sales = [decimal[]](31.1,29.5,28,26.5,25.5,25,24.8,24.8,24.9,25)
        Rd = [decimal[]](22.3,21.2,20.4,19.6,19,19,19.2,19.5,19.7,19.9)
        Ga = [decimal[]](7.9,7.4,7,6.7,6.3,6.3,6.3,6.4,6.5,6.5)
        Sbc = [decimal[]](15,14.4,13.8,13.1,12.5,12,11.7,11.4,11.2,11.2)
        Capex = [decimal[]](4.9,5.2,5.5,5.7,5.9,6,6,5.9,5.8,5.7)
        PpeDa = [decimal[]](3.85,3.8,3.8,3.9,4,4.1,4.2,4.2,4.2,4.2)
        Ar = [decimal[]](15.2,15.1,15,15,15,15.2,15.3,15.5,15.6,15.7)
        Commission = [decimal[]](11.7,11.9,12,12,11.9,11.8,11.7,11.6,11.5,11.5)
        Defer = [decimal[]](50,50.5,51.2,51.8,52,52,51.8,51.5,51.1,50.7)
        Tech = [decimal[]](1.2,1.3,1.45,1.7,2,2.2,2.4,2.65,2.8,3)
    }
    C = @{
        Probability = [decimal]0.20; Growth = [decimal]0.02; Return = $null; Refinance = [decimal]0.0675
        Core = [decimal[]](8,5,3,1,-1,-2,-2,-1,0,.5)
        New = [decimal[]](4,3.5,3,2,1.5,1.2,1,1,1.3,1.4)
        Attach = [decimal[]](1,.5,.5,0,-.5,-1.2,-.5,0,.5,.6)
        Services = [decimal[]](5,3,2,0,-2,-3,-2,0,1,2)
        SubGross = [decimal[]](77.2,76,74.8,74,73.5,73.5,73.8,74.2,74.5,74.8)
        ServiceGross = [decimal[]](-25,-23,-20,-18,-16,-13,-11,-8,-5,-3)
        Sales = [decimal[]](32,32.5,32.8,32.6,32.5,32.4,32.2,31.7,31.4,31.1)
        Rd = [decimal[]](22.6,22.5,22.1,21.8,21.8,22,22.1,22.3,22.4,22.5)
        Ga = [decimal[]](8.4,8.5,8.7,8.8,8.9,8.9,8.8,8.6,8.4,8.2)
        Sbc = [decimal[]](15.4,15.7,16,16,15.7,15.4,15,14.6,14.3,14)
        Capex = [decimal[]](4.3,4.3,4.2,4.1,4,4.1,4.2,4.4,4.6,4.7)
        PpeDa = [decimal[]](3.9,3.9,3.9,3.9,3.85,3.8,3.8,3.8,3.8,3.8)
        Ar = [decimal[]](15.3,15.6,15.8,16,16.4,16.7,17,17,17,17)
        Commission = [decimal[]](11.8,12,12.2,12.4,12.6,12.7,12.6,12.5,12.4,12.3)
        Defer = [decimal[]](46.8,46,45,44,43,42,41,40.5,40,40)
        Tech = [decimal[]](.4,.4,.3,.3,.25,.3,.35,.4,.5,.5)
    }
}
$distressProbability = [decimal]0.05
$distressYear = 2
$distressRecoveryRates = [decimal[]](.25,.7,.4,.5,.25)
$distressClaimFraction = [decimal]0.5
$distressDeferredFulfillmentFraction = [decimal]0.15
$distressFees = [decimal]250

# Historical IC snapshots: GAAP equity, carrying debt, liquid balance, strategic book, revenue.
$historicalCapital = [ordered]@{
    FY23 = [decimal[]](7628,1488,8080,268,8971)
    FY24 = [decimal[]](9609,1489,9873,472,10984)
    Sep25 = [decimal[]](11301,1491,9677,1508,12667)
    FY25 = [decimal[]](12964,1491,10055,1542,13278)
    Sep26 = [decimal[]](13096,7524,6961,2050,15431)
}
$histOperatingIncome = [decimal[]](1364,1824,1493)
$histPretax = [decimal[]](1738,2261,2022)
$histProvision = [decimal[]](313,513,577)
$histCashTax = [decimal[]](230,283,300)

$known = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($known, 2) -ne [decimal]82.64) { throw 'Decimal discount check failed.' }
if ($discountRate -ne [decimal]0.0934) { Write-Verbose 'Treasury or ERP input differs from the original run.' }

$minimumSepCash = $sepTtmRevenue * $minimumCashRatio
$sepWcAssets = $sepAR + $sepCommissions + $sepPrepaid + $minimumSepCash
$sepWcLiab = $sepAP + $sepAccruals + $sepDeferredRevenue
$sepWc = $sepWcAssets - $sepWcLiab
$sepIC = $sepWc + $sepPPE + $sepIntangibles + $sepGoodwill + $sepOtherOpAssets - $sepOtherOpLiabilities
$leverage = $faceDebt / $sepIC
if ($sepIC -ne ($sepEquity + [decimal]7524 - ($sepLiquid - $minimumSepCash) - $strategicBook)) {
    throw 'September operating capital does not reconcile to the filed balance sheet.'
}

$q4Revenue = $q4Sub + $q4Services
$fy26Sub = $nineMonthSub + $q4Sub
$fy26Services = $nineMonthServices + $q4Services
$fy26Revenue = $fy26Sub + $fy26Services
$q4Cfo = $fy26Revenue * $yearCfoMargin - $nineMonthCfo
$q4Capex = $fy26Revenue * $yearCapexRatio - $nineMonthCapex
$q4AcqAmort = $acquiredAmort[0]
$q4PreAmortGross = $q4Sub * $q4SubGrossMarginBeforeAmort + $q4Services * $q4ServicesGrossMargin
$q4NormalEbit = $q4Revenue * ($q4GaapMargin + $q4Severance)
$q4Ga = $q4PreAmortGross - $q4Revenue * ($q4Sales + $q4Rd) - $q4AcqAmort - $q4NormalEbit
$quarter = [decimal]1 / 3
$twoMonths = [decimal]2 / 3
$oneMonth = [decimal]1 / 12
$elevenMonths = [decimal]11 / 12
$fixedCoupon = [decimal]0
for ($j=0; $j -lt $fixedPrincipal.Count; $j++) { $fixedCoupon += $fixedPrincipal[$j] * $fixedRates[$j] }
$q4CashInterest = ($fixedCoupon + $commercialPaper * $paperRate) / 4
$stubNi = ($q4Revenue * $q4GaapMargin - $q4CashInterest + $q4InterestIncome) * (1 - $q4CashTaxRate) * $twoMonths
$stubCfo = $q4Cfo * $q4CfoBeforeDecember
$stubCapex = $q4Capex * $q4CapexBeforeDecember
# Operating lease cash and lease depreciation offset in this simplified bridge.
$stubWcWithoutCash = $stubNi + ($q4PpeDa + $q4AcqAmort + $q4Sbc * $q4Revenue) * $twoMonths - $stubCfo
$novTtmRevenue = $sepTtmRevenue + ($q4Revenue - $priorQ4Revenue) * $twoMonths
$minimumNovCash = $novTtmRevenue * $minimumCashRatio
$novWc = $sepWc + $stubWcWithoutCash + $minimumNovCash - $minimumSepCash
$novDeferredRevenue = $sepDeferredRevenue - $stubWcWithoutCash
$novPpe = $sepPPE + $stubCapex - $q4PpeDa * $twoMonths
$novIntangibles = $sepIntangibles - $q4AcqAmort * $twoMonths
$novLiquid = $sepLiquid + $stubCfo - $stubCapex
$excessAssets = $novLiquid - $minimumNovCash + $strategicBook * $strategicRecovery
$novIC = $novWc + $novPpe + $novIntangibles + $sepGoodwill + $sepOtherOpAssets - $sepOtherOpLiabilities
$novOpEquity = $novIC - $faceDebt
$novBridgeEquity = $sepIC - $faceDebt + $stubNi + $q4Sbc * $q4Revenue * $twoMonths - (($novLiquid - $minimumNovCash) - ($sepLiquid - $minimumSepCash))
if ([math]::Abs($novOpEquity - $novBridgeEquity) -gt [decimal]0.00001) { throw 'November cash and equity bridge failed.' }

function Get-OpeningInterest([decimal]$debt, [int]$period, [decimal]$refinance) {
    $remainingOriginal = [decimal]0
    $remainingCoupon = [decimal]0
    for ($j=0; $j -lt $fixedPrincipal.Count; $j++) {
        if ($refinancingMaturityPeriods[$j] -ge $period) {
            $remainingOriginal += $fixedPrincipal[$j]
            $remainingCoupon += $fixedPrincipal[$j] * $fixedRates[$j]
        }
    }
    $old = [math]::Min($debt, $remainingOriginal)
    return $old * ($remainingCoupon / $remainingOriginal) + ($debt - $old) * $refinance
}

function Get-Case($case, [decimal]$rate, [bool]$noNewBorrowing = $false, [bool]$holdRatios = $false, [bool]$noRoll = $false) {
    $rows = [Collections.Generic.List[object]]::new()
    $debt = $faceDebt
    $ppe = $novPpe
    $oldIntangibles = $novIntangibles
    $newIntangibles = [decimal]0
    $goodwill = $sepGoodwill
    $otherAssets = $sepOtherOpAssets
    $opEquity = $novOpEquity
    $wc = $novWc
    $sub = $fy26Sub
    $services = $fy26Services
    $lastRevenue = $novTtmRevenue
    $df = [decimal]1
    $pv = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $period = $i+1
        $oldDebt = $debt
        $roll = $carryInGrowth[$i]
        if ($noRoll) { $roll = 0 }
        $subGrowth = ($case.Core[$i]+$case.New[$i]+$case.Attach[$i]+$roll) / 100
        $sub *= 1 + $subGrowth
        $services *= 1 + $case.Services[$i] / 100
        $revenue = $sub + $services
        $gross = ($sub*$case.SubGross[$i]+$services*$case.ServiceGross[$i])/100
        $sales = $revenue*$case.Sales[$i]/100
        $rd = $revenue*$case.Rd[$i]/100
        $ga = $revenue*$case.Ga[$i]/100
        $sbc = $revenue*$case.Sbc[$i]/100
        $capex = $revenue*$case.Capex[$i]/100
        $ppeDa = $revenue*$case.PpeDa[$i]/100
        $leaseDa = $revenue*$leaseDaRatio
        $newTech = $revenue*$case.Tech[$i]/100
        $oldAmort = $acquiredAmort[$i]*$oneMonth+$acquiredAmort[$i+1]*$elevenMonths
        if ($i -eq 0) {
            $oldAmort = $q4AcqAmort*$quarter+$acquiredAmort[1]*$elevenMonths
            $sub = $q4Sub*$quarter + $sub*$elevenMonths
            $services = $q4Services*$quarter + $services*$elevenMonths
            $revenue = $sub+$services
            $gross = $q4PreAmortGross*$quarter+$gross*$elevenMonths
            $sales = $q4Revenue*$q4Sales*$quarter+$sales*$elevenMonths
            $rd = $q4Revenue*$q4Rd*$quarter+$rd*$elevenMonths
            $ga = $q4Ga*$quarter+$ga*$elevenMonths
            $sbc = $q4Revenue*$q4Sbc*$quarter+$sbc*$elevenMonths
            $capex = ($q4Capex-$stubCapex)+$capex*$elevenMonths
            $ppeDa = $q4PpeDa*$quarter+$ppeDa*$elevenMonths
            $leaseDa = $q4LeaseDa*$quarter+$leaseDa*$elevenMonths
            $newTech *= $elevenMonths
        }

        $newAmort = $newIntangibles*$newPurchaseAmortRate
        $ar = $revenue*$case.Ar[$i]/100
        $commissions = $revenue*$case.Commission[$i]/100
        $deferred = $revenue*$case.Defer[$i]/100
        if ($holdRatios -and $period -gt $preFadePeriod) {
            $pinned = $rows[$preFadePeriod-1]
            $scale = $revenue / $pinned.Revenue
            $targetDa = $pinned.Da * $scale
            $leaseDa = $pinned.LeaseDa * $scale
            $ppeDa = $targetDa - $leaseDa - $oldAmort - $newAmort
            $capex = $pinned.Capex * $scale
            $gross = $pinned.Gross * $scale
            $sales = $pinned.Sales * $scale
            $rd = $pinned.Rd * $scale
            $ga = $gross - $sales - $rd - $oldAmort - $newAmort - $pinned.Ebit * $scale
            $ar = $pinned.Ar * $scale
            $commissions = $pinned.Commissions * $scale
            $deferred = $pinned.Deferred * $scale
        }

        $ebit = $gross - $sales - $rd - $ga - $oldAmort - $newAmort
        $interest = Get-OpeningInterest $oldDebt $period $case.Refinance
        $tax = [math]::Max([decimal]0, ($ebit-$interest)*$normalizedTax)
        $cashShield = [math]::Min($tax, $taxAssetUse[$i])
        $ni = $ebit - $interest - $tax
        $da = $ppeDa + $oldAmort + $newAmort + $leaseDa
        $minimumCash = $revenue*$minimumCashRatio
        $prepaid = $revenue*$prepaidRatio
        $ap = $revenue*$apRatio
        $accrued = $revenue*$accrualsRatio
        $wcAssets = $minimumCash + $ar + $commissions + $prepaid
        $wcLiab = $ap + $accrued + $deferred
        $endingWc = $wcAssets-$wcLiab
        $wcInvestment = $endingWc-$wc
        $wc = $endingWc
        $otherReinvestment = $newTech + $leaseDa - $cashShield
        $investment = $capex - $da + $wcInvestment + $otherReinvestment
        $borrow = [math]::Max(-$debt, $leverage*$investment)
        if ($noNewBorrowing) { $borrow = [math]::Min([decimal]0,$borrow) }
        $debt += $borrow
        $owner = $ni - $investment + $borrow
        $ownerEquityChange = $ni - $owner
        $opEquity += $ownerEquityChange
        $ppe += $capex - $ppeDa
        $oldIntangibles -= $oldAmort
        $newIntangibles += $newTech*$purchaseIntangibleShare - $newAmort
        $goodwill += $newTech*(1-$purchaseIntangibleShare)
        $otherAssets -= $cashShield
        if ([math]::Abs($oldIntangibles) -lt [decimal]0.00001) { $oldIntangibles = [decimal]0 }
        $assets = $wcAssets + $ppe + $oldIntangibles + $newIntangibles + $goodwill + $otherAssets
        $liabilities = $wcLiab + $sepOtherOpLiabilities + $debt
        if ([math]::Abs($assets-$liabilities-$opEquity) -gt [decimal]0.00001) { throw "Operating balance sheet failed in period $period." }
        if ($ppe -lt 0 -or $oldIntangibles -lt 0 -or $newIntangibles -lt 0) { throw "Modeled asset became negative in period $period." }
        $df /= 1 + $rate
        $pv += $owner * $df
        $rows.Add([PSCustomObject]@{
            Period=$period; Sub=$sub; Services=$services; Revenue=$revenue; RevenueGrowth=$revenue/$lastRevenue-1;
            Gross=$gross; Sales=$sales; Rd=$rd; Ga=$ga; Sbc=$sbc; AcqAmort=$oldAmort+$newAmort; Ebit=$ebit; Margin=$ebit/$revenue;
            Interest=$interest; Tax=$tax; CashTax=$tax-$cashShield; NI=$ni; Da=$da; LeaseDa=$leaseDa; Capex=$capex;
            WcInvestment=$wcInvestment; NewTech=$newTech; OtherReinvestment=$otherReinvestment; NetInvestment=$investment;
            Borrow=$borrow; Owner=$owner; PV=$owner*$df; MinimumCash=$minimumCash; Ar=$ar; Commissions=$commissions;
            Prepaid=$prepaid; Ap=$ap; Accrued=$accrued; Deferred=$deferred; WcAssets=$wcAssets; WcLiab=$wcLiab;
            Ppe=$ppe; Intangibles=$oldIntangibles+$newIntangibles; Goodwill=$goodwill; OtherAssets=$otherAssets;
            OtherLiab=$sepOtherOpLiabilities; OpenDebt=$oldDebt; Debt=$debt; OpEquity=$opEquity; Assets=$assets;
            Liabs=$liabilities; LeverageEbitda=$debt/($ebit+$da-$leaseDa); CashInterestCover=$ebit/$interest
        })
        $lastRevenue = $revenue
    }

    $last = $rows[9]
    $growth = $case.Growth
    $return = $case.Return
    if ($null -eq $return) { $return = $rate }
    if ($rate -le $growth -or [math]::Abs($last.RevenueGrowth-$growth) -gt [decimal]0.02) { throw 'Invalid terminal growth or year-ten transition.' }
    $terminalRevenue = $last.Revenue*(1+$growth)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalNopat = $terminalEbit*(1-$normalizedTax)
    $terminalInt = Get-OpeningInterest $last.Debt 11 $case.Refinance
    $terminalNi = ($terminalEbit-$terminalInt)*(1-$normalizedTax)
    $terminalInvestment = $growth/$return*$terminalNopat
    $terminalCapex = $last.Capex*(1+$growth)
    $terminalDa = $last.Da*(1+$growth)
    $terminalWcInvestment = ($last.WcAssets-$last.WcLiab)*$growth
    # Maintain the year-ten capex, D&A, and working-capital ratios. The residual
    # investment is the additional funded product and capacity required by g/R.
    $terminalOtherInvestment = $terminalInvestment-$terminalCapex+$terminalDa-$terminalWcInvestment
    $terminalBorrow = $leverage*$terminalInvestment
    if ($noNewBorrowing) { $terminalBorrow = [decimal]0 }
    $terminalCf = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCf/($rate-$growth)
    $equity = $pv + $terminalValue*$df + $excessAssets
    [PSCustomObject]@{
        Rows=$rows; Growth=$growth; Return=$return; Reinvest=$growth/$return;
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat;
        TerminalInterest=$terminalInt; TerminalNi=$terminalNi; TerminalInvestment=$terminalInvestment;
        TerminalBorrow=$terminalBorrow; TerminalCf=$terminalCf; TerminalValue=$terminalValue;
        TerminalCapex=$terminalCapex; TerminalDa=$terminalDa; TerminalWcInvestment=$terminalWcInvestment;
        TerminalOtherInvestment=$terminalOtherInvestment;
        PvTerminal=$terminalValue*$df; PvOwner=$pv; Equity=$equity;
        Unfloored=$equity/$shareCount; Value=[math]::Max([decimal]0,$equity/$shareCount)
    }
}

function Write-Series($rows, [string]$key, [decimal]$divisor) {
    $figures = foreach ($row in $rows) { '{0:F2}' -f ($row.$key/$divisor) }
    '| {0} | {1} |' -f $key, ($figures -join ' | ')
}

"Rate r=$discountRate from $treasury + $erp. L=$leverage. Shares=$shareCount. Excess=$excessAssets."
"September IC=$sepIC, September WC=$sepWc, September minimum cash=$minimumSepCash."
"FY26 estimates Sub=$fy26Sub Services=$fy26Services. Q4 CFO=$q4Cfo capex=$q4Capex normalized EBIT=$q4NormalEbit."
"October-November CFO=$stubCfo capex=$stubCapex NI=$stubNi, operating WC flow ex cash=$stubWcWithoutCash."
"November cash and marketables=$novLiquid, minimum=$minimumNovCash, private asset PV=$($strategicBook*$strategicRecovery)."
"November WC=$novWc PPE=$novPpe Intangibles=$novIntangibles Goodwill=$sepGoodwill OtherOpA=$sepOtherOpAssets OtherOpL=$sepOtherOpLiabilities Debt=$faceDebt OpEquity=$novOpEquity DeferredRev=$novDeferredRevenue."

$historyIC = @{}
foreach ($key in $historicalCapital.Keys) {
    $v = $historicalCapital[$key]
    $historyIC[$key] = $v[0]+$v[1]-($v[2]-$v[4]*$minimumCashRatio)-$v[3]
}
"Historical IC FY23=$($historyIC.FY23) FY24=$($historyIC.FY24) Sep25=$($historyIC.Sep25) FY25=$($historyIC.FY25) Sep26=$($historyIC.Sep26)."
"ROIC FY24={0:P2} FY25={1:P2} TTM={2:P2}" -f `
    ($histOperatingIncome[0]*(1-$normalizedTax)/(($historyIC.FY23+$historyIC.FY24)/2)), `
    ($histOperatingIncome[1]*(1-$normalizedTax)/(($historyIC.FY24+$historyIC.FY25)/2)), `
    ($histOperatingIncome[2]*(1-$normalizedTax)/(($historyIC.Sep25+$historyIC.Sep26)/2))
for ($j=0; $j -lt $histPretax.Count; $j++) {
    "Historical tax comparison {0}, GAAP={1:P2} cash/pretax={2:P2}" -f $j, ($histProvision[$j]/$histPretax[$j]), ($histCashTax[$j]/$histPretax[$j])
}

$weighted = [decimal]0
$probabilitySum = $distressProbability
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $base = Get-Case $case $discountRate
    $downRate = Get-Case $case ($discountRate-[decimal]0.01)
    $upRate = Get-Case $case ($discountRate+[decimal]0.01)
    $noBorrow = Get-Case $case $discountRate $true
    $preFade = Get-Case $case $discountRate $false $true
    $noCarry = Get-Case $case $discountRate $false $false $true
    $weighted += $case.Probability*$base.Value
    $probabilitySum += $case.Probability
    "`n$id base={0:F4} unfloored={1:F4} lower r={2:F4} higher r={3:F4} no new borrowing={4:F4} held P5={5:F4} no carry-in={6:F4}" -f `
        $base.Value,$base.Unfloored,$downRate.Value,$upRate.Value,$noBorrow.Value,$preFade.Value,$noCarry.Value
    "PV owner={0:F3} PV terminal={1:F3} equity={2:F3}; g={3:P2} R={4:P2} reinvest/NOPAT={5:P2}" -f `
        $base.PvOwner,$base.PvTerminal,$base.Equity,$base.Growth,$base.Return,$base.Reinvest
    "P11 revenue={0:F3} EBIT={1:F3} NOPAT={2:F3} interest={3:F3} NI={4:F3} netInv={5:F3} borrow={6:F3} FCFE={7:F3} TV={8:F3}" -f `
        $base.TerminalRevenue,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalInterest,$base.TerminalNi, `
        $base.TerminalInvestment,$base.TerminalBorrow,$base.TerminalCf,$base.TerminalValue
    "P11 capex={0:F3} DA={1:F3} WC growth={2:F3} required other investment={3:F3}; P10 net investment={4:F3}" -f `
        $base.TerminalCapex,$base.TerminalDa,$base.TerminalWcInvestment,$base.TerminalOtherInvestment,$base.Rows[9].NetInvestment
    "CY27 subscription={0:F3} CY27 services={1:F3}; Dec26 subscription={2:F3} services={3:F3}" -f `
        (($base.Rows[0].Sub-$q4Sub*$quarter)/$elevenMonths), (($base.Rows[0].Services-$q4Services*$quarter)/$elevenMonths), `
        ($q4Sub*$quarter),($q4Services*$quarter)
    "P5 margin={0:P2} capex={1:P2} DA={2:P2} WC={3:P2}; max gross debt/EBITDA={4:F2}; min EBIT/interest={5:F2}" -f `
        $base.Rows[4].Margin,($base.Rows[4].Capex/$base.Rows[4].Revenue),($base.Rows[4].Da/$base.Rows[4].Revenue), `
        (($base.Rows[4].WcAssets-$base.Rows[4].WcLiab)/$base.Rows[4].Revenue), `
        (($base.Rows|Measure-Object LeverageEbitda -Maximum).Maximum), (($base.Rows|Measure-Object CashInterestCover -Minimum).Minimum)
    foreach ($name in @('Sub','Services','Revenue','Gross','Sales','Rd','Ga','Sbc','AcqAmort','Ebit','Interest','Tax','CashTax','NI','Da','Capex','WcInvestment','OtherReinvestment','NetInvestment','Borrow','Owner','PV','WcAssets','WcLiab','Ppe','Intangibles','Goodwill','OtherAssets','OtherLiab','Debt','OpEquity','Assets','Liabs')) {
        Write-Series $base.Rows $name 1000
    }
    Write-Series $base.Rows 'Margin' ([decimal]0.01)
    Write-Series $base.Rows 'RevenueGrowth' ([decimal]0.01)
    if ($Full) {
        foreach ($name in @('LeaseDa','NewTech','MinimumCash','Ar','Commissions','Prepaid','Ap','Accrued','Deferred','OpenDebt','LeverageEbitda','CashInterestCover')) {
            $divisor = [decimal]1000
            if ($name -in @('LeverageEbitda','CashInterestCover')) { $divisor = [decimal]1 }
            Write-Series $base.Rows $name $divisor
        }
    }
}

$distressGrossAssets = $novLiquid*$distressRecoveryRates[0] + $sepAR*$distressRecoveryRates[1] + $novPpe*$distressRecoveryRates[2] + $novIntangibles*$distressRecoveryRates[3] + $strategicBook*$distressRecoveryRates[4]
$distressClaims = $faceDebt + $sepAP + $sepAccruals + $sepOtherOpLiabilities*$distressClaimFraction + $novDeferredRevenue*$distressDeferredFulfillmentFraction + $distressFees
$distressResidual = $distressGrossAssets - $distressClaims
$distressDf = [decimal]1
for ($i=0; $i -lt $distressYear; $i++) { $distressDf /= 1+$discountRate }
$distressValue = [math]::Max([decimal]0,$distressResidual*$distressDf/$shareCount)
$weighted += $distressProbability*$distressValue
if ($probabilitySum -ne 1) { throw 'Scenario probabilities do not sum to one.' }
"`nD assets={0:F3} claims={1:F3} shortfall={2:F3} unfloored per share={3:F4} floored={4:F4}." -f `
  $distressGrossAssets,$distressClaims,$distressResidual,($distressResidual*$distressDf/$shareCount),$distressValue
"Probability-weighted value = {0:F4}" -f $weighted
