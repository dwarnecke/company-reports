$ErrorActionPreference = 'Stop'

# Primary source inputs in USD millions, independently transcribed.
# Row columns: FY2025, 9M2026, 9M2025. Bloom 10-K pp. 83/88, 10-Q pp. 4/8 and Note 10.
$filed = [ordered]@{
    Product=@(1531.281,2662.371,892.794)
    Installation=@(204.068,161.764,136.796)
    Service=@(228.295,198.459,166.604)
    Power=@(60.350,29.662,50.117)
    Revenue=@(2023.994,3052.256,1246.311)
    Gross=@(587.400,998.220,347.505)
    EBIT=@(72.802,479.876,-14.727)
    NetConsolidated=@(-87.140,521.523,-88.566)
    NetCommon=@(-88.434,517.214,-89.526)
    DA=@(50.566,40.830,37.382)
    Capex=@(56.759,231.310,33.805)
    SBC=@(145.015,173.515,100.532)
    SBCcashflow=@(139.406,157.641,96.593)
    AffiliateCash=@(36.491,26.577,24.570)
    Research=@(185.993,179.868,130.104)
    CFO=@(113.949,272.895,-304.124)
}
$workingCashMovements = @(
    @(-35.525,-96.024,-119.212,27.172,-3.601,110.911,3.454,80.337,-142.605,-11.092,-0.251,-33.447,2.598),
    @(-264.825,-618.002,-285.458,-82.697,-128.439,285.086,50.254,248.149,610.565,-274.668,-0.221,-25.699,0.469),
    @(-75.681,-113.722,-179.162,34.409,1.461,76.175,-1.877,27.723,-198.100,1.728,-0.144,-25.235,1.188)
)
$cashRate10y=[decimal]0.0493
$erp=[decimal]0.0441
$baseRate=$cashRate10y+$erp
$valuationDate=[datetime]'2026-11-30'
$probability=[ordered]@{ A=[decimal]0.35; B=[decimal]0.40; C=[decimal]0.15; D=[decimal]0.05; E=[decimal]0.05 }
# Q3 cover and Note 10 plus the November 16 Form 144 transaction reference.
$issuedShares=[decimal]295.656689
$unitAwards=[decimal]9.319315
$options=[decimal]4.979585
$optionStrike=[decimal]15.44
$transactionValue=[decimal]919051.33
$transactionShares=[decimal]5148
$transactionPrice=$transactionValue/$transactionShares
$commonShares=$issuedShares+$unitAwards+$options*(1-$optionStrike/$transactionPrice)

# September balance sheet, Notes 4, 6, 8, 9 and 11.
$cash=[decimal]2486.702
$restricted=[decimal]21.444
$local=[decimal]18.662
$localLoan=[decimal]2.950
$cashReserve=[decimal]250
$bookEquity=[decimal]1963.110
$noncontrolling=[decimal]30.233
$bookNoteDebt=[decimal]2476.449
$principalNoteDebt=[decimal]2525.721
$financialLeases=[decimal]4.619
$managedContractPV=[decimal]35.694
$managedBooked=[decimal]184.995
$billed=[decimal]634.743
$unbilled=[decimal]792.833+[decimal]65.813
$inventories=[decimal]927.670+[decimal]95.743+[decimal]21.867+[decimal]178.244+[decimal]327.014
$payable=[decimal]493.033+[decimal]70.267+[decimal]479.782-[decimal]1.387
$customerFunding=[decimal]278.985+[decimal]475.395
$fixedAssets=[decimal]539.726
$oracleBalance=[decimal]90.967+[decimal]215.533
$equityMethodAssets=[decimal]28.236
$otherAssets=[decimal]99.947+$restricted+[decimal]372.115-[decimal]327.014
$otherLiabilities=[decimal]120.531+[decimal]20.062+[decimal]8.974-[decimal]3.232+$managedBooked-$managedContractPV

# Forecast conventions and shared judgments as stated in Model.
$guideMid=[decimal]4500
$quarterInstall=[decimal]100
$quarterService=[decimal]79
$quarterPower=[decimal]11
$quarterLeaseOracle=[decimal]45
$quarterPrice=[decimal]3
$quarterGM=[decimal[]]@(0.38,0,0.19,0.30)
$quarterOpEx=[decimal[]]@(64,58,78)
$quarterCapex=[decimal]170
$quarterDepreciation=[decimal]15
$stubWc=[decimal]105
$stubJV=[decimal]8
$stubInterest=[decimal]1
$stubTax=[decimal]0.02
$excessYield=[decimal]0.035
$steadyTax=[decimal]0.25
$taxableUS=[decimal]0.90
$openingLosses=[decimal[]]@(450,1000)
$creditPool=[decimal]25
$homeYears=8
$minorityPct=[decimal]0.0014
$openingFleet=[decimal]2550
$annualPower=[decimal]39
$powerRetention=[decimal]0.92
$existingCost=[decimal]6
$revolverCost=[decimal]0.0668
$freezeAfter=@{ A=3; B=2; C=6; D=7 }
$coverageThreshold=[decimal]3
$leverageThreshold=[decimal]3.25
$auditedAFadeYear=4
$auditedAReturn=[decimal]0 # Zero means use the applicable discount rate.
$distressWhen=4
$distressUse=[decimal]1650
$distressRecoveries=[decimal[]]@(0.70,0.35,0.30,0.45,0.50)
$distressTradePct=[decimal]0.85
$distressCustomerPct=[decimal]0.40
$distressPriority=[decimal]125

# Copy-free input reuse: read only the literal forecast-driver dictionary.
# No Model functions, formulas, schedules, or results are invoked.
$driverFile=Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens=$null
$parseErrors=$null
$syntax=[System.Management.Automation.Language.Parser]::ParseFile($driverFile,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Could not parse Model input file.' }
$inputNode=$syntax.Find({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and $node.Left.Extent.Text -eq '$paths'
},$false)
if ($null -eq $inputNode) { throw 'Missing forecast driver dictionary.' }
$drivers=& ([scriptblock]::Create($inputNode.Right.Extent.Text))

function Sum-Decimal($values) {
    $sum=[decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Discount-Factor([decimal]$rate,[int]$n) {
    $acc=[decimal]1
    for ($i=0; $i -lt $n; $i++) { $acc *= 1+$rate }
    return $acc
}

if ([decimal]121/(Discount-Factor 0.10 2) -ne [decimal]100) { throw 'Known discount test failed.' }
if ((Sum-Decimal $probability.Values) -ne [decimal]1) { throw 'Probability sum is not one.' }

$ttm=[ordered]@{}
foreach ($key in $filed.Keys) {
    $ttm[$key]=[decimal]$filed[$key][0]+[decimal]$filed[$key][1]-[decimal]$filed[$key][2]
}
$wcBridge=[decimal[]]@(
    (-(Sum-Decimal $workingCashMovements[0][0..8])-(Sum-Decimal $workingCashMovements[1][0..8])+(Sum-Decimal $workingCashMovements[2][0..8])),
    (-(Sum-Decimal $workingCashMovements[0][0..10])-(Sum-Decimal $workingCashMovements[1][0..10])+(Sum-Decimal $workingCashMovements[2][0..10])),
    (-(Sum-Decimal $workingCashMovements[0])-(Sum-Decimal $workingCashMovements[1])+(Sum-Decimal $workingCashMovements[2]))
)
if ($ttm.Product+$ttm.Installation+$ttm.Service+$ttm.Power -ne $ttm.Revenue) { throw 'Trailing category revenue does not reconcile.' }

$septExcess=$cash-$cashReserve-$local
$bookDebt=$bookNoteDebt+$financialLeases+$managedContractPV
$bookOpCapital=$bookEquity+$bookDebt-$septExcess
$leverage=$bookDebt/$bookOpCapital
$fundedPrincipal=$principalNoteDebt+$financialLeases+$managedContractPV-$localLoan
$opCash=$cashReserve+$local-$localLoan

$quarterSales=$guideMid-[decimal]$filed.Revenue[1]
$quarterNetProduct=$quarterSales-$quarterInstall-$quarterService-$quarterPower
$quarterGrossSales=[decimal[]]@(($quarterNetProduct+$quarterLeaseOracle),$quarterInstall,$quarterService,$quarterPower)
$quarterGP=-$quarterLeaseOracle
foreach ($j in 0..3) { $quarterGP+=$quarterGrossSales[$j]*$quarterGM[$j] }
$quarterEbit=$quarterGP-(Sum-Decimal $quarterOpEx)
$pretaxOctNov=$quarterEbit*[decimal]2/3-$stubInterest
$octNovNi=$pretaxOctNov*(1-$stubTax)-$quarterSales*[decimal]2/3*$minorityPct
$octNovDa=($quarterDepreciation+$quarterLeaseOracle)*[decimal]2/3
$octNovOwner=$octNovNi+$octNovDa-$quarterCapex*[decimal]2/3-$stubWc-$stubJV
$startExcess=$septExcess+$octNovOwner+$septExcess*$excessYield/6*(1-$stubTax)
$startWc=$billed+$unbilled+$inventories-$payable-$customerFunding+$stubWc
$startPpe=$fixedAssets+($quarterCapex-$quarterDepreciation)*[decimal]2/3
$startOracle=$oracleBalance-$quarterLeaseOracle*[decimal]2/3
$startAffiliate=$equityMethodAssets+$stubJV
$openingCapital=$opCash+$startWc+$startPpe+$startOracle+$startAffiliate+$otherAssets-$otherLiabilities
$openingEquity=$bookEquity-$septExcess-($principalNoteDebt-$bookNoteDebt)+$octNovNi-$octNovOwner
if ([math]::Abs($openingCapital-$fundedPrincipal-$openingEquity) -gt [decimal]0.000001) {
    throw 'Opening funding and operating assets do not reconcile.'
}

function Estimate-Tax([decimal]$pretax, $carry, [int]$year) {
    if ($pretax -lt 0) { $carry.Limited-=$pretax*$taxableUS }
    $taxable=[math]::Max([decimal]0,$pretax)
    $domesticProfit=$taxable*$taxableUS
    $old=[math]::Min($carry.Legacy,$domesticProfit)
    $limited=[math]::Min($carry.Limited,($domesticProfit-$old)*[decimal]0.80)
    $carry.Legacy-=$old
    $carry.Limited-=$limited
    $preCredit=$taxable*$steadyTax-($old+$limited)*[decimal]0.23
    $credit=[math]::Min($carry.Credits,$preCredit*[decimal]0.50)
    $carry.Credits-=$credit
    if ($year -eq $homeYears) { $carry.Legacy=[decimal]0; $carry.Credits=[decimal]0 }
    return $preCredit-$credit
}

function Rebuild-Path($d,[decimal]$rate,[decimal]$premiumReturn,[int]$freezeYear,[bool]$noDraw,[bool]$covenantAddbacks) {
    $n=10
    $g=[decimal]$d.G
    $r11=$rate
    $rCapex=$baseRate
    if ($premiumReturn -gt 0) { $r11=$premiumReturn; $rCapex=$premiumReturn }
    $rows=@()
    $fleet=$openingFleet
    $wc=$startWc; $debt=$fundedPrincipal; $equity=$openingEquity
    $capital=$openingCapital; $machinery=$startPpe; $paidOracle=$startOracle; $partnerships=$startAffiliate
    $returnRate=$cashRate10y+[decimal]$d.RefiSpread
    $carry=@{ Legacy=$openingLosses[0]; Limited=$openingLosses[1]; Credits=$creditPool }
    $totalPV=[decimal]0; $maximumResidual=[decimal]0
    $startingInterest=$existingCost
    for ($i=0; $i -lt $n; $i++) {
        $y=$i+1
        $p=[decimal]$d.Price[$i]*[decimal]$d.MW[$i]
        $install=$p*[decimal]$d.Install[$i]
        $power=$annualPower*(Discount-Factor ($powerRetention-1) $i)
        $mw=[decimal]$d.MW[$i]
        if ($i -eq 0) { $mw=($mw*11+$quarterGrossSales[0]/$quarterPrice*4)/12 }
        $fleetUpdate=$mw*[decimal]$d.Attach-$fleet*[decimal]$d.Retire
        $service=($fleet+$fleetUpdate/2)*[decimal]$d.ServiceFee
        $fleet+=$fleetUpdate
        $oracleThisYear=[decimal]$d.Oracle[$i]
        $grossRates=[decimal[]]@($d.PM[$i],$d.IM[$i],$d.SM[$i],0.30)
        $expenseRates=[decimal[]]@($d.RD[$i],$d.Sales[$i],$d.GA[$i])
        $revenueByType=[decimal[]]@($p,$install,$service,$power)
        $salesPlan=(Sum-Decimal $revenueByType)-$oracleThisYear
        $gross=-$oracleThisYear
        $opex=[decimal[]]@(
            ($salesPlan*$expenseRates[0]),
            ($salesPlan*$expenseRates[1]),
            ($salesPlan*$expenseRates[2])
        )
        if ($i -eq 0) {
            $oracleIn2027=$oracleThisYear-$quarterLeaseOracle/3
            $rev2027=(Sum-Decimal $revenueByType)*[decimal]11/12-$oracleIn2027
            $gross=$quarterGP/3-$oracleIn2027
            foreach ($j in 0..3) {
                $gross+=$revenueByType[$j]*[decimal]11/12*$grossRates[$j]
                $revenueByType[$j]=($revenueByType[$j]*11+$quarterGrossSales[$j]*4)/12
            }
            foreach ($j in 0..2) { $opex[$j]=$rev2027*$expenseRates[$j]+$quarterOpEx[$j]/3 }
            $salesPlan=$quarterSales/3+$rev2027
        } else {
            foreach ($j in 0..3) { $gross+=$revenueByType[$j]*$grossRates[$j] }
        }
        $revenueByType[0]-=$oracleThisYear
        if ([math]::Abs((Sum-Decimal $revenueByType)-$salesPlan) -gt [decimal]0.000001) { throw 'Projected revenue composition does not add.' }
        $ebit=$gross-(Sum-Decimal $opex)
        $tradeAR=[decimal]$d.AR[$i]; $inventory=[decimal]$d.Inventory[$i]
        $supplyPay=[decimal]$d.Pay; $customerPay=[decimal]$d.Deposit
        $capexRatio=[decimal]$d.Capex[$i]; $daRatio=[decimal]$d.DA[$i]; $jvRatio=[decimal]$d.JV[$i]
        if ($i -eq 9) {
            $revenue11=$salesPlan*(1+$g)
            $targetInvestment=$ebit*(1+$g)*(1-$steadyTax)*$g/$rCapex
            $wcIncrease=($tradeAR+$inventory-$supplyPay-$customerPay)*$salesPlan*$g
            $capexRatio=$daRatio+($targetInvestment-$wcIncrease)/$revenue11-$jvRatio
        }
        if ($freezeYear -gt 0 -and $y -gt $freezeYear) {
            $beforeFade=$rows[$freezeYear-1]
            $ebit=$beforeFade.Margin*$salesPlan
            $tradeAR=$beforeFade.AR
            $inventory=$beforeFade.Inventory
            $supplyPay=$beforeFade.Pay
            $customerPay=$beforeFade.Deposit
            $capexRatio=$beforeFade.CapexRatio
            $daRatio=$beforeFade.DARatio
        }
        $workingAssets=($tradeAR+$inventory)*$salesPlan
        $workingLiabilities=($supplyPay+$customerPay)*$salesPlan
        $newWc=$workingAssets-$workingLiabilities
        $capex=$salesPlan*$capexRatio
        $depreciation=$salesPlan*$daRatio
        if ($i -eq 0) {
            $capex=$rev2027*$capexRatio+$quarterCapex/3
            $depreciation=$rev2027*$daRatio+$quarterDepreciation/3
        }
        $netJV=$salesPlan*$jvRatio
        $increment=$newWc-$wc+$capex-$depreciation-$oracleThisYear+$netJV
        $previousDraw=$debt-$fundedPrincipal
        $interest=$startingInterest+$previousDraw*$revolverCost
        if ($i -eq 3) {
            $interest=($startingInterest*350+$fundedPrincipal*$returnRate*15)/365+$previousDraw*$revolverCost
        } elseif ($i -gt 3) {
            $interest=$fundedPrincipal*$returnRate
        }
        $tax=Estimate-Tax ($ebit-$interest) $carry $y
        $net=$ebit-$interest-$tax-$salesPlan*$minorityPct
        $stockCompensation=$salesPlan*[decimal]$d.SBC[$i]
        $creditEarnings=$ebit
        if ($covenantAddbacks) {
            # Exclude cash offsets and use ordinary D&A only for a conservative estimate.
            $creditEarnings+=$depreciation+$stockCompensation
        }
        $nextDraw=[decimal]0
        if (-not $noDraw -and $i -lt 3) {
            $maxByInterest=($creditEarnings/$coverageThreshold-$startingInterest)/$revolverCost
            $capacity=[math]::Min([decimal]$d.LenderCap,[math]::Min($creditEarnings*$leverageThreshold,$maxByInterest))
            $nextDraw=[math]::Max([decimal]0,[math]::Min($capacity,$previousDraw+$increment*$leverage))
        }
        $newDebt=$fundedPrincipal+$nextDraw
        $netBorrow=$newDebt-$debt
        $owner=$net-$increment+$netBorrow
        $pv=$owner/(Discount-Factor $rate $y)
        $totalPV+=$pv
        $machinery+=$capex-$depreciation
        $paidOracle-=$oracleThisYear
        $partnerships+=$netJV
        $equity+=$net-$owner
        $capital+=$increment
        $assets=$opCash+$workingAssets+$machinery+$paidOracle+$partnerships+$otherAssets
        $liabilities=$workingLiabilities+$otherLiabilities+$newDebt
        $residual=[math]::Max([math]::Abs($assets-$liabilities-$equity),[math]::Abs($capital+$workingLiabilities+$otherLiabilities-$assets))
        $maximumResidual=[math]::Max($maximumResidual,$residual)
        $rows+=[pscustomobject]@{
            Year=$y; Date=$valuationDate.AddYears($y); Revenue=$salesPlan; EBIT=$ebit; Margin=$ebit/$salesPlan
            NI=$net; Interest=$interest; Tax=$tax; Oracle=$oracleThisYear; Gross=$gross; SBC=$stockCompensation
            Capex=$capex; DA=$depreciation+$oracleThisYear; Wc=$newWc; WcUse=$newWc-$wc
            JV=$netJV; Borrow=$netBorrow; Owner=$owner; PV=$pv; Assets=$assets
            OpLiab=$workingLiabilities+$otherLiabilities; Debt=$newDebt; Common=$equity-$noncontrolling
            CapexRatio=$capex/$salesPlan; DARatio=$depreciation/$salesPlan; LenderEarnings=$creditEarnings
            Draw=$nextDraw
            AR=$tradeAR; Inventory=$inventory; Pay=$supplyPay; Deposit=$customerPay
        }
        $wc=$newWc; $debt=$newDebt
    }
    if ($maximumResidual -gt [decimal]0.000001 -or [math]::Abs($paidOracle) -gt [decimal]0.000001) {
        throw 'Operating balance sheet failed.'
    }
    $end=$rows[-1]
    $sales11=$end.Revenue*(1+$g)
    $operatingAfterTax=$end.EBIT*(1+$g)*(1-$steadyTax)
    $terminalNet=$operatingAfterTax-$fundedPrincipal*$returnRate*(1-$steadyTax)-$sales11*$minorityPct
    $termInvestment=$operatingAfterTax*$g/$r11
    $terminalOwner=$terminalNet-$termInvestment
    $terminal=$terminalOwner/($rate-$g)
    $terminalPV=$terminal/(Discount-Factor $rate $n)
    $fair=($totalPV+$terminalPV+$startExcess)/$commonShares
    $termOther=$termInvestment-$sales11*($end.CapexRatio-$end.DARatio)-$end.Wc*$g
    if (($rate -eq $baseRate) -and ($freezeYear -eq 0) -and ([math]::Abs($termOther-$sales11*[decimal]$d.JV[9]) -gt [decimal]0.000001)) {
        throw 'Steady-state line items fail the NOPAT investment constraint.'
    }
    $growth10=$end.Revenue/$rows[-2].Revenue-1
    if ([math]::Abs($growth10-$g) -gt [decimal]0.02) { throw 'Fade endpoint growth outside stated tolerance.' }
    return [pscustomobject][ordered]@{
        Rows=$rows; PVYears=$totalPV; PVTerminal=$terminalPV; TV=$terminal; Raw=$fair
        Price=[math]::Max([decimal]0,$fair); R=$r11; ReinvestFraction=$g/$r11; NOPAT11=$operatingAfterTax
        NI11=$terminalNet; Invest11=$termInvestment; Other11=$termOther; Owner11=$terminalOwner
        Growth10=$growth10; Margin10=$end.Margin; Capex10=$end.CapexRatio; MaxBSResidual=$maximumResidual
    }
}

function Rebuild-Distress([decimal]$rate) {
    $assetValues=[decimal[]]@($billed,$unbilled,$inventories,$fixedAssets,$equityMethodAssets)
    $cashAtEvent=[math]::Max([decimal]0,$startExcess+$cashReserve-$distressUse)
    $proceeds=$cashAtEvent
    foreach ($j in 0..4) { $proceeds+=$assetValues[$j]*$distressRecoveries[$j] }
    $claims=$fundedPrincipal+$payable*$distressTradePct+$customerFunding*$distressCustomerPct+$distressPriority
    $preFloor=($proceeds-$claims)/(Discount-Factor $rate $distressWhen)/$commonShares
    [pscustomobject]@{ Gross=$proceeds; Claims=$claims; Raw=$preFloor; Price=[math]::Max([decimal]0,$preFloor) }
}

$reproduced=[ordered]@{}
$corrected=[ordered]@{}
$original=[ordered]@{ A=[decimal]103.6995; B=[decimal]35.6897; C=[decimal]21.7724; D=[decimal]21.9340; E=[decimal]0 }
'Original independent reproduction'
$ttm.GetEnumerator() | Format-Table -AutoSize
'Working-capital investment, core/broad/full: '+($wcBridge -join ' / ')
'Rate {0} | Probability {1} | Q4 revenue {2} | Q4 EBIT {3} | Oct-Nov owner cash {4} | Excess {5:0.000000} | L {6:0.000000%}' -f $baseRate,(Sum-Decimal $probability.Values),$quarterSales,$quarterEbit,$octNovOwner,$startExcess,$leverage
foreach ($id in @('A','B','C','D')) {
    $source=$drivers[$id]
    $oldR=[decimal]$source.MoatReturn
    $reproduced[$id]=Rebuild-Path $source $baseRate $oldR 0 $false $false
    $check=$reproduced[$id]
    if ([math]::Abs($original[$id]-$check.Price) -gt [decimal]0.000052) { throw "Original $id does not reproduce." }
    'ID {0} | Period1 rev {1:0.000} | Period1 owner {2:0.000} | PV years {3:0.000} | PV term {4:0.000} | Value {5:0.000000} | P11 NOPAT {6:0.000} | P11 net inv {7:0.000} | Max BS diff {8}' -f $id,$check.Rows[0].Revenue,$check.Rows[0].Owner,$check.PVYears,$check.PVTerminal,$check.Price,$check.NOPAT11,$check.Invest11,$check.MaxBSResidual
    '  original 1/2-10 growth '+(($check.Rows | Select-Object -Skip 1 | ForEach-Object { '{0:0.000}' -f $_.Revenue }) -join ', ')
}
$reproduced.E=Rebuild-Distress $baseRate
'E gross {0:0.000} | claims {1:0.000} | raw value {2:0.000000} | floored {3:0.00}' -f $reproduced.E.Gross,$reproduced.E.Claims,$reproduced.E.Raw,$reproduced.E.Price

'Corrected valuation'
foreach ($id in @('A','B','C','D')) {
    $source=$drivers[$id]
    $newR=[decimal]$source.MoatReturn
    $preFade=$freezeAfter[$id]
    if ($id -eq 'A') {
        $newR=$auditedAReturn
        $preFade=$auditedAFadeYear
    }
    $corrected[$id]=Rebuild-Path $source $baseRate $newR 0 $false $true
    $line=$corrected[$id]
    $lower=Rebuild-Path $source ($baseRate-[decimal]0.01) $newR 0 $false $true
    $upper=Rebuild-Path $source ($baseRate+[decimal]0.01) $newR 0 $false $true
    $unfunded=Rebuild-Path $source $baseRate $newR 0 $true $true
    $frozen=Rebuild-Path $source $baseRate $newR $preFade $false $true
    $originalFreeze=Rebuild-Path $source $baseRate ([decimal]$source.MoatReturn) $freezeAfter[$id] $false $false
    'ID {0} | Value {1:0.000000} | -100 {2:0.000000} | +100 {3:0.000000} | No new debt {4:0.000000} | Freeze {5}: {6:0.000000} | Old freeze {7:0.000000}' -f $id,$line.Price,$lower.Price,$upper.Price,$unfunded.Price,$preFade,$frozen.Price,$originalFreeze.Price
    '  P10 EBIT margin {0:0.00%} growth {1:0.00%} capex / rev {2:0.000%}; P11 Invest {3:0.000} OCF {4:0.000} TV {5:0.000} | P10 capex {6:0.000} owner {7:0.000} | PV years {8:0.000} TV {9:0.000}' -f $line.Margin10,$line.Growth10,$line.Capex10,$line.Invest11,$line.Owner11,$line.TV,$line.Rows[-1].Capex,$line.Rows[-1].Owner,$line.PVYears,$line.PVTerminal
    $early=$line.Rows[0]; $late=$line.Rows[-1]; $lag=$line.Rows[-2]
    '  EBIT per added revenue P1 to P10 {0:0.00%}, P9 to P10 {1:0.00%}; P10 ending assets {2:0.000} operating liabilities {3:0.000} common equity {4:0.000}' -f (($late.EBIT-$early.EBIT)/($late.Revenue-$early.Revenue)),(($late.EBIT-$lag.EBIT)/($late.Revenue-$lag.Revenue)),$late.Assets,$late.OpLiab,$late.Common
    '  Effect on weighted base {0:+0.000000;-0.000000;0.000000}' -f (($line.Price-$reproduced[$id].Price)*$probability[$id])
    if ($id -eq 'A') {
        $beforeFadeCorrection=Rebuild-Path $source $baseRate $newR $freezeAfter[$id] $false $true
        '  Freeze at period {0} with corrected R: {1:0.000000}' -f $freezeAfter[$id],$beforeFadeCorrection.Price
    }
    if ($id -eq 'D') {
        '  Revised downside lending and owner cash'
        foreach ($row in ($line.Rows | Select-Object -First 4)) {
            '  P{0} covenant proxy {1:0.000}, interest {2:0.000}, NI {3:0.000}, closing draw {4:0.000}, net borrowing {5:0.000}, owner cash {6:0.000}' -f $row.Year,$row.LenderEarnings,$row.Interest,$row.NI,$row.Draw,$row.Borrow,$row.Owner
        }
    }
}
$corrected.E=$reproduced.E
$oldWeighted=[decimal]0; $newWeighted=[decimal]0
foreach ($id in $probability.Keys) {
    $oldWeighted+=$probability[$id]*$reproduced[$id].Price
    $newWeighted+=$probability[$id]*$corrected[$id].Price
}
'Weighted original {0:0.000000}, corrected {1:0.000000}, change {2:+0.000000;-0.000000;0.000000}' -f $oldWeighted,$newWeighted,($newWeighted-$oldWeighted)
