[CmdletBinding()]
param([switch]$WriteSchedules)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-assumptions.ps1')

function Max-Decimal([decimal]$a, [decimal]$b) {
    if ($a -ge $b) { return $a }
    return $b
}
function Min-Decimal([decimal]$a, [decimal]$b) {
    if ($a -le $b) { return $a }
    return $b
}
function Get-Curve([int]$year, [int[]]$x, [decimal[]]$y) {
    for ($index = 1; $index -lt $x.Count; $index++) {
        if ($year -le $x[$index]) {
            $fraction = [decimal]($year - $x[$index - 1]) / [decimal]($x[$index] - $x[$index - 1])
            return $y[$index - 1] + $fraction * ($y[$index] - $y[$index - 1])
        }
    }
    return $y[$y.Count - 1]
}
function Get-CostRatio([int]$year, [decimal[]]$ratios) {
    Get-Curve $year @(1,3,6,10) $ratios
}
function Format-Number([decimal]$amount, [int]$places = 2) {
    $amount.ToString("F$places", [cultureinfo]::InvariantCulture)
}

$check = [decimal]1
foreach ($period in 1..2) { $check *= ([decimal]1 + [decimal]0.10) }
if (([decimal]121 / $check) -ne [decimal]100) { throw 'Known calculation failed.' }

$spaceBookExcess = $spaceCashAndSecurities + $spaceLongTermBonds - $spaceMinCash + $spaceDigitalBook
$spaceLatestIC = $spaceBookDebt + $spaceEquity - $spaceBookExcess
$leverage = $spaceBookDebt / $spaceLatestIC
$stubCashFlow = $stubNetIncome + $stubDA - $stubCapex - $stubWCInvestment - $stubOther + $stubNetDebt
$spaceDigitalAtValuation = $bitcoinSpot*$spaceBitcoinUnits/[decimal]1000000000
$spaceExcess = $spaceBookExcess - $spaceDigitalBook + $spaceDigitalAtValuation + $stubCashFlow - ($spaceDigitalAtValuation - $spaceDigitalBasis) * $federalRate
$teslaBookExcess = $teslaCashAndSecurities - $teslaMinCash + $teslaDigital
$teslaDigitalAtValuation = $bitcoinSpot*$teslaBitcoinUnits/[decimal]1000000000
$teslaExcess = $teslaBookExcess - $teslaDigital + $teslaDigitalAtValuation - $teslaStubCashUse - ($teslaDigitalAtValuation - $teslaDigitalBasis) * $federalRate
$spaceOpen = @{
    Cash=$spaceMinCash; WC=($spaceWC + $stubWCInvestment)
    K=($spaceNetAssets + $stubCapex - $stubDA + $stubOther)
    Other=($spaceLatestIC - $spaceMinCash - $spaceWC - $spaceNetAssets - $spaceGoodwill)
    Goodwill=$spaceGoodwill; Debt=($spaceBookDebt + $stubNetDebt)
    Equity=($spaceLatestIC - $spaceBookDebt + $stubCapex - $stubDA + $stubOther + $stubWCInvestment - $stubNetDebt)
}
$teslaOpen = @{
    Cash=$teslaMinCash; WC=$teslaWC; K=($teslaNetAssets + $teslaStubCashUse - $teslaAutoABS)
    Other=($teslaBookDebt + $teslaEquity - $teslaBookExcess - $teslaSpaceXInvestmentBook - $teslaMinCash - $teslaWC - $teslaNetAssets - $teslaEnergyABS)
    Goodwill=[decimal]0; Debt=($teslaBookDebt - $teslaAutoABS - $teslaEnergyABS)
    Equity=($teslaEquity - $teslaBookExcess - $teslaSpaceXInvestmentBook + $teslaStubCashUse)
}

function Get-FirstPeriod([string]$id) {
    $totals = @{Space=[decimal]0; Connectivity=[decimal]0; Compute=[decimal]0; Apps=[decimal]0; Ads=[decimal]0}
    $blocks = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt $months.Count; $i++) {
        $salesSpace = $p1LaunchCount[$i] * $p1LaunchYield[$i] + $p1Development[$i]
        $salesConn = $p1Lines[$i] * $p1ARPU[$i] * $months[$i] / [decimal]1000 + $p1ConnectivityOther[$i]
        $salesCompute = $p1ComputeGW[$id][$i] * $p1ComputePrice[$id][$i] * $months[$i]
        $appFactor = if ($id -eq 'C' -and $i -gt 0) { [decimal]1.12 } else { [decimal]1 }
        $apps = $p1Apps[$i] * $appFactor
        $totals.Space += $salesSpace
        $totals.Connectivity += $salesConn
        $totals.Compute += $salesCompute
        $totals.Apps += $apps
        $totals.Ads += $p1XAds[$i]
        $blocks.Add([pscustomobject]@{
            Period=$i; Space=$salesSpace; Connectivity=$salesConn; Compute=$salesCompute
            AppsAndAds=($apps + $p1XAds[$i]); Total=($salesSpace + $salesConn + $salesCompute + $apps + $p1XAds[$i])
        })
    }
    return @{Totals=$totals; Blocks=$blocks}
}

function Get-OperatingPlan([string]$id) {
    $group = $caseInputs[$id]
    $hasTesla = $id -in @('F','T')
    $hasSpace = $id -ne 'T'
    $spaceID = if ($id -eq 'F') { 'A' } else { $id }
    $growth = if ($id -eq 'T') { [decimal]0.030 } else { $group.Growth }
    $lastStep = [decimal]1 + $growth + [decimal]0.008
    $plan = [System.Collections.Generic.List[object]]::new()
    if ($hasSpace) {
        $caseData = $caseInputs[$spaceID]
        $first = Get-FirstPeriod $spaceID
        $avgLines = [decimal]0
        $lineMonths = [decimal]0
        $count = [decimal]0
        $launchSales = [decimal]0
        $development = [decimal]0
        $otherConn = [decimal]0
        $gws = [decimal]0
        for ($i=0; $i -lt $months.Count; $i++) {
            $avgLines += $p1Lines[$i]*$months[$i]/[decimal]12
            $lineMonths += $p1Lines[$i]*$months[$i]*$p1ARPU[$i]
            $count += $p1LaunchCount[$i]
            $launchSales += $p1LaunchCount[$i]*$p1LaunchYield[$i]
            $development += $p1Development[$i]
            $otherConn += $p1ConnectivityOther[$i]
            $gws += $p1ComputeGW[$spaceID][$i]*$months[$i]/[decimal]12
        }
        $spaceFirstDrivers = [decimal[]]($count,($launchSales/$count),$development,$avgLines,($lineMonths/($avgLines*[decimal]12)),
            $otherConn,$gws,($first.Totals.Compute/$gws),($first.Totals.Apps*[decimal]2),500,$first.Totals.Ads,0,0)
    }
    if ($hasTesla) {
        $cars = [decimal]0
        $carsRevenue = [decimal]0
        $storage = [decimal]0
        $storageRevenue = [decimal]0
        $services = [decimal]0
        foreach ($block in $teslaP1) {
            $cars += $block[0]; $carsRevenue += $block[0]*$block[1]
            $storage += $block[2]; $storageRevenue += $block[2]*$block[3]
            $services += $block[4]
        }
        $teslaFirstDrivers = [decimal[]]($cars,($carsRevenue/$cars),$storage,($storageRevenue/$storage),$services)
    }

    foreach ($year in 1..10) {
        $space = $conn = $cloud = $apps = $ads = $orbit = $tesla = $cloudGW = [decimal]0
        $gross = $rd = $sga = $sbc = $teslaEBIT = $connEBIT = [decimal]0
        $teslaDAAmount = $teslaCapexAmount = $teslaWCAmount = $interco = $synergy = [decimal]0
        $actualDrivers = @{}
        if ($hasSpace) {
            $driver = [decimal[]]::new($driverNames.Count)
            for ($i=0; $i -lt $driver.Count; $i++) {
                $terminal = $caseData.Drivers[2][$i]
                if ($i -in @(0,2,3,5,6,8,10,11)) { $terminal *= $lastStep }
                $driver[$i] = Get-Curve $year $curves @($spaceFirstDrivers[$i],$caseData.Drivers[0][$i],$caseData.Drivers[1][$i],$caseData.Drivers[2][$i],$terminal)
                $actualDrivers[$driverNames[$i]] = $driver[$i]
            }
            $space = $driver[0]*$driver[1] + $driver[2]
            $conn = $driver[3]*$driver[4]*[decimal]12/[decimal]1000 + $driver[5]
            $cloud = $driver[6]*$driver[7]
            $apps = $driver[8]*$driver[9]/[decimal]1000
            $ads = $driver[10]
            $orbit = $driver[11]*$driver[12]
            $cloudGW = $driver[6]
            $software = $apps + $ads
            $spaceRates = if ($spaceID -eq 'E') { $spaceE } else { $spaceCost }
            $softwareRates = if ($spaceID -eq 'C') { $softwareC } else { $softwareCost }
            $connRDRates = if ($spaceID -eq 'E') { $connERD } else { $connRD }
            $connSGARates = if ($spaceID -eq 'E') { $connESGA } else { $connSGA }
            $connGrossAmount = $conn * (Get-CostRatio $year $caseData.ConnGross)
            $connRDAmount = $conn * (Get-CostRatio $year $connRDRates)
            $connSGAAmount = $conn * (Get-CostRatio $year $connSGARates)
            $gross = $space * (Get-CostRatio $year $spaceRates[0]) + $connGrossAmount +
                $cloud * (Get-CostRatio $year $caseData.CloudGross) + $software * (Get-CostRatio $year $softwareRates[0]) +
                $orbit * (Get-CostRatio $year $orbitalCost[0])
            $rd = $space * (Get-CostRatio $year $spaceRates[1]) + $connRDAmount +
                $cloud * (Get-CostRatio $year $cloudRD) + $software * (Get-CostRatio $year $softwareRates[1]) +
                $orbit * (Get-CostRatio $year $orbitalCost[1])
            if ($spaceID -eq 'D') { $rd += Get-CostRatio $year $orbitalProgramRD }
            $sga = $space * (Get-CostRatio $year $spaceRates[2]) + $connSGAAmount +
                $cloud * (Get-CostRatio $year $cloudSGA) + $software * (Get-CostRatio $year $softwareRates[2]) +
                $orbit * (Get-CostRatio $year $orbitalCost[2])
            $spRevenue = $space + $conn + $cloud + $software + $orbit
            $sbc = $spRevenue * $recurringSBC[$year-1] + $acquisitionSBC[$year-1]
            if ($spaceID -eq 'C') { $sbc += $apps * [decimal]0.008 }
            $connEBIT = $connGrossAmount - $connRDAmount - $connSGAAmount - $conn * $recurringSBC[$year-1]
        } else {
            $spRevenue = [decimal]0
        }

        if ($hasTesla) {
            $driverT = [decimal[]]::new(5)
            for ($i=0; $i -lt $driverT.Count; $i++) {
                $terminalT = $teslaDrivers[2][$i]
                if ($i -in @(0,2,4)) { $terminalT *= $lastStep }
                $driverT[$i] = Get-Curve $year $curves @($teslaFirstDrivers[$i],$teslaDrivers[0][$i],$teslaDrivers[1][$i],$teslaDrivers[2][$i],$terminalT)
            }
            $auto = $driverT[0]*$driverT[1]
            $energy = $driverT[2]*$driverT[3]
            $services = $driverT[4]
            $tesla = $auto + $energy + $services
            $teslaGrossAmount = $auto * (Get-CostRatio $year $teslaGross[0]) + $energy * (Get-CostRatio $year $teslaGross[1]) +
                $services * (Get-CostRatio $year $teslaGross[2])
            $teslaGrossAmount -= $teslaAutoABS*$teslaAutoABSRate + $teslaEnergyABS*$teslaEnergyABSRate
            $teslaRDAmount = $tesla * (Get-CostRatio $year $teslaRD)
            $teslaSGAAmount = $tesla * (Get-CostRatio $year $teslaSGA)
            $teslaSBCAmount = $tesla * (Get-CostRatio $year $teslaSBC)
            $teslaEBIT = $teslaGrossAmount - $teslaRDAmount - $teslaSGAAmount - $teslaSBCAmount
            if ($id -eq 'F' -and $year -gt 1) {
                $interco = $tesla * $intercompanySales
                $synergy = $tesla * (Get-CostRatio $year $mergerSynergy)
            }
            $gross += $teslaGrossAmount
            $rd += $teslaRDAmount
            $sga += $teslaSGAAmount - $synergy
            $sbc += $teslaSBCAmount
            $teslaDAAmount = $tesla * (Get-CostRatio $year $teslaDA)
            $teslaCapexAmount = $tesla * (Get-CostRatio $year $teslaCapex)
            $teslaWCAmount = $tesla * (Get-CostRatio $year $teslaWCShare)
            $actualDrivers['TeslaDeliveries'] = $driverT[0]
            $actualDrivers['TeslaASP'] = $driverT[1]
            $actualDrivers['TeslaStorageGWh'] = $driverT[2]
            $actualDrivers['TeslaStoragePrice'] = $driverT[3]
            $actualDrivers['TeslaServices'] = $services
        }
        $revenue = $spRevenue + $tesla - $interco
        if ($hasSpace) {
            $firstRevenue=if ($year -eq 1) { $spRevenue } else { $plan[0].StandaloneRevenue }
            $capexShare=Get-Curve $year @(1,3,6,10) @(($caseData.P1Capex/$firstRevenue),$caseData.Capex[0],$caseData.Capex[1],$caseData.Capex[1])
            $capex=$spRevenue*$capexShare+$teslaCapexAmount
            if ($year -eq 1) {
                $da = $caseData.P1DA + $teslaDAAmount
                $wc = $caseData.P1WC + $teslaWCAmount
            } else {
                $daShare = Get-Curve $year @(1,3,6,10) @(($caseData.P1DA/$plan[0].StandaloneRevenue),$caseData.DA[0],$caseData.DA[1],$caseData.DA[2])
                $wcShare = Get-Curve $year @(1,3,6,10) @(($caseData.P1WC/$plan[0].StandaloneRevenue),$caseData.WC[0],$caseData.WC[1],$caseData.WC[2])
                $da = $spRevenue * $daShare + $teslaDAAmount
                $wc = $spRevenue * $wcShare + $teslaWCAmount
            }
            $maintenanceOther = $conn * $extraSpectrumReinvestment + ($cloud + $software + $orbit) * $siOtherReinvestment
        } else {
            $capex = $teslaCapexAmount
            $da = $teslaDAAmount
            $wc = $teslaWCAmount
            $maintenanceOther = [decimal]0
        }
        $plan.Add([pscustomobject]@{
            Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$revenue; StandaloneRevenue=$spRevenue; Space=$space; Connectivity=$conn; Cloud=$cloud
            Apps=$apps; Ads=$ads; Orbital=$orbit; Tesla=$tesla; Intercompany=$interco
            Gross=$gross; RD=$rd; SGA=$sga; SBC=$sbc; EBIT=($gross-$rd-$sga-$sbc)
            ConnEBIT=$connEBIT; TeslaEBIT=$teslaEBIT; DA=$da; Capex=$capex; WC=$wc; Other=$maintenanceOther; Drivers=$actualDrivers
        })
    }
    return $plan
}

function Invoke-DCF(
    [string]$id, [object[]]$plan, [decimal]$rate, [bool]$borrow, [bool]$freeze
) {
    $hasSpace = $id -ne 'T'
    $hasTesla = $id -in @('F','T')
    $group = $caseInputs[$id]
    $g = if ($id -eq 'T') { [decimal]0.030 } else { $group.Growth }
    $R = if ($id -eq 'T' -or $group.R -eq 0) { $rate } else { $group.R }
    $debtRate = if ($id -eq 'T') { $teslaDebtCost } elseif ($id -eq 'F') {
        ($group.DebtCost*$spaceOpen.Debt + $teslaDebtCost*$teslaOpen.Debt)/($spaceOpen.Debt+$teslaOpen.Debt)
    } else { $group.DebtCost }
    $cash=$wc=$K=$otherAssets=$goodwill=$ordinaryDebt=$equity=$excess=[decimal]0
    if ($hasSpace) {
        $cash=$spaceOpen.Cash; $wc=$spaceOpen.WC; $K=$spaceOpen.K; $otherAssets=$spaceOpen.Other
        $goodwill=$spaceOpen.Goodwill; $ordinaryDebt=$spaceOpen.Debt; $equity=$spaceOpen.Equity; $excess=$spaceExcess
    }
    if ($hasTesla) {
        $cash+=$teslaOpen.Cash; $wc+=$teslaOpen.WC; $K+=$teslaOpen.K; $otherAssets+=$teslaOpen.Other
        $ordinaryDebt+=$teslaOpen.Debt; $equity+=$teslaOpen.Equity; $excess+=$teslaExcess
    }
    $minimum = $cash
    $apolloDebt = [decimal]0
    $nol = if ($id -eq 'F') { $usableFederalNOL*$combinedNOLAccess } else { $usableFederalNOL }
    $credits = if ($id -eq 'F') { $usableFederalCredits*$combinedNOLAccess } else { $usableFederalCredits }
    $factor = [decimal]1
    $sumPV = [decimal]0
    $schedules=[System.Collections.Generic.List[object]]::new()
    foreach ($p in $plan) {
        $y=$p.Year
        $revenue=$p.Revenue
        $ebit=$p.EBIT; $gross=$p.Gross; $rd=$p.RD; $sga=$p.SGA; $sbc=$p.SBC
        $da=$p.DA; $capex=$p.Capex; $wcEnd=$p.WC; $otherInvestment=$p.Other; $nonCash=[decimal]0
        if ($hasSpace -and $y -eq 1) {
            $otherInvestment += $spectrumCash
            $nonCash = $echoStockBook
        }
        $cashEnd=Max-Decimal $minimum ($revenue*$cashAsSales)
        if ($freeze -and $y -gt $preFade) {
            $anchor=$schedules[$preFade-1]
            $scale=$revenue/$anchor.Revenue
            $gross=$anchor.Gross*$scale; $rd=$anchor.RD*$scale; $sga=$anchor.SGA*$scale; $sbc=$anchor.SBC*$scale
            $ebit=$gross-$rd-$sga-$sbc
            $da=$anchor.DA*$scale; $capex=$anchor.Capex*$scale; $wcEnd=$anchor.WC*$scale
        }
        $investmentWC=($wcEnd-$wc)+($cashEnd-$cash)
        $nopat=$ebit*([decimal]1-$cashTaxRate)
        if (!$freeze -and $y -gt $preFade) {
            $fade=[decimal]($y-$preFade)/[decimal](10-$preFade)
            $preFadeCapex=$schedules[$preFade-1].Capex*$revenue/$schedules[$preFade-1].Revenue
            $sustainingCapex=$da+($g/$R)*$nopat-$investmentWC-$otherInvestment
            $capex=$preFadeCapex+($sustainingCapex-$preFadeCapex)*$fade
        }
        if ($capex -lt 0) { throw "Negative capex in $id P$y." }
        $netInvestment=$capex-$da+$investmentWC+$otherInvestment
        $draw=[decimal]0; $repay=[decimal]0; $ordinaryNet=[decimal]0
        if ($borrow) {
            if ($hasSpace) {
                if ($y -eq 1) { $draw=$apolloDraw }
                $repay=$apolloRepayments[$y-1]
            }
            $ordinaryNet=Max-Decimal (-$ordinaryDebt) ($leverage*($netInvestment-$draw))
        }
        $netBorrow=$ordinaryNet+$draw-$repay
        $interest=$ordinaryDebt*$debtRate+$apolloDebt*$apolloRate
        $preTax=$ebit-$interest
        $positiveIncome=Max-Decimal 0 $preTax
        $nocreditTax=Max-Decimal ($p.Connectivity*$cashTaxFloorOnConnectivity) ($positiveIncome*$cashTaxRate)
        $tax=$nocreditTax
        $nolUsed=$creditUsed=[decimal]0
        if ($hasSpace -and $positiveIncome -gt 0) {
            $domestic = Max-Decimal 0 (($preTax-$p.TeslaEBIT)*$taxableDomesticShare)
            $nolUsed=Min-Decimal $nol (Min-Decimal $annualNOLLimit ($domestic*[decimal]0.80))
            $creditUsed=Min-Decimal $credits (Min-Decimal $annualCreditLimit (Max-Decimal 0 (($domestic-$nolUsed)*$federalRate)))
            $tax=Max-Decimal ($p.Connectivity*$cashTaxFloorOnConnectivity) ($nocreditTax-$nolUsed*$federalRate-$creditUsed)
            $nol-=$nolUsed; $credits-=$creditUsed
        }
        $minority = if ($hasTesla) { $teslaNCI } else { [decimal]0 }
        $ni=$preTax-$tax-$minority
        $fcfe=$ni-$netInvestment+$netBorrow
        $ordinaryDebt+=$ordinaryNet
        $apolloDebt+=$draw-$repay
        $K+=$capex-$da+$otherInvestment+$nonCash
        $equity+=$ni-$fcfe+$nonCash
        $wc=$wcEnd; $cash=$cashEnd
        $ic=$K+$otherAssets+$wc+$cash+$goodwill
        $debt=$ordinaryDebt+$apolloDebt
        $mismatch=$ic-$debt-$equity
        if ((Max-Decimal $mismatch (-$mismatch)) -gt [decimal]0.00000001) { throw "Operating balance sheet mismatch in $id P$y." }
        if ($K -lt 0 -or $apolloDebt -lt 0 -or $debt -lt 0) { throw "Invalid balance in $id P$y." }
        $factor*=([decimal]1+$rate)
        $pv=$fcfe/$factor
        $sumPV+=$pv
        $schedules.Add([pscustomobject]@{
            ID=$id; Year=$y; Date=$p.Date; Revenue=$revenue; Space=$p.Space; Connectivity=$p.Connectivity; Cloud=$p.Cloud
            Apps=$p.Apps; Ads=$p.Ads; Orbital=$p.Orbital; Tesla=$p.Tesla; Intercompany=$p.Intercompany
            Gross=$gross; RD=$rd; SGA=$sga; SBC=$sbc; EBIT=$ebit; ConnEBIT=$p.ConnEBIT; Interest=$interest; Tax=$tax; NOPAT=$nopat
            NOLUsed=$nolUsed; CreditUsed=$creditUsed; NI=$ni; DA=$da; Capex=$capex; WCInvestment=$investmentWC
            OtherInvestment=$otherInvestment; Investment=$netInvestment; ApolloDraw=$draw; ApolloRepay=$repay
            Borrowing=$netBorrow; OwnerCF=$fcfe; PV=$pv; Cash=$cash; WC=$wc; NetAssets=$K; Goodwill=$goodwill
            OtherAssets=$otherAssets; Debt=$debt; Equity=$equity; BalanceError=$mismatch
        })
    }
    $last=$schedules[9]
    $period11EBIT=$last.EBIT*([decimal]1+$g)
    $period11NOPAT=$period11EBIT*([decimal]1-$cashTaxRate)
    $period11Interest=$debt*$debtRate
    $period11NCI=if ($hasTesla) { $teslaNCI*([decimal]1+$g) } else { [decimal]0 }
    $period11NI=($period11EBIT-$period11Interest)*([decimal]1-$cashTaxRate)-$period11NCI
    $period11Investment=($g/$R)*$period11NOPAT
    if ($freeze) {
        $nextRevenue=$last.Revenue*([decimal]1+$g)
        $nextCash=Max-Decimal $minimum ($nextRevenue*$cashAsSales)
        $period11Investment=($last.Capex-$last.DA+$last.OtherInvestment)*([decimal]1+$g) +
            $last.WC*$g+($nextCash-$last.Cash)
    }
    $period11Borrowing=if ($borrow) { $leverage*$period11Investment } else { [decimal]0 }
    $period11CF=$period11NI-$period11Investment+$period11Borrowing
    if ($g -ge $rate) { throw "Terminal g >= discount rate for $id." }
    $tv=$period11CF/($rate-$g)
    $pvTV=$tv/$factor
    $preClaims=$sumPV+$pvTV+$excess
    $echoPayable=[decimal]0
    if ($hasSpace -and $id -ne 'F') {
        $continuationPV=$sumPV-$schedules[0].PV+$pvTV+$excess/([decimal]1+$rate)
        $echoPayable=(Max-Decimal 0 $continuationPV)*($echoShares/($shares+$echoShares))
    }
    $netValue=$preClaims-$echoPayable
    return [pscustomobject]@{
        ID=$id; Rows=$schedules; Rate=$rate; Growth=$g; R=$R; ReinvestShare=($g/$R); Excess=$excess
        PVAnnual=$sumPV; PVTV=$pvTV; TV=$tv; NI11=$period11NI; NOPAT11=$period11NOPAT; Reinvest11=$period11Investment
        Borrow11=$period11Borrowing; CF11=$period11CF; RawGroup=$preClaims; EchoValue=$echoPayable; EquityValue=$netValue
    }
}

$plans=@{}
$base=@{}
foreach ($id in @('A','B','C','D','E','F','T')) {
    $plans[$id]=@(Get-OperatingPlan $id)
    $base[$id]=Invoke-DCF $id $plans[$id] $discountRate $true $false
}
$spaceClosingEquity=($base.A.PVAnnual-$base.A.Rows[0].PV+$base.A.PVTV)*([decimal]1+$discountRate)+$spaceExcess
$teslaClosingEquity=($base.T.PVAnnual-$base.T.Rows[0].PV+$base.T.PVTV)*([decimal]1+$discountRate)+$teslaExcess
$spaceDealShare=$spaceClosingEquity/($spaceClosingEquity+$teslaClosingEquity)
$legacyDealShare=$spaceDealShare*$shares/($shares+$echoShares)

function Get-LegacyValue($result, $standaloneA) {
    if ($result.ID -eq 'F') {
        $valueAtClosePV=$result.PVAnnual-$result.Rows[0].PV+$result.PVTV+$result.Excess/([decimal]1+$result.Rate)
        return $standaloneA.Rows[0].PV+$legacyDealShare*$valueAtClosePV
    }
    return $result.EquityValue
}

$results=[System.Collections.Generic.List[object]]::new()
$allRows=[System.Collections.Generic.List[object]]::new()
$allDrivers=[System.Collections.Generic.List[object]]::new()
$sumProbability=$weighted=[decimal]0
$tests=@(
    @{Name='LowRate'; Rate=($discountRate-[decimal]0.01); Borrow=$true; Freeze=$false},
    @{Name='HighRate'; Rate=($discountRate+[decimal]0.01); Borrow=$true; Freeze=$false},
    @{Name='NoBorrow'; Rate=$discountRate; Borrow=$false; Freeze=$false},
    @{Name='Freeze'; Rate=$discountRate; Borrow=$true; Freeze=$true}
)
foreach ($id in @('A','B','C','D','E','F')) {
    $run=$base[$id]
    $value=Get-LegacyValue $run $base.A
    $record=[ordered]@{
        ID=$id; Outcome=$caseInputs[$id].Name; Probability=$caseInputs[$id].Probability
        RawEquity=$value; FlooredPerShare=((Max-Decimal 0 $value)/$shares); RawPerShare=($value/$shares)
        GroupPV10=$run.PVAnnual; GroupPVTV=$run.PVTV; GroupExcess=$run.Excess; EchoClaim=$run.EchoValue
        Growth=$run.Growth; R=$run.R; ReinvestShare=$run.ReinvestShare
        P10Margin=($run.Rows[9].EBIT/$run.Rows[9].Revenue)
        P10Growth=($run.Rows[9].Revenue/$run.Rows[8].Revenue-[decimal]1)
        P11NOPAT=$run.NOPAT11; P11NI=$run.NI11; P11Investment=$run.Reinvest11
        P11Borrowing=$run.Borrow11; P11OwnerCF=$run.CF11; Terminal=$run.TV
    }
    if ((Max-Decimal ($record.P10Growth-$run.Growth) ($run.Growth-$record.P10Growth)) -gt [decimal]0.02) {
        throw "Growth fails terminal convergence for $id."
    }
    foreach ($test in $tests) {
        $sensitivity=Invoke-DCF $id $plans[$id] $test.Rate $test.Borrow $test.Freeze
        $aSensitivity=if ($id -eq 'F') { Invoke-DCF 'A' $plans.A $test.Rate $test.Borrow $test.Freeze } else { $base.A }
        $sensitivityLegacy=Get-LegacyValue $sensitivity $aSensitivity
        $record[$test.Name]=(Max-Decimal 0 $sensitivityLegacy)/$shares
        $record[($test.Name+'Raw')]=$sensitivityLegacy/$shares
    }
    $results.Add([pscustomobject]$record)
    $sumProbability+=$record.Probability
    $weighted+=$record.Probability*$record.FlooredPerShare
    foreach ($row in $run.Rows) { $allRows.Add($row) }
    foreach ($period in $plans[$id]) {
        $driverRow=[ordered]@{ID=$id; Year=$period.Year}
        foreach ($name in ($driverNames+@('TeslaDeliveries','TeslaASP','TeslaStorageGWh','TeslaStoragePrice','TeslaServices'))) {
            $driverRow[$name]=$period.Drivers[$name]
        }
        $allDrivers.Add([pscustomobject]$driverRow)
    }
}

$distressGross=[decimal]$distress.Cash+$distress.EncumberedCompute+$distress.LaunchAndConnectivity+$distress.NetReceivablesInventory+$distress.SpectrumAndOther
$distressClaims=[decimal]$distress.ExistingAndIncrementalDebt+$distress.OperatingAndPriorityClaims+$distress.ProcessCosts
$distressResidual=$distressGross-$distressClaims
$distressRecovery=Max-Decimal 0 $distressResidual
$distressDiscount=[decimal]1
foreach ($period in 1..2) { $distressDiscount*=([decimal]1+$discountRate) }
$distressValue=$distressRecovery/$distressDiscount
$sumProbability+=$caseInputs.G.Probability
$weighted+=$caseInputs.G.Probability*$distressValue/$shares
if ($sumProbability -ne 1) { throw 'Probabilities do not sum to one.' }

'Known arithmetic check passed. All forecast balance sheets and growth endpoints reconciled.'
[pscustomobject]@{
    AsOf=$valuationDate.ToString('yyyy-MM-dd'); Rate=$discountRate; Treasury=$treasury; ERP=$erp; Shares=$shares
    SPCXLatestInvestedCapital=$spaceLatestIC; BookDebt=$spaceBookDebt; ContractualDebt=$spacePrincipalAndLeases; LatestDebtShare=$leverage; OctoberNovemberRevenue=$stubRevenue
    OctoberNovemberCashFlow=$stubCashFlow; Excess=$spaceExcess; OpeningOperatingCash=$spaceOpen.Cash
    OpeningWC=$spaceOpen.WC; OpeningNetAssets=$spaceOpen.K; OpeningGoodwill=$spaceOpen.Goodwill
    OpeningOtherOperatingAssets=$spaceOpen.Other; OpeningDebt=$spaceOpen.Debt; OpeningOperatingEquity=$spaceOpen.Equity
    TeslaExcess=$teslaExcess; TeslaP1OwnerCF=$base.T.Rows[0].OwnerCF; TeslaStakeClosingValue=$teslaClosingEquity
    SpaceStakeClosingValue=$spaceClosingEquity; SpaceNegotiatedShare=$spaceDealShare; LegacyShareAfterEcho=$legacyDealShare
    FStandaloneParentP1OwnerCF=$base.A.Rows[0].OwnerCF
    GDistributableAssets=$distressGross; GClaims=$distressClaims; GPreFloorResidual=$distressResidual
    GPreFloorPVPerShare=($distressResidual/$distressDiscount/$shares); GValuePerShare=($distressValue/$shares)
    ProbabilityWeightedPerShare=$weighted
} | Format-List
'Historical after-tax operating income over period-end invested capital, on the model tax convention.'
foreach ($hist in $historical) {
    $histIC=[decimal]$hist[2]+[decimal]$hist[3]+[decimal]$hist[4]-[decimal]$hist[5]-[decimal]$hist[6]+$spaceMinCash
    $histR=[decimal]$hist[1]*([decimal]1-$cashTaxRate)/$histIC
    "ROIC $($hist[0]): $(Format-Number ($histR*100) 3)% on $(Format-Number $histIC 3)"
}
'Valuation and terminal schedules:'
foreach ($record in $results) {
    $record | ConvertTo-Csv -NoTypeInformation | Select-Object -Last 1
}
'P1 revenue bridge, each block Space / Connectivity / terrestrial compute / apps and ads / total:'
foreach ($id in @('A','B','C','D','E')) {
    $first=Get-FirstPeriod $id
    $pieces=foreach ($block in $first.Blocks) {
        ($block.Space,$block.Connectivity,$block.Compute,$block.AppsAndAds,$block.Total | ForEach-Object { Format-Number $_ 2 }) -join '/'
    }
    "$id | " + ($pieces -join ' | ')
}
if ($WriteSchedules) {
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-model-cash-flow-and-balance-sheets.csv')
    $allDrivers | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-model-revenue-drivers.csv')
    $results | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-model-valuations.csv')
}



