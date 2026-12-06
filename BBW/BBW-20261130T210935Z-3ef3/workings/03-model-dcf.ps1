$ErrorActionPreference = 'Stop'

# USD millions except dates, per-share values and percentage-point arrays.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0441
$shares = [decimal]12.330489
$issuerShares = [decimal]12.319335
$taxRate = [decimal]0.24
$normalSbcRate = [decimal]0.0055
$debtInterestRate = [decimal]0.065
$minimumCash = [decimal]12
$quarterNovemberSalesShare = [decimal]0.30
$retailStoreMix = [decimal]0.90
$commercialPartnerMix = [decimal]0.75
$preFadeYear = 5
$shiftBps = [decimal]0.01
$recoveryYear = 3

# August 1, 2026 balance sheet and post-quarter disclosures.
$augCash = [decimal]13.601
$restrictedCash = [decimal]0.403
$augInventory = [decimal]81.130
$augReceivables = [decimal]16.383
$augPrepaids = [decimal]11.378
$augTradeLiab = [decimal]16.017 + [decimal]14.731 + [decimal]13.789 + [decimal]3.925
$augPpe = [decimal]79.058
$augNetOther = [decimal]7.180 + [decimal]5.208 - [decimal]1.131
$augRou = [decimal]119.760
$augLease = [decimal]125.511
$augBookEquity = [decimal]158.997
$augDebt = [decimal]0
$postQuarterBuybacks = [decimal]4.2
$dividendPerShare = [decimal]0.23
$severanceReserve = [decimal]0.501500 + [decimal]0.03172392

# Cash-flow signs, in order: inventory, receivables, prepaids and other,
# payables and accruals, gift cards and deposits, deferred revenue.
$priorHalfWc = @(-11.240,2.928,2.950,3.657,-1.513,-0.083)
$priorNineMonthWc = @(-12.882,0.817,0.903,4.014,-1.680,0.705)
$priorFullWc = @(-11.317,-5.433,3.340,8.021,-0.586,1.147)

# Guidance, interim results and the shared FY2026 forecast bridge.
$fy26Sales = @([decimal]469.250,[decimal]38.750,[decimal]4.500)
$fy26HalfSales = @([decimal]220.010,[decimal]19.034,[decimal]1.517)
$fy26Q3Sales = @([decimal]108.400,[decimal]8.500,[decimal]1.100)
$fy26HalfDa = [decimal]8.114
$fy26HalfCapex = [decimal]15.421
$fy26HalfEbit = [decimal]34.825
$fy26HalfPretax = [decimal]35.511
$tariffRecovery = [decimal]13.2
$fy26GuidancePretaxMid = [decimal]64
$fy26GuidanceDa = [decimal]17
$fy26GuidanceCapex = [decimal]25
$fy26Q3Ebit = [decimal]8.5
$fy26Q3Da = [decimal]4.15
$fy26Q3Capex = [decimal]4.50
$fy26H2ExcessInterest = [decimal]0.289
$fy26Q4Gross = @([decimal]0.552,[decimal]0.545,[decimal]0.29)
$fy26Q4Direct = @([decimal]0.299,[decimal]0.050,[decimal]0.065)

# Historical year-end book capital and operating income, FY22-FY25.
$historicalEquity = @(119.117,129.662,139.082,155.028)
$historicalCashInclRestricted = @(42.198,44.327,27.758,26.755)
$historicalEbit = @(65.400,66.280,66.426)
$historicalTax = @(13.524,15.356,15.024)
$historicalPretax = @(66.329,67.141,67.227)
$historicalCashTax = @(17.364,16.693,9.891)

# Driver arrays cover P1-P10. P1 applies its operating rates to FY27 then stubs it.
# GP and direct SG&A are % of the indicated sales. OH includes normalized SBC.
# Capex and DA are % of total revenue. Cash-cycle ratios are supplied below.
$cases = [ordered]@{
 A = @{
    Name='Workshop Core'; Probability=[decimal]0.50; G=[decimal]0.020; MoatReturn=[decimal]0.13
    Stores=@(1.5,1.5,1.5,1.4,1.3,1.2,1.0,0.8,0.6,0.5)
    Traffic=@(0.8,1.4,1.6,1.3,1.1,0.8,0.7,0.5,0.4,0.2)
    Ticket=@(1.8,1.8,1.8,1.7,1.7,1.6,1.6,1.6,1.6,1.5)
    Online=@(1,3,4,4,3,2,1.5,1,0.7,0.5)
    PartnerSites=@(5,5,5,4.5,4,3.5,3,2,1.5,1)
    PartnerPer=@(1,1.5,1.5,1.5,1.5,1.4,1.3,1.1,1,1)
    Packaged=@(0,4,5,4,3.5,3,2.5,2.5,2,2)
    FranchiseSites=@(8,7,6,5,4,3,2,2,1,1); FranchisePer=1
    RetailGp=@(54.5,55.1,55.6,55.9,56,55.9,55.8,55.7,55.6,55.5)
    RetailDirect=@(30.7,30.6,30.5,30.4,30.3,30.3,30.3,30.4,30.4,30.5)
    PartnerGp=55.5; PartnerDirect=4.5
    PackGp=48; PackDirect=7.5; FranchiseGp=29; FranchiseDirect=6
    OH=@(16.0,15.7,15.4,15.2,15.0,15.0,15.1,15.15,15.2,15.25)
    Capex=@(5.2,5.3,5.3,5.2,5.1,4.95,4.8,4.7,4.6,4.55)
    DA=@(3.32,3.36,3.42,3.48,3.53,3.55,3.56,3.55,3.52,3.50)
    Stock=@(16.6,16.6,16.4,16.3,16.2,16.1,16.0,15.9,15.8,15.8)
    ArPack=20; Other=0.07
 }
 B = @{
    Name='Partner Expansion'; Probability=[decimal]0.20; G=[decimal]0.025; MoatReturn=[decimal]0.13
    Stores=@(0.8,0.8,0.8,0.8,0.7,0.6,0.5,0.5,0.5,0.4)
    Traffic=@(0.3,0,0,0.1,0.2,0.3,0.2,0.2,0.1,0.1)
    Ticket=@(1.5,1.5,1.5,1.5,1.5,1.5,1.5,1.5,1.5,1.5)
    Online=@(1,2,2,2,2,1.8,1.5,1.2,1,0.8)
    PartnerSites=@(12,17,18,17,15,13,10,8,5,3)
    PartnerPer=@(2,2,2,2,2,2,2,2,2,2)
    Packaged=@(2,8,9,8,7,6,5,4,3,3)
    FranchiseSites=@(10,15,15,14,12,10,8,6,4,3); FranchisePer=1.5
    RetailGp=@(54.5,54.7,55.0,55.1,55.3,55.3,55.3,55.2,55.1,55.0)
    RetailDirect=@(30.8,30.8,30.8,30.8,30.8,30.9,31.0,31.0,31.0,31.0)
    PartnerGp=54; PartnerDirect=7
    PackGp=47; PackDirect=8; FranchiseGp=31; FranchiseDirect=9
    OH=@(16.2,16.0,15.8,15.5,15.2,15.0,14.9,14.8,14.75,14.75)
    Capex=@(5.0,5.0,4.85,4.7,4.55,4.5,4.44,4.42,4.44,4.45)
    DA=@(3.30,3.30,3.30,3.28,3.25,3.23,3.18,3.12,3.05,3.0)
    Stock=@(16.7,16.9,17,17,17,16.9,16.8,16.7,16.6,16.5)
    ArPack=23; Other=0.08
 }
 C = @{
    Name='Workshop Erosion'; Probability=[decimal]0.25; G=[decimal]0; MoatReturn=$null
    Stores=@(-1.5,-4,-6,-7,-6,-4,-3,-2,-1,-0.8)
    Traffic=@(-4,-4,-3,-2,-1,-0.5,0,0,0,0)
    Ticket=@(0.3,0.5,0.5,0.7,1,1,1,1,1,1)
    Online=@(-8,-7,-5,-3,-2,-1,0,0,0,0)
    PartnerSites=@(1,-1,-3,-4,-3,-2,-1,-1,0,0)
    PartnerPer=@(-3,-3,-2,-2,-1,-1,0,0,0,0)
    Packaged=@(-5,-3,-2,-1,0,0,0,0,0,0)
    FranchiseSites=@(2,0,-2,-3,-3,-2,-1,0,0,0); FranchisePer=-0.3
    RetailGp=@(53.6,51.5,50.5,50,50,50.2,50.5,50.7,50.7,50.7)
    RetailDirect=@(31.7,32.7,33.5,33.2,32.8,32.1,31.8,31.5,31.5,31.5)
    PartnerGp=51; PartnerDirect=7
    PackGp=43; PackDirect=9; FranchiseGp=25; FranchiseDirect=8
    OH=@(16.2,17,17.7,18,17.8,17.4,17.2,17,17,17)
    Capex=@(3.8,3.5,3.2,2.9,2.7,2.65,2.65,2.65,2.68,2.68)
    DA=@(3.4,3.5,3.5,3.4,3.3,3.15,3.0,2.9,2.8,2.7)
    Stock=@(17.0,17.6,17.4,17.0,16.6,16.3,16.1,16.0,16.0,16.0)
    ArPack=20; Other=0.02
 }
 D = @{
    Name='Wholesale Pivot'; Probability=[decimal]0.03; G=[decimal]0.020; MoatReturn=$null
    Stores=@(-2,-5,-8,-9,-9,-7,-5,-4,-3,-2.5)
    Traffic=@(-4,-4,-3,-2,-1,-0.5,0,0,0.1,0.2)
    Ticket=@(0.5,0.7,1,1,1,1,1,1,1.2,1.3)
    Online=@(-6,-4,-2,0,1,1,1,1,1,1)
    PartnerSites=@(1,0,-1,-2,-3,-2,-1,0,0,0)
    PartnerPer=@(-2,-2,-2,-1,-1,-1,0,0,0,0)
    Packaged=@(50,80,80,65,55,40,25,15,8,5)
    FranchiseSites=@(2,0,-1,-2,-2,-1,0,0,0,0); FranchisePer=0.3
    RetailGp=@(53.4,51.8,50.6,50.1,50.0,50.3,50.5,50.7,50.9,51.0)
    RetailDirect=@(31.7,32.5,33.0,33.0,32.6,32.1,31.8,31.5,31.4,31.3)
    PartnerGp=50; PartnerDirect=7
    PackGp=40; PackDirect=13; FranchiseGp=26; FranchiseDirect=8
    OH=@(16.8,17.8,18.7,19.0,18.8,18.4,17.8,17.3,16.9,16.7)
    Capex=@(4.8,4.6,4.4,4.25,4.0,3.8,3.7,3.6,3.55,3.54)
    DA=@(3.4,3.55,3.65,3.65,3.6,3.5,3.35,3.2,3.05,2.95)
    Stock=@(17.1,17.9,18.5,19.0,19.4,19.6,19.5,19.4,19.2,19.0)
    ArPack=26; Other=0.10
 }
}

# Trade working capital, applied on consistent November seasonality.
$retailAr = [decimal]0.014
$partnerAr = [decimal]0.19
$franchiseAr = [decimal]0.16
$prepaidsRate = [decimal]0.019
$tradePayablesRate = [decimal]0.037
$accrualRate = [decimal]0.038
$storedValueRate = [decimal]0.035

# Creditor-controlled case. Recovery amounts and haircut inputs are judgments.
$distressProbability = [decimal]0.02
$estateCash = [decimal]3
$estateInventoryBook = [decimal]55
$estateInventoryRate = [decimal]0.45
$estateReceivablesBook = [decimal]12
$estateReceivablesRate = [decimal]0.65
$estatePpeBook = [decimal]55
$estatePpeRate = [decimal]0.22
$estateIp = [decimal]12
$pledgeEligibleStock = [decimal]36
$pledgeEligibleCards = [decimal]2
$initialInventoryAdvance = [decimal]0.60
$cardAdvance = [decimal]0.90
$facilityLimit = [decimal]40
$locOutstanding = [decimal]0.5
$availabilityBuffer = [decimal]4
$lenderReserves = [decimal]1.9
$estatePriority = [decimal]11
$estateLandlordClaims = [decimal]18
$estateTradeClaims = [decimal]22

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $Period; $i++) {
        $factor *= [decimal]1 + $Rate
    }
    return $factor
}

if ([decimal]121 / (Get-DiscountFactor 0.10 2) -ne [decimal]100) {
    throw 'Known decimal discount calculation failed.'
}

function Get-Total($Values) {
    $total = [decimal]0
    foreach ($value in $Values) {
        $total += [decimal]$value
    }
    return $total
}

function Get-PeriodRates($Case, [int]$Index) {
    return @{
        RetailGp=[decimal]$Case.RetailGp[$Index]/100; RetailDirect=[decimal]$Case.RetailDirect[$Index]/100
        PartnerGp=[decimal]$Case.PartnerGp/100; PartnerDirect=[decimal]$Case.PartnerDirect/100
        PackGp=[decimal]$Case.PackGp/100; PackDirect=[decimal]$Case.PackDirect/100
        FranchiseGp=[decimal]$Case.FranchiseGp/100; FranchiseDirect=[decimal]$Case.FranchiseDirect/100
        OH=[decimal]$Case.OH[$Index]/100; Capex=[decimal]$Case.Capex[$Index]/100
        DA=[decimal]$Case.DA[$Index]/100; Stock=[decimal]$Case.Stock[$Index]/100
        ArPack=[decimal]$Case.ArPack/100; Other=[decimal]$Case.Other/100
    }
}

function Get-SalesStreams($SegmentSales) {
    return @{
        Stores=[decimal]$SegmentSales[0]*$retailStoreMix
        Online=[decimal]$SegmentSales[0]*([decimal]1-$retailStoreMix)
        Partner=[decimal]$SegmentSales[1]*$commercialPartnerMix
        Pack=[decimal]$SegmentSales[1]*([decimal]1-$commercialPartnerMix)
        Franchise=[decimal]$SegmentSales[2]
    }
}

function Get-NextSales($Prior, $Case, [int]$Index) {
    $ticket = [decimal]1 + [decimal]$Case.Ticket[$Index]/100
    return @{
        Stores=$Prior.Stores*([decimal]1+[decimal]$Case.Stores[$Index]/100)*([decimal]1+[decimal]$Case.Traffic[$Index]/100)*$ticket
        Online=$Prior.Online*([decimal]1+[decimal]$Case.Online[$Index]/100)*$ticket
        Partner=$Prior.Partner*([decimal]1+[decimal]$Case.PartnerSites[$Index]/100)*([decimal]1+[decimal]$Case.PartnerPer[$Index]/100)
        Pack=$Prior.Pack*([decimal]1+[decimal]$Case.Packaged[$Index]/100)
        Franchise=$Prior.Franchise*([decimal]1+[decimal]$Case.FranchiseSites[$Index]/100)*([decimal]1+[decimal]$Case.FranchisePer/100)
    }
}

function Get-Income($Sales, $Rates) {
    $retail = $Sales.Stores + $Sales.Online
    $commercial = $Sales.Partner + $Sales.Pack
    $revenue = $retail + $commercial + $Sales.Franchise
    $gp = $retail*$Rates.RetailGp + $Sales.Partner*$Rates.PartnerGp + $Sales.Pack*$Rates.PackGp + $Sales.Franchise*$Rates.FranchiseGp
    $direct = $retail*$Rates.RetailDirect + $Sales.Partner*$Rates.PartnerDirect + $Sales.Pack*$Rates.PackDirect + $Sales.Franchise*$Rates.FranchiseDirect
    $overhead = $revenue*$Rates.OH
    return @{
        Retail=$retail; Commercial=$commercial; Franchise=$Sales.Franchise; Revenue=$revenue
        GP=$gp; Direct=$direct; OH=$overhead; EBIT=$gp-$direct-$overhead
    }
}

$r = $treasury + $equityPremium
$fy26Total = Get-Total $fy26Sales
$fy26Q4Sales = @(
    for ($i=0; $i -lt 3; $i++) {
        $fy26Sales[$i] - $fy26HalfSales[$i] - $fy26Q3Sales[$i]
    }
)
$fy26Q4Total = Get-Total $fy26Q4Sales
# Remove the known separation charge from the assumed GAAP guidance midpoint.
# Its cash impact is reserved separately in the valuation-date bridge.
$fy26H2Ebit = $fy26GuidancePretaxMid - $fy26HalfPretax - $fy26H2ExcessInterest + $severanceReserve
$fy26Q4Ebit = $fy26H2Ebit - $fy26Q3Ebit
$fy26Q4Da = $fy26GuidanceDa - $fy26HalfDa - $fy26Q3Da
$fy26Q4Capex = $fy26GuidanceCapex - $fy26HalfCapex - $fy26Q3Capex
$fy26Q4Gp = [decimal]0
$fy26Q4DirectSga = [decimal]0
for ($i=0; $i -lt 3; $i++) {
    $fy26Q4Gp += $fy26Q4Sales[$i]*$fy26Q4Gross[$i]
    $fy26Q4DirectSga += $fy26Q4Sales[$i]*$fy26Q4Direct[$i]
}
$fy26Q4Overhead = $fy26Q4Gp - $fy26Q4DirectSga - $fy26Q4Ebit
$remainingSalesShare = [decimal]1 - $quarterNovemberSalesShare
$remainingDaysShare = [decimal](([datetime]'2027-01-30' - $valuationDate).Days) / [decimal]91
$fy27Elapsed = [decimal](([datetime]'2027-11-30' - [datetime]'2027-01-30').Days) / [decimal]364

$priorQ3Wc = (Get-Total $priorHalfWc) - (Get-Total $priorNineMonthWc)
$priorQ4Wc = (Get-Total $priorNineMonthWc) - (Get-Total $priorFullWc)
$preValWc = $priorQ3Wc + $quarterNovemberSalesShare*$priorQ4Wc
$preValEbit = $fy26Q3Ebit + $quarterNovemberSalesShare*$fy26Q4Ebit
$preValDa = $fy26Q3Da + ([decimal]1-$remainingDaysShare)*$fy26Q4Da
$preValCapex = $fy26Q3Capex + ([decimal]1-$remainingDaysShare)*$fy26Q4Capex
$preValNetCash = $preValEbit*([decimal]1-$taxRate) + $preValDa - $preValCapex - $preValWc
$singleDividend = $dividendPerShare*$issuerShares
$projectedCash = $augCash + $preValNetCash - $postQuarterBuybacks - $singleDividend
$cashAfterReserves = $projectedCash - $singleDividend - $severanceReserve
$excessCash = [Math]::Max([decimal]0, $cashAfterReserves-$minimumCash)
$initialCashShortfall = [Math]::Max([decimal]0, $minimumCash-$cashAfterReserves)
$augNoncashWc = $augInventory+$augReceivables+$augPrepaids-$augTradeLiab
$openingNoncashWc = $augNoncashWc+$preValWc
$openingPpe = $augPpe+$preValCapex-$preValDa
$netLeaseGap = $augLease - $augRou
$openingOpCapital = $minimumCash+$openingNoncashWc+$openingPpe+$augNetOther-$netLeaseGap
$augOpCapital = $augBookEquity+$augDebt-($augCash-$minimumCash)-$restrictedCash
$augAssetCheck = $minimumCash+$augNoncashWc+$augPpe+$augNetOther-$netLeaseGap
if ($augOpCapital -ne $augAssetCheck) { throw 'August balance sheet does not reconcile.' }
$debtShare = $augDebt/$augOpCapital
$baseStoreSales = $fy26Sales[0]*$retailStoreMix

function Get-Scenario($Case, [decimal]$Rate, [bool]$NoNewDebt, [bool]$FreezeRatios) {
    $startSales = Get-SalesStreams $fy26Sales
    $fullFy27 = Get-NextSales $startSales $Case 0
    $fy27Rates = Get-PeriodRates $Case 0
    $fullIncome = Get-Income $fullFy27 $fy27Rates
    $q4Streams = Get-SalesStreams $fy26Q4Sales
    $fy27Stub = @{}
    $periodSales = @{}
    foreach ($stream in $startSales.Keys) {
        $fy27Stub[$stream] = $fullFy27[$stream]*([decimal]1-$remainingSalesShare*$q4Streams[$stream]/$startSales[$stream])
        $periodSales[$stream] = $remainingSalesShare*$q4Streams[$stream]+$fy27Stub[$stream]
    }
    $stubIncome = Get-Income $fy27Stub $fy27Rates
    $prevRevenue = $fy26Total
    $prevCash = $minimumCash
    $prevNwc = $openingNoncashWc
    $prevPpe = $openingPpe
    $prevOther = $augNetOther
    $prevDebt = $augDebt
    $prevEquity = $openingOpCapital - $prevDebt
    $lev = $debtShare
    if ($NoNewDebt) { $lev = [decimal]0 }
    $pvTotal = [decimal]0
    $rows = @(for ($i=0; $i -lt 10; $i++) {
        $period = $i+1
        $rates = Get-PeriodRates $Case $i
        if ($period -eq 1) {
            $income = @{
                Retail=$periodSales.Stores+$periodSales.Online; Commercial=$periodSales.Partner+$periodSales.Pack
                Franchise=$periodSales.Franchise; Revenue=$stubIncome.Revenue+$remainingSalesShare*$fy26Q4Total
                GP=$stubIncome.GP+$remainingSalesShare*$fy26Q4Gp
                Direct=$stubIncome.Direct+$remainingSalesShare*$fy26Q4DirectSga
                OH=$stubIncome.OH+$remainingSalesShare*$fy26Q4Overhead
                EBIT=$stubIncome.EBIT+$remainingSalesShare*$fy26Q4Ebit
            }
            $capex = $fy26Q4Capex*$remainingDaysShare + $fullIncome.Revenue*$rates.Capex*$fy27Elapsed
            $da = $fy26Q4Da*$remainingDaysShare + $fullIncome.Revenue*$rates.DA*$fy27Elapsed
        } else {
            $periodSales = Get-NextSales $periodSales $Case $i
            $income = Get-Income $periodSales $rates
            $capex = $income.Revenue*$rates.Capex
            $da = $income.Revenue*$rates.DA
        }
        $revenue = $income.Revenue
        $cash = $minimumCash*$revenue/$fy26Total
        $inventory = $revenue*$rates.Stock
        $ar = $income.Retail*$retailAr+$periodSales.Partner*$partnerAr+$periodSales.Pack*$rates.ArPack+$income.Franchise*$franchiseAr
        $prepaids = $revenue*$prepaidsRate
        $tradeLiab = $revenue*($tradePayablesRate+$accrualRate+$storedValueRate)
        $nwc = $inventory+$ar+$prepaids-$tradeLiab
        if ($period -eq $preFadeYear) {
            $freezeMargin = $income.EBIT/$revenue
            $freezeCapex = $capex/$revenue
            $freezeDa = $da/$revenue
            $freezeNwc = $nwc/$revenue
        }
        if ($FreezeRatios -and $period -gt $preFadeYear) {
            $income.EBIT = $revenue*$freezeMargin
            $income.OH = $income.GP-$income.Direct-$income.EBIT
            $capex = $revenue*$freezeCapex
            $da = $revenue*$freezeDa
            $nwc = $revenue*$freezeNwc
        }
        $deltaWc = $nwc-$prevNwc+$cash-$prevCash
        $otherInvestment = $revenue*$rates.Other
        $ppe = $prevPpe+$capex-$da
        $other = $prevOther+$otherInvestment
        # Rent is embedded in gross profit. The operating ROU asset and liability
        # move together so the accrued rent gap does not create a cash-flow plug.
        $rou = $augRou*$periodSales.Stores/$baseStoreSales
        $lease = $rou+$netLeaseGap
        $netInvestment = $capex-$da+$deltaWc+$otherInvestment
        $netBorrowing = [Math]::Max(-$prevDebt,$lev*$netInvestment)
        $debt = $prevDebt+$netBorrowing
        $interest = $prevDebt*$debtInterestRate
        $pretax = $income.EBIT-$interest
        $tax = [Math]::Max([decimal]0,$pretax*$taxRate)
        $netIncome = $pretax-$tax
        $owners = $netIncome-$netInvestment+$netBorrowing
        $equity = $prevEquity+$netIncome-$owners
        $balanceAssets = $cash+$nwc+$ppe+$other+$rou
        $balanceFunding = $lease+$debt+$equity
        if ([Math]::Abs($balanceAssets-$balanceFunding) -gt [decimal]0.000001) {
            throw "Operating balance sheet does not reconcile for $($Case.Name), period $period."
        }
        if ($ppe -le 0) { throw "Negative equipment balance for $($Case.Name), period $period." }
        $factor = Get-DiscountFactor $Rate $period
        $pv = $owners/$factor
        $pvTotal += $pv

        [pscustomobject]@{
            Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Retail=$income.Retail; Commercial=$income.Commercial; Franchise=$income.Franchise
            Revenue=$revenue; Growth=$revenue/$prevRevenue-1
            Stores=$periodSales.Stores; Online=$periodSales.Online; Partner=$periodSales.Partner; Pack=$periodSales.Pack
            GP=$income.GP; Direct=$income.Direct; OH=$income.OH; SBC=$normalSbcRate*$revenue
            EBIT=$income.EBIT; Margin=$income.EBIT/$revenue; Interest=$interest; Tax=$tax; NI=$netIncome
            DA=$da; Capex=$capex; DeltaWc=$deltaWc; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            Owners=$owners; PV=$pv; Cash=$cash; Nwc=$nwc; PPE=$ppe; Other=$other; ROU=$rou; Lease=$lease; Debt=$debt
            Equity=$equity; NetAssets=$balanceAssets; Funding=$balanceFunding
        }
        $prevRevenue=$revenue; $prevCash=$cash; $prevNwc=$nwc; $prevPpe=$ppe
        $prevOther=$other; $prevDebt=$debt; $prevEquity=$equity
    })

    $last = $rows[-1]
    if ($Rate -le $Case.G -or [Math]::Abs($last.Growth-$Case.G) -gt [decimal]0.02) {
        throw "Terminal growth does not reconcile for $($Case.Name)."
    }
    $returnOnCapital = $Rate
    if ($null -ne $Case.MoatReturn) { $returnOnCapital = $Case.MoatReturn }
    $terminalEbit = $last.EBIT*([decimal]1+$Case.G)
    $terminalNopat = $terminalEbit*([decimal]1-$taxRate)
    $terminalPretax = $terminalEbit-$last.Debt*$debtInterestRate
    $terminalNi = $terminalPretax - [Math]::Max([decimal]0,$terminalPretax*$taxRate)
    $terminalNetInvestment = $Case.G/$returnOnCapital*$terminalNopat
    $terminalRevenue = $last.Revenue*([decimal]1+$Case.G)
    $terminalWc = ($last.Nwc+$last.Cash)*$Case.G
    $impliedCapexRatio = ($terminalNetInvestment-$terminalWc-
        $last.OtherInvestment*([decimal]1+$Case.G))/$terminalRevenue+$last.DA/$last.Revenue
    if ($Rate -eq $r -and -not $FreezeRatios -and
        [Math]::Abs($impliedCapexRatio-$last.Capex/$last.Revenue) -gt [decimal]0.0005) {
        throw "Terminal capex ratio does not converge for $($Case.Name)."
    }
    $terminalOwner = $terminalNi-$terminalNetInvestment+$lev*$terminalNetInvestment
    $terminalValue = $terminalOwner/($Rate-$Case.G)
    $pvTerminal = $terminalValue/(Get-DiscountFactor $Rate 10)
    $unfloored = ($pvTotal+$pvTerminal+$excessCash-$initialCashShortfall)/$shares
    return @{
        Rows=$rows; FY27=$fullIncome; FY27Stub=$stubIncome
        R=$returnOnCapital; Nopat11=$terminalNopat; NetInvestment11=$terminalNetInvestment; Owner11=$terminalOwner
        ImpliedCapex11=$impliedCapexRatio
        TV=$terminalValue; PVTV=$pvTerminal; PVAnnual=$pvTotal; Unfloored=$unfloored
        Floored=[Math]::Max([decimal]0,$unfloored)
    }
}

function Write-TableRow($Values) {
    $cells = foreach ($value in $Values) {
        if ($value -is [decimal]) { '{0:F2}' -f $value } else { $value }
    }
    Write-Output ($cells -join ' | ')
}

Write-Output "Constants: r=$r, shares=$shares, excess=$excessCash, L=$debtShare, August operating capital=$augOpCapital"
Write-Output "Cash bridge: prior Q3 WC=$priorQ3Wc, prior Q4 WC=$priorQ4Wc, pre-date EBIT=$preValEbit, D&A=$preValDa, capex=$preValCapex, change WC=$preValWc, net cash accrual=$preValNetCash"
Write-Output "Cash after buybacks and October dividend=$projectedCash, dividend each=$singleDividend, severance=$severanceReserve, usable cash=$cashAfterReserves, initial cash shortfall=$initialCashShortfall"
Write-Output "Opening: min cash=$minimumCash, core NWC=$openingNoncashWc, PPE=$openingPpe, net other=$augNetOther, ROU=$augRou, leases=$augLease, operating capital=$openingOpCapital"
Write-Output "FY26: Q4 sales=$($fy26Q4Sales -join '/'), Q4 GP=$fy26Q4Gp, direct=$fy26Q4DirectSga, overhead=$fy26Q4Overhead, Q4 EBIT=$fy26Q4Ebit, Q4 DA=$fy26Q4Da, Q4 capex=$fy26Q4Capex, full normalized EBIT=$($fy26HalfEbit-$tariffRecovery+$fy26H2Ebit)"
Write-Output "FY26 remaining Q4 day fraction=$remainingDaysShare, FY27 elapsed fraction=$fy27Elapsed"

$pastCapital = @(for ($i=0; $i -lt $historicalEquity.Count; $i++) {
    [decimal]$historicalEquity[$i] - [decimal]$historicalCashInclRestricted[$i] + $minimumCash
})
Write-Output 'History FY | opening capital | ending capital | NOPAT | ROIC % | cash tax / PBT %'
for ($i=0; $i -lt 3; $i++) {
    $pastNopat = [decimal]$historicalEbit[$i]*([decimal]1 - [decimal]$historicalTax[$i]/[decimal]$historicalPretax[$i])
    $pastRoc = $pastNopat/(($pastCapital[$i]+$pastCapital[$i+1])/[decimal]2)
    Write-TableRow @((2023+$i),$pastCapital[$i],$pastCapital[$i+1],$pastNopat,($pastRoc*100),([decimal]$historicalCashTax[$i]/[decimal]$historicalPretax[$i]*100))
}

$weighted = [decimal]0
$probSum = $distressProbability
foreach ($entry in $cases.GetEnumerator()) {
    $case = $entry.Value
    $base = Get-Scenario $case $r $false $false
    $minus = Get-Scenario $case ($r-$shiftBps) $false $false
    $plus = Get-Scenario $case ($r+$shiftBps) $false $false
    $noDebt = Get-Scenario $case $r $true $false
    $held = Get-Scenario $case $r $false $true
    $weighted += $case.Probability*$base.Floored
    $probSum += $case.Probability
    Write-Output "Outcome $($entry.Key) $($case.Name)"
    Write-TableRow @('FY27 full and stub sales, EBIT',$base.FY27.Revenue,$base.FY27Stub.Revenue,$base.FY27.EBIT,$base.FY27Stub.EBIT)
    Write-Output 'P | DTC | Commercial | Franchise | Sales | Growth % | Gross | Direct SGA | OH | EBIT | EBIT % | Tax | NI'
    foreach ($row in $base.Rows) {
        Write-TableRow @($row.Period,$row.Retail,$row.Commercial,$row.Franchise,$row.Revenue,($row.Growth*100),$row.GP,$row.Direct,$row.OH,$row.EBIT,($row.Margin*100),$row.Tax,$row.NI)
    }
    Write-Output 'P | Stores | Online | Partner | Packaged | D&A | Capex | dWC | dOther | dDebt | Owners | PV'
    foreach ($row in $base.Rows) {
        Write-TableRow @($row.Period,$row.Stores,$row.Online,$row.Partner,$row.Pack,$row.DA,$row.Capex,$row.DeltaWc,$row.OtherInvestment,$row.NetBorrowing,$row.Owners,$row.PV)
    }
    Write-Output 'P | Op cash | Noncash WC | PPE | Other | ROU | Lease | Debt | Equity | Assets | Funding'
    foreach ($row in $base.Rows) {
        Write-TableRow @($row.Period,$row.Cash,$row.Nwc,$row.PPE,$row.Other,$row.ROU,$row.Lease,$row.Debt,$row.Equity,$row.NetAssets,$row.Funding)
    }
    Write-Output 'g % | R % | Reinvest % | NOPAT11 | Net inv11 | Owner11 | TV | PV TV | PV annual | Unfloored | Base | Minus | Plus | No debt | Pre-fade | Implied capex11 %'
    Write-TableRow @(($case.G*100),($base.R*100),($case.G/$base.R*100),$base.Nopat11,$base.NetInvestment11,$base.Owner11,$base.TV,$base.PVTV,$base.PVAnnual,$base.Unfloored,$base.Floored,$minus.Floored,$plus.Floored,$noDebt.Floored,$held.Floored,($base.ImpliedCapex11*100))
}

$advance = $pledgeEligibleStock*$initialInventoryAdvance+$pledgeEligibleCards*$cardAdvance
$distressDebt = [Math]::Max([decimal]0,[Math]::Min($advance,$facilityLimit)-$locOutstanding-$availabilityBuffer-$lenderReserves)
$estateInventory = $estateInventoryBook*$estateInventoryRate
$estateReceivables = $estateReceivablesBook*$estateReceivablesRate
$estatePpe = $estatePpeBook*$estatePpeRate
$estateAssets = $estateCash+$estateInventory+$estateReceivables+$estatePpe+$estateIp
$estateClaims = $distressDebt+$estatePriority+$estateLandlordClaims+$estateTradeClaims
$estateResidual = $estateAssets-$estateClaims
$distressUnfloored = $estateResidual/(Get-DiscountFactor $r $recoveryYear)/$shares
$distressFloor = [Math]::Max([decimal]0,$distressUnfloored)
$distressMinus = $estateResidual/(Get-DiscountFactor ($r-$shiftBps) $recoveryYear)/$shares
$distressPlus = $estateResidual/(Get-DiscountFactor ($r+$shiftBps) $recoveryYear)/$shares
# Keep the estate and timing fixed. Replace the revolver draw with owners'
# cash one year before recovery and remove the same amount of senior claims.
$distressNoBorrow = (($estateResidual+$distressDebt)/(Get-DiscountFactor $r $recoveryYear) -
    $distressDebt/(Get-DiscountFactor $r ($recoveryYear-1)))/$shares
$weighted += $distressProbability*$distressFloor
if ($probSum -ne [decimal]1) { throw 'Probability weights do not sum to one.' }
Write-TableRow @('Estate cash / inventory / AR / PPE / IP / assets / debt / priority / leases / trade / claims / residual / unfloored / floored',$estateCash,$estateInventory,$estateReceivables,$estatePpe,$estateIp,$estateAssets,$distressDebt,$estatePriority,$estateLandlordClaims,$estateTradeClaims,$estateClaims,$estateResidual,$distressUnfloored,$distressFloor)
Write-TableRow @('Estate unfloored sensitivities (minus / plus / no debt)',$distressMinus,$distressPlus,$distressNoBorrow)
Write-Output "Probability-weighted value per share: $('{0:F2}' -f $weighted)"
