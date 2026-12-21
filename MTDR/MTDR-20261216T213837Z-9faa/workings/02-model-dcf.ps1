param(
    [hashtable]$Overrides = @{},
    [decimal]$DiscountShift = 0d,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios,
    [switch]$Objects
)

$ErrorActionPreference = 'Stop'
$treasury = 0.0490d
$equityRiskPremium = 0.0462d
$valuationDate = [datetime]'2026-12-16'
$shares = 123.827774d
$minimumCash = 11.756d
$excess = 0d
$financeLeaseProxy = 2.288d  # Latest separately reported FY2025 carrying amount
$latestFaceDebt = 5003d + $financeLeaseProxy
$latestBookEquity = 6415.262d
$leverage = $latestFaceDebt / ($latestFaceDebt + $latestBookEquity - $excess)
$parentOpeningDebt = 4650d + $financeLeaseProxy
$jointOpeningDebt = 1692d
$minority = 0.49d
$preFade = 6
$yield = $treasury + $equityRiskPremium + $DiscountShift

# USD millions except rates, unit costs, and commodity prices.
$assumptions = @{
    WtiCentral = 67d; WtiSupply = 52d; WtiScarcity = 83d
    GasRealized = 2.80d; OilDifferential = 2d
    BaseDecline = 0.30d; FirstYearOil = 0.385d
    CostFoot = 795d; LandBudget = 195d; LeaseCost = 5.60d
    Fee = 0.61d; Growth = 0.020d; Inflation = 0.020d
    Tax = 0.245d; WorkingRatio = -0.045d; RateParent = 0.066d
    RateJoint = 0.070d; TaxPool = 30.8d
}
foreach ($key in $Overrides.Keys) {
    if (!$assumptions.ContainsKey($key)) { throw "Unknown assumption: $key" }
    $assumptions[$key] = [decimal]$Overrides[$key]
}
$p = $assumptions
if ($yield -le $p.Growth) { throw 'Discount rate must exceed terminal growth.' }

$cases = @(
    @{
        Id='A'; Name='Shale Replacement'; Prob=0.45d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,140,132,142,150,151,151,150,149,148)
        Gas=@(630,626,602,660,720,730,733,731,726,720)
        Third=@(980,1090,1050,1180,1250,1290,1320,1340,1370,1390)
        Marketed=@(300,270,240,255,275,285,291,300,311,320)
        LandScale=1.00d; CostScale=1.00d; DeplScale=1.00d; Productivity=1.00d; JointScale=1.00d
    },
    @{
        Id='B'; Name='Abundant Supply'; Prob=0.20d; Deck='WtiSupply'; Wti2027=70d
        Oil=@(139,125,111,115,120,117,113,109,106,105)
        Gas=@(620,597,560,616,660,649,625,605,589,580)
        Third=@(950,1030,950,1040,1110,1130,1120,1120,1110,1110)
        Marketed=@(300,240,215,265,283,285,290,292,295,295)
        LandScale=0.57d; CostScale=0.93d; DeplScale=0.85d; Productivity=1.06d; JointScale=0.91d
    },
    @{
        Id='C'; Name='Scarce Barrels'; Prob=0.15d; Deck='WtiScarcity'; Wti2027=79d
        Oil=@(145,153,147,157,168,171,172,172,172,172)
        Gas=@(642,686,668,732,800,810,816,813,807,800)
        Third=@(1010,1160,1130,1290,1400,1450,1470,1510,1540,1570)
        Marketed=@(315,305,270,319,330,345,353,365,370,380)
        LandScale=1.35d; CostScale=1.10d; DeplScale=1.04d; Productivity=0.97d; JointScale=1.08d
    },
    @{
        Id='D'; Name='Woodford Repeatability'; Prob=0.10d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,141,135,148,162,172,181,186,189,190)
        Gas=@(632,640,626,718,800,850,893,916,932,940)
        Third=@(985,1100,1065,1260,1350,1430,1500,1550,1590,1620)
        Marketed=@(300,270,243,286,320,339,355,369,383,392)
        LandScale=1.22d; CostScale=1.03d; DeplScale=0.95d; Productivity=1.04d; JointScale=1.06d
    },
    @{
        Id='E'; Name='Network Bypass'; Prob=0.05d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,139,130,138,145,145,143,141,139,138)
        Gas=@(630,622,593,643,690,688,672,654,645,640)
        Third=@(980,1040,920,895,880,850,825,800,770,755)
        Marketed=@(300,262,208,192,180,170,165,160,158,155)
        LandScale=0.96d; CostScale=1.02d; DeplScale=0.98d; Productivity=1.00d; JointScale=0.92d
    },
    @{
        Id='F'; Name='Permit Bottleneck'; Prob=0.03d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(140,128,115,124,130,123,116,110,106,105)
        Gas=@(623,588,542,601,650,624,592,569,555,550)
        Third=@(975,1060,985,1080,1150,1140,1130,1110,1100,1090)
        Marketed=@(296,260,233,242,251,250,246,242,240,239)
        LandScale=1.05d; CostScale=1.08d; DeplScale=0.98d; Productivity=0.88d; JointScale=0.96d
    }
)
$oilCycle = @(1.00d,0.82d,0.64d,0.88d,1.00d,1.025d,1.035d,0.975d,0.998d,1.00d)
$gasCycle = @(1.00d,0.91d,0.77d,0.92d,1.00d,1.025d,1.04d,0.965d,0.995d,1.01d)
$realCostCycle = @(1.00d,0.97d,0.93d,0.97d,1.00d,1.015d,1.015d,0.99d,1.00d,1.00d)
$realLeaseTrend = @(1.00d,1.01d,1.04d,1.01d,1.00d,1.00d,1.01d,1.01d,1.012d,1.015d)
$landTiming = @(0.52d,0.55d,0.43d,0.74d,0.96d,1.12d,1.10d,1.08d,1.03d,1.00d)
$jointCapex = @(166d,230d,117d,102d,93d,88d,86d,86d,85d,85d)
$taxTiming = @(90d,75d,48d,30d,18d,12d,8d,5d,2d,0d)
$processingCap = @(1040d,1150d,1340d,1340d,1340d,1340d,1340d,1340d,1340d,1340d)

# September balance sheet grouped into operating categories.
$septemberFixed = 12880.951d + 263.883d + 54.864d
$septemberNwc = (1254.352d - 11.756d - 58.357d - 6.815d) - (2279.676d - 647.266d - 198.376d)
$septemberDtaNet = -1205.997d
$otherNetOperating = ($latestFaceDebt+$latestBookEquity) - $septemberFixed - $septemberNwc - $minimumCash - $septemberDtaNet
# Transfer the Paloma deposit already present in current assets into oil property.
$openingNwc = $septemberNwc - 63.75d
$openingFixed = $septemberFixed + 1255d + 75d + (458d-349d)*77d/92d
$openingDeferred = -$septemberDtaNet
# Remove the opening derivative mark. Future cash settlements are modeled instead.
$otherNetOperating += (198.376d+12.130d-6.815d-1.231d)

if ([math]::Round(100d / (1.10d * 1.10d), 6) -ne 82.644628d) { throw 'Decimal check failed.' }

function Get-Collar([decimal]$Price,[decimal]$Floor,[decimal]$Ceiling,[decimal]$Volume) {
    ([math]::Max($Floor-$Price,0d)-[math]::Max($Price-$Ceiling,0d))*$Volume
}

function Get-Case($c) {
    [decimal]$inflator = 1
    [decimal]$discount = 1
    [decimal]$parentDebt = $parentOpeningDebt
    [decimal]$jointDebt = $jointOpeningDebt
    [decimal]$fixed = $openingFixed
    [decimal]$nwc = $openingNwc
    [decimal]$deferred = $openingDeferred
    [decimal]$equity = $fixed + $nwc + $minimumCash + $otherNetOperating - $deferred - $parentDebt - $jointDebt
    [decimal]$taxPool = $p.TaxPool
    [decimal]$oldOil = 137
    [decimal]$oldGas = 618
    [decimal]$pv = 0
    $rows = for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $inflator *= (1d+$p.Inflation)
        $discount *= (1d+$yield)
        $oilDaily = [decimal]$c.Oil[$i]
        $gasDaily = [decimal]$c.Gas[$i]
        $wti = $p[$c.Deck]*$oilCycle[$i]*$inflator
        $gasRealized = ($p.GasRealized*$gasCycle[$i])* $inflator
        if ($year -eq 1) {
            $wti = [decimal]$c.Wti2027
            $gasRealized = 2.91d - 0.36d + ($p.GasRealized-2.80d)*0.4d
        }
        # Fiscal year remainder comprises December 17–31. Current-year volumes are calendar-day weighted.
        $stubWeight = 0d
        if ($year -eq 1) { $stubWeight = 15d/365d }
        $avgOil = $oilDaily*(1d-$stubWeight) + 137d*$stubWeight
        $avgGas = $gasDaily*(1d-$stubWeight) + 618d*$stubWeight
        $oilVol = $avgOil*0.365d
        $gasVol = $avgGas*0.365d
        $boe = $oilVol + $gasVol/6d
        $oilRev = 0.365d * ($oilDaily*($wti-$p.OilDifferential*$inflator)*(1d-$stubWeight) + 137d*(78d-$p.OilDifferential)*$stubWeight)
        $gasRev = 0.365d * ($gasDaily*$gasRealized*(1d-$stubWeight) + 618d*2.70d*$stubWeight)
        $ownSales = $oilRev + $gasRev
        $thirdEqThroughput = [decimal]$c.Third[$i]
        $thirdFee = $p.Fee*$inflator
        if ($c.Id -eq 'E') { $thirdFee *= (1d - [math]::Min(0.12d, 0.024d*[math]::Max(0,$year-2))) }
        # Gross third-party service volumes are estimated from the reported mixed-fee stream.
        $thirdGas = $thirdEqThroughput*0.46d
        $thirdWater = $thirdEqThroughput*0.36d
        $thirdOil = $thirdEqThroughput*0.08d
        $relativeFee = $thirdFee/0.61d
        $service = 0.365d*$relativeFee*($thirdGas*0.43d+$thirdWater*0.93d+$thirdOil*0.9725d)
        $merchant = [decimal]$c.Marketed[$i]*0.365d*($gasRealized+0.22d*$inflator)
        $merchantCost = $merchant*(1d-0.095d)
        $revenue = $ownSales + $service + $merchant

        $internalMidFee = $boe*4.92d*$inflator
        $midOp = (0.39d*$internalMidFee + 0.44d*$service + 9d*$inflator)
        $jointShareOfFees = 0.86d*(1d+($c.JointScale-1d)*[math]::Min($year/3d,1d))
        $jointEbitda = ($internalMidFee+$service-$midOp+($merchant-$merchantCost)*0.50d)*$jointShareOfFees
        $lease = $boe*$p.LeaseCost*$c.CostScale*$realLeaseTrend[$i]*$inflator
        $outsideTransport = $boe*(0.96d*$inflator) + 10d*$inflator
        $severance = $oilRev*0.088d + $gasRev*0.062d
        $sbc = (36d + ($boe-84d)*0.12d)*$inflator
        $corporateCash = (126d + ($boe-84d)*0.72d)*$inflator
        $closure = $boe*0.17d*$inflator
        $jointDa = (88d + [math]::Max(0d,($processingCap[$i]-1040d))*0.061d)*$inflator
        $midDa = $jointDa + (28d+($boe-84d)*0.12d)*$inflator
        $depletionFactor = 1d+($c.DeplScale-1d)*[math]::Min(($year-1)/4d,1d)
        $upDa = $boe*(15.05d + [math]::Min($year-1,5)*0.11d)*$depletionFactor*$inflator
        $da = $midDa + $upDa
        $midEbitda = $internalMidFee + $service + 0.55d*($merchant-$merchantCost) - $midOp
        $upEbitda = $ownSales + 0.45d*($merchant-$merchantCost) - $internalMidFee - $outsideTransport - $lease - $severance - $closure
        $ebit = $midEbitda + $upEbitda - $da - $corporateCash - $sbc

        $effectiveDecline = $p.BaseDecline
        if ($c.Id -eq 'D' -and $year -ge 4) { $effectiveDecline += 0.008d }
        $replacementWellOil = $p.FirstYearOil*$c.Productivity
        if ($c.Id -eq 'D' -and $year -ge 4) { $replacementWellOil *= 1.07d }
        if ($c.Id -eq 'F' -and $year -ge 6) { $replacementWellOil *= (1d+0.022d*($year-5)) }
        $completions = [math]::Max(0d,($oilDaily-$oldOil*(1d-$effectiveDecline))/$replacementWellOil)
        $newGasPerWell = 0d
        if ($completions -gt 0d) { $newGasPerWell = ($gasDaily-$oldGas*0.755d)/$completions }
        $oldOil = $oilDaily
        $oldGas = $gasDaily
        $completedFeet = 11900d
        $upCap = ($completions*($p.CostFoot*$completedFeet/1000000d+2.85d)*$realCostCycle[$i]*$c.CostScale+64d)*$inflator
        if ($c.Id -eq 'D' -and $year -le 4) { $upCap += 32d*$inflator }
        if ($c.Id -eq 'F') { $upCap += (32d-([math]::Max(0,$year-7)*20d/3d))*$inflator }
        $jCap = $jointCapex[$i]*$inflator
        if ($year -ge 4) { $jCap *= $c.JointScale }
        if ($c.Id -eq 'E' -and $year -gt 3) { $jCap *= 0.88d }
        $wCap = (48d+($boe-84d)*0.27d)*$inflator
        $cap = $upCap + $jCap + $wCap
        if ($year -eq 1) { $cap = $cap*(1d-$stubWeight) + (458d*365d/92d)*$stubWeight }
        $land = $p.LandBudget*$landTiming[$i]*$c.LandScale*$inflator
        if ($c.Id -eq 'F' -and $year -gt 6) { $land *= (1d - 0.085d*($year-6)) }
        $nextNwc = $revenue * $p.WorkingRatio
        if ($year -le 3) { $nextNwc += (4-$year)*-9d }
        if ($HoldRatios -and $year -gt $preFade) {
            $ebit = $revenue*$frozen.EbitMargin
            $cap = $revenue*$frozen.CapRatio
            $da = $revenue*$frozen.DaRatio
            $land = $revenue*$frozen.LandRatio
            $nextNwc = $revenue*$frozen.WcRatio
        }
        if ($year -eq $preFade) {
            $frozen = @{
                EbitMargin=$ebit/$revenue; CapRatio=$cap/$revenue; DaRatio=$da/$revenue
                LandRatio=$land/$revenue; WcRatio=$nextNwc/$revenue
            }
        }
        $wcChange = $nextNwc-$nwc
        $ji = $jointDebt*$p.RateJoint
        $pi = $parentDebt*$p.RateParent
        $interest = $pi+$ji
        $hedge = 0d
        if ($year -eq 1) {
            $hedge += Get-Collar $wti 55d 76d 3.50d
            $hedge += Get-Collar 78d 52.75d 66.36d (6.164d*15d/92d)
            $hedge -= [math]::Max(78d-100d,0d)*(6.118d*15d/92d)
            $hedge += Get-Collar 3.15d 3.50d 6.70d (13.8d*15d/92d)
            $hedge += (-2.52d - -2.20d)*(13.8d*15d/92d)
        }
        if ($year -eq 2) { $hedge += Get-Collar $wti 55d 76d 0.15d }
        if ($year -le 3) {
            $hscVolume = 41.648d
            if ($year -eq 3) { $hscVolume = 32d }
            $hedge += (-0.37d - -0.35d)*$hscVolume
        }

        $jointNi = $jointEbitda - $jointDa - $ji
        $nciNi = $minority*$jointNi
        $pretax = $ebit + $hedge - $interest
        $parentTaxable = $pretax - $nciNi
        $bookTax = [math]::Max(0d,$parentTaxable*$p.Tax)
        $acceleratedRelief = [math]::Min($bookTax,$taxTiming[$i])
        $availableCredit = [math]::Min($taxPool,[math]::Max(0d,$bookTax-$acceleratedRelief))
        $taxPool -= $availableCredit
        $cashTax = $bookTax-$acceleratedRelief-$availableCredit
        $cashNi = $parentTaxable-$cashTax
        $bookNi = $parentTaxable-$bookTax

        $net = $cap - $da + $wcChange + $land
        $jWcChange = $wcChange*0.06d
        $jNet = $jCap - $jointDa + $jWcChange
        $jBorrow = $leverage*$jNet
        $pBorrow = $leverage*($net-$jNet)
        if ($NoNewBorrowing) { $jBorrow=0d; $pBorrow=0d }
        # Credit agreements cap draws and require a cure or retained cash in a weak year.
        $jCeiling = [math]::Min(2250d,[math]::Min(5d*$jointEbitda,$jointEbitda/(2.5d*$p.RateJoint)))
        $jointCashBeforeBorrow = $jointNi-$jNet
        if ($jointDebt+$jBorrow -gt 4.5d*$jointEbitda -or 2250d-$jointDebt-$jBorrow -lt 140d) {
            $jBorrow = [math]::Min($jBorrow,-[math]::Max(0d,$jointCashBeforeBorrow))
        }
        $jBorrow = [math]::Min($jBorrow,$jCeiling-$jointDebt)
        $parentEbitdaProxy = ($ebit+$da)-$minority*$jointEbitda+$hedge
        $pCeiling = [math]::Min(5097d,3.5d*$parentEbitdaProxy)
        if ($year -eq 1) {
            $parentCashBeforeBorrow = $cashNi-($net-$minority*$jNet)
            $proceedsForPaydown = [math]::Min(375d,0.50d*[math]::Max(0d,$parentCashBeforeBorrow))
            $pBorrow = [math]::Min($pBorrow,-$proceedsForPaydown)
        }
        $pBorrow = [math]::Min($pBorrow,$pCeiling-$parentDebt)
        $jBorrow = [math]::Max(-$jointDebt,$jBorrow)
        $pBorrow = [math]::Max(-$parentDebt,$pBorrow)
        $commonDna = $da-$minority*$jointDa
        $commonCapex = $cap-$minority*$jCap
        $commonWc = $wcChange-$minority*$jWcChange
        $commonBorrow = $pBorrow+(1d-$minority)*$jBorrow
        $owner = $cashNi+$commonDna-$commonCapex-$commonWc-$land+$commonBorrow
        $ownerNci = $minority*($jointNi-$jNet+$jBorrow)

        $fixed += $cap + $land - $da
        $nwc = $nextNwc
        $parentDebt += $pBorrow
        $jointDebt += $jBorrow
        $deferred += $bookTax-$cashTax
        $equity += ($bookNi+$nciNi)-($owner+$ownerNci)
        $capital = $fixed+$nwc+$minimumCash+$otherNetOperating-$deferred
        $balance = $capital-$parentDebt-$jointDebt-$equity
        if ([math]::Abs($balance) -gt 0.0000001d) { throw "Balance failure $($c.Id) P$year : $balance" }
        $pv += $owner/$discount

        [pscustomobject]@{
            Period=$year; End=$valuationDate.AddYears($year); Oil=$avgOil; Gas=$avgGas; Wti=$wti
            GasPrice=$gasRev/$gasVol; Completions=$completions; GasPerWell=$newGasPerWell
            ThirdGas=$thirdGas; ThirdWater=$thirdWater; ThirdOil=$thirdOil; Merchant=$merchant
            Lease=$lease; Transport=$outsideTransport; ProductionTax=$severance; MidOp=$midOp
            EandP=$ownSales+0.45d*$merchant
            MidExt=$service+0.55d*$merchant; InternalFee=$internalMidFee; Sales=$revenue
            UpEbit=$upEbitda-$upDa; MidEbit=$midEbitda-$midDa; Corp=$corporateCash+$sbc
            Sbc=$sbc; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Hedge=$hedge
            BookTax=$bookTax; CashTax=$cashTax; MinorityNi=$nciNi; BookNi=$bookNi; NetIncome=$cashNi
            CashDna=$commonDna; Capex=$commonCapex; Nwc=$commonWc; Land=$land; NetBorrow=$commonBorrow
            Owner=$owner; PV=$owner/$discount; NominalIndex=$inflator; UpCap=$upCap; JointCap=$jCap; GroupDA=$da; PPE=$fixed; Wc=$nwc; Deferred=$deferred
            Debt=$parentDebt+$jointDebt; Equity=$equity; Capital=$capital; Gap=$balance
            JointEbit=$jointEbitda-$jointDa; ParentDebt=$parentDebt; JointDebt=$jointDebt
            JointEbitda=$jointEbitda; ParentEbitda=$parentEbitdaProxy; ParentInterest=$pi; JointInterest=$ji
            NetInvestment=$net; DebtShareFunded=$pBorrow+$jBorrow
        }
    }
    $last = $rows[-1]
    $terminalEbit = $last.EBIT*(1d+$p.Growth)
    $terminalJointEbit = $last.JointEbit*(1d+$p.Growth)
    $terminalCommonEbit = $terminalEbit-$minority*$terminalJointEbit
    $terminalInterest = $parentDebt*$p.RateParent+(1d-$minority)*$jointDebt*$p.RateJoint
    $terminalNopat = $terminalCommonEbit*(1d-$p.Tax)
    $terminalNi = ($terminalCommonEbit-$terminalInterest)*(1d-$p.Tax)
    $reinvestmentReturn = $yield
    $terminalInvest = ($p.Growth/$reinvestmentReturn)*$terminalNopat
    $terminalDebtShare = $leverage
    if ($NoNewBorrowing) { $terminalDebtShare=0d }
    $terminalOwner = $terminalNi-$terminalInvest+$terminalDebtShare*$terminalInvest
    $tv = $terminalOwner/($yield-$p.Growth)
    $pvTv = $tv/$discount
    $raw = ($pv+$pvTv+$excess)/$shares
    [pscustomobject]@{
        Id=$c.Id; Name=$c.Name; Probability=$c.Prob; Rows=$rows; PVOwner=$pv; PVTerminal=$pvTv
        TerminalValue=$tv; TerminalRevenue=$last.Sales*(1d+$p.Growth)
        TerminalEBIT=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNi
        TerminalInvest=$terminalInvest; TerminalBorrow=$terminalDebtShare*$terminalInvest; TerminalOwner=$terminalOwner
        ReinvestmentReturn=$reinvestmentReturn; ReinvestRate=$p.Growth/$reinvestmentReturn
        Unfloored=$raw; Value=[math]::Max(0d,$raw)
    }
}

$result = @($cases | ForEach-Object { Get-Case $_ })
# Distress occurs in P3. These are marketable-asset and creditor claims, USD millions at distress.
$distressUpstream = 3300d
$distressJointEV = 1560d
$distressJointDebt = 1692d
$distressParentDebt = $parentOpeningDebt
$distressPriority = 170d
$distressJointParent = (1d-$minority)*[math]::Max(0d,$distressJointEV-$distressJointDebt)
$distressResidual = $distressUpstream+$distressJointParent-$distressParentDebt-$distressPriority
$distressDf = (1d+$yield)*(1d+$yield)*(1d+$yield)
$result += [pscustomobject]@{
    Id='G'; Name='Credit Restructuring'; Probability=0.02d; Unfloored=$distressResidual/$distressDf/$shares
    Value=[math]::Max(0d,$distressResidual)/$distressDf/$shares
}
[decimal]$weighted = 0
[decimal]$totalProbability = 0
foreach ($x in $result) { $weighted += $x.Value*$x.Probability; $totalProbability += $x.Probability }
if ($totalProbability -ne 1d) { throw 'Outcome probabilities must total 1.' }
$summary = [pscustomobject]@{
    Outcomes=$result; Weighted=$weighted; Date=$valuationDate; Rate=$yield; Growth=$p.Growth
    L=$leverage; Shares=$shares; Excess=$excess; OtherNet=$otherNetOperating; MinimumCash=$minimumCash
    OpeningFixed=$openingFixed; OpeningNwc=$openingNwc; OpeningDeferred=$openingDeferred
}
if ($Objects) { $summary; return }
'R={0:P4}, g={1:P2}, L={2:P6}, equity/share={3:F2}' -f $yield,$p.Growth,$leverage,$weighted
$result | Select-Object Id,Name,Probability,@{n='Unfloored';e={'{0:F3}' -f $_.Unfloored}},@{n='Value';e={'{0:F3}' -f $_.Value}} | Format-Table -AutoSize

