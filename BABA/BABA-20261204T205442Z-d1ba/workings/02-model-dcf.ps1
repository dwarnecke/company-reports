param(
    [string]$Override,
    [decimal]$Value,
    [switch]$WriteTables
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
foreach ($key in @($policy.Keys)) { $policy[$key] = [decimal]$policy[$key] }

function Convert-Rmb([decimal]$Amount) { $Amount / $fx / 1000 }
function Get-Max([decimal]$One, [decimal]$Two) { if ($One -gt $Two) { $One } else { $Two } }
function Get-Min([decimal]$One, [decimal]$Two) { if ($One -lt $Two) { $One } else { $Two } }
function Interpolate([decimal]$Start,[decimal]$End,[int]$Year,[int]$First,[int]$Last) {
    if ($Year -le $First) { return $Start }
    if ($Year -ge $Last) { return $End }
    $Start + ($End - $Start) * ([decimal]($Year - $First) / ($Last - $First))
}
function Get-Factor([decimal]$Rate,[int]$Count) {
    $factor = [decimal]1
    for ($n = 1; $n -le $Count; $n++) { $factor *= 1 + $Rate }
    $factor
}
function Sum-Decimal($Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += [decimal]$item }
    $total
}
if (([decimal]121 / (Get-Factor .10 2)) -ne 100) { throw 'Known discount computation failed' }
$sumP = Sum-Decimal @($paths.Values | ForEach-Object { $_.P })
if ($sumP -ne 1) { throw 'Probabilities must total one.' }
if ($Override) {
    if (!$policy.Contains($Override)) { throw "Unknown policy input $Override" }
    $policy[$Override] = $Value
}

function Get-Opening($Policy) {
    $b = $data.September
    $debt = Convert-Rmb $b.Debt
    $bookFinancial = Convert-Rmb ($b.Cash + $b.Short + $b.Investments + $b.Associates)
    $latestIC = (Convert-Rmb ($b.TotalEquity + $b.Mezzanine + $b.Debt)) - $bookFinancial + $Policy.MinCash
    $l = $debt / $latestIC
    $cash = Convert-Rmb $b.Liquid
    $listed = Convert-Rmb $b.Listed
    $private = Convert-Rmb ($b.Investments - $b.OtherTreasury - $b.Listed)
    $associates = Convert-Rmb $b.Associates
    $mezz = Convert-Rmb $b.Mezzanine
    $stubCash = ($Policy.StubQuarterCFO - $Policy.StubQuarterCapex) * $quarterFraction
    $stubPPE = ($Policy.StubQuarterCapex - $Policy.StubQuarterDA) * $quarterFraction
    $filedPPE = Convert-Rmb $b.PPE
    $fixedCloud = $filedPPE * $Policy.CloudPPEFraction + $stubPPE
    $fixedOther = $filedPPE * (1 - $Policy.CloudPPEFraction)
    $intangibles = Convert-Rmb $b.Intangibles
    $nwc = Convert-Rmb ($b.CurrentOther + $b.Escrow - $b.Accruals - $b.Merchant - $b.Advances)
    $fixedNet = $latestIC - $filedPPE - $intangibles - $nwc
    $excessCash = $cash + $stubCash - $Policy.MinCash - $Policy.TrappedCash
    $excess = $excessCash + $listed * $Policy.ListedRecovery + $private * $Policy.PrivateRecovery + $associates * $Policy.AssociateRecovery - $mezz
    @{
        Debt=$debt; LatestIC=$latestIC; L=$l; FixedCloud=$fixedCloud; FixedOther=$fixedOther
        Intangibles=$intangibles; NWC=$nwc; NetOther=$fixedNet; StubPPE=$stubPPE; StubCash=$stubCash
        Equity=$latestIC+$stubPPE-$debt; Excess=$excess; ExcessCash=$excessCash
        Private=$private; Listed=$listed; Associates=$associates; Cash=$cash; Mezz=$mezz
    }
}

function Get-Drivers($Path,$Policy) {
    $firstSales = for ($s=0; $s -lt 6; $s++) {
        $stub = [decimal]$quarterRevenue[0][$s] * (1 - $quarterFraction) + [decimal]$quarterRevenue[4][$s] * $quarterFraction
        $full = [decimal]$quarterRevenue[1][$s] + [decimal]$quarterRevenue[2][$s] + [decimal]$quarterRevenue[3][$s]
        ($stub + $full) * [decimal]$nearRevenueFactor[$Path.Op][$s]
    }
    $firstPrice = @(.061,1.56,.147,.50,.055,1)
    $firstUnits = for ($s=0; $s -lt 6; $s++) { $firstSales[$s] / [decimal]$firstPrice[$s] }
    $lastPace = $Policy.G + [decimal]'.005'
    for ($y=1; $y -le $Path.Y; $y++) {
        $segment = [decimal[]]::new(6)
        $units = [decimal[]]::new(6)
        for ($s=0; $s -lt 6; $s++) {
            $oldUnits = $firstUnits[$s]; $oldPrice = [decimal]$firstPrice[$s]; $oldYear = 1
            $newUnits = [decimal]$Path.U5[$s]; $newPrice = [decimal]$Path.P5[$s]; $newYear = 5
            if ($y -gt 5) {
                $oldUnits = [decimal]$Path.U5[$s]; $oldPrice = [decimal]$Path.P5[$s]; $oldYear = 5
                $newUnits = [decimal]$Path.U10[$s]; $newPrice = [decimal]$Path.P10[$s]; $newYear = 10
            }
            if ($y -gt 10) {
                $oldUnits = [decimal]$Path.U10[$s]; $oldPrice = [decimal]$Path.P10[$s]; $oldYear = 10
                $newUnits = [decimal]$Path.U20[$s]; $newPrice = [decimal]$Path.P20[$s]; $newYear = 20
            }
            if ($newYear -eq $Path.Y -and $y -lt $Path.Y) {
                $newUnits /= (1+$lastPace)
                $newYear -= 1
            }
            $u = Interpolate $oldUnits $newUnits $y $oldYear $newYear
            $p = Interpolate $oldPrice $newPrice $y $oldYear $newYear
            $phase = Interpolate 0 1 $y 1 5
            if ($s -lt 2) { $u *= 1 + ($Policy.CommerceVolume - 1) * $phase }
            if ($s -eq 3) { $u *= 1 + ($Policy.CloudVolume - 1) * $phase }
            if ($s -eq 4) { $u *= 1 + ($Policy.AiVolume - 1) * $phase }
            $units[$s] = $u
            if ($stress.ContainsKey($y)) { $u *= [decimal]$stress[$y][$s] }
            $segment[$s] = $u * $p
        }
        $util = Interpolate $startingUtilization $Path.CloseUtil $y 1 $Path.Y
        [pscustomobject]@{Year=$y; Segment=$segment; Units=$units; Revenue=(Sum-Decimal $segment); Capacity=($units[3]/$util)}
    }
}

function Get-Valuation([string]$Id,$Policy,[decimal]$Rate,[switch]$NoBorrow,[switch]$Hold) {
    $path = $paths[$Id]
    $opening = Get-Opening $Policy
    if ($Id -eq 'H') {
        $grossAssets = ($opening.Cash+$opening.StubCash) * [decimal]$distress.LiquidRecovery +
            $opening.Listed * [decimal]$distress.ListedRecovery + $opening.Private * [decimal]$distress.PrivateRecovery +
            $opening.Associates * [decimal]$distress.AssociateRecovery +
            ($opening.FixedCloud+$opening.FixedOther) * [decimal]$distress.PPERecovery + [decimal]$distress.OtherRecoveries
        $claims = Sum-Decimal @($distress.Debt,$distress.WorkingAndLeaseClaims,$distress.WindDown,$opening.Mezz)
        $estate = $grossAssets - $claims
        $raw = $estate / (Get-Factor $Rate $distress.Year) / $shares
        return [pscustomobject]@{Id=$Id; Raw=$raw; Fair=(Get-Max 0 $raw); GrossAssets=$grossAssets; Claims=$claims; Estate=$estate}
    }
    $drivers = @(Get-Drivers $path $Policy)
    $fadeStart = if ($Id -eq 'B') { 10 } else { 5 }
    $return = if ($Id -eq 'B') { [decimal]$Policy.EndR_B } else { $Rate }
    $capexFadeReturn = if ($Id -eq 'B') { [decimal]$Policy.EndR_B } else { $treasury + $premium }
    $l = if ($NoBorrow) { [decimal]0 } else { $opening.L }
    $fixedCloud = [decimal]$opening.FixedCloud
    $fixedOther = [decimal]$opening.FixedOther
    $intangible = [decimal]$opening.Intangibles
    $nwc = [decimal]$opening.NWC
    $debt = [decimal]$opening.Debt
    $equity = [decimal]$opening.Equity
    $factor = [decimal]1
    $pv = [decimal]0
    $taxBank = [decimal]$Policy.TaxShieldPool
    $oldCapacity = $startingCloudUnits / $startingUtilization
    $oldSales = (Convert-Rmb $data.Revenue[3])
    $rows = [System.Collections.Generic.List[object]]::new()
    $startingNwcModel = [decimal]0
    for ($i=0; $i -lt 6; $i++) { $startingNwcModel += $drivers[0].Segment[$i] * [decimal]$wcWeights[$i] }
    for ($y=1; $y -le $path.Y; $y++) {
        $driver = $drivers[$y-1]
        $sales = $driver.Revenue
        $revenue = $driver.Segment
        $direct = [decimal]0; $selling = [decimal]0; $technology = [decimal]0; $sbc = [decimal]0
        $segmentCosts = [decimal[]]::new(6)
        for ($s=0; $s -lt 6; $s++) {
            $costs = for ($c=0; $c -lt 4; $c++) {
                if ($y -le $fadeStart) {
                    Interpolate $costNear[$s][$c] $costMid[$path.Op][$s][$c] $y 1 $fadeStart
                } else {
                    Interpolate $costMid[$path.Op][$s][$c] $costEnd[$path.Op][$s][$c] $y $fadeStart $path.Y
                }
            }
            $adjust = Interpolate 0 1 $y 1 $fadeStart
            if ($s -eq 0) { $costs[0] += ($Policy.CommerceCashCost - [decimal]'.39') * $adjust }
            if ($s -eq 3) { $costs[0] += ($Policy.CloudCashInfra - [decimal]'.43') * $adjust }
            if ($stress.ContainsKey($y) -and $s -lt 5) { $costs[0] += [decimal]'.012' }
            $direct += $revenue[$s] * $costs[0]
            $selling += $revenue[$s] * $costs[1]
            $technology += $revenue[$s] * $costs[2]
            $sbc += $revenue[$s] * $costs[3]
            $segmentCosts[$s] = $revenue[$s] * (Sum-Decimal $costs)
        }
        $corporate = $sales * [decimal]'.008'
        $daCloud = $fixedCloud / [decimal]$Policy.CloudLife
        $daOther = $fixedOther / [decimal]$Policy.OtherLife
        $daIntang = $intangible / [decimal]$Policy.IntangibleLife
        $da = $daCloud + $daOther + $daIntang
        $ebit = $sales - $direct - $selling - $technology - $sbc - $corporate - $da
        $closingNwc = [decimal]$opening.NWC - $startingNwcModel + [decimal]2.2
        for ($i=0; $i -lt 6; $i++) { $closingNwc += $revenue[$i] * [decimal]$wcWeights[$i] }
        $wcInvestment = $closingNwc - $nwc
        $otherInvestment = $sales * [decimal]$Policy.OtherSpend
        $nextCapacity = $driver.Capacity
        if ($y -lt $path.Y) { $nextCapacity = $drivers[$y].Capacity }
        $capNeed = ((Get-Max 0 ($driver.Capacity-$oldCapacity)) * [decimal]'.55') +
            ((Get-Max 0 ($nextCapacity-$driver.Capacity)) * [decimal]'.45')
        $capexCloud = $daCloud + $capNeed * [decimal]'.5' * [decimal]$Policy.CloudCapIntensity
        if ($y -eq 1) { $capexCloud = [decimal]$path.NearCap }
        if ($y -eq 2 -and $path.Op -ne 'C' -and $path.Op -ne 'F') {
            $capexCloud = Get-Max $capexCloud ([decimal]$path.NearCap * [decimal]'.82')
        }
        $capexOther = $daOther + (Get-Max 0 ($sales - $oldSales - $capNeed * [decimal]'.5')) * [decimal]'.10' + $revenue[1] * [decimal]'.02'
        $capex = $capexCloud + $capexOther
        if ($y -gt $path.Y-3) {
            $normal = $Policy.G / $capexFadeReturn * (Get-Max 0 ($ebit * (1-$Policy.Tax)))
            $stableCapex = Get-Max $capexOther ($da + $normal - $wcInvestment - $otherInvestment)
            $capex = Interpolate $capex $stableCapex $y ($path.Y-3) $path.Y
            $capexCloud = $capex - $capexOther
        }
        if ($Hold -and $y -gt $fadeStart) {
            $anchor = $rows[$fadeStart-1]
            $oldDAndA = $da
            $da = $sales * $anchor.DA / $anchor.Revenue
            $daCloud *= $da/$oldDAndA; $daOther *= $da/$oldDAndA; $daIntang *= $da/$oldDAndA
            $capex = $sales * $anchor.Capex / $anchor.Revenue
            $capexCloud = $capex * $anchor.CloudCapex / $anchor.Capex
            $capexOther = $capex - $capexCloud
            $closingNwc = $sales * $anchor.NWC / $anchor.Revenue
            $wcInvestment = $closingNwc - $nwc
            $ebit = $sales * $anchor.Margin
        }
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrow = Get-Max (-$debt) ($l * $netInvestment)
        $interest = $debt * ([decimal]$Policy.Interest + [decimal]$path.Spread)
        $pretax = $ebit - $interest
        $taxable = Get-Max 0 $pretax
        $creditUse = Get-Min $taxBank ($taxable * [decimal]'.025')
        $taxBank -= $creditUse
        $tax = $taxable * [decimal]$Policy.Tax - $creditUse
        $minority = (Get-Max 0 ($pretax-$tax)) * [decimal]$Policy.MinorityShare
        $net = $pretax - $tax - $minority
        $ocf = $net - $netInvestment + $borrow
        $claim = if ($Id -eq 'G' -and $y -ge 2) { [decimal]$Policy.Claim } else { [decimal]1 }
        # In G, allocate operating income and funding pro rata but leave opening offshore senior debt service with the ADS claim.
        $owner = if ($Id -eq 'G') { $ocf * $claim - $interest * (1-$Policy.Tax) * (1-$claim) * [decimal]'.60' } else { $ocf }
        $factor *= 1 + $Rate
        $pv += $owner/$factor
        $fixedCloud += $capexCloud - $daCloud
        $fixedOther += $capexOther - $daOther
        $intangible += $otherInvestment - $daIntang
        $nwc = $closingNwc
        $debt += $borrow
        $equity += $net - $ocf
        $opCapital = $fixedCloud + $fixedOther + $intangible + $nwc + $opening.NetOther
        $balanceCheck = $opCapital - $debt - $equity
        if ((Get-Max $balanceCheck (-$balanceCheck)) -gt [decimal]'.0000001') { throw "Operating balance $Id P$y" }
        if ($fixedCloud -lt 0 -or $fixedOther -lt 0 -or $intangible -lt 0) { throw "Negative operating asset $Id P$y" }
        $a = [decimal]'.68'
        $segmentDA = @(($daOther*[decimal]'.40'+$daIntang*[decimal]'.30'), ($daOther*[decimal]'.30'),
            ($daOther*[decimal]'.15'+$daIntang*[decimal]'.10'), ($daCloud*$a+$daIntang*[decimal]'.10'),
            ($daCloud*(1-$a)+$daIntang*[decimal]'.30'), ($daOther*[decimal]'.15'+$daIntang*[decimal]'.20'))
        # The capital assigned to AI Labs reflects shared training capacity.
        $segmentEbit = for ($s=0;$s -lt 6;$s++) { $revenue[$s]-$segmentCosts[$s]-$segmentDA[$s] }
        $rows.Add([pscustomobject]@{
            Id=$Id; P=$y; Revenue=$sales; Growth=($sales/$oldSales-1); Segment=$revenue; SegEBIT=$segmentEbit
            EBIT=$ebit; Margin=($ebit/$sales); Direct=$direct; Selling=$selling; Technology=$technology; SBC=$sbc; Corporate=$corporate
            Interest=$interest; Pretax=$pretax; Tax=$tax; Minority=$minority; NI=$net; DA=$da; Capex=$capex; CloudCapex=$capexCloud
            WC=$wcInvestment; Other=$otherInvestment; NetInv=$netInvestment; Borrow=$borrow; OCF=$ocf; Owner=$owner
            CashPV=($owner/$factor); DACloud=$daCloud; CloudPPE=$fixedCloud; OtherPPE=$fixedOther; Intang=$intangible
            NWC=$nwc; OtherNet=$opening.NetOther; OpCapital=$opCapital; Debt=$debt; Equity=$equity; Check=$balanceCheck
        })
        $oldSales = $sales
        $oldCapacity = $driver.Capacity
    }
    $last = $rows[$rows.Count-1]
    $terminalSales = $last.Revenue * (1+$Policy.G)
    $terminalEbit = $terminalSales * $last.Margin
    $terminalNopat = $terminalEbit * (1-$Policy.Tax)
    $terminalInvestment = $Policy.G / $return * $terminalNopat
    $terminalInterest = $last.Debt * ([decimal]$Policy.Interest + [decimal]$path.Spread)
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalNet = ($terminalPretax - (Get-Max 0 ($terminalPretax*$Policy.Tax)))
    $terminalNet -= (Get-Max 0 $terminalNet) * $Policy.MinorityShare
    $terminalCash = $terminalNet - $terminalInvestment + $l * $terminalInvestment
    $excess = $opening.Excess
    if ($Id -eq 'G') {
        $terminalCash = $terminalCash * $Policy.Claim - $terminalInterest * (1-$Policy.Tax) * (1-$Policy.Claim) * [decimal]'.60'
        $excess = [decimal]$Policy.ClaimAssets
    }
    $terminalValue = $terminalCash / ($Rate - $Policy.G)
    $terminalPV = $terminalValue/$factor
    $raw = ($pv + $terminalPV + $excess) / $shares
    [pscustomobject]@{
        Id=$Id; Rows=$rows; ExplicitPV=$pv; TerminalPV=$terminalPV; Excess=$excess; Raw=$raw; Fair=(Get-Max 0 $raw)
        TerminalSales=$terminalSales; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNet
        TerminalInv=$terminalInvestment; TerminalBorrow=$l*$terminalInvestment; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        R=$return; Reinvest=$Policy.G/$return; L=$l
    }
}

function Run-Portfolio($Policy,[decimal]$Rate,[switch]$NoBorrow,[switch]$Hold) {
    $results = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $paths.Keys) {
        $result = Get-Valuation $id $Policy $Rate -NoBorrow:$NoBorrow -Hold:$Hold
        $results[$id] = $result
        $weighted += $result.Fair * [decimal]$paths[$id].P
    }
    @{Results=$results; Weighted=$weighted}
}
function Format-Number([decimal]$v) { '{0:F2}' -f $v }
function Export-Schedules($Portfolio) {
    $income = [System.Collections.Generic.List[object]]::new()
    $ops = [System.Collections.Generic.List[object]]::new()
    $capital = [System.Collections.Generic.List[object]]::new()
    $md = [System.Collections.Generic.List[string]]::new()
    foreach ($id in 'A','B','C','D','E','F','G') {
        $v = $Portfolio.Results[$id]
        $md.Add("### $id. $($paths[$id].Name)")
        $md.Add('')
        $md.Add('| P | China core | Quick | Other commerce | Cloud | AI | Other | Sales | EBIT | Interest | Taxes | Common NI | D&A | Capex | dWC | Other inv. | Net debt | Owner CF | PPE + intang. | NWC | Capital | Debt | Equity |')
        $md.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $v.Rows) {
            $income.Add(($row | Select-Object Id,P,Revenue,Growth,Direct,Selling,Technology,SBC,Corporate,DA,EBIT,Margin,Interest,Pretax,Tax,Minority,NI))
            $ops.Add([pscustomobject]@{
                Id=$id; P=$row.P; China=$row.Segment[0]; Quick=$row.Segment[1]; Commerce=$row.Segment[2]
                Cloud=$row.Segment[3]; AI=$row.Segment[4]; Other=$row.Segment[5]
                ChinaEBIT=$row.SegEBIT[0]; QuickEBIT=$row.SegEBIT[1]; CommerceEBIT=$row.SegEBIT[2]
                CloudEBIT=$row.SegEBIT[3]; AIEBIT=$row.SegEBIT[4]; OtherEBIT=$row.SegEBIT[5]
            })
            $capital.Add(($row | Select-Object Id,P,DA,Capex,CloudCapex,WC,Other,NetInv,Borrow,OCF,Owner,CashPV,CloudPPE,OtherPPE,Intang,NWC,OtherNet,OpCapital,Debt,Equity,Check))
            $cells = @($row.P) + ($row.Segment | ForEach-Object { Format-Number $_ }) +
                (@($row.Revenue,$row.EBIT,$row.Interest,$row.Tax,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.Borrow,$row.Owner,
                    ($row.CloudPPE+$row.OtherPPE+$row.Intang),$row.NWC,$row.OpCapital,$row.Debt,$row.Equity) | ForEach-Object { Format-Number $_ })
            $md.Add('| '+($cells -join ' | ')+' |')
        }
        $md.Add('')
    }
    $income | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-income.csv')
    $ops | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-segments.csv')
    $capital | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-capital.csv')
    $md | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
}
$rate = $treasury + $premium
$base = Run-Portfolio $policy $rate
$open = Get-Opening $policy
'r={0:P4} g={1:P4} shares={2:F9} excess={3:F4} L={4:P4} SepIC={5:F4} debt={6:F4} stub cash={7:F4} cash excess={8:F4} listed={9:F4} private={10:F4} associates={11:F4}' -f $rate,$policy.G,$shares,$open.Excess,$open.L,$open.LatestIC,$open.Debt,$open.StubCash,$open.ExcessCash,$open.Listed,$open.Private,$open.Associates
'ID | Prob | P5 rev | P10 rev | End rev | End growth | End EBIT % | Explicit PV | Terminal PV | Excess | Raw | Floor | Terminal NOPAT | Terminal Inv | Terminal NI | Terminal FCFE | R'
foreach ($item in $base.Results.Values) {
    if ($item.Id -eq 'H') { 'H assets={0:F2} claims={1:F2} residual={2:F2} raw={3:F2} floor={4:F2}' -f $item.GrossAssets,$item.Claims,$item.Estate,$item.Raw,$item.Fair; continue }
    $last = $item.Rows[$item.Rows.Count-1]
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:P2} | {6:P2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:P2}' -f $item.Id,$paths[$item.Id].P,$item.Rows[4].Revenue,$item.Rows[9].Revenue,$last.Revenue,$last.Growth,$last.Margin,$item.ExplicitPV,$item.TerminalPV,$item.Excess,$item.Raw,$item.Fair,$item.TerminalNopat,$item.TerminalInv,$item.TerminalNI,$item.TerminalCash,$item.R
}
'Weighted = {0:F6}' -f $base.Weighted
if (!$Override) {
    $minus = Run-Portfolio $policy ($rate-.01)
    $plus = Run-Portfolio $policy ($rate+.01)
    $noDebt = Run-Portfolio $policy $rate -NoBorrow
    $held = Run-Portfolio $policy $rate -Hold
    $sensitivityTable = foreach ($id in $paths.Keys) {
        [pscustomobject]@{ID=$id; Minus100=$minus.Results[$id].Fair; Plus100=$plus.Results[$id].Fair; NoNewBorrowing=$noDebt.Results[$id].Fair; PreFadeRatios=$held.Results[$id].Fair}
    }
    $sensitivityTable | Format-Table ID,@{L='Minus100';E={'{0:F2}' -f $_.Minus100}},@{L='Plus100';E={'{0:F2}' -f $_.Plus100}},@{L='NoNewBorrowing';E={'{0:F2}' -f $_.NoNewBorrowing}},@{L='PreFadeRatios';E={'{0:F2}' -f $_.PreFadeRatios}}
    $test = foreach ($key in $ranges.Keys) {
        $lo = [ordered]@{}; $hi = [ordered]@{}
        foreach ($k in $policy.Keys) { $lo[$k]=$policy[$k]; $hi[$k]=$policy[$k] }
        $lo[$key]=[decimal]$ranges[$key][0]; $hi[$key]=[decimal]$ranges[$key][1]
        $lower=(Run-Portfolio $lo $rate).Weighted
        $upper=(Run-Portfolio $hi $rate).Weighted
        $difference=$upper-$lower
        [pscustomobject]@{Driver=$key; Low=$lo[$key]; High=$hi[$key]; ValueLow=$lower; ValueHigh=$upper; Swing=(Get-Max $difference (-$difference))}
    }
    $test | Sort-Object Swing -Descending | Format-Table
    if ($WriteTables) {
        Export-Schedules $base
        $sensitivityTable | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
        $test | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-ranges.csv')
    }
}
