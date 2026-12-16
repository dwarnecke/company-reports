param([hashtable]$Override = @{}, [ValidateSet('Full','Raw','Summary')][string]$Mode = 'Full')
# USD billions except aircraft prices in USD millions and value per BA common share.
[decimal]$Treasury = .0484d
[decimal]$ERP = .0462d
[decimal]$Shares = .829349940d
[decimal]$ReportedCash = 9.498d
[decimal]$ShortInvestments = 11.216d
[decimal]$Restricted = .043d
[decimal]$FundedDebt = 45.920d
[decimal]$ExchangeableDebt = .230d
[decimal]$PensionAndRetiree = 6.013d
[decimal]$ReportedEquityIncludingNCI = 6.562d
[decimal]$NCI = .015d
[decimal]$ArcherForwardReserve = .055d
[decimal]$CashEarnedBeforeCutoff = .400d
[decimal]$CutoffWCInvestment = .550d
[decimal]$CutoffPPEInvestment = .320d
[decimal]$CutoffOtherInvestment = .060d
[decimal]$PreferredP1Dividend = .345d
[decimal]$TaxFederalComponent = .195d
[decimal]$TaxMinimum = .200d
[decimal]$LossTaxAssetRate = .105d
[decimal]$StockPlansRate = .0047d
[decimal]$Equity401kRate = .017d
[decimal]$PPEShareOfDA = .78d
[decimal]$TargetCashSalesRatio = .08d
[decimal]$UndrawnCommittedCredit = 10d
[decimal]$CurrentDebtReserve = 4.569d
[decimal]$CoverageForUncappedFunding = 2d
[int]$PrefadeYear = 8
$settings = @{
    RateShift=0d; G=.035d; RPremiumCase=.12d
    PriceMultiplier=1d; UnitCostChange=0d; DeliveryMultiplier=1d; AdvanceShift=0d
    DefenseCostChange=0d; ServiceCostChange=0d; CapexChange=0d; CouponChange=0d
    TaxPool=1.8d; NormalizedTaxRate=.24d; Depth=.51d; BorrowingMultiplier=1d; MinimumCash=12d
    ArcherValue=.527d; DistressAssetUplift=0d; HoldRatios=$false; ApplyCreditLimit=$true
}
$probs = [ordered]@{A=.65d; B=.20d; C=.10d; D=.05d}
# Calendar-period inputs. Q is estimated fourth quarter 2026.
# N/W are narrowbody and widebody deliveries. NC/WC are direct cost fractions of base prices.
# Defense is production, development and attached support; BGS includes separate commercial and government services.
$fields = 'ID,Y,N,W,NP,WP,NC,WC,Factory,AirRD,AirLoss,Prod,Dev,Support,DefRD,DefLoss,Fleet,Use,Yield,Gov,SvcFixed,Corp,Elim,Capex,DA,InvBase,InvMult,Advance,Other,Coupon'.Split(',')
$inputRows = @'
Q,0,111,47,53,130,.87,.90,1.14,.57,.24,5.30,1.87,1.33,.24,.26,13.0,1.01,.225,2.72,.17,.54,.08,1.20,.62,35,1.25,68,.10,.052
A,1,535,147,56,133,.858,.876,4.52,2.45,.70,20.0,7.0,5.70,.92,.85,13.35,1.01,.86,10.90,.66,2.05,.32,5.15,2.53,34,1.12,69,.38,.052
A,2,600,175,58,144,.829,.843,4.66,2.60,.45,21.2,7.5,6.00,.94,.73,13.78,1.02,.87,11.15,.69,2.15,.38,5.45,2.67,33,1.01,73,.42,.053
A,3,495,140,59,147,.855,.865,4.70,2.65,1.00,21.7,7.8,6.15,.96,.81,14.20,.925,.89,11.60,.70,2.29,.41,4.65,2.75,38,1.03,70,.40,.055
A,4,289,85,58.5,145,.891,.899,4.55,2.55,1.55,22.0,8.1,6.34,.97,.82,14.40,.78,.90,12.00,.71,2.32,.45,3.45,2.75,44,1.34,64,.44,.057
A,5,480,132,62,162,.845,.827,4.63,2.75,.80,22.2,8.2,6.65,.99,.65,14.77,.93,.92,12.50,.71,2.35,.61,4.05,2.81,39,.98,66,.36,.055
A,6,600,170,65,173,.828,.800,4.96,3.00,.64,23.4,8.5,6.8,1.01,.56,15.35,.98,.95,13.20,.74,2.50,.65,4.75,2.99,37,.80,69,.46,.054
A,7,668,204,67,179,.809,.781,5.17,3.23,.55,24.7,8.6,7.0,1.02,.45,15.98,1.01,.98,13.65,.77,2.58,.68,5.30,3.17,36,.71,73,.48,.053
A,8,719,221,69,185,.798,.766,5.44,3.44,.51,25.9,8.7,7.2,1.04,.37,16.60,1.02,1.00,14.25,.80,2.66,.73,5.58,3.34,35,.67,76,.48,.052
A,9,743,235,70.5,190,.804,.772,5.69,3.63,.57,27.4,8.8,7.25,1.07,.36,17.23,1.018,1.016,14.80,.83,2.75,.77,5.65,3.52,35,.64,79,.45,.052
A,10,756,245,72,194,.809,.777,5.91,3.80,.62,28.7,9.0,7.30,1.10,.34,17.80,1.015,1.03,15.40,.85,2.88,.80,5.76,3.69,35,.62,82,.46,.052
B,1,433,125,54,124,.915,.905,4.36,2.38,1.75,19.7,7.0,5.50,.92,1.05,13.19,.98,.865,10.90,.66,2.26,.32,4.75,2.48,37,1.36,66,.60,.056
B,2,435,121,55,127,.905,.896,4.18,2.31,1.48,20.5,7.4,5.75,.94,.91,13.30,.99,.875,11.20,.69,2.38,.35,4.50,2.55,40,1.20,65,.63,.062
B,3,357,100,55.5,129,.929,.914,4.05,2.27,1.65,21.1,7.5,6.0,.95,1.01,13.45,.89,.885,11.60,.70,2.48,.40,3.90,2.60,42,1.28,62,.60,.069
B,4,218,56,54.5,129,.956,.944,3.87,2.16,1.92,21.4,7.7,6.17,.95,1.02,13.55,.77,.90,12.10,.71,2.50,.44,3.15,2.58,48,1.64,56,.63,.074
B,5,335,85,59,135,.895,.867,3.96,2.17,1.22,21.8,8.0,6.20,.97,.80,13.68,.92,.93,12.50,.72,2.40,.60,3.45,2.59,44,1.03,56,.55,.072
B,6,385,100,60,142,.874,.841,4.05,2.22,1.02,22.8,8.2,6.4,.99,.68,13.85,.97,.965,13.00,.75,2.32,.61,3.65,2.62,42,.86,58,.49,.069
B,7,420,112,61.4,146,.850,.821,4.12,2.25,.82,24.0,8.35,6.5,1.01,.57,14.05,.99,.99,13.65,.78,2.27,.62,3.79,2.68,40,.78,60,.43,.066
B,8,445,121,63,150,.840,.804,4.18,2.27,.66,25.0,8.5,6.62,1.04,.51,14.27,1.01,1.01,14.25,.81,2.20,.63,3.84,2.75,39,.73,62,.40,.064
B,9,466,126,64,155,.842,.805,4.23,2.31,.60,26.2,8.65,6.79,1.07,.48,14.48,1.004,1.024,14.80,.84,2.22,.64,3.92,2.83,38,.70,64,.38,.063
B,10,480,130,65,160,.844,.807,4.29,2.35,.55,27.3,8.8,6.90,1.10,.46,14.70,1.0,1.04,15.50,.86,2.28,.65,4.00,2.92,38,.68,66,.39,.0625
C,1,525,145,55.8,133,.860,.877,4.51,2.45,.73,19.9,7.0,5.68,.92,.87,13.34,1.01,.86,10.90,.66,2.08,.32,5.12,2.53,34,1.14,68.8,.39,.053
C,2,590,167,57.5,143,.832,.847,4.63,2.60,.49,21.1,7.5,6.00,.94,.76,13.76,1.02,.87,11.15,.69,2.19,.38,5.40,2.65,34,1.02,72.5,.44,.054
C,3,485,136,57,146,.859,.868,4.65,2.63,1.02,21.6,7.8,6.15,.96,.84,14.14,.925,.89,11.60,.70,2.31,.41,4.61,2.73,38,1.06,69.5,.42,.057
C,4,290,81,57,144,.896,.901,4.51,2.55,1.55,22.0,8.1,6.34,.97,.84,14.34,.78,.90,12.00,.71,2.34,.45,3.43,2.73,44,1.37,63,.46,.060
C,5,455,129,60,158,.848,.832,4.58,2.76,.84,22.2,8.2,6.65,.99,.68,14.67,.94,.93,12.65,.72,2.42,.63,4.12,2.79,39,1.00,64,.39,.059
C,6,535,148,60.5,165,.831,.806,4.69,2.90,.72,23.4,8.5,6.8,1.01,.59,15.03,.985,.955,13.30,.75,2.53,.67,4.62,2.94,37,.86,66,.48,.058
C,7,558,160,61.5,170,.819,.785,4.77,3.03,.64,24.7,8.6,7.0,1.02,.49,15.41,1.005,.975,13.83,.78,2.61,.69,4.95,3.10,35,.76,68,.52,.0575
C,8,570,170,62.5,174,.812,.773,4.85,3.14,.62,25.9,8.7,7.2,1.04,.40,15.73,1.01,.995,14.40,.81,2.66,.72,5.06,3.24,34,.71,70,.52,.057
C,9,583,178,63.4,178.5,.816,.777,4.90,3.22,.59,27.4,8.8,7.25,1.07,.40,16.02,1.006,1.01,14.93,.83,2.70,.74,5.01,3.38,34,.68,72,.50,.057
C,10,595,185,64,183,.821,.780,4.97,3.30,.60,28.7,9.0,7.30,1.10,.38,16.30,1.0,1.02,15.40,.85,2.75,.75,5.02,3.52,34,.66,74,.51,.0565
'@
$distressProceeds = [ordered]@{
    UnrestrictedLiquidity=11d; Receivables=11d; InventoryAndWork=43d
    PPE=11d; ProgramAndServiceIntangibles=13d; OtherAndNoncore=4d
}
$distressClaims = [ordered]@{
    AdministrationAndContinuity=6d; FundedDebt=46d; RetirementAndOtherPriority=5d
    SuppliersEmployeesAndOther=22d; CustomerAdvancesDamagesAndClaims=25d
    PreferredIfStillOutstanding=0d
}
$distressPeriod = 4
# Widebody delivery mix in model units. The 767 bucket ends after estimated 2027 deliveries.
# The 777 bucket includes then-current passenger and freighter variants and 777X.
$widebodyMix = @{
    Q0=@(28d,9d,10d)
    A1=@(105d,22d,20d); A2=@(127d,48d,0d); A3=@(107d,33d,0d); A4=@(67d,18d,0d)
    A5=@(99d,33d,0d); A6=@(115d,55d,0d); A7=@(124d,80d,0d); A8=@(132d,89d,0d)
    A9=@(139d,96d,0d); A10=@(144d,101d,0d)
    B1=@(91d,16d,18d); B2=@(101d,20d,0d); B3=@(87d,13d,0d); B4=@(49d,7d,0d)
    B5=@(73d,12d,0d); B6=@(85d,15d,0d); B7=@(95d,17d,0d); B8=@(103d,18d,0d)
    B9=@(108d,18d,0d); B10=@(111d,19d,0d)
    C1=@(104d,22d,19d); C2=@(123d,44d,0d); C3=@(105d,31d,0d); C4=@(65d,16d,0d)
    C5=@(98d,31d,0d); C6=@(112d,36d,0d); C7=@(119d,41d,0d); C8=@(126d,44d,0d)
    C9=@(131d,47d,0d); C10=@(135d,50d,0d)
}
# Net price and direct-cost relatives allocate the calibrated blended widebody deal economics.
$widebodyPriceRelatives = @(110d,155d,72d)
$widebodyCostRelatives = @(.87d,.95d,.80d)

foreach ($key in $Override.Keys) {
    if (-not $settings.ContainsKey($key)) { throw "Unknown model input $key" }
    $settings[$key] = $Override[$key]
}
$rate = $Treasury + $ERP + [decimal]$settings.RateShift
[decimal]$NormalizedTaxRate = $settings.NormalizedTaxRate
$openingFundedDebt = $FundedDebt - $ExchangeableDebt
$cashAndShort = $ReportedCash + $ShortInvestments - $Restricted
$reportedExcess = $cashAndShort - [decimal]$settings.MinimumCash
$investedCapital = $FundedDebt + $ReportedEquityIncludingNCI + $PensionAndRetiree - $reportedExcess
$L = $FundedDebt / $investedCapital
$excessCash = $reportedExcess + $CashEarnedBeforeCutoff
$excessAssets = $excessCash + [decimal]$settings.ArcherValue - $ArcherForwardReserve
$netNonOperating = $excessAssets - $PensionAndRetiree - $NCI
$openingWC = -1.361d + $CutoffWCInvestment
$openingPPE = 16.685d + $CutoffPPEInvestment
$openingOther = 21.973d + $CutoffOtherInvestment
$openingCash = [decimal]$settings.MinimumCash
$openingEquity = $openingWC + $openingPPE + $openingOther + $openingCash - $openingFundedDebt
[decimal]$check = 1d
foreach ($period in 1..2) { $check *= 1.1d }
if ([decimal]::Round(100d / $check, 6) -ne 82.644628d) { throw 'Decimal discount check failed.' }
[decimal]$probabilityCheck = 0d
foreach ($probability in $probs.Values) { $probabilityCheck += $probability }
if ($probabilityCheck -ne 1d) { throw 'Probabilities must sum to 1.' }
if ($settings.G -ge $rate) { throw 'Growth must be below discount rate.' }

function Get-Operations($x, [string]$caseID) {
    $year = [int]$x.Y
    $maturity = 0d
    if ($year -gt 1) { $maturity = [decimal]([Math]::Min($year - 1, 6)) / 6d }
    $cycleSensitivity = switch ($year) {
        3 { .35d } 4 { 1d } 5 { .61d } 6 { .33d } 7 { .16d } default { 0d }
    }
    $cycleFactor = 1d + (.51d - [decimal]$settings.Depth) * $cycleSensitivity / .49d
    $n = $x.N * (1d + ([decimal]$settings.DeliveryMultiplier - 1d) * $maturity) * $cycleFactor
    $wideShockFactor = (1d + ([decimal]$settings.DeliveryMultiplier - 1d) * $maturity * 1.22d) * $cycleFactor
    $priceFactor = 1d + ([decimal]$settings.PriceMultiplier - 1d) * $maturity
    $nPrice = $x.NP * $priceFactor
    $wUnits = $widebodyMix["$($x.ID)$year"]
    [decimal]$wBase = 0d
    [decimal]$relativeRevenue = 0d
    [decimal]$relativeCost = 0d
    for ($family=0; $family -lt 3; $family++) {
        $wBase += $wUnits[$family]
        $relativeRevenue += $wUnits[$family] * $widebodyPriceRelatives[$family]
        $relativeCost += $wUnits[$family] * $widebodyPriceRelatives[$family] * $widebodyCostRelatives[$family]
    }
    if ($wBase -ne $x.W) { throw "Missing widebody deliveries for $caseID P$year" }
    $priceScale = $x.W * $x.WP / $relativeRevenue
    $costScale = $x.W * $x.WP * $x.WC / $relativeCost
    $wideSales = @(0d,0d,0d)
    $wideDelivered = @(0d,0d,0d)
    $w = 0d; $wSales = 0d; $wideDirect = 0d
    for ($family=0; $family -lt 3; $family++) {
        $wideDelivered[$family] = $wUnits[$family] * $wideShockFactor
        $wideSales[$family] = $wideDelivered[$family] * $widebodyPriceRelatives[$family] * $priceScale * $priceFactor / 1000d
        $wideDirect += $wideDelivered[$family] * $widebodyPriceRelatives[$family] * $widebodyCostRelatives[$family] * $costScale / 1000d
        $w += $wideDelivered[$family]
        $wSales += $wideSales[$family]
    }
    $wPrice = 1000d * $wSales / $w
    $air = $n * $nPrice / 1000d + $wSales
    # Use base prices for direct costs so a price change does not itself change manufacturing costs.
    $airDirect = $n * $x.NP * $x.NC / 1000d + $wideDirect
    $airDirect += $air * [decimal]$settings.UnitCostChange * $maturity
    # A mature eight-year cycle has one full and one half year of stresses relative to normal volume.
    # Apply one fourth of the expected loss in year 9 and the full annual average in year 10.
    $ordinaryTroughDemandLoss = .25d
    $matureCycleYears = 8d
    $matureShockYears = 1.5d
    $abnormalAtMatureTrough = switch ($caseID) { A {1d} B {.8d} C {.9d} default {0d} }
    $normalizationWeight = switch ($year) { 9 {.25d} 10 {1d} default {0d} }
    $cycleAllowance = $normalizationWeight * $matureShockYears / $matureCycleYears *
        (($air - $airDirect) * $ordinaryTroughDemandLoss + $abnormalAtMatureTrough)
    $airOI = $air - $airDirect - $x.Factory - $x.AirRD - $x.AirLoss - $cycleAllowance

    $def = $x.Prod + $x.Dev + $x.Support
    $defDeliveryCost = $x.Prod * .875d + $x.Dev * .96d + $x.Support * .89d
    $defDeliveryCost += $def * [decimal]$settings.DefenseCostChange * $maturity
    $defOI = $def - $defDeliveryCost - $x.DefRD - $x.DefLoss

    $commercial = $x.Fleet * $x.Use * $x.Yield
    $services = $commercial + $x.Gov
    $svcDeliveryCost = $commercial * .78d + $x.Gov * .82d
    $svcDeliveryCost += $services * [decimal]$settings.ServiceCostChange * $maturity
    $svcOI = $services - $svcDeliveryCost - $x.SvcFixed

    $sales = $air + $def + $services - $x.Elim
    $ebit = $airOI + $defOI + $svcOI - $x.Corp
    $capex = $x.Capex + $sales * [decimal]$settings.CapexChange * $maturity
    $advance = $x.Advance + [decimal]$settings.AdvanceShift * $maturity
    [pscustomobject]@{
        N=$n; W=$w; NP=$nPrice; WP=$wPrice; BCA=$air; BCAOI=$airOI; Direct=$airDirect
        B787Units=$wideDelivered[0]; B777Units=$wideDelivered[1]; B767Units=$wideDelivered[2]
        B787Sales=$wideSales[0]; B777Sales=$wideSales[1]; B767Sales=$wideSales[2]
        Factory=$x.Factory; AirRD=$x.AirRD; AirLoss=$x.AirLoss + $cycleAllowance; CycleAllowance=$cycleAllowance
        Prod=$x.Prod; Dev=$x.Dev; Support=$x.Support; BDS=$def; BDSOI=$defOI
        DefCost=$defDeliveryCost; DefRD=$x.DefRD; DefLoss=$x.DefLoss
        Commercial=$commercial; Gov=$x.Gov; BGS=$services; BGSOI=$svcOI; SvcCost=$svcDeliveryCost; SvcFixed=$x.SvcFixed
        Corp=$x.Corp; Elim=$x.Elim; Revenue=$sales; EBIT=$ebit; Capex=$capex; DA=$x.DA; Coupon=$x.Coupon
        OtherInvest=$x.Other; AR=$sales * (.15d - .013d * $maturity)
        Inventory=$x.InvBase + $x.InvMult * $air; OtherCurrent=$sales * .028d
        APAccrued=17d + .20d * ($sales - $ebit); Advances=$advance
    }
}

$inputs = @{}
foreach ($line in ($inputRows.Trim() -split '\r?\n')) {
    $parts = $line.Split(',')
    if ($parts.Count -ne $fields.Count) { throw "Bad number of columns in $line" }
    $item = @{}
    $item.ID = $parts[0]
    for ($i=1; $i -lt $fields.Count; $i++) {
        $item[$fields[$i]] = [decimal]::Parse($parts[$i], [cultureinfo]::InvariantCulture)
    }
    $inputs["$($parts[0])$($item.Y)"] = $item
}

function Get-Period($prior, $current, [int]$year) {
    # Periods end December 15, so the first 16 days are December 16–31 of the previous year.
    $calendarYear = 2026 + $year
    $pyDays = 365d + [int][datetime]::IsLeapYear($calendarYear - 1)
    $cyDays = 365d + [int][datetime]::IsLeapYear($calendarYear)
    $priorWeight = 16d / $pyDays
    if ($year -eq 1) { $priorWeight = 16d / 92d }
    $currentWeight = ($cyDays - 16d) / $cyDays
    $result = @{}
    foreach ($prop in $current.PSObject.Properties.Name) {
        $result[$prop] = $prior.$prop * $priorWeight + $current.$prop * $currentWeight
    }
    # Point-in-time balances interpolate end-December positions rather than weight two flows.
    foreach ($prop in @('AR','Inventory','OtherCurrent','APAccrued','Advances')) {
        $priorClosing = $prior.$prop
        if ($year -eq 1) {
            $priorClosing = switch ($prop) {
                AR {14.7d} Inventory {91.9d} OtherCurrent {2.8d} APAccrued {42.5d} Advances {68.6d}
            }
        }
        $result[$prop] = $priorClosing + ($current.$prop - $priorClosing) * $currentWeight
    }
    $result.NP = ($prior.N * $prior.NP * $priorWeight + $current.N * $current.NP * $currentWeight) / $result.N
    $result.WP = ($prior.W * $prior.WP * $priorWeight + $current.W * $current.WP * $currentWeight) / $result.W
    $result.Coupon = $current.Coupon
    return $result
}

$cases = @()
[decimal]$weighted = 0d
foreach ($id in @('A','B','C')) {
    $deb = $openingFundedDebt; $wc = $openingWC; $ppe = $openingPPE; $other = $openingOther
    $cash = $openingCash; $equity = $openingEquity; $taxPool = [decimal]$settings.TaxPool
    $newShields = 0d; $discount = 1d; $pv = 0d
    $schedule = [System.Collections.Generic.List[object]]::new()
    $prior = Get-Operations $inputs['Q0'] $id
    $prevSales = 0d
    $frozen = @{}
    $strongCoverageYears = 0
    $creditHeadroom = $UndrawnCommittedCredit
    if ($id -eq 'B') { $creditHeadroom -= $CurrentDebtReserve }
    foreach ($year in 1..10) {
        $current = Get-Operations $inputs["$id$year"] $id
        $x = Get-Period $prior $current $year
        $sales = $x.Revenue
        $x.CashRequired = [decimal][Math]::Max([decimal]$settings.MinimumCash, $sales * $TargetCashSalesRatio)
        if ($year -eq $PrefadeYear) {
            foreach ($name in @('BCAOI','BDSOI','BGSOI','Corp','Capex','DA','AR','Inventory','OtherCurrent','APAccrued','Advances','CashRequired')) {
                $frozen[$name] = $x[$name] / $sales
            }
        } elseif ($settings.HoldRatios -and $year -gt $PrefadeYear) {
            foreach ($name in $frozen.Keys) { $x[$name] = $frozen[$name] * $sales }
            $x.EBIT = $x.BCAOI + $x.BDSOI + $x.BGSOI - $x.Corp
        }

        $interest = $deb * ($x.Coupon + [decimal]$settings.CouponChange)
        $pretax = $x.EBIT - $interest
        $tax = $TaxMinimum
        $used = 0d
        if ($pretax -gt 0d) {
            $regularTax = [decimal][Math]::Max($TaxMinimum,$NormalizedTaxRate * $pretax)
            $used = [decimal][Math]::Min($taxPool,$pretax * $TaxFederalComponent * .80d)
            $used = [decimal][Math]::Min($used,$regularTax - $TaxMinimum)
            $taxPool -= $used
            $tax = $regularTax - $used
        } elseif ($newShields -lt 2d) {
            $add = [decimal][Math]::Min(2d - $newShields, -$pretax * $LossTaxAssetRate)
            $taxPool += $add
            $newShields += $add
        }
        $pref = 0d
        if ($year -eq 1) { $pref = $PreferredP1Dividend }
        $net = $pretax - $tax - $pref

        $closingWC = $x.AR + $x.Inventory + $x.OtherCurrent - $x.APAccrued - $x.Advances
        $wcInvest = $closingWC - $wc + $x.CashRequired - $cash
        $closingPPE = $ppe + $x.Capex - $PPEShareOfDA * $x.DA
        $closingOther = $other + $x.OtherInvest - (1d - $PPEShareOfDA) * $x.DA
        $netInvest = $x.Capex - $x.DA + $wcInvest + $x.OtherInvest
        $borrowing = $L * [decimal]$settings.BorrowingMultiplier * $netInvest
        if ($settings.ApplyCreditLimit -and $strongCoverageYears -lt 2 -and $borrowing -gt 0d) {
            $available = [decimal][Math]::Max(0d,$openingFundedDebt + $creditHeadroom - $deb)
            $borrowing = [decimal][Math]::Min($borrowing,$available)
        }
        if ($borrowing -lt -$deb) { $borrowing = -$deb }
        $closingDebt = $deb + $borrowing
        $fcfe = $net - $netInvest + $borrowing
        $closingEquity = $equity + $net - $fcfe
        $capital = $closingWC + $x.CashRequired + $closingPPE + $closingOther
        $balanceError = $capital - $closingDebt - $closingEquity
        if ([Math]::Abs([decimal]$balanceError) -gt .00000001d) { throw "$id P$year balance error $balanceError" }
        $discount *= 1d + $rate
        $present = $fcfe / $discount
        $pv += $present
        $growth = 0d
        if ($year -gt 1) { $growth = $sales / $prevSales - 1d }
        $schedule.Add([pscustomobject]@{
            P=$year; End="12/15/$($year+2026)"; Revenue=$sales; Growth=$growth; N=$x.N; W=$x.W; NP=$x.NP; WP=$x.WP
            B787Units=$x.B787Units; B777Units=$x.B777Units; B767Units=$x.B767Units
            B787Sales=$x.B787Sales; B777Sales=$x.B777Sales; B767Sales=$x.B767Sales
            BCA=$x.BCA; BCAOI=$x.BCAOI; Direct=$x.Direct; Factory=$x.Factory; AirRD=$x.AirRD; AirLoss=$x.AirLoss; CycleAllowance=$x.CycleAllowance
            Prod=$x.Prod; Dev=$x.Dev; Support=$x.Support; BDS=$x.BDS; BDSOI=$x.BDSOI; DefCost=$x.DefCost; DefRD=$x.DefRD; DefLoss=$x.DefLoss
            Commercial=$x.Commercial; Gov=$x.Gov; BGS=$x.BGS; BGSOI=$x.BGSOI; SvcCost=$x.SvcCost; SvcFixed=$x.SvcFixed
            Elim=$x.Elim; Corp=$x.Corp; StockPlans=$sales*$StockPlansRate; Stock401k=$sales*$Equity401kRate
            EBIT=$x.EBIT; Margin=$x.EBIT/$sales; Interest=$interest; Pretax=$pretax; Tax=$tax; Pref=$pref; NI=$net; TaxUsed=$used; TaxPool=$taxPool
            DA=$x.DA; Capex=$x.Capex; WCI=$wcInvest; OtherInvestment=$x.OtherInvest; Investment=$netInvest
            Borrowing=$borrowing; FCFE=$fcfe; Discount=$discount; PV=$present
            AROther=$x.AR+$x.OtherCurrent; Inventory=$x.Inventory; APAccrued=$x.APAccrued; Advances=$x.Advances
            WC=$closingWC; Cash=$x.CashRequired; PPE=$closingPPE; Other=$closingOther; IC=$capital
            Debt=$closingDebt; Equity=$closingEquity; BalanceError=$balanceError
        })
        $deb = $closingDebt; $wc = $closingWC; $cash = $x.CashRequired; $ppe = $closingPPE
        $other = $closingOther; $equity = $closingEquity; $prior = $current; $prevSales = $sales
        if ($x.EBIT -gt 0d -and $x.EBIT -ge $CoverageForUncappedFunding * $interest) {
            $strongCoverageYears++
        } else {
            $strongCoverageYears = 0
        }
    }
    $last = $schedule[$schedule.Count-1]
    $R = $rate
    if ($id -eq 'A') { $R = [decimal]$settings.RPremiumCase }
    $g = [decimal]$settings.G
    $terminalEBIT = $last.EBIT * (1d + $g)
    $terminalInterest = $deb * ($inputs["$($id)10"].Coupon + [decimal]$settings.CouponChange)
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = [decimal][Math]::Max($TaxMinimum, $NormalizedTaxRate * $terminalPretax)
    $terminalNet = $terminalPretax - $terminalTax
    $nopat = $terminalEBIT * (1d - $NormalizedTaxRate)
    $terminalInvestment = $g / $R * $nopat
    $terminalCapex = $last.Capex * (1d + $g)
    $terminalDA = $last.DA * (1d + $g)
    $terminalWC = ($last.WC + $last.Cash) * $g
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDA - $terminalWC
    $terminalBorrow = $L * [decimal]$settings.BorrowingMultiplier * $terminalInvestment
    $terminalFCFE = $terminalNet - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFCFE / ($rate - $g)
    $terminalPV = $terminalValue / $discount
    # Deferred cash tax savings are finite. Keep them out of the perpetual growth formula.
    [decimal]$remainingShieldPV = 0d
    $shieldDiscount = $discount
    $shieldPretax = $terminalPretax
    $shieldSchedule = [System.Collections.Generic.List[object]]::new()
    foreach ($tailYear in 11..19) {
        if ($taxPool -le 0d -or $shieldPretax -le 0d) { break }
        # Through 2045, the disclosed finite-expiry horizon. Project the steady-state income base.
        $regularTax = [decimal][Math]::Max($TaxMinimum, $NormalizedTaxRate * $shieldPretax)
        $used = [decimal][Math]::Min($taxPool, $shieldPretax * $TaxFederalComponent * .80d)
        $used = [decimal][Math]::Min($used, $regularTax - $TaxMinimum)
        $shieldDiscount *= 1d + $rate
        $remainingShieldPV += $used / $shieldDiscount
        $shieldSchedule.Add([pscustomobject]@{ P=$tailYear; CashSavings=$used; PV=$used / $shieldDiscount })
        $taxPool -= $used
        $shieldPretax *= 1d + $g
    }
    $equityValue = $pv + $terminalPV + $remainingShieldPV + $netNonOperating
    $raw = $equityValue / $Shares
    $value = [decimal][Math]::Max(0d,$raw)
    $weighted += $probs[$id] * $value
    $cases += [pscustomobject]@{
        ID=$id; Probability=$probs[$id]; Value=$value; Unfloored=$raw; EquityValue=$equityValue
        ExplicitPV=$pv; R=$R; ReinvestShare=$g/$R; TerminalRevenue=$last.Revenue*(1d+$g)
        TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNI=$terminalNet; NOPAT=$nopat; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalFCFE=$terminalFCFE; TerminalValue=$terminalValue; TerminalPV=$terminalPV; Schedule=$schedule
        RemainingShieldPV=$remainingShieldPV; ShieldSchedule=$shieldSchedule
    }
}

[decimal]$recoveries = [decimal]$settings.DistressAssetUplift
[decimal]$claims = 0d
foreach ($number in $distressProceeds.Values) { $recoveries += $number }
foreach ($number in $distressClaims.Values) { $claims += $number }
[decimal]$distressFactor = 1d
foreach ($year in 1..$distressPeriod) { $distressFactor *= 1d + $rate }
$distressRaw = ($recoveries - $claims) / $distressFactor / $Shares
$distressValue = [decimal][Math]::Max(0d,$distressRaw)
$weighted += $probs.D * $distressValue
$cases += [pscustomobject]@{ID='D';Probability=$probs.D;Value=$distressValue;Unfloored=$distressRaw;Recoveries=$recoveries;Claims=$claims}

$result = [pscustomobject]@{
    Treasury=$Treasury; ERP=$ERP; Rate=$rate; G=$settings.G; Shares=$Shares; L=$L
    InvestedCapital=$investedCapital; ExcessAssets=$excessAssets; NetNonOperating=$netNonOperating
    OpenDebt=$openingFundedDebt; OpenCash=$openingCash; OpenWC=$openingWC; OpenPPE=$openingPPE
    OpenOther=$openingOther; OpenEquity=$openingEquity; Weighted=$weighted; Cases=$cases
}
if ($Mode -eq 'Raw') { return $result }

function Write-Schedule($names, $rows) {
    '| ' + ($names -join ' | ') + ' |'
    '| ' + (($names | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $rows) {
        $values = foreach ($name in $names) {
            if ($row.$name -is [decimal]) { '{0:F3}' -f $row.$name } else { $row.$name }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}
$result | Select-Object -Property * -ExcludeProperty Cases | Format-List | Out-String
Write-Schedule ('ID','Probability','Value','Unfloored','ExplicitPV','TerminalPV','RemainingShieldPV','R','ReinvestShare') $cases
if ($Mode -eq 'Full') {
    foreach ($case in $cases | Where-Object ID -ne D) {
        "## $($case.ID)"
        '### Operations'
        Write-Schedule ('P','N','W','NP','WP','BCA','BCAOI','Prod','Dev','Support','BDS','BDSOI','Commercial','Gov','BGS','BGSOI','Corp','Elim','Revenue','EBIT') $case.Schedule
        '### Aircraft-family and segment cost detail'
        Write-Schedule ('P','B787Units','B777Units','B767Units','B787Sales','B777Sales','B767Sales','Direct','Factory','AirRD','AirLoss','CycleAllowance','DefCost','DefRD','DefLoss','SvcCost','SvcFixed') $case.Schedule
        '### Cash flow'
        Write-Schedule ('P','Margin','StockPlans','Stock401k','Interest','Tax','Pref','NI','DA','Capex','WCI','OtherInvestment','Investment','Borrowing','FCFE','PV') $case.Schedule
        '### Operating balance sheet'
        Write-Schedule ('P','Inventory','AROther','APAccrued','Advances','WC','Cash','PPE','Other','IC','Debt','Equity','BalanceError') $case.Schedule
        '### Terminal'
        Write-Schedule ('TerminalRevenue','TerminalEBIT','TerminalInterest','TerminalTax','TerminalNI','NOPAT','TerminalCapex','TerminalDA','TerminalWC','TerminalOther','TerminalInvestment','TerminalBorrow','TerminalFCFE','TerminalValue','TerminalPV') @($case)
        if ($case.ShieldSchedule.Count -gt 0) {
            '### Remaining cash tax savings'
            Write-Schedule ('P','CashSavings','PV') $case.ShieldSchedule
        }
    }
    '## D recovery'
    $distressProceeds | Format-Table | Out-String
    $distressClaims | Format-Table | Out-String
}
