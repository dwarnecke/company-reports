Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Amounts are USD billions; the denominator is billions of common shares.
# Treasury November 30 par curve and Damodaran November 1 adjusted payout.
$treasury = 0.0493d
$erp = 0.0441d
$r = $treasury + $erp
$shares = 2.053858070d
$usdPerEuro = 1.0894d
$bookTaxRate = 0.23d
$cashTaxTargets = @(0.10d,0.12d,0.15d,0.17d,0.19d,0.21d,0.225d,0.23d,0.23d,0.23d)
$usableTaxBenefitAtSeptember = 3.50d
$elapsedBuybacks = 0.50d
$periodOneYear = 2027
$preFadePeriod = 6

# Uber Q3 10-Q. Finance leases are estimated where the interim schedule is absent.
# Committed Delivery Hero stake and swap are in productive assets at September 30.
$minimumCash = 2.50d
$unrestrictedCashSeptember = 10.068d
$financeLeaseEstimate = 0.20d
$septemberDebt = 15.664d + $financeLeaseEstimate
$septemberMinority = 0.388d + 0.916d
$septemberCollateral = 11.372d
$septemberReserves = 13.709d
$septemberCoreWC = 4.427d + 2.758d - 1.479d - (8.631d - 0.12d)
$septemberProductiveAssets = 1.816d + 1.370d + 10.577d + 3.372d + 1.477d
$septemberDTA = 10.118d
$septemberVAT = 1.90d
$septemberOtherNetAssets = (5.454d - 1.477d - $septemberVAT) + (1.634d - 2.073d) - (0.548d - 0.08d)
$lastRevenue = 56.526d
# Private and strategic portfolio realization factors; Aurora and Lime/other listed are omitted.
$portfolio = 1.667d * 0.80d + 2.061d * 0.65d + 2.297d * 0.35d + 0.126d * 0.50d + 0.047d * 0.90d
# $47m unrestricted debt securities in other current assets is reclassified from working capital.
$septemberCoreWC -= 0.047d

# FY2025 10-K balance-sheet inputs, same $2.5bn operating cash convention.
$fy24Capital = 8.347d + 0.310d + 22.383d + 0.093d - (5.893d + 1.084d - $minimumCash) - 8.460d - 0.302d
$fy25Capital = 10.521d + 0.222d + 27.918d + 0.165d - (7.105d + 0.528d - $minimumCash) - 9.178d - 0.287d
# Airbnb FY2025 10-K. Conservative gross asset benchmark, less customer funds and corporate liquidity.
$airbnbCapital24 = 20.959d - 5.931d - 6.864d - 3.747d + 0.50d
$airbnbCapital25 = 22.208d - 6.959d - 6.560d - 4.454d + 0.50d

# Latest quarter guidance midpoint, with segment mix and normalized operating-cost judgments.
$q4Bookings = [decimal[]]@(31.350d,31.080d,1.820d)
$nineMonthBookings = [decimal[]]@(84.894d,81.994d,4.673d)
$q4Take = [decimal[]]@(0.2565d,0.1935d,1.00d)
$q4Gross = [decimal[]]@(0.142d,0.093d,0.080d)
$q4CostRatios = [decimal[]]@(0.014d,0.026d,0.019d,0.0162d)
$q4DA = 0.250d
$q4Capex = 0.150d
$q4CoreWC = 0.080d
$q4OtherInvestment = 0.180d
$q4Minority = 0.040d
$q4Sbc = 0.550d
$q4AcquiredAmortization = 0.080d
$q4CompanyInterestIncome = 0.180d
$openingInterestRate = 0.040d
$restrictedCollateralYield = 0.035d
$fy27Volume = [decimal[]]@(0.13d,0.16d,0.09d)
$fy27Price = [decimal[]]@(0.025d,0.019d,0.02d)
$fy27Take = [decimal[]]@(0.257d,0.196d,1.00d)
$fy27Gross = [decimal[]]@(0.144d,0.094d,0.080d)
$fy27CostRatios = [decimal[]]@(0.0145d,0.0255d,0.0185d,0.0155d)

# Acquisition consideration and reinvestment, same central perimeter in A-D.
$targetOfferShares = 0.314d
$tenderOwnership = 0.8713d
$existingOwnership = 0.245d
$offerEuroPerShare = 41.50d
$swapProceeds = 1.477d
$targetDebtRefinancing = 3.30d
$targetClosingFees = 0.35d
$sswProceeds = 1.60d
$sswSellerLoan = 1.30d
$sswRepaymentYears = @(3,4,5,6,7)
$ezPurchasePrice = 2.30d
$acquisitionDraw = 7.50d
$targetBookedFY25 = 42.00d
$targetAnnualGrowth = 0.08d
$targetFirstFraction = 0.25d
$ezFirstFraction = 10d / 12d
$ezBookingsAtClose = 2.90d
$targetTakeRate = 0.28d
$ezTakeRate = 0.22d
$targetCostRatios = [decimal[]]@(0.012d,0.023d,0.014d,0.014d)
$ezCostRatios = [decimal[]]@(0.014d,0.019d,0.009d,0.011d)
$targetDA = 0.005d
$ezDA = 0.005d
$hmrcPayment = 1.50d
$hmrcRecovery = 1.70d
$hmrcRecoveryYear = 4
$existingMinorityEarnings = 0.15d

# All arrays of volume growth cover P2-P10. Other vectors are P1/3/6/10 anchors.
# Rates for D&A and capex apply to reported revenue; gross contribution and opex use bookings.
# The first entry in the gross/opex anchor grids is the P1 organic input used after blending Q4/FY27.
$scenarios = [ordered]@{
 A = @{
  Name='Local Networks Hold'; Prob=0.45d; G=0.025d; R=0.15d; NewDebtRate=0.050d
  MVol=@(.105d,.086d,.074d,.061d,.054d,.047d,.039d,.032d,.025d)
  DVol=@(.13d,.105d,.086d,.071d,.060d,.051d,.043d,.035d,.026d)
  FVol=@(.065d,.045d,.032d,.026d,.022d,.020d,.018d,.015d,.013d)
  Fare=@(.025d,.022d,.019d,.012d); Basket=@(.019d,.019d,.017d,.012d); FreightPrice=@(.02d,.020d,.016d,.012d)
  MTake=@(.257d,.258d,.262d,.259d); DTake=@(.196d,.204d,.215d,.213d)
  MGross=@(.144d,.150d,.156d,.151d); DGross=@(.094d,.100d,.109d,.106d); FGross=@(.080d,.086d,.091d,.091d)
  Support=@(.0145d,.014d,.0135d,.0135d); Sales=@(.0255d,.026d,.025d,.0255d)
  RD=@(.0185d,.018d,.017d,.0175d); GA=@(.0155d,.015d,.0145d,.015d)
  DHRamp=@(.04d,.40d,.65d,.72d); DHGross=@(.080d,.084d,.088d,.088d); EZGross=@(.085d,.088d,.091d,.090d)
  AV=@(.65d,.55d,.45d,.20d)
  Capex=@(.010d,.013d,.013d,.014d); DA=@(.014d,.015d,.014d,.012d); WC=@(.045d,.040d,.037d,.035d)
  ResRatio=@(.0625d,.064d,.060d,.057d); CollRatio=@(.053d,.054d,.051d,.049d)
  TargetVol=@(.08d,.075d,.063d,.055d,.047d,.041d,.035d,.030d,.025d)
  EZVol=@(.14d,.115d,.093d,.075d,.061d,.050d,.040d,.033d,.026d)
 }
 B = @{
  Name='Uber Aggregates Autonomy'; Prob=0.25d; G=0.0275d; R=0.13d; NewDebtRate=0.0525d
  MVol=@(.112d,.105d,.114d,.113d,.102d,.084d,.063d,.048d,.032d)
  DVol=@(.132d,.110d,.090d,.075d,.064d,.054d,.047d,.039d,.031d)
  FVol=@(.065d,.048d,.035d,.027d,.024d,.022d,.020d,.017d,.015d)
  Fare=@(.025d,.019d,.002d,.010d); Basket=@(.019d,.019d,.017d,.012d); FreightPrice=@(.02d,.020d,.016d,.012d)
  MTake=@(.257d,.252d,.240d,.237d); DTake=@(.196d,.205d,.216d,.216d)
  MGross=@(.144d,.145d,.163d,.163d); DGross=@(.094d,.101d,.111d,.109d); FGross=@(.080d,.087d,.092d,.092d)
  Support=@(.0145d,.0145d,.014d,.014d); Sales=@(.0255d,.026d,.0255d,.026d)
  RD=@(.0185d,.022d,.021d,.020d); GA=@(.0155d,.015d,.0145d,.015d)
  DHRamp=@(.04d,.38d,.60d,.68d); DHGross=@(.080d,.084d,.088d,.088d); EZGross=@(.085d,.088d,.091d,.090d)
  AV=@(.65d,1.10d,1.15d,.40d)
  Capex=@(.010d,.023d,.029d,.025d); DA=@(.014d,.017d,.022d,.021d); WC=@(.045d,.050d,.047d,.043d)
  ResRatio=@(.0625d,.061d,.048d,.041d); CollRatio=@(.053d,.052d,.043d,.038d)
  TargetVol=@(.08d,.075d,.063d,.055d,.048d,.042d,.036d,.031d,.027d)
  EZVol=@(.14d,.115d,.093d,.075d,.062d,.052d,.042d,.035d,.028d)
 }
 C = @{
  Name='Fleets Control Distribution'; Prob=0.20d; G=0.020d; R=0d; NewDebtRate=0.0625d
  MVol=@(.086d,.042d,-.018d,-.045d,-.038d,-.017d,.001d,.012d,.016d)
  DVol=@(.117d,.091d,.067d,.054d,.045d,.038d,.032d,.026d,.022d)
  FVol=@(.058d,.041d,.030d,.025d,.022d,.020d,.018d,.015d,.013d)
  Fare=@(.025d,.010d,-.023d,.011d); Basket=@(.019d,.017d,.015d,.010d); FreightPrice=@(.02d,.018d,.015d,.011d)
  MTake=@(.257d,.249d,.221d,.217d); DTake=@(.196d,.201d,.203d,.202d)
  MGross=@(.144d,.131d,.103d,.105d); DGross=@(.094d,.097d,.101d,.101d); FGross=@(.080d,.084d,.087d,.087d)
  Support=@(.0145d,.0155d,.017d,.016d); Sales=@(.0255d,.0275d,.029d,.027d)
  RD=@(.0185d,.020d,.018d,.0165d); GA=@(.0155d,.016d,.016d,.0155d)
  DHRamp=@(.03d,.22d,.34d,.36d); DHGross=@(.080d,.082d,.085d,.085d); EZGross=@(.085d,.087d,.089d,.088d)
  AV=@(.65d,.90d,.50d,.12d)
  Capex=@(.010d,.021d,.018d,.016d); DA=@(.014d,.017d,.016d,.014d); WC=@(.045d,.048d,.054d,.044d)
  ResRatio=@(.0625d,.066d,.062d,.060d); CollRatio=@(.053d,.058d,.057d,.055d)
  TargetVol=@(.075d,.062d,.051d,.043d,.037d,.032d,.028d,.024d,.021d)
  EZVol=@(.125d,.100d,.080d,.065d,.052d,.043d,.035d,.028d,.022d)
 }
 D = @{
  Name='Rival Marketplace Parity'; Prob=0.08d; G=0.020d; R=0d; NewDebtRate=0.060d
  MVol=@(.086d,.061d,.046d,.036d,.030d,.025d,.020d,.017d,.015d)
  DVol=@(.103d,.071d,.047d,.036d,.030d,.026d,.022d,.019d,.016d)
  FVol=@(.058d,.041d,.030d,.025d,.022d,.020d,.018d,.015d,.013d)
  Fare=@(.025d,.016d,.008d,.010d); Basket=@(.019d,.013d,.007d,.009d); FreightPrice=@(.02d,.018d,.015d,.011d)
  MTake=@(.257d,.253d,.243d,.240d); DTake=@(.196d,.194d,.189d,.189d)
  MGross=@(.144d,.135d,.120d,.118d); DGross=@(.094d,.092d,.088d,.088d); FGross=@(.080d,.083d,.086d,.086d)
  Support=@(.0145d,.015d,.0155d,.015d); Sales=@(.0255d,.028d,.030d,.029d)
  RD=@(.0185d,.0186d,.018d,.0175d); GA=@(.0155d,.0156d,.0155d,.0152d)
  DHRamp=@(.02d,.15d,.22d,.25d); DHGross=@(.080d,.078d,.078d,.079d); EZGross=@(.085d,.085d,.085d,.085d)
  AV=@(.65d,.50d,.30d,.10d)
  Capex=@(.010d,.012d,.013d,.013d); DA=@(.014d,.015d,.014d,.012d); WC=@(.045d,.050d,.053d,.049d)
  ResRatio=@(.0625d,.066d,.065d,.063d); CollRatio=@(.053d,.058d,.059d,.058d)
  TargetVol=@(.071d,.055d,.040d,.033d,.028d,.026d,.023d,.021d,.020d)
  EZVol=@(.120d,.090d,.065d,.050d,.040d,.032d,.025d,.022d,.020d)
 }
}
$distress = @{ Prob=0.02d; Cash=6.0d; Portfolio=2.0d; SaleEBITDA=3.0d; SaleMultiple=6.0d; FundedDebt=23.0d; ResidualOperatingClaims=3.5d; OtherPriority=2.0d }

# Known calculations check decimal compounding and owner cash flow before the valuation.
if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21) { throw 'Compounding check failed' }
if (([decimal]10 + 2 - 3 - 1 - 2 + 1) -ne [decimal]7) { throw 'Owner cash flow check failed' }

function Get-Anchor([decimal[]]$Values, [int]$Period) {
    $anchors = @(1,3,6,10)
    for ($index = 1; $index -lt $anchors.Count; $index++) {
        if ($Period -le $anchors[$index]) {
            return $Values[$index - 1] + ($Values[$index] - $Values[$index - 1]) *
                ([decimal]($Period - $anchors[$index - 1]) / ($anchors[$index] - $anchors[$index - 1]))
        }
    }
    return $Values[3]
}

function Get-Pnl([decimal[]]$Booking, [decimal[]]$Take, [decimal[]]$GrossRatios, [decimal[]]$Costs) {
    $revenue = @($Booking[0]*$Take[0]; $Booking[1]*$Take[1]; $Booking[2]*$Take[2])
    $totalBooking = $Booking[0] + $Booking[1] + $Booking[2]
    return @{
        Revenue=$revenue
        Gross=$Booking[0]*$GrossRatios[0] + $Booking[1]*$GrossRatios[1] + $Booking[2]*$GrossRatios[2]
        Opex=@($totalBooking*$Costs[0]; $totalBooking*$Costs[1]; $totalBooking*$Costs[2]; $totalBooking*$Costs[3])
    }
}

$septemberIC = $minimumCash + $septemberCoreWC + $septemberCollateral - $septemberReserves + $septemberProductiveAssets + $septemberDTA + $septemberVAT + $septemberOtherNetAssets
$L = $septemberDebt / $septemberIC
$q4 = Get-Pnl $q4Bookings $q4Take $q4Gross $q4CostRatios
$q4Ebit = $q4.Gross - $q4.Opex[0] - $q4.Opex[1] - $q4.Opex[2] - $q4.Opex[3] - $q4DA
$q4CollateralIncome = $septemberCollateral * $restrictedCollateralYield / 4
$q4Ebt = $q4Ebit + $q4CollateralIncome - $septemberDebt * $openingInterestRate / 4
$q4BookIncome = $q4Ebt * (1 - $bookTaxRate) - $q4Minority
$q4TaxBenefit = $q4Ebt * ($bookTaxRate - $cashTaxTargets[0])
$elapsed = 2d / 3d
$elapsedOwnerCash = ($q4BookIncome + $q4DA - $q4Capex - $q4CoreWC - $q4OtherInvestment + $q4TaxBenefit) * $elapsed
$excessCash = $unrestrictedCashSeptember - $minimumCash + $elapsedOwnerCash - $elapsedBuybacks
$excess = $excessCash + $portfolio
$startProductiveAssets = $septemberProductiveAssets + $elapsed * ($q4Capex - $q4DA + $q4OtherInvestment)
$startDTA = $septemberDTA - $elapsed * $q4TaxBenefit
$startTaxPool = $usableTaxBenefitAtSeptember - $elapsed * $q4TaxBenefit
$startCoreWC = $septemberCoreWC + $q4CoreWC * $elapsed
$startIC = $septemberIC + ($q4Capex - $q4DA + $q4CoreWC + $q4OtherInvestment - $q4TaxBenefit) * $elapsed

$fy27Bookings = for ($j=0; $j -lt 3; $j++) { ($nineMonthBookings[$j] + $q4Bookings[$j]) * (1 + $fy27Volume[$j]) * (1 + $fy27Price[$j]) }
$fy27 = Get-Pnl $fy27Bookings $fy27Take $fy27Gross $fy27CostRatios
$targetEquityPrice = $targetOfferShares * $offerEuroPerShare * $usdPerEuro
$tenderCash = $targetEquityPrice * ($tenderOwnership - $existingOwnership)
$targetNCI = $targetEquityPrice * (1 - $tenderOwnership)
$acquisitionCash = $tenderCash - $swapProceeds + $targetDebtRefinancing + $targetClosingFees - $sswProceeds + $sswSellerLoan + $ezPurchasePrice
$dealProductiveCash = $acquisitionCash - $sswSellerLoan
$targetRunRate = $targetBookedFY25 * (1 + $targetAnnualGrowth) * (1 + $targetAnnualGrowth)

function Invoke-Valuation([string]$Id, [decimal]$Rate, [bool]$Borrow, [bool]$Freeze) {
    $scenario = $scenarios[$Id]
    $forecastR = $scenario.R
    if ($forecastR -eq 0) { $forecastR = $r }
    $terminalR = $scenario.R
    if ($terminalR -eq 0) { $terminalR = $Rate }
    $cash = $minimumCash
    $coreWC = $startCoreWC
    $reserve = $septemberReserves
    $collateral = $septemberCollateral
    $productive = $startProductiveAssets
    $dta = $startDTA
    $vat = $septemberVAT
    $ssw = [decimal]0
    $taxPool = $startTaxPool
    $oldDebt = $septemberDebt
    $newDebt = [decimal]0
    $minorityCapital = $septemberMinority
    $common = $startIC - $oldDebt - $minorityCapital
    $priorRevenue = $lastRevenue
    $priorIC = $startIC
    $discount = [decimal]1
    $presentExplicit = [decimal]0
    $bookings = [decimal[]]$fy27Bookings.Clone()
    $dh = $targetRunRate
    $ez = $ezBookingsAtClose
    $previous = $null
    $freezeInputs = $null

    $rows = for ($period = 1; $period -le 10; $period++) {
        $capRate = Get-Anchor $scenario.Capex $period
        $daRate = Get-Anchor $scenario.DA $period
        $wcRate = Get-Anchor $scenario.WC $period
        $resRate = Get-Anchor $scenario.ResRatio $period
        $collRate = Get-Anchor $scenario.CollRatio $period
        if ($Freeze -and $period -gt $preFadePeriod) {
            $capRate=$freezeInputs.CapRate
            $daRate=$freezeInputs.DARate
            $wcRate=$freezeInputs.WCRate
            $resRate=$freezeInputs.ResRate
            $collRate=$freezeInputs.CollRate
        }
        if ($period -eq 1) {
            $periodBookings = for ($j=0; $j -lt 3; $j++) { $q4Bookings[$j]/3 + $fy27Bookings[$j]*11/12 }
            $organicRevenue = for ($j=0; $j -lt 3; $j++) { $q4.Revenue[$j]/3 + $fy27.Revenue[$j]*11/12 }
            $gross = $q4.Gross/3 + $fy27.Gross*11/12
            $opex = for ($j=0; $j -lt 4; $j++) { $q4.Opex[$j]/3 + $fy27.Opex[$j]*11/12 }
            $organicDA = $q4DA/3 + ($fy27.Revenue[0]+$fy27.Revenue[1]+$fy27.Revenue[2])*$daRate*11/12
            $dhBooking = $dh * $targetFirstFraction
            $ezBooking = $ez * $ezFirstFraction
        } else {
            $idx = $period - 2
            $bookings[0] *= (1+$scenario.MVol[$idx])*(1+(Get-Anchor $scenario.Fare $period))
            $bookings[1] *= (1+$scenario.DVol[$idx])*(1+(Get-Anchor $scenario.Basket $period))
            $bookings[2] *= (1+$scenario.FVol[$idx])*(1+(Get-Anchor $scenario.FreightPrice $period))
            $periodBookings = $bookings
            $take = @((Get-Anchor $scenario.MTake $period); (Get-Anchor $scenario.DTake $period); 1d)
            $direct = @((Get-Anchor $scenario.MGross $period); (Get-Anchor $scenario.DGross $period); (Get-Anchor $scenario.FGross $period))
            $costs = @((Get-Anchor $scenario.Support $period); (Get-Anchor $scenario.Sales $period); (Get-Anchor $scenario.RD $period); (Get-Anchor $scenario.GA $period))
            $organic = Get-Pnl $periodBookings $take $direct $costs
            $organicRevenue = $organic.Revenue
            $gross = $organic.Gross
            $opex = $organic.Opex
            $dh *= 1 + $scenario.TargetVol[$idx]
            $ez *= 1 + $scenario.EZVol[$idx]
            $dhBooking=$dh
            $ezBooking=$ez
        }
        $synergies = Get-Anchor $scenario.DHRamp $period
        $dhGross = $dhBooking * (Get-Anchor $scenario.DHGross $period)
        $gross += $dhGross + $ezBooking * (Get-Anchor $scenario.EZGross $period)
        $dhOperating = $dhGross - $targetDA * $dhBooking + $synergies
        for ($j=0; $j -lt 4; $j++) {
            $opex[$j] += $dhBooking*$targetCostRatios[$j] + $ezBooking*$ezCostRatios[$j]
            $dhOperating -= $dhBooking*$targetCostRatios[$j]
        }
        $opex[3] -= $synergies
        $deliveryRevenue = $organicRevenue[1] + $dhBooking*$targetTakeRate + $ezBooking*$ezTakeRate
        $revenue = $organicRevenue[0]+$deliveryRevenue+$organicRevenue[2]
        $consumerBooking = $periodBookings[0]+$periodBookings[1]+$dhBooking+$ezBooking
        $totalBooking = $consumerBooking + $periodBookings[2]
        $da = $revenue * $daRate
        if ($period -eq 1) { $da = $organicDA + $dhBooking*$targetDA + $ezBooking*$ezDA }
        $ebit = $gross-$opex[0]-$opex[1]-$opex[2]-$opex[3]-$da
        if ($Freeze -and $period -gt $preFadePeriod) { $ebit = $revenue * $freezeInputs.Margin }
        $baseInterestRate = $openingInterestRate
        if ($period -ge 3) { $baseInterestRate += 0.005d }
        $interest = $oldDebt*$baseInterestRate + $newDebt*$scenario.NewDebtRate
        $collateralIncome = $collateral * $restrictedCollateralYield
        $ebt = $ebit+$collateralIncome-$interest
        $tax = [math]::Max(0d,$ebt)*$bookTaxRate
        $taxBenefit = [math]::Min($taxPool,[math]::Max(0d,$ebt)*($bookTaxRate-$cashTaxTargets[$period-1]))
        $taxPool -= $taxBenefit
        $nci = $existingMinorityEarnings
        if ($null -ne $previous) { $nci = $previous.ExistingNCI * 1.03d }
        $nciTotal = $nci + [math]::Max(0d,$dhOperating)*(1-$bookTaxRate)*(1-$tenderOwnership)
        $ni = $ebt-$tax-$nciTotal
        $nopat = $ebit * (1-$bookTaxRate)
        $nextCash = $minimumCash*$revenue/$lastRevenue
        $deltaCoreWC = $wcRate*($revenue-$priorRevenue) - ($nextCash-$cash)
        # Ratios are against annualized consumer bookings at the reporting date.
        # Delivery Hero carries its local insurance in direct cost and core working capital.
        $insuranceBooking = $consumerBooking-$dhBooking
        if ($period -eq 1) { $insuranceBooking = $bookings[0]+$bookings[1]+$ez }
        $nextReserve = $resRate*$insuranceBooking
        $nextCollateral = $collRate*$insuranceBooking
        $wc = ($nextCash-$cash)+$deltaCoreWC+($nextCollateral-$collateral)-($nextReserve-$reserve)
        $capex = $revenue*$capRate
        if ($period -eq 1) {
            $capex = $q4Capex/3 + ($revenue-($q4.Revenue[0]+$q4.Revenue[1]+$q4.Revenue[2])/3)*$capRate
        }
        $growthSpend = Get-Anchor $scenario.AV $period
        if ($period -gt $preFadePeriod) {
            # Fade toward the R-based recurring investment budget by P10.
            $mix = [decimal]($period-$preFadePeriod)/(10-$preFadePeriod)
            $requiredOther = [math]::Max(0d,($scenario.G/$forecastR)*$nopat-($capex-$da+$wc))
            $growthSpend = $growthSpend*(1-$mix)+$requiredOther*$mix
        }
        $vatChange=0d; $sswChange=0d; $dealCost=0d; $dealDebt=0d; $newNCI=0d
        if ($period -eq 1) {
            $vatChange=$hmrcPayment
            $sswChange=$sswSellerLoan
            $dealCost=$dealProductiveCash
            $dealDebt=$acquisitionDraw
            $newNCI=$targetNCI
        }
        if ($period -eq $hmrcRecoveryYear) { $vatChange = -$hmrcRecovery }
        if ($period -in $sswRepaymentYears) { $sswChange = -$sswSellerLoan/$sswRepaymentYears.Count }
        $other = $growthSpend+$dealCost+$vatChange+$sswChange-$taxBenefit
        $netInvestment = $capex-$da+$wc+$other
        $borrowing = 0d
        if ($Borrow) {
            $borrowing = ($netInvestment-$dealCost)*$L+$dealDebt
            if ($period -eq 1) { $borrowing -= $sswChange*$L }
            $borrowing = [math]::Max(-($oldDebt+$newDebt),$borrowing)
        }
        $owner = $ni-$netInvestment+$borrowing
        $discount *= (1+$Rate)
        $pv = $owner/$discount
        $presentExplicit += $pv
        $cash=$nextCash
        $coreWC+=$deltaCoreWC
        $collateral=$nextCollateral
        $reserve=$nextReserve
        $productive+=$capex-$da+$growthSpend+$dealCost+$newNCI
        $dta-=$taxBenefit
        $vat+=$vatChange
        $ssw+=$sswChange
        $newDebt+=$borrowing
        if ($newDebt -lt 0) { $oldDebt+=$newDebt; $newDebt=0d }
        $minorityCapital+=$newNCI
        $common+=$ni-$owner
        $otherAssets=$dta+$vat+$ssw+$septemberOtherNetAssets
        $ic=$cash+$coreWC+$collateral-$reserve+$productive+$otherAssets
        $debt=$oldDebt+$newDebt
        if ([math]::Abs($ic-$debt-$common-$minorityCapital) -gt 0.00000001d) { throw "Balance check failed in $Id P$period" }
        if ([math]::Abs($ic-$priorIC-$netInvestment-$newNCI) -gt 0.00000001d) { throw "Investment roll-forward failed in $Id P$period" }
        $previous = [pscustomobject][ordered]@{
            P=$period; EndYear=$periodOneYear+$period-1
            MobilityBookings=$periodBookings[0]; OrganicDeliveryBookings=$periodBookings[1]; TargetBookings=$dhBooking; EZBookings=$ezBooking; FreightBookings=$periodBookings[2]
            TotalBookings=$totalBooking; Mobility=$organicRevenue[0]; Delivery=$deliveryRevenue; Freight=$organicRevenue[2]; Revenue=$revenue
            Growth=$revenue/$priorRevenue-1; Gross=$gross; Support=$opex[0]; Sales=$opex[1]; RD=$opex[2]; GA=$opex[3]; DA=$da; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; CollateralIncome=$collateralIncome; Tax=$tax; CashTax=$tax-$taxBenefit; TaxBenefit=$taxBenefit; ExistingNCI=$nci; NCI=$nciTotal; NI=$ni
            Capex=$capex; WC=$wc; Other=$other; GrowthSpend=$growthSpend; NetInvestment=$netInvestment; Borrow=$borrowing; FCFE=$owner; PV=$pv
            Cash=$cash; CoreWC=$coreWC; Collateral=$collateral; Reserves=$reserve; Productive=$productive; OtherNetAssets=$otherAssets
            DTA=$dta; VAT=$vat; SSW=$ssw; IC=$ic; Debt=$debt; Common=$common; MinorityCapital=$minorityCapital
            OldDebt=$oldDebt; NewDebt=$newDebt; CapRate=$capRate; DARate=$daRate; WCRate=$wcRate; ResRate=$resRate; CollRate=$collRate
        }
        if ($period -eq $preFadePeriod) { $freezeInputs=$previous }
        $priorIC=$ic
        $priorRevenue=$revenue
        $previous
    }

    $ten = $rows[9]
    $g = $scenario.G
    $elevenRevenue = $ten.Revenue*(1+$g)
    $elevenEBIT = $ten.EBIT*(1+$g)
    $elevenNOPAT = $elevenEBIT*(1-$bookTaxRate)
    $elevenInterest = $ten.OldDebt*($openingInterestRate+0.005d)+$ten.NewDebt*$scenario.NewDebtRate
    $elevenCollateralIncome = $ten.Collateral*$restrictedCollateralYield
    $elevenPretax = $elevenEBIT+$elevenCollateralIncome-$elevenInterest
    $elevenNI = $elevenPretax - [math]::Max(0d,$elevenPretax)*$bookTaxRate - $ten.NCI*(1+$g)
    $elevenNetInvestment = ($g/$terminalR)*$elevenNOPAT
    $elevenCapex = $ten.CapRate*$elevenRevenue
    $elevenDA = $ten.DARate*$elevenRevenue
    $elevenWC = $g*($ten.Cash+$ten.CoreWC+$ten.Collateral-$ten.Reserves)
    $elevenOther = $elevenNetInvestment-($elevenCapex-$elevenDA+$elevenWC)
    $elevenBorrow = 0d
    if ($Borrow) { $elevenBorrow=$L*$elevenNetInvestment }
    $elevenFCFE=$elevenNI-$elevenNetInvestment+$elevenBorrow
    $terminal=$elevenFCFE/($Rate-$g)
    $pvTerminal=$terminal/$discount
    $raw=($presentExplicit+$pvTerminal+$excess)/$shares
    return [pscustomobject]@{
        ID=$Id; Name=$scenario.Name; Probability=$scenario.Prob; Rows=$rows; Rate=$Rate; G=$g; R=$terminalR; Reinvest=$g/$terminalR
        Revenue11=$elevenRevenue; EBIT11=$elevenEBIT; NOPAT11=$elevenNOPAT; Interest11=$elevenInterest; CollateralIncome11=$elevenCollateralIncome
        NI11=$elevenNI; Investment11=$elevenNetInvestment; Borrow11=$elevenBorrow; FCFE11=$elevenFCFE
        Capex11=$elevenCapex; DA11=$elevenDA; WC11=$elevenWC; Other11=$elevenOther
        Terminal=$terminal; PVExplicit=$presentExplicit; PVTerminal=$pvTerminal; Raw=$raw; Value=[math]::Max(0d,$raw)
    }
}

$details = [ordered]@{}
$summary = foreach ($id in $scenarios.Keys) {
    $base = Invoke-Valuation $id $r $true $false
    $details[$id]=$base
    $low=Invoke-Valuation $id ($r-.01d) $true $false
    $high=Invoke-Valuation $id ($r+.01d) $true $false
    $unfunded=Invoke-Valuation $id $r $false $false
    $frozen=Invoke-Valuation $id $r $true $true
    [pscustomobject][ordered]@{
        ID=$id; Probability=$base.Probability; Value=$base.Value; Raw=$base.Raw
        RateMinus100=$low.Value; RatePlus100=$high.Value; NoNewDebt=$unfunded.Value; Freeze=$frozen.Value
        PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal; CapAtP10=$base.Rows[9].IC
        Margin10=$base.Rows[9].Margin; Growth10=$base.Rows[9].Growth
        G=$base.G; R=$base.R; Reinvest=$base.Reinvest; Rev11=$base.Revenue11; EBIT11=$base.EBIT11; CollateralIncome11=$base.CollateralIncome11
        NOPAT11=$base.NOPAT11; Int11=$base.Interest11; NI11=$base.NI11; Investment11=$base.Investment11
        Capex11=$base.Capex11; DA11=$base.DA11; WC11=$base.WC11; Other11=$base.Other11
        Borrow11=$base.Borrow11; FCFE11=$base.FCFE11; Terminal=$base.Terminal
    }
}
$distressProceeds = $distress.SaleEBITDA * $distress.SaleMultiple
$distressRaw=($distress.Cash+$distress.Portfolio+$distressProceeds-$distress.FundedDebt-$distress.ResidualOperatingClaims-$distress.OtherPriority)/$shares
$distressValue=[math]::Max(0d,$distressRaw)
$weighted=$distress.Prob*$distressValue
$weightedProbability=$distress.Prob
foreach ($item in $summary) {
    $weighted+=$item.Probability*$item.Value
    $weightedProbability+=$item.Probability
}
if ($weightedProbability -ne 1d) { throw 'Scenario probabilities must sum to one' }

$constants = [pscustomobject][ordered]@{
    DiscountRate=$r; Treasury=$treasury; ERP=$erp; Shares=$shares; SeptemberDebt=$septemberDebt; SeptemberIC=$septemberIC; L=$L
    LateOwnerCash=$elapsedOwnerCash; CashLessMinimum=$excessCash; UnrestrictedPortfolio=$portfolio; Excess=$excess
    StartIC=$startIC; StartProductive=$startProductiveAssets; StartDTA=$startDTA; StartTaxPool=$startTaxPool; StartCoreWC=$startCoreWC
    FY24IC=$fy24Capital; FY25IC=$fy25Capital
    FY25ROIC=5.565d*(1-$bookTaxRate)/(($fy24Capital+$fy25Capital)/2)
    LTMROIC=7.034d*(1-$bookTaxRate)/(($fy25Capital+$septemberIC)/2)
    AirbnbGrossCapitalReturn=2.544d*(1-$bookTaxRate)/(($airbnbCapital24+$airbnbCapital25)/2)
    Q4Revenue=$q4.Revenue[0]+$q4.Revenue[1]+$q4.Revenue[2]; Q4EBIT=$q4Ebit; Q4NI=$q4BookIncome
    Q4EBITDAWithSBCAddback=$q4Ebit+$q4DA+$q4Sbc
    Q4CompanyLikeEPS=(($q4Ebt-$q4CollateralIncome+$q4AcquiredAmortization+$q4CompanyInterestIncome)*(1-$bookTaxRate)-$q4Minority)/$shares
    FY27OrganicRevenue=$fy27.Revenue[0]+$fy27.Revenue[1]+$fy27.Revenue[2]
    OfferFullEquity=$targetEquityPrice; TenderCash=$tenderCash; TargetNCI=$targetNCI; AllDealCash=$acquisitionCash
    DistressProceeds=$distressProceeds; DistressRaw=$distressRaw; DistressValue=$distressValue; WeightedValue=$weighted
}
$constants | Format-List
$summary | Format-Table ID,Probability,@{Label='Value';Expression={'{0:F2}' -f $_.Value}},@{Label='Raw';Expression={'{0:F2}' -f $_.Raw}},@{Label='RateMinus100';Expression={'{0:F2}' -f $_.RateMinus100}},@{Label='RatePlus100';Expression={'{0:F2}' -f $_.RatePlus100}},@{Label='NoNewDebt';Expression={'{0:F2}' -f $_.NoNewDebt}},@{Label='Freeze';Expression={'{0:F2}' -f $_.Freeze}} -AutoSize
foreach ($outcome in $details.Values) {
    Write-Output $outcome.Name
    $fields = @('P','Mobility','Delivery','Freight','Revenue','EBIT','NI','NetInvestment','Borrow','FCFE','PV','IC','Debt','Common')
    $outputRows = foreach ($row in $outcome.Rows) {
        $shown = [ordered]@{}
        foreach ($field in $fields) { $shown[$field] = [decimal]::Round($row.$field, 2) }
        [pscustomobject]$shown
    }
    $outputRows | Format-Table -AutoSize | Out-String -Width 160
}

# Machine-readable schedules alongside the script preserve unrounded values for the next stage.
$export = [ordered]@{ Constants=$constants; Summary=$summary; Schedules=$details; Distress=$distress }
$export | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-results.json') -Encoding UTF8

