[CmdletBinding()]
param(
    [ValidateSet('Initial','Final','Screen','FinalScreen')][string]$Mode = 'Final',
    [string]$OverrideKey = '',
    [decimal]$OverrideValue = 0,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'

# Money is in USD billions. Counts are sites or millions of accounts/shares.
$valuationDate = [datetime]'2026-12-11'
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$dilutedShares = [decimal]444.138
$fyEnd27 = [datetime]'2027-08-29'
$qEnd27 = [datetime]'2026-11-22'
$qEnd28 = [datetime]'2027-11-21'
$probability = [ordered]@{ A=[decimal]0.64; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.01 }

# FY26 Form 10-K Note 11 and FY26 Q1 10-Q Note 9; FY27 Q1 8-K.
$names = @('United States','Canada','Other International')
$fy26Revenue = @(219.823d, 40.561d, 42.770d)
$fy26Cogs = @(191.440d, 35.287d, 37.552d)
$fy26Sga = @(20.736d, 3.167d, 3.287d)
$fy26Sbc = 0.924d
$fy26Tariffs = 0.089d
$fy26TotalNetSales = 297.247d
$fy26FuelGroup = 0.11d * $fy26TotalNetSales
$fy26Fees = @(4.437d, 0.760d, 0.710d)
$fy26Members = @(58.0d, 10.0d, 16.1d)
$fy25Sites = @(629, 110, 175)
$fy26Sites = @(647, 115, 177)
$fy27Q1Sites = @(653, 118, 177)
$valuationSites = @(655, 118, 178)
$fy27Sites = @(665, 120, 182)
$priorQ1Revenue = @(48.569d, 9.073d, 9.665d)
$priorQ1Fees = 1.329d
$actualQ1Sales = 74.355d
$actualQ1Fees = 1.412d
$actualQ1Capex = 2.180d
$actualQ1Da = 0.661d
$fy27CapexPlan = 7.500d
$q1ReportedComps = @(0.122d, 0.059d, 0.099d)
$q1NoncompContribution = @(0.017d, 0.020d, 0.009d)
$q1FuelPrice = @(0.24d, 0.08d, 0.10d)
$q1FuelVolume = @(0.035d, 0.025d, 0.035d)
$fuelShare = @(0.12d, 0.10d)

# Published November 22 balances and stated December dividend. Finance-lease
# split uses FY26 Note 5 proxy because the Q1 release condenses those accounts.
$opening = @{
    ReportedCash=22.333d; Investments=0.865d; SpecialDividend=13.314d
    Receivables=3.714d; Inventory=22.735d; OtherCurrentAsset=1.999d
    Payables=26.711d; Salary=5.565d; Rewards=3.087d; FeesDeferred=3.145d
    OtherCurrentLiab=8.067d; CurrentDebt=2.249d; LongDebt=3.912d
    Ppe=36.805d; OperatingRou=2.611d; OtherLongAsset=4.105d
    OperatingLeaseCurrent=0.192d; OperatingLeaseLong=2.340d
    FinanceLeaseAsset=1.413d; FinanceLeaseCurrent=0.094d; FinanceLeaseLong=1.319d
    OtherLongLiab=2.911d; ReportedAssets=95.167d; ReportedLiabilities=71.301d
    Equity=23.866d; LastCardReceivable=2.842d; PriorTtmCogs=271.771d
    PriorTtmRevenue=311.614d; PriorTtmNetSales=305.624d
}

# Each range belongs to a particular mechanism, rather than a generic shock.
# The Final case gets written after the initial one-at-a-time screen.
$initial = @{
    G=0.033d; GrossEdge=0.000d; TrafficEdge=0.000d; NewSiteCost=0.095d
    TerminalR=0.155d; PayableDaysEdge=0.0d; LaborEfficiency=0.0045d
    FuelsGross=0.055d; OperatingCash=3.100d; UnavailableCash=0.500d
    Tax=0.256d; MaturePrice=0.000d; ItOther=0.0033d; Depreciation=0.0735d
    SitesMultiplier=1.00d; PartnerProductivity=1.00d; FeePrice=0.021d
    MaintenanceRate=0.072d; InventoryDaysEdge=0.0d; DebtRate=0.038d
    CoreSavingPassThrough=0.65d; SettlementBenefit=0d
}
$finalChanges = [ordered]@{ G=0.032d; GrossEdge=-0.0005d; SettlementBenefit=0.041d }
$ranges = [ordered]@{
    G=@(0.024d,0.040d)
    GrossEdge=@(-0.0035d,0.0020d)
    TrafficEdge=@(-0.011d,0.008d)
    NewSiteCost=@(0.073d,0.132d)
    TerminalR=@(0.117d,0.200d)
    PayableDaysEdge=@(-2.5d,1.7d)
    LaborEfficiency=@(-0.001d,0.009d)
    FuelsGross=@(0.040d,0.075d)
    OperatingCash=@(2.100d,4.400d)
    UnavailableCash=@(0.000d,1.000d)
    Tax=@(0.241d,0.274d)
    MaturePrice=@(-0.006d,0.004d)
    ItOther=@(0.0020d,0.0045d)
    Depreciation=@(0.068d,0.080d)
    SitesMultiplier=@(0.78d,1.18d)
    PartnerProductivity=@(0.50d,1.40d)
    FeePrice=@(0.012d,0.032d)
    MaintenanceRate=@(0.062d,0.091d)
    InventoryDaysEdge=@(-1.4d,2.0d)
    DebtRate=@(0.029d,0.051d)
    CoreSavingPassThrough=@(0.48d,0.90d)
}

# Growth rates below are percentage points. The US pattern is followed by
# explicit Canadian and Other International offsets. P3 contains channel stress.
$paths = @{
    A=@{
        Label='Warehouse Replication'; Target5=420d; Target10=560d
        Dec27Sites=@(673,122,184); FY28Capex=8.10d
        FY27RestTraffic=@(3.1d,2.4d,4.6d); FY27RestTicket=@(2.8d,2.0d,1.6d)
        AddUS=@(18,15,15,17,17,17,16,15,14); AddCA=@(4,4,4,4,4,4,3,3,3); AddI=@(7,7,8,8,8,8,8,8,8)
        Traffic=@(3.0d,-1.8d,4.2d,3.7d,3.0d,2.7d,2.4d,2.1d,1.55d)
        Ticket=@(2.7d,-0.5d,3.3d,3.0d,2.8d,2.6d,2.4d,2.2d,2.05d)
        GrossBps=@(2,-16,0,4,8,8,6,6,6,6)
        PartnerShare=@(0d,0d,0d,0.0004d,0.0007d,0.001d,0.001d,0.001d,0.001d,0.001d)
        PartnerCost=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        PayableEnd=36.5d; InventoryEnd=30.2d; RetentionNorth=0.924d; RetentionOther=0.865d
    }
    B=@{
        Label='Partner-Led Expansion'; Target5=460d; Target10=675d
        Dec27Sites=@(673,122,186); FY28Capex=8.40d
        FY27RestTraffic=@(3.1d,2.5d,5.0d); FY27RestTicket=@(2.8d,2.0d,1.8d)
        AddUS=@(19,18,20,21,21,20,20,17,15); AddCA=@(4,4,4,4,4,4,4,3,3); AddI=@(12,14,17,19,23,25,25,21,17)
        Traffic=@(3.3d,-1.4d,4.5d,4.0d,3.4d,2.8d,2.5d,2.0d,1.15d)
        Ticket=@(2.8d,0.0d,3.4d,3.1d,2.9d,2.65d,2.4d,2.1d,1.77d)
        GrossBps=@(-1,-17,-1,4,9,10,11,12,11,10)
        PartnerShare=@(0.000d,0.003d,0.006d,0.012d,0.018d,0.023d,0.028d,0.031d,0.0335d,0.0345d)
        PartnerCost=@(0.05d,0.13d,0.21d,0.25d,0.27d,0.26d,0.24d,0.22d,0.19d,0.17d)
        PayableEnd=35.9d; InventoryEnd=31.0d; RetentionNorth=0.925d; RetentionOther=0.874d
    }
    C=@{
        Label='Club Convergence'; Target5=365d; Target10=425d
        Dec27Sites=@(672,121,184); FY28Capex=7.80d
        FY27RestTraffic=@(2.6d,2.0d,3.7d); FY27RestTicket=@(2.5d,1.8d,1.4d)
        AddUS=@(13,11,10,9,8,8,8,8,8); AddCA=@(3,2,2,2,2,2,2,2,2); AddI=@(5,5,4,4,4,4,4,4,4)
        Traffic=@(1.65d,-3.5d,2.6d,1.5d,1.0d,0.8d,0.7d,0.65d,0.7d)
        Ticket=@(1.8d,-1.0d,2.4d,2.0d,1.85d,1.8d,1.8d,1.8d,1.9d)
        GrossBps=@(-4,-17,-30,-22,-27,-32,-36,-34,-33,-32)
        PartnerShare=@(0d,0d,0d,0.0002d,0.0004d,0.0005d,0.0005d,0.0005d,0.0005d,0.0005d)
        PartnerCost=@(0d,0d,0d,0.02d,0.03d,0.03d,0.03d,0.03d,0.03d,0.03d)
        PayableEnd=33.5d; InventoryEnd=31.8d; RetentionNorth=0.894d; RetentionOther=0.838d
    }
}
$liquidation = @{ Cash=1d; Cards=0.97d; Receivables=0.84d; Inventory=0.70d; Ppe=0.68d
    OtherAssets=0.17d; WindDownAndClaims=3.0d; Year=3 }

function Sum-Decimal($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}

function Get-Factor([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($index = 0; $index -lt $periods; $index++) { $factor *= (1d + $rate) }
    $factor
}

function Assert-Close([decimal]$a,[decimal]$b,[decimal]$tolerance,[string]$label) {
    if ([Math]::Abs($a - $b) -gt $tolerance) { throw "$label failed. Got $a, expected $b." }
}

Assert-Close (Get-Factor 0.1d 2) 1.21d 0d 'Known compounding'
Assert-Close (121d / (Get-Factor 0.1d 2)) 100d 0d 'Known discounting'
Assert-Close (Sum-Decimal $probability.Values) 1d 0d 'Probability sum'

function Get-Balance($settings) {
    $grossCash = $opening.ReportedCash + $opening.Investments - $opening.SpecialDividend
    $cards = $opening.LastCardReceivable * (74.355d / 65.978d)
    $excess = $grossCash - $cards - $settings.OperatingCash - $settings.UnavailableCash
    $operatingLease = $opening.OperatingLeaseCurrent + $opening.OperatingLeaseLong
    $otherCurrentLiab = $opening.OtherCurrentLiab - $opening.OperatingLeaseCurrent - $opening.FinanceLeaseCurrent
    $otherLongLiab = $opening.OtherLongLiab - $opening.FinanceLeaseLong
    $debt = $opening.CurrentDebt + $opening.LongDebt + $opening.FinanceLeaseCurrent + $opening.FinanceLeaseLong
    $currentAssets = $settings.OperatingCash + $cards + $opening.Receivables + $opening.Inventory + $opening.OtherCurrentAsset
    $currentLiab = $opening.Payables + $opening.Salary + $opening.Rewards + $opening.FeesDeferred + $otherCurrentLiab
    $otherLongAssets = $opening.OtherLongAsset - $opening.FinanceLeaseAsset + $settings.UnavailableCash
    $longNet = $otherLongAssets + $opening.OperatingRou - $otherLongLiab - $operatingLease
    $ppe = $opening.Ppe + $opening.FinanceLeaseAsset
    $invested = $currentAssets - $currentLiab + $longNet + $ppe
    Assert-Close ($opening.Equity + $debt - $excess) $invested 0.000001d 'Opening invested capital'
    Assert-Close ($currentAssets + $ppe + $otherLongAssets + $opening.OperatingRou + $excess + $opening.SpecialDividend) $opening.ReportedAssets 0.000001d 'Opening assets'
    Assert-Close ($currentLiab + $operatingLease + $otherLongLiab + $debt + $opening.SpecialDividend) $opening.ReportedLiabilities 0.000001d 'Opening liabilities'
    @{
        Cash=$grossCash; Excess=$excess; Cards=$cards; Debt=$debt; Invested=$invested
        Leverage=($debt/$invested); Nwc=($currentAssets-$currentLiab); Ppe=$ppe
        LongNet=$longNet; OpEquity=($opening.Equity-$excess)
        OtherCurrentLiab=$otherCurrentLiab; OtherLongLiab=$otherLongLiab
        OtherLongAssets=$otherLongAssets; OperatingLease=$operatingLease
        InventoryDays=($opening.Inventory / $opening.PriorTtmCogs * 365d)
        PayableDays=($opening.Payables / $opening.PriorTtmCogs * 365d)
    }
}

function Get-PhasedSales($path) {
    $daysToFy27 = [decimal]($fyEnd27-$valuationDate).Days
    $daysBeforeValuation = [decimal]($valuationDate-$qEnd27).Days
    $nextValuation = $valuationDate.AddYears(1)
    $fy28StubDays = [decimal]($nextValuation-$qEnd28).Days
    $daysToPhase = [decimal]($fyEnd27-$qEnd27).Days
    $holdback = $daysBeforeValuation/$daysToPhase
    $holidayShare = $holdback * 1.20d
    $lateCapex = ($fy27CapexPlan-$actualQ1Capex)*(1d-$holdback)
    $earlyCapex = $path.FY28Capex*(0.260d+$fy28StubDays/371d)
    $q1NetMix = for ($i=0; $i -lt 3; $i++) {
        ($priorQ1Revenue[$i]-$priorQ1Fees*$fy26Fees[$i]/5.907d)*(1d+$q1ReportedComps[$i]+$q1NoncompContribution[$i])
    }
    $q1NetProxyTotal = Sum-Decimal $q1NetMix
    $fuel26 = @(
        (($fy26Revenue[0]-$fy26Fees[0])*$fuelShare[0]),
        (($fy26Revenue[1]-$fy26Fees[1])*$fuelShare[1])
    )
    $fuel26 += $fy26FuelGroup-$fuel26[0]-$fuel26[1]
    $segments = for ($i=0; $i -lt 3; $i++) {
        $baseNonfuel = $fy26Revenue[$i]-$fy26Fees[$i]-$fuel26[$i]
        $baseQ1Fees = $priorQ1Fees*$fy26Fees[$i]/5.907d
        $baseQ1Merch = $priorQ1Revenue[$i]-$baseQ1Fees
        $baseQ1Fuel = $baseQ1Merch*$fuel26[$i]/($fy26Revenue[$i]-$fy26Fees[$i])
        $q1Fuel = $baseQ1Fuel*(1d+$q1FuelPrice[$i])*(1d+$q1FuelVolume[$i])
        $q1Retail = $actualQ1Sales*$q1NetMix[$i]/$q1NetProxyTotal
        $q1Core = $q1Retail-$q1Fuel
        $q1Fees = $actualQ1Fees*$fy26Fees[$i]/5.907d
        $average26 = ([decimal]$fy25Sites[$i]+$fy26Sites[$i])/2d
        $averageRest27 = ([decimal]$fy27Q1Sites[$i]+$fy27Sites[$i])/2d
        $storeEffect = ($averageRest27/$average26-1d)*0.68d
        $restCore = ($baseNonfuel-$baseQ1Merch+$baseQ1Fuel)*
            (1d+$path.FY27RestTraffic[$i]/100d)*(1d+$path.FY27RestTicket[$i]/100d)*(1d+$storeEffect)
        $restGas = ($fuel26[$i]-$baseQ1Fuel)*(1d+$storeEffect+0.020d)*
            (1d+@(0.040d,0.020d,0.025d)[$i])
        $memberGrowth = @(0.043d,0.047d,0.055d)[$i]
        $feeMixGrowth = @(0.023d,0.020d,0.016d)[$i]
        $restFees = ($fy26Fees[$i]-$baseQ1Fees)*(1d+$memberGrowth)*(1d+$feeMixGrowth)
        $nextUnit = ([decimal]$path.Dec27Sites[$i]/$valuationSites[$i]-1d)*0.66d
        $nextCoreGrowth = (1d+$path.FY27RestTraffic[$i]/120d)*(1d+$path.FY27RestTicket[$i]/125d)*(1d+$nextUnit)
        $nextGasGrowth = (1d+$nextUnit+0.020d)*(1d+@(-0.055d,-0.020d,-0.025d)[$i])
        $nextFeeGrowth = (1d+$memberGrowth)*(1d+$feeMixGrowth)
        $stubFactor = $fy28StubDays/$daysBeforeValuation
        $nextCore = ($q1Core+$restCore*$holidayShare*$stubFactor)*$nextCoreGrowth
        $nextGas = ($q1Fuel+$restGas*$holidayShare*$stubFactor)*$nextGasGrowth
        $nextFees = ($q1Fees+$restFees*$holdback*$stubFactor)*$nextFeeGrowth
        $core = $restCore*(1d-$holidayShare)+$nextCore
        $gas = $restGas*(1d-$holidayShare)+$nextGas
        $fees = $restFees*(1d-$holdback)+$nextFees
        @{
            Name=$names[$i]; Sites=[decimal]$path.Dec27Sites[$i]; Core=$core; Gas=$gas; Fees=$fees
            Members=$fy26Members[$i]*(1d+$memberGrowth)*(1d+$memberGrowth*0.285d)
            FeeYield=0d; CorePriceIndex=100d; FuelPriceIndex=100d
            FuelVolumeIndex=100d; TrafficIndex=100d; Partner=0d
            Rest27=($restCore+$restGas)*(1d-$holidayShare)+$restFees*(1d-$holdback)
            Early28=$nextCore+$nextGas+$nextFees
            Fy27=$q1Retail+$q1Fees+$restCore+$restGas+$restFees
            ActualQ1=$q1Retail+$q1Fees
        }
    }
    foreach ($segment in $segments) { $segment.FeeYield = $segment.Fees/$segment.Members }
    @{
        Segments=$segments; Capex=($lateCapex+$earlyCapex); RestCapex=$lateCapex; EarlyCapex=$earlyCapex
        FY27=Sum-Decimal ($segments | ForEach-Object {$_.Fy27})
        DaysRest=$daysToFy27; DaysEarly=[decimal]($nextValuation-$fyEnd27).Days
    }
}

function Get-NextSales($settings,$path,[string]$id,[int]$period,$previous,$oldAdds) {
    $j = $period-2
    $newAdds = @($path.AddUS[$j],$path.AddCA[$j],$path.AddI[$j])
    $isDownturn = ($period -eq 3)
    $isRecovery = ($period -eq 4)
    $segments = for ($i=0; $i -lt 3; $i++) {
        $old = $previous[$i]
        $add = [decimal]::Round([decimal]$newAdds[$i]*$settings.SitesMultiplier,0)
        $traffic = $path.Traffic[$j]/100d + $settings.TrafficEdge + @(0d,-0.002d,0.007d)[$i]
        $ticket = $path.Ticket[$j]/100d + $settings.MaturePrice + @(0d,-0.003d,-0.005d)[$i]
        if ($id -eq 'B' -and $i -eq 2) { $traffic += 0.012d*$settings.PartnerProductivity }
        $footprintGrowth = (0.30d*$add+0.35d*$oldAdds[$i])/$old.Sites
        $core = $old.Core*(1d+$traffic)*(1d+$ticket)*(1d+$footprintGrowth)
        $fuelVolume = $footprintGrowth+0.009d+$traffic*0.42d
        $fuelPrice = 0.018d
        if ($isDownturn) { $fuelPrice = -0.145d }
        if ($isRecovery) { $fuelPrice = 0.118d }
        $gas = $old.Gas*(1d+$fuelVolume)*(1d+$fuelPrice)
        $endRenewal = $path.RetentionNorth
        if ($i -eq 2) { $endRenewal = $path.RetentionOther }
        $renewal = @(0.924d,0.924d,0.865d)[$i] +
            ($endRenewal-@(0.924d,0.924d,0.865d)[$i])*[Math]::Min(1d,$period/7d)
        if ($isDownturn) { $renewal -= 0.009d }
        if ($isRecovery) { $renewal += 0.005d }
        $signUp = (1d-@(0.924d,0.924d,0.865d)[$i])+0.015d+
            0.38d*$traffic+0.65d*$add/$old.Sites
        $members = $old.Members*($renewal+$signUp)
        $feeYield = $old.FeeYield*(1d+$settings.FeePrice+0.13d*$traffic)
        if ($id -eq 'C') { $feeYield /= 1.006d }
        $partnerWeight = @(0.10d,0.05d,0.85d)[$i]
        $partner = (Sum-Decimal ($previous | ForEach-Object { $_.Core + $_.Gas })) *
            $path.PartnerShare[$period-1]*$partnerWeight*$settings.PartnerProductivity
        @{
            Name=$old.Name; Sites=($old.Sites+$add); Added=$add; Core=$core; Gas=$gas
            Fees=($members*$feeYield); Members=$members; FeeYield=$feeYield; Partner=$partner
            FuelPriceIndex=($old.FuelPriceIndex*(1d+$fuelPrice)); FuelVolumeIndex=($old.FuelVolumeIndex*(1d+$fuelVolume))
            CorePriceIndex=($old.CorePriceIndex*(1d+$ticket)); TrafficIndex=($old.TrafficIndex*(1d+$traffic))
            Traffic=$traffic; Ticket=$ticket; Renewal=$renewal
        }
    }
    ,$segments
}

function Get-Costs($settings,$path,[string]$id,[int]$period,$segments,$base,$previousCosts) {
    $combinedMerch = Sum-Decimal ($segments | ForEach-Object { $_.Core + $_.Gas + $_.Partner })
    $expenses = for ($i=0; $i -lt 3; $i++) {
        $s = $segments[$i]
        $merch = $s.Core+$s.Gas+$s.Partner
        $rev = $merch+$s.Fees
        $sbc = $rev*0.0030d
        $sgBase = $fy26Sga[$i]-$fy26Sbc*$fy26Revenue[$i]/303.154d
        if ($period -eq 1) {
            $sitesFactor = ([decimal]$valuationSites[$i]+$s.Sites)/([decimal]$fy25Sites[$i]+$fy26Sites[$i])
            $labor = $sgBase*0.55d*$sitesFactor*1.050d
            $occupancy = $sgBase*0.15d*$sitesFactor*1.025d
            $variable = $sgBase*0.20d*$merch/($fy26Revenue[$i]-$fy26Fees[$i])
            $central = $sgBase*0.10d*1.068d
            $passThrough = 0d
        }
        else {
            $old = $previousCosts[$i]
            $sitesFactor = 1d+$s.Added/$old.Sites
            $wage = @(0.033d,0.032d,0.034d)[$i]
            if ($period -ge 6) { $wage -= 0.005d }
            $labor = $old.Labor*$sitesFactor*(1d+$wage+0.39d*$s.Traffic-$settings.LaborEfficiency)
            $occupancy = $old.Occupancy*$sitesFactor*(1d+@(0.024d,0.025d,0.027d)[$i])
            $variable = $old.Variable*$merch/$old.Merch
            $central = $old.Central*(1d+0.52d*($merch/$old.Merch-1d)+0.012d)
            $rawSga = $labor+$occupancy+$variable+$central+$sbc
            $priorSga = $old.Labor+$old.Occupancy+$old.Variable+$old.Central+$old.Sbc
            $savings = [Math]::Max(0d,$priorSga/$old.Merch-$rawSga/$merch)
            $passThrough = $savings*$settings.CoreSavingPassThrough
        }
        $sga = $labor+$occupancy+$variable+$central+$sbc
        $gross = $base.CoreMargin[$i]+$path.GrossBps[$period-1]/10000d - $passThrough
        $gross += $settings.GrossEdge*[Math]::Min(1d,($period-1)/5d)
        # The price term converts one normalized spread per gallon to dollar profit.
        $normalizedFuelSpread = $initial.FuelsGross+
            ($settings.FuelsGross-$initial.FuelsGross)*[Math]::Min(1d,($period-1)/4d)
        $gasGross = $s.Gas*$normalizedFuelSpread*100d/$s.FuelPriceIndex*(Get-Factor 0.011d ($period-1))
        if ($id -eq 'C') { $gasGross *= (1d-0.012d*($period-1)) }
        $partnerMargin = 0.080d+0.002d*($period-1)
        $coreGross = $s.Core*$gross
        $partnerGross = $s.Partner*$partnerMargin
        $cogs = $merch-$coreGross-$gasGross-$partnerGross
        $integration = $path.PartnerCost[$period-1]*@(0.1d,0.05d,0.85d)[$i]
        $sga += $integration
        [pscustomobject]@{
            Name=$s.Name; Sites=$s.Sites; Core=$s.Core; Gas=$s.Gas; Partner=$s.Partner; Fees=$s.Fees
            Members=$s.Members; FeeYield=$s.FeeYield; FuelPriceIndex=$s.FuelPriceIndex
            FuelVolumeIndex=$s.FuelVolumeIndex; CorePriceIndex=$s.CorePriceIndex
            TrafficIndex=$s.TrafficIndex; Traffic=$s.Traffic; Ticket=$s.Ticket; Renewal=$s.Renewal
            Merch=$merch; Revenue=$rev; Cogs=$cogs; Sga=$sga; Sbc=$sbc
            Labor=$labor; Occupancy=$occupancy; Variable=$variable; Central=$central
            Integration=$integration; CoreGross=$coreGross; GasGross=$gasGross; PartnerGross=$partnerGross
            EBIT=($rev-$cogs-$sga)
        }
    }
    Assert-Close (Sum-Decimal ($expenses | ForEach-Object {$_.Merch})) $combinedMerch 0.000001d 'Cost segment sales'
    ,$expenses
}

function Get-Outcome($settings,[string]$id,[decimal]$rate,[bool]$noNewDebt,[bool]$freezeRatios) {
    $path = $paths[$id]
    $openingBalance = Get-Balance $settings
    $weightDebt = $openingBalance.Leverage
    if ($noNewDebt) { $weightDebt = 0d }
    $starting = Get-PhasedSales $path
    $phase = @($starting.Segments)
    Assert-Close (Sum-Decimal ($phase | ForEach-Object {$_.ActualQ1})) ($actualQ1Sales+$actualQ1Fees) 0.000001d 'Quarter sales tie'
    $baseFuel = @(
        (($fy26Revenue[0]-$fy26Fees[0])*$fuelShare[0]),
        (($fy26Revenue[1]-$fy26Fees[1])*$fuelShare[1])
    )
    $baseFuel += $fy26FuelGroup-$baseFuel[0]-$baseFuel[1]
    $coreMargins = for ($i=0; $i -lt 3; $i++) {
        $net = $fy26Revenue[$i]-$fy26Fees[$i]
        # Normalize FY26 tariff benefits and the estimated nonoperating part of
        # finance lease interest inside merchandise cost. All lease debt is charged below EBIT.
        ($net-$fy26Cogs[$i]-($fy26Tariffs+$settings.SettlementBenefit-0.008d)*$net/$fy26TotalNetSales-
            $baseFuel[$i]*$initial.FuelsGross)/($net-$baseFuel[$i])
    }
    $base = @{ CoreMargin=$coreMargins }
    $openingLabor = ((Sum-Decimal $fy26Sga)-$fy26Sbc)*0.55d*$opening.PriorTtmRevenue/303.154d
    $prior = @{
        Nwc=$openingBalance.Nwc; Ppe=$openingBalance.Ppe; Debt=$openingBalance.Debt
        LongNet=$openingBalance.LongNet; Equity=$openingBalance.OpEquity
        Revenue=$opening.PriorTtmRevenue
    }
    $oldAdds = for ($i=0; $i -lt 3; $i++) { [decimal]$path.Dec27Sites[$i]-$valuationSites[$i] }
    $rows = [System.Collections.Generic.List[object]]::new()
    $segments = $phase
    $pv = [decimal]0
    $factor = [decimal]1
    $costs = $null
    for ($period=1; $period -le 10; $period++) {
        if ($period -gt 1) { $segments = Get-NextSales $settings $path $id $period $segments $oldAdds }
        $costs = Get-Costs $settings $path $id $period $segments $base $costs
        $sales = Sum-Decimal ($costs | ForEach-Object {$_.Revenue})
        $merch = Sum-Decimal ($costs | ForEach-Object {$_.Merch})
        $fees = $sales-$merch
        $cogs = Sum-Decimal ($costs | ForEach-Object {$_.Cogs})
        $sga = Sum-Decimal ($costs | ForEach-Object {$_.Sga})
        $sbc = Sum-Decimal ($costs | ForEach-Object {$_.Sbc})
        $sites = Sum-Decimal ($segments | ForEach-Object {$_.Sites})
        $adds = Sum-Decimal $oldAdds
        if ($period -gt 1) {
            $oldAdds = @($segments | ForEach-Object { $_.Added })
            $adds = Sum-Decimal $oldAdds
        }

        $financeLeaseAdds = 0.122d*$sites/939d
        $siteCapex = ($adds+5d)*$settings.NewSiteCost*(Get-Factor 0.023d ($period-1))
        $maintCapex = $prior.Ppe*$settings.MaintenanceRate
        $systemCapex = $sales*$settings.ItOther+$path.PartnerCost[$period-1]*0.7d
        $cashCapex = $siteCapex+$maintCapex+$systemCapex
        if ($period -eq 1) {
            $cashCapex = $starting.Capex
            $systemCapex = $cashCapex-$siteCapex-$maintCapex
        }
        if ($period -eq 3) {
            $siteCapex *= 0.96d
            $cashCapex = $siteCapex+$maintCapex+$systemCapex
        }
        $capex = $cashCapex+$financeLeaseAdds
        $da = ($prior.Ppe+$capex/2d)*$settings.Depreciation

        $blend = [Math]::Min(1d,($period-1)/7d)
        $inventoryDays = $openingBalance.InventoryDays+($path.InventoryEnd-$openingBalance.InventoryDays)*$blend+$settings.InventoryDaysEdge*$blend
        $payableDays = $openingBalance.PayableDays+($path.PayableEnd-$openingBalance.PayableDays)*$blend+$settings.PayableDaysEdge*$blend
        if ($period -eq 3) { $inventoryDays += 1d; $payableDays -= 0.6d }
        if ($period -eq 4) { $inventoryDays -= 0.3d }
        $inventory = $cogs*$inventoryDays/365d
        $payables = $cogs*$payableDays/365d
        $minCash = $settings.OperatingCash*$merch/$opening.PriorTtmNetSales
        $cards = $openingBalance.Cards*$merch/$opening.PriorTtmNetSales
        $arAndOther = ($opening.Receivables+$opening.OtherCurrentAsset)*$merch/$opening.PriorTtmNetSales
        $employment = $opening.Salary*(Sum-Decimal ($costs | ForEach-Object {$_.Labor}))/$openingLabor
        $rewards = $opening.Rewards*$merch/$opening.PriorTtmNetSales
        $deferred = $opening.FeesDeferred*$fees/5.990d
        $otherCurrentLiab = $openingBalance.OtherCurrentLiab*$merch/$opening.PriorTtmNetSales
        $nwc = $minCash+$cards+$arAndOther+$inventory-$payables-$employment-$rewards-$deferred-$otherCurrentLiab
        $rouAsset = $opening.OperatingRou*$sites/(Sum-Decimal $valuationSites)
        $rouLiab = $rouAsset-($opening.OperatingRou-$openingBalance.OperatingLease)
        $otherLongAsset = ($openingBalance.OtherLongAssets-$settings.UnavailableCash)*$sales/$opening.PriorTtmRevenue+$settings.UnavailableCash
        $otherLongLiab = $openingBalance.OtherLongLiab*$sales/$opening.PriorTtmRevenue
        $longNet = $rouAsset+$otherLongAsset-$rouLiab-$otherLongLiab
        $ebit = $sales-$cogs-$sga

        if ($freezeRatios -and $period -gt 7) {
            $preFade = $rows[6]
            $cashCapex = $sales*$preFade.CashCapex/$preFade.Revenue
            $capex = $sales*$preFade.Capex/$preFade.Revenue
            $financeLeaseAdds = $capex-$cashCapex
            $da = $sales*$preFade.Da/$preFade.Revenue
            $targetNwc = $sales*$preFade.Nwc/$preFade.Revenue
            $payables += $nwc-$targetNwc
            $nwc = $targetNwc
            $ebit = $sales*$preFade.Ebit/$preFade.Revenue
            $sga = $sales-$cogs-$ebit
        }

        $wcInvestment = $nwc-$prior.Nwc
        $otherInvestment = $longNet-$prior.LongNet
        $netInvestment = $capex-$da+$wcInvestment+$otherInvestment
        $interest = $prior.Debt*$settings.DebtRate
        # Near-term existing coupon plus partial refi in FY27, followed by ordinary renewals.
        if ($period -eq 1) { $interest = $prior.Debt*(0.0205d+0.40d*$settings.DebtRate) }
        $tax = ($ebit-$interest)*$settings.Tax
        $ni = $ebit-$interest-$tax
        $netBorrowing = $weightDebt*$netInvestment
        $owner = $ni-$netInvestment+$netBorrowing
        Assert-Close $owner ($ni+$da-$capex-$wcInvestment-$otherInvestment+$netBorrowing) 0.000001d 'Owner cash identity'
        $ppe = $prior.Ppe+$capex-$da
        $debt = $prior.Debt+$netBorrowing
        $capital = $nwc+$ppe+$longNet
        $equity = $prior.Equity+$ni-$owner
        $assets = $minCash+$cards+$arAndOther+$inventory+$ppe+$rouAsset+$otherLongAsset
        $liab = $payables+$employment+$rewards+$deferred+$otherCurrentLiab+$rouLiab+$otherLongLiab+$debt
        Assert-Close $capital ($debt+$equity) 0.000001d "$id period $period invested capital"
        Assert-Close $assets ($liab+$equity) 0.000001d "$id period $period balance sheet"
        $factor *= (1d+$rate)
        $presentValue = $owner/$factor
        $pv += $presentValue
        $growth = $sales/$prior.Revenue-1d
        if ($period -eq 1) { $growth = 0d }
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Sites=$sites; Added=$adds; Core=(Sum-Decimal ($costs | ForEach-Object {$_.Core}))
            Gas=(Sum-Decimal ($costs | ForEach-Object {$_.Gas})); Fees=$fees; Partner=(Sum-Decimal ($costs | ForEach-Object {$_.Partner}))
            Members=(Sum-Decimal ($costs | ForEach-Object {$_.Members}))
            Revenue=$sales; Growth=$growth; Cogs=$cogs; Sga=$sga; Sbc=$sbc; Ebit=$ebit
            Margin=($ebit/$sales); Interest=$interest; Pbt=($ebit-$interest); Tax=$tax; NI=$ni
            Da=$da; SiteCapex=$siteCapex; MaintCapex=$maintCapex; SystemCapex=$systemCapex
            CashCapex=$cashCapex; FinanceLeaseAdds=$financeLeaseAdds; Capex=$capex
            WcInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; Owner=$owner; PresentValue=$presentValue
            MinCash=$minCash; Cards=$cards; Receivables=$arAndOther; Inventory=$inventory
            Ppe=$ppe; OperatingRou=$rouAsset; OtherLongAssets=$otherLongAsset; Assets=$assets
            Payables=$payables; SalaryAccrual=$employment; Rewards=$rewards; DeferredFees=$deferred
            OtherCurrentLiab=$otherCurrentLiab; OperatingLease=$rouLiab; OtherLongLiab=$otherLongLiab
            Debt=$debt; Liab=$liab; Equity=$equity; Nwc=$nwc; LongNet=$longNet; Invested=$capital
            US=$costs[0].Revenue; CA=$costs[1].Revenue; OtherInt=$costs[2].Revenue
            Segments=$costs
        })
        $prior=@{Nwc=$nwc; Ppe=$ppe; Debt=$debt; LongNet=$longNet; Equity=$equity; Revenue=$sales}
    }
    $last = $rows[9]
    $growthRate = $settings.G
    $terminalR = $settings.TerminalR
    if ($id -eq 'C') { $terminalR = $rate }
    if ($rate -le $growthRate -or $terminalR -lt $rate) { throw 'Inconsistent terminal rates' }
    $terminalEbit = $last.Ebit*(1d+$growthRate)
    $terminalNopat = $terminalEbit*(1d-$settings.Tax)
    $terminalInterest = $last.Debt*$settings.DebtRate
    $terminalNi = ($terminalEbit-$terminalInterest)*(1d-$settings.Tax)
    $terminalNetInvestment = $growthRate/$terminalR*$terminalNopat
    $terminalDa = $last.Da*(1d+$growthRate)
    $terminalWc = $last.Nwc*$growthRate
    $terminalOther = ($last.LongNet-$settings.UnavailableCash)*$growthRate
    $terminalCapex = $terminalNetInvestment+$terminalDa-$terminalWc-$terminalOther
    Assert-Close ($terminalCapex-$terminalDa+$terminalWc+$terminalOther) $terminalNetInvestment 0.000001d "$id terminal capital"
    $terminalBorrowing = $weightDebt*$terminalNetInvestment
    $terminalOwner = $terminalNi-$terminalNetInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($rate-$growthRate)
    $terminalPv = $terminalValue/$factor
    $equityValue = $pv+$terminalPv+$openingBalance.Excess
    [pscustomobject]@{
        ID=$id; Label=$path.Label; Probability=$probability[$id]; Rate=$rate; Rows=$rows
        Revenue5=$rows[4].Revenue; Revenue10=$last.Revenue; Growth10=$last.Growth; Margin10=$last.Margin
        R=$terminalR; ReinvestmentShare=($growthRate/$terminalR); TerminalRevenue=($last.Revenue*(1d+$growthRate))
        TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNi=$terminalNi
        TerminalInvestment=$terminalNetInvestment; TerminalDa=$terminalDa; TerminalWc=$terminalWc
        TerminalOther=$terminalOther; TerminalCapex=$terminalCapex; TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner
        TerminalValue=$terminalValue; TerminalPv=$terminalPv; ExplicitPv=$pv; Excess=$openingBalance.Excess
        EquityValue=$equityValue; Unfloored=($equityValue*1000d/$dilutedShares)
        PerShare=([Math]::Max(0d,$equityValue)*1000d/$dilutedShares)
        Phase=$starting; Opening=$openingBalance
    }
}

function Get-Liquidation($settings,[decimal]$rate) {
    $b = Get-Balance $settings
    $recoveryCash = ($b.Cash-$b.Cards)*$liquidation.Cash+$b.Cards*$liquidation.Cards
    $recoveryCurrent = $opening.Receivables*$liquidation.Receivables+$opening.Inventory*$liquidation.Inventory
    $recoveryNoncurrent = $b.Ppe*$liquidation.Ppe+($opening.OtherCurrentAsset+$opening.OtherLongAsset-$opening.FinanceLeaseAsset)*$liquidation.OtherAssets
    $liab = $opening.ReportedLiabilities-$opening.SpecialDividend+$liquidation.WindDownAndClaims
    $net = $recoveryCash+$recoveryCurrent+$recoveryNoncurrent-$liab
    $pv = $net/(Get-Factor $rate $liquidation.Year)
    [pscustomobject]@{
        ID='D'; Label='Liquidity Failure'; Probability=$probability.D; Rate=$rate
        RecoveryCash=$recoveryCash; RecoveryCurrent=$recoveryCurrent; RecoveryNoncurrent=$recoveryNoncurrent
        RecoveryLiabilities=$liab; RawResidual=$net; EquityValue=$pv
        Unfloored=($pv*1000d/$dilutedShares); PerShare=([Math]::Max(0d,$pv)*1000d/$dilutedShares)
    }
}

function Get-Portfolio($settings,[decimal]$rate,[bool]$noNewDebt,[bool]$freezeRatios) {
    $valuations = @(
        foreach ($id in @('A','B','C')) { Get-Outcome $settings $id $rate $noNewDebt $freezeRatios }
        Get-Liquidation $settings $rate
    )
    $weighted = Sum-Decimal ($valuations | ForEach-Object {$_.Probability*$_.PerShare})
    @{ Valuations=$valuations; Weighted=$weighted }
}

function Write-ModelSchedules($portfolio) {
    foreach ($outcome in $portfolio.Valuations) {
        if ($outcome.ID -eq 'D') { continue }
        $csv = Join-Path $PSScriptRoot ('02-model-schedule-'+$outcome.ID+'.csv')
        $outcome.Rows | Select-Object -Property * -ExcludeProperty Segments | Export-Csv -LiteralPath $csv -NoTypeInformation
        $segmentCsv = Join-Path $PSScriptRoot ('02-model-segments-'+$outcome.ID+'.csv')
        $detail = foreach ($row in $outcome.Rows) {
            foreach ($segment in $row.Segments) {
                $segment | Select-Object @{Name='Period';Expression={$row.Period}},*
            }
        }
        $detail | Export-Csv -LiteralPath $segmentCsv -NoTypeInformation
    }
}

$settings = $initial.Clone()
if ($Mode -in @('Final','FinalScreen')) {
    foreach ($key in $finalChanges.Keys) { $settings[$key]=$finalChanges[$key] }
}
if ($OverrideKey) {
    if (!$settings.Contains($OverrideKey)) { throw "Unknown assumption $OverrideKey" }
    $settings[$OverrideKey]=$OverrideValue
}
$r = $treasury+$erp
$portfolio = Get-Portfolio $settings $r $false $false

if ($Mode -in @('Screen','FinalScreen')) {
    $results = foreach ($key in $ranges.Keys) {
        $lowSettings = $settings.Clone()
        $highSettings = $settings.Clone()
        $lowSettings[$key] = $ranges[$key][0]
        $highSettings[$key] = $ranges[$key][1]
        $low = (Get-Portfolio $lowSettings $r $false $false).Weighted
        $high = (Get-Portfolio $highSettings $r $false $false).Weighted
        [pscustomobject]@{
            Assumption=$key; Initial=$settings[$key]; Low=$ranges[$key][0]; High=$ranges[$key][1]
            LowValue=$low; HighValue=$high; Swing=[Math]::Abs($high-$low)
        }
    }
    $ranked = $results | Sort-Object Swing -Descending
    $ranked | Format-Table -AutoSize | Out-String -Width 180
    if ($WriteSchedules) {
        $screenName = '02-model-assumption-screen.csv'
        if ($Mode -eq 'FinalScreen') { $screenName = '02-model-assumption-final-screen.csv' }
        $ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot $screenName) -NoTypeInformation
    }
}
else {
    $openingBalance = Get-Balance $settings
    'r={0:P4}  g={1:P2}  shares={2:N3}m  cash={3:N3}  excess={4:N3}  opening debt={5:N3}  invested capital={6:N3}  L={7:P4}' -f
        $r,$settings.G,$dilutedShares,$openingBalance.Cash,$openingBalance.Excess,$openingBalance.Debt,$openingBalance.Invested,$openingBalance.Leverage
    $portfolio.Valuations | Select-Object ID,Probability,Revenue5,Revenue10,Growth10,Margin10,ExplicitPv,TerminalPv,Excess,EquityValue,Unfloored,PerShare |
        Format-Table -AutoSize | Out-String -Width 220
    'Weighted value: {0:N4}' -f $portfolio.Weighted
    $minus = Get-Portfolio $settings ($r-0.01d) $false $false
    $plus = Get-Portfolio $settings ($r+0.01d) $false $false
    $noDebt = Get-Portfolio $settings $r $true $false
    $noFade = Get-Portfolio $settings $r $false $true
    $sensitivity = for ($i=0; $i -lt 4; $i++) {
        [pscustomobject]@{
            ID=$portfolio.Valuations[$i].ID; Base=$portfolio.Valuations[$i].PerShare
            Minus100=$minus.Valuations[$i].PerShare; Plus100=$plus.Valuations[$i].PerShare
            NoBorrow=$noDebt.Valuations[$i].PerShare; NoFade=$noFade.Valuations[$i].PerShare
        }
    }
    $sensitivity | Format-Table -AutoSize | Out-String -Width 160
    'Weighted sensitivities: {0:N4} / {1:N4} / {2:N4} / {3:N4}' -f $minus.Weighted,$plus.Weighted,$noDebt.Weighted,$noFade.Weighted
    $portfolio.Valuations | Select-Object ID,R,ReinvestmentShare,TerminalRevenue,TerminalEbit,TerminalNopat,TerminalInterest,TerminalNi,
        TerminalInvestment,TerminalBorrowing,TerminalOwner,TerminalValue,RecoveryCash,RecoveryCurrent,RecoveryNoncurrent,RecoveryLiabilities,RawResidual |
        Format-Table -AutoSize | Out-String -Width 400
    foreach ($v in $portfolio.Valuations) {
        if ($v.ID -eq 'D') { continue }
        'Phase {0}: FY27 {1:N3}, rest 2027 {2:N3}, early 2028 {3:N3}, capex {4:N3}/{5:N3}, days {6}/{7}' -f $v.ID,$v.Phase.FY27,
            (Sum-Decimal ($v.Phase.Segments | ForEach-Object {$_.Rest27})),
            (Sum-Decimal ($v.Phase.Segments | ForEach-Object {$_.Early28})),
            $v.Phase.RestCapex,$v.Phase.EarlyCapex,$v.Phase.DaysRest,$v.Phase.DaysEarly
    }
    'Latest Q1 reported capex and D&A, excluded from forward periods: {0:N3} / {1:N3}' -f $actualQ1Capex,$actualQ1Da
    if ($WriteSchedules) {
        Write-ModelSchedules $portfolio
        $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
        $portfolio.Valuations | Select-Object ID,Label,Probability,Revenue5,Revenue10,Growth10,Margin10,Rate,R,ReinvestmentShare,
            ExplicitPv,TerminalPv,Excess,EquityValue,Unfloored,PerShare,TerminalRevenue,TerminalEbit,TerminalNopat,TerminalInterest,TerminalNi,
            TerminalInvestment,TerminalDa,TerminalWc,TerminalOther,TerminalCapex,TerminalBorrowing,TerminalOwner,TerminalValue,RecoveryCash,RecoveryCurrent,RecoveryNoncurrent,RecoveryLiabilities,RawResidual |
            Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation
    }
}
