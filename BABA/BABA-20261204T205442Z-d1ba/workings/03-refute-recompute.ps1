param([decimal]$TreasuryYield = [decimal]'.0508', [decimal]$Premium = [decimal]'.0462', [switch]$Export)
$ErrorActionPreference = 'Stop'
# Source inputs and model judgments, with an independent cash-flow implementation.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$filing = @{
    Cash=192143; Short=168017; Securities=470330; Associates=192558; Treasury=133973
    Listed=170246; Liquid=487929; Equity=1231072; Mezz=7643; PPE=338907; Intangible=15873
    Receivables=350307; Escrow=40635; Accruals=412610; Merchant=231; Advances=90805
    DebtLines=@(23250,66241,114577,54298,8843)
    SeptEconomicShares=19367598362; SeptHKEX=19901959514; NovHKEX=19916161114
    QuarterBasic=19127000000; QuarterDiluted=19777000000; HalfNoteDilution=532000000
    FY26Sales=1023670; PriorHalf=495447; NewHalf=540472
}
foreach ($k in @($policy.Keys)) { $policy[$k] = [decimal]$policy[$k] }
function Total($Values) {
    [decimal]$sum = 0
    foreach ($x in $Values) { $sum += [decimal]$x }
    $sum
}
function Positive([decimal]$x) { if ($x -gt 0) { $x } else { [decimal]0 } }
function Lesser([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Line([decimal]$a,[decimal]$b,[int]$elapsed,[int]$span) {
    $a + ($b - $a) * ([decimal]$elapsed / $span)
}
function PowerProduct([decimal]$factor,[int]$years) {
    [decimal]$product=1
    for ($i=0;$i -lt $years;$i++) { $product *= $factor }
    $product
}
if (([decimal]121 / (PowerProduct ([decimal]'1.10') 2)) -ne 100) { throw 'Known check failed' }

$converter = [decimal]6671
$discount = $TreasuryYield + $Premium
$openingDebt = (Total $filing.DebtLines) / $converter
$financialBook = (Total @($filing.Cash,$filing.Short,$filing.Securities,$filing.Associates)) / $converter
$openingIC = $filing.Equity / $converter + $filing.Mezz / $converter + $openingDebt - $financialBook + $policy.MinCash
$funding = $openingDebt / $openingIC
$ordinary = [decimal]$filing.SeptEconomicShares + $filing.NovHKEX - $filing.SeptHKEX
$ads = ($ordinary + $filing.QuarterDiluted - $filing.QuarterBasic - $filing.HalfNoteDilution) / 8000000000
$openingWC = ([decimal]$filing.Receivables + $filing.Escrow - $filing.Accruals - $filing.Merchant - $filing.Advances) / $converter
$startPlant = ([decimal]$filing.PPE / $converter)
$startRights = ([decimal]$filing.Intangible / $converter)
$retainedOpAssets = $openingIC - $openingWC - $startPlant - $startRights
$decStub = [decimal]65 / 92
$plantStub = ($policy.StubQuarterCapex - $policy.StubQuarterDA) * $decStub
$cashStub = ($policy.StubQuarterCFO - $policy.StubQuarterCapex) * $decStub
$liquid = [decimal]$filing.Liquid / $converter + $cashStub
$listed = [decimal]$filing.Listed / $converter
$otherSecurities = ([decimal]$filing.Securities - $filing.Treasury - $filing.Listed) / $converter
$associates = [decimal]$filing.Associates / $converter
$preferred = [decimal]$filing.Mezz / $converter
$excessAsset = $liquid - $policy.MinCash - $policy.TrappedCash + $listed*$policy.ListedRecovery +
    $otherSecurities*$policy.PrivateRecovery + $associates*$policy.AssociateRecovery - $preferred
$ttm = ([decimal]$filing.FY26Sales + $filing.NewHalf - $filing.PriorHalf) / $converter
if ((Total @($paths.Values | ForEach-Object {$_.P})) -ne 1) { throw 'Probability sum' }

function Rebuild-Revenue($case) {
    $cap = [decimal[]]::new($case.Y+1)
    $sales = [object[]]::new($case.Y+1)
    $y1Price = @(.061,1.56,.147,.50,.055,1)
    $y1Units = for ($s=0;$s -lt 6;$s++) {
        $amount = ([decimal]$quarterRevenue[0][$s] * 27 + [decimal]$quarterRevenue[4][$s] * 65) / 92
        foreach ($quarter in 1..3) { $amount += [decimal]$quarterRevenue[$quarter][$s] }
        $amount * [decimal]$nearRevenueFactor[$case.Op][$s] / [decimal]$y1Price[$s]
    }
    $cap[0] = $startingCloudUnits / $startingUtilization
    $years = if ($case.Y -eq 20) { @(1,5,10,20) } else { @(1,5,10) }
    $unitKnots = @{1=$y1Units; 5=$case.U5; 10=$case.U10; 20=$case.U20}
    $priceKnots = @{1=$y1Price; 5=$case.P5; 10=$case.P10; 20=$case.P20}
    $periods = @{}
    for ($i=1; $i -lt $years.Count; $i++) {
        for ($t=$years[$i-1]; $t -le $years[$i]; $t++) { $periods[$t] = @($years[$i-1],$years[$i]) }
    }
    for ($t=1;$t -le $case.Y;$t++) {
        $a,$z = $periods[$t]
        $span = $z-$a
        $volume = [decimal[]]::new(6)
        $revenue = [decimal[]]::new(6)
        for ($s=0;$s -lt 6;$s++) {
            $u = [decimal]$unitKnots[$z][$s]
            $periodSpan = $span
            if ($z -eq $case.Y -and $t -lt $z) {
                $u /= (1 + $policy.G + [decimal]'.005')
                $periodSpan--
            }
            $volume[$s] = Line $unitKnots[$a][$s] $u ($t-$a) $periodSpan
            $price = Line $priceKnots[$a][$s] $priceKnots[$z][$s] ($t-$a) $periodSpan
            $revenue[$s] = $volume[$s]*$price
            if ($stress.ContainsKey($t)) { $revenue[$s] *= [decimal]$stress[$t][$s] }
        }
        $utilization = Line $startingUtilization $case.CloseUtil ($t-1) ($case.Y-1)
        $cap[$t] = $volume[3] / $utilization
        $sales[$t] = $revenue
    }
    @{Capacity=$cap; Sales=$sales}
}

function Revalue([string]$Id,[decimal]$Rate,[switch]$NoBorrow,[switch]$Fixed) {
    $case = $paths[$Id]
    if ($Id -eq 'H') {
        $realized = $liquid*[decimal]$distress.LiquidRecovery + $listed*[decimal]$distress.ListedRecovery +
            $otherSecurities*[decimal]$distress.PrivateRecovery + $associates*[decimal]$distress.AssociateRecovery +
            ($startPlant+$plantStub)*[decimal]$distress.PPERecovery + [decimal]$distress.OtherRecoveries
        $claims = (Total @($distress.Debt,$distress.WorkingAndLeaseClaims,$distress.WindDown)) + $preferred
        $raw = ($realized-$claims)/(PowerProduct (1+$Rate) $distress.Year)/$ads
        return [pscustomobject]@{ID=$Id; Value=(Positive $raw); Raw=$raw; Assets=$realized; Claims=$claims}
    }
    $built = Rebuild-Revenue $case
    $pivot = if ($case.Y -eq 20) { 10 } else { 5 }
    $R = if ($Id -eq 'B') { $policy.EndR_B } else { $Rate }
    $rFade = if ($Id -eq 'B') { $policy.EndR_B } else { $discount }
    $useL = if ($NoBorrow) { [decimal]0 } else { $funding }
    $cloud = $startPlant*$policy.CloudPPEFraction + $plantStub
    $plant = $startPlant*(1-$policy.CloudPPEFraction)
    $rights = $startRights
    $wc = $openingWC
    $d = $openingDebt
    $e = $openingIC+$plantStub-$d
    $salesPrev = $ttm
    $taxPool = $policy.TaxShieldPool
    $pv = [decimal]0
    $nwcIntercept = $openingWC + [decimal]'2.2'
    foreach ($s in 0..5) { $nwcIntercept -= $built.Sales[1][$s] * [decimal]$wcWeights[$s] }
    $rows = [System.Collections.Generic.List[object]]::new()
    foreach ($t in 1..$case.Y) {
        $salesParts = $built.Sales[$t]
        $revenue = Total $salesParts
        [decimal]$cashCosts=0
        [decimal]$costSbc=0
        [decimal]$closingWC=$nwcIntercept
        foreach ($s in 0..5) {
            $closingWC += $salesParts[$s]*[decimal]$wcWeights[$s]
            $rateSum = [decimal]0
            foreach ($c in 0..3) {
                if ($t -le $pivot) {
                    $cost = Line $costNear[$s][$c] $costMid[$case.Op][$s][$c] ($t-1) ($pivot-1)
                } else {
                    $cost = Line $costMid[$case.Op][$s][$c] $costEnd[$case.Op][$s][$c] ($t-$pivot) ($case.Y-$pivot)
                }
                $rateSum += $cost
                if ($c -eq 3) { $costSbc += $cost*$salesParts[$s] }
            }
            if ($stress.ContainsKey($t) -and $s -lt 5) { $rateSum += [decimal]'.012' }
            $cashCosts += $salesParts[$s]*$rateSum
        }
        $dc = $cloud / $policy.CloudLife
        $dp = $plant / $policy.OtherLife
        $dr = $rights / $policy.IntangibleLife
        $dd = $dc + $dp + $dr
        $ebit = $revenue*[decimal]'.992' - $cashCosts - $dd
        $working = $closingWC-$wc
        $other = $policy.OtherSpend*$revenue
        $now = $built.Capacity[$t]
        $next = $built.Capacity[(Lesser ($t+1) $case.Y)]
        $amount = (Positive ($now-$built.Capacity[$t-1]))*[decimal]'.55' + (Positive ($next-$now))*[decimal]'.45'
        $cloudSpend = $dc + $amount*$policy.CloudCapIntensity/2
        if ($t -eq 1) { $cloudSpend = [decimal]$case.NearCap }
        if ($t -eq 2 -and $case.Op -notin @('C','F')) {
            $floor = [decimal]$case.NearCap*[decimal]'.82'
            if ($cloudSpend -lt $floor) { $cloudSpend = $floor }
        }
        $otherPPE = $dp + (Positive ($revenue-$salesPrev-$amount/2))/10 + $salesParts[1]/50
        $spend = $cloudSpend+$otherPPE
        if ($t -gt $case.Y-3) {
            $goal = $dd + $policy.G/$rFade*(Positive ($ebit*(1-$policy.Tax))) - $working - $other
            if ($goal -lt $otherPPE) { $goal = $otherPPE }
            $spend = Line $spend $goal ($t-$case.Y+3) 3
            $cloudSpend = $spend-$otherPPE
        }
        if ($Fixed -and $t -gt $pivot) {
            $last = $rows[$pivot-1]
            $vol = $revenue/$last.Revenue
            $mult = ($last.DA*$vol)/$dd
            $dc *= $mult; $dp *= $mult; $dr *= $mult
            $dd = $last.DA*$vol
            $cloudSpend = $last.CloudSpend*$vol
            $spend = $last.Capex*$vol
            $otherPPE = $spend-$cloudSpend
            $closingWC = $last.ClosingWC*$vol
            $working = $closingWC-$wc
            $ebit = $last.EBIT*$vol
        }
        $investment = $spend-$dd+$working+$other
        $netBorrow = $useL*$investment
        if ($netBorrow -lt -$d) { $netBorrow=-$d }
        $interest = $d*($policy.Interest+[decimal]$case.Spread)
        $ebt = $ebit-$interest
        $incomeTaxBase = Positive $ebt
        $used = Lesser $taxPool ($incomeTaxBase/40)
        $tax = $incomeTaxBase*$policy.Tax-$used
        $taxPool -= $used
        $commonNI = $ebt-$tax-(Positive ($ebt-$tax))*$policy.MinorityShare
        $fcfe = $commonNI - $investment + $netBorrow
        $accessible = $fcfe
        if ($Id -eq 'G' -and $t -gt 1) {
            $accessible = $policy.Claim*$fcfe - [decimal]'.60'*(1-$policy.Claim)*(1-$policy.Tax)*$interest
        }
        $cloud += $cloudSpend-$dc
        $plant += $otherPPE-$dp
        $rights += $other-$dr
        $d += $netBorrow
        $e += $commonNI-$fcfe
        $op = $cloud+$plant+$rights+$closingWC+$retainedOpAssets
        if ([math]::Abs($op-$d-$e) -gt [decimal]'.0000001') { throw "Balance mismatch $Id P$t" }
        $pvFlow = $accessible/(PowerProduct (1+$Rate) $t)
        $pv += $pvFlow
        $row = [pscustomobject]@{ID=$Id; Period=$t; Core=$salesParts[0]; Quick=$salesParts[1]; CommerceOther=$salesParts[2]; Cloud=$salesParts[3]; AI=$salesParts[4]; OtherSales=$salesParts[5]; Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NI=$commonNI; SBC=$costSbc; DA=$dd; Capex=$spend; CloudSpend=$cloudSpend; WorkInv=$working; OtherInv=$other; NetInv=$investment; Borrow=$netBorrow; FCFE=$accessible; FlowPV=$pvFlow; ClosingWC=$closingWC; PPE=$cloud+$plant+$rights; Invested=$op; Debt=$d; BookEquity=$e}
        $rows.Add($row)
        $wc=$closingWC
        $salesPrev=$revenue
    }
    $last = $rows[$case.Y-1]
    $termSales = $last.Revenue*(1+$policy.G)
    $termEbit = $last.EBIT*(1+$policy.G)
    $termNopat = $termEbit*(1-$policy.Tax)
    $termReinvest = $termNopat*$policy.G/$R
    $termInterest = $last.Debt*($policy.Interest+[decimal]$case.Spread)
    $termPretax = $termEbit-$termInterest
    $termTax = Positive ($termPretax*$policy.Tax)
    $termNI = $termPretax-$termTax-(Positive ($termPretax-$termTax))*$policy.MinorityShare
    $termBorrow = $useL*$termReinvest
    $termOwner = $termNI-$termReinvest+$termBorrow
    $asset = $excessAsset
    if ($Id -eq 'G') {
        $termOwner = $termOwner*$policy.Claim-(1-$policy.Claim)*$termInterest*(1-$policy.Tax)*[decimal]'.60'
        $asset = $policy.ClaimAssets
    }
    $terminalPV = $termOwner/($Rate-$policy.G)/(PowerProduct (1+$Rate) $case.Y)
    $raw = ($terminalPV+$pv+$asset)/$ads
    [pscustomobject]@{ID=$Id; Value=(Positive $raw); Raw=$raw; P1=$rows[0].Revenue; P1NI=$rows[0].NI; P2=$rows[1].Revenue; P2NI=$rows[1].NI; P5=$rows[4].Revenue; P10=$rows[9].Revenue; EndMargin=$last.Margin; TerminalSales=$termSales; TerminalNopat=$termNopat; TerminalInv=$termReinvest; TerminalBorrow=$termBorrow; TerminalNI=$termNI; TerminalOwner=$termOwner; PVOwner=$pv; PVTerminal=$terminalPV; Asset=$asset; Rows=$rows}
}
$values = foreach ($key in $paths.Keys) {
    $base = Revalue $key $discount
    $base | Add-Member -NotePropertyName Probability -NotePropertyValue ([decimal]$paths[$key].P)
    $base | Add-Member -NotePropertyName FixedRatios -NotePropertyValue (Revalue $key $discount -Fixed).Value
    $base | Add-Member -NotePropertyName NoDebt -NotePropertyValue (Revalue $key $discount -NoBorrow).Value
    $base | Add-Member -NotePropertyName Minus100 -NotePropertyValue (Revalue $key ($discount-[decimal]'.01')).Value
    $base | Add-Member -NotePropertyName Plus100 -NotePropertyValue (Revalue $key ($discount+[decimal]'.01')).Value
    $base
}
if ((Total @($values | Where-Object ID -ne H | ForEach-Object {$_.Rows.Count})) -ne 80) { throw 'Annual schedule missing' }
"Rate=$discount | Debt=$openingDebt | Book capital=$openingIC | L=$funding | ADSs=$ads | Excess=$excessAsset | Stub=$cashStub | TTM sales=$ttm"
foreach ($v in $values) {
    if ($v.ID -eq 'H') {
        'H | assets {0:F2} | claims {1:F2} | raw {2:F2} | value {3:F2}' -f $v.Assets,$v.Claims,$v.Raw,$v.Value
        continue
    }
    '{0} | P1 {1:F2}/{2:F2} | P2 {3:F2}/{4:F2} | P5 {5:F2} | P10 {6:F2} | NOPAT {7:F2} | term inv {8:F2} | term owner {9:F2} | PV {10:F2}/{11:F2} | ADS {12:F2} | minus {13:F2} plus {14:F2} no debt {15:F2} fixed {16:F2}' -f $v.ID,$v.P1,$v.P1NI,$v.P2,$v.P2NI,$v.P5,$v.P10,$v.TerminalNopat,$v.TerminalInv,$v.TerminalOwner,$v.PVOwner,$v.PVTerminal,$v.Value,$v.Minus100,$v.Plus100,$v.NoDebt,$v.FixedRatios
}
$weighted = Total @($values | ForEach-Object {$_.Probability * ([decimal]::Round($_.Value,2))})
'Weighted from displayed values: {0:F2}' -f $weighted
if ($Export) {
    $values | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -Encoding UTF8 -NoTypeInformation
    $values | Where-Object ID -ne 'H' | ForEach-Object {$_.Rows} | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -Encoding UTF8 -NoTypeInformation
}
