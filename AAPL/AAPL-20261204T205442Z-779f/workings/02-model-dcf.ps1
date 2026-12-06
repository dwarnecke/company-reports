param([switch]$Export, [string]$Override, [decimal]$InputValue)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$DiscountRate = $Treasury + $ERP
$BookOperatingCapital = $BookEquity + $DebtSept - ($CashAndSecurities - $MinimumCash)
$DebtShare = $DebtSept / ($BookOperatingCapital + $OpeningEarnedResearch)
$OpeningOtherNet = $BookOperatingCapital - $OpeningWC - $OpeningPPE - $OpeningIntangibles - $MinimumCash
$AnchorPeriod = @(1,3,5,8,10)
$MemoryPenalty = [decimal[]]@(0.027,0.029,0.012,0.005,0.002,0,0,0,0,0)
$StockRatio = [decimal[]]@(0.064,0.060,0.052,0.049,0.046,0.044,0.043,0.042,0.042,0.042)
$VendorRatio = [decimal[]]@(0.181,0.178,0.171,0.165,0.162,0.16,0.159,0.158,0.157,0.156)
$BookRefi = [decimal[]]@(0,0.11,0.24,0.32,0.38,0.44,0.50,0.56,0.62,0.68)
$CapacityFade = [decimal[]]@(0,0,0,0,0,0,0,0.25,0.60,1)
$TaxCreditUse = [decimal[]]@(0.6,0.5,0.35,0.25,0.15,0,0,0,0,0)
$TaxCashTiming = [decimal[]]@(1.5,0.8,0.35,0,0,0,0,0,0,0)
$GeoNames = @('Americas','Europe','GreaterChina','Japan','RestAPAC')

function AmountAt($knots, [int]$period) {
    for ($index=1; $index -lt $AnchorPeriod.Count; $index++) {
        if ($period -le $AnchorPeriod[$index]) {
            $weight = [decimal]($period - $AnchorPeriod[$index-1]) / ($AnchorPeriod[$index]-$AnchorPeriod[$index-1])
            return [decimal]$knots[$index-1] + $weight * ([decimal]$knots[$index]-[decimal]$knots[$index-1])
        }
    }
    throw "Period $period is outside the forecast."
}

function Total($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-FirstPeriod {
    $fy27Q1 = [decimal[]]@(0,0,0,0,0)
    $fy27Q1[4] = $Fiscal26[0][4]*(1+$Fiscal27HolidayServices)
    $target = (Total $Fiscal26[0])*(1+$Fiscal27Midpoint)
    $unscaled = [decimal]0
    for ($n=0;$n -lt 4;$n++) { $unscaled += $Fiscal26[0][$n]*$Fiscal27HolidayHardwareTilt[$n] }
    for ($n=0;$n -lt 4;$n++) {
        ,$fy27Q1[$n] = $Fiscal26[0][$n]*$Fiscal27HolidayHardwareTilt[$n]*($target-$fy27Q1[4])/$unscaled
    }
    $legs = @(
        ,$fy27Q1
        ,[decimal[]]@(0,0,0,0,0)
        ,[decimal[]]@(0,0,0,0,0)
        ,[decimal[]]@(0,0,0,0,0)
        ,[decimal[]]@(0,0,0,0,0)
    )
    for ($leg=1;$leg -le 3;$leg++) {
        for ($n=0;$n -lt 5;$n++) { $legs[$leg][$n] = $Fiscal26[$leg][$n]*$Fiscal27Rest[$leg-1][$n] }
    }
    for ($n=0;$n -lt 5;$n++) { $legs[4][$n] = $fy27Q1[$n]*$Fiscal28Holiday[$n]*[decimal]98/91 }

    $parts = [decimal[]]@(0,0,0,0,0)
    $bridge = for ($leg=0;$leg -lt 5;$leg++) {
        $days = [decimal]$StubDays[$leg]/$FiscalDays[$leg]
        for ($n=0;$n -lt 5;$n++) { $parts[$n] += $legs[$leg][$n]*$days }
        $legRevenue = Total $legs[$leg]
        [pscustomobject]@{
            Leg=@('FY27Q1','FY27Q2','FY27Q3','FY27Q4','FY28Q1')[$leg]
            Days=$StubDays[$leg]; FullDays=$FiscalDays[$leg]; QuarterRevenue=$legRevenue
            IncludedRevenue=$legRevenue*$days; IncludedGrossProfit=$legRevenue*$LegGrossMargin[$leg]*$days
            IncludedServicesGross=$legs[$leg][4]*$LegServicesMargin[$leg]*$days
            IncludedRD=$LegOperatingExpenses[$leg]*$LegRDShare[$leg]*$days
            IncludedSGA=$LegOperatingExpenses[$leg]*(1-$LegRDShare[$leg])*$days
        }
    }
    $gp = Total $bridge.IncludedGrossProfit
    $servicesGP = Total $bridge.IncludedServicesGross
    return @{
        Rev=$parts
        RD=(Total $bridge.IncludedRD); SGandA=(Total $bridge.IncludedSGA)
        ServiceMargin=($servicesGP/$parts[4]); ProductMargin=(($gp-$servicesGP)/((Total $parts)-$parts[4]))
        Bridge=$bridge
    }
}

function Get-OperatingResult($scenario, [int]$period, $opt) {
    $v = @{}
    foreach ($key in $scenario.Keys) {
        if ($scenario[$key] -is [array]) { $v[$key] = AmountAt $scenario[$key] $period }
    }

    $weight = [decimal]($period-1)/9
    $phoneYears = $v.Years*(1+($opt.PhoneCycles-1)*$weight)
    $phoneUnits = $v.Phones/$phoneYears*$v.NewMix+$v.NewBuyer
    if ($scenario.Name -eq 'Foundry Supply Severed') {
        $phoneUnits += ($opt.Recovery-1)*($v.Phones/$phoneYears*$v.NewMix)*$weight
    }
    if ($scenario.Name -eq 'China Ecosystem Fractures') {
        $phoneUnits += ($opt.China-1)*[decimal]35*$weight
    }
    $phonePrice = $v.PhonePrice*(1+($opt.PhoneASP-1)*$weight)
    $market = (AmountAt $GlobalMarket $period)*$v.Market
    $priceFactor = 1+($opt.OtherDeviceASP-1)*$weight

    $macBase = AmountAt @(145,152,164,176,186) $period
    $macUnits = ($macBase/(AmountAt @(6.30,6.35,6.28,6.25,6.25) $period)*[decimal]0.87+(AmountAt @(5,5,6,6.5,7) $period))*$v.Devices
    $macPrice = (AmountAt @(1510,1535,1600,1710,1775) $period)*$priceFactor
    $padBase = AmountAt @(240,246,263,274,286) $period
    $padUnits = ($padBase/(AmountAt @(6.10,6.15,6.20,6.20,6.20) $period)*[decimal]0.88+9)*$v.Devices
    $padPrice = (AmountAt @(615,635,660,700,725) $period)*$priceFactor
    $wearUnits = $v.Phones*(AmountAt @(.081,.083,.087,.089,.091) $period)*$v.Devices
    $wearPrice = (AmountAt @(270,278,285,295,306) $period)*$priceFactor
    $homeSales = (AmountAt @(6.6,7.0,7.5,8.3,9.0) $period)*$v.Devices*$priceFactor

    $cloud = $v.Accounts*$v.CloudAttach*$v.CloudPrice
    $media = $v.Accounts*$v.PaidAttach*$v.PaidPrice*(1+($opt.PaidAttach-1)*$weight)
    $otherService = $v.Accounts*$v.OtherARPU
    $apps = $v.Accounts*$v.AppSpend*$v.AppTake*(1+($opt.App-1)*$weight)
    $search = $v.Accounts*$v.SearchARPU*(1+($opt.Search-1)*$weight)
    $services = $cloud+$media+$otherService+$apps+$search
    $serviceGross = $cloud*[decimal]0.68+$media*[decimal]0.59+$otherService*[decimal]0.72+$apps*[decimal]0.94+$search*[decimal]0.985
    $serviceGross -= $services*($v.Compute+$opt.ServicesCost*$weight)

    $category = [decimal[]]@(($phoneUnits*$phonePrice/1000),($macUnits*$macPrice/1000),($padUnits*$padPrice/1000),($wearUnits*$wearPrice/1000+$homeSales),$services)
    $income = Total $category
    $productRevenue = $income-$services
    $productMargin = $v.HardwareBase - $MemoryPenalty[$period-1] + $opt.ProductGM*$weight
    $productMargins = [decimal[]]@(($productMargin+[decimal]0.018),($productMargin-[decimal]0.028),($productMargin-[decimal]0.052),($productMargin-[decimal]0.053))
    $rd = $income*($v.RD+$opt.RnD*$weight)
    $ga = $income*$v.GA

    if ($period -eq 1) {
        $category = $FirstPeriod.Rev
        $income = Total $category
        $services = $category[4]
        $productRevenue = $income-$services
        $serviceFactor = $services/($cloud+$media+$otherService+$apps+$search)
        $cloud *= $serviceFactor
        $media *= $serviceFactor
        $otherService *= $serviceFactor
        $apps *= $serviceFactor
        $search *= $serviceFactor
        $serviceGross = $services*$FirstPeriod.ServiceMargin
        $productMargins = [decimal[]]@($FirstPeriod.ProductMargin,$FirstPeriod.ProductMargin,$FirstPeriod.ProductMargin,$FirstPeriod.ProductMargin)
        $rd = $FirstPeriod.RD
        $ga = $income*$v.GA
        $phoneUnits = $category[0]*1000/$phonePrice
        $macUnits = $category[1]*1000/$macPrice
        $padUnits = $category[2]*1000/$padPrice
        $wearUnits = ($category[3]-$homeSales)*1000/$wearPrice
    }

    $alloc = [decimal[]]@(0,0,0,0,0)
    $regionalGross = [decimal[]]@(0,0,0,0,0)
    $regionalContribution = [decimal[]]@(0,0,0,0,0)
    $productGross = [decimal]0
    $chinaIndex = $v.ChinaMix
    if ($scenario.Name -eq 'China Ecosystem Fractures') { $chinaIndex *= (1+($opt.China-1)*$weight) }

    for ($n=0;$n -lt 5;$n++) {
        $categoryGross = $category[$n]*$serviceGross/$services
        if ($n -lt 4) {
            $categoryGross = $category[$n]*$productMargins[$n]
            $productGross += $categoryGross
        }
        $weights = [decimal[]]$RegionShares[$n].Clone()
        $weights[2] *= $chinaIndex
        $weights[1] *= (1+[decimal]0.045*$weight)
        $weights[4] *= (1+[decimal]0.035*$weight)
        $weightsSum = Total $weights
        for ($region=0;$region -lt 5;$region++) {
            $alloc[$region] += $category[$n]*$weights[$region]/$weightsSum
            $regionalGross[$region] += $categoryGross*$weights[$region]/$weightsSum
        }
    }
    $sellingCost = [decimal]0
    for ($region=0;$region -lt 5;$region++) {
        $localSelling = $alloc[$region]*$RegionSalesCost[$region]*$v.SalesScale
        if ($period -eq 1) { $localSelling = ($FirstPeriod.SGandA-$ga)*$alloc[$region]/$income }
        $sellingCost += $localSelling
        $regionalContribution[$region] = $regionalGross[$region]-$localSelling
    }

    $productsCOGS = $productRevenue-$productGross
    # Allocate modeled unit costs across inputs for inspection. Ratios are
    # estimates; the incremental memory penalty is explicitly scenario-wide.
    $memoryCost = $productRevenue*([decimal]0.078+$MemoryPenalty[$period-1])
    $siliconAndDisplay = $productRevenue*[decimal]0.27
    $assemblyAndFreight = $productRevenue*[decimal]0.115
    $otherProductCost = $productsCOGS-$memoryCost-$siliconAndDisplay-$assemblyAndFreight
    return @{
        Rev=$income; EBIT=($productGross+$serviceGross-$rd-$ga-$sellingCost)
        Category=$category; ProductsCOGS=$productsCOGS; ProductGross=$productGross; ServicesGross=$serviceGross
        RD=$rd; GA=$ga; Sales=$sellingCost; Memory=$memoryCost; SiliconDisplay=$siliconAndDisplay; AssemblyFreight=$assemblyAndFreight; ProductOtherCost=$otherProductCost; PhoneUnits=$phoneUnits; PhonePrice=$phonePrice; PhoneShare=($phoneUnits/$market); PhoneMarket=$market
        MacUnits=$macUnits; MacASP=$macPrice; iPadUnits=$padUnits; iPadASP=$padPrice; WearEvents=$wearUnits; WearASP=$wearPrice
        Cloud=$cloud; Paid=$media; OtherServices=$otherService; Apps=$apps; Search=$search; Accounts=$v.Accounts
        Geo=$alloc; GeoContribution=$regionalContribution
        CapRatio=($v.Cap*$opt.Capex); DARatio=$v.DA; License=$v.License; Prepay=$v.Prepay; Stock=$v.Stock
    }
}

function Run-Outcome([string]$id, $opt, [decimal]$rate, [switch]$NoNewDebt, [switch]$Freeze) {
    $scenario = $Case[$id]
    $loanShare = $DebtShare
    if ($NoNewDebt) { $loanShare = [decimal]0 }
    $return = $rate
    if ($scenario.Moat) { $return = $opt.R }
    $termTax = $opt.Tax
    $excess = $CashAndSecurities+$NovemberProceeds-$NovemberRetirement-$NovemberDividend-$MinimumCash-$OpeningDeductions+$opt.CashStub
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $debt = $OpeningDebt
    $wc = $OpeningWC
    $cash = $MinimumCash
    $ppe = $OpeningPPE
    $intangibleAssets = $OpeningIntangibles
    $supplierAssets = [decimal]0
    $equity = $BookOperatingCapital - $OpeningDebt
    $lastSales = [decimal]478.834
    $last = $null
    $anchor = $null
    $rows = for ($period=1;$period -le 10;$period++) {
        $o = Get-OperatingResult $scenario $period $opt
        $revenue = $o.Rev
        $ebit = $o.EBIT
        $coreWC = $o.Rev*[decimal]0.0915 + $o.ProductsCOGS*$VendorRatio[$period-1] + $o.ProductsCOGS*$StockRatio[$period-1]*$o.Stock*$opt.Inventory
        $coreWC -= ($o.ProductsCOGS+$o.Category[4]-$o.ServicesGross)*[decimal]0.335 + $o.Category[4]*[decimal]0.120
        $requiredCash = $revenue*$MinimumCash/[decimal]478.834
        $capex = $revenue*$o.CapRatio
        $da = $revenue*$o.DARatio
        if ($period -eq 7) {
            $anchor = @{Margin=$ebit/$revenue; Cap=$capex/$revenue; DA=$da/$revenue; WC=$coreWC/$revenue}
        }
        if ($Freeze -and $period -gt 7) {
            $ebit = $revenue*$anchor.Margin
            $capex = $revenue*$anchor.Cap
            $da = $revenue*$anchor.DA
            $coreWC = $revenue*$anchor.WC
        }
        $wcInvestment = $coreWC-$wc+$requiredCash-$cash
        $licensePayments = $revenue*$o.License*$opt.OtherInvestment
        $capacityPayments = $revenue*$o.Prepay*$opt.OtherInvestment
        $naturalOther = $licensePayments+$capacityPayments
        $steadyInvestment = $opt.G/$return*$ebit*(1-$termTax)
        $extraCapacity = $CapacityFade[$period-1]*($steadyInvestment-($capex-$da+$wcInvestment+$naturalOther))
        $other = $naturalOther+$extraCapacity
        $investment = $capex-$da+$wcInvestment+$other
        $borrowing = $loanShare*$investment
        $refiWeight = $BookRefi[$period-1]
        $rateOnOpening = [decimal]0.032*(1-$refiWeight)+$opt.DebtCost*$refiWeight
        $oldDebt = $debt
        $interest = $oldDebt*$rateOnOpening
        $pretax = $ebit-$interest
        $cashTaxRate = $termTax - [decimal]0.009*(1-[decimal]($period-1)/9)
        $tax = $pretax*$cashTaxRate+$TaxCashTiming[$period-1]-$TaxCreditUse[$period-1]
        $netIncome = $pretax-$tax
        $flow = $netIncome-$investment+$borrowing
        $debt += $borrowing
        $equity += $netIncome-$flow
        $cash = $requiredCash
        $wc = $coreWC
        $ppe += $capex-$da*[decimal]0.66
        $intangibleAssets += $licensePayments-$da*[decimal]0.34
        $supplierAssets += $capacityPayments+$extraCapacity
        $assetsNet = $ppe+$intangibleAssets+$supplierAssets+$wc+$cash+$OpeningOtherNet
        $difference = $assetsNet-$debt-$equity
        if ([Math]::Abs([decimal]$difference) -gt [decimal]0.000000001) { throw "Unbalanced $id P$period ($difference)" }
        if ($ppe -lt 0 -or $intangibleAssets -lt 0 -or $debt -lt 0) { throw "Negative balance sheet component $id P$period" }

        $discountFactor *= 1+$rate
        $pvPeriod = $flow/$discountFactor
        $pv += $pvPeriod
        $row = [ordered]@{
            ID=$id; Period=$period; Revenue=$revenue; Growth=($revenue/$lastSales-1); EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$other
            NetInvestment=$investment; Borrowing=$borrowing; OwnerCF=$flow; PV=$pvPeriod
            PPE=$ppe; Intangibles=$intangibleAssets; CapacityAssets=$supplierAssets; WC=$wc; OperatingCash=$cash
            OtherNetOperating=$OpeningOtherNet; NetAssets=$assetsNet; BookDebt=$debt; BookEquity=$equity; BalanceDifference=$difference
            PhoneRevenue=$o.Category[0]; MacRevenue=$o.Category[1]; iPadRevenue=$o.Category[2]; WearHomeRevenue=$o.Category[3]; Services=$o.Category[4]
            PhoneUnits=$o.PhoneUnits; PhoneASP=$o.PhonePrice; PhoneShare=$o.PhoneShare; Market=$o.PhoneMarket
            MacUnits=$o.MacUnits; MacASP=$o.MacASP; iPadUnits=$o.iPadUnits; iPadASP=$o.iPadASP; WearEvents=$o.WearEvents; WearASP=$o.WearASP
            Cloud=$o.Cloud; PaidMediaCare=$o.Paid; OtherServices=$o.OtherServices; Apps=$o.Apps; Search=$o.Search; Accounts=$o.Accounts
            ProductGross=$o.ProductGross; ServicesGross=$o.ServicesGross; RD=$o.RD; SalesExpense=$o.Sales; GA=$o.GA
            Memory=$o.Memory; SiliconDisplay=$o.SiliconDisplay; AssemblyFreight=$o.AssemblyFreight; ProductOtherCost=$o.ProductOtherCost; LicensePayments=$licensePayments; CapacityPayments=($capacityPayments+$extraCapacity)
        }
        for ($n=0;$n -lt $GeoNames.Count;$n++) {
            $row[$GeoNames[$n]] = $o.Geo[$n]
            $row[$GeoNames[$n]+'Contribution'] = $o.GeoContribution[$n]
        }
        $last = [pscustomobject]$row
        $lastSales = $revenue
        $last
    }

    $termRevenue = $last.Revenue*(1+$opt.G)
    $termEBIT = $termRevenue*$last.Margin
    $termInterest = $debt*$opt.DebtCost
    $termNOPAT = $termEBIT*(1-$termTax)
    $termInvestment = $opt.G/$return*$termNOPAT
    $termNet = ($termEBIT-$termInterest)*(1-$termTax)
    $termFlow = $termNet-$termInvestment+$loanShare*$termInvestment
    $terminal = $termFlow/($rate-$opt.G)
    $pvTerminal = $terminal/$discountFactor
    $raw = ($pv+$pvTerminal+$excess)/$Shares
    return [pscustomobject]@{
        ID=$id; Name=$scenario.Name; P=[decimal]$scenario.P; Rows=$rows; G=$opt.G; Rate=$rate; R=$return
        Reinvested=$opt.G/$return; TermRevenue=$termRevenue; TermEBIT=$termEBIT; TermInterest=$termInterest; TermNOPAT=$termNOPAT; TermNet=$termNet
        TermInvestment=$termInvestment; TermBorrow=$loanShare*$termInvestment; TermFlow=$termFlow; Terminal=$terminal
        PVForecast=$pv; PVTerminal=$pvTerminal; ExcessAssets=$excess; Unfloored=$raw; Value=[Math]::Max([decimal]0,$raw)
        Rev5=$rows[4].Revenue; Rev10=$last.Revenue; Gap5=($rows[4].Revenue/$scenario.Size5-1); Gap10=($last.Revenue/$scenario.Size10-1)
        EndMargin=$last.Margin; EndGrowth=$last.Growth; EndCapexRatio=($last.Capex/$last.Revenue)
    }
}

function Get-Weighted($options) {
    $sum = [decimal]0
    foreach ($id in $Case.Keys) {
        $value = Run-Outcome $id $options $DiscountRate
        $sum += $value.Value*$value.P
    }
    return $sum
}
function Copy-Options($source) {
    $copy = [ordered]@{}
    foreach ($key in $source.Keys) { $copy[$key] = $source[$key] }
    return $copy
}

$testRate = [decimal]0.10
$testFactor = (1+$testRate)*(1+$testRate)
if (([decimal]121/$testFactor) -ne 100 -or (AmountAt @(10,30,50,80,100) 4) -ne 40) { throw 'Known calculation failed' }
$FirstPeriod = Get-FirstPeriod
if ((Total $StubDays) -ne 365) { throw 'Invalid period-one day bridge' }
if ($Override) {
    if (-not $Options.Contains($Override)) { throw "Invalid override $Override" }
    $Options[$Override] = $InputValue
    "$Override=$InputValue weighted value: $(Get-Weighted $Options)"
    exit
}

$base = foreach ($id in $Case.Keys) { Run-Outcome $id $Options $DiscountRate }
$summary = foreach ($value in $base) {
    $id = $value.ID
    [pscustomobject]@{
        ID=$id; Name=$value.Name; Probability=$value.P; Value=$value.Value; Unfloored=$value.Unfloored
        Revenue5=$value.Rev5; Revenue10=$value.Rev10; Gap5=$value.Gap5; Gap10=$value.Gap10
        ENDGM=$value.EndMargin; ENDGrowth=$value.EndGrowth; EndCapex=$value.EndCapexRatio
        PVForecast=$value.PVForecast; PVTerminal=$value.PVTerminal; Excess=$value.ExcessAssets
        Minus100=(Run-Outcome $id $Options ($DiscountRate-[decimal]0.01)).Value
        Plus100=(Run-Outcome $id $Options ($DiscountRate+[decimal]0.01)).Value
        NoBorrow=(Run-Outcome $id $Options $DiscountRate -NoNewDebt).Value
        Freeze=(Run-Outcome $id $Options $DiscountRate -Freeze).Value
        R=$value.R; Reinvested=$value.Reinvested; TermRevenue=$value.TermRevenue; TermEBIT=$value.TermEBIT; TermInterest=$value.TermInterest
        TermNOPAT=$value.TermNOPAT; TermNet=$value.TermNet; TermInvestment=$value.TermInvestment; TermBorrow=$value.TermBorrow; TermFlow=$value.TermFlow; Terminal=$value.Terminal
    }
}
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($value in $base) { $weighted += $value.Value*$value.P; $totalProbability += $value.P }
if ($totalProbability -ne 1) { throw 'Probability does not sum to 1' }
$ranked = foreach ($key in $Tests.Keys) {
    $trial = Copy-Options $Options
    $low = [decimal]$Tests[$key][0]
    $high = [decimal]$Tests[$key][1]
    $trial[$key] = $low
    $valueLow = Get-Weighted $trial
    $trial[$key] = $high
    $valueHigh = Get-Weighted $trial
    [pscustomobject]@{Assumption=$key; Base=$Options[$key]; Low=$low; High=$high; LowValue=$valueLow; HighValue=$valueHigh; Span=[Math]::Abs([decimal]($valueHigh-$valueLow))}
}
$ranked = $ranked | Sort-Object -Property Span -Descending
$priorCapital = $PriorDebt+$PriorEquity-$PriorCashAndSecurities+$MinimumCash+$PriorEarnedResearch
$openingCapital = $BookOperatingCapital+$OpeningEarnedResearch
$economicOperatingIncome = [decimal]155.014+$OpeningEarnedResearch-$PriorEarnedResearch
$roic = $economicOperatingIncome*(1-[decimal]0.17)/(($priorCapital+$openingCapital)/2)
'Discount rate {0:P4}; L {1:P6}; adjusted IC {2:N4}; opening debt {3:N4}; excess {4:N4}; FY26 adjusted ROIC {5:P2}' -f $DiscountRate,$DebtShare,$openingCapital,$OpeningDebt,$base[0].ExcessAssets,$roic
'Weighted value {0:N6}' -f $weighted
$summary | Select-Object ID, @{N='Value';E={'{0:N2}' -f $_.Value}}, @{N='P5';E={'{0:N1}' -f $_.Revenue5}}, @{N='P10';E={'{0:N1}' -f $_.Revenue10}}, @{N='P10GM';E={'{0:P2}' -f $_.ENDGM}}, @{N='P10Growth';E={'{0:P2}' -f $_.ENDGrowth}}, @{N='LowRate';E={'{0:N2}' -f $_.Minus100}}, @{N='HighRate';E={'{0:N2}' -f $_.Plus100}}, @{N='NoBorrow';E={'{0:N2}' -f $_.NoBorrow}}, @{N='Freeze';E={'{0:N2}' -f $_.Freeze}} | Format-Table -AutoSize
$ranked | Select-Object Assumption,Base,Low,High,@{N='LowValue';E={'{0:N2}' -f $_.LowValue}},@{N='HighValue';E={'{0:N2}' -f $_.HighValue}},@{N='Span';E={'{0:N2}' -f $_.Span}} | Format-Table -AutoSize

if ($Export) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation -Encoding UTF8
    $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-ranked-assumptions.csv') -NoTypeInformation -Encoding UTF8
    $FirstPeriod.Bridge | Export-Csv (Join-Path $PSScriptRoot '02-model-period-one.csv') -NoTypeInformation -Encoding UTF8
    $base | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation -Encoding UTF8
}




