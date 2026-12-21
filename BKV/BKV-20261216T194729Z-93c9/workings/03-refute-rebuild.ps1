param([switch]$Save)
$ErrorActionPreference = 'Stop'

# Load original input declarations only. No original functions or schedules enter the rebuild.
$modelFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$declarations = ((Get-Content $modelFile -Raw -Encoding UTF8) -split '(?m)^function Blend', 2)[0]
. ([scriptblock]::Create($declarations))
$a = @{}
foreach ($key in $Assumptions.Keys) { $a[$key] = [decimal]$Assumptions[$key][0] }
$names = [ordered]@{A='Haynesville Clears';B='Associated Surplus';C='Constrained Supply';D='Contracted Power';E='Eagle Ford Breaks';F='Capital Restructuring'}
$closingConsideration = [decimal]1835.0
$capitalizedDealCosts = [decimal]5.2
$section163Limit = [decimal]0.30
$federal = [decimal]0.21
$state = [decimal]0.02
$creditVariableCost = [decimal]0.30
$creditSurvival = @([decimal]1,[decimal]0.75,[decimal]0.25)

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Decimal check failed' }
$independentOpening = @{
    Cash = [decimal]619.558 - [decimal]162.030 - 75 + [decimal]77/92*(125-350+90)+40-200
    Debt = [decimal]2037.751-[decimal]676.751+40
    JV = [decimal]676.751
    PPE = [decimal]2647.462+[decimal]1148.247-[decimal]1035.342/4+[decimal]77/92*(350-90-55)
    NWC = [decimal]-45
    Other = [decimal]-245
    Claim = [decimal]45.1
}
$independentL = ($independentOpening.Debt-40+$independentOpening.JV*[decimal]0.75)/($independentOpening.Debt-40+$independentOpening.JV*[decimal]0.75+[decimal]2245.874-([decimal]619.558-[decimal]162.030-75))
$independentShares = [decimal]106.011321 + [decimal]0.274
if ([math]::Abs($independentL-$L) -gt [decimal]0.00000001 -or [math]::Abs($independentOpening.Cash-$Excess) -gt [decimal]0.000001 -or $independentShares -ne $Shares) { throw 'Opening reconciliation failed' }

function PhysicalDrivers([string]$id, [int]$t, [decimal]$idx) {
    $merge = $id -ne 'E'
    $gasPath = if ($id -in 'B','C') {$id} else {'A'}
    $volumePath = if ($id -eq 'D') {'A'} else {$id}
    $days = [decimal]([datetime]::new(2027+$t,12,16)-[datetime]::new(2026+$t,12,16)).Days
    $equivalent = [decimal]$Volumes[$volumePath][$t] * $a.VolumeScale * $days
    $oilFraction = if ($merge) {[decimal]$OilMixPath[$t]*$a.OilMixScale} else {[decimal]0.008}
    if ($id -eq 'B' -and $t -ge 2) {$oilFraction += [decimal]0.01}
    $nglFraction = if ($merge) {[decimal]$NglMixPath[$t]} else {[decimal]0.182}
    $gas = $equivalent * (1-$oilFraction-$nglFraction)
    $oil = $equivalent * $oilFraction / 6
    $ngl = $equivalent * $nglFraction / 6
    $henry = ([decimal]$GasDeck[$gasPath][$t]+$a.GasShift)*$idx
    $crude = ($a.WTI+[decimal]$WTICycle[$t])*$idx
    $basis = $a.Basis*$idx
    $mwh = [decimal]$LegacyGeneration[$t]*$a.LegacyDispatch
    if ($t -eq 0) {
        $fraction = [decimal]350/365
        $gas = $gas*$fraction + [decimal]1.020*[decimal]0.81*15
        $oil = $oil*$fraction + [decimal]1.020*[decimal]0.008*15/6
        $ngl = $ngl*$fraction + [decimal]1.020*[decimal]0.182*15/6
        if ($merge) {
            $unowned = [decimal]46*[decimal]0.278
            $gas -= $unowned*[decimal]0.31
            $oil -= $unowned*[decimal]0.37/6
            $ngl -= $unowned*[decimal]0.32/6
        }
        $henry = ($henry*350 + [decimal]3.35*15)/365
        $crude = ($crude*350 + 70*15)/365
        $basis = ($basis*350 + [decimal]0.75*15)/365
        $mwh = ($mwh*350 + [decimal]8.2*15)/365
    }
    $gasSales = $gas*([decimal]1.037*$henry-$basis)
    $oilSales = $oil*($crude-3*$idx)
    $nglSales = $ngl*($a.NglReal*$crude-[decimal]0.60*$idx)
    $liquidsAndGas = $gasSales+$oilSales+$nglSales
    $mid = (15+[decimal]0.35*$t)*$idx
    $resale = [decimal]$BaseMktGross[$t]*$idx
    $hedge = [decimal]0
    if ($t -lt 3) {
        $hedge = [decimal]$GasSwapQuantity[$t]*([decimal]$GasSwapPrice[$t]-$henry)
        if ($t -eq 0) {
            $hedge += [decimal]37.662319*([math]::Max([decimal]0,[decimal]3.57-$henry)-[math]::Max([decimal]0,$henry-4))
            $hedge *= [decimal]350/365
        }
        if ($merge -and $t -lt 2) { $hedge += [decimal](4.2,3.2)[$t]*(67-$crude)+[decimal](31,22)[$t]*([decimal]3.50-$henry) }
    }
    $boe6 = $gas+6*($oil+$ngl)
    $incrementalLift = [decimal]0
    if ($merge) {
        $eagleVolume = if ($t -eq 0) {[decimal]0.278*304} else {$boe6/5}
        $incrementalLift = $eagleVolume*$a.EagleLift*$idx
    }
    $upSales = $liquidsAndGas+$mid+$resale
    $upCash = $idx*($boe6*([decimal]0.50*$a.Upkeep+$a.Gathering+[decimal]0.055)+57)+$incrementalLift+[decimal]0.062*$liquidsAndGas+$resale*(1-$a.MarketingTake)+$mid*[decimal]0.37
    $depletion = $boe6*$a.Depletion*$idx
    if (!$merge) {$depletion *= [decimal]0.80}
    $accretion = 18*$idx
    $oldGas = $henry-[decimal]0.10*$idx
    $oldSales = $mwh*((32+[decimal]$PowerScarcity[$t])*$idx+5*($oldGas-3*$idx))+$a.PowerReceipt*$idx
    $oldCash = $mwh*$a.ExistingHeat*$oldGas+$idx*($mwh*[decimal]6.2+66+[decimal]$PowerExistingOffset[$t]-[decimal]$PowerExistingCashContracts[$t])
    $oldDep = 42*$idx
    $gw = if ($id -eq 'D') {[decimal]$NewPowerGigawatts[$t]} else {[decimal]0}
    $newMWh = $gw*[decimal]8.76*$a.ProjectUse
    $newSales = [decimal]0; $newCash = [decimal]0; $newDep = [decimal]0; $newCap = [decimal]0
    if ($id -eq 'D') {
        $newSales = $newMWh*([decimal]$NewPowerGrossRealPrice[$t]*$idx*$a.PowerPrice+[decimal]7.05*($oldGas-[decimal]3.40*$idx))
        $newCash = $newMWh*([decimal]7.05*$oldGas+6*$idx)+$gw*34*$idx
        $newDep = $gw*79*$idx*$a.PowerCapex
        $newCap = [decimal]$NewPowerCapexWeights[$t]*$idx*$a.PowerCapex
    }
    $ccs = [decimal]$CreditCash[$t]*$idx*$a.CcusReal
    $sbc = 21*$idx
    $headOfficeAndCCS = 53*$idx+$sbc+[decimal]0.30*$ccs
    $otherDep = 10*$idx
    $nonPowerEBIT = $upSales+$hedge-$upCash-$depletion-$accretion+$ccs-$headOfficeAndCCS-$otherDep
    $powerEBIT = $oldSales+$newSales-$oldCash-$newCash-$oldDep-$newDep
    $legacyCap = $a.LegacyCapex*[decimal]$UpstreamActivity[$t]*$idx
    $eagleCap = if ($merge) {$a.EagleCapex*[decimal]$UpstreamActivity[$t]*$idx} else {[decimal]0}
    if ($id -eq 'B' -and $t -ge 2) {$legacyCap *= [decimal]0.79; $eagleCap *= [decimal]0.81}
    if ($id -eq 'C' -and $t -ge 3) {$legacyCap *= [decimal]1.10; $eagleCap *= [decimal]1.06}
    if ($t -eq 0) {$legacyCap = (300*15+$legacyCap*350)/365; $eagleCap *= [decimal]304/365}
    $oldCap = (14+[decimal](2,15,0,5,10,15,0,8,8,8)[$t])*$idx
    $otherCap = (15+[decimal](4,4,0,5,5,3,3,2,2,2)[$t])*$idx
    if ($t -eq 0 -and $id -ne 'D') {$otherCap += 32}
    @{
        Sales=$upSales+$oldSales+$newSales+$ccs; AttributableSales=$upSales+$ccs+[decimal]0.75*($oldSales+$newSales)
        EBITDAOwner=$nonPowerEBIT+($powerEBIT*[decimal]0.75)+$depletion+$otherDep+[decimal]0.75*($oldDep+$newDep)
        EBIT=$nonPowerEBIT+$powerEBIT*[decimal]0.75; GrossEBIT=$nonPowerEBIT+$powerEBIT
        DA=$depletion+$otherDep+[decimal]0.75*($oldDep+$newDep); Accretion=$accretion
        Abandon=10*$idx*$a.Upkeep; SB=$sbc; CCUS=$ccs
        Capex=$legacyCap+$eagleCap+$otherCap+[decimal]0.75*($oldCap+$newCap); Build=$newCap
        Henry=$henry; OilPrice=$crude; Units=$boe6; Gas=$gas; Oil=$oil; NGL=$ngl; TWh=$mwh; NewTWh=$newMWh
        SalesUp=$upSales; CostUp=$upCash; SalesOld=$oldSales; SalesNew=$newSales; Hedge=$hedge; Index=$idx
    }
}

function TaxCash($op, [decimal]$interest, [decimal]$expense, [int]$t, $taxState, [bool]$limitInterest) {
    $preInterest = $op.EBIT-$op.CCUS-[decimal]$TaxTiming[$t]-$expense
    $fullyDeducted = $preInterest-$interest
    if ($limitInterest) {
        # Proxy adjusted taxable income uses modeled tax-basis addbacks and excludes exempt cash receipts.
        $ati = [math]::Max([decimal]0,$preInterest+$op.DA+[decimal]$TaxTiming[$t]+$op.Accretion)
        $deduction = [math]::Min($taxState.Interest+$interest,$section163Limit*$ati)
        $taxState.Interest += $interest-$deduction
        $taxable = $preInterest-$deduction
    } else {
        $deduction = [math]::Min($taxState.Interest,[math]::Max([decimal]0,$fullyDeducted)/5)
        $taxState.Interest -= $deduction
        $taxable = $fullyDeducted-$deduction
    }
    $useNol = [math]::Min($taxState.NOL,[math]::Max([decimal]0,$taxable)*[decimal]0.8)
    $taxState.NOL += [math]::Max([decimal]0,-$taxable)-$useNol
    $owing = [math]::Max([decimal]0,$taxable-$useNol)*$federal+[math]::Max([decimal]0,$fullyDeducted)*$state
    $creditUsed = [math]::Min($taxState.Credit,$owing/2)
    $taxState.Credit -= $creditUsed
    $owing-$creditUsed
}

function Rebuild([string]$id, [decimal]$discount, [int]$edition, [string]$mode='Base', [decimal]$fadeRate=$Rate) {
    if ($id -eq 'F') {
        $shortfall = [decimal]495*[decimal]3.5*[decimal]0.90+75-675-1850
        return @{ID=$id; Value=[decimal]0; Raw=$shortfall/$independentShares; Rows=@()}
    }
    $g = $a.TerminalG
    $withFunding = $mode -ne 'NoBorrow'
    $lend = if ($withFunding) {$independentL} else {[decimal]0}
    $merge = $id -ne 'E'
    $plantBuilt = $id -eq 'D'
    $corp = $independentOpening.Debt
    $jv = $independentOpening.JV
    $project = [decimal]0
    $pp = $independentOpening.PPE
    $nw = $independentOpening.NWC
    $other = $independentOpening.Other
    $claim = $independentOpening.Claim
    $paidIn = [decimal]0
    $equity = $pp+$nw+75+$other+200-$corp-[decimal]0.75*$jv-$claim
    $taxState = @{NOL=$a.CashNOL; Credit=[decimal]5; Interest=[decimal]42}
    $idx = [decimal]1
    $divisor = [decimal]1
    $operatingPV = [decimal]0
    $rows = [Collections.Generic.List[object]]::new()
    for ($t=0; $t -lt 10; $t++) {
        $year = $t+1
        $idx *= [decimal]1.02
        $divisor *= 1+$discount
        $op = PhysicalDrivers $id $t $idx
        $corpInterest = $corp*$a.BorrowRate
        if ($t -eq 0) {
            $corpInterest = [decimal]72
            if ($merge -and $withFunding) {$corpInterest += $a.CloseDebt*$a.BorrowRate*304/365}
        }
        if ($t -in 1,2,3,4) { $corpInterest -= 575*($a.BorrowRate-[decimal]0.01625)*[decimal](0,1,1,1,0.83)[$t] }
        if ($t -in 1,2,3) { $corpInterest -= 500*($a.BorrowRate-[decimal]0.075)*[decimal](0,1,1,0.79)[$t] }
        $interest = $corpInterest+[decimal]0.75*($jv*[decimal]0.077+$project*[decimal]0.072)
        $closingCosts = [decimal]0; $purchaseCash = [decimal]0; $purchaseDraw = [decimal]0
        $refund = [decimal]0; $prefChange = [decimal]0; $prefDiv = [decimal]0
        if ($t -eq 0) {
            $prefChange = [decimal]300
            if ($merge) {
                $purchaseCash = $a.CloseUses
                if ($edition -ge 3) { $purchaseCash = $closingConsideration-200+$capitalizedDealCosts }
                $closingCosts = [decimal]22
                if ($withFunding) {$purchaseDraw = $a.CloseDebt}
            } else { $refund = $a.BreakRefund }
        }
        if ($t -eq 1) {$prefChange = -$a.PreferredCost; $prefDiv=[decimal]30}
        $equipmentRefund = if ($t -eq 1 -and !$plantBuilt) {$a.PowerExit} else {[decimal]0}
        $disposition = if ($t -eq 2 -and $id -eq 'B') {[decimal]160} else {[decimal]0}
        $nwEnding = $op.AttributableSales*$a.WorkingRatio
        $recurringOther = $op.Abandon-$op.Accretion
        if ($t -ge 7) {
            $maintain = $op.DA+[math]::Max([decimal]0,$op.EBIT*(1-$TaxRate))*$g/$fadeRate-$recurringOther-($nwEnding-$nw)
            $op.Capex = ($op.Capex*(9-$t)+$maintain*($t-6))/3
        }
        if ($mode -eq 'PreFade' -and $t -ge 6) {
            $pre = $rows[5]; $multiple = $op.Sales/$pre.Sales
            $op.EBIT = $pre.EBIT*$multiple
            $op.GrossEBIT = $pre.GrossEBIT*$multiple
            $op.DA = $pre.DA*$multiple
            $op.Capex = $pre.Capex*$multiple
            $nwEnding = $pre.NWC*$multiple
        }
        $wcFlow = $nwEnding-$nw
        $buildDraw = [decimal]0
        if ($plantBuilt -and $withFunding -and $t -ge 1 -and $t -le 7) {$buildDraw=$op.Build*[decimal]0.55}
        $buildRepay = if ($t -ge 4) {$project*[decimal]0.035} else {[decimal]0}
        $projectDelta = $buildDraw-$buildRepay
        $mandatory = [decimal]$LegacyRevolverRepays[$t]
        if ($id -eq 'B') {$mandatory *= [decimal]0.55}
        if ($id -eq 'E') {$mandatory *= [decimal]0.40}
        $ordinaryInvestment = $op.Capex-$op.DA+$wcFlow+$recurringOther-$op.Build*[decimal]0.75
        $corpDelta = $ordinaryInvestment*$lend+$purchaseDraw-$mandatory-$disposition
        $borrowed = $corpDelta+[decimal]0.75*($projectDelta-10)
        $cashTax = TaxCash $op $interest $closingCosts $t $taxState ($edition -ge 2)
        $pretax = $op.EBIT-$interest
        $netIncome = $pretax-$cashTax-$prefDiv
        $bookNI = $pretax-[math]::Max([decimal]0,$pretax-$op.CCUS)*$TaxRate-$prefDiv
        $otherFlow = $recurringOther+$purchaseCash+$closingCosts-$refund-$equipmentRefund-$disposition
        $claimPaid = if ($t -eq 4) {$claim} else {[decimal]0}
        $owner = $netIncome-$ordinaryInvestment-$op.Build*[decimal]0.75-($otherFlow-$recurringOther)+$borrowed+$prefChange-$claimPaid
        $operatingPV += $owner/$divisor
        $bookMove = $netIncome-$closingCosts
        $pp += $op.Capex-$op.DA+$purchaseCash-$equipmentRefund-$disposition
        if ($t -eq 0) {
            if ($merge) {$pp += 200} else {$bookMove -= 200-$refund}
        }
        $paidIn += $prefChange
        if ($t -eq 1) {$bookMove += 300-$a.PreferredCost; $paidIn=[decimal]0}
        $other += $recurringOther
        $corp += $corpDelta
        $jv -= 10
        $project += $projectDelta
        $claim -= $claimPaid
        $equity += $bookMove-$owner
        $nw = $nwEnding
        $assets = $pp+$nw+75+$other
        $debt = $corp+[decimal]0.75*($jv+$project)
        $residual = $assets-($debt+$claim+$paidIn+$equity)
        if ([math]::Abs($residual) -gt [decimal]0.000001) { throw "Rebuilt balance in $id/${year}: $residual" }
        $rows.Add([pscustomobject]@{
             P=$year; Days=([datetime]::new(2027+$t,12,16)-[datetime]::new(2026+$t,12,16)).Days; Sales=$op.Sales; GrossEBIT=$op.GrossEBIT
             EBIT=$op.EBIT; BookNI=$bookNI; CashNI=$netIncome; CashTax=$cashTax; Interest=$interest; ATI=($op.EBIT-$op.CCUS-$closingCosts+$op.DA+$op.Accretion)
             DA=$op.DA; Capex=$op.Capex; WC=$wcFlow; Other=$otherFlow; Borrow=$borrowed; Claims=$prefChange-$claimPaid; Owner=$owner; PV=$owner/$divisor
             Assets=$assets; Debt=$debt; OtherClaims=$claim+$paidIn; Equity=$equity; Balance=$residual; NWC=$nw; PPE=$pp; Accretion=$op.Accretion; Abandon=$op.Abandon; CCUS=$op.CCUS
             Units=$op.Units; Gas=$op.Gas; Oil=$op.Oil; NGL=$op.NGL; TWh=$op.TWh; NewTWh=$op.NewTWh; Henry=$op.Henry; Index=$idx; SBC=$op.SB
        })
    }
    $last = $rows[9]
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalCreditCash = $last.CCUS*(1+$g)
    if ($edition -ge 4) { $terminalEBIT -= $terminalCreditCash*(1-$creditVariableCost) }
    $terminalNOPAT = $terminalEBIT*(1-$TaxRate)
    $termInterest = $corp*$a.BorrowRate+[decimal]0.75*($jv*[decimal]0.077+$project*[decimal]0.072)
    $ccusExempt = if ($edition -ge 4) {[decimal]0} else {$terminalCreditCash}
    $pretax = $terminalEBIT-$termInterest
    $basicTaxBase = $pretax-$ccusExempt
    $termTax = $basicTaxBase*$TaxRate
    if ($edition -ge 1) { $termTax = [math]::Max([decimal]0,$basicTaxBase)*$TaxRate }
    if ($edition -ge 2) {
        $limit = $section163Limit*[math]::Max([decimal]0,$terminalEBIT+($last.DA+$last.Accretion)*(1+$g)-$ccusExempt)
        $termFederal = [math]::Max([decimal]0,$terminalEBIT-$ccusExempt-[math]::Min($limit,$termInterest))*$federal
        $termTax = $termFederal+[math]::Max([decimal]0,$basicTaxBase)*$state
    }
    $termNI = $pretax-$termTax
    $investment = $g/$discount*$terminalNOPAT
    if ($mode -eq 'PreFade') { $investment = ($last.Capex-$last.DA+$last.Abandon-$last.Accretion)*(1+$g)+$last.NWC*$g }
    $termBorrow = $investment*$lend
    $termOwner = $termNI-$investment+$termBorrow
    $termValue = $termOwner/($discount-$g)
    $creditValue = [decimal]0
    if ($edition -ge 4) {
        $unexpiredTaxBase = $basicTaxBase-$terminalCreditCash*$creditVariableCost
        $unexpiredLimit = $section163Limit*[math]::Max([decimal]0,$terminalEBIT+($last.DA+$last.Accretion)*(1+$g)-$terminalCreditCash*$creditVariableCost)
        $unexpiredFederalBase = $terminalEBIT-$terminalCreditCash*$creditVariableCost-[math]::Min($unexpiredLimit,$termInterest)
        $unexpiredTax = [math]::Max([decimal]0,$unexpiredFederalBase)*$federal+[math]::Max([decimal]0,$unexpiredTaxBase)*$state
        $annualCreditProfit = $terminalCreditCash*(1-$creditVariableCost)+$termTax-$unexpiredTax
        $creditNumerator = [decimal]1
        $creditDivisor = 1+$discount
        foreach ($survival in $creditSurvival) {
            $creditValue += $annualCreditProfit*$survival*$creditNumerator/$creditDivisor
            $creditNumerator *= 1+$g
            $creditDivisor *= 1+$discount
        }
    }
    $termValue += $creditValue
    $pvTerminal = $termValue/$divisor
    $value = ($operatingPV+$pvTerminal+$independentOpening.Cash+$a.OpenCash)/$independentShares
    @{ID=$id; Rows=$rows; PV=$operatingPV; TVPV=$pvTerminal; Raw=$value; Value=[math]::Max([decimal]0,$value); TermNI=$termNI; TermTax=$termTax; TermNOPAT=$terminalNOPAT; TermInvest=$investment; TermBorrow=$termBorrow; TermOwner=$termOwner; TermValue=$termValue; TermInterest=$termInterest; CreditValue=$creditValue}
}

$prior = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$audit = @{}
foreach ($id in $Prob.Keys) {
    $audit[$id] = @(0..4 | ForEach-Object { Rebuild $id $Rate $_ })
    $benchmark = $prior | Where-Object ID -eq $id
    if ([math]::Abs([decimal]$benchmark.Raw-$audit[$id][0].Raw) -gt [decimal]0.000001) { throw "$id original model has raw $($benchmark.Raw), rebuilt $($audit[$id][0].Raw)" }
    if ($id -eq 'F') {continue}
    foreach ($check in @('PV','TVPV','TermNI','TermNOPAT','TermInvest','TermBorrow')) {
        if ([math]::Abs([decimal]$benchmark.$check-$audit[$id][0].$check) -gt [decimal]0.000001) { throw "$id $check failed" }
    }
}
$weighted = foreach ($edition in 0..4) {
    $sum = [decimal]0
    foreach ($id in $Prob.Keys) {$sum += $Prob[$id]*$audit[$id][$edition].Value}
    $sum
}
$summary = foreach ($id in $Prob.Keys) {
    $old = $audit[$id][0]; $new = $audit[$id][4]
    [pscustomobject]@{
        ID=$id; Prob=$Prob[$id]; Old=$old.Value; BaselineRebuilt=$old.Value; AfterTaxFloor=$audit[$id][1].Value; AfterInterestCap=$audit[$id][2].Value
        AfterClosing=$audit[$id][3].Value; Final=$new.Value; OldRaw=$old.Raw; FinalRaw=$new.Raw; PV=$new.PV; TVPV=$new.TVPV; TermNOPAT=$new.TermNOPAT; TermNI=$new.TermNI; TermTax=$new.TermTax
        TermInvest=$new.TermInvest; TermBorrow=$new.TermBorrow; TermOwner=$new.TermOwner; TermValue=$new.TermValue; TermInterest=$new.TermInterest; CreditValue=$new.CreditValue
        P1Sales=$(if ($new.Rows.Count) {$new.Rows[0].Sales}); P1BookNI=$(if ($new.Rows.Count) {$new.Rows[0].BookNI})
        P2Sales=$(if ($new.Rows.Count) {$new.Rows[1].Sales}); P2BookNI=$(if ($new.Rows.Count) {$new.Rows[1].BookNI})
        P5Real=$(if ($new.Rows.Count) {$new.Rows[4].Sales/$new.Rows[4].Index}); P10Real=$(if ($new.Rows.Count) {$new.Rows[9].Sales/$new.Rows[9].Index})
        Down=(Rebuild $id ($Rate-[decimal]0.01) 4).Value; Up=(Rebuild $id ($Rate+[decimal]0.01) 4).Value
        NoBorrow=(Rebuild $id $Rate 4 'NoBorrow').Value; PreFade=(Rebuild $id $Rate 4 'PreFade').Value
    }
}
'Rate {0:F4}; Shares {1:F6}; Excess {2:F6}; L {3:F9}; Probability weighted stages: {4}' -f $Rate,$independentShares,$independentOpening.Cash,$independentL,($weighted -join ', ')
$summary | Format-Table ID,Old,AfterTaxFloor,AfterInterestCap,Final,FinalRaw,Down,Up,NoBorrow,PreFade
if ($Save) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv') -NoTypeInformation
    foreach ($id in 'A','B','C','D','E') {
        $audit[$id][3].Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") -NoTypeInformation
    }
}

