$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Independent engine. Use the earlier input assumptions, with no model calculation or schedules imported.
# Audit changes are evaluated as successive switches so their effects telescope.
$revisedTreasury = [decimal]0.0498
$newCaseInputs = [ordered]@{
    ID='H'; Name='Fuel Cell Price War'; Probability=.05; Size5=7600; Size10=9000
    # After the P4 refinancing, retreat from thin-margin projects and defer capacity additions.
    MW=@(1775,2210,1840,2020,2350,2420,2470,2490,2510,2540)
    Price=@(3130,2970,2570,2460,2380,2340,2310,2290,2270,2280)
    UnitCost=@(1940,1750); FactoryFixed=@(205,255); RnD=@(288,.045); Sales=@(250,.047); GA=@(295,.044); Sbc=@(.047,.030)
    InstallKW=@(145,88); ServiceGM=@(.18,.20); ServiceAttach=.82; ServiceSurvival=.92; DC=.67; DCSurvival=.89; PowerMWh=295000
    ReceivableDays=@(52,46); ContractRatio=@(.170,.122); InventoryDays=@(148,116); VendorRatio=@(.118,.075); APDays=@(69,64); DepositRatio=@(.155,.118)
    FactoryCost=.29; SteadyCapex=.027; JVRate=.0024; Spread=.029; MatureDebtCap=2.05; Trough=3; DelayWc=.03; FailCost=0; RSpread=0.0
}

function Mix($bounds,[double]$fraction) {
    $bounds[0]*(1-[Math]::Min(1.0,$fraction)) + $bounds[1]*[Math]::Min(1.0,$fraction)
}

function Sum($seq) { ($seq | Measure-Object -Sum).Sum }

function Test-Balance([double]$difference,[string]$testName) {
    if ([Math]::Abs($difference) -gt 0.00001) { throw "Failed reconciliation $testName`: $difference" }
}

$s = $filedBalance
$q4Elapsed = ($asOf-$filedDate).Days / ($fiscalEnd-$filedDate).Days
$stub = 1-$q4Elapsed
$fy27Weight = ($asOf.AddYears(1)-$fiscalEnd).Days/365
$q4Revenue = $fiscal26Revenue-$nineMonthRevenue
$q4Service = $q4Revenue-$q4ReportedProduct-$q4Install-$q4Power
$q4CashBridge = $q4ReportedEbit-$q4Taxes-$q4Interest-$q4Minority+$q4DA+$q4SBC+$q4OracleAmort+$q4WcRelease
$cashOnDate = $s.Cash+$q4Elapsed*($q4CashBridge-$q4Capex-$q4JVFunding-$q4FinancingPay)-$q4DebtPay
$nonoperating = $cashOnDate-$minimumCash+$optionProceeds
$bookDebt = $s.BookLoans+$s.LeaseFundingPV+$s.FinanceLease
$marginalDebt = $bookDebt/($bookDebt+$s.BookEquity-$s.Cash+$minimumCash)
$opFixedAsset = $s.Restricted+$s.OtherLT+$s.OperatingROU
$opFixedLiability = $s.OpLease+$s.OtherLiability-$s.NonCurrentFinanceLease+$s.DeferredJV+$s.BookFinance-$s.LeaseFundingPV
$firstWC = $minimumCash+$s.AR+$s.Contract-$q4WcRelease*$q4Elapsed+$s.Inventory+$s.CurrentPrepay+$s.LongVendor+$s.DeferredCost-$s.AP-($s.Accrual-$s.CurrentFinanceLease+$s.Warranty)-$s.Deposits
$firstPPE = $s.PPandE+($q4Capex-$q4DA)*$q4Elapsed
$firstJV = $s.JV+$q4JVFunding*$q4Elapsed
$firstLease = $s.LeaseFundingPV+$s.FinanceLease-$q4FinancingPay*$q4Elapsed
$firstDebt = $s.FaceLoans-$q4DebtPay+$firstLease
$firstEquity = $opFixedAsset-$opFixedLiability+$firstWC+$firstPPE+$firstJV-$firstDebt

function Build-Operating($case) {
    $n = $case.MW.Count
    $endingFleet = $initialServiceFleet
    $endingDC = $initialDataFleet
    $previousSaleMW = 1200
    $plantMW = $initialFactory
    $precedingPeak = -1.0
    $incrementalStress = 0.0
    $periods = for ($y=1; $y -le $n; $y++) {
        $index=$y-1
        $step=$index/($n-1)
        $scaleYears=7.5
        if ($case.ID -eq 'B') { $scaleYears=14 }
        $efficiency=$index/$scaleYears
        $accepted=[double]$case.MW[$index]
        $asp=[double]$case.Price[$index]
        $addMW = $dcEnablement*(.8*$accepted+.2*$previousSaleMW)
        $survive = $case.ServiceSurvival
        $surviveDC = $case.DCSurvival
        if ($case.ID -eq 'F' -and $y -in 3,4) { $survive -= .09; $surviveDC -= .17 }
        $liveAtYearStart = $endingFleet
        $endingFleet = $liveAtYearStart*$survive+$addMW
        $endingDC = $endingDC*$surviveDC+$addMW*$case.DC
        $serviceSales = .5*($liveAtYearStart+$endingFleet)*$case.ServiceAttach*$servicePrice*[Math]::Pow(1.014,$index)/1000

        $productSales = $accepted*$asp/1000
        $installation = $accepted*(Mix $case.InstallKW $efficiency)/1000
        $electric = $case.PowerMWh*$powerPrice*[Math]::Pow(.98*1.02,$index)/1e6
        $directCost = Mix $case.UnitCost $efficiency
        $productCost = $accepted*$directCost/1000+(Mix $case.FactoryFixed $step)
        $installationCost = $installation/$installExecution
        $serviceCost = $serviceSales*(1-(Mix $case.ServiceGM $efficiency))
        if ($case.FailCost -gt 0) { $serviceCost += $case.FailCost * @(0,.15,1,.66,.36,.18,.10,.05,0,0)[$index] }
        $electricCost = .74*$electric
        if ($y -eq 1) {
            $productSales = $fy27Weight*$productSales + $stub*($q4ReportedProduct+$q4OracleAmort)
            $installation = $fy27Weight*$installation + $stub*$q4Install
            $serviceSales = $fy27Weight*$serviceSales + $stub*$q4Service
            $electric = $fy27Weight*$electric + $stub*$q4Power
            $productCost = $fy27Weight*$productCost + $stub*.653*$q4ReportedProduct
            $installationCost = $fy27Weight*$installationCost + $stub*1.03*$q4Install
            $serviceCost = $fy27Weight*$serviceCost + $stub*.818*$q4Service
            $electricCost = $fy27Weight*$electricCost + $stub*.74*$q4Power
        }
        $salesTotal = $productSales+$installation+$serviceSales+$electric
        $expenseScale = [Math]::Max(.75,$salesTotal/6000)
        $overheadAction=1.0
        if ($y -gt 3 -and $case.ID -in 'C','D','E','F','H') { $overheadAction=.94 }
        $oldSbc = .038*$salesTotal
        $sbc = (Mix $case.Sbc $efficiency)*$salesTotal
        $sbcChange = $sbc-$oldSbc
        $opex = @{}
        $costBases = @(@('RD',$case.RnD,.48,.25),@('Sales',$case.Sales,.56,.22),@('GA',$case.GA,.53,.35))
        foreach ($rule in $costBases) {
            $costBase = $rule[1]
            $early = $costBase[0]*[Math]::Pow($expenseScale,$rule[2])*$overheadAction
            $opex[$rule[0]] = (Mix @($early,($costBase[1]*$salesTotal)) $efficiency)+$rule[3]*$sbcChange
        }
        $laterCharge = $cycleDrawdown*(1+$cycleRecoveryCarry)/$normalizedCycleLength*[Math]::Min(1.0,[Math]::Max(0.0,($y-5)/4.0))*$salesTotal
        $productCost += .18*$sbcChange+$laterCharge
        $income = $salesTotal-$productCost-$installationCost-$serviceCost-$electricCost-(Sum $opex.Values)
        if ($y -lt $case.Trough) { $precedingPeak=[Math]::Max($precedingPeak,$income/$salesTotal) }
        $oneTime=0.0
        if ($y -eq $case.Trough) {
            $incrementalStress = [Math]::Max(0.0,$income-($precedingPeak-$cycleDrawdown)*$salesTotal)
            $oneTime = $incrementalStress
        }
        if ($y -eq ($case.Trough+1)) { $oneTime = $cycleRecoveryCarry*$incrementalStress }
        $productCost += $oneTime
        $income -= $oneTime
        $lastPlant = $plantMW
        $plantMW = [Math]::Max($plantMW,$accepted/$assetUtilization)
        $capexExpansion=($plantMW-$lastPlant)*$case.FactoryCost
        $previousSaleMW=$accepted
        $oracle=0.0
        if ($y -le $oracleAmortSchedule.Count) { $oracle=$oracleAmortSchedule[$index] }
        if ($y -eq 1) { $oracle+=$stub*$q4OracleAmort }
        [pscustomobject]@{Y=$y; Rev=$salesTotal; Product=$productSales; Install=$installation; Service=$serviceSales; Power=$electric
           PC=$productCost; IC=$installationCost; SC=$serviceCost; EC=$electricCost; RD=$opex.RD; Sales=$opex.Sales; GA=$opex.GA
           EBIT=$income; Margin=$income/$salesTotal; Oracle=$oracle; SBC=$sbc; MW=$accepted; ASP=$asp; CostKW=$directCost
           Expansion=$capexExpansion; Fleet=$endingFleet; LiveDC=$endingDC; Capacity=$plantMW; CycleCost=$laterCharge+$oneTime }
    }
    return $periods
}

function Build-Cash($case,$ops,[double]$discount,[double]$debtTreasury,[bool]$fixTerminal,[bool]$limitTerminalTax,[string]$stress) {
    $last = $ops.Count
    $legacy=$firstLease; $d=$firstDebt; $cheap=$zeroCoupon; $green=$greenPrincipal
    $firmEq=$firstEquity; $ppe=$firstPPE; $wc=$firstWC; $jv=$firstJV
    $oldNol=$federalOldNol; $newNol=$federalNewNol; $state=$stateNol; $interestCarry=0.0
    $coupon=$debtTreasury+$case.Spread
    $peakY=($ops | Sort-Object -Property @{Expression='Margin';Descending=$true}, Y | Select-Object -First 1).Y
    $freeze=$null
    $priorRevenue=$fiscal26Revenue
    $rows = for ($index=0; $index -lt $last; $index++) {
        $o=$ops[$index]; $y=$o.Y; $rev=$o.Rev; $ebit=$o.EBIT
        $ratio=$index/7.0
        $late=0.0
        if ($y -eq $case.Trough) { $late=$case.DelayWc }
        if ($y -eq ($case.Trough+1)) { $late=.4*$case.DelayWc }
        $ca = [ordered]@{
            Cash=[Math]::Max($minimumCash,$openingCashRate*$rev)
            AR=$rev*(Mix $case.ReceivableDays $ratio)/365
            Contract=$rev*((Mix $case.ContractRatio $ratio)+$late)
            Stock=$o.PC*((Mix $case.InventoryDays $ratio)/365+$late)
            Prepaid=$o.PC*(Mix $case.VendorRatio $ratio)+.045*$rev
        }
        $cl = [ordered]@{
            AP=($o.PC+$o.IC+$o.SC+$o.EC)*(Mix $case.APDays $ratio)/365
            Other=$rev*(.105+$case.FailCost/10000*[Math]::Max(0.0,1-[Math]::Abs($y-3)/4))
            Deposits=$rev*(Mix $case.DepositRatio $ratio)
        }
        $da=$firstReplacementSpend*$ppe+.045*$o.Expansion
        $mature=[Math]::Min(1.0,[Math]::Max(0.0,($y-4)/5.0))
        $capex=[Math]::Max(.86*$da+.012*$rev+$o.Expansion,$case.SteadyCapex*$rev*$mature)
        if ($y -eq 1) { $capex=$capex*$fy27Weight+$q4Capex*$stub; $da=$da*$fy27Weight+$q4DA*$stub }
        if ($stress -eq 'Peak' -and $y -eq $peakY) {
            $freeze=@{Margin=$o.Margin;Capex=$capex/$rev;DA=$da/$rev;CA=@{};CL=@{}}
            foreach ($key in $ca.Keys) { $freeze.CA[$key]=$ca[$key]/$rev }
            foreach ($key in $cl.Keys) { $freeze.CL[$key]=$cl[$key]/$rev }
        }
        if ($null -ne $freeze) {
            $ebit=$freeze.Margin*$rev; $capex=$freeze.Capex*$rev; $da=$freeze.DA*$rev
            foreach ($key in @($ca.Keys)) { $ca[$key]=$freeze.CA[$key]*$rev }
            foreach ($key in @($cl.Keys)) { $cl[$key]=$freeze.CL[$key]*$rev }
        }
        $nwc=(Sum $ca.Values)-(Sum $cl.Values)
        $wcUse=$nwc-$wc
        $jvUse=$case.JVRate*$rev
        $capitalUse=$capex-$da+$wcUse+$jvUse
        $netInterest=([Math]::Max(0.0,$d-$cheap-$green-$legacy))*$coupon+$green*$greenCoupon+$legacy*$legacyLeaseRate+$standbyFee
        if ($y -eq 3) { $netInterest += .5*$green*($coupon-$greenCoupon) }
        if ($y -eq 4) { $netInterest += (40/365)*$cheap*$coupon }
        $jvReturn=.035*$jv
        $pretax=$ebit+$jvReturn-$netInterest
        $demandedInterest=$netInterest+$interestCarry
        $taxInterest=[Math]::Min($demandedInterest,[Math]::Max(0.0,.3*($ebit+$da)))
        $interestCarry=$demandedInterest-$taxInterest
        $taxable=$pretax+$netInterest-$taxInterest
        if ($y -eq 5) { $oldNol=[Math]::Max(0.0,$oldNol-175) }
        if ($y -eq 9) { $oldNol=[Math]::Max(0.0,$oldNol-400) }
        $tax=$cashTaxMinimum
        if ($taxable -le 0) {
            $newNol-=$taxable; $state-=$taxable
        } else {
            $usedOld=[Math]::Min($oldNol,$taxable)
            $fedBeforeNew=$taxable-$usedOld
            $usedNew=[Math]::Min($newNol,$newNolLimit*$fedBeforeNew)
            $usedState=[Math]::Min($state,$stateLimit*$taxable)
            $oldNol-=$usedOld; $newNol-=$usedNew; $state-=$usedState
            $tax=[Math]::Max($cashTaxMinimum,$federalTax*($fedBeforeNew-$usedNew)+$otherTax*($taxable-$usedState)-$creditUsed)
        }
        $nci=[Math]::Min(18.0,.0015*$rev)
        $income=$pretax-$tax-$nci
        $gaap=$income-$o.Oracle-(.0055*$rev*[Math]::Max(0.0,1-$index/6.0))-[Math]::Min(12.5,$cheap*.005)
        $borrowing=$marginalDebt*$capitalUse
        if ($borrowing -gt 0) {
            $room=$firstDebt+$revolverLeft-$d
            if ($y -ge 4) {
                $room=[Math]::Min($case.MatureDebtCap*($ebit+$da),$ebit/($minimumInterestCoverage*$coupon))-$d
            }
            $borrowing=[Math]::Min($borrowing,[Math]::Max(0.0,$room))
        }
        $leaseDue=@(17.930,12.270,7.642,5.889,4.063,3,3,3,3,3)[[Math]::Min(9,$index)]
        $payLease=[Math]::Min($leaseDue,$legacy)
        if ($stress -eq 'NoNewBorrowing') { $borrowing=[Math]::Min(0.0,$borrowing)-$payLease }
        if ($y -eq 4) {
            $nextEBIT=$ops[$y].EBIT
            if ($null -ne $freeze) { $nextEBIT=$freeze.Margin*$ops[$y].Rev }
            $maxRollover=[Math]::Max(0.0,$nextEBIT/($minimumInterestCoverage*$coupon))
            $borrowing -= [Math]::Max(0.0,$d+$borrowing-$maxRollover)
        }
        if ($y -eq 3) { $green=0 }
        if ($y -eq 4) { $cheap=0 }
        $legacy-=$payLease
        $borrowing=[Math]::Max($borrowing,$cheap+$green+$legacy-$d)
        $d+=$borrowing
        $owner=$income-$capitalUse+$borrowing
        $firmEq+=$income-$owner
        $ppe+=$capex-$da; $jv+=$jvUse; $wc=$nwc
        $assets=(Sum $ca.Values)+$ppe+$jv+$opFixedAsset
        $liabilities=(Sum $cl.Values)+$opFixedLiability+$d
        Test-Balance ($assets-$liabilities-$firmEq) "$($case.ID) P$y"
        [pscustomobject]@{ID=$case.ID;P=$y;Rev=$rev;Growth=$rev/$priorRevenue-1;EBIT=$ebit;Margin=$ebit/$rev;Income=$income;GAAP=$gaap
            Product=$o.Product;Install=$o.Install;Service=$o.Service;Power=$o.Power;MW=$o.MW;ASP=$o.ASP;SBC=$o.SBC
            PC=$o.PC;IC=$o.IC;SC=$o.SC;EC=$o.EC;RD=$o.RD;Sales=$o.Sales;GA=$o.GA;LiveDC=$o.LiveDC
            Interest=$netInterest;Tax=$tax;NCI=$nci;Pretax=$pretax;JVIncome=$jvReturn;Oracle=$o.Oracle;Capex=$capex;DA=$da;WC=$wcUse;JVUse=$jvUse;Investment=$capitalUse
            Borrowing=$borrowing;Owner=$owner;PV=$owner/[Math]::Pow(1+$discount,$y);NWC=$wc;PPE=$ppe;JV=$jv;Debt=$d
            Cash=$ca.Cash;AR=$ca.AR;Contract=$ca.Contract;Inventory=$ca.Stock;Prepayments=$ca.Prepaid;AP=$cl.AP;Accrual=$cl.Other;Deposits=$cl.Deposits
            Assets=$assets;Liabilities=$liabilities;Equity=$firmEq;CycleCost=$o.CycleCost }
        $priorRevenue=$rev
    }
    $end=$rows[-1]
    $totalTaxRate=$federalTax+$otherTax
    $terminalEBIT=$end.EBIT*(1+$g)
    $terminalNopat=$terminalEBIT*(1-$totalTaxRate)
    $terminalInterest=$d*$coupon+$standbyFee
    $terminalTax=($terminalEBIT+.035*$jv-$terminalInterest)*$totalTaxRate
    $terminalIncome=$terminalEBIT+.035*$jv-$terminalInterest-$terminalTax-$end.NCI*(1+$g)
    $terminalReturn=$discount+$case.RSpread
    $terminalInvestment=$g/$terminalReturn*$terminalNopat
    $draw=$marginalDebt*$terminalInvestment
    if ($stress -eq 'NoNewBorrowing') { $draw=0.0 }
    $initialOwner=$terminalIncome-$terminalInvestment+$draw
    $publishedTerminal=$initialOwner/($discount-$g)
    $terminalJVUse=$end.JVUse*(1+$g)
    # With annual draws growing at g, opening debt follows a growing term plus a fixed offset.
    # The same stock-flow link applies to JV investment and opening JV capital.
    $debtCorrection=0.0
    $otherCorrection=0.0
    $terminalTaxPV=0.0
    $firstCashTaxChange=0.0
    if ($fixTerminal) {
        $growthBasis=1/($discount-$g)-1/$discount
        $debtCorrection=-$coupon*(1-$totalTaxRate)*($draw/$g-$d)*$growthBasis
        $otherCorrection=(1-$totalTaxRate)*(.035*($terminalJVUse/$g-$jv)+$standbyFee)*$growthBasis
        $terminalCorrection=$debtCorrection+$otherCorrection
        $pvCheck=0.0
        $openingDebtCheck=$d
        $openingJVCheck=$jv
        $taxCarry=$interestCarry
        for ($year=1; $year -le 800; $year++) {
            $scale=[Math]::Pow(1+$g,$year-1)
            $basis=-$coupon*($openingDebtCheck-$d*$scale)+.035*($openingJVCheck-$jv*$scale)+$standbyFee*($scale-1)
            $cashAtYear=$initialOwner*$scale+(1-$totalTaxRate)*$basis
            $pvCheck+=$cashAtYear/[Math]::Pow(1+$discount,$year)
            if ($limitTerminalTax) {
                $interestAtYear=$coupon*$openingDebtCheck+$standbyFee
                $available=$interestAtYear+$taxCarry
                # Carry the explicit-period ATI proxy forward. Cash and its interest income are excluded.
                $atiRoom=.30*($terminalEBIT+$end.DA*(1+$g))*$scale
                $allowed=[Math]::Min($available,$atiRoom)
                $taxCarry=$available-$allowed
                $taxChange=$federalTax*($interestAtYear-$allowed)
                $terminalTaxPV-=$taxChange/[Math]::Pow(1+$discount,$year)
                if ($year -eq 1) { $firstCashTaxChange=$taxChange }
            }
            $openingDebtCheck+=$draw*$scale
            $openingJVCheck+=$terminalJVUse*$scale
        }
        Test-Balance ($pvCheck-$publishedTerminal-$terminalCorrection) "$($case.ID) terminal"
    }
    $terminalCorrection=$debtCorrection+$otherCorrection
    $multiplier=[Math]::Pow(1+$discount,$last)
    $pvOfYears=Sum @($rows | ForEach-Object PV)
    $terminalPV=($publishedTerminal+$terminalCorrection+$terminalTaxPV)/$multiplier
    return [pscustomobject]@{Rows=$rows;Value=($nonoperating+$pvOfYears+$terminalPV)/$shares
       ExplicitPV=$pvOfYears;TerminalPV=$terminalPV;TerminalBefore=$publishedTerminal
       DebtCorrection=($debtCorrection/$multiplier); OtherCorrection=($otherCorrection/$multiplier); TaxCorrection=($terminalTaxPV/$multiplier)
       TerminalDebt=$d;TerminalDraw=$draw;TerminalCoupon=$coupon;TerminalIncome=($terminalIncome-$firstCashTaxChange)
       TerminalInvestment=$terminalInvestment;TerminalOwner=($initialOwner-$firstCashTaxChange);TerminalNOPAT=$terminalNopat;TerminalEBIT=$terminalEBIT
       TerminalCapex=$end.DA*(1+$g)+$terminalInvestment-$end.NWC*$g-$end.JVUse*(1+$g)
       TerminalTax=($terminalTax+$firstCashTaxChange);TerminalInterest=$terminalInterest;TerminalRevenue=$end.Rev*(1+$g)
       ResidualNols=($oldNol+$newNol+$state)
       TerminalPVErrorCheck=$terminalCorrection;Peak=$peakY;R=$terminalReturn;Reinvest=$g/$terminalReturn }
}

function Liquidation([double]$discountRate) {
    $a=$restructuring
    $assets=$a.ResidualCash+$a.Receivable*$a.ReceivableRecovery+$a.Inventory*$a.InventoryRecovery+$a.DistressedMultiple*$a.SaleEBITDA+$a.Other
    $claims=$a.FundedDebt+$a.PriorityTradeAndLease+$a.RejectedSupply+$a.Admin
    $unfloored=($assets-$claims)/[Math]::Pow(1+$discountRate,$a.ResolutionYear)/$shares
    return [pscustomobject]@{Value=[Math]::Max(0.0,$unfloored);Unfloored=$unfloored;Assets=$assets;Claims=$claims}
}

function Build-States {
    $newR=[double]($revisedTreasury+$erp)
    $portfolio=@($cases)+@($newCaseInputs)
    foreach ($case in $portfolio) {
        $path=@(Build-Operating $case)
        $previous=Build-Cash $case $path $rate $treasury $false $false 'Base'
        $correctedInterest=Build-Cash $case $path $rate $treasury $true $false 'Base'
        $corrected=Build-Cash $case $path $newR $revisedTreasury $true $true 'Base'
        $lower=Build-Cash $case $path ($newR-.01) $revisedTreasury $true $true 'Lower'
        $higher=Build-Cash $case $path ($newR+.01) $revisedTreasury $true $true 'Higher'
        $noDraw=Build-Cash $case $path $newR $revisedTreasury $true $true 'NoNewBorrowing'
        $peak=Build-Cash $case $path $newR $revisedTreasury $true $true 'Peak'
        [pscustomobject]@{Case=$case;Previous=$previous;Interest=$correctedInterest;Corrected=$corrected;Lower=$lower;Higher=$higher;NoDraw=$noDraw;Peak=$peak}
    }
}

$states=@(Build-States)
foreach ($state in $states) {
    $c=$state.Case
    $series=$state.Corrected.Rows
    if ([Math]::Abs($series[4].Rev/$c.Size5-1) -gt .25 -or [Math]::Abs($series[9].Rev/$c.Size10-1) -gt .25) {
        throw "Unresolved size mismatch in outcome $($c.ID)."
    }
}

'Independent valuation date cash {0:N3}m, excess {1:N3}m, current capital debt ratio {2:P6}' -f $cashOnDate,$nonoperating,$marginalDebt
$states | ForEach-Object {
    [pscustomobject]@{ID=$_.Case.ID; Original=$_.Previous.Value; InterestFix=$_.Interest.Value; Final=$_.Corrected.Value
        TerminalDebt=$_.Corrected.TerminalDebt; TerminalDraw=$_.Corrected.TerminalDraw; TerminalInterestPVDelta=$_.Corrected.DebtCorrection
        P1Revenue=$_.Corrected.Rows[0].Rev; P5Revenue=$_.Corrected.Rows[4].Rev; P10Revenue=$_.Corrected.Rows[9].Rev }
} | Format-Table -AutoSize
Liquidation $rate | Format-List
