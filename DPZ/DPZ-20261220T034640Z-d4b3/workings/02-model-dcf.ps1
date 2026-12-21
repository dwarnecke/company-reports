$ErrorActionPreference = 'Stop'
$modelCulture = [Globalization.CultureInfo]::InvariantCulture.Clone()
$modelCulture.NumberFormat.PercentPositivePattern = 1
$modelCulture.NumberFormat.PercentNegativePattern = 1
[Threading.Thread]::CurrentThread.CurrentCulture = $modelCulture

# All money is USD millions, units are stores and share count is millions.
# Sources and interpretations are in 02-model-assumptions.md.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$equityPremium = [decimal]0.0462
$requiredReturn = $treasury + $equityPremium
$terminalGrowth = .026
$erosionTerminalGrowth = .018
$shares = 32.975279
$operatingCash = 90.0
$latest = @{
    Cash=229.035; RestrictedCash=167.958; InterestReserve=49.8; AdAssets=97.983; AdLiabilities=96.639
    Receivables=286.489; Inventory=89.535; Prepaid=45.775; Payables=132.253; CurrentOther=184.247
    AccruedInterest=33.0; Casualty=62.241; DeferredCompAssets=28.079; OtherAssets=52.471; LongOther=56.715
    OwnedPlant=375.415; Software=163.513; Goodwill=7.870; OperatingROU=225.213; OperatingLease=235.919
    FinanceLease=126.613; SaleLeaseback=14.616; Dpc=15.175; DividendsPaidSeptember=67.553
}
$notePrincipal = @(940.0,379.0,826.625,648.0,500.0,972.5,500.0)
$noteCoupons = @(.04118,.04328,.02662,.03668,.04930,.03151,.05217)
# Anniversary year of expected repayment and fraction of that year at the replacement coupon.
$refiYears = @(1,1,2,3,4,5,6)
$refiFractions = @((5/12),(5/12),(2.5/12),(2.5/12),(5/12),(8/12),(5/12))
$leaseCoupon = .062
$debtCostAmortization = 6.5

$lastQ4 = @{ Owned=108.350; Royalty=212.698; Supply=935.584; Int=107.432; Ad=171.676; USRetail=3056.1; IntRetail=3240.4 }
$first36 = @{ Owned=225.359; Royalty=487.817; Supply=2176.835; Int=246.502; Ad=394.106; USRetail=7052.3; IntRetail=7377.8 }
$q426Changes = @{ Owned=-.235; Royalty=.025; Supply=.050; Int=.043; Ad=.018; USRetail=.022; IntRetail=.043 }
$q426OperatingGrowthBasis = 17.0 / 16.0
$cashCapexFY26 = 120.0
$cashCapexFirst36 = 60.829
$q426CashFromOps = 246.0 # FY25 Q4 $239.806M, +/- muted comps and stronger supply/royalties.
$pastBuybacks = 78.0 # Cash estimate for Sep 7-Dec 19, within recent pace, not a share-count forecast.
$pastFinancePrincipal = 1.4
$declaredDecemberDividend = 1.99 * 32.896056
$q426DA = 30.0
$q426Capex = $cashCapexFY26 - $cashCapexFirst36
$cutoffPre = 104.0/119.0
$cutoffPost = 15.0/119.0
$fy27Fraction = 1 - (14.0/112.0)*.31 # Remove final 14 days at FY25 Q4 revenue concentration.
$fy27TimeFraction = 350.0/364.0
$initial = @{ Owned=190; Franchise=7130; Canadian=665; Asia=4380; OtherInternational=11370 }
$initialOps = @{
    DeliveryTicket=26.0; PickupTicket=19.0; DeliveryOrderMix=.46
    OwnedFood=.304; OwnedLabor=.320; OwnedOtherCash=.235
    USSupport=151.0; SupplyFood=.702; SupplyLabor=280.0; SupplyOtherCash=244.0; SupplySupport=65.0
    InternationalSupport=48.0; CorporateCash=119.0; SBC=45.0
    Wages=.033; NonfoodInflation=.027; SupplyProductivity=.010
    OwnMaintenancePerStore=.046; SupplyMaintenance=42.0; SupplyGrowthPerStore=.055
    SoftwareMaintenance=46.0; SoftwareGrowth=6.0; InternationalCapex=1.2
    PlantDepreciation=.130; SoftwareAmortization=.209; BaseSoftwareCapexFY26=49.0
    OtherReinvestment=1.5; ReceivableDays=24.0; InventoryDays=12.5; PrepaidRatio=.009
    PayableDays=17.0; AccruedRatio=.030; CasualtyRatio=.012
    LeaseNewFunding=.09; LeasePrincipalPaid=10.0
}
# Effective run-rate prices and capacities. Common downswing in P3 and recovery in P4.
# Normal order growth arrays have the cycle adjustments applied separately.
$cases = @(
    @{ID='A'; Name='Franchise Compounding'; P=.50; Ref=.0615; R=.185; Tax=.222; Research=@(6000,7100);
        NetUS=@(120,120,45,130,125,115,105,95,90,85); NetOwned=0;
        Orders=@(.005,.003,.002,.003,.003,.003,.002,.002,.001,.001); Ticket=@(.020,.019,.018,.021,.020,.020,.020,.020,.020,.020);
        AsiaUnits=@(620,620,450,630,630,610,590,550,535,500); OtherUnits=@(95,110,40,135,125,100,90,75,65,60);
        AsiaComp=@(.017,.017,.014,.018,.017,.017,.016,.015,.014,.014); OtherComp=@(.012,.013,.010,.014,.014,.014,.014,.014,.014,.014);
        SupplyCapture=@(1,1,1,1,1,1,1,1,1,1); IntCapture=@(1,1,1,1,1,1,1,1,1,1); Spend=0; Cost=0},
    @{ID='B'; Name='Solo Meals'; P=.15; Ref=.0615; R=.185; Tax=.222; Research=@(6400,8300);
        NetUS=@(128,155,85,175,165,155,135,105,100,70); NetOwned=1;
        Orders=@(.014,.022,.025,.030,.029,.026,.023,.019,.016,.006); Ticket=@(.018,.016,.013,.015,.016,.018,.018,.019,.019,.018);
        AsiaUnits=@(620,620,450,630,630,610,590,550,535,500); OtherUnits=@(95,110,40,135,125,100,90,75,65,60);
        AsiaComp=@(.017,.017,.014,.018,.017,.017,.016,.015,.014,.014); OtherComp=@(.012,.013,.010,.014,.014,.014,.014,.014,.014,.014);
        SupplyCapture=@(1,1,1,1,1,1,1,1,1,1); IntCapture=@(1,1,1,1,1,1,1,1,1,1); Spend=7; Cost=8},
    @{ID='C'; Name='Asian Buildout'; P=.15; Ref=.0615; R=.185; Tax=.226; Research=@(6000,7200);
        NetUS=@(120,120,45,130,125,115,105,95,90,85); NetOwned=0;
        Orders=@(.005,.003,.002,.003,.003,.003,.002,.002,.001,.001); Ticket=@(.020,.019,.018,.021,.020,.020,.020,.020,.020,.020);
        AsiaUnits=@(790,940,800,1150,1150,1070,950,800,675,550); OtherUnits=@(95,110,40,135,125,100,90,75,65,60);
        AsiaComp=@(.030,.032,.026,.036,.034,.031,.029,.025,.022,.020); OtherComp=@(.012,.013,.010,.014,.014,.014,.014,.014,.014,.014);
        SupplyCapture=@(1,1,1,1,1,1,1,1,1,1); IntCapture=@(1,1,1,1,1,1,1,1,1,1); Spend=2; Cost=5},
    @{ID='D'; Name='Network Erosion'; P=.10; Ref=.068; R=[double]$requiredReturn; Tax=.222; Research=@(5000,5500);
        NetUS=@(90,25,-95,-105,-65,-25,0,20,35,45); NetOwned=-4;
        Orders=@(-.005,-.014,-.011,-.015,-.011,-.008,-.005,-.003,-.002,-.001); Ticket=@(.014,.010,.013,.013,.015,.017,.018,.019,.020,.020);
        AsiaUnits=@(620,620,450,630,630,610,590,550,535,500); OtherUnits=@(95,110,40,135,125,100,90,75,65,60);
        AsiaComp=@(.017,.017,.014,.018,.017,.017,.016,.015,.014,.014); OtherComp=@(.012,.013,.010,.014,.014,.014,.014,.014,.014,.014);
        SupplyCapture=@(1,.994,.981,.958,.945,.934,.924,.919,.919,.920); IntCapture=@(1,1,1,1,1,1,1,1,1,1); Spend=0; Cost=14},
    @{ID='E'; Name='Master Retrenchment'; P=.08; Ref=.064; R=.185; Tax=.222; Research=@(5900,7000);
        NetUS=@(120,120,45,130,125,115,105,95,90,85); NetOwned=0;
        Orders=@(.005,.003,.002,.003,.003,.003,.002,.002,.001,.001); Ticket=@(.020,.019,.018,.021,.020,.020,.020,.020,.020,.020);
        AsiaUnits=@(600,610,430,610,610,605,580,550,535,500); OtherUnits=@(-80,-190,-180,-80,10,40,65,70,65,60);
        AsiaComp=@(.017,.017,.014,.018,.017,.017,.016,.015,.014,.014); OtherComp=@(-.010,-.022,-.024,-.015,.004,.012,.016,.016,.015,.014);
        SupplyCapture=@(1,1,1,1,1,1,1,1,1,1); IntCapture=@(.99,.97,.95,.94,.94,.95,.96,.97,.98,.98); Spend=2; Cost=12}
)
$distress = @{ ID='F'; Name='Creditor Restructuring'; P=.02; RecoveryYear=2; RecurringEBIT=750.0; Multiple=6.25; PriorityAndWorkout=210.0 }

function Sum($values) { ($values | Measure-Object -Sum).Sum }
function Format-Row($values) {
    '| ' + (($values | ForEach-Object { if ($_ -is [string]) { $_ } else { '{0:N1}' -f $_ } }) -join ' | ') + ' |'
}
function Get-OpeningNoteRate($year, $replacement) {
    $couponExpense = 0.0
    for ($j=0; $j -lt $notePrincipal.Count; $j++) {
        $weight = if ($year -gt $refiYears[$j]) { 1 } elseif ($year -eq $refiYears[$j]) { $refiFractions[$j] } else { 0 }
        $couponExpense += $notePrincipal[$j] * ($noteCoupons[$j]*(1-$weight) + $replacement*$weight)
    }
    $couponExpense / (Sum $notePrincipal)
}

$nativeQ426 = @{}
$nativeFY26 = @{}
foreach ($key in $lastQ4.Keys) {
    $nativeQ426[$key] = $lastQ4[$key] * $q426OperatingGrowthBasis * (1+$q426Changes[$key])
    $nativeFY26[$key] = $nativeQ426[$key] + $first36[$key]
}
$q426Revenue = Sum ($nativeQ426.Owned,$nativeQ426.Royalty,$nativeQ426.Supply,$nativeQ426.Int,$nativeQ426.Ad)
$fy26Revenue = Sum ($nativeFY26.Owned,$nativeFY26.Royalty,$nativeFY26.Supply,$nativeFY26.Int,$nativeFY26.Ad)
$q426EBIT = $q426Revenue - $nativeQ426.Ad - $nativeQ426.Owned*(.304+.319+.236) - $nativeQ426.Supply*(.703+.086+.073) - (51+18+15+36+14+$q426DA)
$fy26EBIT = 704.169 - 3.881 - 7.780 + $q426EBIT
$openingNotes = Sum $notePrincipal
$latestDebt = $openingNotes + $latest.FinanceLease + $latest.SaleLeaseback
$otherOperatingNet = ($latest.OtherAssets-$latest.DeferredCompAssets) - ($latest.LongOther-$latest.DeferredCompAssets)
$leaseOperatingNet = $latest.OperatingROU - $latest.OperatingLease
$operatingAccruals = $latest.CurrentOther - $latest.AccruedInterest
$openingWC = $latest.Receivables+$latest.Inventory+$latest.Prepaid-$latest.Payables-$operatingAccruals-$latest.Casualty
$latestCapital = $operatingCash+$openingWC+$latest.OwnedPlant+$latest.Software+$latest.Goodwill+$otherOperatingNet+$leaseOperatingNet
$bookL = $latestDebt/$latestCapital
$dateCash = $latest.Cash + ($q426CashFromOps-$q426Capex)*$cutoffPre - $pastBuybacks - $latest.DividendsPaidSeptember - $pastFinancePrincipal
$cashSurplus = [Math]::Max(0.0,$dateCash-$operatingCash-$declaredDecemberDividend)
$excess = $cashSurplus + $latest.Dpc
$openingLease = $latest.FinanceLease+$latest.SaleLeaseback-$pastFinancePrincipal
$openingPlant = $latest.OwnedPlant+($q426Capex-$initialOps.BaseSoftwareCapexFY26*.43-$q426DA*.60)*$cutoffPre
$openingSoftware = $latest.Software+($initialOps.BaseSoftwareCapexFY26*.43-$q426DA*.40)*$cutoffPre
# Late Q4 resets seasonal operating working capital; uplift is included in the Q4 cash estimate.
$wcCutoffChange = 8.0
$openingWC += $wcCutoffChange

function Build-Operations($case) {
    $f = $initial.Franchise; $owned = $initial.Owned; $can = $initial.Canadian
    $asia = $initial.Asia; $other = $initial.OtherInternational
    $ownedAverage26 = 224; $franchiseAverage26 = 7027; $canadaAverage26 = 660
    $dTicket = $initialOps.DeliveryTicket; $pTicket = $initialOps.PickupTicket
    $blendedTicket = $dTicket*$initialOps.DeliveryOrderMix + $pTicket*(1-$initialOps.DeliveryOrderMix)
    $allUSOrders = (($nativeFY26.USRetail-$nativeFY26.Owned)/$blendedTicket)/$franchiseAverage26
    $baseDelivery = $allUSOrders*$initialOps.DeliveryOrderMix
    $basePickup = $allUSOrders-$baseDelivery
    $dOrders = $baseDelivery; $pOrders = $basePickup
    $asiaStartSales = $nativeFY26.IntRetail*.22/4200.0
    $otherStartSales = $nativeFY26.IntRetail*.78/11100.0
    $asiaSales = $asiaStartSales; $otherSales = $otherStartSales
    $baseSupUnits = $franchiseAverage26+$canadaAverage26
    $supplyBaseFood = $nativeFY26.Supply*$initialOps.SupplyFood
    $supplyBaseGP = $nativeFY26.Supply-$supplyBaseFood
    $supplyBaseProfitSharing = 193.0*$nativeFY26.Supply/2989.529
    $domRoyaltyRate = $nativeFY26.Royalty/($nativeFY26.USRetail-$nativeFY26.Owned)
    $domAdRate = $nativeFY26.Ad/($nativeFY26.USRetail-$nativeFY26.Owned)
    $intRate = $nativeFY26.Int/$nativeFY26.IntRetail
    $inputPrice = 1.0
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $startF = $f; $startOwned = $owned; $startCan = $can; $startAsia = $asia; $startOther = $other
        $f += $case.NetUS[$i]; $owned += $case.NetOwned; $can += 12
        $asia += $case.AsiaUnits[$i]; $other += $case.OtherUnits[$i]
        $activeF = ($startF+$f)/2; $activeOwned = ($startOwned+$owned)/2; $activeCan = ($startCan+$can)/2
        $down = if ($p -eq 3) { -.139 } elseif ($p -eq 4) { .115 } elseif ($p -eq 5) { .032 } else { 0 }
        $pickupCycle = if ($p -eq 3) { -.008 } elseif ($p -eq 4) { .012 } else { 0 }
        $overseasCycle = if ($p -eq 3) { -.027 } elseif ($p -eq 4) { .019 } elseif ($p -eq 5) { .008 } else { 0 }
        # B's early order gains are concentrated in carryout. D loses delivery occasions first.
        $channelShift = if ($case.ID -eq 'B') { -.006 } elseif ($case.ID -eq 'D') { -.008 } else { 0 }
        $dOrders *= (1+$case.Orders[$i]+$channelShift)*(1+$down)
        $pOrders *= (1+$case.Orders[$i]-$channelShift*.85)*(1+$pickupCycle)
        $dTicket *= (1+$case.Ticket[$i]); $pTicket *= (1+$case.Ticket[$i])
        $fSales = $activeF*($dOrders*$dTicket+$pOrders*$pTicket)
        $ownedSales = $activeOwned*($dOrders*$dTicket+$pOrders*$pTicket)*1.04
        $royalty = $fSales*$domRoyaltyRate
        $ad = $fSales*$domAdRate
        $asiaSales *= (1+$case.AsiaComp[$i]+$overseasCycle)
        $otherSales *= (1+$case.OtherComp[$i]+$overseasCycle)
        # New master stores earn 75% of mature per-store sales in the opening-year average.
        $effectiveAsia = $startAsia + $case.AsiaUnits[$i]*.375
        $otherRamp = if ($case.OtherUnits[$i] -gt 0) { .375 } else { .5 }
        $effectiveOther = $startOther + $case.OtherUnits[$i]*$otherRamp
        $intRetail = $asiaSales*$effectiveAsia+$otherSales*$effectiveOther
        $intRevenue = $intRetail*$intRate*$case.IntCapture[$i]
        $orderIndex = ($dOrders+$pOrders)/($baseDelivery+$basePickup)
        $portion = if ($case.ID -eq 'B') { 1-.004*[Math]::Min($p,5) } else { 1 }
        $supplyVol = (($activeF+$activeCan)/$baseSupUnits)*$orderIndex*$portion*$case.SupplyCapture[$i]
        $inputPrice *= if ($p -eq 1) { 1.025 } elseif ($p -eq 3) { 1.040 } elseif ($p -eq 4) { 1.012 } else { 1.023 }
        $basketGPPrice = [Math]::Pow(1.025,$p)
        $supplyFood = $supplyBaseFood*$supplyVol*$inputPrice
        $supplyRebate = $supplyBaseProfitSharing*$supplyVol*$basketGPPrice
        $supplyGrossBeforeSharing = $supplyFood + ($supplyBaseGP+$supplyBaseProfitSharing)*$supplyVol*$basketGPPrice
        $supplySales = $supplyGrossBeforeSharing-$supplyRebate
        $ownedFood = $ownedSales*$initialOps.OwnedFood*$inputPrice/[Math]::Pow(1.020,$p)*$portion
        $ownedLabor = $nativeFY26.Owned*$initialOps.OwnedLabor*($activeOwned/$ownedAverage26)*(.58+.42*$orderIndex)*[Math]::Pow(1+$initialOps.Wages-.006,$p)
        $ownedOther = $nativeFY26.Owned*$initialOps.OwnedOtherCash*($activeOwned/$ownedAverage26)*(.65+.35*$orderIndex)*[Math]::Pow(1+$initialOps.NonfoodInflation,$p)
        $supportUS = $initialOps.USSupport*(.70+.30*$activeF/$franchiseAverage26)*[Math]::Pow(1.030,$p)
        $supplyLabor = $initialOps.SupplyLabor*(.37+.63*$supplyVol)*[Math]::Pow(1+$initialOps.Wages-$initialOps.SupplyProductivity,$p)
        $supplyOther = $initialOps.SupplyOtherCash*(.45+.55*$supplyVol)*[Math]::Pow(1+$initialOps.NonfoodInflation,$p)
        $supplySupport = $initialOps.SupplySupport*(.66+.34*$supplyVol)*[Math]::Pow(1.025,$p)
        $intSupport = $initialOps.InternationalSupport*(.57+.43*$intRetail/$nativeFY26.IntRetail)*[Math]::Pow(1.022,$p)
        $corporate = $initialOps.CorporateCash*(.65+.35*($royalty+$intRevenue)/($nativeFY26.Royalty+$nativeFY26.Int))*[Math]::Pow(1.026,$p)
        $sbc = $initialOps.SBC*[Math]::Pow(1.029,$p)
        # Incremental cost by actual failure/launch mechanism and common temporary cost pressure.
        switch ($case.ID) {
            B { $supportUS += $case.Cost*[Math]::Min($p,4)/4 + 4; $ownedOther += $ownedSales*.008 }
            C { $intSupport += $case.Cost*[Math]::Min($p,5)/5 }
            D {
                $supportUS += $case.Cost*[Math]::Min($p,6)/6
                $ownedOther += $ownedSales*.018*[Math]::Min($p,5)/5
                # Resize depots after transition; the resized network continues to earn a positive margin.
                $supplyOther += if ($p -le 6) { 5*[Math]::Min($p,4) } else { -7.0 }
            }
            E { $intSupport += $case.Cost*[Math]::Max(0,1-[Math]::Abs($p-4)/5) }
        }
        if ($p -eq 3) { $ownedOther += 4; $supplyOther += 20; $supportUS += 9; $intSupport += 3 }
        if ($p -eq 4) { $supplyOther += 5; $supportUS += 2 }
        if ($p -ge 7) { $corporate += .003 * ($ownedSales+$royalty+$ad+$supplySales+$intRevenue) }

        $plantOwned = $initialOps.OwnMaintenancePerStore*$activeOwned*[Math]::Pow(1.025,$p)
        $supplyCapex = ($initialOps.SupplyMaintenance*(.70+.30*$supplyVol) + $initialOps.SupplyGrowthPerStore*[Math]::Max(0,$case.NetUS[$i]+12))*[Math]::Pow(1.025,$p)
        $softwareCapex = ($initialOps.SoftwareMaintenance+$initialOps.SoftwareGrowth)*(1+.22*($fSales/$nativeFY26.USRetail-1))*[Math]::Pow(1.020,$p)
        $intCapex = $initialOps.InternationalCapex*(.75+.25*$intRetail/$nativeFY26.IntRetail)
        if ($p -le 5) { $softwareCapex += $case.Spend }
        if ($p -eq 3) { $supplyCapex -= 7; $softwareCapex -= 3 }
        if ($case.ID -eq 'D' -and $p -ge 4) { $supplyCapex -= 6 }
        $otherReinvest = $initialOps.OtherReinvestment*[Math]::Pow(1.026,$p)

        if ($p -eq 1) {
            # Forecast Q4 FY26 residual plus FY27 through Dec 19; cash costs follow the period covered.
            $ownedSales = $ownedSales*$fy27Fraction + $nativeQ426.Owned*$cutoffPost
            $royalty = $royalty*$fy27Fraction + $nativeQ426.Royalty*$cutoffPost
            $ad = $ad*$fy27Fraction + $nativeQ426.Ad*$cutoffPost
            $supplySales = $supplySales*$fy27Fraction + $nativeQ426.Supply*$cutoffPost
            $supplyRebate = $supplyRebate*$fy27Fraction + $nativeQ426.Supply*(193.0/2989.529)*$cutoffPost
            $supplyGrossBeforeSharing = $supplySales+$supplyRebate
            $intRevenue = $intRevenue*$fy27Fraction + $nativeQ426.Int*$cutoffPost
            $ownedFood = $ownedFood*$fy27Fraction + $nativeQ426.Owned*.304*$cutoffPost
            $ownedLabor = $ownedLabor*$fy27Fraction + $nativeQ426.Owned*.319*$cutoffPost
            $ownedOther = $ownedOther*$fy27Fraction + $nativeQ426.Owned*.236*$cutoffPost
            $supportUS = $supportUS*$fy27TimeFraction + 51*$cutoffPost
            $supplyFood = $supplyFood*$fy27Fraction + $nativeQ426.Supply*.703*$cutoffPost
            $supplyLabor = $supplyLabor*$fy27Fraction + $nativeQ426.Supply*.086*$cutoffPost
            $supplyOther = $supplyOther*$fy27Fraction + $nativeQ426.Supply*.073*$cutoffPost
            $supplySupport = $supplySupport*$fy27TimeFraction + 18*$cutoffPost
            $intSupport = $intSupport*$fy27TimeFraction + 15*$cutoffPost
            $corporate = $corporate*$fy27TimeFraction + 36*$cutoffPost
            $sbc = $sbc*$fy27TimeFraction + 14*$cutoffPost
            $plantOwned = $plantOwned*$fy27TimeFraction + $q426Capex*.08*$cutoffPost
            $supplyCapex = $supplyCapex*$fy27TimeFraction + $q426Capex*.48*$cutoffPost
            $intCapex = $intCapex*$fy27TimeFraction + $q426Capex*.01*$cutoffPost
            $softwareCapex = $softwareCapex*$fy27TimeFraction + $q426Capex*.43*$cutoffPost
        }
        $rev = $ownedSales+$royalty+$ad+$supplySales+$intRevenue
        $cashUS = $ownedFood+$ownedLabor+$ownedOther+$supportUS
        $cashSupply = $supplyFood+$supplyLabor+$supplyOther+$supplySupport
        $receivables = ($rev-$ad-$ownedSales)*$initialOps.ReceivableDays/365
        $inventory = ($ownedFood+$supplyFood)*$initialOps.InventoryDays/365
        $prepaids = $rev*$initialOps.PrepaidRatio
        $payables = ($ownedFood+$supplyFood+$supplyOther)*$initialOps.PayableDays/365
        $operatingAccrual = $rev*($initialOps.AccruedRatio+$initialOps.CasualtyRatio)
        $nwc = $receivables+$inventory+$prepaids-$payables-$operatingAccrual

        [pscustomobject]@{
            Period=$p; Revenue=$rev; OwnedSales=$ownedSales; Royalties=$royalty; Ads=$ad; SupplyRevenue=$supplySales; IntRevenue=$intRevenue
            Franchised=$f; OwnedUnits=$owned; IntUnits=$asia+$other; FSales=$fSales; InternationalRetail=$intRetail; DeliveryTicket=$dTicket; PickupTicket=$pTicket
            DeliveryOrders=$dOrders; PickupOrders=$pOrders; SupplyVolumeIndex=$supplyVol; InputPrice=$inputPrice
            SupplyGrossBeforeSharing=$supplyGrossBeforeSharing; SupplyRebate=$supplyRebate
            CashUS=$cashUS; CashSupply=$cashSupply; CashInt=$intSupport; CashCorporate=$corporate; SBC=$sbc
            OwnedFood=$ownedFood; OwnedLabor=$ownedLabor; OwnedOther=$ownedOther; SupportUS=$supportUS
            SupplyFood=$supplyFood; SupplyLabor=$supplyLabor; SupplyOther=$supplyOther; SupplySupport=$supplySupport
            CapexUS=$plantOwned; CapexSupply=$supplyCapex; CapexInt=$intCapex; CapexSoftware=$softwareCapex
            OtherReinvest=$otherReinvest; WC=$nwc; CurrentAssets=$receivables+$inventory+$prepaids; CurrentOpLiabilities=$payables+$operatingAccrual
        }
    }
}

function Roll-Value($case,$operations,[double]$discount,$noNewDebt,$holdPeak,$normalRows) {
    $notes = $openingNotes; $finance = $openingLease; $plant = $openingPlant; $software = $openingSoftware
    $wc = $openingWC; $otherCapital = $latest.Goodwill+$otherOperatingNet
    $opLeaseAsset = $latest.OperatingROU; $opLeaseLiability = $latest.OperatingLease
    $pvFlows = 0.0; $rows = @()
    $opOpenAssets = $plant+$software+$wc+$otherCapital+$opLeaseAsset-$opLeaseLiability+$operatingCash
    $bookFundingEquity = $opOpenAssets - $notes - $finance
    $caseGrowth = if ($case.ID -eq 'D') { $erosionTerminalGrowth } else { $terminalGrowth }
    $returnOnNewCapital = if ($case.ID -eq 'D') { $discount } else { $case.R }
    $peak = if ($holdPeak) { $normalRows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1 }
    foreach ($op in $operations) {
        $p=$op.Period; $rev=$op.Revenue
        $assetDA = $plant*$initialOps.PlantDepreciation
        $softwareDA = $software*$initialOps.SoftwareAmortization
        if ($p -eq 1) {
            $assetDA = $assetDA*$fy27TimeFraction + $q426DA*.60*$cutoffPost
            $softwareDA = $softwareDA*$fy27TimeFraction + $q426DA*.40*$cutoffPost
        }
        $da = $assetDA+$softwareDA
        $plantCapex = $op.CapexUS+$op.CapexSupply+$op.CapexInt
        $softwareCapex = $op.CapexSoftware
        $capex = $plantCapex+$softwareCapex
        $ebit = $rev-$op.Ads-$op.CashUS-$op.CashSupply-$op.CashInt-$op.CashCorporate-$op.SBC-$da
        $currentAssets=$op.CurrentAssets; $currentLiabilities=$op.CurrentOpLiabilities
        $targetWC=$currentAssets-$currentLiabilities
        if ($holdPeak -and $p -ge $peak.Period) {
            $ebit = $rev*$peak.Margin
            $capex = $rev*$peak.Capex/$peak.Revenue
            $plantCapex = $capex*$peak.PlantCapex/$peak.Capex
            $softwareCapex = $capex-$plantCapex
            $da = $rev*$peak.DA/$peak.Revenue
            $assetDA = $da*$peak.PlantDA/$peak.DA
            $softwareDA = $da-$assetDA
            $currentAssets = $rev*$peak.CurrentAssets/$peak.Revenue
            $currentLiabilities = $rev*$peak.CurrentLiabilities/$peak.Revenue
            $targetWC = $currentAssets-$currentLiabilities
        }
        $deltaWC = $targetWC-$wc
        $leaseScale = $rev/$fy26Revenue
        $targetLeaseAsset = $latest.OperatingROU*$leaseScale
        $targetLeaseLiability = $latest.OperatingLease*$leaseScale
        $leaseTiming = ($targetLeaseAsset-$targetLeaseLiability)-($opLeaseAsset-$opLeaseLiability)
        $otherReinvest = $op.OtherReinvest+$leaseTiming
        if ($p -ge 8 -and -not ($holdPeak -and $p -ge $peak.Period)) {
            # Gradually fund the steady-state investment required at the selected marginal return.
            $steadyNet = $caseGrowth/$returnOnNewCapital*$ebit*(1-$case.Tax)
            $maintenanceAndGrowth = $capex-$da+$deltaWC+$otherReinvest
            $additionalCapex = [Math]::Max(0,$steadyNet-$maintenanceAndGrowth) * (($p-7)/3)
            $plantCapex += .65*$additionalCapex
            $softwareCapex += .35*$additionalCapex
            $capex = $plantCapex+$softwareCapex
        }
        $netInvestment = $capex-$da+$deltaWC+$otherReinvest
        $openingDebt = $notes+$finance
        $interest = $notes*(Get-OpeningNoteRate $p $case.Ref)+$finance*$leaseCoupon+$debtCostAmortization
        $pretax = $ebit-$interest
        $tax = [Math]::Max(0.0,$pretax)*$case.Tax
        $netIncome = $pretax-$tax
        # New note cash is limited to refinancing. Use demonstrated vehicle/property lease funding.
        $leasePrincipalPaid = [Math]::Min($finance,$initialOps.LeasePrincipalPaid)
        $newLeases = if ($noNewDebt) { 0 } else { $plantCapex*$initialOps.LeaseNewFunding }
        $scheduled = 0.0
        if ($openingDebt/($ebit+$da+$op.SBC) -gt 5.0) {
            $scheduled = if ($p -le 3) { 35.0 } else { 25.0 }
        }
        $netBorrowing = $newLeases-$leasePrincipalPaid-$scheduled
        $fcfe = $netIncome-$netInvestment+$netBorrowing
        $pv = $fcfe/[Math]::Pow(1+$discount,$p)
        $pvFlows += $pv
        $notes -= $scheduled; $finance += $newLeases-$leasePrincipalPaid
        $plant += $plantCapex-$assetDA; $software += $softwareCapex-$softwareDA
        $wc = $targetWC; $otherCapital += $op.OtherReinvest
        $opLeaseAsset = $targetLeaseAsset
        $opLeaseLiability = $targetLeaseLiability
        $bookFundingEquity += $netIncome-$fcfe
        $bookEquity=$bookFundingEquity
        $row = [pscustomobject]@{
            Period=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$rev; EBIT=$ebit; Margin=$ebit/$rev
            Capex=$capex; PlantCapex=$plantCapex; DA=$da; PlantDA=$assetDA; DeltaWC=$deltaWC; OtherReinvest=$otherReinvest
            NetInvestment=$netInvestment; Interest=$interest; Tax=$tax; NI=$netIncome; Borrowing=$netBorrowing; FCFE=$fcfe; PV=$pv
            Plant=$plant; Software=$software; OtherCapital=$otherCapital; OpLeaseAsset=$opLeaseAsset; OpLeaseLiab=$opLeaseLiability
            CurrentAssets=$currentAssets; CurrentLiabilities=$currentLiabilities; WC=$wc; Debt=$notes+$finance; Equity=$bookEquity
            Cash=$operatingCash; Notes=$notes; Finance=$finance; TotalAssets=$operatingCash+$plant+$software+$otherCapital+$opLeaseAsset+$currentAssets
            LiabsAndEquity=$currentLiabilities+$opLeaseLiability+$notes+$finance+$bookEquity
        }
        if ([Math]::Abs($row.TotalAssets-$row.LiabsAndEquity) -gt .00001) { throw "Unbalanced operating balance sheet in $($case.ID) period $p" }
        $rows += $row
    }
    $last=$rows[-1]
    $termRev=$last.Revenue*(1+$caseGrowth)
    $termEBIT=$termRev*$last.Margin
    $termInterest=$last.Notes*$case.Ref+$last.Finance*$leaseCoupon+$debtCostAmortization
    $termNOPAT=$termEBIT*(1-$case.Tax)
    $termNI=($termEBIT-$termInterest)*(1-$case.Tax)
    # Evidence-based terminal borrowing override: roll debt and finance leases at their existing principal.
    $termL=0.0
    $termInvest=$caseGrowth/$returnOnNewCapital*$termNOPAT
    $termDA=$last.DA*(1+$caseGrowth)
    $termWC=$last.WC*$caseGrowth
    $termOther=$last.OtherReinvest*(1+$caseGrowth)
    $termCapex=$termInvest+$termDA-$termWC-$termOther
    $termCash=$termNI-$termInvest+$termL*$termInvest
    $terminal=$termCash/($discount-$caseGrowth)
    $pvTerminal=$terminal/[Math]::Pow(1+$discount,10)
    [pscustomobject]@{
        Rows=$rows; TerminalRevenue=$termRev; TerminalEBIT=$termEBIT; TerminalInterest=$termInterest; TerminalNOPAT=$termNOPAT
        TerminalNI=$termNI; Reinvestment=$termInvest; ReinvestmentShare=$caseGrowth/$returnOnNewCapital; TerminalCash=$termCash; Terminal=$terminal
        TerminalDA=$termDA; TerminalCapex=$termCapex; TerminalWC=$termWC; TerminalOther=$termOther; TerminalGrowth=$caseGrowth
        PVFlows=$pvFlows; PVTerminal=$pvTerminal; Value=($pvFlows+$pvTerminal+$excess)/$shares; PeakPeriod=$peak.Period; TerminalL=$termL
    }
}

function Distress-Value([double]$discount) {
    $sale = $distress.RecurringEBIT*$distress.Multiple
    $unfloored = $sale+$excess+$latest.InterestReserve-$openingNotes-$openingLease-$distress.PriorityAndWorkout
    [pscustomobject]@{ Sale=$sale; Residual=$unfloored; UnflooredPV=$unfloored/[Math]::Pow(1+$discount,$distress.RecoveryYear)/$shares; Value=[Math]::Max(0.0,$unfloored)/[Math]::Pow(1+$discount,$distress.RecoveryYear)/$shares }
}

$outcomeResult=@()
$schedules=@()
$periodDetail=@()
foreach ($case in $cases) {
    $ops = @(Build-Operations $case)
    $base = Roll-Value $case $ops $requiredReturn $false $false $null
    $plus = Roll-Value $case $ops ($requiredReturn+.01) $false $false $null
    $minus = Roll-Value $case $ops ($requiredReturn-.01) $false $false $null
    $noNew = Roll-Value $case $ops $requiredReturn $true $false $null
    $peak = Roll-Value $case $ops $requiredReturn $false $true $base.Rows
    $p5Gap=$base.Rows[4].Revenue/$case.Research[0]-1
    $p10Gap=$base.Rows[9].Revenue/$case.Research[1]-1
    if ([Math]::Abs($p5Gap) -gt .25 -or [Math]::Abs($p10Gap) -gt .25) { throw "Review research size gap for $($case.ID)" }
    $finalGrowth=$base.Rows[9].Revenue/$base.Rows[8].Revenue-1
    if ([Math]::Abs($finalGrowth-$base.TerminalGrowth) -gt .02) { throw "Review terminal growth convergence for $($case.ID): $finalGrowth" }
    $outcomeResult += [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.P; Value=$base.Value; Minus100=$minus.Value; Plus100=$plus.Value
        NoNew=$noNew.Value; AtPeak=$peak.Value; Peak=$peak.PeakPeriod; R=$case.R; P5Gap=$p5Gap; P10Gap=$p10Gap; FinalGrowth=$finalGrowth
        FinalMargin=$base.Rows[-1].Margin; ReinvestmentShare=$base.ReinvestmentShare; TerminalGrowth=$base.TerminalGrowth
        P5Revenue=$base.Rows[4].Revenue; P10Revenue=$base.Rows[9].Revenue
        P10SystemSales=$ops[9].FSales+$ops[9].OwnedSales+$ops[9].InternationalRetail
    }
    $schedules += "### $($case.ID) - $($case.Name)"
    $schedules += ''
    $schedules += ('PV explicit ${0:N1}M, PV terminal ${1:N1}M, value ${2:N2} per share. P5/P10 size differences {3:P1}/{4:P1}.' -f $base.PVFlows,$base.PVTerminal,$base.Value,$p5Gap,$p10Gap)
    $schedules += ''
    $schedules += '| P | Owned | US fees | Ad | Supply | Intl | Sales | US cash opex | Supply cash opex | Intl cash opex | Corp cash opex | SBC | D&A | EBIT | Margin |'
    $schedules += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for ($i=0; $i -lt $ops.Count; $i++) {
        $op=$ops[$i];$row=$base.Rows[$i]
        $schedules += Format-Row @([string]$row.Period,$op.OwnedSales,$op.Royalties,$op.Ads,$op.SupplyRevenue,$op.IntRevenue,$row.Revenue,$op.CashUS,$op.CashSupply,$op.CashInt,$op.CashCorporate,$op.SBC,$row.DA,$row.EBIT,('{0:P1}' -f $row.Margin))
    }
    $schedules += ''
    $schedules += '| P | Interest | Tax | NI | Capex | Change WC | Other | Net inv. | Net debt | Owner CF | PV | WC | Plant | Software | Assets = L + E | Debt | Equity |'
    $schedules += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $base.Rows) {
        $schedules += Format-Row @([string]$row.Period,$row.Interest,$row.Tax,$row.NI,$row.Capex,$row.DeltaWC,$row.OtherReinvest,$row.NetInvestment,$row.Borrowing,$row.FCFE,$row.PV,$row.WC,$row.Plant,$row.Software,$row.TotalAssets,$row.Debt,$row.Equity)
    }
    $schedules += ''
    $schedules += ('P11 revenue {0:N1}, EBIT {1:N1}, interest {2:N1}, NOPAT {3:N1}, NI {4:N1}, net investment {5:N1}, net borrowing 0, owner cash {6:N1}, terminal value {7:N1}. Implied gross capex {8:N1}, D&A {9:N1}, change in WC {10:N1}, other reinvestment {11:N1}.' -f $base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalInterest,$base.TerminalNOPAT,$base.TerminalNI,$base.Reinvestment,$base.TerminalCash,$base.Terminal,$base.TerminalCapex,$base.TerminalDA,$base.TerminalWC,$base.TerminalOther)
    $schedules += ''
    for ($i=0; $i -lt 10; $i++) {
        $detail = [ordered]@{ID=$case.ID}
        foreach ($property in $ops[$i].PSObject.Properties) { $detail[$property.Name]=$property.Value }
        foreach ($property in $base.Rows[$i].PSObject.Properties) { $detail[$property.Name]=$property.Value }
        $periodDetail += [pscustomobject]$detail
    }
}
$f=Distress-Value $requiredReturn
$outcomeResult += [pscustomobject]@{ID=$distress.ID;Name=$distress.Name;Probability=$distress.P;Value=$f.Value;Minus100=(Distress-Value ($requiredReturn-.01)).Value;Plus100=(Distress-Value ($requiredReturn+.01)).Value;NoNew=$f.Value;AtPeak=$f.Value;Peak=$null}
if ([Math]::Abs((Sum $outcomeResult.Probability)-1) -gt .000001) { throw 'Probabilities do not sum to 1.' }
$weighted = Sum ($outcomeResult | ForEach-Object {$_.Probability*$_.Value})
$summary = @(
    '### Sensitivities ($ per share)', '',
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |',
    '|---|---:|---:|---:|---:|'
)
foreach ($caseResult in $outcomeResult) {
    $peakNote = if ($caseResult.Peak) { " (P$($caseResult.Peak))" } else { '' }
    $summary += '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}{5} |' -f $caseResult.ID,$caseResult.Minus100,$caseResult.Plus100,$caseResult.NoNew,$caseResult.AtPeak,$peakNote
}
$summary += '', '### Outcomes', '', '| ID | Name | Probability | Per-share value |', '|---|---|---:|---:|'
foreach ($caseResult in $outcomeResult) {
    $summary += '| {0} | {1} | {2:N2} | ${3:N2} |' -f $caseResult.ID,$caseResult.Name,$caseResult.Probability,$caseResult.Value
}
$summary += '| | **Probability-weighted value** | **1.00** | **${0:N2}** |' -f $weighted
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.md') -Encoding utf8
$schedules | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$periodDetail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-yearly.csv') -Encoding utf8 -NoTypeInformation
$outcomeResult | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding utf8 -NoTypeInformation

'Valuation inputs'
[pscustomobject]@{Discount=$requiredReturn;Growth=$terminalGrowth;Shares=$shares;LatestDebt=$latestDebt;LatestInvestedCapital=$latestCapital;BookDebtShare=$bookL;CashAtCutoff=$dateCash;DeclaredDividend=$declaredDecemberDividend;ExcessCash=$cashSurplus;DPC=$latest.Dpc;ExcessAssets=$excess;Q426Revenue=$q426Revenue;FY26Revenue=$fy26Revenue;Q426NormalizedEBIT=$q426EBIT;FY26NormalizedEBIT=$fy26EBIT;FY26SystemSales=$nativeFY26.USRetail+$nativeFY26.IntRetail;OpeningWC=$openingWC;OpeningPlant=$openingPlant;OpeningSoftware=$openingSoftware;CashReserve=$operatingCash;FY27Fraction=$fy27Fraction} | Format-List
'F recovery calculation'
$f | Format-List
'Summary'
$outcomeResult | Format-Table ID,Probability,Value,Minus100,Plus100,NoNew,AtPeak,Peak,P5Gap,P10Gap,FinalGrowth,FinalMargin -AutoSize
'Probability-weighted per share {0:N2}' -f $weighted
