$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. "$PSScriptRoot\02-model-inputs.ps1"

function Total($values) { ($values | Measure-Object -Sum).Sum }
function Mix($from, $to, $fraction) { $from + ($to - $from) * $fraction }
function Path($start, $end, $fraction) { $start * [math]::Pow($end / $start, $fraction) }
function RateAt($start, $points, $period) {
    if ($period -le 5) { return (Mix $start $points[0] (($period - 1) / 4)) }
    Mix $points[0] $points[1] (($period - 5) / 5)
}
function ThreePointRate($points, $period) { RateAt $points[0] @($points[1], $points[2]) $period }

function Activity($points, $period, $matureGrowth, $cycle) {
    if ($period -le 5) {
        return (Path $points[0] $points[1] (($period - 1) / 4)) * $cycle
    }
    if ($period -lt 10) {
        $penultimate = $points[2] / (1 + $matureGrowth)
        return (Path $points[1] $penultimate @(0,.32,.60,.83,1)[$period-5])
    }
    $points[2]
}

function GeographyWeights($weights, $shift, $period) {
    $raw = @(for ($j = 0; $j -lt 4; $j++) { $weights[$j] * (Path 1 $shift[$j] ($period / 10)) })
    $sum = Total $raw
    @($raw | ForEach-Object { $_ / $sum })
}

$discountRate = [double]($treasury + $equityPremium)
$q426 = @(for ($k = 0; $k -lt 4; $k++) {
    ,@(for ($j = 0; $j -lt 4; $j++) { ($fy25[$k][$j] - $nine25[$k][$j]) * (1 + $q4RevenueGrowth[$k][$j]) })
})
$calendar26 = @(for ($k = 0; $k -lt 4; $k++) {
    ,@(for ($j = 0; $j -lt 4; $j++) { $nine26[$k][$j] + $q426[$k][$j] })
})
$calendar26ByGeo = @(for ($j = 0; $j -lt 4; $j++) { $calendar26[0][$j] + $calendar26[1][$j] + $calendar26[2][$j] + $calendar26[3][$j] })
$q426ByGeo = @(for ($j = 0; $j -lt 4; $j++) { $q426[0][$j] + $q426[1][$j] + $q426[2][$j] + $q426[3][$j] })
$fy26Revenue = Total $calendar26ByGeo
$q426Revenue = Total $q426ByGeo
$fy26GMV = $nine26GMV + ($fy25GMV - $nine25GMV) * (1 + $q4GMVGrowth)
$fy26Acquire = $nine26Acquiring + ($fy25Acquiring - $nine25Acquiring) * (1 + $q4AcquiringGrowth)
$fy26EGross = $fy26EndingGrossLoans
$margin26 = (1.970 + $q426Revenue * $baseQuarterMargin) / $fy26Revenue
$baseCore = (Total $calendar26[0]) / $fy26GMV - $baseAdsShare
$baseOwned = (Total $calendar26[1]) / $fy26GMV
$grossBasePay = (Total $calendar26[2]) / $fy26Acquire
$basePay = ((Total $calendar26[2]) - $excess*$excessOperatingYield) / $fy26Acquire

# Derive starting regional activity from reported streams and relative pricing/yield.
# Geography volume and cost splits within the streams are modeling estimates.
$gmvStartingWeights = @(for ($j = 0; $j -lt 4; $j++) { ($calendar26[0][$j] + $calendar26[1][$j]) / @(1.02,1.04,.87,.94)[$j] })
$payStartingWeights = @(for ($j = 0; $j -lt 4; $j++) { $calendar26[2][$j] / @(1.00,.90,1.40,.95)[$j] })
$loanStartingWeights = @(for ($j = 0; $j -lt 4; $j++) { $calendar26[3][$j] / @(1.02,1.07,.97,.82)[$j] })
$gmvReference = GeographyWeights $gmvStartingWeights @(1,1,1,1) 0
$payReference = GeographyWeights $payStartingWeights @(1,1,1,1) 0
$loanReference = GeographyWeights $loanStartingWeights @(1,1,1,1) 0
$coreByRegion = @(for ($j = 0; $j -lt 4; $j++) { ($calendar26[0][$j] / ($fy26GMV * $gmvReference[$j]) - $baseAdsShare) / $baseCore })
$ownByRegion = @(for ($j = 0; $j -lt 4; $j++) { $calendar26[1][$j] / ($fy26GMV * $gmvReference[$j] * $baseOwned) })
$payByRegion = @(for ($j = 0; $j -lt 4; $j++) { $calendar26[2][$j] / ($fy26Acquire * $payReference[$j] * $grossBasePay) })

$opening = @{
    Debt=$financingDebt+$stub.ParentDebt
    Trade=$sep.AR+$sep.Inventory-$sep.TradeAndAccruals-$sep.Salaries-$sep.TaxPayables+$stub.Trade
    Settlement=$sep.SettlementReceivables-$sep.CardPayables+$stub.Settlement
    Wallet=$sep.CashAndInvestments-$reportedEligibleCashAndInvestments-$sep.CustomerFunds+$stub.Wallet
    RequiredCash=$cashFloor+$cashExcluded
    Credit=$sep.NetLoans-$operatingDebt+$stub.NetCredit
    Fixed=$sep.FixedAssets+$stub.FixedAssets
    Other=$sep.OtherAssets-$sep.OtherLiabilities+$sep.GoodwillAndIntangibles+$sep.RightOfUseAssets-$sep.OperatingLeases+$stub.Other
    Deferred=$sep.DeferredTaxAssets-$sep.DeferredTaxLiabilities+$stub.DeferredTax
    Allowance=($sep.NetLoans+$sep.Allowance+($fy26EGross-$sep.NetLoans-$sep.Allowance)*(1-$partOfQ4AfterValuation))*$grossLoanAllowanceStart
}
$opening.WC = $opening.Trade+$opening.Settlement+$opening.Wallet+$opening.RequiredCash
$opening.IC = $opening.WC+$opening.Credit+$opening.Fixed+$opening.Other+$opening.Deferred
$opening.Equity = $opening.IC-$opening.Debt
$stubIC = (Total @($stub.Trade,$stub.Settlement,$stub.Wallet,$stub.NetCredit,$stub.FixedAssets,$stub.Other,$stub.DeferredTax))
if ([math]::Abs($opening.IC - $stubIC - $investedCapital) -gt .0000001) { throw 'Opening balance-sheet bridge does not balance.' }

function Build-Forecast($ID, [bool]$throughCycle = $true) {
    $spec = $cases[$ID]
    $lastLoans = $fy26EGross
    $previousRevenue = $fy26Revenue
    for ($period = 1; $period -le 10; $period++) {
        $index = $period - 1
        $cycle = [int]$throughCycle
        $basketPoints = $nominalBasket[$ID]
        $itemPoints = @(for ($i=0; $i -lt 3; $i++) { $spec.GMV[$i]/$basketPoints[$i] })
        $priceShock = 1+($itemPriceShock[$index]-1)*$cycle
        $basket = Activity $basketPoints $period $matureItemPriceGrowth $priceShock
        $matureItemGrowth = (1+$regionTerminalGMVGrowth)/(1+$matureItemPriceGrowth)-1
        $items = Activity $itemPoints $period $matureItemGrowth ((1+($gmvShock[$index]-1)*$cycle)/$priceShock)
        $GMV = $items*$basket
        $acquire = Activity $spec.Acquire $period $regionTerminalPayGrowth (1+($acquireShock[$index]-1)*$cycle)
        $grossLoans = Activity $spec.Loans $period $regionTerminalLoanGrowth (1+($loanShock[$index]-1)*$cycle)
        if ($ID -eq 'E') { $grossLoans *= $extraCreditRetrenchment[$index] }
        $avgLoans = ($grossLoans + $lastLoans) / 2
        $lastLoans = $grossLoans

        $geoNow = $spec.GeoShift.Clone()
        $gmvWeights = GeographyWeights $gmvStartingWeights $geoNow $period
        $payWeights = GeographyWeights $payStartingWeights $geoNow $period
        $loanWeights = GeographyWeights $loanStartingWeights $geoNow $period

        $coreRate = (RateAt ($baseCore-.003) $spec.Core $period) - $coreRebates[$index]*$cycle
        $adRate = RateAt ($baseAdsShare+.002) $spec.Ads $period
        $ownedRate = RateAt ($baseOwned+.003) $spec.Owned $period
        $payRate = RateAt ($basePay-.001) $spec.Pay $period
        $grossYield = RateAt .575 $spec.Yield $period
        $parcelRate = (RateAt .115 $spec.Parcel $period) + ($cyclesInMatureMix.Parcel*$period/10)
        $payCostRate = (RateAt .714 $spec.PayCost $period) + ($cyclesInMatureMix.PayCost*$period/10)
        $fundRate = (RateAt .079 $spec.Fund $period) + $fundingStressRate[$index]*$cycle
        $lossRate = (RateAt .315 $spec.Loss $period) + $loanLossStress[$index]*$cycle + ($cyclesInMatureMix.Loss*$period/10)
        $serviceRate = RateAt .050 $spec.Service $period
        $localCostRate = ThreePointRate $localOperationalCost $period
        $productRate = (ThreePointRate $centralProductCost $period) + .60*$matureRecurringSpend[$index]
        $adminRate = ThreePointRate $centralAdminCost $period
        $adMarketingRate = (ThreePointRate $marketingCost $period) + .40*$matureRecurringSpend[$index]
        $capexRate = (RateAt .044 $spec.Capex $period) - $stressCapexReduction[$index]*$cycle
        $depreciationRate = RateAt .030 $spec.DA $period
        $loanEquityRate = RateAt .310 $spec.LoanEquity $period
        $allowanceRate = Mix $grossLoanAllowanceStart $longRunAllowance[$ID] ($period / 10)
        if ($period -eq 3) { $allowanceRate += .035 }
        if ($period -eq 4) { $allowanceRate += .015 }

        $segments = @(for ($j = 0; $j -lt 4; $j++) {
            $geoGMV = $GMV * $gmvWeights[$j]
            $geoAcquiring = $acquire * $payWeights[$j]
            $geoLoanClosing = $grossLoans * $loanWeights[$j]
            $geoLoanAvg = $avgLoans * $loanWeights[$j]
            if ($ID -eq 'G' -and $j -eq 2) {
                $translation = $argentinaTranslationG[$index]
                $geoGMV *= $translation; $geoAcquiring *= $translation
                $geoLoanClosing *= $translation; $geoLoanAvg *= $translation
            }
            $core = $geoGMV*$coreRate*$coreByRegion[$j]
            $ads = $geoGMV*$adRate
            $owned = $geoGMV*$ownedRate*$ownByRegion[$j]
            $pay = $geoAcquiring*$payRate*$payByRegion[$j]
            $credit = $geoLoanAvg*$grossYield
            if ($period -eq 1) {
                $servAdjustment = $partOfQ4AfterValuation * ($q426[0][$j] - ($core+$ads)*$seasonalQuarterShare)
                $core += $servAdjustment
                $owned += $partOfQ4AfterValuation * ($q426[1][$j] - $owned*$seasonalQuarterShare)
                $pay += $partOfQ4AfterValuation * ($q426[2][$j] - .25*$excess*$excessOperatingYield*$payWeights[$j] - $pay*$seasonalQuarterShare)
                $credit += $partOfQ4AfterValuation * ($q426[3][$j] - $credit*$seasonalQuarterShare)
            }
            $commerce = $core + $ads + $owned
            $fintech = $pay + $credit
            $revenue = $commerce + $fintech
            $goods = $owned*$retailGoodsCost
            $parcel = $geoGMV*($parcelRate+$regionParcel[$j]+$capacityStressRate[$index]*.49*$cycle)
            $processing = $pay*($payCostRate+$regionPayEfficiency[$j])
            $creditFunding = $geoLoanAvg*($fundRate+$regionSpread[$j])
            $creditLoss = $geoLoanAvg*($lossRate+$regionLoss[$j])
            $creditService = $geoLoanAvg*$serviceRate
            $otherLocal = $commerce*$localCostRate + $revenue*($adMarketingRate+$capacityStressRate[$index]*.055*$cycle)
            $direct = $revenue-$goods-$parcel-$processing-$creditFunding-$creditLoss-$creditService-$otherLocal
            [pscustomobject]@{
                Geo=@('Brazil','Mexico','Argentina','Other')[$j]; GMV=$geoGMV; Items=$geoGMV/$basket; Basket=$basket; Acquire=$geoAcquiring
                GrossLoans=$geoLoanClosing; AverageLoans=$geoLoanAvg; Core=$core; Ads=$ads; Owned=$owned
                Pay=$pay; Credit=$credit; Commerce=$commerce; Fintech=$fintech; Revenue=$revenue
                Goods=$goods; Parcel=$parcel; Processing=$processing; Funding=$creditFunding; Loss=$creditLoss
                Servicing=$creditService; LocalOpex=$otherLocal; Direct=$direct
                Capex=$capexRate*($commerce+.65*$fintech); WC=0; NetCredit=$geoLoanClosing*$loanEquityRate
            }
        })
        $revenue = Total $segments.Revenue
        $commerce = Total $segments.Commerce
        $fintech = Total $segments.Fintech
        $GMV = Total $segments.GMV
        $acquire = Total $segments.Acquire
        $grossLoans = Total $segments.GrossLoans
        $avgLoans = Total $segments.AverageLoans
        $central = $revenue*($productRate+$adminRate)
        $ops = (Total $segments.Direct) - $central
        $capex = $revenue*$capexRate
        $da = $revenue*$depreciationRate
        if ($period -eq 1) {
            $stubOperatingAdjustment = $partOfQ4AfterValuation*($q426Revenue*$baseQuarterMargin-$ops*$seasonalQuarterShare)
            $ops += $stubOperatingAdjustment
            $central -= $stubOperatingAdjustment
            $capex += $partOfQ4AfterValuation*($q426Capex-$capex*$seasonalQuarterShare)
            $da += $partOfQ4AfterValuation*($q426DA-$da*$seasonalQuarterShare)
        }
        $capSum = Total $segments.Capex
        foreach ($seg in $segments) { $seg.Capex *= $capex/$capSum }
        $trade = $revenue*(ThreePointRate $tradeRatios $period)
        $settlement = $acquire*(ThreePointRate $settlementRatios $period)
        $wallet = $acquire*(ThreePointRate $walletRatios $period)
        $requiredCash = $revenue*(ThreePointRate $cashFloorRatios $period) + $cashExcluded
        if ($ID -eq 'G') { $requiredCash += $fxTrappedG[$index] }
        $workingCapital = $trade+$settlement+$wallet+$requiredCash
        foreach ($seg in $segments) {
            $seg.WC = ($trade+$requiredCash)*$seg.Revenue/$revenue + ($settlement+$wallet)*$seg.Acquire/$acquire
        }
        $actualGrowth = $revenue/$previousRevenue-1
        $previousRevenue = $revenue
        [pscustomobject]@{
            ID=$ID; Period=$period; Year=2026+$period; Revenue=$revenue; Growth=$actualGrowth; Segments=$segments
            GMV=$GMV; Items=$GMV/$basket; Basket=$basket; Acquire=$acquire; GrossLoans=$grossLoans; AvgLoans=$avgLoans; Commerce=$commerce; Fintech=$fintech
            Central=$central; Tech=$revenue*$productRate; Admin=$revenue*$adminRate; Op=$ops; Margin=$ops/$revenue
            SBC=$revenue*$equitySBCRate; CashRetention=$revenue*$cashRetentionRate
            Capex=$capex; DA=$da; Trade=$trade; Settlement=$settlement; Wallet=$wallet
            RequiredCash=$requiredCash; WC=$workingCapital; NetCredit=$grossLoans*$loanEquityRate
            Allowance=$grossLoans*$allowanceRate; Prov=(Total $segments.Loss); Funding=(Total $segments.Funding)
            Other=$opening.Other; TaxRate=$bookTaxBase[$index]+$spec.TaxAdd
            TaxRelease=$netTaxUse[$index]; CashTaxFriction=$(if($ID -eq 'G'){$taxEscrowG[$index]}else{0})
        }
    }
}

function Value-Forecast($forecast, $rate, $debtFraction, [bool]$holdPeak) {
    $spec = $cases[$forecast[0].ID]
    $peak = $forecast | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $debt = $opening.Debt
    $equity = $opening.Equity
    $fixed = $opening.Fixed
    $workingCapital = $opening.WC
    $credit = $opening.Credit
    $other = $opening.Other
    $deferred = $opening.Deferred
    $allowance = $opening.Allowance
    $pv = 0.0

    $rows = @(foreach ($f in $forecast) {
        $costDriver = $f
        if ($holdPeak -and $f.Period -ge $peak.Period) { $costDriver = $peak }
        $factor = $f.Revenue/$costDriver.Revenue
        $ebit = $costDriver.Op*$factor
        $capex = $costDriver.Capex*$factor
        $da = $costDriver.DA*$factor
        $newWC = $costDriver.WC*$factor
        $WCInvestment = $newWC-$workingCapital
        $newFixed = $fixed+$capex-$da
        $interest = $debt*$spec.DebtRate
        $pretax = $ebit-$interest
        $positiveDirect = Total @($f.Segments | ForEach-Object { [math]::Max(0,$_.Direct) })
        $minimumLocalTax = $positiveDirect*.055
        $bookTax = [math]::Max($minimumLocalTax,$pretax*$f.TaxRate)+$f.CashTaxFriction
        $income = $pretax-$bookTax
        $taxRelease = [math]::Min($f.TaxRelease, [math]::Max(0,$bookTax))
        $newDeferred = $deferred-$taxRelease
        $creditInvestment = $f.NetCredit-$credit
        $otherInvestment = $creditInvestment + $f.Other-$other + $newDeferred-$deferred
        $investment = $capex-$da+$WCInvestment+$otherInvestment
        $borrowing = $debtFraction*$investment
        $ocf = $income-$investment+$borrowing
        $newDebt = $debt+$borrowing
        $newEquity = $equity+$income-$ocf
        $assetTotal = $newWC+$newFixed+$f.NetCredit+$f.Other+$newDeferred
        $difference = $assetTotal-$newDebt-$newEquity
        if ([math]::Abs($difference) -gt .0000001) { throw "Balance sheet fails for $($f.ID) period $($f.Period): $difference" }
        $presentValue = $ocf / [math]::Pow(1+$rate,$f.Period)
        $pv += $presentValue
        $impliedWriteOff = $allowance + $f.Prov - $f.Allowance
        if ($impliedWriteOff -lt -.000001) { throw 'Allowance rollforward implies negative writeoffs.' }

        [pscustomobject]@{
            ID=$f.ID; Period=$f.Period; Year=$f.Year; Revenue=$f.Revenue; Growth=$f.Growth; Commerce=$f.Commerce; Fintech=$f.Fintech
            EBIT=$ebit; Margin=$ebit/$f.Revenue; Tax=$bookTax; CashTax=$bookTax-$taxRelease; Interest=$interest; NetIncome=$income
            Capex=$capex; DA=$da; WCI=$WCInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment
            NetBorrowing=$borrowing; OCF=$ocf; PV=$presentValue; Fixed=$newFixed; WC=$newWC; NetCredit=$f.NetCredit
            OtherNet=$f.Other+$newDeferred; Debt=$newDebt; Equity=$newEquity; Capital=$assetTotal; Difference=$difference
            RequiredCash=$f.RequiredCash; Settlement=$f.Settlement; Wallet=$f.Wallet; Trade=$f.Trade
            GMV=$f.GMV; Items=$f.Items; Basket=$f.Basket; Acquire=$f.Acquire; GrossLoans=$f.GrossLoans; Allowance=$f.Allowance; CreditProvision=$f.Prov
            LoanWriteoffs=$impliedWriteOff; CreditFunding=$f.Funding; Central=$f.Central; Technology=$f.Tech; Admin=$f.Admin
            SBC=$f.SBC; CashRetention=$f.CashRetention
            Brazil=$f.Segments[0].Revenue; Mexico=$f.Segments[1].Revenue; Argentina=$f.Segments[2].Revenue; OtherRevenue=$f.Segments[3].Revenue
        }
        $debt=$newDebt; $equity=$newEquity; $fixed=$newFixed; $workingCapital=$newWC; $credit=$f.NetCredit
        $other=$f.Other; $deferred=$newDeferred; $allowance=$f.Allowance
    })

    $last = $rows[-1]
    $terminalTax = $forecast[-1].TaxRate
    $terminalEBIT = $last.EBIT*(1+$terminalGrowth)
    $terminalNOPAT = $terminalEBIT*(1-$terminalTax)
    $terminalRateOfReturn = $spec.R
    if ($terminalRateOfReturn -eq 0) { $terminalRateOfReturn = $rate }
    $terminalNetInvestment = ($terminalGrowth/$terminalRateOfReturn)*$terminalNOPAT
    $terminalInterest = $last.Debt*$spec.DebtRate
    $terminalIncome = ($terminalEBIT-$terminalInterest)*(1-$terminalTax)
    $terminalOCF = $terminalIncome-$terminalNetInvestment+$debtFraction*$terminalNetInvestment
    $terminalValue = $terminalOCF/($rate-$terminalGrowth)
    $pvTerminal = $terminalValue/[math]::Pow(1+$rate,$last.Period)
    $perShare = ($pv+$pvTerminal+$excess)*1000/$shares
    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pv; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; P10Debt=$last.Debt
        Value=$perShare; ROIC=$terminalRateOfReturn; TerminalRevenue=$last.Revenue*(1+$terminalGrowth)
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalIncome=$terminalIncome
        TerminalInvestment=$terminalNetInvestment; TerminalBorrowing=$debtFraction*$terminalNetInvestment; TerminalOCF=$terminalOCF
        ReinvestPct=$terminalGrowth/$terminalRateOfReturn; Peak=$peak.Period; Leverage=$debtFraction
    }
}

function Value-Resolution($rate) {
    $d = $resolution
    $recoverCash = $d.FreeLiquidity*$d.FreeLiquidityRecovery + $d.RestrictedAndOtherLiquidity*$d.RestrictedRecovery
    $recoverOther = $d.TradeAndCardAR*$d.ARRecovery + $d.Inventory*$d.InventoryRecovery + $d.NetLoans*$d.LoansRecovery +
        $d.FixedAssets*$d.FixedRecovery + $d.OtherRecoverable*$d.OtherRecovery + $d.Franchise
    $claims = $d.OtherLiabilities+$d.OperatingLeaseBook*$d.LeaseClaimFraction+$d.Costs
    $residual = $recoverCash+$recoverOther-$claims
    $pv = $residual/[math]::Pow(1+$rate,$d.Period)
    [pscustomobject]@{RecoverCash=$recoverCash;RecoverOther=$recoverOther;Claims=$claims;Residual=$residual;PV=$pv;Unfloored=$pv*1000/$shares;Value=[math]::Max(0,$pv)*1000/$shares}
}

$all = @{}
$forecastFiles = @()
$segmentFiles = @()
$cycleChecks = @()
$summary = @(foreach ($ID in $cases.Keys) {
    if ($ID -eq 'F') {
        $result = Value-Resolution $discountRate
        $all[$ID] = $result
        [pscustomobject]@{ID=$ID;Name=$cases[$ID].Name;Probability=$cases[$ID].P;Value=$result.Value;Minus100=(Value-Resolution ($discountRate-.01)).Value;Plus100=(Value-Resolution ($discountRate+.01)).Value;NoBorrowing=(Value-Resolution $discountRate).Value;PeakRatios=(Value-Resolution $discountRate).Value}
        continue
    }
    $forecast = @(Build-Forecast $ID)
    $base = Value-Forecast $forecast $discountRate $leverage $false
    $all[$ID] = $base
    $unshocked = @(Build-Forecast $ID $false)
    $cycleChecks += [pscustomobject]@{ ID=$ID; P3NoShock=$unshocked[2].Margin; P3Margin=$forecast[2].Margin; MarginDifference=$forecast[2].Margin-$unshocked[2].Margin }
    $forecastFiles += $base.Rows
    $segmentFiles += @(foreach ($f in $forecast) { foreach ($seg in $f.Segments) {
        $seg | Select-Object @{n='ID';e={$f.ID}},@{n='Period';e={$f.Period}},*
    } })
    [pscustomobject]@{
        ID=$ID; Name=$cases[$ID].Name; Probability=$cases[$ID].P; Value=$base.Value
        Minus100=(Value-Forecast $forecast ($discountRate-.01) $leverage $false).Value
        Plus100=(Value-Forecast $forecast ($discountRate+.01) $leverage $false).Value
        NoBorrowing=(Value-Forecast $forecast $discountRate 0 $false).Value
        PeakRatios=(Value-Forecast $forecast $discountRate $leverage $true).Value
    }
})

if ([math]::Abs((Total $summary.Probability)-1) -gt .00000001) { throw 'Probabilities must sum to 1.' }
$historyFY25Capital = $historical.FY25Equity + $historical.FY25Debt - $historical.FY25Collateral - $historical.FY25Bills - $historical.FY25Secured - ($historical.FY25Eligible-$historical.FY25Minimum-$historical.FY25Excluded)
$historyFY24Capital = $historicalFY24.Equity + $historicalFY24.Debt - $historicalFY24.Collateral - $historicalFY24.Bills - $historicalFY24.Secured - ($historicalFY24.Eligible-$historicalFY24.Minimum-$historicalFY24.Excluded)
$fy25ROIC = $historical.FY25EBIT*(1-$historical.FY25ETR)/(($historyFY24Capital+$historyFY25Capital)/2)
$recentROIC = $historical.TTMEBIT*(1-$historical.FY25ETR)/(($historyFY25Capital+$investedCapital)/2)
'Constants: r {0:P2}; shares {1}; excess {2:N3}; September L {3:P3}; eligible {4:N3}; operating/financing debt {5:N3}/{6:N3}; September capital {7:N3}' -f $discountRate,$shares,$excess,$leverage,$reportedEligibleCashAndInvestments,$operatingDebt,$financingDebt,$investedCapital
'Opening operating equity {0:N3}; opening financing debt {1:N3}; opening IC {2:N3}; fixed {3:N3}; WC {4:N3}; net credit {5:N3}; other net including deferred {6:N3}' -f $opening.Equity,$opening.Debt,$opening.IC,$opening.Fixed,$opening.WC,$opening.Credit,($opening.Other+$opening.Deferred)
'FY26 calendar revenue {0:N3}; Q4 calendar revenue {1:N3}; calendar 2026 margin {2:P2}; calendar 2026 GMV/acquiring {3:N3}/{4:N3}; FY25 adjusted capital {5:N3}; TTM approximate operating ROIC {6:P2}' -f $fy26Revenue,$q426Revenue,$margin26,$fy26GMV,$fy26Acquire,$historyFY25Capital,$recentROIC
'FY24 adjusted capital {0:N3}; FY25 approximate operating ROIC {1:P2}; FY25 cash tax rate {2:P2}' -f $historyFY24Capital,$fy25ROIC,($historical.FY25CashTax/$historical.FY25Pretax)
'2026 calendar revenue by country: ' + ($calendar26ByGeo -join ' / ')
'2026 calendar commerce services, first-party, payments, credit: ' + (($calendar26 | ForEach-Object { Total $_ }) -join ' / ')
'Default receipts: cash {0:N3}, other {1:N3}; claims/costs {2:N3}; unfloored residual {3:N3}, PV {4:N3}, per share {5:N2}' -f $all.F.RecoverCash,$all.F.RecoverOther,$all.F.Claims,$all.F.Residual,$all.F.PV,$all.F.Unfloored

$forecastFiles | Export-Csv "$PSScriptRoot\02-model-annual.csv" -NoTypeInformation
$segmentFiles | Export-Csv "$PSScriptRoot\02-model-segments.csv" -NoTypeInformation
$summary | Export-Csv "$PSScriptRoot\02-model-values.csv" -NoTypeInformation
$cycleChecks | Export-Csv "$PSScriptRoot\02-model-cycle-check.csv" -NoTypeInformation
$summary | Format-Table | Out-String -Width 170
$terminalRows = @(foreach ($ID in $cases.Keys) {
    if ($ID -eq 'F') { continue }
    $v = $all[$ID]
    $v | Select-Object @{n='ID';e={$ID}},@{n='P5';e={$v.Rows[4].Revenue}},@{n='P10';e={$v.Rows[-1].Revenue}},@{n='P10Growth';e={$v.Rows[-1].Growth}},@{n='P10Margin';e={$v.Rows[-1].Margin}},ROIC,ReinvestPct,Peak,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalIncome,TerminalInvestment,TerminalBorrowing,TerminalOCF,TerminalValue,PVExplicit,PVTerminal,Value
})
$terminalRows | Export-Csv "$PSScriptRoot\02-model-terminal.csv" -NoTypeInformation
$terminalRows | Format-Table ID,P5,P10,P10Growth,P10Margin,Peak,PVExplicit,PVTerminal,Value | Out-String -Width 170
'Probability-weighted equity value per share, model handoff: {0:N2}' -f (Total @($summary | ForEach-Object {$_.Probability*$_.Value}))
