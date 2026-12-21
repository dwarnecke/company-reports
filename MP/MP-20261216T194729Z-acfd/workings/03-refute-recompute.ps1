param([switch]$NoFiles)
$ErrorActionPreference = 'Stop'
# Inputs only. The source stops before any of the prior model's functions or outputs.
$modelText = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
. ([scriptblock]::Create($modelText.Substring(0,$modelText.IndexOf('function MaxD'))))
$remainingGM = [decimal]27.600
$q4Precursor = [decimal]18.623
$oxideThroughCycle = [decimal]0.914
$heavyThroughCycle = [decimal]0.972
$stages = @('Prior','F1','F2','F3','F4','F5')
$appleOpeningDeferred = [decimal]80
$pairedDoWBalance = [decimal]7.9
$appleAdvance = @(45,45,30,0,0,0,0,0,0,0)
$appleRelease = @(8,32,35,35,30,25,20,15,0,0)
$appleAdvanceE = @(25,25,15,15,0,0,0,0,0,0)
$appleReleaseE = @(4,15,20,25,26,25,25,20,0,0)
$otherDeferred = @(6,6,6,6,6,12,24,30,36,36)
function Floor-Zero([decimal]$value) { [math]::Max([decimal]0,$value) }
function Compound([decimal]$base,[int]$years) {
    $factor = [decimal]1
    for ($k=0; $k -lt $years; $k++) { $factor = $factor * $base }
    $factor
}
function Facility-Transfer([decimal]$required,[decimal]$earned,[bool]$giveBack) {
    $gap = $required - $earned
    if ($gap -ge 0) { return $gap }
    if ($giveBack) {
        return -[math]::Min(-$gap,30) - (Floor-Zero (-$gap-30))/2
    }
    [decimal]0
}
function Prior-Claims([decimal]$price,[decimal]$rate) {
    $inMoney = Floor-Zero ($price-21.74)
    ($inMoney*[decimal]39.683215 - [decimal]34.4*[math]::Min([decimal]9.32,$inMoney))/(Compound (1+$rate) 4) +
      [decimal]11.201659*(Floor-Zero ($price-30.03)) +
      (Floor-Zero ([decimal]13.320013*$price-$Preferred0*$PreferredRate/$rate))
}
if ((Compound 1.1 2) -ne [decimal]1.21) { throw '10% twice must give 1.21' }
if (([decimal]110/(Compound 1.1 1)) -ne [decimal]100) { throw 'PV of 110 in year 1 must equal 100' }
$sum = [decimal]0
foreach ($c in $Cases.Values) { $sum += [decimal]$c.P }
if ($sum -ne 1) { throw 'Invalid probabilities' }

function Rebuild([string]$id,[decimal]$rate,[int]$step,[switch]$NoBorrow,[switch]$Freeze) {
    $c = $Cases[$id]
    $v = $Inputs
    $growth = $v.Growth
    $taxRate = $FedTax+$v.StateTaxRate
    $debtShare = $L
    if ($NoBorrow) { $debtShare = [decimal]0 }
    $stub = [decimal]77/92
    $stubCap = $v.Q4NetCapex*$stub
    $stubEquipment = [decimal]1.4*$stub
    $debt = $SepDebtFace-$stubEquipment
    $cashExcess = $SepLiquidity+$v.StubCashOperations*$stub-$stubCap-$stubEquipment-$SepReserve
    if ($id -eq 'G') {
        $estate = [decimal]340+555+130+45
        $claims = $debt+$Preferred0+145
        $raw = ($estate-$claims)/(Compound (1+$rate) 4)/$Shares
        return [pscustomobject]@{ID=$id;Raw=$raw;Value=(Floor-Zero $raw);Rows=@();Term=$null;PV=0;Runoff=0;Excess=0;ClaimPV=0}
    }
    $fixed = [decimal]1757.949-[decimal]61.470+$stubCap-[decimal]25.3*$stub
    $netWC = $SepReserve+[decimal]64.074+[decimal]293.171+18*$stub+[decimal]19.082+[decimal]19.962+8*$stub+[decimal]56.057-[decimal]128.364-([decimal]120.425-13*$stub)
    if ($step -ge 5) { $netWC += $pairedDoWBalance }
    $appleDeferred = $appleOpeningDeferred
    $other = [decimal]4
    $equity = $fixed+$netWC+$other-$debt-$Preferred0
    $fedLoss = $v.NOL
    $stateLoss = $StateNOL0
    $taxCredit = [decimal]8
    $prefCharge = $Preferred0*$PreferredRate
    $pv = [decimal]0
    $accumulator = [decimal]1
    $rows = [System.Collections.Generic.List[object]]::new()
    $lagSales = [decimal]0
    foreach ($p in 1..10) {
        $j = $p-1
        $infl = Compound 1.02 $p
        $priceNormal = [decimal]$c.Price+$v.NdPrAdjustment
        if ($p -eq 1) { $priceNormal = [decimal]100 }
        $oxide = [decimal]$c.Ox[$j]
        $ind = [decimal]$c.Ind[$j]
        $x = [decimal]$c.X[$j]*$v.Full10XSales/6
        $magnets = $ind+$x
        $feedNeeded = $oxide+[decimal]0.36*$magnets
        $ownProduction = [math]::Min([decimal]6.75,$feedNeeded)
        $boughtFeed = $feedNeeded-$ownProduction
        $scheduledProduction = $ownProduction
        if ($p -eq 1) { $scheduledProduction = [decimal]5.1*$NextFiscalWeight+$DecemberTail }
        $cyclePrice = $priceNormal*[decimal]$CycleFactors[$j]
        $oxidePrice = $cyclePrice*$infl
        $magnetPrice = ([decimal]$c.Mag[$j]+$v.MagnetPremium+[decimal]0.36*($cyclePrice-$priceNormal))*$infl
        $heavies = [decimal]$c.Heavy[$j]*$v.HeavySales*[decimal]$OtherCycle[$j]*$infl
        $precursor = [decimal]0
        if ($p -eq 1) {
            $precursor = [decimal]49
            if ($step -ge 1) { $precursor = ($remainingGM-$q4Precursor)/$NextFiscalWeight }
        }
        if ($p -eq 2 -and $step -eq 0) { $precursor = [decimal]24 }
        $startPenalty = Floor-Zero (11-3*$j)
        $lowCostFeed = [decimal]0
        if ($id -eq 'B' -and $p -ge 6) {
            $lowCostFeed = [math]::Min(6,$p-5)
            if ($step -ge 2) { $lowCostFeed = [math]::Min(6,($p-5)*2) }
        }
        $matVar = ($v.MaterialsCost+$startPenalty-$lowCostFeed)*$infl
        $magVar = ($v.MagnetConversion+$startPenalty)*$infl
        $salesM = $oxide*$oxidePrice+$heavies
        $salesX = $magnets*$magnetPrice+$precursor
        $costM = $ownProduction*$matVar+(47+[decimal]1.2*$ownProduction)*$infl+[decimal]0.56*$heavies+[decimal]0.33*$precursor
        $costX = $magnets*$magVar+(39+[decimal]4.4*$x+4*(Floor-Zero ($ind-3)))*$infl+$boughtFeed*$oxidePrice+[decimal]0.49*$precursor
        $ppa = [decimal]0
        $short = [decimal]110-$oxidePrice
        if ($p -lt 10 -and ($id -ne 'E' -or $p -le 2)) {
            if ($short -ge 0) { $ppa = $ownProduction*$v.PpaEligibility*$short }
            if ($short -lt 0 -and $p -ge 6 -and $id -in @('A','B','C','D')) {
                $ppa = $ownProduction*$v.PpaEligibility*$short*[decimal]0.30
            }
        }
        if ($p -eq 10 -and $id -ne 'E') {
            $shortCovered = [decimal]0
            if ($short -gt 0) { $shortCovered = $short }
            if ($short -lt 0 -and $id -in @('A','B','C','D')) { $shortCovered = $short*[decimal]0.30 }
            $ppa = $ownProduction*$v.PpaEligibility*$shortCovered*15/365
        }
        $xFloor = [decimal]0
        $xContribution = [decimal]0
        $xTransfer = [decimal]0
        if ($x -gt 0) {
            $coverage = switch ($p) { 3 {[decimal]0.20} 4 {[decimal]0.52} 5 {[decimal]0.82} default {[decimal]1} }
            $xFloor = [decimal]140*$infl*[decimal]1.02*$coverage
            $xContribution = $x*($magnetPrice-$magVar-[decimal]0.36*$oxidePrice-[decimal]6.4*$infl)
            $xTransfer = Facility-Transfer $xFloor $xContribution ($p -ge 6)
        }
        $ga = (38+[decimal]1.5*$magnets)*$infl
        $sbc = [decimal]$CashSBC[$j]*$v.SBCScale*$infl
        $start = [decimal]$StartCosts[$j]*$infl
        if ($id -eq 'E' -and $p -eq 3) { $start += 75 }
        if ($id -eq 'F' -and $p -eq 4) { $start += 68 }
        $sustain = 48+6*$ownProduction+5*$magnets
        $cap = ($sustain + (Floor-Zero ([decimal]$c.Cap[$j]-$sustain))*$v.BuildSpend)*$infl
        if ($p -le 3) { $cap -= 10 }
        $da = [decimal]0.061*$fixed+20*$infl
        $credit45 = [decimal]0
        if ($p -le 8) {
            $credit45 = [math]::Min([decimal]38,[decimal]0.075*$costM)
            if ($p -in 5,6,7) { $credit45 = $credit45*(8-$p)/4 }
            if ($p -eq 8) { $credit45 = $credit45*15/(365*4) }
        }
        if ($p -eq 1) {
            $salesM = $salesM*$NextFiscalWeight+109*$DecemberTail
            $salesX = $salesX*$NextFiscalWeight+22*$DecemberTail
            $costM = $costM*$NextFiscalWeight+78*$DecemberTail
            $costX = $costX*$NextFiscalWeight+17*$DecemberTail
            $ppa = $ppa*$NextFiscalWeight+8*$DecemberTail
            $ga = $ga*$NextFiscalWeight+11*$DecemberTail
            $sbc = $sbc*$NextFiscalWeight+11*$DecemberTail
            $start = $start*$NextFiscalWeight+13*$DecemberTail
            $credit45 = $credit45*$NextFiscalWeight+8*$DecemberTail
            $cap = $cap*$NextFiscalWeight+$v.Q4NetCapex*$DecemberTail
            $da = $da*$NextFiscalWeight+[decimal]25.3*$DecemberTail
        }
        $sales = $salesM+$salesX
        $merchant = $sales-$costM-$costX-$ga-$sbc-$start-$da
        $ar = $sales*39/365
        $inv = ($costM+$costX)*$v.InventoryDays/365+[math]::Max(58,(136-13*$j))*$infl
        $ap = ($costM+$costX)*64/365
        $prepaid = 24*$infl
        $deferred = [decimal](@(140,121,91,58,40,36,36,36,36,36)[$j])
        if ($id -in @('E','F') -and $p -gt 2) { $deferred = [math]::Min([decimal]55,$deferred) }
        if ($step -ge 5) {
            if ($id -eq 'E') { $appleDeferred += [decimal]$appleAdvanceE[$j]-[decimal]$appleReleaseE[$j] }
            else { $appleDeferred += [decimal]$appleAdvance[$j]-[decimal]$appleRelease[$j] }
            if ($appleDeferred -lt 0) { throw "Apple advance release exceeds funding $id P$p" }
            $deferred = $appleDeferred+[decimal]$otherDeferred[$j]
        }
        if ($id -eq 'D') { $deferred += [decimal]$CommercialAdvances[$j] }
        $ppaAR = (Floor-Zero $ppa)/4
        $grantAR = Floor-Zero ([decimal]56.057-[decimal]11.25*$p)
        $reserve = [decimal]150
        $nextWC = $reserve+$ar+$inv+$prepaid+$ppaAR+$grantAR-$ap-$deferred
        if ($p -eq 8) {
            $fade = @{Margin=$merchant/$sales;Cap=$cap/$sales;DA=$da/$sales;WC=($nextWC-$reserve)/$sales}
        }
        if ($p -gt 8 -and $Freeze) {
            $merchant = $fade.Margin*$sales
            $cap = $fade.Cap*$sales
            $da = $fade.DA*$sales
            $ar += $reserve+$fade.WC*$sales-$nextWC
            $nextWC = $reserve+$fade.WC*$sales
        }
        $ebit = $merchant+$ppa+$xTransfer+$credit45
        $dWC = $nextWC-$netWC
        $otherSpend = 4*$infl-[decimal]$Grants[$j]
        $investment = $cap-$da+$dWC+$otherSpend
        $senior = [math]::Min($debt,150+(Floor-Zero ([decimal]29.16-6*$j)))
        $juniorRate = [decimal]0.03
        if ($p -eq 4) { $juniorRate = ([decimal]0.03*74+$v.NormalRefi*291)/365 }
        if ($p -gt 4) { $juniorRate = $v.NormalRefi }
        $riskSpread = [decimal]0
        if ($id -in @('E','F') -and $p -ge 4) { $riskSpread = [decimal]0.0125 }
        $interest = $senior*[decimal]0.056+($debt-$senior)*($juniorRate+$riskSpread)
        $borrowing = $debtShare*$investment
        if ($borrowing -gt 0) {
            $cashEBITDA = $ebit+$da+$sbc
            $borrowing = [math]::Min($borrowing,(Floor-Zero (4*$cashEBITDA-$debt)))
            $borrowing = [math]::Min($borrowing,(Floor-Zero (($cashEBITDA/3-$interest)/($v.NormalRefi+$riskSpread))))
        }
        $borrowing = [math]::Max($borrowing,-$debt)
        $pretax = $ebit-$interest
        $tax = [decimal]0
        if ($pretax -lt 0) {
            $fedLoss -= $pretax
            $stateLoss -= $pretax
        } else {
            $federalUsed = [math]::Min($fedLoss,$pretax*[decimal]0.80)
            $stateUsed = [math]::Min($stateLoss,$pretax*[decimal]0.80)
            $fedLoss -= $federalUsed
            $stateLoss -= $stateUsed
            $tax = ($pretax-$federalUsed)*$FedTax+($pretax-$stateUsed)*$v.StateTaxRate
            $creditUsed = [math]::Min($taxCredit,$tax)
            $taxCredit -= $creditUsed
            $tax -= $creditUsed
        }
        $commonIncome = $pretax-$tax-$prefCharge
        $cashFlow = $commonIncome-$investment+$borrowing
        $accumulator *= 1+$rate
        $discounted = $cashFlow/$accumulator
        $pv += $discounted
        $fixed += $cap-$da
        $netWC = $nextWC
        $other += $otherSpend
        $debt += $borrowing
        $equity += $commonIncome-$cashFlow
        $assets = $fixed+$netWC+$other
        $check = $assets-$debt-$Preferred0-$equity
        if ([math]::Abs($check) -gt [decimal]0.000001) { throw "Operating balance fails $id P$p" }
        $salesGrowth = [decimal]0
        if ($lagSales -gt 0) { $salesGrowth = $sales/$lagSales-1 }
        $lagSales = $sales
        $rows.Add([pscustomobject]@{
            ID=$id;P=$p;End=("{0}-12-16" -f (2026+$p));OxideKt=$oxide;ProducedKt=$scheduledProduction;MagnetKt=$magnets;XKt=$x;OxidePrice=$oxidePrice;MagnetPrice=$magnetPrice
            Materials=$salesM;Magnetics=$salesX;Revenue=$sales;MaterialsCost=$costM;MagnetCost=$costX;GroupCost=$ga+$sbc+$start;SBC=$sbc;PPA=$ppa;XSupport=$xTransfer;XThreshold=$xFloor;XPlantEBITDA=$xContribution;Credit45X=$credit45
            MerchantEBIT=$merchant;EBIT=$ebit;Margin=$ebit/$sales;Interest=$interest;Pretax=$pretax;Taxes=$tax;PreferredCharge=$prefCharge;NICommon=$commonIncome
            DDA=$da;Capex=$cap;DeltaWC=$dWC;OtherSpend=$otherSpend;Borrowing=$borrowing;OwnerCF=$cashFlow;PV=$discounted
            AR=$ar;Inventory=$inv;Payables=$ap;DeferredRevenue=$deferred;PpaAR=$ppaAR;GrantAR=$grantAR;PrepaidOther=$prepaid;OperatingCash=$reserve
            WC=$netWC;PPE=$fixed;OtherOperating=$other;OperatingCapital=$assets;Debt=$debt;Preferred=$Preferred0;CommonBook=$equity;BalanceCheck=$check;NOL=$fedLoss;Growth=$salesGrowth
            BoughtFeed=$boughtFeed;Heavy=$heavies;Sustain=$sustain*$infl;StartExpense=$start
        })
    }
    $last = $rows[9]
    $steadySales = $last.Revenue
    $steadyEBIT = $last.MerchantEBIT
    $steadyDA = $last.DDA
    if ($step -ge 3) {
        $oxideDecline = $last.OxidePrice*(1-$oxideThroughCycle)
        $heavyDecline = $last.Heavy*(1-$heavyThroughCycle)
        $steadySales -= $oxideDecline*($last.OxideKt+[decimal]0.36*$last.MagnetKt)+$heavyDecline
        $steadyEBIT += $steadySales-$last.Revenue+$oxideDecline*$last.BoughtFeed+[decimal]0.56*$heavyDecline
        if ($id -eq 'B') {
            # Merchant low-price case runs down surplus legacy carrying value and phases out launch expense.
            $steadyDA = [math]::Min($steadyDA,$last.Sustain)
            $steadyEBIT += $last.DDA-$steadyDA+$last.StartExpense
        }
        if ($Freeze) { $steadyEBIT = $fade.Margin*$steadySales }
    }
    $newReturn = $rate
    if ($c.Moat -and $step -lt 4) { $newReturn = $v.NewCapitalReturn }
    $terminalSales = $steadySales*(1+$growth)
    $terminalEBIT = $steadyEBIT*(1+$growth)
    $nopat = $terminalEBIT*(1-$taxRate)
    $terminalInvestment = $growth/$newReturn*$nopat
    $terminalDA = $steadyDA*(1+$growth)
    $terminalWC = ($last.WC-$last.OperatingCash)*$growth
    # Annual receivables, days of inventory and trade-payables bases reflect cycle-normal revenue and cash costs.
    if ($step -ge 3) {
        $inputDelta = ($last.OxidePrice*(1-$oxideThroughCycle)*$last.BoughtFeed) + ($last.Heavy*(1-$heavyThroughCycle)*[decimal]0.56)
        $adjustedWC = $last.WC-$last.OperatingCash-$last.PpaAR + ($steadySales-$last.Revenue)*39/365 - $inputDelta*($v.InventoryDays-64)/365
        $terminalWC = $adjustedWC*$growth
    }
    $terminalOther = $last.OtherSpend*(1+$growth)
    $terminalCap = $terminalInvestment+$terminalDA-$terminalWC-$terminalOther
    if ($Freeze) {
        $terminalCap = $fade.Cap*$terminalSales
        $terminalDA = $fade.DA*$terminalSales
        $terminalWC = $fade.WC*($terminalSales-$steadySales)
        $terminalInvestment = $terminalCap-$terminalDA+$terminalWC+$terminalOther
    }
    $terminalInterest = [math]::Min([decimal]150,$debt)*[decimal]0.0538+(Floor-Zero ($debt-150))*($v.NormalRefi+$riskSpread)
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$taxRate)-$prefCharge
    $terminalBorrow = $terminalInvestment*$debtShare
    $terminalFlow = $terminalNI-$terminalInvestment+$terminalBorrow
    $tvPV = $terminalFlow/($rate-$growth)/$accumulator
    $runoff = [decimal]0
    if ($last.XKt -gt 0) {
        foreach ($tail in 1,2) {
            $payment = Facility-Transfer ($last.XThreshold*(Compound 1.02 $tail)) ($last.XPlantEBITDA*(Compound (1+$growth) $tail)) $true
            $runoff += $payment*(1-$taxRate)/($accumulator*(Compound (1+$rate) $tail))
        }
    }
    $available = $cashExcess+$pv+$tvPV+$runoff
    $raw = $available/$Shares
    if ($raw -gt 0) {
        $lower = [decimal]0
        $upper = $raw
        for ($iteration=0; $iteration -lt 60; $iteration++) {
            $mid = ($lower+$upper)/2
            if ($mid*$Shares+(Prior-Claims $mid $rate) -gt $available) { $upper = $mid } else { $lower = $mid }
        }
        $raw = ($lower+$upper)/2
    }
    $claimPV = $available-$raw*$Shares
    $netReinvestShare = [decimal]0
    if ($nopat -ne 0) { $netReinvestShare = $terminalInvestment/$nopat }
    [pscustomobject]@{ID=$id; Raw=$raw; Value=(Floor-Zero $raw); Rows=$rows.ToArray(); PV=$pv; Runoff=$runoff; Excess=$cashExcess; ClaimPV=$claimPV; Term=[pscustomobject]@{
        ID=$id; Revenue=$terminalSales; EBIT=$terminalEBIT; NOPAT=$nopat; R=$newReturn; ReinvestRate=$netReinvestShare; NetInvestment=$terminalInvestment
        DDA=$terminalDA; Capex=$terminalCap; DeltaWC=$terminalWC; OtherSpend=$terminalOther; NI=$terminalNI; Interest=$terminalInterest; NetBorrowing=$terminalBorrow
        OwnerCF=$terminalFlow; PV=$tvPV; HoldMargin=$fade.Margin; HoldCap=$fade.Cap; HoldDDA=$fade.DA; HoldWC=$fade.WC
    }}
}

$versions = @{}
$sequence = [System.Collections.Generic.List[object]]::new()
for ($s=0; $s -lt $stages.Count; $s++) {
    $versions[$s] = [ordered]@{}
    foreach ($id in $Cases.Keys) {
        $outcome = Rebuild $id $Discount $s
        $versions[$s][$id] = $outcome
        if ($outcome.Term) {
            $terminal = $outcome.Term
            if ([math]::Abs($terminal.NetInvestment - $Inputs.Growth/$terminal.R*$terminal.NOPAT) -gt [decimal]0.000001) { throw "Terminal reinvestment $id" }
            if ($s -gt 0 -and $outcome.Rows.Count -ne 10) { throw "Missing periods $id" }
        }
        $sequence.Add([pscustomobject]@{Stage=$stages[$s]; ID=$id; P=[decimal]$Cases[$id].P; Value=$outcome.Value; Raw=$outcome.Raw; TerminalEBIT=$outcome.Term.EBIT; TerminalBorrow=$outcome.Term.NetBorrowing})
    }
}
$priorAnnual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$priorValues = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$priorTerm = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$checkFields = @('OxideKt','ProducedKt','MagnetKt','XKt','OxidePrice','MagnetPrice','Materials','Magnetics','Revenue','MaterialsCost','MagnetCost','GroupCost','SBC','PPA','XSupport','XThreshold','XPlantEBITDA','Credit45X','MerchantEBIT','EBIT','Interest','Taxes','NICommon','DDA','Capex','DeltaWC','OtherSpend','Borrowing','OwnerCF','PV','AR','Inventory','Payables','DeferredRevenue','PpaAR','GrantAR','PrepaidOther','WC','PPE','OperatingCapital','Debt','CommonBook','NOL')
foreach ($old in $priorAnnual) {
    $row = $versions[0][$old.ID].Rows[([int]$old.P-1)]
    foreach ($field in $checkFields) {
        if ([math]::Abs([decimal]$old.$field-$row.$field) -gt [decimal]0.000001) { throw ("Original annual mismatch {0}/{1} {2}: {3} vs {4}" -f $old.ID,$old.P,$field,$old.$field,$row.$field) }
    }
}
foreach ($old in $priorTerm) {
    $term = $versions[0][$old.ID].Term
    foreach ($field in $old.PSObject.Properties.Name) {
        if ($field -eq 'ID') { continue }
        if ([math]::Abs([decimal]$old.$field-$term.$field) -gt [decimal]0.000001) { throw "Original terminal mismatch $($old.ID) $field" }
    }
}
$finalStage = $stages.Count-1
$rounded = foreach ($id in $Cases.Keys) {
    $base = $versions[0][$id]
    $final = $versions[$finalStage][$id]
    $old = $priorValues | Where-Object ID -eq $id
    if ([math]::Abs([decimal]$old.Raw-$base.Raw) -gt [decimal]0.000001) { throw "Original equity mismatch $id" }
    $sourceSens = @(
        (Rebuild $id ($Discount-[decimal]0.01) 0).Value
        (Rebuild $id ($Discount+[decimal]0.01) 0).Value
        (Rebuild $id $Discount 0 -NoBorrow).Value
        (Rebuild $id $Discount 0 -Freeze).Value
    )
    $oldSens = @($old.Minus100,$old.Plus100,$old.NoBorrow,$old.Freeze)
    for ($i=0; $i -lt 4; $i++) {
        if ([math]::Abs([decimal]$oldSens[$i]-$sourceSens[$i]) -gt [decimal]0.000001) { throw "Original sensitivity mismatch $id/$i" }
    }
    [pscustomobject]@{ID=$id; Name=$Cases[$id].Name; Prob=[decimal]$Cases[$id].P; Original=$base.Value; OriginalRaw=$base.Raw
        Base=$final.Value; Raw=$final.Raw; ForecastPV=$final.PV; TerminalPV=$final.Term.PV; RunOffPV=$final.Runoff; Excess=$final.Excess; OptionClaimsPV=$final.ClaimPV
        Minus100=(Rebuild $id ($Discount-[decimal]0.01) $finalStage).Value
        Plus100=(Rebuild $id ($Discount+[decimal]0.01) $finalStage).Value
        NoBorrow=(Rebuild $id $Discount $finalStage -NoBorrow).Value
        Freeze=(Rebuild $id $Discount $finalStage -Freeze).Value
    }
}
$annual = foreach ($id in $Cases.Keys) { $versions[$finalStage][$id].Rows }
$terminal = foreach ($id in $Cases.Keys) { if ($versions[$finalStage][$id].Term) { $versions[$finalStage][$id].Term } }
$weightedByStage = foreach ($stage in $stages) {
    $full = [decimal]0
    $printed = [decimal]0
    foreach ($entry in ($sequence | Where-Object Stage -eq $stage)) {
        $full += $entry.P*$entry.Value
        $printed += $entry.P*[decimal]::Round($entry.Value,2)
    }
    [pscustomobject]@{Stage=$stage;Weighted=$full;Printed=$printed}
}
if (-not $NoFiles) {
    $annual | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    $terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $rounded | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $sequence | Export-Csv (Join-Path $PSScriptRoot '03-refute-sequence.csv') -NoTypeInformation
    $weightedByStage | Export-Csv (Join-Path $PSScriptRoot '03-refute-weighted.csv') -NoTypeInformation
}
$rounded | Select-Object ID,Original,Base,Raw,Minus100,Plus100,NoBorrow,Freeze | Format-Table -AutoSize
$weightedByStage | Format-Table -AutoSize
Write-Output "Reproduced $($priorAnnual.Count) annual rows, $($priorTerm.Count) terminals, $($priorValues.Count) original values and 28 sensitivities; probability $sum; r $Discount; L $L."


