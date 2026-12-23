param([string]$OutputDirectory = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'

# USD millions unless a rate, day count, or share count is explicitly indicated.
$valuationDate = [datetime]'2026-12-21'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$discount = $treasury + $erp
$growth = 0.0325
$shares = 58.586893
$financialDebt = 0.0
$openingDebtRate = 0.0
$regionalNames = @('Americas','EMEA','APAC')
$productNames = @('Cloud','License','Maintenance','Services','Hardware')
$sepCash = 199.449
$sepForeignCash = 135.2
$minimumDomestic = 50.0
$minimumForeign = 25.0
$fy26GuideRevenue = 1177.0
$fy26GuideMargin = 0.242
$fy26Q4Cfo = 124.0
$fy26Q4Capex = 4.2
$fy26Q4OwnerFinancingOut = 68.0
$foreignOperatingCashShare = 0.35
$fy26Q4Product = @{Cloud=136; License=0.804; Maintenance=26; Services=122; Hardware=6}
$nineMonths = @(
    @{Cloud=289.877; License=6.022; Maintenance=70.352; Services=292.764; Hardware=15.712},
    @{Cloud=73.775; License=1.242; Maintenance=13.659; Services=76.587; Hardware=0.694},
    @{Cloud=14.631; License=0.527; Maintenance=6.333; Services=23.830; Hardware=0.191}
)
$q4Prior = @(
    @{Cloud=82.264; License=2.449; Maintenance=25.066; Services=86.276; Hardware=6.491},
    @{Cloud=22.007; License=0.165; Maintenance=5.125; Services=26.275; Hardware=0.406},
    @{Cloud=4.287; License=0.029; Maintenance=2.088; Services=7.460; Hardware=0.001}
)
$sepBalance = @{ AR=268.110; OtherOperatingAssets=36.049; Commissions=58.1; PPandE=23.823; ROU=44.435; Goodwill=62.239; DTA=58.608; Deferred=348.090; Accruals=145.082; Lease=56.627; TaxPayable=0.271; TotalAssets=750.813; Equity=200.743 }
$decBalance = @{ AR=241.0; OtherOperatingAssets=37.0; Commissions=60.0; PPandE=26.0; ROU=44.435; Goodwill=62.239; DTA=53.108; Deferred=362.0; Accruals=149.0; Lease=56.627; TaxPayable=0.271 }
$effectiveTax = @(0.25,0.251,0.264,0.265)
$taxUse = @(12.025,11.0,8.5,7.0,6.0,5.5)
$royalty = 0.25
$regionalCostFactor = @(0.99,1.055,1.005)
$regionalOpsFactor = @(1.0,1.07,0.98)
$regionalDays = @(0,1.5,-4.0)
$operatingCashRate = 75.0/1177.0
$recessionDecline = 0.051
$peer = @{ EBIT=209.978; Revenue=728.992; Pretax=217.090; Tax=53.323; Assets=1895.7; Cash=356.526; PriorAssets=1647.4; PriorCash=236.138 }
$protectedReturn = 0.11
$matureTransitionYears = 4

# Absolute new-customer/competitive wins are recognized-equivalent dollars, not signed TCV.
# CloudExisting is price+retention+cross-sell on the opening revenue proxy before conversions.
# Cost endpoint order: cloud, services, maintenance, license, R&D, selling, G&A, SBC, capex, D&A.
$costStart = @(0.268,0.600,0.320,0.155,0.105,0.069,0.054,0.104,0.010,0.0059)
$outcomes = [ordered]@{
    A=@{ Name='Cloud Conversion'; Prob=.50; Years=20; Target5=1900; Target10=2850;
         New=@(78,42,91,96,92,88,91,92,91,89); CloudExisting=@(.055,.025,.057,.054,.048,.043,.039,.035,.031,.028); Share=@(.732,.210,.058);
         Convert=.095; MaintLoss=.022; PriceFactor=1.0; ConversionUplift=1.9; ProjectStart=1.78; ProjectEnd=1.34; SupportRate=.37;
         LaterCloud=@(.075,.069,.060,.054,.050,.047,.044,.041,.039,.037);
         CostEnd=@(.285,.610,.320,.145,.109,.078,.052,.085,.011,.0070);
         Dso=73; Deferred=.565; Commission=.110; HasMoat=$true }
    B=@{ Name='Suite Standardization'; Prob=.25; Years=20; Target5=2350; Target10=4000;
         New=@(89,54,129,151,157,155,157,159,162,160); CloudExisting=@(.061,.030,.071,.076,.073,.068,.064,.059,.053,.047); Share=@(.665,.250,.085);
         Convert=.108; MaintLoss=.020; PriceFactor=1.0; ConversionUplift=2.1; ProjectStart=1.80; ProjectEnd=1.28; SupportRate=.355;
         LaterCloud=@(.080,.073,.066,.061,.056,.051,.047,.043,.040,.037);
         CostEnd=@(.270,.590,.320,.145,.110,.083,.047,.085,.012,.0075);
         Dso=71; Deferred=.575; Commission=.118; HasMoat=$true }
    C=@{ Name='Switching Costs Erode'; Prob=.15; Years=10; Target5=1350; Target10=1650;
         New=@(67,35,46,52,56,51,50,48,45,43); CloudExisting=@(.034,.003,-.029,-.039,-.035,-.023,-.012,-.005,0,.002); Share=@(.779,.177,.044);
         Convert=.088; MaintLoss=.047; PriceFactor=.97; ConversionUplift=1.5; ProjectStart=1.73; ProjectEnd=1.38; SupportRate=.365;
         CostEnd=@(.324,.644,.355,.168,.100,.080,.055,.087,.010,.0067);
         Dso=79; Deferred=.475; Commission=.095; HasMoat=$false }
    D=@{ Name='Reliability Shock'; Prob=.05; Years=20; Target5=1450; Target10=2350;
         New=@(78,42,29,43,58,72,83,88,91,91); CloudExisting=@(.055,.025,-.049,-.028,.025,.039,.043,.041,.036,.031); Share=@(.740,.207,.053);
         Convert=.095; MaintLoss=.030; PriceFactor=1.0; ConversionUplift=1.75; ProjectStart=1.78; ProjectEnd=1.34; SupportRate=.365;
         LaterCloud=@(.087,.078,.063,.056,.050,.047,.044,.041,.039,.037);
         CostEnd=@(.299,.615,.332,.147,.112,.079,.054,.086,.012,.0075);
         Dso=76; Deferred=.545; Commission=.110; HasMoat=$false }
    E=@{ Name='Litigation Cash Loss'; Prob=.04; Years=20; Target5=1900; Target10=2850; Parent='A'; HasMoat=$true }
    F=@{ Name='Funding Failure'; Prob=.01 }
}
$event = @{
    DCloudCredits=@{3=25.0;4=10.0}
    DRemediation=@{3=45.0;4=18.0;5=6.0}
    ELoss=@{2=2.0;3=3.0;4=25.0}
}
# Year-3 distressed estate, with corporate cash already included in the waterfall.
$distress = @{ Year=3; Cash=32; GrossAR=155; ARRecovery=.54; PPE=13; TransferableRevenue=75; TransferMultiple=1.4; Other=8; TradeAndEmployee=91; Tax=5; ContractRefunds=76; LeaseAndHostingExit=33; AdministrationAndWinddown=41 }

function Measure-Total($values) {
    [double](($values | Measure-Object -Sum).Sum)
}
function Get-Ramp($begin, $end, $step, $span) {
    $begin + ($end-$begin)*[math]::Min(1.0, [math]::Max(0.0, $step/$span))
}
function New-Ledgers($rows) {
    $result = @()
    foreach($row in $rows) { $result += $row.Clone() }
    $result
}
function Get-SegmentTotal($rows, $product) {
    $total = 0.0
    foreach($row in $rows) { $total += $row[$product] }
    $total
}
function Get-RevenueTotal($rows) {
    $total = 0.0
    foreach($row in $rows) {
        foreach($product in $productNames) { $total += $row[$product] }
    }
    $total
}

$q4Days = ([datetime]'2027-01-01' - [datetime]'2026-10-01').Days
$stubDays = ([datetime]'2026-12-31' - $valuationDate).Days
$stub = $stubDays / $q4Days
$elapsed = 1 - $stub
$cashBridgeBeforeOwner = $fy26Q4Cfo - $fy26Q4Capex
$cashAtDate = $sepCash + $elapsed*($cashBridgeBeforeOwner - $fy26Q4OwnerFinancingOut)
$foreignAtDate = $sepForeignCash + $elapsed*$foreignOperatingCashShare*$cashBridgeBeforeOwner
$domesticAtDate = $cashAtDate - $foreignAtDate
$restrictedForecastCash = [math]::Max(0.0, $foreignAtDate - $minimumForeign)
$excess = [math]::Max(0.0, $domesticAtDate - $minimumDomestic)
$openingCash = $minimumDomestic + $minimumForeign
$investedLatest = $sepBalance.Equity - $sepCash + $openingCash
$leverage = $financialDebt / $investedLatest
$peerTaxRate = $peer.Tax / $peer.Pretax
$peerReturn = $peer.EBIT * (1-$peerTaxRate) / (($peer.Assets-$peer.Cash+$peer.PriorAssets-$peer.PriorCash)/2)
if ([math]::Abs((Measure-Total ($outcomes.Values | ForEach-Object {$_.Prob})) - 1) -gt 1e-10) { throw 'Invalid probability total.' }

$q4 = New-Ledgers $nineMonths
$run26 = New-Ledgers $nineMonths
foreach($product in $productNames) {
    $q4Scale = Get-SegmentTotal $q4Prior $product
    for($i=0; $i -lt 3; $i++) {
        $q4[$i][$product] = $fy26Q4Product[$product] * $q4Prior[$i][$product] / $q4Scale
        $run26[$i][$product] += $q4[$i][$product]
    }
}
if ([math]::Abs((Get-RevenueTotal $run26) - $fy26GuideRevenue) -gt 1e-8) { throw 'Fiscal bridge fails.' }

function Get-Sales($case, $id) {
    $prior = $run26
    $previousAdds = @(76.0,24.0,5.0)
    $legacyService = @(($run26[0].Services * .18), ($run26[1].Services * .18), ($run26[2].Services * .18))
    $priorTotal = Get-RevenueTotal $prior
    for($year=1; $year -le $case.Years; $year++) {
        $gross = New-Ledgers $prior
        $net = New-Ledgers $prior
        $addsNow = @()
        $addsFromNew = 0.0
        $addsFromConvert = 0.0
        $installed = 0.0
        $cycleFactor = 1.0
        for($i=0; $i -lt 3; $i++) {
            $migration = $prior[$i].Maintenance*$case.Convert
            $migrationCloud = $migration*$case.ConversionUplift
            $growthInPlace = Get-Ramp .027 .012 ($year - 10) 10
            if($year -le 10) { $growthInPlace = $case.CloudExisting[$year-1] }
            $retained = $prior[$i].Cloud * (1 + $growthInPlace)
            if ($year -le 10) {
                $new = $case.New[$year-1] * $case.Share[$i] * $case.PriceFactor
            } else {
                $rate = $case.LaterCloud[$year-11]
                $new = [math]::Max(0.0, $prior[$i].Cloud * (1+$rate) - $retained - $migrationCloud)
            }
            $addsNow += $new + $migrationCloud
            $addsFromNew += $new
            $addsFromConvert += $migrationCloud
            $installed += $retained
            $gross[$i].Cloud = $retained + $new + $migrationCloud
            $gross[$i].Maintenance = [math]::Max(0.0,$prior[$i].Maintenance - $migration - $prior[$i].Maintenance*$case.MaintLoss)
            $gross[$i].License = $prior[$i].License * .89
            $legacyService[$i] *= $gross[$i].Maintenance/$prior[$i].Maintenance
            $attach = Get-Ramp $case.ProjectStart $case.ProjectEnd ($year-1) 13
            $gross[$i].Services = $gross[$i].Cloud*$case.SupportRate + $attach*(.58*$addsNow[$i]+.42*$previousAdds[$i]) + $legacyService[$i]
            $gross[$i].Hardware = $gross[$i].Services * ($run26[$i].Hardware/$run26[$i].Services)
        }
        if($year -eq 2) {
            $fixed = (Get-SegmentTotal $gross 'Cloud') + (Get-SegmentTotal $gross 'Maintenance') + (Get-SegmentTotal $gross 'License')
            $exposed = (Get-SegmentTotal $gross 'Services') + (Get-SegmentTotal $gross 'Hardware')
            $cycleFactor = ($priorTotal*(1-$recessionDecline)-$fixed)/$exposed
            if($cycleFactor -le 0 -or $cycleFactor -ge 1) { throw "Invalid service shock in $id." }
        }
        $credits = 0.0
        if($id -eq 'D' -and $event.DCloudCredits.ContainsKey($year)) { $credits=$event.DCloudCredits[$year] }
        for($i=0; $i -lt 3; $i++) {
            $net[$i].Cloud=$gross[$i].Cloud-$credits*$case.Share[$i]
            $net[$i].License=$gross[$i].License
            $net[$i].Maintenance=$gross[$i].Maintenance
            $net[$i].Services=$gross[$i].Services*$cycleFactor
            $net[$i].Hardware=$gross[$i].Hardware*$cycleFactor
            if($year -eq 1) {
                foreach($product in $productNames) {
                    $q4Share = $q4[$i][$product] / $run26[$i][$product]
                    $net[$i][$product] += $stub*($q4[$i][$product] - $gross[$i][$product]*$q4Share)
                }
            }
        }
        [pscustomobject]@{ Net=$net; Installed=$installed; AddNew=$addsFromNew; AddMigration=$addsFromConvert; Credits=$credits; CycleFactor=$cycleFactor; FiscalTotal=(Get-RevenueTotal $gross); ReportTotal=(Get-RevenueTotal $net) }
        $prior = $gross
        $previousAdds = $addsNow
        # Recurring balances exclude temporary service credits. Services reset after delayed projects.
        $priorTotal = Get-RevenueTotal $net
    }
}

function Get-Projection($case, $id, $sales, $peak=$null, [double]$loanShare=$leverage, [int]$transitionYears=$matureTransitionYears) {
    $last = $decBalance.Clone()
    $last.Cash = $openingCash
    $last.Debt = $financialDebt
    $last.MatureGrowthAssets = 0.0
    $last.Revenue = $fy26GuideRevenue
    $last.Equity = $last.Cash+$restrictedForecastCash+$last.AR+$last.OtherOperatingAssets+$last.Commissions+$last.PPandE+$last.ROU+$last.Goodwill+$last.DTA-$last.Deferred-$last.Accruals-$last.Lease-$last.TaxPayable-$last.Debt
    for($year=1; $year -le $case.Years; $year++) {
        $rec = $sales[$year-1]
        $regions = $rec.Net
        $revenue = $rec.ReportTotal
        $usePeak = ($null -ne $peak -and $year -ge $peak.Year)
        $cost = @(for($j=0; $j -lt $costStart.Count; $j++) {
            Get-Ramp $costStart[$j] $case.CostEnd[$j] ($year-1) ([math]::Min(13,$case.Years-1))
        })
        $remediation = 0.0
        if($id -eq 'D' -and $event.DRemediation.ContainsKey($year)) { $remediation=$event.DRemediation[$year] }
        $ordinarySeverance = .004
        if($id -eq 'C' -and $year -le 5) { $ordinarySeverance=.007 }
        if($year -eq 2) {
            $cost[1] += .045
            $ordinarySeverance += .005
        }
        if($id -eq 'D' -and $year -in @(3,4)) {
            $cost[0] += .025
            $cost[1] += .020
        }
        if($usePeak) {
            $cost=$peak.CostRates.Clone()
            $ordinarySeverance=$peak.SeveranceRate
            $remediation=0.0
        }
        $dso = Get-Ramp 75 $case.Dso ($year-1) 5
        $defRatio = Get-Ramp .566 $case.Deferred ($year-1) 5
        if($year -eq 2) { $dso+=11; $defRatio-=.043 }
        if($id -eq 'D' -and $year -in @(3,4)) { $dso+=12; $defRatio-=.05 }
        $commRate = Get-Ramp .116 $case.Commission ($year-1) 7
        $cashRate=$operatingCashRate
        $accrualRate=.124
        $assetsRate=.031
        if($usePeak) {
            $dso=$peak.Dso
            $defRatio=$peak.DefRate
            $commRate=$peak.CommRate
            $cashRate=$peak.CashRate
            $accrualRate=$peak.AccrualRate
            $assetsRate=$peak.AssetsRate
        }
        $balance = @{ AR=0.; OtherOperatingAssets=$revenue*$assetsRate; Commissions=0.; Deferred=0.; Accruals=$revenue*$accrualRate; Cash=$revenue*$cashRate; Revenue=$revenue; ROU=$last.ROU; Lease=$last.Lease; Goodwill=$last.Goodwill; TaxPayable=$last.TaxPayable }
        $capex=$revenue*$cost[8]
        $da=$revenue*$cost[9]
        $balance.PPandE=$last.PPandE + $capex - $da
        $sbc=$revenue*$cost[7]
        $rd=$revenue*$cost[4]
        $selling=0.0
        $ga=0.0
        $direct=0.0
        $cloudCost=0.0
        $serviceCost=0.0
        $otherDirect=0.0
        $geo = @()
        $royaltyCredit = 0.0
        for ($i=1; $i -lt 3; $i++) { $royaltyCredit += $royalty*($regions[$i].Cloud+$regions[$i].License) }
        for($i=0; $i -lt 3; $i++) {
            $region = $regions[$i]
            $rev = Measure-Total $region.Values
            $baseCloudCost = ($region.Cloud+$rec.Credits*$case.Share[$i])*$cost[0]*$regionalCostFactor[$i]
            $baseServicesCost = $region.Services*$cost[1]*$regionalCostFactor[$i]
            $baseOtherDirect = ($region.Maintenance*$cost[2] + $region.License*$cost[3])*$regionalCostFactor[$i]
            $costOfSales=$baseCloudCost+$baseServicesCost+$baseOtherDirect
            $regionalSelling = $rev*$cost[5]*$regionalOpsFactor[$i]
            $regionalGa = $rev*$cost[6]*$regionalOpsFactor[$i]
            $localDa = $rev*$cost[9]
            $localSbc = $rev*$cost[7]*.21
            $localRd = 0.0
            $sharedRemediation = 0.0
            $transfer = $royalty*($region.Cloud+$region.License)
            if($i -eq 0) {
                $transfer=-$royaltyCredit
                $localRd=$rd
                $localSbc+=.79*$sbc
                $sharedRemediation=$remediation
            }
            $regionAr=$rev*($dso+$regionalDays[$i])/365
            $regionDeferred=($region.Cloud+$region.Maintenance)*$defRatio
            $regionCommission=$region.Cloud*$commRate
            $regionArPlus=$regionAr+$rev*($assetsRate-$accrualRate)-$regionDeferred
            $balance.AR+=$regionAr
            $balance.Deferred+=$regionDeferred
            $balance.Commissions+=$regionCommission
            $cloudCost+=$baseCloudCost
            $serviceCost+=$baseServicesCost
            $otherDirect+=$baseOtherDirect
            $selling+=$regionalSelling
            $ga+=$regionalGa
            $direct+=$costOfSales
            $geo += [pscustomobject]@{
                Region=$regionalNames[$i]; Revenue=$rev; Cloud=$region.Cloud; Maintenance=$region.Maintenance; License=$region.License; Services=$region.Services; Hardware=$region.Hardware
                Direct=$costOfSales; Selling=$regionalSelling; GA=$regionalGa; RD=$localRd; SBC=$localSbc; Royalties=$transfer; DA=$localDa
                Capex=$rev*$cost[8]; AR=$regionAr; Deferred=$regionDeferred; Commissions=$regionCommission; OperatingWC=$regionArPlus
                EBIT=$rev-$costOfSales-$transfer-$regionalSelling-$regionalGa-$localRd-$localSbc-$localDa-$rev*$ordinarySeverance-$sharedRemediation
            }
        }
        if($usePeak) {
            foreach($item in @('AR','OtherOperatingAssets','Commissions','Deferred','Accruals')) {
                $balance[$item]=$peak.Balance[$item]*$revenue/$peak.Revenue
            }
        }
        $ebit=$revenue-$direct-$selling-$ga-$rd-$sbc-$da-$ordinarySeverance*$revenue-$remediation
        $peakMixAdjustment=0.0
        if($usePeak) {
            $peakMixAdjustment=$revenue*$peak.Margin-$ebit
            foreach($item in $geo) { $item.EBIT += $peakMixAdjustment*$item.Revenue/$revenue }
            $ebit += $peakMixAdjustment
        }
        if([math]::Abs((Measure-Total ($geo | ForEach-Object {$_.EBIT}))-$ebit) -gt 1e-7) { throw "Regional EBIT fails for $id/$year." }
        $interest=$last.Debt*$openingDebtRate
        $taxRate=$effectiveTax[[math]::Min($year-1,$effectiveTax.Count-1)]
        $bookTax=($ebit-$interest)*$taxRate
        $nopat=$ebit*(1-$taxRate)
        $taxDraw=0.0
        if($year -le $taxUse.Count){ $taxDraw=[math]::Min($taxUse[$year-1],$last.DTA) }
        $balance.DTA=$last.DTA-$taxDraw
        $legal=0.0
        if($id -eq 'E' -and $event.ELoss.ContainsKey($year)){ $legal=$event.ELoss[$year] }
        $netIncome=$ebit-$interest-$bookTax-$legal
        $workingCapital=$balance.AR+$balance.OtherOperatingAssets-$balance.Deferred-$balance.Accruals
        $lastWC=$last.AR+$last.OtherOperatingAssets-$last.Deferred-$last.Accruals
        $changeWC=$workingCapital-$lastWC
        $other=($balance.Commissions-$last.Commissions)+($balance.Cash-$last.Cash)-$taxDraw
        # Net incremental mature-market growth assets close the gap to the mandated terminal return.
        # All spending in this line is additional to expensed development and reported-type capex.
        $growthAssetInvestment=0.0
        if($transitionYears -gt 0 -and $year -gt $case.Years-$transitionYears) {
            $matureReturn=[double]$discount
            if($case.HasMoat) { $matureReturn=$protectedReturn }
            $phase=($year-($case.Years-$transitionYears))/$transitionYears
            $growthAssetInvestment=$phase*[math]::Max(0.0,$growth/$matureReturn*$nopat-($capex-$da+$changeWC+$other))
        }
        $other += $growthAssetInvestment
        $balance.MatureGrowthAssets=$last.MatureGrowthAssets+$growthAssetInvestment
        $netInvestment=$capex-$da+$changeWC+$other
        $borrowing=$loanShare*$netInvestment
        $balance.Debt=$last.Debt+$borrowing
        $owner=$netIncome-$netInvestment+$borrowing
        $balance.Equity=$last.Equity+$netIncome-$owner
        $assets=$balance.Cash+$restrictedForecastCash+$balance.AR+$balance.OtherOperatingAssets+$balance.Commissions+$balance.PPandE+$balance.ROU+$balance.Goodwill+$balance.DTA+$balance.MatureGrowthAssets
        $liabilities=$balance.Deferred+$balance.Accruals+$balance.Lease+$balance.TaxPayable+$balance.Debt
        $residual=$assets-$liabilities-$balance.Equity
        if([math]::Abs($residual) -gt 1e-7) { throw "Balance sheet fails for $id/$year." }
        [pscustomobject]@{
            Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue; RevGrowth=($revenue/$last.Revenue-1)
            Geo=$geo; Cloud=(Get-SegmentTotal $regions 'Cloud'); Services=(Get-SegmentTotal $regions 'Services'); Legacy=(Get-SegmentTotal $regions 'Maintenance')+(Get-SegmentTotal $regions 'License'); Hardware=(Get-SegmentTotal $regions 'Hardware')
            CloudCost=$cloudCost; ServiceCost=$serviceCost; OtherDirect=$otherDirect; RD=$rd; Selling=$selling; GA=$ga; SBC=$sbc
            Restructuring=$ordinarySeverance*$revenue; Remediation=$remediation; PeakMixAdjustment=$peakMixAdjustment
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; BookTax=$bookTax; CashTax=$bookTax-$taxDraw; TaxRate=$taxRate; NOPAT=$nopat; Legal=$legal; NetIncome=$netIncome
            Capex=$capex; DA=$da; WC=$changeWC; Other=$other; GrowthAssetInvestment=$growthAssetInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; Owner=$owner
            Dso=$dso; DefRate=$defRatio; CommRate=$commRate; CostRates=$cost; SeveranceRate=$ordinarySeverance; AccrualRate=$accrualRate; AssetsRate=$assetsRate; CashRate=$cashRate
            Balance=$balance; TotalAssets=$assets; Liabilities=$liabilities; BalanceCheck=$residual
            Installed=$rec.Installed; New=$rec.AddNew; Migration=$rec.AddMigration; Credits=$rec.Credits; CycleFactor=$rec.CycleFactor
        }
        $last=$balance
    }
}

function Get-DCF($periods, $scenario, [double]$rate, [double]$loanShare=$leverage) {
    $last=$periods[-1]
    $return=[double]$rate
    if($scenario.HasMoat) { $return=$protectedReturn }
    $terminalRevenue=$last.Revenue*(1+$growth)
    $terminalEBIT=$terminalRevenue*$last.Margin
    $terminalNOPAT=$terminalEBIT*(1-$last.TaxRate)
    $terminalNetIncome=$terminalNOPAT-$last.Balance.Debt*$openingDebtRate*(1-$last.TaxRate)
    $terminalInvestment=$growth/$return*$terminalNOPAT
    $terminalBorrowing=$loanShare*$terminalInvestment
    $terminalCF=$terminalNetIncome-$terminalInvestment+$terminalBorrowing
    $pvEx=0.0
    foreach($p in $periods) { $pvEx += $p.Owner/[math]::Pow(1+$rate,$p.Year) }
    $tv=$terminalCF/($rate-$growth)
    $pvTV=$tv/[math]::Pow(1+$rate,$last.Year)
    $equity=$pvEx+$pvTV+$excess
    [pscustomobject]@{
        PerShare=([math]::Max(0.0,$equity)/$shares); Unfloored=$equity/$shares; PVForecast=$pvEx; TV=$tv; PVTerminal=$pvTV; Equity=$equity; Return=$return
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNetIncome; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCF=$terminalCF; ReinvestmentShare=$growth/$return
    }
}

$distGross=$distress.Cash+$distress.GrossAR*$distress.ARRecovery+$distress.PPE+$distress.TransferableRevenue*$distress.TransferMultiple+$distress.Other
$distClaims=$distress.TradeAndEmployee+$distress.Tax+$distress.ContractRefunds+$distress.LeaseAndHostingExit+$distress.AdministrationAndWinddown
$distResidual=$distGross-$distClaims
function Get-Recovery([double]$rate) {
    $distResidual/[math]::Pow(1+$rate,$distress.Year)/$shares
}

$summary=@()
$salesCache=@{}
$schedules=@{}
$baseValues=@{}
foreach($id in $outcomes.Keys) {
    $scenario=$outcomes[$id]
    if($id -eq 'F') {
        $unfloored=Get-Recovery $discount
        $summary += [pscustomobject]@{ID=$id; Name=$scenario.Name; Probability=$scenario.Prob; PerShare=[math]::Max(0.0,$unfloored); Low=[math]::Max(0.0,(Get-Recovery ($discount-.01))); High=[math]::Max(0.0,(Get-Recovery ($discount+.01))); ZeroDebt=[math]::Max(0.0,$unfloored); Peak='—'; Unfloored=$unfloored}
        continue
    }
    $driver=$scenario
    if($scenario.ContainsKey('Parent')) { $driver=$outcomes[$scenario.Parent] }
    $cacheId=$id
    if($scenario.ContainsKey('Parent')) { $cacheId=$scenario.Parent }
    if(-not $salesCache.ContainsKey($cacheId)) { $salesCache[$cacheId]=@(Get-Sales $driver $id) }
    $sales=$salesCache[$cacheId]
    $periods=@(Get-Projection $driver $id $sales)
    $peak=$periods | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='Year';Descending=$false} | Select-Object -First 1
    $base=Get-DCF $periods $scenario $discount
    $peakCF=@(Get-Projection $driver $id $sales $peak)
    $debtFree=@(Get-Projection $driver $id $sales $null 0.0)
    $cashOnly=@(Get-Projection $driver $id $sales $null $leverage 0)
    $cashOnlyValue=(Get-DCF $cashOnly $scenario $discount).PerShare
    $schedules[$id]=$periods
    $baseValues[$id]=$base
    $summary += [pscustomobject]@{
        ID=$id; Name=$scenario.Name; Probability=$scenario.Prob; PerShare=$base.PerShare
        Low=(Get-DCF $periods $scenario ($discount-.01)).PerShare; High=(Get-DCF $periods $scenario ($discount+.01)).PerShare
        ZeroDebt=(Get-DCF $debtFree $scenario $discount 0.0).PerShare; Peak=(Get-DCF $peakCF $scenario $discount).PerShare
        PeakYear=$peak.Year; NoTransition=$cashOnlyValue; Unfloored=$base.Unfloored; P5=$periods[4].Revenue; P10=$periods[9].Revenue
        P5Gap=$periods[4].Revenue/$scenario.Target5-1; P10Gap=$periods[9].Revenue/$scenario.Target10-1; LastGrowth=$periods[-1].RevGrowth
        LastMargin=$periods[-1].Margin; Return=$base.Return
    }
}
$weighted = Measure-Total ($summary | ForEach-Object {$_.Probability*$_.PerShare})
$outcomeRows = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$sensitivityRows = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Peak ratios |','|---|---:|---:|---:|---:|')
foreach($row in $summary) {
    $outcomeRows += '| {0} | {1} | {2:N2} | {3:C2} |' -f $row.ID,$row.Name,$row.Probability,$row.PerShare
    $peakValue=$row.Peak
    if($row.ID -ne 'F') { $peakValue='{0:C2} (P{1})' -f $row.Peak,$row.PeakYear }
    $sensitivityRows += '| {0} | {1:C2} | {2:C2} | {3:C2} | {4} |' -f $row.ID,$row.Low,$row.High,$row.ZeroDebt,$peakValue
}
$outcomeRows += '| | Probability-weighted | 1.00 | {0:C2} |' -f $weighted
$outcomeRows | Set-Content (Join-Path $OutputDirectory '02-model-outcomes.md') -Encoding UTF8
$sensitivityRows | Set-Content (Join-Path $OutputDirectory '02-model-sensitivities.md') -Encoding UTF8
$summary | Export-Csv (Join-Path $OutputDirectory '02-model-summary.csv') -NoTypeInformation -Encoding UTF8
$terminalRows=@()
foreach($id in $schedules.Keys | Sort-Object) {
    $b=$baseValues[$id]
    $terminalRows += [pscustomobject]@{
        ID=$id; PVForecast=$b.PVForecast; PVTerminal=$b.PVTerminal; TV=$b.TV; Equity=$b.Equity; Return=$b.Return; ReinvestShare=$b.ReinvestmentShare
        TerminalRevenue=$b.TerminalRevenue; TerminalNOPAT=$b.TerminalNOPAT; TerminalNI=$b.TerminalNI; TerminalInvestment=$b.TerminalInvestment; TerminalCF=$b.TerminalCF
    }
    $all=@()
    $geoAll=@()
    $markdown=@('| P | Revenue | Cloud | Services | Legacy and hardware | EBIT | EBIT margin | Net income | Capex | D&A | WC investment | Other | Owner CF | Net operating assets |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($p in $schedules[$id]) {
        $bals=$p.Balance
        $netAssets=$p.TotalAssets-$p.Liabilities-$restrictedForecastCash+$bals.Debt
        $markdown += '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:P1} | {7:N0} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N0} | {13:N0} |' -f $p.Year,$p.Revenue,$p.Cloud,$p.Services,($p.Legacy+$p.Hardware),$p.EBIT,$p.Margin,$p.NetIncome,$p.Capex,$p.DA,$p.WC,$p.Other,$p.Owner,$netAssets
        $all += [pscustomobject]@{
            Period=$p.Year; Date=$p.Date; Revenue=$p.Revenue; Cloud=$p.Cloud; Services=$p.Services; LicenseAndMaintenance=$p.Legacy; Hardware=$p.Hardware
            InstalledCloud=$p.Installed; NewCloud=$p.New; Migrations=$p.Migration; ServiceCredits=$p.Credits
            HostingAndCloudDelivery=$p.CloudCost; ServiceDelivery=$p.ServiceCost; OtherDirectCosts=$p.OtherDirect; RD=$p.RD; SalesMarketing=$p.Selling; GA=$p.GA; SBC=$p.SBC
            Restructuring=$p.Restructuring; Remediation=$p.Remediation; OperatingIncome=$p.EBIT; NetInterest=$p.Interest; BookTax=$p.BookTax; CashTax=$p.CashTax; Litigation=$p.Legal; NetIncomeToCommon=$p.NetIncome
            Capex=$p.Capex; DA=$p.DA; WorkingCapitalInvestment=$p.WC; OtherReinvestment=$p.Other; MatureGrowthInvestment=$p.GrowthAssetInvestment; NetInvestment=$p.NetInvestment; NetBorrowing=$p.Borrowing; OwnerCashFlow=$p.Owner
            AR=$bals.AR; PrepaidsAndOtherOpAssets=$bals.OtherOperatingAssets; Commissions=$bals.Commissions; PPE=$bals.PPandE; LeaseAssets=$bals.ROU; Goodwill=$bals.Goodwill; DTA=$bals.DTA; MatureGrowthAssets=$bals.MatureGrowthAssets
            OperatingCash=$bals.Cash; UnavailableCash=$restrictedForecastCash; TotalAssets=$p.TotalAssets; Liabilities=$p.Liabilities
            CustomerAdvances=$bals.Deferred; OtherOpAccruals=$bals.Accruals; LeaseLiabilities=$bals.Lease; TaxPayable=$bals.TaxPayable; Debt=$bals.Debt; Equity=$bals.Equity; BalanceCheck=$p.BalanceCheck; NetOperatingAssets=$netAssets
        }
        foreach($item in $p.Geo) {
            $geoAll += [pscustomobject]@{
                Period=$p.Year; Region=$item.Region; Cloud=$item.Cloud; License=$item.License; Maintenance=$item.Maintenance; Services=$item.Services; Hardware=$item.Hardware
                Revenue=$item.Revenue; Direct=$item.Direct; SalesMarketing=$item.Selling; GA=$item.GA; RD=$item.RD; SBC=$item.SBC; DA=$item.DA; Royalties=$item.Royalties; EBIT=$item.EBIT
                Capex=$item.Capex; AR=$item.AR; DeferredRevenue=$item.Deferred; DeferredCommissions=$item.Commissions; OperatingWorkingCapital=$item.OperatingWC
            }
        }
    }
    $all | Export-Csv (Join-Path $OutputDirectory "02-model-${id}-financials.csv") -NoTypeInformation -Encoding UTF8
    $geoAll | Export-Csv (Join-Path $OutputDirectory "02-model-${id}-segments.csv") -NoTypeInformation -Encoding UTF8
    $markdown | Set-Content (Join-Path $OutputDirectory "02-model-${id}-schedule.md") -Encoding UTF8
}
$terminalRows | Export-Csv (Join-Path $OutputDirectory '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8
'Discount {0:P2}; g {1:P2}; Opening cash {2:N3}; US {3:N3}; foreign {4:N3}; unavailable foreign {5:N3}; excess {6:N3}; latest operating invested capital {7:N3}; L {8:P2}; Peer return {9:P2}.' -f $discount,$growth,$cashAtDate,$domesticAtDate,$foreignAtDate,$restrictedForecastCash,$excess,$investedLatest,$leverage,$peerReturn
'F estate proceeds {0:N2}; claims {1:N2}; residual {2:N2}; unfloored discounted per share {3:C2}.' -f $distGross,$distClaims,$distResidual,(Get-Recovery $discount)
$summary | Format-Table ID,PerShare,P5,P10,P5Gap,P10Gap,LastGrowth,LastMargin,PeakYear
$terminalRows | Format-Table ID,PVForecast,PVTerminal,TV,TerminalNOPAT,TerminalInvestment,TerminalCF
$outcomeRows
$sensitivityRows







