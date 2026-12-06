$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Original filing values, USD billions. Source locations are documented in 04-refute.
# Columns are FY25, 9M25, 9M26. Reported consolidated results retain recurring SBC.
$filing = [ordered]@{
    Sales=@(94.827,69.926,78.669); Gross=@(17.094,12.085,14.965)
    EBIT=@(4.355,2.946,2.057); Common=@(3.794,2.954,2.378)
    DA=@(6.148,4.505,5.061); Capex=@(8.527,6.134,13.014); SBC=@(2.825,1.871,3.346)
    RD=@(6.411,4.628,7.078); SGA=@(5.834,4.179,5.830)
    Receivable=@(-.261,-.306,-.188); Inventory=@(-.630,-.416,-1.976)
    LeaseFleet=@(-.025,.054,.300); Prepaids=@(-3.181,-2.280,-2.846)
    Payable=@(4.376,2.979,7.332); Deferred=@(.363,.825,1.746)
    Auto=@(69.526,51.833,57.310); Services=@(12.530,9.159,12.931)
    Energy=@(12.771,8.934,8.428); Credits=@(1.993,1.451,.639)
    Restruct=@(.494,.332,0); OtherInvestment=@(0,0,.007)
}
# An explicitly directional bridge from Q3 to the valuation date.
[decimal]$treasury = '.0493'
[decimal]$impliedPremium = '.0441'
[decimal]$discountRate = $treasury + $impliedPremium
[decimal]$units = (3952757946 - 423743904 + 301000000 - 286428773) / [decimal]1000000000
[decimal]$spaceHeldByTesla = '.018990195'
[decimal]$spaceSeptemberShares = '13.579'
[decimal]$spaceOctoberShares = (8246541218 + 5334522491) / 1000000000d
[decimal]$tolerance = '.00000001'
$spectrum = @{ ClosingCash=8.50d; InterimFY26=1.241d; InterimFY27=.828d; PrepaidSeptember=.856d
    SellerShares=.2618d }
$leaseTerms = @{ Principal=40d; Tranches=6; PaymentsPerTranche=20; MonthsPerPayment=3 }
$cases = 'M','A','R','E','C','P'
$flows = 'Auto','Service','Energy','Ride','Robot','Launch','Connection','Compute','GP',
    'RD','SGA','SBC','DA','Cap','Other','Equipment','Repay'
$verifiedOdds = [ordered]@{ M=.30d; A=.20d; R=.08d; E=.15d; C=.15d; P=.10d; D=.02d }

function Check([decimal]$a, [decimal]$b, [string]$description) {
    if ([math]::Abs($a-$b) -gt $tolerance) { throw "$description differs: $a versus $b" }
}
Check ([decimal]'.1'+[decimal]'.2') .3 'decimal check'
Check (121 / (.10d+1) / (.10d+1)) 100 'PV check'
[decimal]$totalOdds = 0
foreach ($probability in $verifiedOdds.Values) { $totalOdds += $probability }
Check $totalOdds 1 'probabilities'
$ttm = [ordered]@{}
foreach ($name in $filing.Keys) {
    $values = $filing[$name]
    $ttm[$name] = [decimal]$values[0] + [decimal]$values[2] - [decimal]$values[1]
}
$ttm['WC'] = -($ttm.Receivable+$ttm.Inventory+$ttm.LeaseFleet+$ttm.Prepaids+$ttm.Payable+$ttm.Deferred)
$ttm['WCExFleet'] = $ttm.WC+$ttm.LeaseFleet
$ttm['AdjustedEBIT'] = $ttm.EBIT+$ttm.Restruct-$ttm.Credits-(.260d+.526d-.339d)
Check ($ttm.Auto+$ttm.Services+$ttm.Energy) $ttm.Sales 'filed segment revenue'
Check ($ttm.Gross-$ttm.RD-$ttm.SGA-$ttm.Restruct) $ttm.EBIT 'filed EBIT'
$spaceFiling = [ordered]@{
    Sales=@(18.674,13.714,27.083); RevenueCost=@(9.451,6.949,11.361)
    EBIT=@(-2.589,-1.216,.705); Common=@(-4.937,-2.590,-1.084)
    DA=@(6.701,4.784,8.934); Capex=@(20.737,13.846,48.069); SBC=@(1.947,1.044,3.833)
    Receivable=@(-.543,-.934,-2.882); Inventory=@(-.413,-.378,-1.381); Prepaids=@(-.673,-.427,-1.305)
    Payable=@(.709,.668,-.970); Deferred=@(1.929,.404,4.922); OtherLiabilities=@(1.080,1.122,1.991)
}
$spaceTTM=[ordered]@{}
foreach ($name in $spaceFiling.Keys) {
    $v=$spaceFiling[$name]
    $spaceTTM[$name]=[decimal]$v[0]+[decimal]$v[2]-[decimal]$v[1]
}
$spaceTTM.Gross=$spaceTTM.Sales-$spaceTTM.RevenueCost
$spaceTTM.WC=-($spaceTTM.Receivable+$spaceTTM.Inventory+$spaceTTM.Prepaids+$spaceTTM.Payable+
    $spaceTTM.Deferred+$spaceTTM.OtherLiabilities)

function Amounts {
    $row = [ordered]@{}
    foreach ($name in $flows) { $row[$name] = [decimal]0 }
    return $row
}
function Revenue($x) {
    $x.Auto+$x.Service+$x.Energy+$x.Ride+$x.Robot+$x.Launch+$x.Connection+$x.Compute
}
function TeslaQ4 {
    $out = Amounts
    $q = $qTesla
    $vehicle = $q.Units*$q.Yield
    $software = $q.FSD*$q.FsdPrice*.003d
    $out.Auto = $vehicle+$software+$q.Lease+$q.Credits
    $out.Service = $q.Services
    $out.Energy = $q.Storage*$q.StorageYield+$q.Solar
    $out.GP = $vehicle*$q.AutoGM+$software*$q.FsdGM+$q.Lease*$q.LeaseGM+$q.Credits+
        $out.Service*$q.ServicesGM+$out.Energy*$q.EnergyGM
    $out.RD=$q.RD; $out.SGA=$q.SGA; $out.SBC=$q.SBC; $out.DA=$q.DA; $out.Cap=$q.Capex; $out.Other=$q.Other
    return $out
}
function SpaceQ4 {
    $out = Amounts
    $q = $qSpace
    $out.Launch=$q.Space; $out.Connection=$q.Connect; $out.Compute=$q.SI
    $out.GP=$q.Space*$q.GMSp+$q.Connect*$q.GMCo+$q.SI*$q.GMSI
    $out.RD=$q.RD; $out.SGA=$q.SGA; $out.SBC=$q.SBC; $out.DA=$q.DA; $out.Cap=$q.Capex; $out.Other=$q.Other
    return $out
}
function FiscalTesla([string]$scenario) {
    $d = $core
    if ($scenario -eq 'P') { $d = $erosion }
    $registered=$openingActiveFleet; $installed=$openingStorageInstalled; $cabs=$a.InitialFleet
    foreach ($i in 0..9) {
        $out = Amounts
        $vehicles = $d.Units[$i]*$d.Yield[$i]
        $subscription = $d.FSD[$i]*$d.FsdPrice[$i]*.012d
        $closingFleet = $registered*(1-$annualRetirement)+$d.Units[$i]
        $out.Auto = $vehicles+$subscription+$d.Lease[$i]+$d.Credits[$i]
        $out.Service = ($registered+$closingFleet)*.5d*$d.ServYield[$i]
        $out.Energy = $d.Storage[$i]*$d.StorageYield[$i]+$d.Solar[$i]
        $out.GP = $vehicles*$d.AutoGM[$i]+$subscription*$d.FsdGM[$i]+$d.Lease[$i]*$d.LeaseGM[$i]+
            $d.Credits[$i]+$out.Service*$d.ServicesGM[$i]+$out.Energy*$d.EnergyGM[$i]
        $commonRevenue = Revenue $out
        $out.RD=$d.RD[$i]; $out.SGA=$d.SGA[$i]; $out.SBC=$d.SBC[$i]
        $out.WC = $d.WC[$i]+$policies[$scenario].WCShift
        $out.DA=$commonRevenue*$d.DARate[$i]; $out.Cap=$commonRevenue*$d.CAPRate[$i]; $out.Other=$d.Other[$i]
        $registered = $closingFleet
        if ($scenario -eq 'A') {
            $avg = ($cabs+$a.Fleet[$i])*.5d
            $out.Ride = $a.Fare[$i]*$a.Miles[$i]*$avg
            $replacement = $avg*$fleetVehicleCost/$fleetLife
            $purchases = ($a.Fleet[$i]-$cabs)*$fleetVehicleCost+$replacement
            $out.Cap += $purchases*(1+$fleetDepotCapex)+$a.ComputeCap[$i]
            $out.DA += $replacement*(1+$fleetDepotDA)+.65d*$a.ComputeCap[$i]
            $out.GP += $out.Ride*$a.GM[$i]; $out.RD += $a.RD[$i]; $out.SGA += $a.SGA[$i]; $out.SBC += $a.SBC[$i]
            $cabs=$a.Fleet[$i]
        }
        if ($scenario -eq 'R') {
            $out.Robot=$rob.Units[$i]*$rob.Yield[$i]
            $award=$robotAwardCost[$i]
            $out.GP += $out.Robot*$rob.GM[$i]; $out.RD += $rob.RD[$i]; $out.SGA += $rob.SGA[$i]+$award
            $out.Cap += $rob.Cap[$i]; $out.DA += $rob.DA[$i]; $out.SBC += $rob.SBC[$i]+$award
        }
        if ($scenario -eq 'E') {
            $next = $installed*(1-$storageRetirement)+$energy.GWh[$i]
            $service = ($next+$installed)*.0005d*$energy.Attach[$i]*$energy.Fee[$i]
            $hardware = ($energy.GWh[$i]-$d.Storage[$i])*$d.StorageYield[$i]
            $out.GP += $hardware*$d.EnergyGM[$i]+($out.Energy+$hardware)*$energy.HardwareLift[$i]+$service*$energy.ServiceGM
            $out.Energy += $hardware+$service
            $out.RD += $energy.AdditionalRD; $out.SGA += $out.Energy*$energy.AdditionalSGA; $out.SBC += $energy.ExtraSBC
            $out.Cap += ($hardware+$service)*$energy.BuildCap; $out.DA += ($hardware+$service)*$energy.ExtraDA
            $installed=$next
        }
        if ($scenario -eq 'P') { $out.SGA += $erosionExitCost[$i] }
        $out
    }
}
function FiscalSpace {
    foreach ($i in 0..9) {
        $out = Amounts
        $out.Launch=$sx.Launch[$i]*$sx.LaunchYield[$i]+$sx.Programs[$i]
        $out.Connection=$sx.Subs[$i]*$sx.ARPU[$i]*.012d+$sx.Enterprise[$i]
        $out.Compute=$sx.GW[$i]*$sx.BillPerGW[$i]+$sx.Software[$i]
        $out.GP=$out.Launch*$sx.GMSp[$i]+$out.Connection*$sx.GMCo[$i]+$out.Compute*$sx.GMSI[$i]
        $out.RD=$sx.RD[$i]; $out.SGA=$sx.SGA[$i]; $out.SBC=$sx.SBC[$i]; $out.DA=$sx.DA[$i]
        $out.Cap=$sx.CapBase[$i]+$sx.LeaseDraw[$i]; $out.Equipment=$sx.LeaseDraw[$i]; $out.Repay=$sx.LeaseRepay[$i]
        $out.Other=$sx.Other[$i]; $out.WC=$sx.WC[$i]
        $out
    }
}
function ToNovember($quarters, $fiscal) {
    $previous = Amounts
    foreach ($flow in $flows) { $previous[$flow] = $quarters[$flow]*4 }
    foreach ($annum in $fiscal) {
        $period = Amounts
        foreach ($flow in $flows) { $period[$flow] = ($previous[$flow]+11*$annum[$flow])/12 }
        $period.Cap += $annum.Equipment-$period.Equipment
        $period.Equipment=$annum.Equipment
        $period.WC=$annum.WC
        $period
        $previous=$annum
    }
}
function Opening($file, $q4) {
    $grossDebt=$file.TotalDebt
    $debt=$grossDebt-$file.LinkedCurrent-$file.LinkedNoncurrent
    $opCurrent=$file.CurrentAssets-$file.Cash+$file.Reserve+$file.RestrictedSecurities
    $opTrade=$file.CurrentLiab-$file.CurrentDebt+$file.LinkedCurrent-$file.CurrentOpLease-$file.CapitalPayables
    $opFixed=$file.Assets-$file.CurrentAssets-$file.DTA-$file.Digital-$file.EquityInvestment
    $opLongLiab=$file.Liab-$debt-$opTrade
    $invested=$opCurrent+$opFixed-$opTrade-$opLongLiab
    $quarterNIbeforeTax=$q4.GP-$q4.RD-$q4.SGA-$debt*$file.BridgeRate/4-
        ($grossDebt-$debt)*$file.BridgeInterestLinked/4
    $quarterNI=$quarterNIbeforeTax-[math]::Max(0d,$quarterNIbeforeTax)*$file.BridgeTax-$file.BridgeNCI
    $quarterInvest=$q4.Cap-$q4.DA+$file.BridgeDeltaWC+$file.BridgeOther
    $elapsedBankCash=($quarterNI+$q4.SBC-$quarterInvest)*2/3
    $cashBalance=$file.Cash-$file.Reserve-$file.RestrictedSecurities+$elapsedBankCash
    $opCurrent += $file.BridgeDeltaWC*2/3
    $opFixed += ($quarterInvest-$file.BridgeDeltaWC)*2/3
    $run = 4*(Revenue $q4)
    return [ordered]@{ Current=$opCurrent; Trade=$opTrade; Fixed=$opFixed; OL=$opLongLiab; Debt=$debt; IC=$invested
        Linked=($grossDebt-$debt)*$file.BridgeInterestLinked; Run=$run; Cash=$cashBalance; BankBridge=$elapsedBankCash
        Excess=$cashBalance+$file.Digital+$file.EquityInvestment }
}
function MergeOpening($t0, $s0) {
    $combined=[ordered]@{}
    foreach ($field in $t0.Keys) { $combined[$field] = $t0[$field]+$s0[$field] }
    $combined.Current -= $relatedAsset+$relatedDeferredCurrent
    $combined.Trade -= $relatedAsset+$relatedDeferredCurrent
    $combined.Fixed -= $relatedDeferredLong; $combined.OL -= $relatedDeferredLong
    $combined.Excess -= $t.EquityInvestment+$transactionCost
    $combined.Run -= $relatedCashRevenue
    return $combined
}
function MergePeriods($tYears,$sYears) {
    foreach ($i in 0..9) {
        $tRow=$tYears[$i]; $sRow=$sYears[$i]
        $row=Amounts
        foreach ($field in $flows) { $row[$field]=$tRow[$field]+$sRow[$field] }
        $row.Energy -= $relatedCashRevenue; $row.SGA += $integration[$i]
        $markup = $relatedCashRevenue*$relatedSellerMargin
        $row.GP -= $markup; $row.Cap -= $markup
        $row.WC = ((Revenue $tRow)*$tRow.WC+(Revenue $sRow)*$sRow.WC)/(Revenue $row)
        $row
    }
}
function ValueCash([string]$id,$periods,$op,[decimal]$rate,[string]$variant,[decimal]$portion,$edit) {
    $cfg=$policies[$id]; $growth=$cfg.G
    [decimal]$spread=$cfg.Spread
    $newCapitalReturn=$rate
    if ($spread -gt 0) { $newCapitalReturn=$discountRate+$spread }
    $anchorReturn=$discountRate+$spread
    $leverage=$op.Debt/$op.IC
    $debt=$op.Debt; $wc0=$op.Current-$op.Trade; $fixed=$op.Fixed
    $openingWC=$wc0; $openingFixed=$fixed
    $equity=$fixed+$wc0-$op.OL-$debt
    $initialEquity=$equity
    $ratioCA=$op.Current/$op.Run
    $creditRemaining=$tslaTaxShield
    if ($id -eq 'S') { $creditRemaining=0d }
    [decimal]$lossBank=0; [decimal]$df=1; [decimal]$pv=0; [decimal]$retained=0
    $anchor=$null; $previousSales=$op.Run
    $schedule=[Collections.Generic.List[object]]::new()

    foreach ($i in 0..9) {
        $x=$periods[$i]; $sales=Revenue $x
        $linked=$op.Linked*$sales/$op.Run
        $ebit=$x.GP-$x.RD-$x.SGA-$linked
        $dep=$x.DA; $cap=$x.Cap; $wcRatio=$x.WC
        if ($i -ge 8) {
            $capForTerminal = $dep + ($growth/$anchorReturn)*$ebit*(1-$cfg.Tax) -
                $wcRatio*$sales*$growth/(1+$growth) - $x.Other
            $cap=$capForTerminal
            if ($i -eq 8) { $cap=$x.Cap+($capForTerminal-$x.Cap)*$period9CalibrationWeight }
        }
        if ($i -eq ($preFadePeriod-1)) {
            $anchor=@{ EBIT=$ebit/$sales; Dep=$dep/$sales; Cap=$cap/$sales; WC=$wcRatio }
        }
        if ($variant -eq 'Freeze' -and $i -ge $preFadePeriod) {
            $ebit=$sales*$anchor.EBIT; $dep=$sales*$anchor.Dep; $cap=$sales*$anchor.Cap; $wcRatio=$anchor.WC
        }
        $current=$ratioCA*$sales
        $wc=$sales*$wcRatio
        $trade=$current-$wc; $wcInvestment=$wc-$wc0
        $interest=$debt*$cfg.DebtRate
        $profit=$ebit-$interest
        $taxBase=$profit
        if ($id -ne 'S') { $taxBase+=$nonDeductibleCEO[$i] }
        if ($id -eq 'R') { $taxBase+=$robotAwardCost[$i] }
        [decimal]$tax=0
        if ($taxBase -le 0) { $lossBank-=.65d*$taxBase }
        else {
            $claim=[math]::Min($lossUseLimit*$taxBase,$lossBank)
            $lossBank-=$claim
            $tax=($taxBase-$claim)*$cfg.Tax
            if ($i -lt 5) {
                $use=[math]::Min([math]::Min($creditRemaining,$tslaShieldAnnualLimit),$tax)
                $creditRemaining-=$use; $tax-=$use
            }
        }
        $nci=$tslaNCI*($x.Auto+$x.Service+$x.Energy+$x.Ride+$x.Robot)
        $income=$profit-$tax-$nci
        $investment=$cap+$wcInvestment+$x.Other-$dep
        [decimal]$borrow=0
        if ($variant -ne 'NoBorrow') {
            $borrow=[math]::Max(-$debt,$leverage*($investment-$x.Equipment)+$x.Equipment-$x.Repay)
        }
        $owner=$income+$dep-$cap-$wcInvestment-$x.Other+$borrow
        $wc0=$wc; $debt+=$borrow; $fixed+=$cap+$x.Other-$dep
        $retained += $income-$owner
        $equity=$initialEquity+$retained
        Check ($current+$fixed) ($trade+$op.OL+$debt+$equity) "$id/$variant balance P$($i+1)"
        Check ($fixed+$wc-$openingFixed-$openingWC) ($equity+$debt-$initialEquity-$op.Debt) 'net investment roll'
        $df/=(1+$rate); $pv+=$df*$owner
        $schedule.Add([pscustomobject]@{ P=$i+1; Revenue=$sales; Growth=$sales/$previousSales-1
            Auto=$x.Auto; Svc=$x.Service; Energy=$x.Energy; Taxi=$x.Ride; Robots=$x.Robot; Space=$x.Launch
            Link=$x.Connection; SI=$x.Compute; GP=$x.GP; RD=$x.RD; SGA=$x.SGA; SBC=$x.SBC; Linked=$linked
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NCI=$nci; NI=$income
            DA=$dep; Capex=$cap; dWC=$wcInvestment; Other=$x.Other; Borrow=$borrow; OCF=$owner; PV=$df*$owner
            WC=$wc; CA=$current; CL=$trade; Fixed=$fixed; OL=$op.OL; Assets=$current+$fixed
            Liab=$trade+$op.OL; Debt=$debt; Equity=$equity })
        $previousSales=$sales
    }
    $last=$schedule[9]
    $nextEBIT=$last.EBIT*(1+$growth)
    $nopat=$nextEBIT*(1-$cfg.Tax)
    $investment11=$growth/$newCapitalReturn*$nopat
    $fromRatios=($last.Capex-$last.DA+$last.Other)*(1+$growth)+$last.WC*$growth
    if ($variant -eq 'Freeze') { $investment11=$fromRatios }
    if ($rate -eq $discountRate) { Check $fromRatios $investment11 "$id terminal investment" }
    $fin11=$leverage*$investment11
    if ($variant -eq 'NoBorrow') { $fin11=0 }
    if ($variant -eq 'Freeze') { $fin11=[math]::Max(-$last.Debt,$fin11) }
    $nextPretax=$nextEBIT-$last.Debt*$cfg.DebtRate
    $nextProfit=$nextPretax-[math]::Max(0d,$nextPretax)*$cfg.Tax-$last.NCI*(1+$growth)
    $owner11=$nextProfit-$investment11+$fin11
    $terminal=$owner11/($rate-$growth)
    $sellerClaim=[decimal]0
    if ($op.Contains('SellerClaim')) { $sellerClaim=$op.SellerClaim }
    $eq=$terminal*$df+$pv+$op.Excess-$sellerClaim
    $raw=$eq*$portion/$units
    [pscustomobject]@{ Value=[math]::Max(0d,$raw); Raw=$raw; Eq=$eq; PV=$pv; TV=$terminal
        PVTV=$df*$terminal; Investment=$investment11; Borrow11=$fin11; NOPAT=$nopat; R=$newCapitalReturn
        Owner11=$owner11; Series=$schedule; L=$leverage; G=$growth; StartExcess=$op.Excess; Share=$portion
        SellerClaim=$sellerClaim }
}
function Recovery([decimal]$rate) {
    $d=$distress
    $direct=$d.ResidualCash+$d.Receivables*$d.ReceivableRecovery+$d.Inventory*$d.InventoryRecovery+
        $d.HardAssets*$d.HardRecovery+$d.OtherAssets*$d.OtherRecovery
    $ahead=$d.ClaimDebt+$d.SupplierAndEmployeeClaims+$d.WarrantyDepositsAndPriority+$d.SaleCosts+$d.NCIAndOtherPriority
    $net=$direct-$ahead
    for ($i=1; $i -le $d.Period; $i++) { $net/=(1+$rate) }
    [pscustomobject]@{ Value=[math]::Max(0d,$net/$units); Raw=$net/$units; Assets=$direct; Claims=$ahead }
}
function EquipmentRepayments {
    $schedule=[decimal[]]::new(10)
    $installment=$leaseTerms.Principal/$leaseTerms.Tranches/$leaseTerms.PaymentsPerTranche
    foreach ($start in 1..$leaseTerms.Tranches) {
        for ($payment=0; $payment -lt $leaseTerms.PaymentsPerTranche; $payment++) {
            $month=$start+$payment*$leaseTerms.MonthsPerPayment
            foreach ($period in 0..9) {
                if ($month -ge 12*$period -and $month -lt 12*($period+1)) {
                    $schedule[$period]+=$installment
                    break
                }
            }
        }
    }
    [decimal]$sum=0
    foreach ($item in $schedule) { $sum+=$item }
    Check $sum $leaseTerms.Principal 'GPU principal'
    return $schedule
}
function RunCases($edits) {
    $qT=TeslaQ4; $qS=SpaceQ4
    $spaceShares=$spaceSeptemberShares
    if ($edits.LatestShares) { $spaceShares=$spaceOctoberShares }
    $shareOfSpace=$spaceHeldByTesla/$spaceShares
    $t0=Opening $t $qT; $s0=Opening $s $qS
    if ($edits.Spectrum) {
        # Treat the expected November 30 coupon as paid at the valuation close.
        $elapsed=$spectrum.InterimFY26-$spectrum.PrepaidSeptember
        $s0.Excess-=$elapsed; $s0.Cash-=$elapsed; $s0.BankBridge-=$elapsed
        $s0.Fixed+=$elapsed
    }
    $m0=MergeOpening $t0 $s0
    $periods=@{}
    foreach ($id in 'A','R','E','C','P') { $periods[$id]=@(ToNovember $qT @(FiscalTesla $id)) }
    $periods.S=@(ToNovember $qS @(FiscalSpace))
    $periods.M=@(MergePeriods $periods.C $periods.S)
    if ($edits.Spectrum) {
        # Seller debt payoff/cash and unpaid interim debt service are external cash commitments.
        $increment=$spectrum.ClosingCash+$spectrum.InterimFY27
        $periods.S[0].Other+=$increment
        $periods.M[0].Other+=$increment
    }
    if ($edits.Timing) {
        $payments=@(EquipmentRepayments)
        foreach ($i in 0..9) {
            $periods.S[$i].Repay=$payments[$i]
            $periods.M[$i].Repay=$payments[$i]
        }
    }
    $answer=[ordered]@{}
    $t0.Excess-= $t.EquityInvestment
    $bareT=(ValueCash C $periods.C $t0 $discountRate Base 1 $edits).Eq
    $bareS=(ValueCash S $periods.S $s0 $discountRate Base 1 $edits).Eq
    if ($edits.Spectrum) {
        # Value the seller's issue with the independently derived SpaceX equity value.
        # It is an acquisition consideration claim on the seller, not owner funding.
        $claimFraction=$spectrum.SellerShares/($spaceShares+$spectrum.SellerShares)
        $m0.SellerClaim=$bareS*$claimFraction
        $bareS-=$m0.SellerClaim
    }
    $portion=($bareT+$bareS*$shareOfSpace)/($bareT+$bareS)
    $t0.Excess+=$bareS*$shareOfSpace
    foreach ($id in $cases) {
        $opening=$t0; [decimal]$claim=1
        if ($id -eq 'M') { $opening=$m0; $claim=$portion }
        $input=$periods[$id]
        $answer[$id]=[ordered]@{
            Base=(ValueCash $id $input $opening $discountRate Base $claim $edits)
            Down=(ValueCash $id $input $opening ($discountRate-.01d) Base $claim $edits)
            Up=(ValueCash $id $input $opening ($discountRate+.01d) Base $claim $edits)
            NoDebt=(ValueCash $id $input $opening $discountRate NoBorrow $claim $edits)
            Freeze=(ValueCash $id $input $opening $discountRate Freeze $claim $edits)
        }
    }
    $answer.D=[ordered]@{ Base=(Recovery $discountRate); Down=(Recovery ($discountRate-.01d))
        Up=(Recovery ($discountRate+.01d)); NoDebt=(Recovery $discountRate); Freeze=(Recovery $discountRate) }
    return $answer
}
function Weighted($result) {
    [decimal]$value=0
    foreach ($id in $verifiedOdds.Keys) { $value+=$verifiedOdds[$id]*$result[$id].Base.Value }
    return $value
}
$runs=[ordered]@{}
$runs.Original=RunCases @{ Timing=$false; Spectrum=$false; LatestShares=$false }
$runs.Spectrum=RunCases @{ Timing=$false; Spectrum=$true; LatestShares=$false }
$runs.Timing=RunCases @{ Timing=$true; Spectrum=$true; LatestShares=$false }
$runs.Corrected=RunCases @{ Timing=$true; Spectrum=$true; LatestShares=$true }
foreach ($field in $ttm.Keys) { "TTM $field=$($ttm[$field])" }
foreach ($field in $spaceTTM.Keys) { "SPACE TTM $field=$($spaceTTM[$field])" }
"RATE=$discountRate SHARES=$units PROBABILITIES=$totalOdds"
foreach ($run in $runs.Keys) {
    "$run weighted=$(Weighted $runs[$run])"
    foreach ($id in $verifiedOdds.Keys) {
        $v=$runs[$run][$id]; $b=$v.Base
        '{0}|{1:F9}|{2:F9}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}|{11:F6}|{12:F6}' -f
            $id,$b.Value,$b.Raw,$v.Down.Value,$v.Up.Value,$v.NoDebt.Value,$v.Freeze.Value,$b.PV,$b.PVTV,
            $b.NOPAT,$b.Investment,$b.Owner11,$b.StartExcess
        if ($id -eq 'D') { continue }
        $point=$b.Series
        $mid=$point[4]; $end=$point[9]; $first=$point[0]
        "$id diagnostics P1/5/10 rev=$($first.Revenue.ToString('F4'))/$($mid.Revenue.ToString('F4'))/$($end.Revenue.ToString('F4')), EBIT=$($first.EBIT.ToString('F4'))/$($mid.EBIT.ToString('F4'))/$($end.EBIT.ToString('F4')), P1 capex=$($first.Capex.ToString('F4')), P10 WC=$($end.WC.ToString('F4')), share=$($b.Share.ToString('F8')), seller claim=$($b.SellerClaim.ToString('F8'))"
        if ($run -eq 'Corrected') {
            $incremental=($end.EBIT-$mid.EBIT)/($end.Revenue-$mid.Revenue)
            "$id audit P1/2 OCF=$($first.OCF.ToString('F4'))/$($point[1].OCF.ToString('F4')), P1 other=$($first.Other.ToString('F4')), P1 closing debt=$($first.Debt.ToString('F4')), P5-to-P10 incremental EBIT margin=$($incremental.ToString('P2')), TV=$($b.TV.ToString('F4')), net equity=$($b.Eq.ToString('F4'))"
        }
    }
}
# Compare the original reconstruction with the model only after independently computing every row.
$fields='Auto','Svc','Energy','Taxi','Robots','Space','Link','SI','Rev','Growth','GP','RD','SGA','Linked',
    'SBC','EBIT','Margin','Interest','Tax','NCI','NI','DA','Capex','dWC','Other','Borrow','OCF','PV','WC','CA',
    'CL','Fixed','OL','Assets','Liab','Debt','Equity'
$ledgerLines=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-ledger.txt')
$rowCount=0
$section=$null
foreach ($line in $ledgerLines) {
    if ($line -match '^Schedule ([A-Z]) ') { $section=$Matches[1]; continue }
    if ($null -eq $section -or $line -notmatch '^[0-9]+\|') { continue }
    $data=$line.Split('|')
    $row=$runs.Original[$section].Base.Series[[int]$data[0]-1]
    for ($j=0; $j -lt $fields.Count; $j++) {
        $field=$fields[$j]
        $actual=$row.$field
        if ($field -eq 'Rev') { $actual=$row.Revenue }
        if ([math]::Abs($actual-[decimal]$data[$j+1]) -gt .0005001d) {
            throw "Ledger reconciliation failed for $section period $($row.P) $field"
        }
    }
    $rowCount++
}
"LEDGER CHECKED $rowCount period rows times $($fields.Count) entries"
"GPU payments by P1 through P10: $(@(EquipmentRepayments) -join '/')"
"Spectrum weighted effect: $((Weighted $runs.Spectrum)-(Weighted $runs.Original))"
"Timing weighted effect: $((Weighted $runs.Timing)-(Weighted $runs.Spectrum))"
"SpaceX share count weighted effect: $((Weighted $runs.Corrected)-(Weighted $runs.Timing))"
