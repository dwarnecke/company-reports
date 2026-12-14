param(
    [ValidateSet('Base','Ranges','Case')][string]$Run = 'Base',
    [string]$Assumption = '',
    [decimal]$Value = 0,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Limit-Lower([decimal]$Number, [decimal]$Floor) {
    if ($Number -lt $Floor) { return $Floor }
    $Number
}

function Limit-Upper([decimal]$Number, [decimal]$Ceiling) {
    if ($Number -gt $Ceiling) { return $Ceiling }
    $Number
}

function Copy-Balance($Balance) {
    $copy = [ordered]@{}
    foreach ($name in $Balance.Keys) { $copy[$name] = $Balance[$name] }
    $copy
}

function Get-Balance($B) {
    $currentAssets = $B.Receivables + $B.Inventory + $B.Prepaids
    $currentLiabilities = $B.Payables + $B.Accruals + $B.CurrentDef
    $otherAssets = $B.ROU + $B.LongAssets
    $otherLiabilities = $B.LeaseLiability + $B.LongDef + $B.Warranty + $B.OtherLongLiab + $B.MatchedDebt
    $assets = $B.Cash + $currentAssets + $B.PPE + $otherAssets
    $operatingLiabilities = $currentLiabilities + $otherLiabilities
    $check = $assets - ($operatingLiabilities + $B.Debt + $B.Equity + $B.NCI)
    [pscustomobject]@{
        Assets=$assets; OperatingLiabilities=$operatingLiabilities; NWC=($currentAssets-$currentLiabilities);
        OtherNet=($B.Cash+$otherAssets-$otherLiabilities); Check=$check
    }
}

function Assert-Zero([decimal]$Number,[string]$Location) {
    if ([math]::Abs([decimal]$Number) -gt [decimal]'0.0000001') { throw "Failed reconciliation ($Location): $Number" }
}

function Interpolate([decimal]$Left,[decimal]$Right,[decimal]$Part) {
    $Left + ($Right-$Left)*$Part
}

function Get-Order([string]$Id,[int]$Year) {
    $anchors = $driverRows[$Id]
    $left = $anchors[0]
    $right = $anchors[-1]
    foreach ($anchor in $anchors) {
        if ([int]$anchor.Year -le $Year) { $left = $anchor }
        if ([int]$anchor.Year -ge $Year) { $right = $anchor; break }
    }
    $span = [int]$right.Year-[int]$left.Year
    $weight = [decimal]0
    if ($span -gt 0) { $weight = [decimal]($Year-[int]$left.Year)/$span }
    $d = [ordered]@{}
    foreach ($key in $forecastQ4.Keys) {
        $d[$key] = Interpolate ([decimal]$left.$key) ([decimal]$right.$key) $weight
    }
    # Interpolate the undisturbed vehicle trend through the shocked year-five anchor.
    if ($Year -ge 2 -and $Year -le 7) {
        $deliveryFactors = @{1=[decimal]1; 5=[decimal]'.90909090909090909091'; 8=[decimal]1}
        $priceFactors = @{1=[decimal]1; 5=[decimal]'.99'; 8=[decimal]1}
        $pLeft = [int]$left.Year
        $pRight = [int]$right.Year
        $unshockedUnits = Interpolate ([decimal]$left.Units/$deliveryFactors[$pLeft]) ([decimal]$right.Units/$deliveryFactors[$pRight]) $weight
        $unshockedPrice = Interpolate ([decimal]$left.ASP/$priceFactors[$pLeft]) ([decimal]$right.ASP/$priceFactors[$pRight]) $weight
        $shock = [decimal]0
        $priceShock = [decimal]0
        if ($Year -lt $cycleRevenue.Count) { $shock = [decimal]$cycleRevenue[$Year]; $priceShock = [decimal]$cyclePrice[$Year] }
        $d.Units = $unshockedUnits*(1-$shock)/(1-$priceShock)
        $d.ASP = $unshockedPrice*(1-$priceShock)
        # Twenty percent of normalized unit production cost is fixed over the short cycle.
        $d.AutoCost *= 1+[decimal]'.20'*($unshockedUnits/$d.Units-1)
    }
    $d
}

function Get-Value($Map,[string]$Key,[decimal]$Default) {
    if ($Map.ContainsKey($Key)) { return [decimal]$Map[$Key] }
    $Default
}

function Get-DriverIncome($D,[decimal]$Parc,[decimal]$ServiceBenchmark,[decimal]$Credits,[decimal]$MatchedOpening,[int]$Year,$Changes) {
    $ramp = Limit-Upper ((Limit-Lower ([decimal]($Year-1)) 0)/6) 1
    $D.AutoCost -= (Get-Value $Changes 'AutoSpread' 0)*$ramp
    $D.Units *= Interpolate 1 (Get-Value $Changes 'AutoUnits' 1) $ramp
    $D.GWh *= Interpolate 1 (Get-Value $Changes 'StorageVolume' 1) $ramp
    $D.EnergyCost -= (Get-Value $Changes 'StorageSpread' 0)*$ramp
    $D.Fleet *= Interpolate 1 (Get-Value $Changes 'TaxiFleet' 1) $ramp
    if ($D.Fleet -gt 0) { $D.TaxiCost += (Get-Value $Changes 'TaxiCost' $matureTaxiCostRevision)*$ramp }
    $D.Bots *= Interpolate 1 (Get-Value $Changes 'BotShipments' 1) $ramp
    $D.BotCost += (Get-Value $Changes 'BotCost' 0)*$ramp
    $D.ServiceCost += (Get-Value $Changes 'ServiceCost' 0)*$ramp
    $D.RD *= Interpolate 1 (Get-Value $Changes 'Overhead' 1) $ramp
    $D.SGA *= Interpolate 1 (Get-Value $Changes 'Overhead' 1) $ramp
    if ($Year -gt 0) { $D.CEO *= Get-Value $Changes 'CEOAward' 1 }
    $usedPrice = [decimal]25
    $averageRepair = [decimal]'0.45'
    $chargePrice = [decimal]'0.29'
    $insurancePremium = [decimal]'1.38'
    # These are observed-market proxies; Tesla does not disclose the service sub-stream revenue split.
    $usedUnits = $Parc * ($D.Services/$ServiceBenchmark)*[decimal]'.43'/$usedPrice
    $serviceJobs = $Parc * ($D.Services/$ServiceBenchmark)*[decimal]'.36'/$averageRepair
    $chargingTWh = $Parc * ($D.Services/$ServiceBenchmark)*[decimal]'.12'/$chargePrice
    $policies = $Parc * ($D.Services/$ServiceBenchmark)*[decimal]'.09'/$insurancePremium
    $rev = [ordered]@{
        Auto=($D.Units*$D.ASP+$Credits); FSD=($D.FsdUnits*$D.FsdYield);
        Services=($usedUnits*$usedPrice+$serviceJobs*$averageRepair+$chargingTWh*$chargePrice+$policies*$insurancePremium);
        Energy=($D.GWh*$D.EnergyPrice/1000+$D.EnergyOther);
        Taxi=($D.Fleet*$D.Miles*$D.Fare); Robot=($D.Bots*$D.BotPrice+$D.BotService)
    }
    $cost = [ordered]@{
        Auto=($D.Units*$D.AutoCost+$MatchedOpening*[decimal]'.041'); FSD=($rev.FSD*[decimal]'.28');
        Services=($rev.Services*$D.ServiceCost);
        Energy=($D.GWh*$D.EnergyCost/1000+$D.EnergyOther*[decimal]'.73'+$MatchedOpening*[decimal]'.011');
        Taxi=($D.Fleet*$D.Miles*$D.TaxiCost); Robot=($D.Bots*$D.BotCost+$D.BotService*[decimal]'.58')
    }
    $sales = [decimal]0
    $costs = [decimal]0
    foreach ($s in $seg) { $sales += $rev[$s]; $costs += $cost[$s] }
    $sbcRate = Interpolate $ordinarySbcEarly $ordinarySbcLate (Limit-Upper ((Limit-Lower ([decimal]($Year-1)) 0)/9) 1)
    $ordinarySbc = $sbcRate*$sales
    $reportedCogs = $costs+$grossSbcShare*$ordinarySbc
    [pscustomobject]@{
        Revenue=$sales; Segments=$rev; SegmentCost=$cost; Cogs=$reportedCogs; RD=$D.RD; SGA=$D.SGA;
        SBC=($ordinarySbc+$D.CEO); CEO=$D.CEO; EBIT=($sales-$costs-$D.RD-$D.SGA-$ordinarySbc-$D.CEO);
        Used=$usedUnits; ServiceJobs=$serviceJobs; ChargingTWh=$chargingTWh; Policies=$policies; Drivers=$D
    }
}

function Get-Tax([decimal]$EBT,[decimal]$Revenue,[decimal]$CEO,[decimal]$Credit,[decimal]$TaxRate) {
    # Other profitable jurisdictions still remit tax during a consolidated trough.
    Limit-Lower (($EBT+$CEO)*$TaxRate-$Credit) ($Revenue*[decimal]'.002')
}

function Get-EarlyBalance([decimal]$Elapsed,[decimal]$CommonIncome) {
    $b = Copy-Balance $sep
    $before = $q4OpNWCInvestment*$Elapsed
    $b.Inventory += $before
    $b.PPE += ($q4Capex-$q4DA)*$Elapsed
    $b.LongAssets += $q4Other*$Elapsed
    $flow = $CommonIncome*$Elapsed+($q4DA-$q4Capex-$q4OpNWCInvestment-$q4Other)*$Elapsed
    $b.Equity += $CommonIncome*$Elapsed-$flow
    # Bridge actual liquid balances before valuation. The owner forecast still charges SBC.
    $noncashSbc=$qIncome.SBC*$Elapsed
    $netTreasuryInterest=$q4ExcessInterest*(1-$normalTax)*$Elapsed
    [pscustomobject]@{Balance=$b; CashMovement=($flow+$noncashSbc+$netTreasuryInterest); Owner=$flow}
}

function Get-Investment([string]$Id,[int]$Year,$B,$I,$Last,$HoldRatios,$Changes,[decimal]$TaxRate) {
    $d=$I.Drivers
    $next=Copy-Balance $B
    $current=Get-Balance $B
    $baseSales=$I.Revenue
    $baseCogs=$I.Cogs
    $opRatio = Limit-Upper ([decimal]$Year/6) 1
    $cycleExtra = [decimal]0
    if ($Year -eq 2) { $cycleExtra = [decimal]'.009' }
    if ($Year -eq 3) { $cycleExtra = [decimal]'.022' }
    if ($Year -eq 4) { $cycleExtra = [decimal]'.010' }
    $next.Receivables = $baseSales*([decimal]'.044'+$cycleExtra*[decimal]'.60')
    $next.Inventory = $baseCogs*([decimal]'.160'+$cycleExtra)+$d.GWh*[decimal]'.004'+$d.Bots*[decimal]'.35'
    $next.Prepaids = $baseSales*(Interpolate ([decimal]'.059') ([decimal]'.045') $opRatio)
    $next.Payables = $baseCogs*([decimal]'.191'-$cycleExtra*[decimal]'.44')
    $next.Accruals = $baseSales*((Interpolate ([decimal]'.151') ([decimal]'.131') $opRatio)-(Get-Value $Changes 'WorkingCapital' 0)*$opRatio)
    $next.CurrentDef = $baseSales*[decimal]'.040'+$I.Segments.FSD*[decimal]'.17'+$I.Segments.Energy*[decimal]'.036'
    $next.Cash = Limit-Lower ($baseSales*$longOperatingCashRatio) (Get-Value $Changes 'OperatingCash' $minimumCash)
    $next.ROU = $baseSales*[decimal]'.063'+$I.Segments.Taxi*[decimal]'.029'
    $next.LeaseLiability = $next.ROU*[decimal]'1.055'
    $next.LongAssets = $baseSales*[decimal]'.085'+$I.Segments.Taxi*[decimal]'.020'+$I.Segments.Robot*[decimal]'.023'
    $next.LongDef = $baseSales*[decimal]'.035'+$I.Segments.FSD*[decimal]'.14'
    $next.Warranty = ($I.Segments.Auto+$I.Segments.Energy)*[decimal]'.078'+$I.Segments.Robot*[decimal]'.044'
    $next.OtherLongLiab = $baseSales*[decimal]'.014'
    $next.MatchedDebt = $I.Segments.Auto*[decimal]'.036'+$I.Segments.Energy*[decimal]'.050'
    if ($null -ne $HoldRatios) {
        $next.Accruals += (Get-Balance $next).NWC-$HoldRatios.NWCRatio*$baseSales
    }
    $ending=Get-Balance $next
    $wc=$ending.NWC-$current.NWC
    $other=$ending.OtherNet-$current.OtherNet
    $fleetStart = [decimal]$Last.Fleet
    $fleetDA=$B.FleetPPE/[decimal]'4.8'
    $robotDA=$B.RobotPPE/[decimal]'7.5'
    $coreDA=($B.PPE-$B.FleetPPE-$B.RobotPPE)*(Get-Value $Changes 'Depreciation' $physicalDArate)
    $da=$coreDA+$fleetDA+$robotDA
    $taxiUnitCapital = Interpolate 27 19 (Limit-Upper ([decimal]$Year/13) 1)
    $fleetExpansion=(Limit-Lower ($d.Fleet-$fleetStart) 0)*$taxiUnitCapital
    $botExpansion=(Limit-Lower ($d.Bots-[decimal]$Last.Bots) 0)*[decimal]'3.7'
    $normalPlant = $coreDA*[decimal]'.78'+$I.Segments.Services*[decimal]'.041'
    $autoExpansion = (Limit-Lower ($d.Units-[decimal]$Last.Units) 0)*[decimal]'4.8'
    $energyExpansion = (Limit-Lower ($d.GWh-[decimal]$Last.GWh) 0)*[decimal]'.043'
    $spendMultiple = Get-Value $Changes 'Capex' 1
    $fleetCapex=$fleetStart/[decimal]'5.3'*$taxiUnitCapital+$fleetExpansion*$spendMultiple
    $robotCapex=$robotDA+$botExpansion*$spendMultiple
    $rawCapex=$normalPlant+($autoExpansion+$energyExpansion+$d.Compute)*$spendMultiple+$fleetCapex+$robotCapex
    $capex=$rawCapex
    if ($Year -gt $fadeFrom[$Id]) {
        $fadeWeight=[decimal]($Year-$fadeFrom[$Id])/($endPeriod[$Id]-$fadeFrom[$Id])
        $recurringDelta = ($ending.NWC+$ending.OtherNet)*$terminalGrowth
        $terminalReplacement=$da+($terminalGrowth/$baseRate)*(Limit-Lower ($I.EBIT*(1-$TaxRate)) 0)-$recurringDelta
        $capex=Limit-Lower (Interpolate $rawCapex $terminalReplacement $fadeWeight) ($fleetCapex+$robotCapex+$coreDA*[decimal]'.72')
    }
    if ($null -ne $HoldRatios) {
        $da=$HoldRatios.DARatio*$baseSales
        $capex=$HoldRatios.CapexRatio*$baseSales
    }
    $next.FleetPPE=Limit-Lower ($B.FleetPPE+$fleetCapex-$fleetDA) 0
    $next.RobotPPE=Limit-Lower ($B.RobotPPE+$robotCapex-$robotDA) 0
    $next.PPE=$B.PPE+$capex-$da
    if ($next.FleetPPE+$next.RobotPPE -gt $next.PPE) {
        throw "Fleet and robot book exceeds fixed capital at $Id period $Year"
    }
    [pscustomobject]@{Balance=$next; WC=$wc; Other=$other; DA=$da; Capex=$capex; VehicleCapex=$autoExpansion; EnergyCapex=$energyExpansion; FleetCapex=$fleetCapex; RobotCapex=$robotCapex; RawCapex=$rawCapex}
}

function Invoke-Path([string]$Id,[decimal]$Rate,$Changes,[bool]$NoNewBorrowing,[bool]$Hold,[decimal]$Excess,$Early,$Q4) {
    $g=Get-Value $Changes 'Growth' $terminalGrowth
    $taxRate=Get-Value $Changes 'Tax' $normalTax
    $steadyInterest=Get-Value $Changes 'RefiCost' $refiRate
    $l=$leverage
    if ($NoNewBorrowing) { $l=0 }
    if ($Id -eq 'F') {
        $distressYears=4
        $f=[decimal]1
        for ($k=1;$k -le $distressYears;$k++) { $f*=1+$Rate }
        $recoverable=[decimal]0
        $seniorClaims=[decimal]0
        foreach ($item in $recovery.Keys) {
            if ($item -in @('FundedDebtAndLeases','TradeWarrantyTaxAndCustomerClaims','AdministrationAndWindDown')) { $seniorClaims+=$recovery[$item] }
            else { $recoverable+=$recovery[$item] }
        }
        $raw=($recoverable-$seniorClaims)/$f/$shares
        return [pscustomobject]@{ID=$Id; Value=(Limit-Lower $raw 0); Raw=$raw; RecoveryAssets=$recoverable; RecoveryClaims=$seniorClaims; RecoveryYear=$distressYears; Rows=@()}
    }
    $balance=Copy-Balance $Early.Balance
    $last=@{Units=[decimal]'1.78'; GWh=[decimal]'51.5'; Fleet=[decimal]'0.002'; Bots=[decimal]0}
    $parc=[decimal]'9.00'
    $pv=[decimal]0
    $factor=[decimal]1
    $rows=[System.Collections.Generic.List[object]]::new()
    $frozen=$null
    $first=$nextYearDays/365
    $stub=($q4Days-$q4Elapsed)/$q4Days
    $dates=@{}
    for ($p=1;$p -le $endPeriod[$Id];$p++) {
        $d=Get-Order $Id $p
        $credits=@([decimal]0,[decimal]'.65',[decimal]'.47',[decimal]'.34',[decimal]'.23',[decimal]'.14',[decimal]'.08',[decimal]'.04')
        $creditRevenue=[decimal]0
        if ($p -lt $credits.Count) { $creditRevenue=$credits[$p] }
        $previousParc=$parc
        $parc=$parc*[decimal]'.953'+$d.Units*(Interpolate 1 (Get-Value $Changes 'AutoUnits' 1) (Limit-Upper ([decimal]($p-1)/6) 1))
        $avgParc=($previousParc+$parc)/2
        $referenceParc=Interpolate ([decimal]'9.8') ([decimal]'20.0') (Limit-Upper ([decimal]($p-1)/9) 1)
        if ($p -gt 10) { $referenceParc=20+([decimal]($p-10)*[decimal]'.95') }
        if ($Id -eq 'E') { $referenceParc=Interpolate ([decimal]'9.7') ([decimal]'15.4') (Limit-Upper ([decimal]($p-1)/9) 1) }
        $i=Get-DriverIncome $d $avgParc $referenceParc $creditRevenue $balance.MatchedDebt $p $Changes
        if ($p -eq 1) {
            foreach ($s in $seg) {
                $i.Segments[$s]=$i.Segments[$s]*$first+$Q4.Income.Segments[$s]*$stub
                $i.SegmentCost[$s]=$i.SegmentCost[$s]*$first+$Q4.Income.SegmentCost[$s]*$stub
            }
            foreach ($line in @('Revenue','Cogs','RD','SGA','SBC','CEO','EBIT')) { $i.$line=$i.$line*$first+$Q4.Income.$line*$stub }
            $creditRevenue=$creditRevenue*$first+$q4Credits*$stub
        }
        $coreRestructure=[decimal]0
        $writeDown=[decimal]0
        if ($p -le 4 -and $Id -eq 'E') { $coreRestructure=@([decimal]0,[decimal]'.25',[decimal]'.55',[decimal]'.90',[decimal]'.50')[$p] }
        if ($Id -eq 'E' -and $p -lt $displacementWriteDowns.Count) { $writeDown=$displacementWriteDowns[$p] }
        $i.EBIT-=$coreRestructure
        if ($null -ne $frozen) { $i.EBIT=$i.Revenue*$frozen.Margin }
        $inv=Get-Investment $Id $p $balance $i $last $frozen $Changes $taxRate
        if ($p -eq 1) {
            $fy27Capex=$inv.Capex
            $inv.Capex=$inv.Capex*$first+$q4Capex*$stub
            $inv.DA=$inv.DA*$first+$q4DA*$stub
            $inv.Balance.PPE=$balance.PPE+$inv.Capex-$inv.DA
        }
        # Retire displaced production assets. Exclude the impairment from the cash tax base.
        $i.EBIT-=$writeDown
        $inv.DA+=$writeDown
        $inv.Balance.PPE-=$writeDown
        $intRate=$steadyInterest
        if ($p -eq 1) { $intRate=$refiStart }
        if ($p -eq 2) { $intRate=$refiMiddle }
        $interest=$balance.Debt*$intRate
        $taxCredit=[decimal]0
        if ($p -le $annualTaxCredit.Count) { $taxCredit=$annualTaxCredit[$p-1] }
        $tax=Get-Tax ($i.EBIT-$interest) $i.Revenue ($i.CEO+$writeDown) $taxCredit $taxRate
        $minority=$i.Revenue*[decimal]'.00053'
        $ni=$i.EBIT-$interest-$tax-$minority
        $netInv=$inv.Capex-$inv.DA+$inv.WC+$inv.Other
        $borrow=Limit-Lower ($l*$netInv) (-$balance.Debt)
        $ocf=$ni-$netInv+$borrow
        $inv.Balance.Debt=$balance.Debt+$borrow
        $inv.Balance.Equity=$balance.Equity+$ni-$ocf
        $b=Get-Balance $inv.Balance
        Assert-Zero $b.Check "$Id period $p"
        $factor*=1+$Rate
        $pv+=$ocf/$factor
        $row=[pscustomobject][ordered]@{
            ID=$Id; P=$p; Ends=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');
            Auto=$i.Segments.Auto; Credits=$creditRevenue; FSD=$i.Segments.FSD; Services=$i.Segments.Services; Energy=$i.Segments.Energy; Taxi=$i.Segments.Taxi; Robot=$i.Segments.Robot; Revenue=$i.Revenue;
            AutoCost=$i.SegmentCost.Auto; FSDCost=$i.SegmentCost.FSD; ServicesCost=$i.SegmentCost.Services; EnergyCost=$i.SegmentCost.Energy; TaxiCost=$i.SegmentCost.Taxi; RobotCost=$i.SegmentCost.Robot;
            COGS=$i.Cogs; CashRD=$i.RD; CashSGA=$i.SGA; SBC=$i.SBC; CEO=$i.CEO; Restructuring=$coreRestructure; Impairment=$writeDown; EBIT=$i.EBIT; Margin=$i.EBIT/$i.Revenue;
            Interest=$interest; Tax=$tax; NCIIncome=$minority; NetCommon=$ni; DA=$inv.DA; Capex=$inv.Capex; WCInvestment=$inv.WC; OtherReinvestment=$inv.Other; NetInvestment=$netInv; Borrow=$borrow; OwnerCF=$ocf; PV=($ocf/$factor);
            OperatingCash=$inv.Balance.Cash; AccountsReceivable=$inv.Balance.Receivables; Inventory=$inv.Balance.Inventory; Prepaids=$inv.Balance.Prepaids; PPENet=$inv.Balance.PPE;
            FleetPPE=$inv.Balance.FleetPPE; RoboticsPPE=$inv.Balance.RobotPPE; ROU=$inv.Balance.ROU; LongAssets=$inv.Balance.LongAssets; Assets=$b.Assets;
            AP=$inv.Balance.Payables; Accruals=$inv.Balance.Accruals; CurrentDeferred=$inv.Balance.CurrentDef; OpLeaseDebt=$inv.Balance.LeaseLiability; LongDeferred=$inv.Balance.LongDef; Warranty=$inv.Balance.Warranty;
            OtherLongLiabilities=$inv.Balance.OtherLongLiab; MatchedABS=$inv.Balance.MatchedDebt; OpLiabilities=$b.OperatingLiabilities; Debt=$inv.Balance.Debt; Equity=$inv.Balance.Equity; NCI=$inv.Balance.NCI; BalanceCheck=$b.Check;
            NWC=$b.NWC; OtherNet=$b.OtherNet; NWCRatio=($b.NWC/$i.Revenue); CapexRatio=($inv.Capex/$i.Revenue); DARatio=($inv.DA/$i.Revenue);
            VehicleUnits=$d.Units; AutoASP=$d.ASP; AutoUnitCost=$d.AutoCost; FsdEquivalents=$d.FsdUnits; FsdYield=$d.FsdYield; ServiceParc=$parc;
            StorageGWh=$d.GWh; EnergyPrice=$d.EnergyPrice; EnergyUnitCost=$d.EnergyCost; ActiveTaxi=$d.Fleet; PaidMilesPerTaxi=$d.Miles; Fare=$d.Fare; TaxiPerMileCost=$d.TaxiCost;
            RobotShipments=$d.Bots; BotPrice=$d.BotPrice; BotUnitCost=$d.BotCost; FleetInvestment=$inv.FleetCapex; RobotInvestment=$inv.RobotCapex;
            FY27Capex=$fy27Capex
        }
        $dates[$p]=$row
        $rows.Add($row)
        $last=$d
        $balance=$inv.Balance
        if ($Hold -and $p -eq $fadeFrom[$Id]) { $frozen=$row }
    }
    $end=$rows[$rows.Count-1]
    $prev=$rows[$rows.Count-2]
    $terminalSales=$end.Revenue*(1+$g)
    $terminalEBIT=$end.EBIT*(1+$g)
    $terminalNopat=$terminalEBIT*(1-$taxRate)
    $terminalInterest=$end.Debt*$steadyInterest
    $terminalTax=Get-Tax ($terminalEBIT-$terminalInterest) $terminalSales 0 0 $taxRate
    $terminalNI=$terminalEBIT-$terminalInterest-$terminalTax-$terminalSales*[decimal]'.00053'
    $R=$Rate
    $terminalInvestment=($g/$R)*$terminalNopat
    $terminalBorrow=$l*$terminalInvestment
    $terminalCF=$terminalNI-$terminalInvestment+$terminalBorrow
    $tv=$terminalCF/($Rate-$g)
    $pvTV=$tv/$factor
    $raw=($pv+$pvTV+$Excess)/$shares
    [pscustomobject]@{
        ID=$Id; Value=(Limit-Lower $raw 0); Raw=$raw; PV=$pv; TerminalPV=$pvTV; TV=$tv; Rows=$rows.ToArray(); LastGrowth=($end.Revenue/$prev.Revenue-1);
        R=$R; ReinvestmentShare=($g/$R); TerminalRevenue=$terminalSales; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNopat; TerminalNI=$terminalNI;
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; Excess=$Excess; H=$end.P
    }
}

function Invoke-Portfolio([decimal]$Rate,$Changes,[bool]$NoNewBorrowing,[bool]$Hold) {
    $available=$sepLiquidity+(Get-EarlyBalance ($q4Elapsed/$q4Days) $q4.CommonIncome).CashMovement
    $operatingReserve=Get-Value $Changes 'OperatingCash' $minimumCash
    $excess=$available-$operatingReserve-(Get-Value $Changes 'FXcash' $restrictedFXProxy)+$spaceX+$digitalAssets
    $pathEarly=[pscustomobject]@{Balance=(Copy-Balance $early.Balance)}
    $pathEarly.Balance.Cash+=$operatingReserve-$minimumCash
    $pathEarly.Balance.Equity+=$operatingReserve-$minimumCash
    $base=@{}
    $weighted=[decimal]0
    foreach ($id in $prob.Keys) {
        $v=Invoke-Path $id $Rate $Changes $NoNewBorrowing $Hold $excess $pathEarly $q4
        $base[$id]=$v
        $weighted+=$prob[$id]*$v.Value
    }
    [pscustomobject]@{Paths=$base; Weighted=$weighted; Excess=$excess; Liquidity=$available}
}

Assert-Zero ([decimal]121/([decimal]'1.10'*[decimal]'1.10')-100) 'decimal control'
$weight=[decimal]0
foreach ($entry in $prob.Values) { $weight+=$entry }
Assert-Zero ($weight-1) 'probabilities'
$opening=Get-Balance $sep
Assert-Zero $opening.Check 'September filed balance sheet'
Assert-Zero ($opening.Assets-($sepAssetTotal-$sepLiquidity-$spaceX-$digitalAssets-$deferredTaxAssets+$minimumCash)) 'opening assets versus filing'
Assert-Zero ($opening.OperatingLiabilities+$sep.Debt-$sepLiabilityTotal) 'opening liabilities versus filing'
$leverage=$sep.Debt/($opening.Assets-$opening.OperatingLiabilities)
$driverRows=@{}
foreach ($row in ($driverCsv | ConvertFrom-Csv)) { $driverRows[$row.ID]+= @($row) }
$qDriver=[ordered]@{}
foreach ($key in $forecastQ4.Keys) { $qDriver[$key]=[decimal]$forecastQ4[$key] }
$qIncome=Get-DriverIncome $qDriver ([decimal]'8.90') ([decimal]'8.90') $q4Credits ($sep.MatchedDebt/4) 0 @{}
$qInterest=$sep.Debt*$refiStart/4
$qTax=Get-Tax ($qIncome.EBIT-$qInterest) $qIncome.Revenue $qIncome.CEO ([decimal]'.075') $normalTax
$q4=[pscustomobject]@{Income=$qIncome; CommonIncome=($qIncome.EBIT-$qInterest-$qTax-[decimal]'.015'); Interest=$qInterest; Tax=$qTax; Capex=$q4Capex; DA=$q4DA}
$early=Get-EarlyBalance ($q4Elapsed/$q4Days) $q4.CommonIncome
Assert-Zero (Get-Balance $early.Balance).Check 'December 11 opening'

if ($Run -eq 'Ranges') {
    $rangeOutput=foreach ($item in $ranges) {
        $lo=Invoke-Portfolio $baseRate @{$item.Key=$item.Low} $false $false
        $hi=Invoke-Portfolio $baseRate @{$item.Key=$item.High} $false $false
        [pscustomobject]@{Assumption=$item.Key; Low=$item.Low; High=$item.High; Unit=$item.Unit; ValueAtLow=$lo.Weighted; ValueAtHigh=$hi.Weighted; Swing=[math]::Abs([decimal]($hi.Weighted-$lo.Weighted))}
    }
    $sorted=$rangeOutput | Sort-Object Swing -Descending
    if ($Export) { $sorted | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation }
    $sorted | Format-Table Assumption,Low,High,@{n='Weighted at low';e={'{0:N4}' -f $_.ValueAtLow}},@{n='Weighted at high';e={'{0:N4}' -f $_.ValueAtHigh}},@{n='Swing';e={'{0:N4}' -f $_.Swing}} -AutoSize
    return
}

$changes=@{}
if ($Run -eq 'Case') { $changes[$Assumption]=$Value }
$base=Invoke-Portfolio $baseRate $changes $false $false
$minus=Invoke-Portfolio ($baseRate-[decimal]'.01') $changes $false $false
$plus=Invoke-Portfolio ($baseRate+[decimal]'.01') $changes $false $false
$noNew=Invoke-Portfolio $baseRate $changes $true $false
$hold=Invoke-Portfolio $baseRate $changes $false $true

'r={0} g={1} shares={2}; L={3}; SEP operating assets={4}, liabilities={5}, capital={6}; Dec 11 projected liquidity={7:N4}, excess={8:N4}' -f $baseRate,$terminalGrowth,$shares,$leverage,$opening.Assets,$opening.OperatingLiabilities,($opening.Assets-$opening.OperatingLiabilities),$base.Liquidity,$base.Excess
'Q4 2026 revenue {0:N3}, EBIT {1:N3}, net common {2:N3}, D&A {3:N3}, capex {4:N3}; post-Sep cash movement to valuation date {5:N3}' -f $qIncome.Revenue,$qIncome.EBIT,$q4.CommonIncome,$q4DA,$q4Capex,$early.CashMovement
'Q4 component revenue: ' + (($seg | ForEach-Object { '{0} {1:N3}' -f $_, $qIncome.Segments[$_] }) -join ' | ')
$summary=foreach ($id in $prob.Keys) {
    $v=$base.Paths[$id]
    [pscustomobject][ordered]@{
        ID=$id; Probability=$prob[$id]; Horizon=$v.H; PVExplicit=$v.PV; PVTerminal=$v.TerminalPV; Excess=$v.Excess; Raw=$v.Raw; Value=$v.Value;
        Minus100=$minus.Paths[$id].Value; Plus100=$plus.Paths[$id].Value; NoNewDebt=$noNew.Paths[$id].Value; HoldRatios=$hold.Paths[$id].Value;
        LastGrowth=$v.LastGrowth; R=$v.R; ReinvestShare=$v.ReinvestmentShare; TerminalRevenue=$v.TerminalRevenue; TerminalEBIT=$v.TerminalEBIT; TerminalNOPAT=$v.TerminalNOPAT;
        TerminalNI=$v.TerminalNI; TerminalInvestment=$v.TerminalInvestment; TerminalBorrow=$v.TerminalBorrow; TerminalCF=$v.TerminalCF; TV=$v.TV;
        RecoveryAssets=$v.RecoveryAssets; RecoveryClaims=$v.RecoveryClaims; RecoveryYear=$v.RecoveryYear
    }
}
$summary | Format-Table ID,Probability,Horizon,@{n='PV of CF';e={'{0:N3}' -f $_.PVExplicit}},@{n='PV of TV';e={'{0:N3}' -f $_.PVTerminal}},@{n='Unfloored';e={'{0:N3}' -f $_.Raw}},@{n='Value';e={'{0:N3}' -f $_.Value}},@{n='-100 bp';e={'{0:N3}' -f $_.Minus100}},@{n='+100 bp';e={'{0:N3}' -f $_.Plus100}},@{n='No new debt';e={'{0:N3}' -f $_.NoNewDebt}},@{n='Hold ratios';e={'{0:N3}' -f $_.HoldRatios}} -AutoSize
'Weighted value {0:N6}; sensitivity weighted {1:N6} | {2:N6} | {3:N6} | {4:N6}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noNew.Weighted,$hold.Weighted
if ($Export) {
    if ($Run -ne 'Base') { throw 'Use Base -Export to refresh the saved valuation schedules.' }
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    foreach ($id in @('A','B','C','D','E')) {
        $base.Paths[$id].Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation
    }
}
