param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

# Filed USD billions, dates, and the executable model's operating assumptions.
# No valuation or annual result from the saved model enters the independent engine.
[decimal]$rf = .0508
[decimal]$erp = .0462
[decimal]$discount = $rf + $erp
[decimal]$growth = .036
[decimal]$protectedReturn = .14
[decimal]$shares = [decimal]4.773629865 + [decimal]0.121
[decimal]$cashAug = 23.975
[decimal]$principal = 61.079
[decimal]$shareholderEquity = 99.690
[decimal]$operatingCash = 4
[decimal]$goodwill = 97.801
[decimal]$taxPayable = 2.186
[decimal]$span2026 = [decimal]33 / 91
[decimal]$span2027 = [decimal]34 / 91
[decimal]$capitalAug = $shareholderEquity + $principal - ($cashAug - $operatingCash)
[decimal]$debtShare = $principal / $capitalAug
[decimal]$wcAug = $operatingCash + [decimal]13.707 + [decimal]4.523 - 4 +
    [decimal]7.187 - [decimal]9.501 + [decimal]0.289
[decimal]$augResidual = $capitalAug - $wcAug - [decimal]3.144 - [decimal]26.325 - $goodwill
[decimal]$wcOpen = $wcAug + [decimal]3.8 + [decimal]1.7 - [decimal]1.5 + [decimal]0.7 - [decimal]0.4
[decimal]$acquiredOpen = [decimal]26.325 - [decimal]2.008 - [decimal]6.98 * $span2026 / 4
[decimal]$capexStub = [decimal]0.55 + [decimal]0.60 * $span2026
[decimal]$cashOpen = $cashAug + [decimal]16.8 + 18 * $span2026 - $capexStub - [decimal]3.103 - 4
[decimal]$cashFromProse = $cashAug + 17 + [decimal]18.3 * $span2026 -
    ([decimal]0.45 + [decimal]0.55 * $span2026) - [decimal]3.103 - 4
[decimal]$startPpe = [decimal]3.144 + $capexStub - [decimal]0.25
[decimal]$firstAI = [decimal]108.5 - [decimal]24.5 * $span2026 + 31 * $span2027
[decimal]$firstOther = [decimal]18.4 - [decimal]4.45 * $span2026 + [decimal]4.65 * $span2027
[decimal]$firstSoft = [decimal]34.25 - [decimal]8.65 * $span2026 + [decimal]8.80 * $span2027
[decimal]$firstTotal = $firstAI + $firstOther + $firstSoft

$paths = @{
 A = @{GW='0 24 26 0 0 28.8 31.1 32.9 34.4 35.3'; Price='5.35 5.4 5.5 5.35 5.5 5.55 5.5 5.43 5.36 5.38'; Cost='.355 .367 .383 .435 .400 .404 .415 .425 .433 .440'}
 B = @{GW='0 29.5 34 0 0 39 45 49 52.6 55'; Price='5.35 5.95 6.6 6.7 7 7 7.03 7.04 7.04 7.07'; Cost='.355 .4295 .523 .5905 .566 .558 .565 .570 .575 .580'}
 C = @{GW='0 21 18 0 0 15.6 13.9 12.9 12.4 12.55'; Price='5.35 4.9 4.65 4.45 4.2 4.2 4.1 4.06 4.04 4.12'; Cost='.355 .416 .470 .532 .505 .500 .505 .511 .516 .520'}
 E = @{GW='0 19 15 0 0 16.1 18.5 20.4 21.6 22.4'; Price='5.35 5 4.9 4.8 4.8 4.68 4.58 4.54 4.52 4.56'; Cost='.355 .433 .485 .537 .496 .464 .449 .447 .452 .454'}
 G = @{GW='0 19 14.4 0 0 14.55 16.1 17.5 18.3 18.9'; Price='5.35 5.1 4.9 4.68 4.8 4.7 4.55 4.51 4.50 4.56'; Cost='.355 .413 .480 .541 .500 .487 .483 .480 .480 .480'}
}
$paths.D = $paths.A
$common = @{
    OtherVolume='1 1.03 1.09 0 0 1.16 1.20 1.245 1.28 1.32'
    OtherPrice='1 1.01 1.04 1 1.02 1.04 1.06 1.073 1.080 1.093'
    GoodSeats='0 1.035 1.067 1.077 1.113 1.155 1.19 1.24 1.274 1.314'
    GoodPrice='1 1.01 1.015 1.02 1.025 1.028 1.03 1.038 1.045 1.05'
    BadSeats='0 .96 .85 .72 .64 .59 .52 .50 .502 .510'
    BadPrice='1 1.02 1.02 .99 .965 .95 .92 .91 .91 .918'
    Timing='0 .80 .40 .20 0 0 0 0 0 0'
    Trade='46 48 50 56 52 49 48 48 48 48'
    Stock='62 64 66 82 70 62 60 60 60 60'
    Pay='48 47 48 50 49 49 49 49 49 49'
    Amort='6.88 5.73 4.58 3.38 2.05 .75 .27 0 0 0'
    RF='.35 .55 .60 0 0 0 0 0 0 0'
    Tax='.155 .165 .175 .18 .18 .18 .18 .18 .18 .18'
    Coupon='.047 .048 .050 .052 .053 .054 .055 .055 .055 .055'
    Advance='1.1 2.8 3.4 2.1 1.1 .4 0 0 0 0'
    Loss='0 4 12 4 0 0 0 0 0 0'
}
foreach ($k in @($common.Keys)) { $common[$k] = [decimal[]]($common[$k].Split(' ')) }
foreach ($id in @('A','B','C','E','G')) {
    foreach ($k in @($paths[$id].Keys)) { $paths[$id][$k] = [decimal[]]($paths[$id][$k].Split(' ')) }
}

# Lifetime outcome weights and original fiscal-year trailing figures.
$probs = [ordered]@{A=[decimal]0.35; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.10; E=[decimal]0.10; F=[decimal]0.02; G=[decimal]0.08}
$names = @{A='Custom Silicon Compounds'; B='Rack Platform Wins'; C='Design Wins Erode'; D='VMware Renewals Break';
    E='Lease Credit Breaks'; F='Broadcom Restructures'; G='Compute Payback Fails'}
$targets = @{A=@(195,250);B=@(285,450);C=@(110,110);D=@(185,230);E=@(125,160);G=@(115,145)}
$ttm = [ordered]@{Revenue=@(63.887,71.089,45.872); EBIT=@(25.484,35.306,17.976); NI=@(23.126,29.747,14.608)}

function Price-Path([string]$Id,[decimal]$Rate,[string]$Toggle) {
    $factor = [decimal]1
    if ($Id -eq 'F') {
        $shortfall = [decimal]72 + 8 - $principal - 32 - 12 - 5
        foreach ($p in 1..3) { $factor *= (1+$Rate) }
        return [pscustomobject]@{Price=[math]::Max([decimal]0,$shortfall/$factor/$shares); Raw=$shortfall/$factor/$shares}
    }
    $program = $paths[$Id]
    $state = @{Ppe=$startPpe; Patents=$acquiredOpen; Debt=$principal; WC=$wcOpen; Advance=[decimal]0;
        TaxLiability=$taxPayable; Equity=$wcOpen+$startPpe+$acquiredOpen+$goodwill+$augResidual-$principal}
    $stream = [System.Collections.Generic.List[object]]::new()
    [decimal]$pv = 0
    foreach ($y in 1..10) {
        $j = $y - 1
        $eff = [decimal]([math]::Min($j,6)) / 6
        $phase = [decimal]([math]::Min($j,8)) / 8
        $frail = $Id -in @('C','E','G')
        $shock = [decimal]1
        if ($y -eq 4) { $shock = [decimal]0.88 }
        if ($y -eq 5) { $shock = [decimal]0.968 }
        [decimal]$served = $program.GW[$j]
        [decimal]$otherUnits = $common.OtherVolume[$j]
        if ($y -in @(4,5)) {
            $served = $program.GW[2] * $shock
            $otherUnits = $common.OtherVolume[2] * $shock
        }
        [decimal]$ai = $served * $program.Price[$j]
        if ($y -eq 1) { $ai = $firstAI }
        [decimal]$otherChip = $firstOther * $otherUnits * $common.OtherPrice[$j]
        if ($frail) { $otherChip *= 1 - [decimal]0.08 * $j / 9 }
        [decimal]$chips = $ai + $otherChip
        [decimal]$license = 24 * $common.GoodSeats[$j] * $common.GoodPrice[$j]
        if ($Id -eq 'D') { $license = 24 * $common.BadSeats[$j] * $common.BadPrice[$j] }
        if ($Id -in @('E','G')) { $license *= 1 - [decimal]0.06 * $j / 9 }
        [decimal]$software = $license + [decimal]8.8 * (1 - [decimal]0.008 * $j) + $common.Timing[$j]
        if ($y -eq 1) { $software = $firstSoft }
        [decimal]$sales = $chips + $software

        [decimal]$rack = .79
        if ($Id -eq 'B') { $rack += [decimal]0.07 * [math]::Min($j,5) / 5 }
        if ($Id -eq 'C') { $rack -= [decimal]0.18 * $eff }
        [decimal]$fabric = .35 + [decimal]0.04 * $eff
        if ($Id -eq 'C' -and $y -gt 1) { $fabric += [decimal]0.065 }
        if ($y -eq 4) { $fabric += [decimal]0.035 }
        [decimal]$matureChipCost = .37 + [decimal]0.05 * $phase
        if ($y -eq 4) { $matureChipCost += [decimal]0.04 }
        [decimal]$costChip = $ai * ($rack * $program.Cost[$j] + (1-$rack) * $fabric) + $otherChip * $matureChipCost
        [decimal]$costSoft = $software * ([decimal]0.082 + [decimal]0.026 * $phase)
        if ($Id -eq 'D') { $costSoft += $software * [decimal]0.045 * $eff }
        [decimal]$engineering = [decimal]5.25 + [decimal]0.02*$chips + [decimal]0.036*$software + [decimal]0.18*$j
        if ($Id -eq 'B') { $engineering += [decimal]0.012 * ($chips-$firstAI-$firstOther) }
        [decimal]$overhead = [decimal]1.15 + [decimal]0.013*$sales + [decimal]0.06*$j
        [decimal]$sbc = [decimal]8.2 + [decimal]0.020*($sales-$firstTotal) + [decimal]0.23*$j
        [decimal]$restructure = .30
        if ($j -in @(2,3,4) -and $Id -in @('C','D','E','G')) { $restructure = .80 }
        [decimal]$ppa = [math]::Min($state.Patents,$common.Amort[$j])
        [decimal]$wear = [decimal]0.225 * $state.Ppe
        [decimal]$physicalCapex = [decimal]0.0165*$chips + [decimal]0.010*$software + $common.RF[$j]
        if ($Id -eq 'B') { $physicalCapex += [decimal]0.005*$chips }
        if ($y -eq 4) { $physicalCapex -= [decimal]0.003*$chips }
        [decimal]$receivableDays = $common.Trade[$j]
        if ($Id -eq 'B' -and $y -gt 1) { $receivableDays += 10 }
        if ($Id -eq 'E' -and $y -in @(2,3,4)) { $receivableDays += 14 }
        [decimal]$working = ($receivableDays*$chips + 37*$software +
            ($common.Stock[$j]-$common.Pay[$j])*$costChip) / 365 +
            $software*([decimal]0.22 + [decimal]0.025*$common.Timing[$j] - [decimal]0.265) +
            [math]::Max([decimal]4,[decimal]0.025*$sales) + [decimal]0.003*$sales
        [decimal]$advance = $common.Advance[$j]
        if ($Id -eq 'B') { $advance *= [decimal]1.8 }
        if ($Id -eq 'E') { $advance *= [decimal]1.25 }
        [decimal]$ebit = $sales-$costChip-$costSoft-$engineering-$overhead-$sbc-$restructure-$ppa-$wear
        if ($Toggle -eq 'Frozen' -and $y -gt 6) {
            $anchor = $stream[5]
            [decimal]$scale = $sales / $anchor.Revenue
            $physicalCapex = $scale*$anchor.Capex
            [decimal]$fixedDA = $scale*$anchor.DA
            $ppa = [math]::Min($ppa,$fixedDA)
            $wear = $fixedDA - $ppa
            $working = $scale*$anchor.WC
            $ebit = $scale*$anchor.EBIT
        }
        [decimal]$coupon = $common.Coupon[$j]
        if ($Id -eq 'E' -and $y -in @(3,4,5,6)) { $coupon += [decimal]0.012 }
        [decimal]$interest = $state.Debt * $coupon
        [decimal]$cashTax = [math]::Max([decimal]0,($ebit-$interest)*$common.Tax[$j])
        [decimal]$loss = 0
        if ($Id -eq 'E') { $loss = $common.Loss[$j] }
        [decimal]$ni = $ebit-$interest-$cashTax-$loss

        [decimal]$oldCapital = $state.Ppe + $state.Patents + $state.WC + $state.Advance +
            $goodwill + $augResidual + ($taxPayable-$state.TaxLiability)
        [decimal]$taxSettlement = $state.TaxLiability
        $state.TaxLiability = [decimal]0
        $state.Ppe += $physicalCapex-$wear
        $state.Patents -= $ppa
        [decimal]$deltaWC = $working-$state.WC
        [decimal]$otherInvest = $advance-$state.Advance+$taxSettlement
        $state.WC = $working
        $state.Advance = $advance
        [decimal]$capital = $state.Ppe + $state.Patents + $working + $advance + $goodwill + $augResidual + $taxPayable
        [decimal]$invest = $capital-$oldCapital
        [decimal]$advanceDebt = $debtShare*$invest
        if (($Id -eq 'E' -and $y -in @(2,3,4)) -or $Toggle -eq 'NoNewBorrow') {
            $advanceDebt = [math]::Min([decimal]0,$advanceDebt)
        }
        if ($Toggle -eq 'FlatDebt') { $advanceDebt = 0 }
        $advanceDebt = [math]::Max(-$state.Debt,$advanceDebt)
        [decimal]$ocf = $ni+$ppa+$wear-$physicalCapex-$deltaWC-$otherInvest+$advanceDebt
        $state.Debt += $advanceDebt
        $state.Equity += $ni-$ocf
        [decimal]$balance = $capital-$state.Debt-$state.Equity
        if ([math]::Abs($balance) -gt [decimal]0.000000001) { throw "Balance $Id/$y $balance" }
        $factor *= 1+$Rate
        $pv += $ocf/$factor
        $stream.Add([pscustomobject]@{
            Year=$y; Revenue=$sales; AI=$ai; OtherChip=$otherChip; Software=$software
            EBIT=$ebit; NI=$ni; Interest=$interest; Tax=$cashTax; SBC=$sbc; Loss=$loss
            DA=$ppa+$wear; Amort=$ppa; Capex=$physicalCapex; WC=$working; DeltaWC=$deltaWC
            OtherInvest=$otherInvest; NetInvest=$invest; Borrow=$advanceDebt; OCF=$ocf; PV=$ocf/$factor
            Invested=$capital; Debt=$state.Debt; Equity=$state.Equity; Balance=$balance
        })
    }
    $last = $stream[9]
    [decimal]$newReturn = $protectedReturn
    if ($Id -eq 'C') { $newReturn = $Rate }
    [decimal]$afterTaxInterest = $state.Debt * [decimal]0.055 * [decimal]0.82
    [decimal]$nopat = $last.EBIT * (1+$growth) * [decimal]0.82
    [decimal]$requiredInvestment = $nopat * $growth/$newReturn
    [decimal]$newDebt = $requiredInvestment*$debtShare
    if ($Toggle -in @('FlatDebt','NoNewBorrow')) { $newDebt = 0 }
    [decimal]$terminal = ($nopat-$afterTaxInterest-$requiredInvestment+$newDebt)/($Rate-$growth)
    [decimal]$surplus = $cashOpen-$operatingCash
    [decimal]$value = ($pv+$terminal/$factor+$surplus)/$shares
    return [pscustomobject]@{Price=[math]::Max([decimal]0,$value); Raw=$value; Rows=$stream.ToArray()
        PVExplicit=$pv; PVTerminal=$terminal/$factor; Terminal=$terminal; NOPAT=$nopat;
        Investment=$requiredInvestment; TerminalBorrow=$newDebt; R=$newReturn;
        P11DebtGrowth=$newDebt/$state.Debt}
}

[decimal]$test = 1
foreach ($i in 1..2) { $test *= [decimal]1.1 }
if (121/$test -ne 100) { throw 'Decimal timing self-check failed' }
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
[decimal]$maxResidual = 0
[decimal]$pTotal = 0
[decimal]$printedWeighted = 0
[decimal]$weighted = 0
[decimal]$continueWeight = 0
$p1 = @([decimal]0,[decimal]0)
$p2 = @([decimal]0,[decimal]0)
$values = foreach ($id in $probs.Keys) {
    [decimal]$probability = $probs[$id]
    $pTotal += $probability
    $base = Price-Path $id $discount 'Base'
    $up = Price-Path $id ($discount+[decimal]0.01) 'Base'
    $down = Price-Path $id ($discount-[decimal]0.01) 'Base'
    $none = Price-Path $id $discount 'NoNewBorrow'
    $flat = Price-Path $id $discount 'FlatDebt'
    $lock = Price-Path $id $discount 'Frozen'
    $earlier = $prior | Where-Object ID -EQ $id
    $rounded = [decimal]::Round($base.Price,2)
    $weighted += $probability * $base.Price
    $printedWeighted += $probability * $rounded
    $rev5 = $rev10 = $p2growth = $p10growth = $basis1 = $basis2 = $v1 = $n1 = $v2 = $n2 = 0
    if ($id -ne 'F') {
        $saved = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
        foreach ($n in 0..9) {
            foreach ($pair in @(@('Revenue','Sales'),@('EBIT','EBIT'),@('NI','NI'),@('NetInvest','NetInvest'),
                @('OCF','OCF'),@('PV','PV'),@('Debt','Debt'),@('Equity','Equity'),@('Invested','Invested'))) {
                $check = [math]::Abs([decimal]$saved[$n].($pair[1])-[decimal]$base.Rows[$n].($pair[0]))
                $maxResidual = [math]::Max($maxResidual,$check)
            }
        }
        $v1 = $base.Rows[0].Revenue
        $n1 = $base.Rows[0].NI
        $v2 = $base.Rows[1].Revenue
        $n2 = $base.Rows[1].NI
        $rev5 = $base.Rows[4].Revenue
        $rev10 = $base.Rows[9].Revenue
        $p2growth = $base.Rows[1].Revenue/$base.Rows[0].Revenue-1
        $p10growth = $base.Rows[9].Revenue/$base.Rows[8].Revenue-1
        $continueWeight += $probability
        $p1[0] += $probability*$base.Rows[0].Revenue; $p1[1] += $probability*$base.Rows[0].NI
        $p2[0] += $probability*$base.Rows[1].Revenue; $p2[1] += $probability*$base.Rows[1].NI
        $basis1 = ($base.Rows[0].SBC+$base.Rows[0].Amort)*([decimal]0.845)
        $basis2 = ($base.Rows[1].SBC+$base.Rows[1].Amort)*([decimal]0.835)
        if ($WriteFiles) {
            $base.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-audit.csv")
        }
    }
    [pscustomobject]@{
        ID=$id; Name=$names[$id]; Probability=$probability; Modeled=$earlier.Value; Value=$rounded
        Unrounded=$base.Price; Raw=$base.Raw; OldNoBorrow=$earlier.NoBorrow; Minus=$down.Price; Plus=$up.Price;
        NoNewBorrow=$none.Price; FlatDebt=$flat.Price; Frozen=$lock.Price; PVExplicit=$base.PVExplicit;
        PVTerminal=$base.PVTerminal; Terminal=$base.Terminal; NOPAT=$base.NOPAT; TInvest=$base.Investment;
        TBorrow=$base.TerminalBorrow; TerminalDebtGrowth=$base.P11DebtGrowth; R=$base.R;
        P1Revenue=$v1; P1NI=$n1; P2Revenue=$v2; P2NI=$n2;
        P1KnownAdj=$basis1; P2KnownAdj=$basis2;
        P5=$rev5; P10=$rev10; Size5=(@($targets[$id])[0]); Size10=(@($targets[$id])[1]); P2Growth=$p2growth; P10Growth=$p10growth
    }
}
if ([math]::Abs($pTotal-1) -gt [decimal]0.000000001) { throw 'Probability total failed' }
if ($maxResidual -gt [decimal]0.000000001) { throw "Original schedule mismatch $maxResidual" }
$header = [pscustomobject]@{r=$discount; L=$debtShare; Shares=$shares; Cash=$cashOpen; ProseCash=$cashFromProse;
    Excess=$cashOpen-$operatingCash; Weighted=$weighted; PrintedWeighted=$printedWeighted; MaxResidual=$maxResidual;
    ConditionalWeight=$continueWeight; P1Rev=$p1[0]/$continueWeight; P1NI=$p1[1]/$continueWeight;
    P2Rev=$p2[0]/$continueWeight; P2NI=$p2[1]/$continueWeight
}
foreach ($key in $ttm.Keys) {
    [decimal[]]$series = $ttm[$key]
    $header | Add-Member NoteProperty ("TTM"+$key) ($series[0]+$series[1]-$series[2])
}
$header | ConvertTo-Json -Compress
$values | ConvertTo-Csv -NoTypeInformation
if ($WriteFiles) {
    $values | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
    $header | ConvertTo-Json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-constants.json')
}


