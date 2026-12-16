param(
    [ValidateSet('Base','Screen','Export')] [string]$Mode = 'Base',
    [hashtable]$Overrides = @{}
)
$ErrorActionPreference = 'Stop'
# All money is in USD billions and share counts are in billions.
$valuationDate = [datetime]'2026-12-15'
$treasury = 0.0484d
$erp = 0.0462d
$rate = $treasury + $erp
$shares = 0.594945211d
$revenue26 = 74.183445d
$consulting26 = 36.883316d
$managed26 = 37.300129d
$cashAugust = 12.831471d
$debtAugust = 10.111758d
$equityAugust = 32.724354d
$redeemableAugust = .532762d
$shortInvestments = .006298d
$longInvestments = .940493d
$minimumCashRate = .05d
$cashDragos = 3d
$stubOtherDeals = .20d
$stubCfo = 2.20d
$stubCapex = .25d
$stubDividends = 1.01d
$stubTreasuryIncrease = .008035835d
$historicRepurchaseCost = 184.32d
$stubEmployeeReceipts = .15d
$cashTaxReserve = .45d
$lastQuarterStartShare = 15d / 92d
$fy26q2 = 18.044066d
$fy27q1 = 19.275d
$fy27cGrowth = .035d
$fy27mGrowth = .055d
$fy27q2 = $fy26q2 * 1.035d
$fy28EarlyC = .044d
$fy28EarlyM = .057d
$fy27acquiredRevenue = .0225d * $revenue26
$fy27fullCapex = .90d
$acqSalesMultiple = 2.5d
$acqIntangibleShare = .22d
$cashTaxRelief = [decimal[]]@(.05,.035,.025,.015,.01,0,0,0,0,0)
$geoNames = @('Americas','EMEA','APAC')
$geoRevenue = [decimal[]]@(36.546614,26.958994,10.677837)
$geoManaged = [decimal[]]@((36.546614d * .513d),(26.958994d * .485d),0)
$geoManaged[2] = $managed26 - $geoManaged[0] - $geoManaged[1]
$geoPay = [decimal[]]@(23.034530,18.174946,6.635594)
$geoOther = [decimal[]]@(6.451512,4.576032,2.035520)
$geoTilt = [decimal[]]@(-.002,.002,.002)
$geoTrust = [decimal[]]@(-.035,.018,.025)
$historicalGrossARDays = (16.328015d + .327240d) * 365d / $revenue26
$basePay = 47.845070d / $revenue26
$baseOther = 13.063064d / $revenue26
$annualSbcRate = .028d
$minorityRate = .002d
$ranges = [ordered]@{
    G = @(.035d,.025d,.042d)
    ARamp = @(1d,.60d,1.33d)
    CommonEfficiency = @(0d,-.012d,.010d)
    BRamp = @(1d,.55d,1.40d)
    MoatReturn = @(.14d,.112d,.18d)
    DealCash = @(1d,.65d,1.55d)
    CashTax = @(.25d,.235d,.265d)
    RenewPrice = @(-.002d,-.008d,.005d)
    Retention = @(0d,-.004d,.006d)
    Utilization = @(0d,-.008d,.005d)
    FYPace = @(0d,-.015d,.015d)
    ELoss = @(1d,.70d,1.25d)
    LegalCash = @(1d,.50d,1.7d)
    Minority = @(.002d,.0015d,.0030d)
    Dso = @(0d,-5d,7d)
    Cycle = @(.053d,.035d,.077d)
    BDelivery = @(0d,-.018d,.025d)
    CDelivery = @(0d,-.025d,.020d)
    EDelivery = @(0d,-.025d,.018d)
    Capex = @(1d,.80d,1.35d)
    ContractAdds = @(1d,.80d,1.30d)
    FundingRate = @(0d,-.008d,.012d)
    OpeningCash = @(0d,-1.5d,1.5d)
    MinimumCash = @(.05d,.035d,.065d)
}
$inputs = @{}
foreach ($key in $ranges.Keys) {
    $inputs[$key] = [decimal]$ranges[$key][0]
}
foreach ($key in $Overrides.Keys) {
    if (-not $inputs.ContainsKey($key)) { throw "Unknown assumption $key" }
    $inputs[$key] = [decimal]$Overrides[$key]
}
$cases = [ordered]@{
    A = @{
        Name='Selective Integration'; Weight=.55d; Moat=$true
        Projects=[decimal[]]@(.046,.010,.080,.056,.051,.050,.047,.042,.036)
        ProjectFee=[decimal[]]@(.007,.002,.006,.006,.005,.004,.003,.003,.003)
        Hours=[decimal[]]@(.035,-.011,.074,.044,.035,.034,.032,.028,.025)
        HourFee=[decimal[]]@(.008,.004,.008,.007,.006,.006,.006,.006,.005)
        Use=[decimal[]]@(.933,.905,.921,.934,.935,.936,.937,.937,.936,.935)
        Retain=[decimal[]]@(.957,.942,.951,.956,.956,.957,.956,.956,.956)
        Reprice=[decimal[]]@(.004,.001,.003,.004,.004,.004,.003,.003,.003)
        Scope=[decimal[]]@(.016,.005,.021,.020,.020,.019,.018,.018,.017)
        Launch=[decimal[]]@(.077,.057,.095,.081,.075,.074,.073,.071,.069)
        Pay=[decimal[]]@(.640,.637,.654,.646,.629,.624,.622,.626,.630,.631)
        Other=[decimal[]]@(.175,.176,.177,.176,.181,.183,.184,.184,.183,.183)
        Reset=[decimal[]]@(.003,.004,.007,.004,.003,.003,.003,.003,.003,.003)
        Cap=[decimal[]]@(.01155,.012,.012,.012,.0125,.0127,.0128,.0125,.012,.0118)
        Acq=[decimal[]]@(0,.025,.020,.025,.026,.025,.024,.023,.022,.022)
        Days=[decimal[]]@(83,84,88,85,83,83,83,83,83,83)
        Contract=[decimal[]]@(.0126,.013,.012,.013,.013,.013,.013,.0128,.0125,.0125)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.049,.052,.051,.051,.051,.051,.051,.051,.051)
     }
    B = @{
        Name='Managed AI Expansion'; Weight=.20d; Moat=$true
        Projects=[decimal[]]@(.076,.036,.119,.131,.108,.091,.080,.057,.034)
        ProjectFee=[decimal[]]@(.010,.007,.013,.010,.009,.008,.007,.006,.005)
        Hours=[decimal[]]@(.051,.010,.113,.111,.093,.072,.059,.043,.031)
        HourFee=[decimal[]]@(.009,.006,.010,.009,.007,.007,.006,.006,.005)
        Use=[decimal[]]@(.933,.935,.920,.932,.943,.947,.947,.946,.944,.942)
        Retain=[decimal[]]@(.960,.951,.959,.964,.966,.967,.965,.962,.960)
        Reprice=[decimal[]]@(.005,.004,.007,.007,.007,.006,.005,.005,.005)
        Scope=[decimal[]]@(.024,.017,.035,.040,.034,.032,.028,.023,.020)
        Launch=[decimal[]]@(.102,.088,.127,.130,.100,.092,.086,.078,.063)
        Pay=[decimal[]]@(.640,.638,.650,.625,.607,.601,.597,.601,.605,.607)
        Other=[decimal[]]@(.175,.183,.185,.193,.199,.200,.200,.200,.201,.202)
        Reset=[decimal[]]@(.003,.004,.007,.004,.003,.003,.003,.003,.003,.003)
        Cap=[decimal[]]@(.01155,.014,.015,.016,.016,.0155,.0152,.0145,.014,.0138)
        Acq=[decimal[]]@(0,.034,.028,.037,.036,.035,.033,.031,.029,.027)
        Days=[decimal[]]@(83,85,90,87,85,85,85,84,84,84)
        Contract=[decimal[]]@(.0126,.015,.016,.017,.017,.0165,.016,.0155,.015,.015)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.049,.052,.051,.051,.051,.051,.051,.051,.051)
    }
    C = @{
        Name='Platform Bypass'; Weight=.20d; Moat=$false
        Projects=[decimal[]]@(-.020,-.018,-.025,-.011,.011,.019,.026,.031,.030)
        ProjectFee=[decimal[]]@(-.021,-.018,-.018,-.016,-.011,-.005,-.004,-.003,-.002)
        Hours=[decimal[]]@(-.029,-.026,-.029,-.013,.013,.024,.025,.026,.026)
        HourFee=[decimal[]]@(-.008,-.008,-.011,-.009,-.003,.001,.002,.002,.002)
        Use=[decimal[]]@(.933,.910,.885,.895,.910,.920,.926,.928,.928,.928)
        Retain=[decimal[]]@(.925,.911,.923,.930,.932,.934,.937,.938,.939)
        Reprice=[decimal[]]@(-.020,-.023,-.021,-.017,-.015,-.014,-.012,-.011,-.010)
        Scope=[decimal[]]@(.009,.001,.010,.014,.018,.018,.021,.022,.021)
        Launch=[decimal[]]@(.075,.071,.071,.078,.080,.082,.081,.080,.079)
        Pay=[decimal[]]@(.640,.663,.684,.677,.671,.668,.663,.662,.659,.657)
        Other=[decimal[]]@(.175,.178,.183,.184,.185,.185,.185,.185,.185,.185)
        Reset=[decimal[]]@(.003,.006,.010,.007,.005,.004,.004,.004,.004,.004)
        Cap=[decimal[]]@(.01155,.0105,.0095,.0095,.010,.010,.010,.0098,.0095,.0095)
        Acq=[decimal[]]@(0,.015,.010,.010,.012,.013,.014,.014,.014,.014)
        Days=[decimal[]]@(83,85,90,88,87,87,86,86,86,86)
        Contract=[decimal[]]@(.0126,.0114,.0105,.0105,.011,.011,.011,.0105,.0105,.0105)
        Legal=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.052,.059,.058,.055,.055,.055,.055,.055,.055)
    }
    E = @{
        Name='Security Trust Break'; Weight=.04d; Moat=$false
        Projects=[decimal[]]@(-.033,-.018,.063,.052,.046,.043,.040,.035,.033)
        ProjectFee=[decimal[]]@(-.010,-.010,-.001,.001,.002,.003,.003,.004,.004)
        Hours=[decimal[]]@(-.043,-.023,.049,.046,.041,.036,.033,.030,.029)
        HourFee=[decimal[]]@(-.006,-.005,.001,.003,.004,.005,.005,.005,.005)
        Use=[decimal[]]@(.933,.905,.889,.906,.921,.927,.929,.931,.931,.931)
        Retain=[decimal[]]@(.920,.918,.935,.945,.949,.949,.949,.950,.950)
        Reprice=[decimal[]]@(-.016,-.016,-.006,-.002,0,.001,.001,.002,.002)
        Scope=[decimal[]]@(.010,.004,.016,.018,.018,.018,.017,.017,.016)
        Launch=[decimal[]]@(.066,.067,.084,.077,.078,.078,.077,.076,.074)
        Pay=[decimal[]]@(.640,.668,.681,.674,.658,.650,.648,.647,.647,.646)
        Other=[decimal[]]@(.175,.175,.176,.181,.183,.184,.185,.186,.186,.186)
        Reset=[decimal[]]@(.003,.006,.009,.007,.005,.004,.004,.004,.004,.004)
        Cap=[decimal[]]@(.01155,.012,.011,.011,.0115,.0115,.0115,.011,.011,.011)
        Acq=[decimal[]]@(0,.013,.010,.013,.018,.019,.020,.020,.020,.020)
        Days=[decimal[]]@(83,89,94,90,87,86,86,86,86,86)
        Contract=[decimal[]]@(.0126,.013,.012,.012,.012,.012,.012,.012,.012,.012)
        Legal=[decimal[]]@(0,.35,.85,.30,.10,0,0,0,0,0)
        Rate=[decimal[]]@(.047,.055,.064,.063,.060,.058,.058,.058,.058,.058)
    }
}
$defaultWeight = .01d
$defaultAssets = [ordered]@{ Cash=3.5d; CollectibleClientAssets=8.7d; TransferableBusiness=3.5d; Other=.4d }
$defaultClaims = [ordered]@{ FundedDebt=10.111758d; Trade=3d; PayrollAndTermination=5d; CustomerAdvancesAndDamages=2.3d; Leases=1d; TaxAndRetirement=1.8d; Administration=.9d }
$defaultPeriod = 3
$target = @{A=@(91d,118d);B=@(110d,163d);C=@(68d,78d);E=@(77d,97d);D=@($null,$null)}
$preFade = 7
$openingGrossReceivables = 16.655255d
$openingOtherWorkingAssets = 2.665356d
$openingTradePayables = 3.003413d
$openingAdvances = 7.262260d
$openingPayrollPayable = 9.227598d
$openingOtherAccrued = 2.288540d
$openingFixedAssets = 1.721652d
$openingIntangibles = 2.906682d
$openingGoodwill = 26.819458d
$openingContract = 1.163844d
$openingLeaseAsset = 3.005710d
$openingLeaseLiability = 3.285232d
$openingOtherAssets = 3.407747d + 1.473826d
$openingOtherLiab = .626537d + 1.558775d + .450247d + 1.313463d + 1.212853d
$minAug = $minimumCashRate * $revenue26
$capitalAugust = $equityAugust + $redeemableAugust + $debtAugust - $cashAugust - $shortInvestments - $longInvestments + $minAug
$debtShare = $debtAugust / $capitalAugust
$treasuryUses = $stubTreasuryIncrease * $historicRepurchaseCost
$estimatedCash = $cashAugust + $stubCfo - $stubCapex - $cashDragos - $stubOtherDeals - $stubDividends - $treasuryUses + $stubEmployeeReceipts
$baseFY27 = $consulting26 * (1d + $fy27cGrowth) + $managed26 * (1d + $fy27mGrowth)
$stubRevenue = $fy27q1 + $lastQuarterStartShare * $fy27q2
$openingRunRate = $baseFY27

function Get-OpeningBalance([decimal]$minimumRate) {
    $scale = $openingRunRate / $revenue26
    $stubInvestments = $cashDragos + $stubOtherDeals
    $assets = [ordered]@{
        MinCash=$openingRunRate * $minimumRate
        Receivables=$openingGrossReceivables * $scale
        OtherWorking=$openingOtherWorkingAssets * $scale
        PPE=$openingFixedAssets + $stubCapex - .17d
        Intangibles=$openingIntangibles + $stubInvestments * $acqIntangibleShare - .20d
        Goodwill=$openingGoodwill + $stubInvestments * (1d - $acqIntangibleShare)
        Transitions=$openingContract + .29d - .10d
        LeaseAsset=$openingLeaseAsset * $scale
        OtherAssets=$openingOtherAssets * $scale
    }
    $liabilities = [ordered]@{
        Trade=$openingTradePayables * $scale
        Advances=$openingAdvances * $scale
        Payroll=$openingPayrollPayable * $scale
        OtherAccrued=$openingOtherAccrued * $scale
        LeaseLiability=$openingLeaseLiability * $scale
        OtherLiab=$openingOtherLiab * $scale
    }
    return @{Assets=$assets; Liabilities=$liabilities}
}

function Get-Sum($values) {
    [decimal]$total = 0d
    foreach ($number in $values) { $total += $number }
    return $total
}

function Get-WorkingCapital($assets, $liabilities) {
    return $assets.MinCash + $assets.Receivables + $assets.OtherWorking + $assets.LeaseAsset + $assets.OtherAssets -
        $liabilities.Trade - $liabilities.Advances - $liabilities.Payroll - $liabilities.OtherAccrued - $liabilities.LeaseLiability - $liabilities.OtherLiab
}

function Get-CaseValue([string]$id, [hashtable]$assumptions, [decimal]$discount, [bool]$noBorrow, [bool]$holdRatios) {
    $case = $cases[$id]
    $balance = Get-OpeningBalance $assumptions.MinimumCash
    $assets = $balance.Assets
    $liabilities = $balance.Liabilities
    $openingCash = $estimatedCash + $assumptions.OpeningCash
    $excess = $openingCash - $assets.MinCash - $cashTaxReserve + $shortInvestments + .5d * $longInvestments
    $debt = $debtAugust
    $lend = $debtShare
    if ($noBorrow) { $lend = 0d }
    $wc = Get-WorkingCapital $assets $liabilities
    $capital = $wc + $assets.PPE + $assets.Intangibles + $assets.Goodwill + $assets.Transitions
    $bookMinority = 1.157098d + $redeemableAugust
    $bookCommon = $capital - $debt - $bookMinority
    $consulting = [decimal[]]@(0,0,0)
    $managed = [decimal[]]@(0,0,0)
    $annual = New-Object 'System.Collections.Generic.List[object]'
    $geography = New-Object 'System.Collections.Generic.List[object]'
    $factor = 1d
    $pvcash = 0d
    $priorRev = $revenue26
    $priorUse = .933d
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $frozen = $holdRatios -and $year -gt $preFade
        $nativeCap = $case.Cap[$i]
        if ($frozen) { $nativeCap = $case.Cap[$preFade - 1] }
        $payrollRate = $case.Pay[$i]
        $otherRate = $case.Other[$i]
        $cycle = 1d
        if ($year -eq 3) { $cycle -= $assumptions.Cycle }
        $technologyRamp = 0d
        if ($id -eq 'A') { $technologyRamp = $assumptions.ARamp - 1d }
        if ($id -eq 'B') { $technologyRamp = $assumptions.BRamp - 1d }
        $ramp = 0d
        if ($i -gt 0) {
            $ramp = ([decimal[]]@(.4,.5,.9,1,1,.85,.7,.5,.3))[$i - 1]
        }
        $projectVolumeEffect = .023d * $technologyRamp * $ramp
        $launchEffect = .047d * $technologyRamp * $ramp
        $priceEffect = $assumptions.RenewPrice * $ramp
        $delivery = $assumptions.CommonEfficiency * ([decimal[]]@(0,.10,.20,.40,.65,.8,1,1,1,1))[$i]
        if ($id -ne 'A') {
            $caseDeliveryKey = $id + 'Delivery'
            $delivery += $assumptions[$caseDeliveryKey] * $ramp
        }
        $payrollRate -= $delivery
        $use = $case.Use[$i] + $assumptions.Utilization * $ramp
        $payrollRate -= .32d * $assumptions.Utilization * $ramp
        $legalCost = $case.Legal[$i] * $assumptions.LegalCash
        $regionC = [decimal[]]@(0,0,0)
        $regionM = [decimal[]]@(0,0,0)
        $buy = (5d - $stubOtherDeals + .45d) * $assumptions.DealCash
        $purchasedSales = $fy27acquiredRevenue
        if ($year -gt 1) {
            $buy = $case.Acq[$i] * $priorRev * $assumptions.DealCash
            $purchasedSales = $buy / $acqSalesMultiple
            if ($year -eq 2) { $purchasedSales += .60d * $assumptions.DealCash }
        }
        for ($j = 0; $j -lt 3; $j++) {
            $firstConsult = $geoRevenue[$j] - $geoManaged[$j]
            $firstManaged = $geoManaged[$j]
            if ($year -eq 1) {
                $fy27Consult = $firstConsult * (1d + $fy27cGrowth + $geoTilt[$j] + $assumptions.FYPace)
                $fy27Managed = $firstManaged * (1d + $fy27mGrowth + $geoTilt[$j] + $assumptions.FYPace)
                $consultEarly = $stubRevenue * $fy27Consult / $baseFY27
                $managedEarly = $stubRevenue * $fy27Managed / $baseFY27
                $regionC[$j] = $fy27Consult - $consultEarly + $consultEarly * (1d + $fy28EarlyC + $geoTilt[$j])
                $regionM[$j] = $fy27Managed - $managedEarly + $managedEarly * (1d + $fy28EarlyM + $geoTilt[$j])
                continue
            }
            $trusted = 0d
            if ($id -eq 'E' -and $year -le 4) {
                $trusted = $geoTrust[$j] * $assumptions.ELoss * ([decimal[]]@(0,1,.7,.35))[$i]
            }
            $acqWeight = $geoRevenue[$j] / $revenue26
            $projectMultiple = (1d + $case.Projects[$i - 1] + $projectVolumeEffect + $geoTilt[$j] + $trusted) *
                (1d + $case.ProjectFee[$i - 1] + $priceEffect * .5d)
            $hoursMultiple = (1d + $case.Hours[$i - 1] + $geoTilt[$j] + $trusted) * $use / $priorUse *
                (1d + $case.HourFee[$i - 1] + $priceEffect * .25d)
            $regionC[$j] = ($consulting[$j] * (.60d * $projectMultiple + .40d * $hoursMultiple) + .40d * $purchasedSales * $acqWeight) * $cycle
            $live = $case.Retain[$i - 1] + $trusted + $assumptions.Retention * $ramp
            $renew = 1d + $case.Reprice[$i - 1] + $priceEffect
            $scope = 1d + $case.Scope[$i - 1] + $geoTilt[$j]
            $launch = $case.Launch[$i - 1] + $launchEffect
            $regionM[$j] = ($managed[$j] * ($live * $renew * $scope + $launch) + .60d * $purchasedSales * $acqWeight) * $cycle
        }
        $consulting = $regionC
        $managed = $regionM
        $priorUse = $use
        $totalC = Get-Sum $regionC
        $totalM = Get-Sum $regionM
        $rev = $totalC + $totalM
        $scale = $rev / $revenue26
        $days = $case.Days[$i] + $assumptions.Dso * $ramp
        $capex = $nativeCap * $rev * $assumptions.Capex
        if ($year -eq 1) { $capex = ($fy27fullCapex - $stubCapex + .275d) * $assumptions.Capex }
        $fixedD = .0080d * $rev
        $contractD = .0086d * $totalM
        $intangibleD = .195d * $assets.Intangibles
        $contractAdds = $case.Contract[$i] * $totalM * $assumptions.ContractAdds
        if ($frozen) {
            $days = $annual[$preFade - 1].Days
            $fixedD = $annual[$preFade - 1].FixedD / $annual[$preFade - 1].Revenue * $rev
            $contractD = $annual[$preFade - 1].ContractD / $annual[$preFade - 1].Revenue * $rev
            $intangibleD = $annual[$preFade - 1].IntangibleD / $annual[$preFade - 1].Revenue * $rev
        }
        $da = $fixedD + $contractD + $intangibleD
        $newAssets = [ordered]@{
            MinCash=$assumptions.MinimumCash * $rev
            Receivables=$days * $rev / 365d
            OtherWorking=$openingOtherWorkingAssets * $scale
            PPE=$assets.PPE + $capex - $fixedD
            Intangibles=$assets.Intangibles + $buy * $acqIntangibleShare - $intangibleD
            Goodwill=$assets.Goodwill + $buy * (1d - $acqIntangibleShare)
            Transitions=$assets.Transitions + $contractAdds - $contractD
            LeaseAsset=$openingLeaseAsset * $scale
            OtherAssets=$openingOtherAssets * $scale
        }
        # Client advances also respond to mix. The operating liability backing delivery payroll stays tied to payroll cost.
        $newLiabilities = [ordered]@{
            Trade=$openingTradePayables * $scale
            Advances=$openingAdvances * (.50d * $scale + .50d * $totalM / $managed26)
            Payroll=$openingPayrollPayable * $scale * ($payrollRate / $basePay)
            OtherAccrued=$openingOtherAccrued * $scale
            LeaseLiability=$openingLeaseLiability * $scale
            OtherLiab=$openingOtherLiab * $scale
        }
        if ($frozen) {
            $priorOperating = $annual[$preFade - 1]
            foreach ($account in @('MinCash','Receivables','OtherWorking','LeaseAsset','OtherAssets')) {
                $newAssets[$account] = $priorOperating.Assets[$account] * $rev / $priorOperating.Revenue
            }
            foreach ($account in $newLiabilities.Keys.Clone()) {
                $newLiabilities[$account] = $priorOperating.Liabilities[$account] * $rev / $priorOperating.Revenue
            }
        }
        $regionPayroll = [decimal[]]@(0,0,0)
        $regionOther = [decimal[]]@(0,0,0)
        $regionDa = [decimal[]]@(0,0,0)
        $regionReset = [decimal[]]@(0,0,0)
        $regionEbit = [decimal[]]@(0,0,0)
        for ($j = 0; $j -lt 3; $j++) {
            $revRegion = $regionC[$j] + $regionM[$j]
            $regionPayroll[$j] = ($payrollRate + $geoPay[$j] / $geoRevenue[$j] - $basePay) * $revRegion
            $regionOther[$j] = ($otherRate + $geoOther[$j] / $geoRevenue[$j] - $baseOther) * $revRegion
            if ($id -eq 'E' -and $j -eq 0) {
                $regionOther[$j] += $legalCost
            }
            $regionDa[$j] = $da * $revRegion / $rev
            $regionReset[$j] = $revRegion * $case.Reset[$i]
            $regionEbit[$j] = $revRegion - $regionPayroll[$j] - $regionOther[$j] - $regionDa[$j] - $regionReset[$j]
        }
        $ebit = Get-Sum $regionEbit
        if ($frozen) {
            $desiredEbit = $annual[$preFade - 1].Margin * $rev
            $delta = $desiredEbit - $ebit
            for ($j = 0; $j -lt 3; $j++) {
                $difference = $delta * ($regionC[$j] + $regionM[$j]) / $rev
                $regionEbit[$j] += $difference
                $regionOther[$j] -= $difference
            }
            $ebit = $desiredEbit
        }
        for ($j = 0; $j -lt 3; $j++) {
            $geography.Add([pscustomobject]@{
                ID=$id; Period=$year; Segment=$geoNames[$j]; Consulting=$regionC[$j]; Managed=$regionM[$j]
                Revenue=$regionC[$j]+$regionM[$j]; Payroll=$regionPayroll[$j]; NonPayroll=$regionOther[$j]
                DA=$regionDa[$j]; Rebalance=$regionReset[$j]; EBIT=$regionEbit[$j]
            })
        }
        $newWc = Get-WorkingCapital $newAssets $newLiabilities
        $wcInvestment = $newWc - $wc
        $investment = $capex - $da + $wcInvestment + $buy + $contractAdds
        $borrowing = $lend * $investment
        $interest = ($case.Rate[$i] + $assumptions.FundingRate) * $debt
        $debt += $borrowing
        $taxRate = $assumptions.CashTax
        if ($year -eq 1) { $taxRate += .005d }
        $tax = ($ebit - $interest + .5d * $legalCost) * $taxRate - $cashTaxRelief[$i]
        $net = $ebit - $interest - $tax - $rev * $assumptions.Minority
        $owner = $net - $investment + $borrowing
        $factor *= 1d + $discount
        $pv = $owner / $factor
        $pvcash += $pv
        $grossAssets = Get-Sum $newAssets.Values
        $grossOperatingLiab = Get-Sum $newLiabilities.Values
        $newCapital = $grossAssets - $grossOperatingLiab
        if ([math]::Abs($newCapital - $capital - $investment) -gt .00000001d) {
            throw "Operating capital does not roll for $id P$year"
        }
        $bookCommon += $net - $owner
        if ([math]::Abs($grossAssets - $grossOperatingLiab - $debt - $bookMinority - $bookCommon) -gt .00000001d) {
            throw "Balance sheet does not balance for $id P$year"
        }
        if ($newAssets.PPE -lt 0 -or $newAssets.Intangibles -lt 0 -or $newAssets.Transitions -lt 0) {
            throw "Negative capital asset for $id P$year"
        }
        $annual.Add([pscustomobject]@{
            ID=$id; Period=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Consulting=$totalC; Managed=$totalM; Revenue=$rev; Growth=$rev / $priorRev - 1d; Days=$days
            Utilization=$use; SBC=$rev * $annualSbcRate; Payroll=(Get-Sum $regionPayroll); OtherCosts=(Get-Sum $regionOther)
            Rebalance=(Get-Sum $regionReset); EBIT=$ebit; Margin=$ebit / $rev
            Interest=$interest; Tax=$tax; NCI=$rev*$assumptions.Minority; NetCommon=$net
            Capex=$capex; FixedD=$fixedD; ContractD=$contractD; IntangibleD=$intangibleD; DA=$da
            WCInvestment=$wcInvestment; TransitionInvestment=$contractAdds; Acquisitions=$buy; AcquiredNewSales=$purchasedSales
            NetInvestment=$investment; NetBorrowing=$borrowing
            OwnerCash=$owner; PV=$pv; WorkingCapital=$newWc; NetOperatingAssets=$newCapital
            GrossAssets=$grossAssets; OperatingLiab=$grossOperatingLiab; Debt=$debt
            CommonCapital=$bookCommon; MinorityCapital=$bookMinority
            Assets=$newAssets; Liabilities=$newLiabilities
        })
        $assets = $newAssets
        $liabilities = $newLiabilities
        $wc = $newWc
        $capital = $newCapital
        $priorRev = $rev
    }
    $final = $annual[9]
    $growth = $assumptions.G
    $return = $discount
    if ($case.Moat) { $return = $assumptions.MoatReturn }
    if ($discount -le $growth) { throw 'Discount rate must exceed growth' }
    $terminalRev = $final.Revenue * (1d + $growth)
    $terminalEbit = $terminalRev * $final.Margin
    $taxRate = $assumptions.CashTax
    $nopat = $terminalEbit * (1d - $taxRate)
    $terminalInterest = ($case.Rate[9] + $assumptions.FundingRate) * $final.Debt
    $terminalTax = ($terminalEbit - $terminalInterest) * $taxRate
    $terminalNet = $terminalEbit - $terminalInterest - $terminalTax - $terminalRev * $assumptions.Minority
    $terminalInvestment = $growth / $return * $nopat
    $terminalCapex = $final.Capex * (1d + $growth)
    $terminalDa = $final.DA * (1d + $growth)
    $terminalWC = $final.WorkingCapital * $growth
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDa - $terminalWC
    $terminalBorrow = $lend * $terminalInvestment
    $terminalCash = $terminalNet - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($discount - $growth)
    $pvTerm = $terminalValue / $factor
    $raw = ($pvcash + $pvTerm + $excess) / $shares
    $perShare = [math]::Max(0d, $raw)
    return [pscustomobject]@{
        ID=$id; Name=$case.Name; Weight=$case.Weight; PerShare=$perShare; Raw=$raw; PVForecast=$pvcash; PVTerminal=$pvTerm
        Excess=$excess; Period5=$annual[4].Revenue; Period10=$final.Revenue; LastGrowth=$final.Growth; LastMargin=$final.Margin
        Annual=$annual; Geography=$geography; R=$return; Reinvest=$growth/$return; TerminalRevenue=$terminalRev
        TerminalEBIT=$terminalEbit; TerminalNOPAT=$nopat; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNet=$terminalNet; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCash
        TerminalValue=$terminalValue; TerminalCapex=$terminalCapex; TerminalDA=$terminalDa; TerminalWC=$terminalWC; TerminalOther=$terminalOther
    }
}

function Get-Results([hashtable]$assumptions, [decimal]$discount, [bool]$noBorrow=$false, [bool]$holdRatios=$false) {
    $results = [ordered]@{}
    foreach ($id in $cases.Keys) { $results[$id] = Get-CaseValue $id $assumptions $discount $noBorrow $holdRatios }
    $factor = 1d
    for ($i = 0; $i -lt $defaultPeriod; $i++) { $factor *= (1d + $discount) }
    $waterfall = (Get-Sum $defaultAssets.Values) - (Get-Sum $defaultClaims.Values)
    $raw = $waterfall / $factor / $shares
    $results.D = [pscustomobject]@{
        ID='D'; Name='Liquidity Failure'; Weight=$defaultWeight; PerShare=[math]::Max(0d,$raw); Raw=$raw
    }
    return $results
}

function Get-Weighted($results) {
    $result = 0d
    foreach ($case in $results.Values) { $result += $case.Weight * $case.PerShare }
    return $result
}

if ((121d / (1.10d * 1.10d)) -ne 100d -or $rate -ne .0946d) { throw 'Decimal smoke test failed' }
$base = Get-Results $inputs $rate
if ((Get-Sum ($base.Values | ForEach-Object {$_.Weight})) -ne 1d) { throw 'Outcome weights must sum to one' }
$baseWeighted = Get-Weighted $base
if ($Mode -eq 'Screen') {
    $ranking = foreach ($key in $ranges.Keys) {
        $lower = $inputs.Clone()
        $higher = $inputs.Clone()
        $lower[$key] = [decimal]$ranges[$key][1]
        $higher[$key] = [decimal]$ranges[$key][2]
        $valueLow = Get-Weighted (Get-Results $lower $rate)
        $valueHigh = Get-Weighted (Get-Results $higher $rate)
        [pscustomobject]@{Assumption=$key; Base=$inputs[$key]; Low=$lower[$key]; High=$higher[$key]
            LowValue=$valueLow; HighValue=$valueHigh; Swing=[math]::Abs($valueHigh-$valueLow)}
    }
    $ranking | Sort-Object Swing -Descending | ForEach-Object { "{0,-18} {1,8} {2,8} {3,8} {4,7:F2} {5,7:F2} {6,7:F2}" -f $_.Assumption,$_.Base,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Swing }
    "Weighted base: {0:F6}" -f $baseWeighted
    return
}
$sensitivityLow = Get-Results $inputs ($rate - .01d)
$sensitivityHigh = Get-Results $inputs ($rate + .01d)
$sensitivityBorrow = Get-Results $inputs $rate $true
$sensitivityRatios = Get-Results $inputs $rate $false $true
$summary = foreach ($id in $base.Keys) {
    $entry = $base[$id]
    [pscustomobject]@{
        ID=$id; Weight=$entry.Weight; Value=$entry.PerShare; Raw=$entry.Raw
        PVForecast=$entry.PVForecast; PVTerminal=$entry.PVTerminal; Excess=$entry.Excess
        P5=$entry.Period5; Target5=$target[$id][0]; P10=$entry.Period10; Target10=$target[$id][1]
        LastGrowth=$entry.LastGrowth; LastMargin=$entry.LastMargin
        Less100=$sensitivityLow[$id].PerShare; More100=$sensitivityHigh[$id].PerShare
        NoBorrow=$sensitivityBorrow[$id].PerShare; Freeze=$sensitivityRatios[$id].PerShare
    }
}
$summary | Format-Table ID,Weight,Value,Raw,PVForecast,PVTerminal,Excess -AutoSize
$summary | Format-Table ID,P5,P10,LastGrowth,LastMargin,Less100,More100,NoBorrow,Freeze -AutoSize
"Weighted base {0:F6}; less100 {1:F6}; more100 {2:F6}; noBorrow {3:F6}; freeze {4:F6}" -f $baseWeighted,(Get-Weighted $sensitivityLow),(Get-Weighted $sensitivityHigh),(Get-Weighted $sensitivityBorrow),(Get-Weighted $sensitivityRatios)
"r=$rate; shares=$shares; L=$debtShare; AugustIC=$capitalAugust; FY27=$baseFY27; prior-cash estimate=$estimatedCash; stubRevenue=$stubRevenue; treasuryUses=$treasuryUses"
if ($Mode -eq 'Export') {
    $summary | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
    $base.Values | Where-Object {$_.Annual} | Select-Object ID,R,Reinvest,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalTax,TerminalNet,TerminalInvestment,TerminalBorrow,TerminalCash,TerminalValue,TerminalCapex,TerminalDA,TerminalWC,TerminalOther |
        Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
    $base.Values | ForEach-Object {$_.Annual} | Where-Object {$_} |
        Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $base.Values | ForEach-Object {$_.Geography} | Where-Object {$_} |
        Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
    $base.Values | ForEach-Object {$_.Annual} | Where-Object {$_} | ForEach-Object {
        $row = [ordered]@{ID=$_.ID;Period=$_.Period;Revenue=$_.Revenue}
        foreach ($key in $_.Assets.Keys) { $row[$key] = $_.Assets[$key] }
        foreach ($key in $_.Liabilities.Keys) { $row[$key] = $_.Liabilities[$key] }
        $row.GrossAssets = $_.GrossAssets
        $row.OperatingLiab = $_.OperatingLiab
        $row.Debt = $_.Debt
        $row.MinorityCapital = $_.MinorityCapital
        $row.CommonCapital = $_.CommonCapital
        [pscustomobject]$row
    } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-balance-sheets.csv')
}




