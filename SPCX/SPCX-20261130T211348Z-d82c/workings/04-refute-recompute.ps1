[CmdletBinding()]
param([switch]$WriteSchedules)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# The earlier stage's editable driver assumptions are inputs only. No model functions or output
# schedules enter the calculations. Comparison to its saved outputs takes place after all runs.
. (Join-Path $PSScriptRoot '03-model-assumptions.ps1')

$auditTreasury = [decimal]0.0493
$auditERP = [decimal]0.0441
$auditRate = $auditTreasury + $auditERP
$issued = ([decimal]8246541218 + 5334522491)/1000000000
$auditShares = $issued + [decimal]0.158 + [decimal]0.350 + [decimal]0.142
$cashFromFilings = [decimal]51.294 + [decimal]38.561 + [decimal]0.297
$debtFromFilings = [decimal]37.861 + [decimal]0.983
$minimumCash = [decimal]8
$liquidBook = $cashFromFilings + [decimal]1.573 - $minimumCash
$investedCapital = [decimal]176.768 + $debtFromFilings - $liquidBook
$auditL = $debtFromFilings/$investedCapital

# Corrections, in change-log order. Filed estimates are identified separately from judgments.
$donatedShares = [decimal]0.008     # Judgment, one issuer share per eligible active account.
$grainPrice = [decimal]3.600        # Judgment, same-license August consideration in T-Mobile Q3 filing.
$grainPeriod = 1
$teslaInsuranceRestricted = [decimal]0.231  # Tesla Q3 Note 3.
$teslaAutoRefund = [decimal]0.260
$teslaEnergyRefund = [decimal]0.526
$teslaNineMonthAutoRevenue = [decimal]57.310
$teslaNineMonthEnergyRevenue = [decimal]8.428
$sepSpectrumPrepayment = [decimal]0.856  # SpaceX Q3 Note 6.

function Sum-Decimal([object[]]$values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}
function Positive([decimal]$value) { [math]::Max($value, [decimal]0) }
function From-Anchors([int]$year, [object[]]$values, [int[]]$times = @(1,3,6,10)) {
    $next = 1
    while ($year -gt $times[$next]) { $next++ }
    $from = $times[$next-1]
    $to = $times[$next]
    ([decimal]$values[$next-1]*($to-$year) + [decimal]$values[$next]*($year-$from))/($to-$from)
}
function Get-Discounts([decimal]$rate, [int]$periods) {
    $factors = [decimal[]]::new($periods+1)
    $factors[0] = 1
    for ($time = 1; $time -le $periods; $time++) {
        $factors[$time] = $factors[$time-1]*(1+$rate)
    }
    return ,$factors
}

if (([decimal]121/(Get-Discounts ([decimal]0.10) 2)[2]) -ne 100) {
    throw 'Known discount calculation failed.'
}

# Prospectus pp. F-6/F-9/F-10 and Q3 10-Q statements and cash-flow supplement.
# Entries are FY25, FY24, FY23, 9M26, 9M25 and are stated in USD billions.
$financialHistory = [ordered]@{
    Revenue = @(18.674,14.015,10.387,27.083,13.714)
    EBIT = @(-2.589,.466,-3.505,.705,-1.216)
    NI = @(-4.937,.791,-4.628,-.413,-2.590)
    DAndA = @(6.701,3.824,2.635,8.934,4.784)
    CashPPE = @(20.737,11.163,4.415,48.069,13.846)
    CapInterest = @(.169,0,0,.020,.096)
    Rebates = @(.118,0,0,1.372,0)
    ReceivablesCash = @(-.543,-.347,.345,-2.882,-.934)
    InventoryCash = @(-.413,-.309,-.072,-1.381,-.378)
    PrepaidCash = @(-.673,-.328,.041,-1.305,-.427)
    PayablesCash = @(.709,.472,.220,-.970,.668)
    DefRevenueCash = @(1.929,1.876,1.695,4.922,.404)
    OtherLiabilitiesCash = @(1.136,.346,-.208,1.991,1.122)
    SeparateOpLeasesCash = @(-.056,-.037,-.015,0,0)
    SBC = @(1.947,.784,.679,3.833,1.044)
    CapitalizedSBC = @(.154,.132,.108,.160,.114)
    AcquiredIntangibles = @(0,0,0,.866,0)
    CashFromAcquisitions = @(0,0,0,.514,0)
    StockAcquisitions = @(0,0,0,42.723,0)
    RAndD = @(8.643,3.464,2.105,11.658,5.806)
}

$historicalChecks = foreach ($period in @('TTM','FY25','FY24','FY23')) {
    $v = @{}
    foreach ($name in $financialHistory.Keys) {
        $items = $financialHistory[$name]
        $v[$name] = switch ($period) {
            'TTM' { [decimal]$items[0] + [decimal]$items[3] - [decimal]$items[4] }
            'FY25' { [decimal]$items[0] }
            'FY24' { [decimal]$items[1] }
            'FY23' { [decimal]$items[2] }
        }
    }
    $core = -(Sum-Decimal @($v.ReceivablesCash,$v.InventoryCash,$v.PrepaidCash,$v.PayablesCash,$v.DefRevenueCash))
    [pscustomobject]@{
        Period=$period; Revenue=$v.Revenue; EBIT=$v.EBIT; NI=$v.NI
        NICommon=($v.NI-$(if ($period -eq 'TTM') { [decimal]0.671 } else { [decimal]0 }))
        DA=$v.DAndA; Capex=$v.CashPPE; CashCapexNet=($v.CashPPE+$v.CapInterest-$v.Rebates)
        CoreWC=$core; BroadWC=($core-$v.OtherLiabilitiesCash-$v.SeparateOpLeasesCash)
        ExpensedSBC=$v.SBC; CapitalizedSBC=$v.CapitalizedSBC; BoughtIntangibles=$v.AcquiredIntangibles
        CashFromMergers=$v.CashFromAcquisitions; StockMergers=$v.StockAcquisitions; RD=$v.RAndD
    }
}

# Tesla FY2025 Form 10-K and September 2026 Form 10-Q, income and cash-flow statements.
$teslaTTMInputs = [ordered]@{
    Revenue=@(94.827,78.669,69.926)
    EBIT=@(4.355,2.057,2.946)
    NICommon=@(3.794,2.378,2.954)
    DAAndImpairment=@(6.148,5.061,4.505)
    NetCashCapex=@(8.527,13.014,6.134)
    SBC=@(2.825,3.346,1.871)
}
$teslaHistoricalCheck = [ordered]@{}
foreach ($metric in $teslaTTMInputs.Keys) {
    $component = $teslaTTMInputs[$metric]
    $teslaHistoricalCheck[$metric] = [decimal]$component[0]+[decimal]$component[1]-[decimal]$component[2]
}

$btcAfterTax = ($bitcoinSpot*$spaceBitcoinUnits/[decimal]1000000000)*(1-$federalRate) + $spaceDigitalBasis*$federalRate
$auditStub = $stubNetIncome+$stubDA-$stubCapex-$stubWCInvestment-$stubOther+$stubNetDebt
$spaceLiquid = $cashFromFilings-$minimumCash+$btcAfterTax+$auditStub
$teslaLiquid = $teslaCashAndSecurities-$teslaMinCash-$teslaStubCashUse +
    ($bitcoinSpot*$teslaBitcoinUnits/[decimal]1000000000)*(1-$federalRate) + $teslaDigitalBasis*$federalRate
$sepWC = [decimal]4.772 + [decimal]2.891 + [decimal]3.457 - [decimal]0.555 - [decimal]0.634 - [decimal]0.341 -
    [decimal]13.259 - [decimal]5.997 + [decimal]11.827 + [decimal]0.374 + [decimal]0.642 + [decimal]0.387 - [decimal]17.520
$sepK = [decimal]89.483 + [decimal]1.040 + [decimal]6.354 - [decimal]11.827
$sepOther = $investedCapital-$minimumCash-$sepWC-$sepK
$auditBeginningSpace = @{
    Cash=$minimumCash; WC=($sepWC+$stubWCInvestment)
    Productive=($sepK+$stubCapex-$stubDA+$stubOther)
    Residual=$sepOther; CorporateDebt=($debtFromFilings+$stubNetDebt)
    Equity=($investedCapital-$debtFromFilings+$stubCapex-$stubDA+$stubOther+$stubWCInvestment-$stubNetDebt)
}
$teslaUnpledgedDebt = $teslaBookDebt-$teslaAutoABS-$teslaEnergyABS
$teslaBookLiquid = $teslaCashAndSecurities-$teslaMinCash+$teslaDigital
$auditBeginningTesla = @{
    Cash=$teslaMinCash; WC=$teslaWC
    Productive=($teslaNetAssets+$teslaStubCashUse-$teslaAutoABS)
    Residual=($teslaBookDebt+$teslaEquity-$teslaBookLiquid-$teslaSpaceXInvestmentBook-
        $teslaMinCash-$teslaWC-$teslaNetAssets-$teslaEnergyABS)
    CorporateDebt=$teslaUnpledgedDebt
    Equity=($teslaEquity-$teslaBookLiquid-$teslaSpaceXInvestmentBook+$teslaStubCashUse)
}

function Get-SpaceFirstYear([string]$id) {
    $monthsTotal = Sum-Decimal $months
    $period = foreach ($i in 0..4) {
        [pscustomobject]@{
            Launches=$p1LaunchCount[$i]; LaunchSales=($p1LaunchCount[$i]*$p1LaunchYield[$i])
            Development=$p1Development[$i]; LineMonths=($p1Lines[$i]*$months[$i])
            Consumer=($p1Lines[$i]*$months[$i]*$p1ARPU[$i]/1000); Other=$p1ConnectivityOther[$i]
            GWMonths=($p1ComputeGW[$id][$i]*$months[$i]); Compute=($p1ComputeGW[$id][$i]*$months[$i]*$p1ComputePrice[$id][$i])
            Apps=($p1Apps[$i]*$(if ($id -eq 'C' -and $i -gt 0) { [decimal]1.12 } else { [decimal]1 }))
            Ads=$p1XAds[$i]
        }
    }
    $launches = Sum-Decimal $period.Launches
    $lineMonths = Sum-Decimal $period.LineMonths
    $consumer = Sum-Decimal $period.Consumer
    $gw = (Sum-Decimal $period.GWMonths)/$monthsTotal
    [pscustomobject]@{
        Driver=@($launches,((Sum-Decimal $period.LaunchSales)/$launches),(Sum-Decimal $period.Development),
            ($lineMonths/$monthsTotal),($consumer*1000/$lineMonths),(Sum-Decimal $period.Other),
            $gw,((Sum-Decimal $period.Compute)/$gw),((Sum-Decimal $period.Apps)*2),500,(Sum-Decimal $period.Ads),0,0)
        Blocks=@(foreach ($item in $period) {
            Sum-Decimal @($item.LaunchSales,$item.Development,$item.Consumer,$item.Other,$item.Compute,$item.Apps,$item.Ads)
        })
    }
}
$auditFirstYear = @{}
foreach ($id in 'A','B','C','D','E') { $auditFirstYear[$id] = Get-SpaceFirstYear $id }
$teslaCars = Sum-Decimal @($teslaP1 | ForEach-Object { $_[0] })
$teslaAutoSales = Sum-Decimal @($teslaP1 | ForEach-Object { $_[0]*$_[1] })
$teslaStorage = Sum-Decimal @($teslaP1 | ForEach-Object { $_[2] })
$teslaStorageSales = Sum-Decimal @($teslaP1 | ForEach-Object { $_[2]*$_[3] })
$teslaServiceSales = Sum-Decimal @($teslaP1 | ForEach-Object { $_[4] })
$teslaFirstDriversAudit = @($teslaCars,($teslaAutoSales/$teslaCars),$teslaStorage,($teslaStorageSales/$teslaStorage),$teslaServiceSales)

function Get-AnnualDrivers([int]$year, [object[]]$first, [object[]]$later, [int[]]$volumeIndices, [decimal]$g) {
    for ($index=0; $index -lt $first.Count; $index++) {
        $last = [decimal]$later[2][$index]
        $end = if ($index -in $volumeIndices) { $last*(1+$g+[decimal]0.008) } else { $last }
        From-Anchors $year @($first[$index],$later[0][$index],$later[1][$index],$last,$end) @(1,3,6,9,10)
    }
}

function Get-ProductPnL([decimal]$sales, [int]$year, [object[]]$gross, [object[]]$research, [object[]]$overhead) {
    [pscustomobject]@{
        Gross=($sales*(From-Anchors $year $gross))
        RD=($sales*(From-Anchors $year $research))
        SGA=($sales*(From-Anchors $year $overhead))
    }
}

function Get-AuditPlan([string]$id) {
    $fitSpace = $id -ne 'T'
    $fitTesla = $id -in 'F','T'
    $spacePath = if ($id -eq 'F') { 'A' } else { $id }
    $growth = if ($id -eq 'T') { [decimal]0.030 } else { $caseInputs[$id].Growth }
    $forecastStartSales = [decimal]0
    foreach ($year in 1..10) {
        $space = $conn = $compute = $app = $ad = $orbit = [decimal]0
        $gross = $research = $overhead = $salaryEquity = $capex = $da = $wc = [decimal]0
        $operatingOther = $connEBIT = $teslaEBIT = $auto = $energy = $services = $eliminate = [decimal]0
        if ($fitSpace) {
            $case = $caseInputs[$spacePath]
            $d = @(Get-AnnualDrivers $year $auditFirstYear[$spacePath].Driver $case.Drivers @(0,2,3,5,6,8,10,11) $growth)
            $space = $d[0]*$d[1]+$d[2]
            $conn = 12*$d[3]*$d[4]/1000+$d[5]
            $compute = $d[6]*$d[7]
            $app = $d[8]*$d[9]/1000
            $ad = $d[10]
            $orbit = $d[11]*$d[12]
            $spaceSales = Sum-Decimal @($space,$conn,$compute,$app,$ad,$orbit)
            $launchCosts = $spaceCost
            $connectResearch = $connRD
            $connectOverhead = $connSGA
            if ($spacePath -eq 'E') {
                $launchCosts = $spaceE
                $connectResearch = $connERD
                $connectOverhead = $connESGA
            }
            $appCosts = if ($spacePath -eq 'C') { $softwareC } else { $softwareCost }
            $contribution = Get-ProductPnL $conn $year $case.ConnGross $connectResearch $connectOverhead
            $segments = @(
                (Get-ProductPnL $space $year $launchCosts[0] $launchCosts[1] $launchCosts[2]),
                $contribution,
                (Get-ProductPnL $compute $year $case.CloudGross $cloudRD $cloudSGA),
                (Get-ProductPnL ($app+$ad) $year $appCosts[0] $appCosts[1] $appCosts[2]),
                (Get-ProductPnL $orbit $year $orbitalCost[0] $orbitalCost[1] $orbitalCost[2])
            )
            $gross = Sum-Decimal $segments.Gross
            $research = Sum-Decimal $segments.RD
            if ($spacePath -eq 'D') { $research += From-Anchors $year $orbitalProgramRD }
            $overhead = Sum-Decimal $segments.SGA
            $salaryEquity = $spaceSales*$recurringSBC[$year-1]+$acquisitionSBC[$year-1]
            if ($spacePath -eq 'C') { $salaryEquity += $app*[decimal]0.008 }
            $connEBIT = $contribution.Gross-$contribution.RD-$contribution.SGA-$conn*$recurringSBC[$year-1]
            if ($year -eq 1) { $forecastStartSales = $spaceSales }
            $capex = $spaceSales*(From-Anchors $year @(
                ($case.P1Capex/$forecastStartSales),$case.Capex[0],$case.Capex[1],$case.Capex[1]))
            $da = $spaceSales*(From-Anchors $year @(($case.P1DA/$forecastStartSales),$case.DA[0],$case.DA[1],$case.DA[2]))
            $wc = if ($year -eq 1) { $case.P1WC } else {
                $spaceSales*(From-Anchors $year @(($case.P1WC/$forecastStartSales),$case.WC[0],$case.WC[1],$case.WC[2]))
            }
            $operatingOther = $conn*$extraSpectrumReinvestment+($compute+$app+$ad+$orbit)*$siOtherReinvestment
        }
        if ($fitTesla) {
            $t = @(Get-AnnualDrivers $year $teslaFirstDriversAudit $teslaDrivers @(0,2,4) $growth)
            $auto = $t[0]*$t[1]
            $energy = $t[2]*$t[3]
            $services = $t[4]
            $tSales = $auto+$energy+$services
            $tGross = $auto*(From-Anchors $year $teslaGross[0]) + $energy*(From-Anchors $year $teslaGross[1]) +
                $services*(From-Anchors $year $teslaGross[2]) - $teslaAutoABS*$teslaAutoABSRate - $teslaEnergyABS*$teslaEnergyABSRate
            $tRD = $tSales*(From-Anchors $year $teslaRD)
            $tSGA = $tSales*(From-Anchors $year $teslaSGA)
            $tSBC = $tSales*(From-Anchors $year $teslaSBC)
            $teslaEBIT = $tGross-$tRD-$tSGA-$tSBC
            $gross += $tGross
            $research += $tRD
            $overhead += $tSGA
            $salaryEquity += $tSBC
            if ($id -eq 'F' -and $year -gt 1) {
                $eliminate = $tSales*$intercompanySales
                $overhead -= $tSales*(From-Anchors $year $mergerSynergy)
            }
            $capex += $tSales*(From-Anchors $year $teslaCapex)
            $da += $tSales*(From-Anchors $year $teslaDA)
            $wc += $tSales*(From-Anchors $year $teslaWCShare)
        }
        [pscustomobject]@{
            Period=$year; Space=$space; Connectivity=$conn; Cloud=$compute; Apps=$app; Ads=$ad; Orbit=$orbit
            Auto=$auto; Energy=$energy; Services=$services; Elimination=$eliminate
            Revenue=(Sum-Decimal @($space,$conn,$compute,$app,$ad,$orbit,$auto,$energy,$services,(-$eliminate)))
            Gross=$gross; RD=$research; SGA=$overhead; SBC=$salaryEquity
            EBIT=($gross-$research-$overhead-$salaryEquity); ConnEBIT=$connEBIT; TeslaEBIT=$teslaEBIT
            Capex=$capex; DA=$da; RequiredWC=$wc; OtherInvestment=$operatingOther
        }
    }
}

function Invoke-RecomputedDCF([string]$id, [object[]]$plan, [decimal]$rate,
    [bool]$fund, [bool]$freeze, [hashtable]$fixes) {
    $grow = if ($id -eq 'T') { [decimal]0.03 } else { $caseInputs[$id].Growth }
    $incremental = if ($id -eq 'T' -or $caseInputs[$id].R -eq 0) { $rate } else { $caseInputs[$id].R }
    if ($fixes.ReturnOverrides.ContainsKey($id)) { $incremental = $fixes.ReturnOverrides[$id] }
    $sp = $id -ne 'T'
    $ts = $id -in 'F','T'
    $asset = @{Cash=[decimal]0; WC=[decimal]0; Productive=[decimal]0; Residual=[decimal]0; CorporateDebt=[decimal]0; Equity=[decimal]0}
    $excessCash = [decimal]0
    if ($sp) {
        foreach ($key in $auditBeginningSpace.Keys) { $asset[$key] += $auditBeginningSpace[$key] }
        $excessCash += $spaceLiquid
        if ($fixes.ReclassifySpectrum) {
            $asset.Productive -= $stubOther
            $asset.Residual += $stubOther
        }
    }
    if ($ts) {
        foreach ($key in $auditBeginningTesla.Keys) { $asset[$key] += $auditBeginningTesla[$key] }
        $excessCash += $teslaLiquid-$fixes.TeslaTrapped
        $asset.Residual += $fixes.TeslaTrapped
        $asset.Equity += $fixes.TeslaTrapped
    }
    $normalDebtRate = if ($id -eq 'T') { $teslaDebtCost } elseif ($id -eq 'F') {
        ($caseInputs[$id].DebtCost*$auditBeginningSpace.CorporateDebt+$teslaDebtCost*$teslaUnpledgedDebt)/$asset.CorporateDebt
    } else { $caseInputs[$id].DebtCost }
    $minimum = $asset.Cash
    $factor = Get-Discounts $rate 10
    $nol = if ($id -eq 'F') { $usableFederalNOL*$combinedNOLAccess } else { $usableFederalNOL }
    $credits = if ($id -eq 'F') { $usableFederalCredits*$combinedNOLAccess } else { $usableFederalCredits }
    $leaseOutstanding = [decimal]0
    $flows = [System.Collections.Generic.List[object]]::new()
    foreach ($year in 1..10) {
        $p = $plan[$year-1]
        $sales = $p.Revenue
        $ebit = $p.EBIT
        $tProfit = $p.TeslaEBIT
        if ($ts -and $fixes.NormalizeTesla -and $year -le 2) {
            $weight = [decimal](3-$year)/2
            $refundEffect = $weight*($p.Auto*$teslaAutoRefund/$teslaNineMonthAutoRevenue+
                $p.Energy*$teslaEnergyRefund/$teslaNineMonthEnergyRevenue)
            $ebit -= $refundEffect
            $tProfit -= $refundEffect
        }
        $capex = $p.Capex
        $da = $p.DA
        $wc = $p.RequiredWC
        $other = $p.OtherInvestment
        $acqStock = [decimal]0
        if ($sp -and $year -eq 1) {
            $other += $spectrumCash
            $acqStock = $echoStockBook
        }
        if ($sp -and $year -eq $fixes.GrainYear) { $other += $fixes.GrainCash }
        $cash = [math]::Max($minimum,$cashAsSales*$sales)
        if ($year -gt $preFade -and $freeze) {
            $anchor = $flows[$preFade-1]
            $multiple = $sales/$anchor.Sales
            $ebit = $multiple*$anchor.EBIT
            $capex = $multiple*$anchor.Capex
            $da = $multiple*$anchor.DA
            $wc = $multiple*$anchor.WC
        }
        $wcUse = ($wc+$cash)-($asset.WC+$asset.Cash)
        $nopat = $ebit*(1-$cashTaxRate)
        if ($year -gt $preFade -and !$freeze) {
            $anchor = $flows[$preFade-1]
            $weight = [decimal]($year-$preFade)/(10-$preFade)
            $goal = $da - $wcUse - $other + $grow/$incremental*$nopat
            $capex = (1-$weight)*$anchor.Capex*$sales/$anchor.Sales+$weight*$goal
        }
        $netSpend = $capex - $da + $wcUse + $other
        $draw = if ($sp -and $fund -and $year -eq 1) { $apolloDraw } else { [decimal]0 }
        $leaseAmort = if ($sp -and $fund) { $apolloRepayments[$year-1] } else { [decimal]0 }
        $ordinaryLoan = if ($fund) { [math]::Max(-$asset.CorporateDebt,$auditL*($netSpend-$draw)) } else { [decimal]0 }
        $cashFromLenders = $ordinaryLoan+$draw-$leaseAmort
        $apolloInterest = $leaseOutstanding*$apolloRate
        if ($sp -and $fund -and $fixes.QuarterlyApollo) {
            $apolloInterest = [decimal]0
            $quarterBalance = $leaseOutstanding+$draw
            $quarterPrincipal = $apolloDraw/20
            $unpaidThisYear = $leaseAmort
            while ($unpaidThisYear -gt 0) {
                $apolloInterest += $quarterBalance*$apolloRate/4
                $quarterBalance -= $quarterPrincipal
                $unpaidThisYear -= $quarterPrincipal
            }
        }
        $interest = $asset.CorporateDebt*$normalDebtRate+$apolloInterest
        $ebt = $ebit-$interest
        $minimumForeign = $p.Connectivity*$cashTaxFloorOnConnectivity
        $tax = [math]::Max($minimumForeign,(Positive $ebt)*$cashTaxRate)
        if ($sp -and $ebt -gt 0) {
            $qualifying = Positive (($ebt-$tProfit)*$taxableDomesticShare)
            $lossUsed = [math]::Min($nol,[math]::Min($annualNOLLimit,[decimal]0.80*$qualifying))
            $creditsUsed = [math]::Min($credits,[math]::Min($annualCreditLimit,(Positive ($qualifying-$lossUsed))*$federalRate))
            $tax = [math]::Max($minimumForeign,$tax-$lossUsed*$federalRate-$creditsUsed)
            $nol -= $lossUsed
            $credits -= $creditsUsed
        }
        $minority = if ($ts) { $teslaNCI } else { [decimal]0 }
        $ni = $ebit-$interest-$tax-$minority
        $ownerCF = $ni+$da-$capex-$wcUse-$other+$cashFromLenders
        $asset.Cash = $cash
        $asset.WC = $wc
        $asset.Productive += $capex-$da+$other+$acqStock
        if ($sp -and $year -eq 1 -and $fixes.ReclassifySpectrum) {
            $spectrumPrepayments = $sepSpectrumPrepayment+$stubOther
            $asset.Residual -= $spectrumPrepayments
            $asset.Productive += $spectrumPrepayments
        }
        $asset.CorporateDebt += $ordinaryLoan
        $asset.Equity += $ni-$ownerCF+$acqStock
        $leaseOutstanding += $draw-$leaseAmort
        $endDebt = $asset.CorporateDebt+$leaseOutstanding
        $control = $asset.Cash+$asset.WC+$asset.Productive+$asset.Residual-$endDebt-$asset.Equity
        if ([math]::Abs($control) -gt [decimal]0.00000001) { throw "Unbalanced $id period $year." }
        if ([math]::Abs($ownerCF-($ni-$netSpend+$cashFromLenders)) -gt [decimal]0.00000001) {
            throw "Cash flow does not add up in $id period $year."
        }
        $flows.Add([pscustomobject]@{
            ID=$id; Period=$year; Sales=$sales; Space=$p.Space; Conn=$p.Connectivity; Cloud=$p.Cloud
            Apps=$p.Apps; Ads=$p.Ads; Orbital=$p.Orbit; Tesla=($p.Auto+$p.Energy+$p.Services-$p.Elimination)
            EBIT=$ebit; Interest=$interest; ApolloInterest=$apolloInterest; Tax=$tax; NI=$ni; NOPAT=$nopat
            Capex=$capex; DA=$da; WCUse=$wcUse; Other=$other; NetInvestment=$netSpend
            Borrowing=$cashFromLenders; FCFE=$ownerCF; PV=($ownerCF/$factor[$year])
            Cash=$cash; WC=$wc; K=$asset.Productive; OtherNetAssets=$asset.Residual; Debt=$endDebt; Equity=$asset.Equity; BalanceError=$control
        })
    }
    $end = $flows[9]
    $growthGap = ($end.Sales/$flows[8].Sales-1)-$grow
    if ([math]::Abs($growthGap) -gt [decimal]0.02) { throw "Terminal growth gap in $id." }
    $ebit11 = $end.EBIT*(1+$grow)
    $nopat11 = $ebit11*(1-$cashTaxRate)
    $ni11 = ($ebit11-$end.Debt*$normalDebtRate)*(1-$cashTaxRate)
    if ($ts) { $ni11 -= $teslaNCI*(1+$grow) }
    $reinvest11 = $nopat11*$grow/$incremental
    if ($freeze) {
        $cash11 = [math]::Max($minimum,$cashAsSales*$end.Sales*(1+$grow))
        $reinvest11 = ($end.Capex-$end.DA+$end.Other)*(1+$grow)+$end.WC*$grow+$cash11-$end.Cash
    }
    $netDebt11 = if ($fund) { $auditL*$reinvest11 } else { [decimal]0 }
    $fcfe11 = $ni11-$reinvest11+$netDebt11
    $terminal = $fcfe11/($rate-$grow)
    $pvTerminal = $terminal/$factor[10]
    $pvTen = Sum-Decimal $flows.PV
    $keepFromClose = $pvTen-$flows[0].PV+$pvTerminal+$excessCash/$factor[1]
    $oldOwnersPreGift = $auditShares/($auditShares+$fixes.CharityShares)
    $echoClaim = if ($sp -and $id -ne 'F') {
        (Positive $keepFromClose)*$echoShares/($auditShares+$fixes.CharityShares+$echoShares)
    } else { [decimal]0 }
    [pscustomobject]@{
        ID=$id; Rows=$flows; Growth=$grow; R=$incremental; Rate=$rate
        P10OperatingMargin=($end.EBIT/$end.Sales); P10ConnEBIT=$plan[9].ConnEBIT
        P11NOPAT=$nopat11; P11NI=$ni11; P11Investment=$reinvest11; P11Borrowing=$netDebt11
        P11FCFE=$fcfe11; Terminal=$terminal; PVTerminal=$pvTerminal; PVTen=$pvTen
        Excess=$excessCash; Echo=$echoClaim; ContinuationPV=$keepFromClose; FractionBeforeEcho=$oldOwnersPreGift
        RawEquity=(($pvTen+$pvTerminal+$excessCash-$echoClaim)*$oldOwnersPreGift)
        InitialPV=$flows[0].PV; PVEconomicOpWithoutP1=($pvTen-$flows[0].PV+$pvTerminal)
    }
}

$resultsPlans = @{}
foreach ($id in 'A','B','C','D','E','F','T') { $resultsPlans[$id] = @(Get-AuditPlan $id) }
$scenarios = [ordered]@{
    Base=@{Rate=$auditRate; Funding=$true; Frozen=$false}
    Low=@{Rate=($auditRate-[decimal]0.01); Funding=$true; Frozen=$false}
    High=@{Rate=($auditRate+[decimal]0.01); Funding=$true; Frozen=$false}
    NoBorrow=@{Rate=$auditRate; Funding=$false; Frozen=$false}
    FixedRatios=@{Rate=$auditRate; Funding=$true; Frozen=$true}
}

function Build-Layer([hashtable]$fixes, [bool]$includeSensitivities) {
    $runs = [ordered]@{}
    foreach ($name in $scenarios.Keys) {
        if ($name -ne 'Base' -and !$includeSensitivities) { continue }
        $choice = $scenarios[$name]
        $cases = [ordered]@{}
        foreach ($id in 'A','B','C','D','E','F','T') {
            $cases[$id] = Invoke-RecomputedDCF $id $resultsPlans[$id] $choice.Rate $choice.Funding $choice.Frozen $fixes
        }
        $runs[$name] = $cases
    }
    $combinedClosingParent = $runs.Base.A.PVEconomicOpWithoutP1*(1+$auditRate)+$spaceLiquid
    $combinedClosingTesla = $runs.Base.T.PVEconomicOpWithoutP1*(1+$auditRate)+$teslaLiquid-$fixes.TeslaTrapped
    $legacyInParent = $auditShares/($auditShares+$fixes.CharityShares+$echoShares)
    $legacyInCombined = $legacyInParent*$combinedClosingParent/($combinedClosingParent+$combinedClosingTesla)
    $residual = (Sum-Decimal @($distress.Cash,$distress.EncumberedCompute,$distress.LaunchAndConnectivity,
        $distress.NetReceivablesInventory,$distress.SpectrumAndOther)) -
        (Sum-Decimal @($distress.ExistingAndIncrementalDebt,$distress.OperatingAndPriorityClaims,$distress.ProcessCosts))
    $pTotal = [decimal]0
    $weighted = [decimal]0
    $valuationRows = foreach ($id in 'A','B','C','D','E','F','G') {
        $valueRow = [ordered]@{ID=$id; Name=$caseInputs[$id].Name; Probability=$caseInputs[$id].Probability}
        foreach ($name in $runs.Keys) {
            $rate = $scenarios[$name].Rate
            $run = $runs[$name]
            $raw = if ($id -eq 'G') { $residual/(1+$rate)/(1+$rate) } elseif ($id -eq 'F') {
                $legacyInCombined*$run.F.ContinuationPV+$run.A.InitialPV*$run.F.FractionBeforeEcho
            } else { $run[$id].RawEquity }
            $valueRow[$name] = (Positive $raw)/$auditShares
            if ($name -eq 'Base') { $valueRow['Unfloored'] = $raw/$auditShares }
        }
        $pTotal += $valueRow.Probability
        $weighted += $valueRow.Probability*$valueRow.Base
        [pscustomobject]$valueRow
    }
    if ($pTotal -ne [decimal]1) { throw 'Probabilities fail to sum to one.' }
    @{Runs=$runs; Values=$valuationRows; Weighted=$weighted; TotalProbability=$pTotal; LegacyShare=$legacyInCombined}
}

$baseInputsAudit = @{
    CharityShares=[decimal]0; GrainCash=[decimal]0; GrainYear=$grainPeriod
    QuarterlyApollo=$false; TeslaTrapped=[decimal]0; NormalizeTesla=$false
    ReturnOverrides=@{}; ReclassifySpectrum=$false
}
$originalAudit = Build-Layer $baseInputsAudit $true

# Compare only after independently rebuilding all six plans, the recovery and the four sensitivities.
$stored = Import-Csv (Join-Path $PSScriptRoot '03-model-valuations.csv')
$storedSchedules = Import-Csv (Join-Path $PSScriptRoot '03-model-cash-flow-and-balance-sheets.csv')
$comparedScheduleLines = 0
$tolerance = [decimal]0.00000001
foreach ($line in $storedSchedules) {
    $row = $originalAudit.Runs.Base[$line.ID].Rows[[int]$line.Year-1]
    $mapping = @{Revenue='Sales'; EBIT='EBIT'; Interest='Interest'; Tax='Tax'; NI='NI'; DA='DA'; Capex='Capex';
        WCInvestment='WCUse'; OtherInvestment='Other'; Borrowing='Borrowing'; OwnerCF='FCFE'; PV='PV';
        Cash='Cash'; WC='WC'; NetAssets='K'; Debt='Debt'; Equity='Equity'}
    foreach ($field in $mapping.Keys) {
        if ([math]::Abs([decimal]$line.$field - [decimal]$row.($mapping[$field])) -gt $tolerance) {
            throw "Model reproduction difference $($line.ID) P$($line.Year) ${field}: $($line.$field) versus $($row.($mapping[$field]))."
        }
    }
    $comparedScheduleLines++
}
foreach ($line in $stored) {
    $row = $originalAudit.Values | Where-Object ID -eq $line.ID
    foreach ($pair in @(@('Base','FlooredPerShare'),@('Low','LowRate'),@('High','HighRate'),@('NoBorrow','NoBorrow'),@('FixedRatios','Freeze'))) {
        if ([math]::Abs($row.($pair[0])-[decimal]$line.($pair[1])) -gt $tolerance) {
            throw "Model value reproduction difference $($line.ID) $($pair[0])."
        }
    }
    if ($line.ID -eq 'G') { continue }
    $calc = $originalAudit.Runs.Base[$line.ID]
    if ([math]::Abs($calc.P11Investment-[decimal]$line.P11Investment) -gt $tolerance -or
        [math]::Abs($calc.Terminal-[decimal]$line.Terminal) -gt $tolerance) {
        throw "Model terminal reproduction difference $($line.ID)."
    }
}

"Matched $comparedScheduleLines model years, valuation and sensitivity outputs, and terminal values."
"Rate $auditRate. L $auditL. Shares $auditShares. Excess $spaceLiquid. October-November owner cash flow $auditStub."
"Probabilities $($originalAudit.TotalProbability). Original independently derived weighted value $($originalAudit.Weighted)."
$historicalChecks | Format-Table -AutoSize
$historicalChecks | Format-Table -Property Period,ExpensedSBC,CapitalizedSBC,BoughtIntangibles,CashFromMergers,StockMergers,RD -AutoSize
'Tesla standalone September-2026 TTM, USD billions.'
[pscustomobject]$teslaHistoricalCheck | Format-List
$originalAudit.Values | Format-Table -AutoSize

$aOperatingWeight = $originalAudit.Runs.Base.A.P10ConnEBIT/$originalAudit.Runs.Base.A.Rows[9].EBIT
$bOperatingWeight = $originalAudit.Runs.Base.B.P10ConnEBIT/$originalAudit.Runs.Base.B.Rows[9].EBIT
$cOperatingWeight = $originalAudit.Runs.Base.C.P10ConnEBIT/$originalAudit.Runs.Base.C.Rows[9].EBIT
$dOperatingWeight = $originalAudit.Runs.Base.D.P10ConnEBIT/$originalAudit.Runs.Base.D.Rows[9].EBIT
$cReplacementR = [math]::Round($caseInputs.B.R+($caseInputs.A.R-$caseInputs.B.R)*
    ($cOperatingWeight-$bOperatingWeight)/($aOperatingWeight-$bOperatingWeight),4)
$dReplacementR = $caseInputs.B.R

$fullInputs = $baseInputsAudit.Clone()
$fullInputs.ReturnOverrides = @{}
$changeLog = [System.Collections.Generic.List[object]]::new()
$weightedEffects = [System.Collections.Generic.List[object]]::new()
$priorLayer = $originalAudit
foreach ($finding in 'R1','R2','R3','R4','R5','R6','R7','R8') {
    switch ($finding) {
        'R1' { $fullInputs.CharityShares = $donatedShares }
        'R2' { $fullInputs.GrainCash = $grainPrice }
        'R3' { $fullInputs.QuarterlyApollo = $true }
        'R4' { $fullInputs.TeslaTrapped = $teslaInsuranceRestricted }
        'R5' { $fullInputs.NormalizeTesla = $true }
        'R6' { $fullInputs.ReturnOverrides['C'] = $cReplacementR }
        'R7' { $fullInputs.ReturnOverrides['D'] = $dReplacementR }
        'R8' { $fullInputs.ReclassifySpectrum = $true }
    }
    $nextLayer = Build-Layer $fullInputs $false
    $weightedEffects.Add([pscustomobject]@{Finding=$finding; Change=($nextLayer.Weighted-$priorLayer.Weighted); Weighted=$nextLayer.Weighted})
    foreach ($from in $priorLayer.Values) {
        $to = $nextLayer.Values | Where-Object ID -eq $from.ID
        if ([math]::Abs($to.Base-$from.Base) -le $tolerance) { continue }
        $changeLog.Add([pscustomobject]@{
            Finding=$finding; ID=$from.ID; BeforeProbability=$from.Probability; AfterProbability=$to.Probability
            BeforeValue=$from.Base; AfterValue=$to.Base
        })
    }
    $priorLayer = $nextLayer
}
$final = Build-Layer $fullInputs $true
if ([math]::Abs($originalAudit.Weighted + (Sum-Decimal $weightedEffects.Change) - $final.Weighted) -gt $tolerance) {
    throw 'The findings do not reconcile to corrected weighted value.'
}

"Protected EBIT share as a valuation weight proxy A $aOperatingWeight B $bOperatingWeight C $cOperatingWeight D $dOperatingWeight."
"Corrected C and D returns $cReplacementR $dReplacementR. Corrected embedded Tesla excess $($teslaLiquid-$teslaInsuranceRestricted)."
"Corrected legacy group equity interest in F $($final.LegacyShare)."
"Corrected weighted value $($final.Weighted)."
$weightedEffects | Format-Table -AutoSize
$changeLog | Format-Table -AutoSize
$final.Values | Format-Table -AutoSize

$metrics = foreach ($id in 'A','B','C','D','E','F') {
    $before = $originalAudit.Runs.Base[$id]
    $after = $final.Runs.Base[$id]
    $freeze = $final.Runs.FixedRatios[$id]
    $p1 = $after.Rows[0]; $p6 = $after.Rows[5]; $p10 = $after.Rows[9]
    $cashRunning = $cashFloor = [decimal]0
    foreach ($row in $after.Rows) {
        $cashRunning += $row.FCFE
        $cashFloor = [math]::Min($cashFloor,$cashRunning)
    }
    $q = if ($id -eq 'F') { $auditFirstYear.A.Blocks } else { $auditFirstYear[$id].Blocks }
    [pscustomobject]@{
        ID=$id; December=$q[0]; Q1=$q[1]; P1Revenue=$p1.Sales; OriginalP1FCFE=$before.Rows[0].FCFE
        CorrectedP1EBIT=$p1.EBIT; CorrectedP1NI=$p1.NI; CorrectedP1FCFE=$p1.FCFE
        PeakCumulativeCashNeed=(-$cashFloor); IncrementalMarginP6ToP10=(($p10.EBIT-$p6.EBIT)/($p10.Sales-$p6.Sales))
        R=$after.R; g=$after.Growth; P10EBIT=$p10.EBIT; P10Margin=$after.P10OperatingMargin; P10Capex=$p10.Capex
        P10DA=$p10.DA; P10WC=$p10.WC; P10Debt=$p10.Debt
        P11NOPAT=$after.P11NOPAT; P11Investment=$after.P11Investment; P11FixedInvestment=$freeze.P11Investment
        P11NI=$after.P11NI; P11NetBorrow=$after.P11Borrowing; P11FCFE=$after.P11FCFE; Terminal=$after.Terminal
        PVTen=$after.PVTen; PVTV=$after.PVTerminal; EchoClaim=$after.Echo
    }
}
foreach ($line in $metrics) { $line | Format-List }
'Apollo interest by modeled year, USD billions'
$final.Runs.Base.A.Rows.ApolloInterest

if ($WriteSchedules) {
    $final.Values | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-valuations.csv') -NoTypeInformation
    $changeLog | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-change-log.csv') -NoTypeInformation
    $metrics | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-metrics.csv') -NoTypeInformation
    $allSensitivities = foreach ($name in $final.Runs.Keys) {
        foreach ($id in 'A','B','C','D','E','F') {
            foreach ($row in $final.Runs[$name][$id].Rows) {
                $row | Select-Object @{Name='Scenario';Expression={$name}},*
            }
        }
    }
    $allSensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-schedules.csv') -NoTypeInformation
}
