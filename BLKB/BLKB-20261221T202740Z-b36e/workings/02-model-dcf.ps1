$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Inputs. Dollars and shares in millions, rates as decimals.
$treasury = [decimal]0.0498 # U.S. Treasury 2026-12-18 par curve
$erp = [decimal]0.0462 # Damodaran 2026-12-01 TTM adjusted payout
$valuationDate = [datetime]'2026-12-21'
$g = 0.025
$statutory = 0.21
$taxRate = 0.245
$moatReturn = 0.115
$shares = 37.672647
$foreignOperatingCash = 16.3 # filed September cash held by non-U.S. operations, retained locally
$domesticOperatingCash = 22.0
$minimumCash = $domesticOperatingCash+$foreignOperatingCash
$fy26GuidanceCase = 1177.5
$fy26FcfCase = 287.5
$fy26AdjEbitdaCase = 436.0
$reported9m = [ordered]@{ Contract=555.949; Transaction=292.857; Service=15.572; Fcf=238.289; EBITDA=320.1 }
$q4Revenue = [ordered]@{ Contract=193.5; Transaction=115.36; Service=$fy26GuidanceCase-864.378-193.5-115.36 }
$q4Sbc = 22.0
$q4Special = 2.1
$q4GrossInterestBeforeBlock = 14.3
$q4CashTaxes = 12.0
$q4CashAwardWithholding = 0.75
$q4Capex = @(3.680,16.365) # PP&E, internally developed software
$q4DA = @(3.0,12.4,6.0) # PP&E, software, acquired intangibles
$blockLoan = 414.160
$decRevolver = 633.0
$ordinaryRepurchaseProxy = 832.134 - 813.0
$periodOneStubInterestRate = 0.064
$supplierScheduledPrincipal = 1.80 # October supplier-note principal estimate
$investmentRealization = 0.80
$balance = [ordered]@{
    Cash=35.734; Equity=119.485; Revolver=225.800; Term=755.000; RealEstate=51.892; Supplier=13.802
    DebtCarrying=1044.797; Investments=13.618; SwapAsset=11.203
    CustomerRestricted=426.785; CustomerReceivable=3.918; CustomerPayable=430.703; Escrow=1.381
    AR=76.214; Prepaid=86.064; AP=38.404; Accrued=51.047; Deferred=384.663
    PP=83.827; Software=159.048; Acquired=87.413; Goodwill=1055.937; LongOther=90.516
    ContractAsset=58.110; ContractCurrent=18.800; Cloud=8.573; SwapCurrent=0.517; DeferredTax=25.100; LongLiabilities=12.638
}
$grossTransactionFee = 0.0245 # blended equivalent, including mixed gross/net reporting
$volumeWeights = @(0.55,0.20,0.20,0.05)
$startingNetworkCostShare = 0.535
$yearEnd26CashCosts = [ordered]@{ Delivery=177.0; Sales=181.0; Research=144.0; Admin=130.0 } # ex D&A, incl SBC
$floatIncomeFY26 = 6.5
$opexGrowth = @(0.023,0.024,0.023,0.023,0.023,0.023,0.023,0.023,0.023,0.023)
$renewal = @(0.31,0.38,0.37,0.32,0.31,0.31,0.31,0.31,0.31,0.31)
$contractHike = @(0.074,0.065,0.068,0.067,0.065,0.062,0.060,0.058,0.056,0.055)
$termHike = @(0.024,0.024,0.024,0.023,0.023,0.023,0.023,0.022,0.022,0.022)
$donationDemand = @(0.050,-0.110,0.118,0.076,0.052,0.047,0.041,0.037,0.034,0.032)
$consumerDemand = @(0.050,-0.120,0.121,0.073,0.049,0.043,0.037,0.035,0.032,0.030)
$tuitionDemand = @(0.039,0.005,0.040,0.043,0.036,0.035,0.033,0.032,0.031,0.030)
$otherDemand = @(0.038,-0.085,0.102,0.060,0.043,0.039,0.037,0.035,0.032,0.030)
$serviceGrowth = @(0.010,-0.115,0.078,0.045,0.025,0.025,0.025,0.025,0.025,0.025)
$networkInflation = @(0.004,0.007,0.004,0.002,0.001,0,0,0,0,0)
$commonAdversity = @(0,0.052,0.008,0,0,0,0,0.002,0.005,0.008) # collection friction, retention support and unabsorbed costs
$downturnDaysAR = @(0,4,2,0,0,0,0,0,0,0)
$capexSharesPP = @(0.010,0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)
$investCommission = 0.077
$investCloud = 0.0075
$intAmort = @(21.403,15.753,14.335,10.587,7.0,5.0,3.8,2.5,1.0,0.5)
$fedLossAvailable = 10.0
$stateCredit = @(1.5,1.0,0,0,0,0,0,0,0,0)
$acceleratedDeductionTax = @(2.0,1.0,0.5,0,0,0,0,0,0,0) # temporary timing, reversed later
$temporaryReversalTax = @(0,0,0,1.5,1.0,1.0,0,0,0,0)
$termGrowthProvision = @(0,0,0,0,0,0.04,0.07,0.10,0.14,0.18) # proportional to NOPAT, residual growth spending
$cases = [ordered]@{
    A=@{ Name='Embedded Renewals'; P=.50; P5=1450; P10=1720; Moat=$true
        Churn=@(.232,.240,.220,.215,.215,.214,.212,.211,.209,.208)
        New=@(.084,.083,.088,.080,.080,.076,.074,.072,.070,.068)
        Attach=@(.010,.010,.009,.008,.007,.006,.005,.004,.003,.002)
        Price=@(.018,.009,.011,.009,.008,.006,.005,.004,.003,.002)
        PriceSub=0; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
        GrowthElasticity=@(.60,.70,.77,.57); LongAdjustment=@(-.005,.003,.002,0)
        DeliveryShock=@(0,0,0,0,0,0,0,0,0,0); Charges=@(0,0,0,0,0,0,0,0,0,0)
        Software=.047; RefiCost=10; Paydown=@(195,85,95); Rates=@(.064,.061,.062,.058,.057,.056,.056,.056,.056,.056) }
    B=@{ Name='Workflow Expansion'; P=.20; P5=1650; P10=2220; Moat=$true
        Churn=@(.224,.225,.205,.201,.193,.188,.190,.192,.197,.199)
        New=@(.102,.106,.119,.110,.110,.105,.102,.095,.089,.076)
        Attach=@(.028,.033,.033,.029,.027,.024,.023,.020,.015,.008)
        Price=@(.018,.013,.014,.013,.011,.009,.007,.005,.004,.003)
        PriceSub=0; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
        GrowthElasticity=@(.65,.80,.83,.60); LongAdjustment=@(.006,.005,.005,-.001)
        DeliveryShock=@(.006,.008,.009,.007,.006,.004,.003,.002,.002,.002); Charges=@(0,0,0,0,0,0,0,0,0,0)
        Software=.052; RefiCost=10; Paydown=@(230,105,115); Rates=@(.064,.060,.061,.057,.056,.056,.056,.056,.056,.056) }
    C=@{ Name='CRM Displacement'; P=.15; P5=1120; P10=1200; Moat=$false
        Churn=@(.260,.355,.388,.380,.340,.305,.274,.256,.244,.238)
        New=@(.077,.086,.082,.082,.071,.067,.066,.065,.064,.063)
        Attach=@(.003,-.025,-.032,-.038,-.025,-.018,-.012,-.009,-.009,-.007)
        Price=@(.013,.003,.002,.002,.002,.002,.001,.001,.001,.001)
        PriceSub=-.026; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
        GrowthElasticity=@(.61,.67,.70,.52); LongAdjustment=@(0,-.004,-.012,-.007)
        DeliveryShock=@(0,.010,.012,.010,.006,.002,0,0,0,0); Charges=@(0,8,9,7,0,0,0,0,0,0)
        Software=.044; RefiCost=18; Paydown=@(150,43,75); Rates=@(.064,.065,.074,.073,.069,.068,.067,.066,.066,.066) }
    D=@{ Name='Payments Unbundling'; P=.06; P5=1300; P10=1510; Moat=$true
        Churn=@(.232,.240,.220,.218,.217,.217,.213,.211,.210,.210)
        New=@(.083,.082,.083,.078,.075,.074,.071,.069,.067,.066)
        Attach=@(.004,-.016,-.028,-.028,-.023,-.015,-.010,-.008,-.007,-.006)
        Price=@(.014,-.013,-.062,-.036,-.020,-.013,-.010,-.006,-.004,-.003)
        PriceSub=0; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
        GrowthElasticity=@(.58,.69,.75,.54); LongAdjustment=@(-.003,.001,.002,-.003)
        DeliveryShock=@(0,.003,.004,.004,.002,0,0,0,0,0); Charges=@(0,0,0,0,0,0,0,0,0,0)
        Software=.046; RefiCost=14; Paydown=@(178,62,85); Rates=@(.064,.062,.067,.063,.061,.060,.060,.060,.060,.060) }
    E=@{ Name='Trust Shock'; P=.04; P5=1200; P10=1430; Moat=$true
        Churn=@(.235,.382,.340,.290,.265,.246,.236,.225,.219,.213)
        New=@(.082,.061,.068,.078,.081,.082,.080,.077,.073,.069)
        Attach=@(.008,-.095,-.042,-.014,.006,.011,.009,.007,.005,.004)
        Price=@(.016,-.018,-.010,.002,.005,.005,.004,.004,.003,.002)
        PriceSub=-.006; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
        GrowthElasticity=@(.60,.70,.76,.56); LongAdjustment=@(-.003,0,-.001,-.002)
        DeliveryShock=@(0,.013,.014,.009,.007,.005,.004,.004,.004,.004); Charges=@(0,45,23,8,0,0,0,0,0,0)
        Software=.051; RefiCost=22; Paydown=@(160,8,70); Rates=@(.064,.069,.082,.080,.071,.069,.067,.065,.064,.064) }
    F=@{ Name='Credit Restructuring'; P=.02; EBITDA=165.0; Multiple=6.25; CumulativeDebtReduction=78.0; PriorityAndCosts=55.0; MinorityRecovery=0.50; Date=[datetime]'2029-04-30' }
    G=@{ Name='VAT Repricing'; P=.03; P5=1410; P10=1670; Moat=$true
        Churn=@(.234,.244,.223,.218,.217,.215,.214,.212,.210,.209)
        New=@(.082,.080,.083,.077,.077,.075,.073,.071,.069,.068)
        Attach=@(.009,.007,.006,.006,.006,.005,.004,.003,.002,.002)
        Price=@(.017,.007,.009,.008,.007,.005,.004,.003,.002,.002)
        PriceSub=-.003; RevenueShock=@(0,0,-.009,-.004,0,0,0,0,0,0)
        GrowthElasticity=@(.60,.70,.77,.57); LongAdjustment=@(-.003,.002,.001,0)
        DeliveryShock=@(0,0,.002,.002,.002,.002,.002,.002,.002,.002); Charges=@(0,0,18,0,0,0,0,0,0,0)
        Software=.047; RefiCost=13; Paydown=@(185,75,84); Rates=@(.064,.062,.064,.060,.059,.058,.058,.058,.058,.058) }
}
$tyler = @{ EBIT=357.676; AcquiredAmort=94.2; Equity25=3702.789; Equity24=3388.422; Debt25=599.663; Debt24=597.934; CashInvest25=1157.898; CashInvest24=788.736 }

# Compute valuation-date cash and debt independently from the forecast cash flows.
$r = $treasury + $erp
$quarterStart = [datetime]'2026-09-30'
$quarterEnd = [datetime]'2026-12-31'
$elapsed = ($valuationDate-$quarterStart).Days / ($quarterEnd-$quarterStart).Days
$stub = 1 - $elapsed
$grossSeptemberDebt = $balance.Revolver+$balance.Term+$balance.RealEstate+$balance.Supplier
$otherBankRevolverChange = $decRevolver-$blockLoan-$balance.Revolver
$preBlockDecGrossInterest = $blockLoan * $periodOneStubInterestRate * ($valuationDate-[datetime]'2026-12-01').Days/365
$q4Fcf = $fy26FcfCase-$reported9m.Fcf
$valuationCash = $balance.Cash+$q4Fcf*$elapsed-$ordinaryRepurchaseProxy-$q4CashAwardWithholding*$elapsed+$otherBankRevolverChange-$supplierScheduledPrincipal-$preBlockDecGrossInterest
$openingDebt = $decRevolver+$balance.Term+$balance.RealEstate+$balance.Supplier-$supplierScheduledPrincipal
$valuationCashExcess = [math]::Max(0.0,$valuationCash-$minimumCash)
$excessInvestments = $balance.Investments*$investmentRealization
$excess = $valuationCashExcess+$excessInvestments
$septemberBookCapital = $balance.Equity+$balance.DebtCarrying-[math]::Max(0.0,$balance.Cash-$minimumCash)-$balance.Investments-$balance.SwapAsset
$L = $balance.DebtCarrying/$septemberBookCapital
$q4FY26Ebit = $fy26AdjEbitdaCase-$reported9m.EBITDA-$q4Sbc-$q4Special-($q4DA | Measure-Object -Sum).Sum
$q4Delivery = 45.0
$q4Sales = 41.0
$q4Research = 36.0
$q4Network = $q4Revenue.Transaction*$startingNetworkCostShare
$q4Admin = ($q4Revenue.Values|Measure-Object -Sum).Sum-$q4FY26Ebit-($q4DA|Measure-Object -Sum).Sum-$q4Network-$q4Delivery-$q4Sales-$q4Research
$q4NI26CashTax = $q4FY26Ebit-$q4GrossInterestBeforeBlock-$q4CashTaxes
$q4ImpliedNetInvestment = $q4NI26CashTax-($q4Fcf-$q4Sbc)
$q4WCDelta = $q4ImpliedNetInvestment-($q4Capex | Measure-Object -Sum).Sum+($q4DA | Measure-Object -Sum).Sum
$fy26 = @{ Contract=$reported9m.Contract+$q4Revenue.Contract; Transaction=$reported9m.Transaction+$q4Revenue.Transaction; Service=$reported9m.Service+$q4Revenue.Service }
$volumeByActivity = @($volumeWeights | ForEach-Object { $fy26.Transaction*$_/$grossTransactionFee })
$leaseAndTaxNetOther = $balance.LongOther-$balance.Investments-($balance.SwapAsset-$balance.SwapCurrent)-($balance.ContractAsset-$balance.ContractCurrent)-$balance.Cloud+$balance.Escrow-$balance.DeferredTax-$balance.LongLiabilities

$opening = [ordered]@{
    AR=$balance.AR; Prepaid=$balance.Prepaid-$balance.ContractCurrent-$balance.SwapCurrent+$q4WCDelta*$elapsed
    AP=$balance.AP; Accrued=$balance.Accrued; Deferred=$balance.Deferred
    PP=$balance.PP+($q4Capex[0]-$q4DA[0])*$elapsed
    Software=$balance.Software+($q4Capex[1]-$q4DA[1])*$elapsed
    Acquired=$balance.Acquired-$q4DA[2]*$elapsed; Goodwill=$balance.Goodwill
    Commission=$balance.ContractAsset; Cloud=$balance.Cloud; GrowthCapital=0.0; Debt=$openingDebt
}
$opening['WC']=$opening.AR+$opening.Prepaid-$opening.AP-$opening.Accrued-$opening.Deferred
$opening['Capital']=$minimumCash+$opening.WC+$opening.PP+$opening.Software+$opening.Acquired+$opening.Goodwill+$opening.Commission+$opening.Cloud+$leaseAndTaxNetOther
$opening['Equity']=$opening.Capital-$opening.Debt

function Build-Revenue($case) {
    $bookContract = $fy26.Contract
    $bookService = $fy26.Service
    $volume = @($volumeByActivity)
    $take = $grossTransactionFee
    $prevContract = $bookContract
    $prevTransaction = $fy26.Transaction
    $prevService = $bookService
    $prevVolume = ($volume|Measure-Object -Sum).Sum
    $demand = @($donationDemand,$consumerDemand,$tuitionDemand,$otherDemand)
    for ($i=0; $i -lt 10; $i++) {
        $startContract = $bookContract
        $loss = $startContract*$renewal[$i]*$case.Churn[$i]
        $priceExisting = $startContract*(($renewal[$i]*(1-$case.Churn[$i]))*($contractHike[$i]+$case.PriceSub)+(1-$renewal[$i])*$termHike[$i])
        $newSales = $startContract*$case.New[$i]
        $bookContract = ($startContract-$loss+$priceExisting+$newSales)*(1+$case.RevenueShock[$i])
        for ($j=0; $j -lt $volume.Count; $j++) { $volume[$j] *= (1+$demand[$j][$i])*(1+$case.Attach[$i]) }
        $bookService *= (1+$serviceGrowth[$i])
        $bookVolume = ($volume|Measure-Object -Sum).Sum
        $take *= 1+$case.Price[$i]
        $bookTransaction = $bookVolume*$take
        # Dec 22-31 of prior FY + following FY through Dec 21; extrapolate disclosed Q4 mix.
        $contract = $bookContract + $stub * $q4Revenue.Contract * ($prevContract-$bookContract)/$fy26.Contract
        $transaction = $bookTransaction + $stub * $q4Revenue.Transaction * ($prevTransaction-$bookTransaction)/$fy26.Transaction
        $service = $bookService + $stub * $q4Revenue.Service * ($prevService-$bookService)/$fy26.Service
        $periodVolume = $bookVolume + $stub * ($q4Revenue.Transaction/$grossTransactionFee) * ($prevVolume-$bookVolume)/(($volumeByActivity|Measure-Object -Sum).Sum)
        [pscustomobject]@{ Period=$i+1; FiscalRevenue=$bookContract+$bookTransaction+$bookService; Contract=$contract; Transaction=$transaction; Services=$service
            Revenue=$contract+$transaction+$service; Volume=$periodVolume; Take=$transaction/$periodVolume; Churn=$loss; Price=$priceExisting; New=$newSales }
        $prevContract=$bookContract; $prevTransaction=$bookTransaction; $prevService=$bookService; $prevVolume=$bookVolume
    }
}

function Run-GoingConcern($id,$discount,[string]$mode='Base',[object]$peak=$null) {
    $case = $cases[$id]
    $sales = @(Build-Revenue $case)
    $prior = $opening
    $interestCarry = 0.0
    $taxLoss = $fedLossAvailable
    $unitNetworkCost = $grossTransactionFee*$startingNetworkCostShare
    $expenseRateNames = @('Delivery','Sales','Research','Admin')
    $costIndex = 1.0
    $baselineVolume = ($volumeByActivity|Measure-Object -Sum).Sum
    $previousRevenue = $fy26GuidanceCase
    $rows = for ($i=0;$i -lt 10;$i++) {
        $s = $sales[$i]
        $rev = $s.Revenue
        $costIndex *= 1+$opexGrowth[$i]
        $unitNetworkCost *= 1+$networkInflation[$i]
        $network = $s.Volume*$unitNetworkCost
        $scale = $rev/($fy26GuidanceCase*$costIndex)
        $costs = $case.GrowthElasticity
        $costLine = for ($j=0;$j -lt 4;$j++) {
            $base = $yearEnd26CashCosts[$expenseRateNames[$j]]
            $base*$costIndex*[math]::Pow($scale,$costs[$j]) + $rev*$case.LongAdjustment[$j]*(($i+1)/10)
        }
        $delivery = $costLine[0]+$rev*$case.DeliveryShock[$i]
        $sAndM = $costLine[1]; $rnd=$costLine[2]; $ga=$costLine[3]+$rev*$commonAdversity[$i]+$case.Charges[$i]
        $ppCapex = $rev*$capexSharesPP[$i]
        $softwareCapex = $rev*$case.Software
        $ppDA=[math]::Min($prior.PP+$ppCapex,$prior.PP*0.13+$ppCapex*0.12)
        $softDA=[math]::Min($prior.Software+$softwareCapex,$prior.Software*0.255+$softwareCapex*0.125)
        $acquiredDA = [math]::Min($prior.Acquired,$intAmort[$i])
        if ($i -eq 0) {
            $q4Scale = ($q4Revenue.Values|Measure-Object -Sum).Sum/$fy26GuidanceCase
            $network += $stub*($q4Network-$q4Scale*$network)
            $delivery += $stub*($q4Delivery-$q4Scale*$delivery)
            $sAndM += $stub*($q4Sales-$q4Scale*$sAndM)
            $rnd += $stub*($q4Research-$q4Scale*$rnd)
            $ga += $stub*($q4Admin-$q4Scale*$ga)
            $ppCapex += $stub*($q4Capex[0]-0.25*$ppCapex)
            $softwareCapex += $stub*($q4Capex[1]-0.25*$softwareCapex)
            $ppDA += $stub*($q4DA[0]-0.25*$ppDA)
            $softDA += $stub*($q4DA[1]-0.25*$softDA)
            $acquiredDA += $stub*($q4DA[2]-0.25*$acquiredDA)
        }
        $ar = $rev*(76.214/$fy26GuidanceCase)+$rev*$downturnDaysAR[$i]/365
        $prepaid = $rev*($opening.Prepaid/$fy26GuidanceCase)*0.96
        $ap = ($network+$delivery+0.85*($ppDA+$softDA+$acquiredDA))*0.082
        $accrued=$rev*($opening.Accrued/$fy26GuidanceCase)
        $deferred = $s.Contract*($opening.Deferred/$fy26.Contract)*(1-($case.Churn[$i]-.232)*0.35)
        $wc = $ar+$prepaid-$ap-$accrued-$deferred
        $commission = $s.Contract*$investCommission
        $cloud = $rev*$investCloud
        $da = $ppDA+$softDA+$acquiredDA
        $ebit = $rev-$network-$delivery-$sAndM-$rnd-$ga-$da
        if ($mode -eq 'Peak' -and $s.Period -gt $peak.Period) {
            $ppCapex=$rev*$peak.PPCapex/$peak.Revenue; $softwareCapex=$rev*$peak.SoftwareCapex/$peak.Revenue
            $da=$rev*$peak.DA/$peak.Revenue; $ebit=$rev*$peak.Margin
            $wc=$rev*$peak.WC/$peak.Revenue
        }
        $pp = $prior.PP+$ppCapex-$ppDA
        $soft=$prior.Software+$softwareCapex-$softDA
        $acq=$prior.Acquired-$acquiredDA
        if ($mode -eq 'Peak' -and $s.Period -gt $peak.Period) { $soft += ($ppDA+$softDA+$acquiredDA)-$da }
        $float = $floatIncomeFY26*[math]::Pow($s.Volume/$baselineVolume,0.7)
        $nopat = ($ebit + $float)*(1-$taxRate)
        $growthAdd = [math]::Max(0.0,$nopat)*$termGrowthProvision[$i]
        $growthCapital = $prior.GrowthCapital+$growthAdd
        $other = $commission+$cloud-$prior.Commission-$prior.Cloud+$growthAdd
        $netInvestment = $ppCapex+$softwareCapex-$da+$wc-$prior.WC+$other
        $netBorrow = $L*$netInvestment
        if ($i -lt 3) { $netBorrow = -$case.Paydown[$i] }
        if ($mode -eq 'NoBorrow') { $netBorrow=[math]::Min(0.0,$netBorrow) }
        $interest = $prior.Debt*$case.Rates[$i]
        if ($i -eq 0) { $interest = $prior.Debt*($case.Rates[$i]*(1-$stub)+$periodOneStubInterestRate*$stub) }
        $refi = if ($i -eq 2) { $case.RefiCost } elseif ($id -eq 'E' -and $i -eq 1) { 8.0 } else { 0.0 }
        $pretax = $ebit+$float-$interest-$refi
        $bookTax = [math]::Max(0.0,$pretax)*$taxRate
        $allowable = [math]::Max(0.0,0.30*($ebit+$da+$float))
        $disallowed = [math]::Max(0.0,$interest-$allowable)
        $usableCarry = [math]::Min($interestCarry,[math]::Max(0.0,$allowable-$interest))
        $interestCarry += $disallowed-$usableCarry
        $usedLoss = if ($i -eq 0) { [math]::Min($taxLoss,[math]::Max(0.0,$pretax)*0.80) } else { 0.0 }
        $taxLoss -= $usedLoss
        $cashTax = [math]::Max(0.0,$bookTax+($disallowed-$usableCarry-$usedLoss)*$statutory-$stateCredit[$i]-$acceleratedDeductionTax[$i]+$temporaryReversalTax[$i])
        $netIncome = $pretax-$cashTax
        $ocf = $netIncome-$netInvestment+$netBorrow
        $debt=$prior.Debt+$netBorrow
        $operatingAssets=$minimumCash+$ar+$prepaid+$pp+$soft+$acq+$opening.Goodwill+$commission+$cloud+$growthCapital+[math]::Max(0.0,$leaseAndTaxNetOther)
        $operatingLiabilities=$ap+$accrued+$deferred+[math]::Max(0.0,-$leaseAndTaxNetOther)
        if ($mode -eq 'Peak' -and $s.Period -gt $peak.Period) { $operatingAssets += $wc-($ar+$prepaid-$ap-$accrued-$deferred) }
        $capital=$operatingAssets-$operatingLiabilities
        $equity=$prior.Equity+$netIncome-$ocf
        $check=$capital-$debt-$equity
        if ([math]::Abs($check) -gt 0.000001) { throw "$id period $($s.Period) is out of balance by $check" }
        $sbcMemo = $rev*(0.077-(0.010*($i+1)/10))
        $row=[pscustomobject][ordered]@{
            ID=$id; Period=$s.Period; End=$valuationDate.AddYears($s.Period).ToString('yyyy-MM-dd'); Revenue=$rev; Growth=$rev/$previousRevenue-1
            Contract=$s.Contract; Transaction=$s.Transaction; Services=$s.Services; Volume=$s.Volume; Take=$s.Take; CohortChurn=$s.Churn; CohortPrice=$s.Price; NewAndExpansion=$s.New; FiscalRevenue=$s.FiscalRevenue
            Network=$network; Delivery=$delivery; Selling=$sAndM; Research=$rnd; Admin=$ga; DA=$da; SBCMemo=$sbcMemo; EBIT=$ebit; Margin=$ebit/$rev
            Float=$float; Interest=$interest; RefiFee=$refi; CashTax=$cashTax; BookTax=$bookTax; BookNI=$pretax-$bookTax; NI=$netIncome
            PPCapex=$ppCapex; SoftwareCapex=$softwareCapex; WCInvestment=$wc-$prior.WC; OtherInvestment=$other; GrowthAdd=$growthAdd; NetInvestment=$netInvestment; NetBorrow=$netBorrow; OwnerCF=$ocf; PV=$ocf/[math]::Pow(1+$discount,$s.Period)
            AR=$ar; Prepaid=$prepaid; AP=$ap; Accrued=$accrued; Deferred=$deferred; WC=$wc; PP=$pp; Software=$soft; Acquired=$acq; Goodwill=$opening.Goodwill
            Commission=$commission; Cloud=$cloud; GrowthCapital=$growthCapital; OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities; Capital=$capital; Debt=$debt; Equity=$equity; BalanceCheck=$check
            CovenantDebtProxy=([math]::Max(0.0,$debt-$domesticOperatingCash)/[math]::Max(1.0,$ebit+$da+$sbcMemo+$float))
            CovenantCoverageProxy=($ebit+$da+$sbcMemo+$float)/$interest
        }
        $row
        $prior=$row; $previousRevenue=$rev
    }
    $last=$rows[-1]
    $R = if ($case.Moat) { $moatReturn } else { [double]$discount }
    $terminalNOPAT = ($last.EBIT+$last.Float)*(1+$g)*(1-$taxRate)
    $terminalInterest = $last.Debt*$case.Rates[-1]
    $terminalIncome = ($last.EBIT*(1+$g)+$last.Float*(1+$g)-$terminalInterest)*(1-$taxRate)
    $terminalNet = $g/$R*$terminalNOPAT
    $terminalBorrow = if ($mode -eq 'NoBorrow') { 0.0 } else { $L*$terminalNet }
    $terminalCF=$terminalIncome-$terminalNet+$terminalBorrow
    $terminalCapital=$last.Capital+$terminalNet
    $terminalDebt=$last.Debt+$terminalBorrow
    $terminalEquity=$last.Equity+$terminalIncome-$terminalCF
    if ([math]::Abs($terminalCapital-$terminalDebt-$terminalEquity) -gt 0.000001) {
        throw "$id terminal operating capital does not reconcile to debt and equity."
    }
    $pvTerminal=$terminalCF/($discount-$g)/[math]::Pow(1+$discount,10)
    $pvInterim=($rows|Measure-Object PV -Sum).Sum
    [pscustomobject]@{
        ID=$id; Rows=$rows; R=$R; TerminalReinvestmentShare=$g/$R; TerminalRevenue=$last.Revenue*(1+$g); TerminalEbit=$last.EBIT*(1+$g)
        TerminalNopat=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalNI=$terminalIncome; TerminalNet=$terminalNet; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF
        TerminalCapital=$terminalCapital; TerminalDebt=$terminalDebt; TerminalEquity=$terminalEquity
        PVInterim=$pvInterim; PVTerminal=$pvTerminal; EquityValue=$pvInterim+$pvTerminal+$excess; PerShare=($pvInterim+$pvTerminal+$excess)/$shares
    }
}

function Run-Default($discount) {
    $case=$cases.F
    $elapsedYears=($case.Date-$valuationDate).TotalDays/365.25
    $distressProceeds=$case.EBITDA*$case.Multiple
    $debtClaim=$openingDebt-$case.CumulativeDebtReduction
    $investmentRecovery=$balance.Investments*$case.MinorityRecovery
    $unfloored=$distressProceeds+$investmentRecovery-$debtClaim-$case.PriorityAndCosts
    $unflooredPresent=$unfloored/[math]::Pow(1+$discount,$elapsedYears)
    [pscustomobject]@{ Date=$case.Date; Years=$elapsedYears; EnterpriseProceeds=$distressProceeds; InvestmentRecovery=$investmentRecovery; FinancingClaims=$debtClaim
        OtherSeniorClaimsAndCosts=$case.PriorityAndCosts; Unfloored=$unfloored; PVUnfloored=$unflooredPresent; UnflooredPerShare=$unflooredPresent/$shares
        PerShare=[math]::Max(0.0,$unflooredPresent)/$shares; BreakEvenEnterpriseMultiple=($debtClaim+$case.PriorityAndCosts-$investmentRecovery)/$case.EBITDA }
}

$analysis=[ordered]@{}
$scenarios = foreach ($id in $cases.Keys) {
    $case=$cases[$id]
    if ($id -eq 'F') {
        $val=Run-Default $r
        $analysis[$id]=$val
        [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.P; Value=$val.PerShare; Minus100=(Run-Default ($r-[decimal]0.01)).PerShare
            Plus100=(Run-Default ($r+[decimal]0.01)).PerShare; NoBorrow=$val.PerShare; Peak=$val.PerShare }
        continue
    }
    $val = Run-GoingConcern $id $r
    $peakRow=$val.Rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $analysis[$id]=$val
    [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.P; Value=$val.PerShare; Minus100=(Run-GoingConcern $id ($r-[decimal]0.01)).PerShare
        Plus100=(Run-GoingConcern $id ($r+[decimal]0.01)).PerShare; NoBorrow=(Run-GoingConcern $id $r 'NoBorrow').PerShare
        Peak=(Run-GoingConcern $id $r 'Peak' $peakRow).PerShare }
}
$weighted=($scenarios|ForEach-Object {$_.Probability*$_.Value}|Measure-Object -Sum).Sum
$tylerCapital=(($tyler.Equity25+$tyler.Debt25-$tyler.CashInvest25)+($tyler.Equity24+$tyler.Debt24-$tyler.CashInvest24))/2
$tylerRoi=(($tyler.EBIT+$tyler.AcquiredAmort)*(1-$taxRate))/$tylerCapital
$summary=[pscustomobject]@{ ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); R=$r; Shares=$shares; L=$L; SeptemberOperatingCapital=$septemberBookCapital
    GrossSeptemberDebt=$grossSeptemberDebt; OpeningGrossDebt=$openingDebt; CashAtValuation=$valuationCash; ExcessCash=$valuationCashExcess; ExcessInvestment=$excessInvestments; TotalExcess=$excess; Weighted=$weighted
    ElapsedQ4=$elapsed; PreValuationBlockInterest=$preBlockDecGrossInterest; OtherRevolver=$otherBankRevolverChange; Q4Ebit=$q4FY26Ebit; Q4Fcf=$q4Fcf; Q4WC=$q4WCDelta
    FY26Contract=$fy26.Contract; FY26Transaction=$fy26.Transaction; FY26Services=$fy26.Service; TylerAverageCapital=$tylerCapital; TylerAdjustedROIC=$tylerRoi }

if ($MyInvocation.InvocationName -ne '.') {
    $summary|Format-List
    $opening|Out-Host
    $scenarios|Format-Table -AutoSize
    foreach ($id in $cases.Keys) {
        if ($id -eq 'F') { $analysis[$id] | Format-List; continue }
        $analysis[$id].Rows | Select-Object ID,Period,Revenue,Margin,NI,NetInvestment,NetBorrow,Debt,OwnerCF,CovenantDebtProxy | Format-Table -AutoSize
        $analysis[$id] | Select-Object ID,R,TerminalReinvestmentShare,TerminalRevenue,TerminalNopat,TerminalInterest,TerminalNI,TerminalNet,TerminalBorrow,TerminalCF,PVInterim,PVTerminal,PerShare | Format-List
    }
}
