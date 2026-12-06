param([switch]$Export, [switch]$ShowRanges)
$ErrorActionPreference = 'Stop'

# USD billions and millions of ordinary shares. Source and assumptions in 02-model-notes.md.
$treasury = [decimal]'0.0508'
$erp = [decimal]'0.0462'
$r = $treasury + $erp
$openingCash = [decimal]'3.522'
$cashFloor = [decimal]'0.750'
$openingDebt = [decimal]'10.352'
$bookEquity = [decimal]'5.116'
$excludedDerivatives = [decimal]'0.410'
$latestIC = $bookEquity + $openingDebt - ($openingCash - $cashFloor) - $excludedDerivatives
$L = $openingDebt / $latestIC
$shares = [decimal]'461.128241'
$openingCapital = @{
    PP=12.344; Trade=.287; Advances=2.544; CapitalWC=-1.924; Restricted=2.256
    Other=1.117; Reserve=.750
}
$stub = @{
    ATM=.630; ConfirmedDraw=.388; Escrow=.525; OtherDebt=.900; Advances=.800
    CashOperations=-.180; Capex=2.900; Depreciation=.130
}
$taxPool = [decimal]'.850'
$taxLossUseLimit = [decimal]'.80'
$taxLossEligible = [decimal]'.50'
$inputs = @{
    Growth=.0325; Tax=.25; GpuLife=5.0; GpuUnit=1.0; CloudRate=1.0; SiteUnit=11.25
    SupportCost=.10; PowerCost=.55; Funding=1.0; Advances=1.0; LossPool=$taxPool
    HostRent=1.0; ReturnPremium=.020; StubCapex=$stub.Capex; Shares=$shares; Recovery=0
    WC=.035; SBC=1.0; OpeningGpuCost=26; SecondGpuCost=23
}
$cases = [ordered]@{
 A=@{
    Probability=.30; StubMW=@(100,305,595); P1End=650; P1Gpu=8.80; P1Site=4.00; P1Debt=7.2
    P1Host=0; P1Mine=.025; AverageMW=@(0,750,1000,1400,1600,2000,2350,2700,3025,3200)
    Use=@(.0,.88,.89,.89,.83,.89,.90,.90,.90,.90); Bill=@(0,16.4773,15.7303,15.5056,14.4578,14.1573,13.5556,13.1111,12.5,12.2222)
    Host=@(0,0,0,0,0,0,0,0,0,0); DebtRate=@(.042,.053,.060,.063,.064,.065,.065,.065,.065,.065)
    TermLoanShare=.69; LeaseShare=.18; Sale=@(0,0,0,0,0,0,0,0,0,0); SaleBook=@(0,0,0,0,0,0,0,0,0,0)
    AdvanceEnd=@(4.4,5.2,6,6.7,5,5.5,6,6.5,6.85,7.04); Premium=1
 }
 B=@{
    Probability=.35; StubMW=@(100,285,495); P1End=560; P1Gpu=7.70; P1Site=3.10; P1Debt=5.6
    P1Host=0; P1Mine=.025; AverageMW=@(0,660,790,870,900,980,1040,1100,1160,1200)
    Use=@(0,.87,.87,.85,.78,.85,.85,.85,.85,.85); Bill=@(0,14.9425,13.7931,13.5294,12.8205,11.5294,10.7647,10.1765,9.5882,9.4118)
    Host=@(0,0,0,0,0,0,0,0,0,0); DebtRate=@(.042,.055,.063,.067,.070,.071,.071,.071,.071,.071)
    TermLoanShare=.61; LeaseShare=.18; Sale=@(0,0,0,0,0,0,0,0,0,0); SaleBook=@(0,0,0,0,0,0,0,0,0,0)
    AdvanceEnd=@(4.25,4.5,3.9,3.4,2.2,2,1.8,1.65,1.55,1.55); Premium=0
 }
 C=@{
    Probability=.20; StubMW=@(100,285,440); P1End=465; P1Gpu=6.50; P1Site=2.65; P1Debt=4.75
    P1Host=30; P1Mine=.025; AverageMW=@(0,440,380,290,220,200,190,187,183,180)
    Use=@(0,.87,.86,.83,.76,.81,.82,.82,.82,.82); Bill=@(0,14.9425,13.9535,12.0482,10.5263,9.8765,9.5122,9.1463,8.5366,8.5366)
    Host=@(30,260,500,750,950,1060,1180,1280,1395,1450); DebtRate=@(.042,.055,.064,.068,.069,.068,.066,.064,.062,.061)
    TermLoanShare=.53; LeaseShare=.18; Sale=@(0,2.0,2.6,2.2,.90,0,0,0,0,0); SaleBook=@(0,2.5,3.25,2.75,1.10,0,0,0,0,0)
    AdvanceEnd=@(4.1,3.3,2.6,1.8,.9,.65,.52,.48,.46,.47); Premium=1
 }
 D=@{
    Probability=.10; StubMW=@(100,170,210); P1End=230; P1Gpu=2.10; P1Site=.65; P1Debt=-2.3
    P1Host=0; P1Mine=.040; AverageMW=@(0,265,270,265,250,264,275,285,289,300)
    Use=@(0,.81,.8,.79,.73,.80,.81,.81,.81,.81); Bill=@(0,14.8148,14.0625,12.6582,10.9589,10.5,9.8765,9.5062,8.7037,8.6420)
    Host=@(0,0,0,0,0,0,0,0,0,0); DebtRate=@(.055,.077,.087,.092,.092,.090,.086,.082,.080,.080)
    TermLoanShare=.26; LeaseShare=.08; Sale=@(4.0,2.0,.9,0,0,0,0,0,0,0); SaleBook=@(5.0,2.5,1.1,0,0,0,0,0,0,0)
    AdvanceEnd=@(1.65,.80,.55,.42,.30,.29,.28,.27,.28,.29); Premium=0
 }
}
$defaultProbability = [decimal]'.05'
$runoff = @{
    A=@(0,0,0,0,0,0,0,0,0,0)
    B=@(0,0,0,.75,1.15,1.15,.80,.75,.75,.60)
    C=@(0,1.10,1.65,2.10,2.05,1.75,1.65,.75,0,0)
    D=@(0,0,0,1.30,.95,.95,.75,.55,0,0)
}
$stubDays = @(27,181,157)
$stubUse = @(.90,.88,.87)
$stubBill = @(11.10,15.80,16.30)
$gpuCost = @(0,0,18,17,15,14,13.5,13,12.8,12.5)
$refresh = @(0,.06,.10,.18,.24,.22,.21,.20,.20,.20)
$hostRate = @(1.50,1.50,1.56,1.62,1.50,1.58,1.59,1.60,1.60,1.60)
$restrictedEnd = @(.83,.33,0,0,0,0,0,0,0,0)
$capitalWCRatio = @(-.060,-.055,-.051,-.047,-.045,-.043,-.042,-.041,-.040,-.040)
# Charge for recurring common labor dilution as an economic expense.
$sbcRate = @(.048,.042,.037,.034,.031,.030,.029,.028,.027,.027)
$powerLoad = @(.76,.81,.83,.84,.84,.85,.85,.85,.85,.85)
$overheadFixed = @{A=.410;B=.390;C=.350;D=.270}
$overheadRate = @{A=.050;B=.058;C=.054;D=.066}
# Each range is independent and is based on an observed unit, financing or operating boundary.
$ranges = [ordered]@{
    CloudRate=@(.84,1.15); GpuUnit=@(.85,1.24); GpuLife=@(4,6)
    SupportCost=@(.07,.15); Funding=@(.72,1.16); Advances=@(.62,1.22)
    Growth=@(.025,.0375); Tax=@(.21,.29); PowerCost=@(.40,.79); SiteUnit=@(8.5,13.0)
    HostRent=@(.83,1.20); WC=@(.02,.065); SBC=@(.70,1.45); ReturnPremium=@(.01,.034)
    StubCapex=@(1.9,4.0); Shares=@(424.357381,475.65); LossPool=@(.35,1.45); Recovery=@(0,.75)
}

function Dec($value) { [decimal]$value }
function Limit($a,$b) { if ($a -lt $b) { $a } else { $b } }
function Floor($a,$b) { if ($a -gt $b) { $a } else { $b } }
function Opening-Model($parameters) {
    $op = $openingCapital.Clone()
    $op.PP = (Dec $op.PP) + (Dec $parameters.StubCapex) - (Dec $stub.Depreciation)
    $op.Advances = (Dec $op.Advances) + (Dec $stub.Advances)
    $op.Restricted = (Dec $op.Restricted) - (Dec $stub.Escrow)
    $cash = $openingCash + (Dec $stub.ATM) + (Dec $stub.ConfirmedDraw) + (Dec $stub.Escrow) + (Dec $stub.OtherDebt) + (Dec $stub.Advances) + (Dec $stub.CashOperations) - (Dec $parameters.StubCapex)
    $debt = $openingDebt + (Dec $stub.ConfirmedDraw) + (Dec $stub.OtherDebt)
    $ic = (Dec $op.PP) + (Dec $op.Trade) - (Dec $op.Advances) + (Dec $op.CapitalWC) + (Dec $op.Restricted) + (Dec $op.Other) + $cashFloor
    @{ Op=$op; Cash=$cash; Excess=(Floor 0 ($cash-$cashFloor)); Debt=$debt; IC=$ic; Equity=$ic-$debt }
}

function Value-Case($id,$p,[decimal]$discount,[switch]$NoNew,[switch]$HoldRatios) {
    $c = $cases[$id]
    $open = Opening-Model $p
    $pp = Dec $open.Op.PP
    $otherAsset = Dec $open.Op.Other
    $trade = Dec $open.Op.Trade
    $adv = Dec $open.Op.Advances
    $capWC = Dec $open.Op.CapitalWC
    $restricted = Dec $open.Op.Restricted
    $debt = Dec $open.Debt
    $reserve = $cashFloor
    $equity = Dec $open.Equity
    $pool = Dec $p.LossPool
    $factor = [decimal]1
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $lastEnd = [decimal]0
    $lastHostEnd = [decimal]0
    $lastMW = [decimal]0
    $priorSales = [decimal]0
    $g = Dec $p.Growth
    $tax = Dec $p.Tax
    foreach ($i in 0..9) {
        $year = $i + 1
        $factor *= 1 + $discount
        $hostMW = Dec $c.Host[$i]
        $mine = [decimal]0
        $compute = [decimal]0
        $leaseCompute = [decimal]0
        $mw = Dec $c.AverageMW[$i]
        if ($i -eq 0) {
            foreach ($j in 0..2) {
                $weight = (Dec $stubDays[$j]) / 365
                $mw += (Dec $c.StubMW[$j]) * $weight
                $compute += (Dec $c.StubMW[$j]) * (Dec $stubUse[$j]) * (Dec $stubBill[$j]) * $weight / 1000
            }
            $mine = Dec $c.P1Mine
            $end = Dec $c.P1End
            $hostEnd = $hostMW * 2
        } else {
            $compute = $mw * (Dec $c.Use[$i]) * (Dec $c.Bill[$i]) / 1000
            $end = $mw
            $hostEnd = $hostMW
            if ($i -lt 9) {
                $end += ((Dec $c.AverageMW[$i+1]) - $mw) / 2
                $hostEnd += ((Dec $c.Host[$i+1]) - $hostMW) / 2
            } else {
                $end *= 1 + $g / 2
                $hostEnd *= 1 + $g / 2
            }
        }
        $compute *= Dec $p.CloudRate
        $leaseMix = (Dec $c.LeaseShare) * (1 - (Dec $i) / 20)
        $leaseCompute = $compute * $leaseMix
        $service = $compute - $leaseCompute
        $hosting = $hostMW * (Dec $hostRate[$i]) * (Dec $p.HostRent) / 1000
        $revenue = $service + $leaseCompute + $hosting + $mine
        $power = ($mw * (Dec $p.PowerCost) * (Dec $powerLoad[$i]) + $hostMW * [decimal]'.12') / 1000
        $network = $mw * [decimal]'.61' / 1000
        $directSupport = $compute * (Dec $p.SupportCost)
        $siteOps = ($mw * [decimal]'.33' + $hostMW * [decimal]'.31') / 1000
        $mineCost = $mine * [decimal]'.66'
        $sbc = ($revenue * (Dec $sbcRate[$i]) + [decimal]'.095') * (Dec $p.SBC)
        $rd = [decimal]'.028' + $compute * [decimal]'.014'
        $overhead = (Dec $overheadFixed[$id]) + $revenue * (Dec $overheadRate[$id])
        $gpuUnit = Dec $gpuCost[$i]
        if ($i -eq 0) { $gpuUnit = Dec $p.OpeningGpuCost }
        if ($i -eq 1) { $gpuUnit = Dec $p.SecondGpuCost }
        $gpuUnit *= Dec $p.GpuUnit
        if ($id -eq 'D' -and $i -ge 2) {
            # Retained wholesale cloud uses older, less expensive hardware and a smaller platform.
            $gpuUnit *= [decimal]'.80'
            $overhead -= [decimal]'.14'
            $sbc -= [decimal]'.045' * (Dec $p.SBC)
        }
        $life = Dec $p.GpuLife
        $danda = ($mw * $gpuUnit / $life + ($mw+$hostMW) * (Dec $p.SiteUnit) / 20) / 1000 + [decimal]'.100'
        if ($i -eq 0) {
            $gpuCapex = (Dec $c.P1Gpu) * (Dec $p.GpuUnit) * (Dec $p.OpeningGpuCost) / 24 + (Dec $stub.Capex) - (Dec $p.StubCapex)
            $siteCapex = (Dec $c.P1Site) * (Dec $p.SiteUnit) / [decimal]'10.5'
        } else {
            $gpuCapex = ((Floor 0 ($end-$lastEnd)) + $lastMW * (Dec $refresh[$i]) * 5 / $life) * $gpuUnit / 1000
            $siteCapex = ((Floor 0 ($end+$hostEnd-$lastEnd-$lastHostEnd)) * (Dec $p.SiteUnit) + ($mw+$hostMW) * [decimal]'.365') / 1000
        }
        $capex = $gpuCapex + $siteCapex
        $tradeEnd = $revenue * (Dec $p.WC)
        $advanceEnd = (Dec $c.AdvanceEnd[$i]) * (Dec $p.Advances)
        $capitalWCEnd = $capex * (Dec $capitalWCRatio[$i])
        $restrictedNext = Dec $restrictedEnd[$i]
        $reserveNext = Floor $cashFloor ($revenue * [decimal]'.018')
        $restInvestment = $revenue * [decimal]'.006'
        $sale = Dec $c.Sale[$i]
        $saleBook = Dec $c.SaleBook[$i]
        if ($HoldRatios -and $i -ge 7) {
            $prefade = $rows[6]
            $danda = $revenue * $prefade.DA / $prefade.Revenue
            $capex = $revenue * $prefade.Capex / $prefade.Revenue
            $gpuCapex = $capex * $prefade.GpuCapex / $prefade.Capex
            $siteCapex = $capex - $gpuCapex
            $tradeEnd = $revenue * $prefade.Trade / $prefade.Revenue
            $advanceEnd = $revenue * $prefade.Advance / $prefade.Revenue
            $capitalWCEnd = $revenue * $prefade.CapitalWC / $prefade.Revenue
        }
        $ebit = $revenue - $power - $network - $directSupport - $siteOps - $mineCost - $overhead - $rd - $sbc - $danda
        if ($HoldRatios -and $i -ge 7) {
            $ebit = $revenue * $rows[6].Margin
            $overhead = $revenue - $power - $network - $directSupport - $siteOps - $mineCost - $rd - $sbc - $danda - $ebit
        }
        $interest = $debt * (Dec $c.DebtRate[$i])
        $pretax = $ebit - $interest
        $usePool = [decimal]0
        if ($pretax -gt 0) { $usePool = Limit $pool ($pretax*$taxLossUseLimit) }
        $taxCash = (Floor 0 ($pretax-$usePool)) * $tax
        $pool += (Floor 0 (-$pretax)) * $taxLossEligible - $usePool
        $net = $pretax - $taxCash
        $wcInvest = $tradeEnd - $trade - ($advanceEnd - $adv)
        $otherInvest = $restInvestment + $capitalWCEnd - $capWC + $restrictedNext - $restricted + $reserveNext - $reserve - $sale
        $netInvest = $capex - $danda + $wcInvest + $otherInvest
        $newDraw = [decimal]0
        $repay = Dec $runoff[$id][$i]
        if ($i -eq 0) {
            $plannedDebt = Dec $c.P1Debt
            $newDraw = (Floor 0 $plannedDebt) * (Dec $p.Funding)
            $repay += Floor 0 (-$plannedDebt)
        } elseif ($id -eq 'D' -and $i -le 2) {
            $repay += $sale * [decimal]'.85' + [decimal]'.80'
        } else {
            $borrowShare = Limit $L ((Dec $c.TermLoanShare) * (Dec $p.Funding))
            $newDraw = $borrowShare * (Floor 0 ($netInvest+$sale))
            $repay += $borrowShare * (Floor 0 (-$netInvest-$sale))
            if ($id -eq 'C' -and $i -le 4) { $repay += $sale * [decimal]'.82' }
        }
        if ($NoNew) { $newDraw = [decimal]0 }
        $borrowing = Floor (-$debt) ($newDraw-$repay)
        $owner = $net - $netInvest + $borrowing
        $pv += $owner / $factor
        $pp += $capex - $danda - $saleBook
        $otherAsset += $restInvestment
        $trade=$tradeEnd; $adv=$advanceEnd; $capWC=$capitalWCEnd; $restricted=$restrictedNext; $reserve=$reserveNext
        $debt += $borrowing
        $ic = $pp + $otherAsset + $trade - $adv + $capWC + $restricted + $reserve
        $reportedModelNI = $net - ($saleBook-$sale)
        $equity += $reportedModelNI - $owner
        $difference = $ic - $debt - $equity
        if ([math]::Abs($difference) -gt [decimal]'.000000001' -or $pp -lt 0 -or $debt -lt 0) { throw "Invalid balance sheet $id period $year. Balance $difference, PP&E $pp, debt $debt" }
        $growth = [decimal]0
        if ($priorSales -gt 0) { $growth = $revenue / $priorSales - 1 }
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$year; AvgComputeMW=$mw; HostMW=$hostMW; Service=$service; ComputeLease=$leaseCompute; Hosted=$hosting; Mining=$mine
            Revenue=$revenue; Growth=$growth; Power=$power; Network=$network; Support=$directSupport; SiteOps=$siteOps; MineCost=$mineCost
            SGA=$overhead; RD=$rd; SBC=$sbc; DA=$danda; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$taxCash; NI=$net; BookNI=$reportedModelNI; NOL=$pool
            GpuCapex=$gpuCapex; SiteCapex=$siteCapex; Capex=$capex; WCInvestment=$wcInvest; OtherInvestment=$otherInvest; NetInvestment=$netInvest; Borrow=$borrowing; Owner=$owner; PV=$owner/$factor
            PPE=$pp; OtherOpAssets=$otherAsset; Trade=$trade; Advance=$adv; CapitalWC=$capWC; Restricted=$restricted; Reserve=$reserve; IC=$ic; Debt=$debt; Equity=$equity; BalanceError=$difference
        })
        $lastEnd=$end; $lastHostEnd=$hostEnd; $lastMW=$mw; $priorSales=$revenue
    }
    $final = $rows[9]
    $termR = $discount + (Dec $c.Premium) * (Dec $p.ReturnPremium)
    $termSales = $final.Revenue * (1+$g)
    $termEBIT = $termSales * $final.Margin
    $termNOPAT = $termEBIT * (1-$tax)
    $termInterest = $debt * (Dec $c.DebtRate[9])
    $termNet = ($termEBIT-$termInterest) * (1-$tax)
    $termInv = $termNOPAT * $g / $termR
    $termBorrow = [decimal]0
    if (!$NoNew) { $termBorrow = $L * $termInv }
    $termOwner = $termNet - $termInv + $termBorrow
    $termPV = $termOwner / ($discount-$g) / $factor
    $unfloored = ($pv + $termPV + $open.Excess) * 1000 / (Dec $p.Shares)
    [pscustomobject]@{ID=$id; Rows=$rows; R=$termR; ReinvestShare=$g/$termR; TermSales=$termSales; TermNOPAT=$termNOPAT; TermInterest=$termInterest; TermNet=$termNet; TermInvest=$termInv; TermBorrow=$termBorrow; TermOwner=$termOwner; PVPeriod=$pv; PVTerm=$termPV; Excess=$open.Excess; UF=$unfloored; Value=(Floor 0 $unfloored)}
}

function Value-All($p,[decimal]$discount,[switch]$NoNew,[switch]$HoldRatios) {
    $defaultFactor = (1 + $discount) * (1 + $discount)
    $total = (Dec $p.Recovery) * $defaultProbability / $defaultFactor
    $values = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $v = Value-Case $id $p $discount -NoNew:$NoNew -HoldRatios:$HoldRatios
        $values[$id] = $v
        $total += $v.Value * (Dec $cases[$id].Probability)
    }
    [pscustomobject]@{Weighted=$total; Values=$values}
}
$check = [decimal]1
foreach ($year in 1..2) { $check *= [decimal]'1.10' }
if ([decimal]121 / $check -ne [decimal]100) {throw 'Decimal discount check failed'}
$totalProbability = $defaultProbability
foreach ($id in $cases.Keys) { $totalProbability += Dec $cases[$id].Probability }
if ($totalProbability -ne 1) {throw 'Probabilities do not sum to one'}
$opening = Opening-Model $inputs
if ($opening.Op.Reserve -ne $cashFloor -or $latestIC -ne [decimal]'12.286') {throw 'Opening capital check failed'}
# Rerun the exact model with pre-evidence unit costs to attribute the forecast changes.
$initialEvidenceInputs = $inputs.Clone()
$initialEvidenceInputs.OpeningGpuCost=24
$initialEvidenceInputs.SecondGpuCost=22
$initialEvidenceInputs.SiteUnit=10.5
$beforeEvidence = Value-All $initialEvidenceInputs $r
$gpuEvidenceOnly = $initialEvidenceInputs.Clone()
$gpuEvidenceOnly.OpeningGpuCost=$inputs.OpeningGpuCost
$gpuEvidenceOnly.SecondGpuCost=$inputs.SecondGpuCost
$afterGpuEvidence = Value-All $gpuEvidenceOnly $r
$base=Value-All $inputs $r
"Pre-evidence after financing check: $($beforeEvidence.Weighted) after GPU evidence: $($afterGpuEvidence.Weighted)"
$low=Value-All $inputs ($r-[decimal]'.01')
$high=Value-All $inputs ($r+[decimal]'.01')
$debtOff=Value-All $inputs $r -NoNew
$frozen=Value-All $inputs $r -HoldRatios
"r=$r L=$L adjusted opening debt=$($opening.Debt) IC=$($opening.IC) excess=$($opening.Excess) weighted=$($base.Weighted)"
$summary = foreach ($id in $cases.Keys) {
    $v=$base.Values[$id]
    [pscustomobject]@{ ID=$id; P1=$v.Rows[0].Revenue; P5=$v.Rows[4].Revenue; P10=$v.Rows[9].Revenue; Margin=$v.Rows[9].Margin; EndDebt=$v.Rows[9].Debt; R=$v.R; Reinvestment=$v.ReinvestShare; TermNOPAT=$v.TermNOPAT; TermNI=$v.TermNet; TermInvest=$v.TermInvest; TermBorrow=$v.TermBorrow; TermOwner=$v.TermOwner; PVPeriods=$v.PVPeriod; PVTerminal=$v.PVTerm; Unfloored=$v.UF; Base=$v.Value; Low=$low.Values[$id].Value; High=$high.Values[$id].Value; NoBorrow=$debtOff.Values[$id].Value; HoldRatios=$frozen.Values[$id].Value }
}
if ($Export) {
    foreach ($id in $cases.Keys) { $base.Values[$id].Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") }
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-summary.csv')
}
$summary | Format-Table ID,P1,P5,P10,Margin,EndDebt,PVPeriods,PVTerminal,Unfloored,Base,Low,High,NoBorrow,HoldRatios -AutoSize
if ($ShowRanges) {
    $results = foreach ($key in $ranges.Keys) {
        $left=$initialEvidenceInputs.Clone()
        $right=$initialEvidenceInputs.Clone()
        $left[$key]=$ranges[$key][0]
        $right[$key]=$ranges[$key][1]
        $lo=(Value-All $left $r).Weighted
        $hi=(Value-All $right $r).Weighted
        [pscustomobject]@{Input=$key; Baseline=$initialEvidenceInputs[$key]; LowInput=$left[$key]; HighInput=$right[$key]; LowValue=$lo; HighValue=$hi; Swing=[math]::Abs($lo-$hi)}
    }
    $ranked = $results | Sort-Object -Property Swing -Descending
    if ($Export) { $ranked | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranges.csv') }
    $ranked | Format-Table -AutoSize
}




