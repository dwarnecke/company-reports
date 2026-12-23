param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# USD millions except per share. Operating inputs are transcribed from the
# filed FY26 lines, Model driver assumptions and the Research size cases.
$asOf = [datetime]'2026-12-21'
$rf = [decimal]0.0498
$erp = [decimal]0.0462
$g = .0225
$affiliateGrowth = .015
$ordinaryAndOldAwards = 78.863047
# Form 4 transaction codes: new share-settled grants (A), and withholding
# (F) for already included awards. A cash-settled new grant adds no shares.
$newShareAwards = @(426944,94876,85388,16603,59297,84250,18975,201612)
$withheldAt16 = @(30612,28212,5501,5010,4349,4522,850,705,1674,2055,1243,1614,5690,4109)
$withheldAt1515 = @(3612,2608,516,446,531,2890,356)
$huangSettledAt16 = 15603 + 60510
$huangSettledAt1515 = 6628
$huangRemainingCashOnly = 11840
$withholding16 = ($withheldAt16 | Measure-Object -Sum).Sum
$withholding1515 = ($withheldAt1515 | Measure-Object -Sum).Sum
$newStockUnits = ($newShareAwards | Measure-Object -Sum).Sum
$publicAwardChange = ($newStockUnits-$withholding16-$withholding1515-$huangSettledAt16-$huangSettledAt1515-$huangRemainingCashOnly)/1e6
$awardStubCash = (($withholding16+$huangSettledAt16)*16+($withholding1515+$huangSettledAt1515)*15.15)/1e6
$fySales = 15168.0
$historicalCash = 886.0
$cashAfterRedemption = $historicalCash - 25 - 1
$operatingCash = 350.0
$blockedCash = 125.0
$debtInitial = 2383.0 - 25
$bookDebt = 2352.0
$otherNetOperatingAssets = 1808 + 20 + 986 - 369 - 90 + $blockedCash - 639 - 98
$minorityCapital = 293 + 88
$initialTools = 241 + 369
$initialPlant = 1401 + 290
$otherCurrentNet = 495 - 404 - 656 - 241
$receivables0 = 1975
$inventory0 = 690
$payables0 = 2654
$wc0 = $receivables0 + $inventory0 - $payables0 + $otherCurrentNet + $operatingCash
$capital0 = $otherNetOperatingAssets + $initialTools + $initialPlant + $wc0
$leverage = $bookDebt / $capital0
$bridgeFrac = ($asOf - [datetime]'2026-09-30').Days / 92
$salesFY27 = @(7200,4540,3260)
$salesQ1FY27 = @(1725,1100,825)
$salesQ1FY28 = @(1805,1110,835)
$capexFY27 = @(145,108,59)
$capexQ1Diff = @(3,1,2)
$q1LabDiff = @(3,1,1)
$interCompanyFraction = 1.0 / 150
$sellSideTax = @(.23,.27,.25)
$fixedTax = @(17,19,12)
$loadOverheads = @(.45,.22,.33)
$usLossDrag = @(200,180,160,140,115,90,70,50,35,20)
$unitCycle = @(1,.992,.84,.91,.976,1,1,1,1,1)
$pricingCycle = @(1,.998,.95,.978,.993,1,1,1,1,1)
$laborCycle = @(0,.001,.021,.009,.003,0,0,0,0,0)
$spendCycle = @(1,1.03,.77,.95,1.03,1,1,1,1,1)
$cycleReserve = @(0,0,0,0,0,0,0,.2,.65,1)
$capitalBlend = @(.2,.6,1)
$improvement = @(.05,.14,.24,.38,.51,.65,.78,.88,.96,1)
$wcDrag = @(65,15,90,40,10,0,0,0,0,0)
$toolDrag = @(15,5,30,32,18,4,0,0,0,0)
$ordinaryRestructuring = @(84,77,87,82,78,73,74,76,78,80)
$ceaseLabor = @(0,0,0,0,0,8,18,28,28,28)
$ceaseCost = @(0,0,0,0,0,12,10,5,0,0)
$zero = @(0,0,0,0,0,0,0,0,0,0)
$history = @(
    @{Label='Americas'; Sales=7369; Materials=4795; Conversion=1967; SGandE=208; DA=125; Amort=2; Fixed=.22; Capex=.0195; MatureDA=.0190; Price=.006; OwnedMix=0; Production=@(.010,.013,.010,.011,.010,.010,.009,.009,.009); Awards=@(.014,.013,.010,.010,.009,.009,.008,.008,.007)}
    @{Label='EMEA'; Sales=4742; Materials=2900; Conversion=1541; SGandE=193; DA=112; Amort=0; Fixed=.20; Capex=.0220; MatureDA=.0215; Price=.004; OwnedMix=0; Production=@(.007,.011,.009,.009,.008,.008,.008,.008,.008); Awards=@(.002,.005,.003,.003,.003,.003,.003,.003,.003)}
    @{Label='Asia'; Sales=3148; Materials=2197; Conversion=448; SGandE=119; DA=96; Amort=45; Fixed=.17; Capex=.0210; MatureDA=.0220; Price=.009; OwnedMix=.008; Production=@(.026,.025,.024,.022,.021,.020,.019,.018,.017); Awards=@(.021,.018,.015,.013,.013,.011,.010,.009,.008)}
)
$cases = [ordered]@{
    A=@{Name='Program Renewal'; P=.45; Scale=@(0,0,0); Uptake=$zero; Spend=$zero; Closure=$zero; Sell=$zero; Interest=.074; Distributions=@(64,73,50,65,74,79,80,81,82,83); Research=@(16500,19500)}
    B=@{Name='Modular Adoption'; P=.20; Scale=@(.24,.15,.27); Uptake=@(0,.08,.17,.28,.46,.63,.78,.90,.98,1); Spend=@(0,30,42,50,60,51,39,28,16,6); Closure=$zero; Sell=$zero; Interest=.071; Distributions=@(64,74,51,66,76,81,83,85,87,88); Research=@(18000,24000)}
    C=@{Name='Captivity Breaks'; P=.15; Scale=@(-.24,-.15,-.28); Uptake=@(0,.12,.32,.53,.72,.85,.94,1,1,1); Spend=@(0,9,4,-7,-12,-12,-7,-4,0,0); Closure=@(0,12,24,45,40,22,9,0,0,0); Sell=@(0,0,0,14,20,12,0,0,0,0); Interest=.082; Distributions=@(64,69,44,53,58,61,62,63,64,65); Research=@(13500,14500)}
    D=@{Name='European Exit'; P=.10; Scale=@(0,-.52,0); Uptake=@(0,.07,.25,.55,.93,1,1,1,1,1); Spend=@(0,10,16,9,-15,-18,-8,0,0,0); Closure=@(0,14,45,108,88,35,14,0,0,0); Sell=@(0,0,0,45,65,24,0,0,0,0); Interest=.080; Distributions=@(64,72,49,62,69,73,74,75,76,77); Research=@(14000,16500)}
}
$cases.F = $cases.A.Clone()
$cases.F.Name = 'Tax Shield Lost'
$cases.F.P = .05
$faway = @{ USDToCNY=6.7083; DirectOld=.50; IndirectNew=.49; ContractRMBm=317.70631990; PaidToAdientRMBm=158.85315995; CY25ProfitRMBm=125.6777; JanMay26ProfitRMBm=12.0496 }
$creditor = @{ EBITDA=490; Multiple=4.5; ABL=420; Burn=420+440+90; AffiliateRecovery=220; Priority=145; NCI=175; Term=1100; Unsecured=1235; Other=5; Year=4; P=.05 }
$partner = @{Probability=.05; Start=3; Exit=6; AtRiskShare=.45; ExitMultiple=5.5; Name='Partner Cash Block'}
$modularProbabilityShift = .05
$r = [double]($rf + $erp)
$historicalVariableCost = ($history | ForEach-Object { $_.Materials + $_.Conversion } | Measure-Object -Sum).Sum
$transactionCash = $faway.PaidToAdientRMBm / $faway.USDToCNY
$transactionPartnerCost = $faway.ContractRMBm * $faway.IndirectNew / $faway.USDToCNY
$transactionAnnualLostShare = ($faway.DirectOld - $faway.IndirectNew) * ($faway.CY25ProfitRMBm + $faway.JanMay26ProfitRMBm * 12 / 5) / 2 / $faway.USDToCNY

function Get-Segment([int]$j, [int]$i, [double]$organic, [string]$id, $case, [switch]$Normal) {
    $h = $history[$j]
    $ramp = $case.Uptake[$i]
    $scale = 1 + $case.Scale[$j] * $ramp
    $previousScale = 1 + $case.Scale[$j] * $case.Uptake[[math]::Max(0,$i-1)]
    $currentCapacityWeight = .35
    if ($id -eq 'D' -and $j -eq 1) { $currentCapacityWeight = .50 }
    $load = [math]::Min(1.2, $currentCapacityWeight * $scale + (1-$currentCapacityWeight) * $previousScale)
    $midcycle = $organic * $scale
    $revenue = $midcycle
    $unitLoss = 0
    $idleCost = 0
    if (!$Normal) {
        $revenue *= $unitCycle[$i] * $pricingCycle[$i]
        $unitLoss = 1-$unitCycle[$i]
        $idleCost = $midcycle * $laborCycle[$i]
    }
    $efficiency = $improvement[$i]
    $materialDelta = ($h.OwnedMix - .0035) * $efficiency
    $conversionSaving = .036 * $efficiency
    $adminDelta = -.0012 * $efficiency
    $retiredLines = 0
    switch ($id) {
        B { $materialDelta -= .0020*$ramp; $conversionSaving += .048*$ramp; $adminDelta += .0015*$ramp }
        C { $materialDelta += .0060*$ramp; $retiredLines = $ceaseLabor[$i]*@(0.45,0.15,0.40)[$j] }
        D { if ($j -eq 1) { $materialDelta -= .0050*$ramp; $conversionSaving += .060*$ramp; $adminDelta -= .0030*$ramp } }
    }
    $material = $revenue * ($h.Materials / $h.Sales + $materialDelta)
    $fixedLabor = $h.Conversion * $h.Fixed * [math]::Pow($organic/$h.Sales,.78) * $load * (1-.025*$efficiency)
    $variableLabor = $h.Conversion * (1-$h.Fixed) * $revenue / $h.Sales * (1-$conversionSaving)
    $conversion = $fixedLabor + $variableLabor + $idleCost - $retiredLines
    $overhead = $revenue * ($h.SGandE/$h.Sales + $adminDelta)
    $da = $midcycle * ((1-$efficiency)*$h.DA/$h.Sales + $efficiency*$h.MatureDA) * (1-.25*$unitLoss)
    $capex = $midcycle * $h.Capex * $spendCycle[$i]
    if ($i -eq 0) {
        $capex = $capexFY27[$j]+$bridgeFrac*$capexQ1Diff[$j]
        $conversion -= $bridgeFrac*$q1LabDiff[$j]
        $overhead += $bridgeFrac
        $da -= (6 + $bridgeFrac*7/4)*$h.Amort/47
    }
    $capex += $case.Spend[$i]*@(0.40,0.25,0.35)[$j]
    [pscustomobject]@{ Sales=$revenue; Normal=$midcycle; Materials=$material; Labor=$conversion; Overhead=$overhead; DA=$da; Capex=$capex; EBIT=$revenue-$material-$conversion-$overhead-$da }
}

function Get-Sum($objects, [string]$column) {
    ($objects | Measure-Object -Property $column -Sum).Sum
}

function Get-CoreOperations([string]$id, $case) {
    $columns = for ($j=0; $j -lt 3; $j++) {
        $h = $history[$j]
        $sales = $salesFY27[$j] + $bridgeFrac*($salesQ1FY28[$j]-$salesQ1FY27[$j])
        $rows = for ($i=0; $i -lt 10; $i++) {
            if ($i -gt 0) { $sales *= (1+$h.Price)*(1+$h.Production[$i-1])*(1+$h.Awards[$i-1]) }
            $actual = Get-Segment $j $i $sales $id $case
            $penalty = 0
            if ($i -in 1..4) {
                $normal = Get-Segment $j $i $sales $id $case -Normal
                $penalty = $normal.EBIT/$normal.Sales-$actual.EBIT/$actual.Sales
            }
            $actual | Add-Member NoteProperty Penalty $penalty -PassThru
        }
        $shortfall = (Get-Sum $rows Penalty) / 10
        for ($i=7; $i -lt 10; $i++) {
            $current = $rows[$i]
            $expense = $current.Sales*$shortfall*$cycleReserve[$i]
            $current.Labor += $expense
            $current.EBIT -= $expense
        }
        ,$rows
    }
    for ($i=0; $i -lt 10; $i++) {
        $seg = @($columns[0][$i],$columns[1][$i],$columns[2][$i])
        $gross = Get-Sum $seg Sales
        $normalSales = (Get-Sum $seg Normal)*(1-$interCompanyFraction)
        $netSales = $gross*(1-$interCompanyFraction)
        $materials = (Get-Sum $seg Materials)-$gross*$interCompanyFraction
        $labor = Get-Sum $seg Labor
        $corporate = 90*[math]::Pow($normalSales/$fySales,.62)
        $sbc = 34*$normalSales/$fySales
        $closure = $ordinaryRestructuring[$i]+$case.Closure[$i]
        if ($id -eq 'C') { $closure += $ceaseCost[$i] }
        $ebit = (Get-Sum $seg EBIT)-$corporate-$sbc-$closure
        $nci = 82*(.55*$seg[0].Sales/$history[0].Sales+.45*$seg[2].Sales/$history[2].Sales)*(1-.60*(1-$unitCycle[$i]))
        $wc = $receivables0*$netSales/$fySales + ($inventory0-$payables0)*($materials+$labor)/$historicalVariableCost + ($otherCurrentNet+$operatingCash)*$normalSales/$fySales + $wcDrag[$i]
        $tools = $initialTools*$normalSales/$fySales+$toolDrag[$i]+.45*$case.Spend[$i]
        [pscustomobject]@{Period=$i+1; Segment=$seg; Sales=$netSales; Materials=$materials; Labor=$labor; Admin=(Get-Sum $seg Overhead); Corporate=$corporate; SBC=$sbc; Restructuring=$closure; EBIT=$ebit; DA=(Get-Sum $seg DA); Capex=(Get-Sum $seg Capex); NCI=$nci; WC=$wc; Tools=$tools; Sale=$case.Sell[$i] }
    }
}

function Get-TaxExpense($op, [double]$interest, [int]$period, [double]$remainingTaxDollars, [string]$id, [double]$growthFactor=1, [double]$extraEbit=0) {
    $pretax = @(for ($j=0; $j -lt 3; $j++) {
        ($op.Segment[$j].EBIT + $extraEbit*$op.Segment[$j].Sales/(Get-Sum $op.Segment Sales) - ($op.Corporate+$op.SBC+$op.Restructuring)*$loadOverheads[$j])*$growthFactor - $interest*$loadOverheads[$j]
    })
    $expense = 0.0
    for ($j=0; $j -lt 3; $j++) {
        $expense += [math]::Max(0,$pretax[$j])*$sellSideTax[$j] + $fixedTax[$j]*$op.Segment[$j].Sales/$history[$j].Sales*$growthFactor
    }
    $use = 0.0
    if ($period -le 10) {
        $ceiling = 24.0
        if ($period -gt 7) { $ceiling = 9.0 }
        if ($id -eq 'F' -and $period -ge 3) { $ceiling *= .10 }
        $use = [math]::Min($remainingTaxDollars,[math]::Min($ceiling,.21*[math]::Max(0,.50*$pretax[0]-$usLossDrag[$period-1])))
    }
    @{ Tax=$expense-$use; Benefit=$use }
}

function Get-CaseValue([string]$id, $case, $ops, [double]$rate, [double]$loanShare, [double]$shares, [bool]$useTransaction, [double]$stubAwardCash, [switch]$Peak) {
    # Match Model's sensitivity convention: the solved explicit capex ratio
    # uses the base return. Terminal reinvestment uses each sensitivity's R.
    $last = $ops[-1]
    $lastNopat = $last.EBIT*(1+$g) - (Get-TaxExpense $last 0 11 0 $id (1+$g)).Tax
    $steadyCapexRatio = (($g/$r)*$lastNopat+$last.DA*(1+$g)-$g*($last.WC+$last.Tools))/($last.Sales*(1+$g))
    $adjustedCapex = @(for ($i=0; $i -lt 10; $i++) {
        if ($i -le 6) { $ops[$i].Capex }
        else { (1-$capitalBlend[$i-7])*$ops[$i].Capex+$capitalBlend[$i-7]*$steadyCapexRatio*$ops[$i].Sales }
    })
    $peakOp = $ops | Sort-Object @{Expression={$_.EBIT/$_.Sales};Descending=$true},Period | Select-Object -First 1
    $debt = $debtInitial
    $plant = $initialPlant
    $equity = $capital0-$debt-$minorityCapital
    $lastWorking = $wc0
    $lastTools = $initialTools
    $pvs = 0.0
    $pvAffiliate = 0.0
    $ltInterest = $case.Interest
    $taxDollars = .21*520
    $periods = @(foreach ($op in $ops) {
        $p = $op.Period
        $da = $op.DA
        $capex = $adjustedCapex[$p-1]
        $working = $op.WC
        $operatingIncome = $op.EBIT
        if ($Peak -and $p -ge $peakOp.Period) {
            $scale = $op.Sales/$peakOp.Sales
            $da = $peakOp.DA*$scale
            $capex = $adjustedCapex[$peakOp.Period-1]*$scale
            $working = $peakOp.WC*$scale
            $operatingIncome = $peakOp.EBIT*$scale
        }
        $rateDebt = $ltInterest
        if ($p -lt 5) { $rateDebt = .076 }
        $interest = $debt*$rateDebt
        $tax = Get-TaxExpense $op $interest $p $taxDollars $id 1 ($operatingIncome-$op.EBIT)
        $taxDollars -= $tax.Benefit
        $income = $operatingIncome-$interest-$tax.Tax-$op.NCI
        $wcUse = $working-$lastWorking
        $other = $op.Tools-$lastTools-$op.Sale
        $investment = $capex-$da+$wcUse+$other
        $loan = $loanShare*$investment
        $coreCash = $income-$investment+$loan
        $plant += $capex-$da-$op.Sale
        $equity += $income-$coreCash
        $debt += $loan
        $invested = $plant+$working+$op.Tools+$otherNetOperatingAssets
        $balance = $invested-$debt-$equity-$minorityCapital
        if ([math]::Abs($balance) -gt 1e-8) { throw "$id period $p fails to balance by $balance" }
        $discount = [math]::Pow(1+$rate,-$p)
        $aff = $case.Distributions[$p-1]
        $buyout = 0
        if ($id -eq 'G' -and $p -ge $partner.Start) {
            $aff *= 1-$partner.AtRiskShare
            if ($p -eq $partner.Exit) { $buyout = $partner.ExitMultiple*$partner.AtRiskShare*$case.Distributions[$p-1] }
        }
        if ($useTransaction -and $p -gt 1) { $aff -= $transactionAnnualLostShare }
        $pvs += $discount*$coreCash
        $pvAffiliate += $discount*($aff+$buyout)
        [pscustomobject]@{ID=$id;Period=$p;Sales=$op.Sales;Americas=$op.Segment[0].Sales;EMEA=$op.Segment[1].Sales;Asia=$op.Segment[2].Sales;Materials=$op.Materials;Labor=$op.Labor;Admin=$op.Admin;Corporate=$op.Corporate;SBC=$op.SBC;Restructuring=$op.Restructuring;EBIT=$operatingIncome;Interest=$interest;Tax=$tax.Tax;NCI=$op.NCI;Net=$income;Capex=$capex;DA=$da;WcUse=$wcUse;Other=$other;Investment=$investment;Borrowing=$loan;Flow=$coreCash;AffiliateCash=$aff;AffiliateSale=$buyout;Plant=$plant;WC=$working;Tools=$op.Tools;OtherNetAssets=$otherNetOperatingAssets;Debt=$debt;Equity=$equity;MinorityCapital=$minorityCapital;Invested=$invested;Check=$balance}
        $lastWorking = $working
        $lastTools = $op.Tools
    })
    $end = $periods[-1]
    $scale = 1+$g
    $terminalEbit = $scale*$end.EBIT
    $terminalInterest = $ltInterest*$debt
    $peakAdjustment = $end.EBIT-$last.EBIT
    $terminalTax = (Get-TaxExpense $last $terminalInterest 11 0 $id $scale $peakAdjustment).Tax
    $terminalNopat = $terminalEbit-(Get-TaxExpense $last 0 11 0 $id $scale $peakAdjustment).Tax
    $terminalNet = $terminalEbit-$terminalInterest-$terminalTax-$scale*$end.NCI
    $terminalInvestment = $g/$rate*$terminalNopat
    $terminalBorrow = $loanShare*$terminalInvestment
    $terminalFlow = $terminalNet-$terminalInvestment+$terminalBorrow
    $pt = [math]::Pow(1+$rate,-10)
    $pvTerminal = $terminalFlow/($rate-$g)*$pt
    $pvAffiliate += $end.AffiliateCash*(1+$affiliateGrowth)/($rate-$affiliateGrowth)*$pt
    $cash = $cashAfterRedemption-$operatingCash-$blockedCash-$stubAwardCash
    if ($useTransaction) {
        $cash += $transactionCash
        $pvAffiliate -= $transactionPartnerCost
    }
    $value = ($pvs+$pvTerminal+$pvAffiliate+$cash)/$shares
    [pscustomobject]@{ID=$id;Value=$value;Years=$periods;CorePV=$pvs;TerminalPV=$pvTerminal;AffiliatePV=$pvAffiliate;Cash=$cash;TerminalSales=$scale*$end.Sales;TerminalEBIT=$terminalEbit;TerminalInterest=$terminalInterest;TerminalTax=$terminalTax;TerminalNet=$terminalNet;TerminalNOPAT=$terminalNopat;TerminalDA=$scale*$end.DA;TerminalCapex=$terminalInvestment+$scale*$end.DA-$g*($end.WC+$end.Tools);TerminalInvestment=$terminalInvestment;TerminalBorrowing=$terminalBorrow;TerminalFlow=$terminalFlow;FirstPeak=$peakOp.Period}
}

function Get-Recovery([double]$rate,[double]$shares,[bool]$useTransaction,[double]$stubAwardCash) {
    $operating = $creditor.EBITDA*$creditor.Multiple
    $cash = $cashAfterRedemption+$creditor.ABL-$creditor.Burn-$stubAwardCash
    $affiliate = $creditor.AffiliateRecovery
    if ($useTransaction) { $cash += $transactionCash; $affiliate -= $transactionPartnerCost }
    $assetValue = $operating+$cash+$affiliate
    $claims = $creditor.Priority+$creditor.NCI+$creditor.Term+$creditor.ABL+$creditor.Unsecured+$creditor.Other
    $raw = ($assetValue-$claims)/[math]::Pow(1+$rate,$creditor.Year)/$shares
    [pscustomobject]@{ID='E';Value=[math]::Max(0,$raw); Raw=$raw; Operating=$operating; Cash=$cash; Affiliate=$affiliate; Claims=$claims; Residual=$assetValue-$claims}
}

function Get-Stage([bool]$transaction,[bool]$jointVenture,[bool]$grant,[bool]$modularOdds,[switch]$Sensitivities) {
    $shares = $ordinaryAndOldAwards
    $stubAwardCash = 0.0
    if ($grant) { $shares += $publicAwardChange; $stubAwardCash = $awardStubCash }
    $rows = [ordered]@{}
    $annual = @()
    $terminals = @()
    $tests = @()
    foreach ($id in @('A','B','C','D','E','F','G')) {
        if ($id -eq 'G' -and !$jointVenture) { continue }
        if ($id -eq 'E') {
            $recovery = Get-Recovery $r $shares $transaction $stubAwardCash
            $rows.E = [pscustomobject]@{ID='E';Name='Creditor Restructuring';Probability=$creditor.P;Value=$recovery.Value}
            $tests += [pscustomobject]@{ID='E';Low=(Get-Recovery ($r-.01) $shares $transaction $stubAwardCash).Value;High=(Get-Recovery ($r+.01) $shares $transaction $stubAwardCash).Value;NoBorrow=$recovery.Value;Peak=$recovery.Value}
            continue
        }
        $core = $id
        if ($id -eq 'G') { $core = 'A' }
        $case = $cases[$core]
        $probability = $case.P
        $name = $case.Name
        if ($id -eq 'G') { $probability = $partner.Probability; $name = $partner.Name }
        if ($id -eq 'A' -and $jointVenture) { $probability -= $partner.Probability }
        if ($id -eq 'A' -and $modularOdds) { $probability += $modularProbabilityShift }
        if ($id -eq 'B' -and $modularOdds) { $probability -= $modularProbabilityShift }
        $ops = @(Get-CoreOperations $core $case)
        $v = Get-CaseValue $id $case $ops $r $leverage $shares $transaction $stubAwardCash
        $annual += $v.Years
        $terminals += $v | Select-Object * -ExcludeProperty Years
        $rows[$id] = [pscustomobject]@{ID=$id;Name=$name;Probability=$probability;Value=$v.Value;P5=$v.Years[4].Sales;P10=$v.Years[9].Sales;Gap5=$v.Years[4].Sales/$case.Research[0]-1;Gap10=$v.Years[9].Sales/$case.Research[1]-1}
        if ($Sensitivities) {
            $tests += [pscustomobject]@{
                ID=$id
                Low=(Get-CaseValue $id $case $ops ($r-.01) $leverage $shares $transaction $stubAwardCash).Value
                High=(Get-CaseValue $id $case $ops ($r+.01) $leverage $shares $transaction $stubAwardCash).Value
                NoBorrow=(Get-CaseValue $id $case $ops $r 0 $shares $transaction $stubAwardCash).Value
                Peak=(Get-CaseValue $id $case $ops $r $leverage $shares $transaction $stubAwardCash -Peak).Value
            }
        }
    }
    $printedValue = [decimal]0
    $probabilitySum = [decimal]0
    foreach ($row in $rows.Values) {
        $probabilitySum += [decimal]$row.Probability
        $printedValue += [decimal]$row.Probability*[math]::Round([decimal]$row.Value,2,[MidpointRounding]::AwayFromZero)
    }
    if ($probabilitySum -ne 1) { throw "Probability sum $probabilitySum" }
    [pscustomobject]@{Outcomes=$rows;Annual=$annual;Terminal=$terminals;Sensitivity=$tests;Recovery=$recovery;Weighted=$printedValue;Shares=$shares}
}

$baseline = Get-Stage $false $false $false $false
$withTransaction = Get-Stage $true $false $false $false
$withPartner = Get-Stage $true $true $false $false
$withAwards = Get-Stage $true $true $true $false
$corrected = Get-Stage $true $true $true $true -Sensitivities
$stages = @($baseline,$withTransaction,$withPartner,$withAwards,$corrected)
for ($i=0; $i -lt $stages.Count; $i++) {
    "Stage $i, weighted from printed prices: $($stages[$i].Weighted)"
    $stages[$i].Outcomes.Values | Format-Table -AutoSize
}
"Transaction receipt $transactionCash; partner value used $transactionPartnerCost; recurring annual difference $transactionAnnualLostShare. Shares $($corrected.Shares), r $r, L $leverage"
"Known shares: grants $newStockUnits, 16-dollar withholding $withholding16, 15.15-dollar withholding $withholding1515, cash settled $($huangSettledAt16+$huangSettledAt1515), future known cash units $huangRemainingCashOnly. Award stub cash $awardStubCash."
$corrected.Sensitivity | Format-Table -AutoSize
$corrected.Recovery | Format-List
$corrected.Terminal | Format-Table ID,Value,CorePV,TerminalPV,AffiliatePV,Cash,TerminalInvestment,TerminalFlow -AutoSize
if ($WriteTables) {
    for ($i=0; $i -lt $stages.Count; $i++) {
        $stages[$i].Outcomes.Values | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-values-stage-$i.csv") -NoTypeInformation -Encoding utf8
    }
    $corrected.Annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation -Encoding utf8
    $corrected.Terminal | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation -Encoding utf8
    $corrected.Sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding utf8
    $corrected.Recovery | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recovery.csv') -NoTypeInformation -Encoding utf8
}
