param([switch]$Export, [switch]$Screen, [switch]$BeforeEvidence)
$ErrorActionPreference = 'Stop'

# USD millions except rates, calendar days and shares (millions).
$treasury = [decimal]'.0484'
$erp = [decimal]'.0462'
$shares = [decimal]'181.5'
$rate = $treasury + $erp
$f = 15 / [decimal]92
$partial = 15 / [decimal]365
$eurUSD = [decimal]'1.0704'
$septemberEurUSD = [decimal]'1.1355'
$bankPrincipal = [decimal]4421
$financeLease = [decimal]75
$septemberCash = [decimal]538
$operatingCash = [decimal]200
$trappedCash = [decimal]34
$septemberEquity = [decimal]1942
$nciEquity = [decimal]1133
$jv = [decimal]53
$buyerReceivable = [decimal]12
$guarantee = [decimal]10
$fxCash = [decimal]366 * ($eurUSD / $septemberEurUSD - 1)
$fxDebt = [decimal]2921 * ($eurUSD / $septemberEurUSD - 1)
$datedCash = $septemberCash + (176 - 137) * (1 - $f) - 42 - 15 + $fxCash
$excess = $datedCash - $operatingCash - $trappedCash + $jv + $buyerReceivable - $guarantee
$bookNetExcess = $septemberCash - $operatingCash - $trappedCash + $jv + $buyerReceivable - $guarantee
$carryingDebt = [decimal]4385
$leverageShare = ($carryingDebt + $financeLease) / ($carryingDebt + $financeLease + $septemberEquity - $bookNetExcess)
$startDebt = $bankPrincipal + $financeLease + $fxDebt
$startWC = [decimal](468 + 124 - 661)
$startFixed = [decimal]895
$startRights = [decimal]2298 * [decimal]'.615' + [decimal]202 * [decimal]'.64' + [decimal]32 * [decimal]'.80' - (1-$f) * ([decimal]70 * [decimal]'.615' + [decimal]25 * [decimal]'.64' + [decimal]3 * [decimal]'.80')
$startEquity = $septemberEquity - $nciEquity - $bookNetExcess - $fxDebt + ($carryingDebt-$bankPrincipal)
$otherOperating = $startEquity + $startDebt - $startWC - $startFixed - $startRights - $operatingCash
$ids = @('A','B','C','D','E','F')
$prob = @{ A=[decimal]'.45'; B=[decimal]'.15'; C=[decimal]'.20'; D=[decimal]'.10'; E=[decimal]'.05'; F=[decimal]'.05' }

# Gross fee buckets are estimates constrained by FY26 company guidance and filings.
# Italy wager amounts use the one baseline currency rate. FM uses implied covered wagers.
$market26 = @(8600,13808,65,72000,850,182)
$yield26 = @(([decimal]535/8600),([decimal]650/13808),[decimal]1,([decimal]1326/72000),[decimal]'.10',[decimal]1)
$feeOwnership = @([decimal]'.615',[decimal]'.64')
$taxBenefit = @(6,5,4,3,2,1,0,0,0,0)
$fmx = @('.047','.043','.040','.038','.037','.036','.034','.034','.032','.030')
$italyGrowth = @('.030','.030','.028','.030','.030','.030','.028','.027','.026','.025')
$digitalGrowth = @('.135','.125','.110','.105','.095','.085','.072','.061','.054','.046')
$productGrowth = @('.050','.050','.030','.036','.038','.035','.032','.030','.028','.026')
$digitalTake = @('.000','.000','.000','.004','.008','.013','.019','.024','.027','.028')
$bAwards = @(0,25,75,150,225,295,350,395,430,450)
$bDigital = @(0,15,55,100,145,215,285,360,430,470)
$stressItaly = @(1,1,0,'.94','.98',1,1,1,1,1)
$stressFm = @(1,1,0,'.96','.985',1,1,1,1,1)
$stressDigital = @(1,1,'.965','.986',1,1,1,1,1,1)
$ordinaryCap = @(445,412,335,294,280,275,280,288,296,305)
$ordinaryDA = @(245,265,270,270,265,260,257,260,267,274)
$ordinaryPaidLma = @(0,0,35,25,20,0,20,0,0,0)
$otherAmort = @(14,14,14,14,15,15,15,16,16,17)
$conversion = @(23,19,17,14,12,8,5,4,3,2)
$estateFlow = [decimal]365
$estateGrowth = [decimal]'.01'
$estateCash = [decimal]180
$estateClaims = [decimal]4750
$estateCosts = [decimal]175

$inputs = @{
    Tax=[decimal]'.34'; TerminalGrowth=[decimal]'.025'; Refi=[decimal]'.053'; Margin=[decimal]'.55'; FixedScale=[decimal]'.46';
    ScratchFee=[decimal]1050; LottoFee=[decimal]2550; ItalyYield=[decimal]1; CapexScale=[decimal]1; FMGrowthDelta=[decimal]0;
    DigitalScale=[decimal]1; CapCeiling=[decimal]'3.75'; WC=[decimal]'.045';
    USSlump=[decimal]'.06'; ItalySlump=[decimal]'.085'; TexasFee=[decimal]120;
    LottoNciMargin=[decimal]'.62'; ScratchNciMargin=[decimal]'.525'; CycleReserve=[decimal]'.006';
    DigitalCost=[decimal]'.40'; FMPriceErosion=[decimal]'.001'; DAScale=[decimal]1;
    ExcessAdjustment=[decimal]0; EstateFlow=$estateFlow;
}
# Initial bounds are set before testing new evidence. Terminal reinvestment obeys the specified g/R rule.
$ranges = [ordered]@{
    Tax=@('.30','.385'); TerminalGrowth=@('.018','.032'); Refi=@('.04875','.065'); Margin=@('.52','.59'); FixedScale=@('.33','.68');
    ScratchFee=@('856','1550'); LottoFee=@('2387','3160'); ItalyYield=@('.94','1.06'); CapexScale=@('.88','1.18'); FMGrowthDelta=@('-.012','.012');
    DigitalScale=@('.72','1.25'); CapCeiling=@('3.5','4.25'); WC=@('-.015','.095'); USSlump=@('.048','.075'); ItalySlump=@('.066','.112'); TexasFee=@('80','160');
    LottoNciMargin=@('.58','.70'); ScratchNciMargin=@('.46','.60'); CycleReserve=@('.003','.011');
    DigitalCost=@('.36','.47'); FMPriceErosion=@('0','.003'); DAScale=@('.94','1.07');
    ExcessAdjustment=@('-50','50'); EstateFlow=@('320','430');
}
if (!$BeforeEvidence) {
    # Florida and Texas mature retail curves, balanced by CA and NC customer evidence.
    $inputs.FMGrowthDelta = [decimal]'-.005'
    # Aggregate yield relative to first estimate, with allocation below based on executed terms.
    $inputs.ItalyYield = [decimal]1109 / 1185
    $inputs.LottoNciMargin = [decimal]183/249
    # Historical public Texas fee vs the former fallback for F (executed future price undisclosed).
    $inputs.TexasFee = [decimal]150
    $ranges.FMGrowthDelta = @('-.012','.006')
    $ranges.ItalyYield = @(([decimal]1071/1185),([decimal]1162/1185))
    $ranges.LottoNciMargin = @('.66','.78')
}

function Get-Operations($id, $p, [int]$freezeYear) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $m = [decimal[]]($market26.Clone())
    $base26 = @{
        Lotto=[decimal]535; Scratch=[decimal]650; ItalyDigital=[decimal]65; FM=[decimal]1326; Digital=[decimal]85; Products=[decimal]182;
        AmortLotto=[decimal]282; AmortScratch=[decimal]102; AmortOther=[decimal]14; OrdinaryDA=[decimal]230;
        CashDirect=[decimal]1238; Overhead=[decimal]455; SBC=[decimal]26; Capex=[decimal]450; MioCapex=[decimal]46;
        MioDA=[decimal]24; Decom=[decimal]0;
    }
    $anchor = $null
    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $marketItaly = [decimal]$italyGrowth[$i]
        $marketFm = [decimal]$fmx[$i] + $p.FMGrowthDelta
        $marketDigital = [decimal]$digitalGrowth[$i]
        $m[0] *= 1 + $marketItaly
        $m[1] *= 1 + $marketItaly
        $m[2] *= 1 + $marketDigital
        $m[3] *= 1 + $marketFm
        $m[4] *= 1 + $marketDigital
        $m[5] *= 1 + [decimal]$productGrowth[$i]
        $cycleItaly = [decimal]$stressItaly[$i]
        $cycleFm = [decimal]$stressFm[$i]
        if ($year -eq 3) {
            $cycleItaly = (1 - $p.ItalySlump) / (1 + $marketItaly)
            $cycleFm = (1 - $p.USSlump) / (1 + $marketFm)
        }
        $cycleDigital = [decimal]$stressDigital[$i]
        $lottoYield = $yield26[0] * $p.ItalyYield
        $scratchYield = $yield26[1] * $p.ItalyYield
        if (!$BeforeEvidence) {
            # Lotto at statutory 6% on an implied $8.9bn of play; Scratch has 3.9% net retail rate plus associated revenue.
            $lottoYield = [decimal]534 / $market26[0] * ($p.ItalyYield / ([decimal]1109/1185))
            $scratchYield = [decimal]575 / $market26[1] * ($p.ItalyYield / ([decimal]1109/1185))
        }
        $lotto = $m[0] * $lottoYield * $cycleItaly
        $scratch = $m[1] * $scratchYield * $cycleItaly
        $italyDigital = $m[2] * $cycleDigital
        $fm = $m[3] * $yield26[3] * $cycleFm * (1 - $p.FMPriceErosion * $year)
        $digital = $m[4] * $yield26[4] * $cycleDigital * (1 + [decimal]$digitalTake[$i])
        $products = $m[5] * $cycleFm
        $expansion = [decimal]0
        if ($id -eq 'B') {
            $expansion = ([decimal]$bAwards[$i] * $cycleFm + [decimal]$bDigital[$i] * $cycleDigital) * $p.DigitalScale
            $fm += [decimal]$bAwards[$i] * $cycleFm * $p.DigitalScale
            $digital += [decimal]$bDigital[$i] * $cycleDigital * $p.DigitalScale * [decimal]'.84'
            $italyDigital += [decimal]$bDigital[$i] * $cycleDigital * $p.DigitalScale * [decimal]'.16'
        }
        $feeLotto = [decimal]0
        $feeScratch = [decimal]0
        $amLotto = [decimal]279
        $amScratch = [decimal]100
        $wind = [decimal]0
        if ($year -eq 1) { $feeScratch = [decimal]188 * $eurUSD }
        if ($year -eq 2) { $amScratch = $amScratch * (288/[decimal]365) + ([decimal]188 * $eurUSD) * (77/[decimal]457) }
        if ($year -eq 3) { $amScratch = ([decimal]188 * $eurUSD) * [decimal]'.8' }
        if ($year -ge 4) {
            if ($id -eq 'C') {
                $scratch *= [decimal]'.025'
                $italyDigital *= [decimal]'.85'
                $amScratch = 0
                if ($year -le 5) { $wind += (6 - $year) * 13 }
            } else {
                if ($year -eq 4) { $feeScratch = $p.ScratchFee }
                $amScratch = $p.ScratchFee / 9
            }
            if ($year -eq 4) { $amScratch = $amScratch * (1-$partial) + [decimal]188*$eurUSD*(15/[decimal]457) }
        }
        if ($year -ge 8) {
            $newFrac = [decimal]1
            if ($year -eq 8) { $newFrac = 16 / [decimal]365 }
            if ($id -eq 'D') {
                $lotto *= 1 - $newFrac * [decimal]'.97'
                $italyDigital *= 1 - $newFrac * [decimal]'.12'
                $amLotto *= 1 - $newFrac
                if ($year -le 9) { $wind += 19 }
            } else {
                if ($year -eq 8) { $feeLotto = $p.LottoFee * [decimal]'.55' }
                if ($year -eq 9) { $feeLotto = $p.LottoFee * [decimal]'.45' }
                $amLotto = $amLotto * (1 - $newFrac) + ($p.LottoFee / 9) * $newFrac
            }
        }
        if ($id -eq 'F' -and $year -ge 3) {
            $gone = [decimal]1
            if ($year -eq 3) { $gone = 107 / [decimal]365 }
            $fm -= $p.TexasFee * (1 + [decimal]'.027' * ($year - 1)) * $gone
            $products -= 8 * $gone
            if ($year -le 4) { $wind += 12 }
        }

        $gross = $lotto + $scratch + $italyDigital + $fm + $digital + $products
        $da = [decimal]$ordinaryDA[$i] * $p.DAScale + $expansion * [decimal]'.075'
        $cap = [decimal]$ordinaryCap[$i] * $p.CapexScale + $expansion * [decimal]'.105'
        if ($id -eq 'C' -and $year -ge 4) { $cap -= 39; $da -= 29 }
        if ($id -eq 'D' -and $year -ge 9) { $cap -= 28; $da -= 24 }
        if ($id -eq 'F' -and $year -ge 3) { $cap -= 15; $da -= 12 }

        $fmCost = $p.Margin + ([decimal]'.555' - $p.Margin) * (10 - $year) / 10
        $digitalCost = [decimal]'.47' - ([decimal]'.47' - $p.DigitalCost) * $year / 10
        $directL = $lotto * [decimal]'.20'
        $directS = $scratch * [decimal]'.285'
        if ($id -eq 'D' -and $year -ge 9) { $directL = $lotto * [decimal]'.72' }
        if ($id -eq 'C' -and $year -ge 4) { $directS = $scratch * [decimal]'.72' }
        $direct = $directL + $directS + $italyDigital * [decimal]'.55' + $fm * $fmCost + $digital * $digitalCost + $products * [decimal]'.79'
        $cycleReserve = $gross * $p.CycleReserve * [Math]::Max(0,$year-6) / 4
        $overhead = [decimal]429 + ($gross - 2843) * [decimal]'.151' * $p.FixedScale + $year * 7 + $conversion[$i] + $wind + $cycleReserve
        if ($id -eq 'C' -and $year -ge 5) { $overhead -= 26 }
        if ($id -eq 'D' -and $year -ge 9) { $overhead -= 18 }
        $sbc = $gross * [decimal]'.0095'
        $otherFee = [decimal]$ordinaryPaidLma[$i]
        $amOther = [decimal]$otherAmort[$i]
        if ($year -eq 1) {
            # Q4 implied from FY26 guidance and filed 9M. Other periods use the December-year proxy.
            $qshare = $f
            $share27 = 1 - $partial
            $lotto = $lotto * $share27 + $base26.Lotto * $qshare * [decimal]'.258'
            $scratch = $scratch * $share27 + $base26.Scratch * $qshare * [decimal]'.258'
            $italyDigital = $italyDigital * $share27 + $base26.ItalyDigital * $qshare * [decimal]'.258'
            $fm = $fm * $share27 + $base26.FM * $qshare * [decimal]'.274'
            $digital = $digital * $share27 + $base26.Digital * $qshare * [decimal]'.274'
            $products = $products * $share27 + 59 * $qshare
            $roughStub = 667 + 98
            $modeledStub = ($base26.Lotto + $base26.Scratch + $base26.ItalyDigital) * [decimal]'.258'+ ($base26.FM + $base26.Digital) * [decimal]'.274' + 59
            $fm += ($roughStub - $modeledStub) * $qshare
            $gross = $lotto + $scratch + $italyDigital + $fm + $digital + $products
            $cap = $cap * $share27 + 137 * $qshare
            $da = $da * $share27 + 60 * $qshare
            $amLotto = $amLotto * $share27 + 70 * $qshare
            $amScratch = $amScratch * $share27 + 25 * $qshare
            $amOther = $amOther * $share27 + 3 * $qshare
            $direct = $direct * $share27 + 348 * $qshare
            $overhead = $overhead * $share27 + 128 * $qshare
            $sbc = $sbc * $share27 + 7 * $qshare
        }
        $amort = $amLotto + $amScratch + $amOther
        $revenue = $gross - $amort
        $ebit = $revenue - $direct - $overhead - $sbc - $da
        $nciCapRate = ([decimal]'.23' * ($lotto + $scratch) / 1200) * [decimal]'.37'
        $nciDaRate = ([decimal]'.27' * ($lotto + $scratch) / 1200) * [decimal]'.37'
        $wcAdjust = $p.WC * ($gross - 2843)
        if ($year -le 4) { $wcAdjust += (5 - $year) * [decimal]3 }
        $endWC = $startWC + $wcAdjust
        if ($year -eq $freezeYear) {
            $anchor = @{ Ebit = $ebit / $revenue; Capex = $cap / $revenue; DA = $da / $revenue; WC = $endWC / $revenue }
        }
        if ($freezeYear -gt 0 -and $year -gt $freezeYear) {
            $ebit = $anchor.Ebit * $revenue
            $cap = $anchor.Capex * $revenue
            $da = $anchor.DA * $revenue
            $endWC = $anchor.WC * $revenue
            $direct = $revenue - $overhead - $sbc - $da - $ebit
        }
        $lottoMin = ($lotto * $p.LottoNciMargin - $amLotto) * (1-[decimal]'.296') * (1-$feeOwnership[0])
        $scratchMin = ($scratch * $p.ScratchNciMargin - $amScratch) * (1-[decimal]'.296') * (1-$feeOwnership[1])
        $nciNI = $lottoMin + $scratchMin + $fm * [decimal]'.008'
        $ownerDA = $da * (1-$nciDaRate) + $amLotto*$feeOwnership[0] + $amScratch*$feeOwnership[1] + $amOther*[decimal]'.80'
        $ownerFees = $feeLotto * $feeOwnership[0] + $feeScratch * $feeOwnership[1] + $otherFee * [decimal]'.80'
        $ownerCap = $cap * (1-$nciCapRate)
        $taxAdj = [decimal]$taxBenefit[$i]
        # Sao Paulo equity-method stake is treated as an excess asset at carrying cost.
        $rows.Add([pscustomobject]@{
            P=$year; Lotto=$lotto; Scratch=$scratch; ItalyDigital=$italyDigital; FM=$fm; Digital=$digital; Products=$products;
            Gross=$gross; Rev=$revenue; Direct=$direct; Overhead=$overhead; SBC=$sbc; OrdinaryDA=$da; Amort=$amort; EBIT=$ebit; Margin=$ebit/$revenue;
            NciNI=$nciNI; Capex=$cap; DA=$ownerDA; Cap=$ownerCap; OwnerOrdinaryDA=$da*(1-$nciDaRate); Fees=$ownerFees;
            FeeGroup=$feeLotto+$feeScratch+$otherFee; EndWC=$endWC; TaxAdj=$taxAdj;
            LAmort=$amLotto; SAmort=$amScratch; OAmort=$amOther;
        })
    }
    return $rows.ToArray()
}

function Get-Case($id, $p, [decimal]$r, [bool]$noBorrow, [int]$freezeYear) {
    if ($id -eq 'E') {
        $estate = $p.EstateFlow / ($r-$estateGrowth)
        $raw = ($estate + $estateCash - $estateClaims - $estateCosts) / $shares
        for ($k=0; $k -lt 3; $k++) { $raw /= 1 + $r }
        return [pscustomobject]@{ Id=$id; Raw=$raw; Value=[Math]::Max([decimal]0,$raw); PV=0; PVTV=0; Rows=@(); Estate=$estate }
    }
    $ops = Get-Operations $id $p $freezeYear
    $debt = $startDebt
    $fixed = $startFixed
    $rights = $startRights
    $wc = $startWC
    $equity = $startEquity
    $df = [decimal]1
    $pv = [decimal]0
    $l = $leverageShare
    if ($noBorrow) { $l = 0 }
    foreach ($x in $ops) {
        $openingDebt = $debt
        $ir = $p.Refi
        if ($x.P -le 2) { $ir = (3 - $x.P) * [decimal]'.047' / 3 + $x.P * $p.Refi / 3 }
        $interest = $openingDebt * $ir
        $ebt = $x.EBIT - $interest
        $tax = [Math]::Max([decimal]0,$ebt * $p.Tax - $x.TaxAdj)
        $ni = $ebt - $tax - $x.NciNI
        $wcInvest = $x.EndWC - $wc
        $other = $x.Fees
        $net = $x.Cap - $x.DA + $wcInvest + $other
        $debtMax = $p.CapCeiling * ($x.EBIT + $x.Amort + $x.OrdinaryDA + $x.SBC) + $operatingCash
        $borrow = [Math]::Min($l*$net,$debtMax-$debt)
        if ($noBorrow) { $borrow = 0 }
        $borrow = [Math]::Max(-$debt,$borrow)
        $ocf = $ni - $net + $borrow
        $df /= 1 + $r
        $pv += $ocf*$df
        $debt += $borrow
        $fixed += $x.Cap - $x.OwnerOrdinaryDA
        $rights += $other - ($x.DA - $x.OwnerOrdinaryDA)
        $wc = $x.EndWC
        $equity += $ni - $ocf
        $netAssets = $fixed + $rights + $wc + $operatingCash + $otherOperating
        $check = $netAssets - $debt - $equity
        if ([Math]::Abs($check) -gt [decimal]'.000001') { throw "Unbalanced $id period $($x.P): $check" }
        $row = @{ Interest=$interest; EBT=$ebt; Tax=$tax; NI=$ni; WCInvest=$wcInvest; Net=$net; Borrow=$borrow; OCF=$ocf; DF=$df; PV=$ocf*$df; Debt=$debt;
            Fixed=$fixed; Rights=$rights; BSNetAssets=$netAssets; BSEquity=$equity; Check=$check; OpenDebt=$openingDebt; Cash=$operatingCash; OtherOperating=$otherOperating }
        foreach ($key in $row.Keys) { $x | Add-Member -NotePropertyName $key -NotePropertyValue $row[$key] }
    }
    $last = $ops[-1]
    $g = $p.TerminalGrowth
    $termRev = $last.Rev * (1 + $g)
    $termEbit = $last.EBIT * (1 + $g)
    $termNci = $last.NciNI * (1 + $g)
    $terminalNoPat = $termEbit * (1-$p.Tax) - $termNci
    $rNew = $r
    $tni = ($termEbit - $debt*$p.Refi) * (1 - $p.Tax) - $termNci
    $reinvest = $g/$rNew * $terminalNoPat
    $tocf = $tni - $reinvest + $l*$reinvest
    $tv = $tocf/($r-$g)
    $pvtv = $tv*$df
    $unfloored = ($pv + $pvtv + $excess + $p.ExcessAdjustment) / $shares
    return [pscustomobject]@{ Id=$id; Raw=$unfloored; Value=[Math]::Max([decimal]0,$unfloored); PV=$pv; PVTV=$pvtv; TV=$tv; TermRev=$termRev; TermEbit=$termEbit; Tnci=$termNci; NOPAT=$terminalNoPat;
        TNI=$tni; R=$rNew; Reinvest=$reinvest; ReinvestShare=$g/$rNew; TOCF=$tocf; Rows=$ops; Excess=$excess }
}

function Get-Weighted($p) {
    $value = [decimal]0
    foreach ($id in $ids) { $value += (Get-Case $id $p $rate $false 0).Value * $prob[$id] }
    $value
}

$factorCheck = [decimal]'1.10' * [decimal]'1.10'
if ($factorCheck -ne [decimal]'1.21') { throw 'Decimal multiplication check failed' }
$probTotal = [decimal]0
foreach ($probability in $prob.Values) { $probTotal += $probability }
if ($probTotal -ne 1) { throw 'Probability check failed' }
'Check: (1.10)^2 = {0}; r {1:P2}; L {2:P5}; excess {3:F3}; opening debt {4:F3}; valuation-date cash {5:F3}; BS other {6:F3}; opening operating equity {7:F3}' -f $factorCheck,$rate,$leverageShare,$excess,$startDebt,$datedCash,$otherOperating,$startEquity
$summary = foreach ($id in $ids) {
    $case = Get-Case $id $inputs $rate $false 0
    if ($Export -and !$BeforeEvidence -and $case.Rows.Count -gt 0) { $case.Rows | Export-Csv -Path (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation }
    $minus = Get-Case $id $inputs ($rate - [decimal]'.01') $false 0
    $plus = Get-Case $id $inputs ($rate + [decimal]'.01') $false 0
    $nob = Get-Case $id $inputs $rate $true 0
    $freeze = Get-Case $id $inputs $rate $false 6
    [pscustomobject]@{ ID=$id; P=$prob[$id]; Raw=$case.Raw; Value=$case.Value; Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$nob.Value; Freeze=$freeze.Value;
        PV=$case.PV; PVTV=$case.PVTV; TV=$case.TV; TermRev=$case.TermRev; TermEbit=$case.TermEbit; TermNci=$case.Tnci; NOPAT=$case.NOPAT; TermNI=$case.TNI; Reinvest=$case.Reinvest; TermOCF=$case.TOCF }
}
$summary | Select-Object ID,P,@{n='Raw';e={'{0:F2}'-f $_.Raw}},@{n='Value';e={'{0:F2}'-f $_.Value}},@{n='Minus';e={'{0:F2}'-f $_.Minus}},@{n='Plus';e={'{0:F2}'-f $_.Plus}},@{n='NoBorrow';e={'{0:F2}'-f $_.NoBorrow}},@{n='Freeze';e={'{0:F2}'-f $_.Freeze}} | Format-Table -AutoSize
if ($Export -and !$BeforeEvidence) { $summary | Export-Csv -Path (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation }
'Weighted value: {0:F4}' -f (Get-Weighted $inputs)
if ($Screen) {
    $ranking = foreach ($param in $ranges.Keys) {
        $high = $inputs.Clone()
        $low = $inputs.Clone()
        $low[$param] = [decimal]$ranges[$param][0]
        $high[$param] = [decimal]$ranges[$param][1]
        $l = Get-Weighted $low
        $h = Get-Weighted $high
        [pscustomobject]@{ Assumption=$param; Base=$inputs[$param]; Low=$low[$param]; High=$high[$param]; LowValue=$l; HighValue=$h; Span=[Math]::Abs($h-$l) }
    }
    $ranking = $ranking | Sort-Object Span -Descending
    $ranking | Format-Table -AutoSize
    if ($Export) {
        $screenName = '02-model-evidence-screen.csv'
        if ($BeforeEvidence) { $screenName = '02-model-evidence-screen-before.csv' }
        $ranking | Export-Csv -Path (Join-Path $PSScriptRoot $screenName) -NoTypeInformation
    }
}
