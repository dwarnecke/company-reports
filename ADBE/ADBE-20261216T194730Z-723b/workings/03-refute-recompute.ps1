[CmdletBinding()]
param([switch]$WriteSchedules)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$config = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-inputs.json') -Raw | ConvertFrom-Json
$s = $config.shared
$ids = @('A','B','C')
$groups = @('creative','productivity','cxo','remainder')
$valuationDate = [datetime]'2026-12-16'
[decimal]$r = [decimal]0.0484 + [decimal]0.0462
[decimal]$g = $s.g
[decimal]$shares = $s.shares
[decimal]$liquid = [decimal]4.726 + [decimal]1.221
[decimal]$excess = $liquid - [decimal]1.200
[decimal]$debt0 = [decimal]1.349 + [decimal]4.743
[decimal]$eq0 = [decimal]12.161 - $excess
[decimal]$wc0 = [decimal]1.200 + [decimal]2.381 + [decimal]1.657 - [decimal]0.518 - [decimal]3.098 - [decimal]7.452
[decimal]$ppe0 = 1.862
[decimal]$amortAssets0 = [decimal]0.954 + [decimal]1.751 - [decimal]0.350
[decimal]$fixedOther0 = [decimal]14.273 + [decimal]0.337 + [decimal]1.839 + [decimal]0.350
[decimal]$fixedLiabs = [decimal]0.650 + [decimal]0.451 + [decimal]0.579
[decimal]$creditShare = $debt0 / ($debt0 + $eq0)
[decimal]$rdCorrection = 0.007
[decimal]$smCorrection = 0.010
[decimal]$sumProb = [decimal]0.5 + [decimal]0.2 + [decimal]0.3
[decimal]$checkDiscount = (1 + [decimal]0.1) * (1 + [decimal]0.1)
if ([decimal]121 / $checkDiscount -ne 100 -or $sumProb -ne 1 -or $r -ne ([decimal]$s.treasury + [decimal]$s.erp)) { throw 'Input validation failed.' }
if ($wc0 + $ppe0 + $amortAssets0 + $fixedOther0 - $fixedLiabs -ne $debt0 + $eq0) { throw 'Opening balance validation failed.' }

function Add-Dollars([decimal[]]$items) {
    [decimal]$result = 0
    foreach ($v in $items) { $result += $v }
    $result
}

function Get-FiscalClose([int]$yr) {
    $nov30 = [datetime]::new($yr,11,30)
    $delta = (5 - [int]$nov30.DayOfWeek + 7) % 7
    if ($delta -gt 3) { $delta -= 7 }
    $nov30.AddDays($delta)
}

function Build-Revenue($case, [switch]$Calendar) {
    [decimal[]]$base = @([decimal]11.890,[decimal]7.490,[decimal]6.390,[decimal]0.872)
    [decimal[]]$paidAI = @([decimal]0.20,[decimal]0.10,[decimal]0.15,0)
    [decimal[]]$extraWeek = @(foreach ($q in $s.oldQuarter) { [decimal]$q * [decimal]0.520 / [decimal]7.325 })
    $fiscal = @()
    $replay = @()
    for ($i=0; $i -lt 11; $i++) {
        [decimal[]]$val = @(0,0,0,0)
        [decimal[]]$ai = @(0,0,0,0)
        for ($k=0; $k -lt 4; $k++) {
            if ($i -eq 10) {
                $val[$k] = $base[$k] * (1 + $g)
                $ai[$k] = $paidAI[$k] * (1 + $g)
            } elseif ($k -eq 3) {
                $val[$k] = $base[$k] * (1 + [decimal]$case.remainder[$i])
            } else {
                $d = $case.($groups[$k])
                [decimal]$core = $base[$k] - $paidAI[$k]
                $ai[$k] = $paidAI[$k] * [decimal]0.86 + $core * [decimal]$d.meter[$i]
                $val[$k] = $core * (1 - [decimal]$d.loss + [decimal]$d.adds[$i]) * (1 + [decimal]$d.price[$i]) + $ai[$k]
                if ($i -eq 0 -and $k -eq 2) { $val[$k] += [decimal]0.160 }
            }
        }
        if ($i -eq 0) {
            $fy27Core = $val.Clone()
            [decimal[]]$fy27 = @(0,0,0,0)
            [decimal[]]$p1 = @(0,0,0,0)
            [decimal[]]$p1ai = @(0,0,0,0)
            for ($k=0; $k -lt 4; $k++) {
                $fy27[$k] = $val[$k] + $extraWeek[$k]
                [decimal]$future = 0
                if ($k -eq 3) {
                    $future = $val[$k] * (1 + [decimal]$case.remainder[1])
                } else {
                    $d = $case.($groups[$k])
                    [decimal]$nextCore = $val[$k] - $ai[$k]
                    $future = $nextCore * (1 - [decimal]$d.loss + [decimal]$d.adds[1]) * (1 + [decimal]$d.price[1]) + $ai[$k] * [decimal]0.86 + $nextCore * [decimal]$d.meter[1]
                }
                [decimal]$nextQ1 = ([decimal]$s.oldQuarter[$k] - $extraWeek[$k]) * $future / $val[$k]
                $p1[$k] = $fy27[$k] - [decimal]$s.oldQuarter[$k] * 19 / 98 + $nextQ1 * 13 / 91
                $p1ai[$k] = $ai[$k] * $p1[$k] / $val[$k]
            }
        }
        $fiscal += [pscustomobject]@{Core=$val.Clone(); AI=$ai.Clone()}
        if (-not $Calendar) {
            if ($i -eq 0) {
                $replay += [pscustomobject]@{Rev=$p1.Clone(); AI=$p1ai.Clone(); Fiscal=$fy27.Clone()}
                for ($k=0; $k -lt 4; $k++) {
                    $val[$k] = $p1[$k] - $extraWeek[$k]
                    $ai[$k] = $p1ai[$k] * $val[$k] / $p1[$k]
                }
            } else {
                $replay += [pscustomobject]@{Rev=$val.Clone(); AI=$ai.Clone(); Fiscal=$val.Clone()}
            }
        }
        $base = $val
        $paidAI = $ai
    }
    if (-not $Calendar) { return $replay }
    $season = @()
    for ($i=0; $i -lt $fiscal.Count; $i++) {
        $yr = 2027 + $i
        $start = Get-FiscalClose ($yr-1)
        $end = Get-FiscalClose $yr
        $days = ($end - $start).Days
        [decimal[]]$full = @(0,0,0,0)
        [decimal[]]$q1 = @(0,0,0,0)
        [decimal[]]$fullAI = @(0,0,0,0)
        [decimal[]]$q1AI = @(0,0,0,0)
        for ($k=0; $k -lt 4; $k++) {
            [decimal]$extra = 0
            if ($days -eq 371) { $extra = $extraWeek[$k] * $fiscal[$i].Core[$k] / $fy27Core[$k] }
            $full[$k] = $fiscal[$i].Core[$k] + $extra
            $q1[$k] = ([decimal]$s.oldQuarter[$k] - $extraWeek[$k]) * $fiscal[$i].Core[$k] / $fy27Core[$k] + $extra
            $fullAI[$k] = $fiscal[$i].AI[$k] * $full[$k] / $fiscal[$i].Core[$k]
            $q1AI[$k] = $fiscal[$i].AI[$k] * $q1[$k] / $fiscal[$i].Core[$k]
        }
        $season += [pscustomobject]@{Begin=$start; End=$end; Qdays=($days-273); Full=$full; Q1=$q1; FullAI=$fullAI; Q1AI=$q1AI}
    }
    for ($i=0; $i -lt 10; $i++) {
        $curr = $season[$i]
        $next = $season[$i+1]
        [int]$oldDays = ($valuationDate.AddYears($i) - $curr.Begin).Days
        [int]$newDays = ($valuationDate.AddYears($i+1) - $curr.End).Days
        [decimal[]]$period = @(0,0,0,0)
        [decimal[]]$aiPeriod = @(0,0,0,0)
        for ($k=0; $k -lt 4; $k++) {
            $period[$k] = $curr.Full[$k] - $curr.Q1[$k] * $oldDays / $curr.Qdays + $next.Q1[$k] * $newDays / $next.Qdays
            $aiPeriod[$k] = $curr.FullAI[$k] - $curr.Q1AI[$k] * $oldDays / $curr.Qdays + $next.Q1AI[$k] * $newDays / $next.Qdays
        }
        [pscustomobject]@{Rev=$period; AI=$aiPeriod; Fiscal=$curr.Full; FiscalQ1=(Add-Dollars $curr.Q1); NextQ1=(Add-Dollars $next.Q1); OldDays=$oldDays; NewDays=$newDays; OldQDays=$curr.Qdays; NewQDays=$next.Qdays}
    }
}

function Audit-Case([string]$id, [switch]$Calendar, [switch]$Guide, [decimal]$rateChange=0, [switch]$NoNetDebt, [switch]$Freeze) {
    $case = $config.cases.$id
    $top = @(Build-Revenue $case -Calendar:$Calendar)
    [decimal]$discountRate = $r + $rateChange
    [decimal]$returnOnNew = $discountRate
    if ($case.moat) { $returnOnNew = [decimal]0.16 }
    [decimal]$shareOfDebt = $creditShare
    if ($NoNetDebt) { $shareOfDebt = 0 }
    [decimal]$debt = $debt0
    [decimal]$eq = $eq0
    [decimal]$previousWC = $wc0
    [decimal]$ppe = $ppe0
    [decimal]$amortAssets = $amortAssets0
    [decimal]$fixedAssets = $fixedOther0
    [decimal]$disc = 1
    [decimal]$pv = 0
    [decimal]$previousSales = 26.642
    [decimal]$freezeMargin = 0
    $rows = @(for ($i=0; $i -lt 10; $i++) {
        $group = $top[$i]
        [decimal]$rev = Add-Dollars $group.Rev
        [decimal]$ai = Add-Dollars $group.AI
        $j = $i
        if ($Freeze -and $i -gt 6) { $j = 6 }
        [decimal]$smPhase = [math]::Max(0,$i-3) / [decimal]6
        [decimal]$cost = (Add-Dollars @(
            $group.Rev[0]*[decimal]$case.deliveryCreative[$i]
            $group.Rev[1]*[decimal]$case.deliveryProd[$i]
            $group.Rev[2]*[decimal]$case.deliveryCxo[$i]
            $group.Rev[3]*[decimal]$case.otherDelivery
            $ai*[decimal]0.45
        ))
        [decimal]$rd = $rev * [decimal]$case.rd[$i]
        [decimal]$sm = $rev * ([decimal]$case.sales[$i] + [decimal]0.005 * $smPhase)
        [decimal]$ga = $rev * [decimal]$case.ga[$i]
        if ($Guide -and $i -eq 0) {
            $rd -= $rev * $rdCorrection
            $sm -= $rev * $smCorrection
        }
        [decimal]$cap = $rev * [decimal]$case.capex[$j]
        [decimal]$other = $rev * [decimal]$case.otherInv[$i]
        [decimal]$depr = [math]::Min($rev * [decimal]$case.ppeDA[$j], $ppe + $cap)
        [decimal]$amort = [math]::Min($rev * [decimal]$case.otherDA[$j], $amortAssets + $other)
        [decimal]$op = $rev - $cost - $rd - $sm - $ga - [decimal]0.35 * $amort
        if ($i -eq 6) { $freezeMargin = $op / $rev }
        if ($Freeze -and $i -gt 6) { $op = $rev * $freezeMargin }
        [decimal]$borrowRate = [decimal]$s.baseDebtRate[$i] + [decimal]$case.spread[$i]
        [decimal]$begDebt = $debt
        [decimal]$interest = $begDebt * $borrowRate
        [decimal]$taxRate = $s.tax[$i]
        [decimal]$tax = ($op - $interest) * $taxRate
        [decimal]$net = $op - $interest - $tax
        [decimal]$nopat = $op * (1 - $taxRate)
        [decimal]$taxUse = $s.taxCreditDraw[$i]
        [decimal]$cash = $rev * [decimal]0.045
        [decimal]$ar = $rev * [decimal]$case.ar[$j]
        [decimal]$prep = $rev * [decimal]$case.prepaid[$j]
        [decimal]$trade = $rev * [decimal]$case.tradeLiab[$j]
        [decimal]$deferred = $rev * [decimal]$case.deferred[$j]
        [decimal]$wc = $cash + $ar + $prep - $trade - $deferred
        [decimal]$wcDelta = $wc - $previousWC - $taxUse
        [decimal]$da = $depr + $amort
        [decimal]$inv = $cap + $wcDelta + $other - $da
        [decimal]$financing = $inv * $shareOfDebt
        [decimal]$ownerCash = $net + $da - $cap - $wcDelta - $other + $financing
        $debt += $financing
        $eq += $net - $ownerCash
        $previousWC = $wc
        $fixedAssets -= $taxUse
        $ppe += $cap - $depr
        $amortAssets += $other - $amort
        [decimal]$assets = $ppe + $amortAssets + $fixedAssets + $cash + $ar + $prep
        [decimal]$opLiab = $trade + $deferred + $fixedLiabs
        [decimal]$balanceError = $assets - $opLiab - $debt - $eq
        $disc *= 1 + $discountRate
        [decimal]$onePv = $ownerCash / $disc
        $pv += $onePv
        if ([math]::Abs($balanceError) -gt [decimal]0.000000001) { throw "Unbalanced $id P$($i+1)" }
        if ([math]::Abs($ownerCash - ($net - $inv + $financing)) -gt [decimal]0.000000001) { throw 'Cash flow totals disagree.' }
        [pscustomobject]@{
            ID=$id; P=($i+1); End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');
            Creative=$group.Rev[0]; Productivity=$group.Rev[1]; CXO=$group.Rev[2]; Legacy=$group.Rev[3];
            Sales=$rev; Growth=($rev/$previousSales-1); FiscalSales=(Add-Dollars $group.Fiscal); AI=$ai; Delivery=$cost; RD=$rd; SM=$sm; GA=$ga; SeparateAmort=([decimal]0.35*$amort); SBC=($rev*[decimal]$case.sbc[$i]);
            EBIT=$op; Margin=($op/$rev); Interest=$interest; InterestRate=$borrowRate; Tax=$tax; CashTax=($tax-$taxUse); TaxRate=$taxRate; NOPAT=$nopat; NI=$net;
            DA=$da; Capex=$cap; WC=$wcDelta; Other=$other; NetInvestment=$inv; Borrowing=$financing; OwnerCash=$ownerCash; Discount=$disc; PV=$onePv;
            OperatingCash=$cash; Receivables=$ar; Prepaid=$prep; PPE=$ppe; Intangibles=$amortAssets; OtherAssets=$fixedAssets; Assets=$assets;
            TradeLiab=$trade; DefRevenue=$deferred; OtherLiab=$fixedLiabs; OpLiab=$opLiab; BegDebt=$begDebt; Debt=$debt; Equity=$eq; Error=$balanceError
        }
        $previousSales = $rev
    })
    $p10 = $rows[-1]
    [decimal]$tSales = $p10.Sales * (1 + $g)
    [decimal]$tEbit = $tSales * $p10.Margin
    [decimal]$tNopat = $tEbit * (1 - $p10.TaxRate)
    [decimal]$tInterest = $debt * $p10.InterestRate
    [decimal]$tNI = ($tEbit - $tInterest) * (1 - $p10.TaxRate)
    [decimal]$tInv = $tNopat * $g / $returnOnNew
    [decimal]$tFinancing = $shareOfDebt * $tInv
    [decimal]$tFlow = $tNI - $tInv + $tFinancing
    [decimal]$tv = $tFlow / ($discountRate - $g)
    [decimal]$pvtv = $tv / $disc
    [decimal]$raw = ($pv + $pvtv + $excess) / $shares
    if ([math]::Abs($tInv-($g/$returnOnNew)*$tNopat) -gt [decimal]0.000000001) { throw 'Terminal investment mismatch.' }
    $value = [math]::Max($raw,[decimal]0)
    [pscustomobject]@{
        ID=$id; Name=$case.name; Probability=[decimal]$case.p; Value=$value; Raw=$raw; R=$returnOnNew;
        P1=$rows[0].Sales; P2=$rows[1].Sales; P5=$rows[4].Sales; P10=$p10.Sales; P5Gap=($rows[4].Sales/[decimal]$case.size[0]-1); P10Gap=($p10.Sales/[decimal]$case.size[1]-1);
        P10Growth=$p10.Growth; P7Margin=$rows[6].Margin; P10Margin=$p10.Margin; P10Invest=$p10.NetInvestment;
        TerminalSales=$tSales; TerminalEBIT=$tEbit; TerminalNOPAT=$tNopat; TerminalInterest=$tInterest; TerminalNI=$tNI; TerminalInvest=$tInv; TerminalBorrow=$tFinancing; TerminalOCF=$tFlow; TV=$tv; PVExplicit=$pv; PVTerminal=$pvtv; Excess=$excess; Rows=$rows; Timing=$top
    }
}

function Export-CaseAudit {
    param($Cases,[string]$Suffix)
    foreach ($v in $Cases) {
        $v.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$Suffix-$($v.ID).csv") -NoTypeInformation -Encoding UTF8
    }
    $Cases | Select-Object * -ExcludeProperty Rows,Timing | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$Suffix-valuation.csv") -NoTypeInformation -Encoding UTF8
}

$replay = @(foreach ($id in $ids) { Audit-Case $id })
$timed = @(foreach ($id in $ids) { Audit-Case $id -Calendar })
$final = @(foreach ($id in $ids) { Audit-Case $id -Calendar -Guide })
$sens = @(foreach ($id in $ids) {
    [pscustomobject]@{
        ID=$id;
        Minus100=(Audit-Case $id -Calendar -Guide -rateChange ([decimal](-0.01))).Value;
        Plus100=(Audit-Case $id -Calendar -Guide -rateChange ([decimal]0.01)).Value;
        NoNewBorrowing=(Audit-Case $id -Calendar -Guide -NoNetDebt).Value;
        FreezeP7=(Audit-Case $id -Calendar -Guide -Freeze).Value;
        ReplayFreezeP7=(Audit-Case $id -Freeze).Value
    }
})
$published = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-final-valuation.csv')
for ($i=0; $i -lt $ids.Count; $i++) {
    if ([math]::Abs($replay[$i].Value-[decimal]$published[$i].PerShare) -gt [decimal]0.0000000001) { throw "Published model failed to reproduce in $($ids[$i])." }
    if ([math]::Abs($final[$i].P5Gap) -gt [decimal]0.25 -or [math]::Abs($final[$i].P10Gap) -gt [decimal]0.25 -or [math]::Abs($final[$i].P10Growth-$g) -gt [decimal]0.02) { throw 'End point check failed.' }
}
$series = @(foreach ($i in 0..2) {
    [pscustomobject]@{ID=$ids[$i]; Modeled=$published[$i].PerShare; Replay=$replay[$i].Value; Calendarized=$timed[$i].Value; Final=$final[$i].Value}
})
$series | Format-Table -AutoSize
$sens | Format-Table -AutoSize
$final | Select-Object ID,P1,P2,P5,P10,P10Growth,P10Margin,TerminalNOPAT,TerminalInvest,PVExplicit,PVTerminal,Value | Format-Table -AutoSize
foreach ($set in @($replay,$timed,$final)) {
    [decimal]$weighted = Add-Dollars @($set | ForEach-Object { $_.Probability * $_.Value })
    [decimal]$printed = Add-Dollars @($set | ForEach-Object { $_.Probability * [math]::Round($_.Value,2) })
    "Weighted exact = $weighted; from printed values = $([math]::Round($printed,2))"
}
if ($WriteSchedules) {
    Export-CaseAudit $replay 'replay'
    Export-CaseAudit $timed 'calendar'
    Export-CaseAudit $final 'final'
    $series | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-steps.csv') -NoTypeInformation -Encoding UTF8
    $sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    $final[0].Timing | Select-Object FiscalQ1,NextQ1,OldDays,NewDays,OldQDays,NewQDays | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-calendar.csv') -NoTypeInformation -Encoding UTF8
}
