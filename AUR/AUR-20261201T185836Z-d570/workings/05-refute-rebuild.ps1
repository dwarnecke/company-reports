param([switch]$FullSchedule)
$ErrorActionPreference = 'Stop'

# USD millions except mileage, percentages and dollars per share.
# Source rows from the FY2025 10-K and September 2026 10-Q.
$annual = @{
    Revenue=3; Direct=17; RD=745; SG=142; EBIT=-901; Net=-816; DA=30; Capex=31; SBC=188
    AssetsMove=-9; LiabMove=67; LeaseMove=-29; CFO=-581; Derivative=29; OtherIncome=56
}
$annual24 = @{
    Revenue=0; Direct=0; RD=676; SG=110; EBIT=-786; Net=-748; DA=21; Capex=34; SBC=144
    AssetsMove=-22; LiabMove=-3; LeaseMove=-26; CFO=-611; Derivative=-24; OtherIncome=62
}
$annual23 = @{
    Revenue=0; Direct=0; RD=716; SG=119; EBIT=-835; Net=-796; DA=21; Capex=15; SBC=160
    AssetsMove=1; LiabMove=22; LeaseMove=-25; CFO=-598; Derivative=-20; OtherIncome=59
}
$nine26 = @{
    Revenue=6; Direct=21; RD=609; SG=143; EBIT=-767; Net=-727; DA=18; Capex=92; SBC=160
    AssetsMove=-2; LiabMove=2; LeaseMove=-19; CFO=-554; Derivative=-4; OtherIncome=44
}
$nine25 = @{
    Revenue=2; Direct=11; RD=551; SG=103; EBIT=-663; Net=-610; DA=17; Capex=23; SBC=140
    AssetsMove=-6; LiabMove=46; LeaseMove=-21; CFO=-435; Derivative=12; OtherIncome=41
}
$balance = @{
    Cash=141; ShortInvest=893; OtherCurrentAsset=31; CurrentRestricted=4
    OtherLongAsset=55; LongRestricted=13; CurrentOperatingLiability=100; OtherLongLiability=8
    Property=189; Tech=617; LeaseAsset=81; CurrentLease=10; LongLease=70; FundedDebt=0
}
$bridge = @{
    UsedDays=61; QuarterDays=92; ForwardDays=31; Months2027Days=334; YearDays=365
    CashUse=250; Revenue=3; Direct=12; RD=205; SG=50; SBC=57; DA=7; Capex=58; OtherIncome=10
    CashMinimum=100
}
$inputs = @{
    Treasury=[decimal]0.0493; ERP=[decimal]0.0462; Shares=[decimal]2164.616126230769
    Federal=[decimal]0.21; State=[decimal]0.04; Texas=[decimal]0.0075
    NolLimit=[decimal]0.80; CreditTaxExemption=[decimal]0.025; CreditMinimum=[decimal]0.25
    AlternateTax=[decimal]0.15; AlternateThreshold=[decimal]1000; Interest=[decimal]0.1025
    OldNol=2688; OldCredits=248; OldUsable=[decimal]0.50; RecentUsable=[decimal]0.75
    Pretax2023=-796; Pretax2024=-748; Pretax2025=-816; FadePeriod=8
    TexasCompensationShare=[decimal]0.50; TexasRevenueCeiling=[decimal]0.70; TexasStandardDeduction=1
}
$historicCapital = @{
    FY24=@{OtherCA=31; OtherAssets=43; Restricted=16; PPE=104; Tech=617; ROU=120; OperatingCL=89; Lease=121; OtherLiabilities=5}
    FY25=@{OtherCA=41; OtherAssets=38; Restricted=14; PPE=103; Tech=617; ROU=85; OperatingCL=100; Lease=84; OtherLiabilities=4}
}

# Import only Model's input matrix. No model functions, schedules or output enter this build.
$definition = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$assignment = [regex]::Match($definition,'(?ms)^\$cases = \[ordered\]@\{.*?^\}\r?\n\$distress = @\{[^\r\n]+\}')
if (!$assignment.Success) { throw 'Driver matrix missing.' }
. ([scriptblock]::Create($assignment.Value))
$cases.A.DBilled = @(.840,.856,.862,.868,.874,.880,.880,.880,.880,.880)
$cases.B.DBilled = @(.820,.836,.842,.848,.854,.860,.860,.860,.860,.860)

function Smaller([decimal]$x,[decimal]$y) { if ($x -lt $y) { $x } else { $y } }
function Larger([decimal]$x,[decimal]$y) { if ($x -gt $y) { $x } else { $y } }
function Factor([decimal]$rate,[int]$period) {
    $denominator = [decimal]1
    for ($year=0; $year -lt $period; $year++) { $denominator *= 1 + $rate }
    return [decimal]1 / $denominator
}
function RoundValue([decimal]$value,[int]$places=4) {
    return [decimal]::Round($value,$places).ToString("F$places",[CultureInfo]::InvariantCulture)
}

if ((Factor 0.10 2) * [decimal]121 -ne [decimal]100) { throw 'Discount check failed.' }
$rate = $inputs.Treasury + $inputs.ERP
$ttm = @{}
foreach ($key in $annual.Keys) { $ttm[$key] = [decimal]$annual[$key]+$nine26[$key]-$nine25[$key] }
$ttm.Gross = $ttm.Revenue - $ttm.Direct
$ttm.WCInvestment = -($ttm.AssetsMove + $ttm.LiabMove)
$ttm.LeaseInclusiveInvestment = $ttm.WCInvestment - $ttm.LeaseMove
$ttm.OwnerFlowProxy = $ttm.EBIT + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
foreach ($history in @($ttm,$annual,$annual24,$annual23)) {
    if ($history.Revenue-$history.Direct-$history.RD-$history.SG -ne $history.EBIT -or
        $history.EBIT+$history.Derivative+$history.OtherIncome -ne $history.Net) { throw 'Historical statement fails reconciliation.' }
}
Write-Output ('TTM ' + (($ttm.GetEnumerator() | Sort-Object Name | ForEach-Object {"$($_.Name)=$($_.Value)"}) -join ' '))
foreach ($year in @('FY24','FY25')) {
    $h=$historicCapital[$year]
    $h.IC=[decimal]$bridge.CashMinimum+$h.OtherCA+$h.OtherAssets-$h.Restricted+$h.PPE+$h.Tech+$h.ROU-$h.OperatingCL-$h.Lease-$h.OtherLiabilities
}
$avgCapital=($historicCapital.FY24.IC+$historicCapital.FY25.IC)/2
Write-Output "FY24/FY25 operating capital $($historicCapital.FY24.IC) / $($historicCapital.FY25.IC), FY25 EBIT return $(RoundValue ($annual.EBIT/$avgCapital))."

$q4Elapsed = [decimal]$bridge.UsedDays/$bridge.QuarterDays
$q4Stub = [decimal]$bridge.ForwardDays/$bridge.QuarterDays
$nextStub = [decimal]$bridge.Months2027Days/$bridge.YearDays
$liquidCash = $balance.Cash + $balance.ShortInvest - $q4Elapsed*$bridge.CashUse
$excess = $liquidCash - $bridge.CashMinimum
$otherAssets = [decimal]$balance.OtherLongAsset - $balance.LongRestricted
$otherLiabilities = [decimal]$balance.OtherLongLiability
$leaseNet = [decimal]$balance.LeaseAsset - $balance.CurrentLease - $balance.LongLease
$initialWC = [decimal]$bridge.CashMinimum + $balance.OtherCurrentAsset - $balance.CurrentRestricted - $balance.CurrentOperatingLiability
$invested = $initialWC + $balance.Property + $balance.Tech + $leaseNet + $otherAssets - $otherLiabilities
$debtShare = [decimal]$balance.FundedDebt/$invested
$startingProperty = $balance.Property + $q4Elapsed*($bridge.Capex-$bridge.DA)
$startingEquity = $invested + $startingProperty - $balance.Property - $balance.FundedDebt
$priorLoss = -$nine26.Net + $q4Elapsed*($bridge.Direct+$bridge.RD+$bridge.SG-$bridge.Revenue-$bridge.OtherIncome)
if ($q4Elapsed+$q4Stub -ne 1 -or $bridge.ForwardDays+$bridge.Months2027Days -ne 365) { throw 'Timing does not span the valuation year.' }

function NewTaxLedger {
    @{
        Old=$inputs.OldNol*$inputs.OldUsable; Nols=$priorLoss*$inputs.RecentUsable
        Credits=$inputs.OldCredits*$inputs.OldUsable; AltCredit=[decimal]0
        BookNols=$priorLoss-$inputs.Pretax2023-$inputs.Pretax2024-$inputs.Pretax2025
        Earnings=[Collections.Generic.Queue[decimal]]::new([decimal[]]@($inputs.Pretax2024,$inputs.Pretax2025,-$priorLoss))
        SubjectToAlternate=$false
    }
}
function CashTax($ledger,[int]$year,[decimal]$bookProfit,[decimal]$techD,[decimal]$stateTax,[decimal]$impairment) {
    [decimal]$income = $bookProfit + $techD - $stateTax
    [decimal]$afs = $bookProfit - $stateTax - $impairment
    [decimal]$afsSum=0
    foreach ($prior in $ledger.Earnings) { $afsSum += $prior }
    if ($afsSum -gt 3*$inputs.AlternateThreshold) { $ledger.SubjectToAlternate=$true }
    $null = $ledger.Earnings.Dequeue()
    $ledger.Earnings.Enqueue($afs)
    if ($year -eq 10) { $ledger.Old=[decimal]0 }
    [decimal]$minimum=0
    if ($afs -lt 0) {
        $ledger.BookNols -= $afs
    } else {
        $offset = Smaller $ledger.BookNols ($afs*$inputs.NolLimit)
        $ledger.BookNols -= $offset
        if ($ledger.SubjectToAlternate) { $minimum = $inputs.AlternateTax*($afs-$offset) }
    }
    [decimal]$regular=0
    if ($income -lt 0) {
        $ledger.Nols -= $income
    } else {
        $used = Smaller ($ledger.Nols+$ledger.Old) ($inputs.NolLimit*$income)
        $oldUsed = Smaller $used $ledger.Old
        $ledger.Old -= $oldUsed
        $ledger.Nols -= ($used-$oldUsed)
        $regular = ($income-$used)*$inputs.Federal
        $section38Floor = $inputs.CreditMinimum*(Larger 0 ($regular-$inputs.CreditTaxExemption))
        $currentCredit = Smaller $ledger.Credits (Larger 0 ($regular-(Larger $section38Floor $minimum)))
        $regular -= $currentCredit
        $ledger.Credits -= $currentCredit
    }
    if ($regular -lt $minimum) {
        $ledger.AltCredit += $minimum-$regular
        return $stateTax + $minimum
    }
    $recapture = Smaller $ledger.AltCredit ($regular-$minimum)
    $ledger.AltCredit -= $recapture
    return $stateTax + $regular - $recapture
}
function TexasFreightTax([decimal]$revenue,[decimal]$gross,[decimal]$rd,[decimal]$sg,[decimal]$sbc,[bool]$correctTexas) {
    $margin = $gross
    if ($correctTexas) {
        # No sale of goods in C. Estimate qualified compensation from cash platform
        # and overhead expenses, and allow the alternative standard deduction.
        $eligibleCompensation = $inputs.TexasCompensationShare*($rd+$sg-$sbc)
        $margin = $revenue-(Larger $eligibleCompensation $inputs.TexasStandardDeduction)
    }
    return $inputs.Texas*(Larger 0 (Smaller ($revenue*$inputs.TexasRevenueCeiling) $margin))
}
function ComputeCase([string]$id,[decimal]$discount,[decimal]$leverage,[bool]$hold,[bool]$removeRent,[bool]$valueFederalTail,[bool]$correctTexas=$false) {
    $c = $cases[$id]
    $ledger = NewTaxLedger
    $ppe = $startingProperty
    [decimal]$tech = $balance.Tech
    $priorWC = $initialWC
    $equity = $startingEquity
    [decimal]$debt = $balance.FundedDebt
    [decimal]$cashPV = 0
    [decimal]$contribution = 0
    [decimal]$maxResidual = 0
    $schedule = [Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        $p=$i+1
        [decimal]$portion=1
        [decimal]$partQuarter=0
        if ($i -eq 0) { $portion=$nextStub; $partQuarter=$q4Stub }
        $road = [decimal]$c.TTrucks[$i]*[decimal]$c.TMiles[$i]*$portion/1000
        $driver = [decimal]$c.DTrucks[$i]*[decimal]$c.DMiles[$i]*$portion/1000
        $tRevenue = $road*[decimal]$c.TBilled[$i]*[decimal]$c.TPrice[$i] + $bridge.Revenue*$partQuarter
        $dRevenue = $driver*[decimal]$c.DBilled[$i]*[decimal]$c.DPrice[$i]
        $sales = $tRevenue+$dRevenue
        [decimal]$techD=$c.TechAmort[$i]
        $direct=$road*[decimal]$c.RoadCost[$i]+$driver*[decimal]$c.KitCost[$i]+$portion*[decimal]$c.FixedCost[$i]+$techD+$partQuarter*$bridge.Direct
        $research=$portion*[decimal]$c.RD[$i]+$partQuarter*$bridge.RD
        $overhead=$portion*[decimal]$c.SGA[$i]+$partQuarter*$bridge.SG
        $sbc=$portion*[decimal]$c.SBC[$i]+$partQuarter*$bridge.SBC
        $capex=$portion*[decimal]$c.Capex[$i]+$partQuarter*$bridge.Capex
        $da=$portion*[decimal]$c.PropertyDA[$i]+$partQuarter*$bridge.DA+$techD
        $ar=[decimal]$c.Prepayments[$i]+$sales*[decimal]$c.AssetRatio
        $ap=[decimal]$c.PayrollAccrual[$i]+$sales*[decimal]$c.LiabilityRatio
        [decimal]$reserve=$c.Reserve[$i]
        if ($hold -and $p -gt $inputs.FadePeriod) {
            $anchor=$schedule[$inputs.FadePeriod-1]
            $ratio=$sales/$anchor.Sales
            $direct=$anchor.Direct*$ratio
            $research=$anchor.RD*$ratio
            $overhead=$anchor.SG*$ratio
            $sbc=$anchor.SBC*$ratio
            $capex=$anchor.Capex*$ratio
            $da=$anchor.DA*$ratio
            $ar=$anchor.WC*$ratio-$reserve+$ap
        }
        $gross=$sales-$direct
        $op=$gross-$research-$overhead
        $interest=$debt*$inputs.Interest
        $beforeTax=$op-$interest
        [decimal]$impairment=0
        if ($p -eq 1) { $impairment=$c.Impairment }
        $state=$inputs.State*(Larger 0 ($beforeTax+$techD))
        if ($id -eq 'C') { $state=TexasFreightTax $sales $gross $research $overhead $sbc $correctTexas }
        $tax = CashTax $ledger $p $beforeTax $techD $state $impairment
        $net = $beforeTax-$tax
        $wc = $reserve+$ar-$ap
        $wcMove = $wc-$priorWC
        $investment = $capex+$wcMove-$da
        $borrow = Larger (-$debt) ($leverage*$investment)
        $owner = $net+$da-$capex-$wcMove+$borrow
        $debt += $borrow
        $ppe += $capex-($da-$techD)
        $tech -= $techD+$impairment
        $lease=[decimal]$c.LeaseLiability[$i]
        $assets=$reserve+$ar+$ppe+$tech+$lease+$leaseNet+$otherAssets
        $liabs=$ap+$lease+$otherLiabilities
        $equity += $net-$impairment-$owner
        $residual=[math]::Abs([decimal]($assets-$liabs-$debt-$equity))
        $maxResidual=Larger $residual $maxResidual
        if ($residual -gt [decimal]0.000001 -or $ppe -lt 0 -or $tech -lt 0) { throw "Balance check failed for $id period $p." }
        $priorWC=$wc
        $pv=$owner*(Factor $discount $p)
        $cashPV += $pv
        $contribution += Larger 0 (-$owner)
        $schedule.Add([pscustomobject]@{
            P=$p; Sales=$sales; TaaS=$tRevenue; DaaS=$dRevenue; Direct=$direct; Gross=$gross; RD=$research; SG=$overhead
            SBC=$sbc; EBIT=$op; State=$state; Taxes=$tax; NI=$net; DA=$da; Capex=$capex; WC=$wc; WCMove=$wcMove
            Investment=$investment; Debt=$debt; CashFlow=$owner; PV=$pv; Assets=$assets; Liabilities=$liabs; Equity=$equity
        })
    }
    $p10=$schedule[9]
    [decimal]$g=$c.G
    [decimal]$capitalReturn=$discount
    if ($c.MoatR -gt 0 -and !$removeRent) { $capitalReturn=$c.MoatR }
    $growth=1+$g
    $sales11=$p10.Sales*$growth
    $op11=$p10.EBIT*$growth
    $state11=$inputs.State*(Larger 0 $op11)
    if ($id -eq 'C') { $state11=TexasFreightTax $sales11 ($p10.Gross*$growth) ($p10.RD*$growth) ($p10.SG*$growth) ($p10.SBC*$growth) $correctTexas }
    $interest11=$debt*$inputs.Interest
    $normalizeTax11=$state11+$inputs.Federal*(Larger 0 ($op11-$interest11-$state11))
    $nopat11=$op11-$state11-$inputs.Federal*(Larger 0 ($op11-$state11))
    $net11=$op11-$interest11-$normalizeTax11
    $invest11=$nopat11*($g/$capitalReturn)
    $cash11=$net11-$invest11+($leverage*$invest11)
    $terminal=$cash11/($discount-$g)
    $terminalPV=$terminal*(Factor $discount 10)
    [decimal]$finiteTaxPV=0
    $endNol=$ledger.Old+$ledger.Nols
    $endCredits=$ledger.Credits
    $lastTaxBenefitPeriod=0
    if ($valueFederalTail -and $op11 -gt 0) {
        # Same modeled tax pools and ordering. Preserve normalized perpetual cash flow.
        # The filing says the remaining legacy credit pool starts expiring in 2037.
        # Allow P11 credit utilization, and give the unknown later vintages zero value.
        $growthFromP11=[decimal]1
        for ($p=11; $p -le 200; $p++) {
            if ($p -gt 11) { $ledger.Credits=[decimal]0 }
            if ($ledger.Nols+$ledger.Old+$ledger.Credits+$ledger.AltCredit -le [decimal]0.000001) { break }
            $terminalIncome=$op11*$growthFromP11-$interest11
            $terminalState=$state11*$growthFromP11
            $payable = CashTax $ledger $p $terminalIncome 0 $terminalState 0
            $ordinary = $terminalState+$inputs.Federal*(Larger 0 ($terminalIncome-$terminalState))
            $finiteTaxPV += ($ordinary-$payable)*(Factor $discount $p)
            $lastTaxBenefitPeriod=$p
            $growthFromP11 *= $growth
        }
    }
    $raw=$cashPV+$terminalPV+$excess+$finiteTaxPV
    [pscustomobject]@{
        ID=$id; Rows=$schedule; G=$g; R=$capitalReturn; P11Sales=$sales11; P11EBIT=$op11; P11NOPAT=$nopat11
        P11Investment=$invest11; P11Owner=$cash11; Terminal=$terminal; TerminalPV=$terminalPV; OwnerPV=$cashPV
        FiniteTaxPV=$finiteTaxPV; RawEquity=$raw; Raw=$raw/$inputs.Shares
        Value=(Larger 0 $raw)/$inputs.Shares; NOL=$endNol; Credits=$endCredits; BalanceCheck=$maxResidual
        OwnerContribution=$contribution; ContributionBeyondExcess=(Larger 0 ($contribution-$excess))
        LastTaxBenefitPeriod=$lastTaxBenefitPeriod; P11StateTax=$state11
    }
}
function DistressValue([decimal]$discount) {
    $assets=$liquidCash-$distress.RunwayCashUse+$distress.RestrictedRecovery+$distress.OtherAssetRecovery+$distress.PPERecovery+$distress.IPRecovery
    $claims=[decimal]$distress.OperatingClaims+$distress.LeaseExit+$distress.PurchaseExit+$distress.WindDown+$balance.FundedDebt
    $raw=($assets-$claims)*(Factor $discount $distress.DistributionYear)/$inputs.Shares
    [pscustomobject]@{Assets=$assets; Claims=$claims; Distribution=$assets-$claims; Raw=$raw; Value=(Larger 0 $raw)}
}

$probability = [decimal]$distress.Probability
foreach ($id in $cases.Keys) { $probability += [decimal]$cases[$id].Probability }
if ($probability -ne 1) { throw 'Probabilities do not add to one.' }
Write-Output "r=$rate L=$debtShare liquid=$(RoundValue $liquidCash) excess=$(RoundValue $excess) initialWC=$initialWC invested=$invested PPE=$(RoundValue $startingProperty) equity=$(RoundValue $startingEquity) probability=$probability"
Write-Output "Discount factors P1=$(RoundValue (Factor $rate 1) 6) P2=$(RoundValue (Factor $rate 2) 6) P10=$(RoundValue (Factor $rate 10) 6) P11=$(RoundValue (Factor $rate 11) 6)"
[decimal]$original=0; [decimal]$afterR=0; [decimal]$afterFederal=0; [decimal]$final=0
foreach ($id in $cases.Keys) {
    $base=ComputeCase $id $rate $debtShare $false $false $false
    $rFix=ComputeCase $id $rate $debtShare $false $true $false
    $federalFix=ComputeCase $id $rate $debtShare $false $true $true
    $correct=ComputeCase $id $rate $debtShare $false $true $true $true
    $lower=ComputeCase $id ($rate-[decimal]0.01) $debtShare $false $true $true $true
    $upper=ComputeCase $id ($rate+[decimal]0.01) $debtShare $false $true $true $true
    $noDebt=ComputeCase $id $rate 0 $false $true $true $true
    $freeze=ComputeCase $id $rate $debtShare $true $true $true $true
    $baseFreeze=ComputeCase $id $rate $debtShare $true $false $false
    [decimal]$prob=$cases[$id].Probability
    $original += $prob*$base.Value
    $afterR += $prob*$rFix.Value
    $afterFederal += $prob*$federalFix.Value
    $final += $prob*$correct.Value
    foreach ($result in @($base,$rFix,$federalFix,$correct)) {
        Write-Output (("$id " + (@('R','P11Sales','P11EBIT','P11StateTax','P11NOPAT','P11Investment','P11Owner','Terminal','TerminalPV','OwnerPV','FiniteTaxPV','LastTaxBenefitPeriod','RawEquity','Raw','Value','OwnerContribution','ContributionBeyondExcess','NOL','Credits','BalanceCheck') | ForEach-Object {"$_=$(RoundValue $result.$_)"}) -join ' '))
    }
    Write-Output "$id base freeze $(RoundValue $baseFreeze.Raw) | corrected raw sensitivities $(RoundValue $lower.Raw) / $(RoundValue $upper.Raw) / $(RoundValue $noDebt.Raw) / $(RoundValue $freeze.Raw)"
    $p1=$correct.Rows[0]; $p5=$correct.Rows[4]; $p8=$correct.Rows[7]; $p9=$correct.Rows[8]; $p10=$correct.Rows[9]
    Write-Output "$id P1 sales=$(RoundValue $p1.Sales) OCF=$(RoundValue $p1.CashFlow) | P5 sales=$(RoundValue $p5.Sales) delta=$(RoundValue ($p5.Sales/$cases[$id].Weigh5-1)) | P10 sales=$(RoundValue $p10.Sales) delta=$(RoundValue ($p10.Sales/$cases[$id].Weigh10-1)) growth=$(RoundValue ($p10.Sales/$p9.Sales-1))"
    Write-Output "$id P9 to P10 incrementSales=$(RoundValue ($p10.Sales-$p9.Sales)) incrementEBIT=$(RoundValue ($p10.EBIT-$p9.EBIT)) incrementGross=$(RoundValue ($p10.Gross-$p9.Gross)) capexP10=$(RoundValue $p10.Capex) DA_P10=$(RoundValue $p10.DA) netInvestmentP10=$(RoundValue $p10.Investment) P8 EBIT margin=$(RoundValue ($p8.EBIT/$p8.Sales)) P10 EBIT margin=$(RoundValue ($p10.EBIT/$p10.Sales))"
    Write-Output "$id P8 capex/DA/WC relative to sales $(RoundValue ($p8.Capex/$p8.Sales)) / $(RoundValue ($p8.DA/$p8.Sales)) / $(RoundValue ($p8.WC/$p8.Sales))."
    if ($FullSchedule) {
        foreach ($row in $correct.Rows) {
            Write-Output ('| '+$id+' P'+$row.P+' | '+((@('Sales','Gross','EBIT','State','Taxes','NI','DA','Capex','WCMove','Investment','CashFlow','PV','Assets','Liabilities','Equity') | ForEach-Object { RoundValue $row.$_ 2 }) -join ' | ')+' |')
        }
    }
}
$d=DistressValue $rate
$original += [decimal]$distress.Probability*$d.Value
$afterR += [decimal]$distress.Probability*$d.Value
$afterFederal += [decimal]$distress.Probability*$d.Value
$final += [decimal]$distress.Probability*$d.Value
Write-Output "D assets=$(RoundValue $d.Assets) claims=$(RoundValue $d.Claims) recovery=$(RoundValue $d.Distribution) raw=$(RoundValue $d.Raw) value=$(RoundValue $d.Value)"
Write-Output "WEIGHTED original=$(RoundValue $original 6) after R=$(RoundValue $afterR 6) after federal=$(RoundValue $afterFederal 6) final=$(RoundValue $final 6) moat effect=$(RoundValue ($afterR-$original) 6) federal effect=$(RoundValue ($afterFederal-$afterR) 6) Texas effect=$(RoundValue ($final-$afterFederal) 6)"
