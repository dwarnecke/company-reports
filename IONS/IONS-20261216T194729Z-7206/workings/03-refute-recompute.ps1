param([switch]$Export)
$ErrorActionPreference = 'Stop'

# USD millions. Only the disclosed forecast driver literals are imported.
# No derived rows, functions, or totals from the prior program enter this valuation.
$prior = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$literal = [regex]::Match($prior, '(?ms)^\$drivers = (@\{.*?^\})').Groups[1].Value
if (-not $literal) { throw 'Missing calendar driver inputs' }
$plan = & ([scriptblock]::Create($literal))
[decimal]$required = [decimal]0.0484 + [decimal]0.0462
[decimal]$growth = 0.025
[decimal]$coupon = 0.069
[decimal]$taxRate = 0.24
[decimal]$shareCount = [decimal]166.545100 + [decimal]5.842275 + [decimal]10.685102 * [decimal]37.74 / [decimal]76.30
[decimal]$debtFace = [decimal]575 + 770 + [decimal]8.6
[decimal]$funded = [decimal]754.289 + [decimal]569.974 + [decimal]8.6 + [decimal]138.188 + [decimal]427.840 + [decimal]19.6
[decimal]$debtShare = $funded / ($funded + [decimal]393.640)
[decimal]$leaseYear = [decimal]19.6 / 15
[decimal]$stubPast = [decimal]77 / 92
[decimal]$leaseOpening = [decimal]19.6 - $leaseYear * 77 / 365
[decimal]$royaltyRoom = [decimal]550 - ([decimal]44.628 + [decimal]44.981 + [decimal]52.452 + [decimal]35.986) - 44 * [decimal]0.25 * $stubPast
[decimal]$q4 = [decimal]8.997 + [decimal]35.807 + [decimal]4.5 + 44 + 6 + [decimal]1.5 + [decimal]3.5 + [decimal]6.5 + 32
[decimal]$cash = [decimal]296.303 + [decimal]1587.604 + ($q4 - 30 - 9 - 216 - [decimal]144.182 - 22 - 2 - 12 + 17 - [decimal]0.60 - 44 * [decimal]0.25) * $stubPast + 30 - [decimal]5.03125
[decimal]$excessAssets = $cash - 100 + [decimal]57.279 - [decimal]55.4
[decimal]$openingOther = [decimal]360.676 + [decimal]160.995 - [decimal]57.279 - [decimal]19.816 + 12 * $stubPast
[decimal]$openingAccrual = [decimal]27.113 + [decimal]61.379 + [decimal]116.177 + [decimal]0.109 + [decimal]22.123 + [decimal]20.323 - [decimal]8.6 - [decimal]19.6
[decimal]$openingNwc = [decimal]88.340 + [decimal]28.578 + $openingOther - $openingAccrual - [decimal]70.203 - [decimal]48.755
$stateNames = @('Broad Lipid Access','Restricted Lipid Access','Dual Franchise Growth','Neurology Leads','Lipid Offset','Royalty Cliff','Growth Despite Generics','Neurology Offsets Generics','Creditor Restructuring')
[decimal[]]$probabilities = @(0.35,0.25,0.10,0.10,0.05,0.05,0.02,0.03,0.05)
$research5 = @(2660,1700,2780,1820,2560,1600,2680,1720)
$research10 = @(2880,1830,3580,2530,2870,1820,3570,2520)
$stubValues = @(8.997,35.807,4.5,0,44,6,1.5,3.5,0,6.5,2,0,9,216,144.182,48,5.5,22,2)

function Minimum([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function PresentFactor([decimal]$r, [int]$year) {
    [decimal]$answer = 1
    for ($j = 0; $j -lt $year; $j++) { $answer *= 1 + $r }
    1 / $answer
}
if (([math]::Abs((PresentFactor 0.10 2)*121-100)) -gt [decimal]0.000000001) { throw 'Discount check' }

function CalendarInputs([int]$i, [bool]$broad, [bool]$ad, [bool]$early) {
    [decimal]$ramp = $(if ($i -ge 2) { ($i - 1) / [decimal]8 } else { 0 })
    [decimal]$fade = $(if ($i -ge 4) { ($i - 3) / [decimal]6 } else { 0 })
    [decimal]$platformTrials = [decimal]$plan.Platform[$i] + [decimal]$plan.Trials[$i]
    [decimal]$central = $plan.Corporate[$i]
    if ($broad) {
        [decimal]$lu = [decimal]$plan.BroadUnits[$i] * (1 + [decimal]4/64 * ($i+1)/10)
        [decimal]$lp = [decimal]$plan.BroadPrice[$i] - $fade
        [decimal]$foreign = $plan.BroadOverseas[$i]
        [decimal]$launch = $plan.BroadLaunch[$i]
    } else {
        [decimal]$lu = $plan.NarrowUnits[$i]
        [decimal]$lp = [decimal]$plan.NarrowPrice[$i] - [decimal]0.8*$fade
        [decimal]$foreign = $plan.NarrowOverseas[$i]
        [decimal]$launch = $plan.NarrowLaunch[$i]
        $platformTrials -= 120*$ramp
        $central -= 55*$ramp
    }
    [decimal]$spinSales = $plan.SpinOrdinaryPartner[$i]
    if ($early) {
        $spinSales = $plan.SpinEarlyPartner[$i]
        $platformTrials -= 24*$ramp
        $central -= 10*$ramp
    }
    [decimal]$spin = [decimal]0.135*$spinSales
    [decimal]$qalsody = [decimal]0.135*[decimal]$plan.QalsodyPartner[$i]
    [decimal]$hu = $plan.HaeUnits[$i]
    [decimal]$zu = $plan.ZanUnits[$i]
    [decimal]$ru = $plan.RareUnits[$i]
    [decimal]$domestic = $lu*$lp + $hu*[decimal]$plan.HaePrice[$i] + $zu*[decimal]$plan.ZanPrice[$i] + $ru*[decimal]$plan.RarePrice[$i]
    [decimal]$adRevenue = 0
    if ($ad) { $adRevenue = [decimal]3.5*[decimal]$plan.AdUnits[$i] + [decimal]$plan.AdMilestones[$i] }
    return ,([decimal[]]@(
        ($lu*$lp+$foreign), ($hu*[decimal]$plan.HaePrice[$i]+[decimal]$plan.HaeOverseas[$i]),
        ($zu*[decimal]$plan.ZanPrice[$i]+[decimal]$plan.ZanOverseas[$i]), ($ru*[decimal]$plan.RarePrice[$i]),
        $spin, ([decimal]0.16*[decimal]$plan.WainuaPartner[$i]),
        ([decimal]0.11*[decimal]$plan.HibsagoCourses[$i]*[decimal]$plan.HibsagoNet[$i]), $qalsody,
        ([decimal]0.12*[decimal]$plan.OtherPartnerUnderlying[$i]), $plan.Legacy[$i],
        ([decimal]$plan.Services[$i]+[decimal]$plan.Milestones[$i]), $adRevenue,
        (6+4*$lu+18*$hu+36*$zu+22*$ru), $platformTrials,
        ($central+$launch+[decimal]0.155*$domestic+[decimal]0.16*$spin+[decimal]0.14*$qalsody),
        $plan.Sbc[$i], $plan.PlantDa[$i], $plan.PlantCapex[$i], $plan.Licenses[$i]
    ))
}

function PayTax([decimal]$income, [decimal[]]$attributes, [int]$period) {
    if ($period -ge 6) { $attributes[1] *= [decimal]0.90 }
    if ($period -ge 11) { $attributes[2] *= [decimal]0.90 }
    if ($income -le 0) {
        $attributes[0] -= [decimal]0.90*$income
        $attributes[1] -= [decimal]0.38*$income
        return [decimal]1.5
    }
    [decimal]$f = Minimum $attributes[0] ($income*[decimal]0.8)
    [decimal]$s = Minimum $attributes[1] ($income*[decimal]0.38)
    $attributes[0] -= $f
    $attributes[1] -= $s
    [decimal]$ft = [decimal]0.21*($income-$f)
    [decimal]$st = [decimal]0.03*($income-$s/[decimal]0.38)
    [decimal]$useF = Minimum $attributes[2] ($ft*[decimal]0.75)
    [decimal]$useS = Minimum $attributes[3] ($st*[decimal]0.60)
    $attributes[2] -= $useF
    $attributes[3] -= $useS
    $ft + $st - $useF - $useS + [decimal]1.5
}

function ValueState([int]$index, [decimal]$rate, [bool]$noNew, [bool]$hold, [int]$version) {
    $label = [string][char](65+$index)
    [decimal]$restrictedPv = 0
    if ($version -ge 2) { $restrictedPv = [decimal]55.4/(1+$rate*46/365) }
    if ($index -eq 8) {
        [decimal]$estate = $cash - 785 + 230 + 110 + 45
        if ($version -ge 2) { $estate += [decimal]55.4 }
        [decimal]$raw = ($estate - $debtFace - $leaseOpening - 160)*(PresentFactor $rate 2)/$shareCount
        return [pscustomobject]@{Id=$label;Raw=$raw;Value=[math]::Max([decimal]0,$raw);Rows=@();Estate=$estate}
    }
    $broad = $index % 2 -eq 0
    $ad = $index % 4 -ge 2
    $early = $index -ge 4
    [decimal]$fraction = $debtShare
    if ($noNew) { $fraction = 0 }
    [decimal]$available = $royaltyRoom
    $timeline = @(for ($p=0; $p -lt 10; $p++) {
        [decimal[]]$current = CalendarInputs $p $broad $ad $early
        [decimal[]]$earlier = $stubValues
        $start = [datetime]::new((2027+$p),1,1)
        [decimal]$left = [decimal]15/92
        if ($p -gt 0) {
            $earlier = CalendarInputs ($p-1) $broad $ad $early
            $left = [decimal]15/($start-$start.AddYears(-1)).Days
        }
        [decimal]$right = 1-[decimal]15/($start.AddYears(1)-$start).Days
        [decimal[]]$combined = $(for ($k=0; $k -lt $current.Count; $k++) { $earlier[$k]*$left + $current[$k]*$right })
        [decimal]$leftRp = [decimal]0.45
        [decimal]$rightRp = [decimal]0.45
        if ($p -eq 0) { $rightRp = [decimal]0.25 }
        if ($p -le 1) { $leftRp = [decimal]0.25 }
        [decimal]$payment = Minimum $available ((Minimum $earlier[4] 202.5)*$left*$leftRp + (Minimum $current[4] 202.5)*$right*$rightRp)
        $available -= $payment
        [pscustomobject]@{Lines=$combined;Assigned=$payment}
    })
    [decimal]$residualRunRate = $timeline[-1].Lines[4]*[decimal]0.45
    [decimal]$tailPV = 0
    [decimal]$assignedBook = 0
    foreach ($line in $timeline) { $assignedBook += $line.Assigned }
    for ($j=1; $j -le 35 -and $available -gt [decimal]0.0001; $j++) {
        $residualRunRate *= [decimal]0.92
        [decimal]$payment = Minimum $available $residualRunRate
        $available -= $payment
        $assignedBook += $payment
        $tailPV += $payment*(PresentFactor $rate (10+$j))
    }
    [decimal]$debt = $debtFace
    [decimal]$financeLease = $leaseOpening
    [decimal]$assetNet = [decimal]162.059 + ([decimal]22-[decimal]5.5+2)*$stubPast
    [decimal]$rightOfUse = 228.035
    [decimal]$opLease = 262.477
    [decimal]$nwc = $openingNwc
    [decimal]$equity = 100+$assetNet+$rightOfUse-$opLease+$nwc-$debt-$assignedBook-$financeLease
    [decimal[]]$attributes = @(1556.5,690.6,285.5,151.7)
    [decimal]$explicit = 0
    [decimal]$lastSales = 960.092
    $output = @(for ($p=1; $p -le 10; $p++) {
        $t = $timeline[$p-1]
        [decimal[]]$l = $t.Lines
        [decimal]$direct = $l[0]+$l[1]+$l[2]+$l[3]
        [decimal]$royalty = $l[4]+$l[5]+$l[6]+$l[7]+$l[8]+$l[11]
        [decimal]$revenue = $direct+$royalty+$l[9]+$l[10]
        [decimal]$dep = $l[16]
        [decimal]$plant = $l[17]
        [decimal]$research = $l[13]
        [decimal]$ebit = $revenue-$l[12]-$research-$l[14]-$l[15]-$dep
        if ($hold -and $p -gt 7) {
            $dep = $revenue*$ratioDa
            $plant = $revenue*$ratioPlant
            $ebit = $revenue*$ratioEbit
            $research = $revenue-$l[12]-$l[14]-$l[15]-$dep-$ebit
        }
        [decimal]$interest = $coupon*$debt+[decimal]0.07*$financeLease
        if ($p -le 2) {
            [decimal]$oldFrac = 1
            if ($p -eq 2) { $oldFrac = [decimal]([datetime]'2028-06-15'-[datetime]'2027-12-16').Days/366 }
            $interest -= 575*($coupon-[decimal]0.0175)*$oldFrac
        }
        if ($p -le 4) {
            [decimal]$oldFrac = 1
            if ($p -eq 4) { $oldFrac = 1-[decimal]15/365 }
            $interest -= 770*$coupon*$oldFrac
        }
        if ($p -eq 1) { $interest -= [decimal]8.6*($coupon-[decimal]0.042)*7/12 }
        [decimal]$tax = PayTax ($ebit-$interest) $attributes $p
        [decimal]$ni = $ebit-$interest-$tax
        [decimal]$ar = [decimal]0.125*$direct + [decimal]0.17*$royalty + [decimal]0.10*$l[10]
        [decimal]$inventory = [decimal]0.65*$l[12]
        [decimal]$over = $research+$l[14]
        [decimal]$other = 140+[decimal]0.10*$direct+[decimal]0.15*$over
        [decimal]$accrue = 36+[decimal]0.45*$l[12]+[decimal]0.10*$over+[decimal]0.07*$direct
        [decimal]$def = $plan.Deferred[$p-1]
        [decimal]$newNwc = $ar+$inventory+$other-$accrue-$def
        if ($hold -and $p -gt 7) {
            $other += $ratioNwc*$revenue-$newNwc
            $newNwc = $ratioNwc*$revenue
        }
        if ($p -eq 7) {
            $ratioDa=$dep/$revenue; $ratioPlant=$plant/$revenue
            $ratioEbit=$ebit/$revenue; $ratioNwc=$newNwc/$revenue
        }
        [decimal]$wc = $newNwc-$nwc
        [decimal]$netInvestment = $plant-$dep+$l[18]+$wc
        [decimal]$leasePayment = Minimum $financeLease $leaseYear
        [decimal]$borrow = $fraction*$netInvestment-$leasePayment-$t.Assigned
        [decimal]$flow = $ni+$dep-$plant-$wc-$l[18]+$borrow
        [decimal]$pv = $flow*(PresentFactor $rate $p)
        $explicit += $pv
        $debt += $fraction*$netInvestment
        $assignedBook -= $t.Assigned
        $financeLease -= $leasePayment
        $equity += $ni-$flow
        $assetNet += $plant-$dep+$l[18]
        if ($p -le 7) { $rightOfUse -= 5; $opLease -= 5 }
        [decimal]$assets = 100+$assetNet+$rightOfUse+$ar+$inventory+$other
        [decimal]$liab = $accrue+$def+$opLease+$debt+$assignedBook+$financeLease
        if ([math]::Abs($assets-$liab-$equity) -gt [decimal]0.000000001) { throw "Balance $label $p" }
        [pscustomobject]@{Id=$label;P=$p;Sales=$revenue;Growth=$revenue/$lastSales-1;Cogs=$l[12];Research=$research;Sga=$l[14];Sbc=$l[15];Ebit=$ebit;Margin=$ebit/$revenue;Interest=$interest;Tax=$tax;Ni=$ni;Da=$dep;Capex=$plant;WC=$wc;Licenses=$l[18];NetBorrow=$borrow;Fcfe=$flow;PV=$pv;Assets=$assets;Liab=$liab;Equity=$equity;Debt=$debt}
        $nwc=$newNwc; $lastSales=$revenue
    })
    [decimal]$terminalEbit = $output[-1].Ebit*(1+$growth)
    [decimal]$nopat = $terminalEbit*(1-$taxRate)
    [decimal]$investment = $growth/$rate*$nopat
    [decimal]$borrowTerminal = $fraction*$investment
    [decimal]$netTerminal = ($terminalEbit-$debt*$coupon)*(1-$taxRate)
    [decimal]$terminalFCFE = $netTerminal-$investment+$borrowTerminal
    [decimal]$disc10 = PresentFactor $rate 10
    [decimal]$tv = $terminalFCFE/($rate-$growth)
    [decimal]$interestAdjustment = 0
    [decimal]$balancedDebt = $borrowTerminal/$growth
    if ($version -ge 1) {
        # Difference between geometric implied interest and the actual financed-debt roll.
        $interestAdjustment = -$coupon*(1-$taxRate)*($balancedDebt-$debt)*(1/($rate-$growth)-1/$rate)*$disc10
    }
    [decimal]$finiteTax = 0
    [decimal]$growingOperating = $terminalEbit
    [decimal]$growingInterest = $debt*$coupon
    [decimal]$nextDebt = $debt
    [decimal]$nextBorrow = $borrowTerminal
    for ($j=1; $j -le 30; $j++) {
        [decimal]$income = $growingOperating-$growingInterest
        if ($version -ge 1) { $income = $growingOperating-$coupon*$nextDebt }
        [decimal]$saving = $income*$taxRate+[decimal]1.5-(PayTax $income $attributes (10+$j))
        if ($saving -le [decimal]0.001) { break }
        $finiteTax += $saving*(PresentFactor $rate (10+$j))
        $nextDebt += $nextBorrow
        $nextBorrow *= 1+$growth
        $growingOperating *= 1+$growth
        $growingInterest *= 1+$growth
    }
    [decimal]$leaseTail = 0
    for ($j=1; $financeLease -gt [decimal]0.0001; $j++) {
        [decimal]$principal = Minimum $financeLease $leaseYear
        $leaseTail += ($principal+$financeLease*[decimal]0.07*(1-$taxRate))*(PresentFactor $rate (10+$j))
        $financeLease -= $principal
    }
    [decimal]$raw = ($explicit+$tv*$disc10+$finiteTax-$tailPV-$leaseTail+$excessAssets+$restrictedPv+$interestAdjustment)/$shareCount
    if ([math]::Abs($output[4].Sales/[decimal]$research5[$index]-1) -gt [decimal]0.25 -or [math]::Abs($output[-1].Sales/[decimal]$research10[$index]-1) -gt [decimal]0.25) { throw "Size $label" }
    [pscustomobject]@{Id=$label;Raw=$raw;Value=[math]::Max([decimal]0,$raw);Rows=$output;Explicit=$explicit;Nopat=$nopat;TerminalNI=$netTerminal;Investment=$investment;NewDebt=$borrowTerminal;TerminalFCFE=$terminalFCFE;TV=$tv;TVPV=$tv*$disc10;InterestAdjustment=$interestAdjustment;TaxPV=$finiteTax;TailPV=$tailPV+$leaseTail;RestrictedPV=$restrictedPv}
}

$priorValues = @(Import-Csv (Join-Path $PSScriptRoot '02-model-values-final.csv'))
$original = @(0..8 | ForEach-Object { ValueState $_ $required $false $false 0 })
$debtFixed = @(0..8 | ForEach-Object { ValueState $_ $required $false $false 1 })
$fixed = @(0..8 | ForEach-Object { ValueState $_ $required $false $false 2 })
$down = @(0..8 | ForEach-Object { ValueState $_ ($required-[decimal]0.01) $false $false 2 })
$up = @(0..8 | ForEach-Object { ValueState $_ ($required+[decimal]0.01) $false $false 2 })
$none = @(0..8 | ForEach-Object { ValueState $_ $required $true $false 2 })
$holdRatios = @(0..8 | ForEach-Object { ValueState $_ $required $false $true 2 })

[decimal]$probSum=0; [decimal]$exact0=0; [decimal]$exact1=0; [decimal]$exact2=0; [decimal]$printed=0
$results = @(for ($i=0; $i -lt 9; $i++) {
    $p = $probabilities[$i]
    $probSum += $p
    [decimal]$v0 = $original[$i].Value
    [decimal]$v1 = $debtFixed[$i].Value
    [decimal]$v2 = $fixed[$i].Value
    if ([math]::Abs($v0-[decimal]$priorValues[$i].Value) -gt [decimal]0.000000001) { throw "Original value fails $i : $v0" }
    $exact0 += $v0*$p; $exact1 += $v1*$p; $exact2 += $v2*$p
    $printed += [math]::Round($v2,2)*$p
    [pscustomobject]@{Id=$fixed[$i].Id;Name=$stateNames[$i];Probability=$p;Original=$v0;AfterDebt=$v1;Corrected=$v2;Raw=$fixed[$i].Raw;Down=$down[$i].Value;Up=$up[$i].Value;NoBorrow=$none[$i].Value;HoldRatios=$holdRatios[$i].Value}
})
if ([math]::Abs($probSum-1) -gt [decimal]0.000000001 -or [math]::Round($exact2,2) -ne [math]::Round($printed,2)) { throw 'Outcome table validation' }
$summary = @(for ($p=0; $p -lt 2; $p++) {
    [decimal]$sales=0; [decimal]$ni=0
    for ($i=0; $i -lt 8; $i++) {
        $sales += $fixed[$i].Rows[$p].Sales*$probabilities[$i]
        $ni += $fixed[$i].Rows[$p].Ni*$probabilities[$i]
    }
    [pscustomobject]@{Period=$p+1;WeightedSales=$sales;WeightedNI=$ni;WeightedEPS=$ni/$shareCount;ASales=$fixed[0].Rows[$p].Sales;ANI=$fixed[0].Rows[$p].Ni;AEPS=$fixed[0].Rows[$p].Ni/$shareCount}
})
if ($Export) {
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-results.csv') -NoTypeInformation
    $fixed[0..7] | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminals.csv') -NoTypeInformation
    $original[0..7] | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-original-terminal-check.csv') -NoTypeInformation
    $fixed | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '03-refute-rebuilt-annual.csv') -NoTypeInformation
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-basis.csv') -NoTypeInformation
}
'Shares {0:N6}, cash {1:N6}, old excess {2:N6}, L {3:P6}, r {4:P2}' -f $shareCount,$cash,$excessAssets,$debtShare,$required
'Before {0:N6}, after debt {1:N6}, final {2:N6}, from printed {3:N6}; F1 {4:+0.000000;-0.000000}; F2 {5:+0.000000;-0.000000}' -f $exact0,$exact1,$exact2,$printed,($exact1-$exact0),($exact2-$exact1)
$results | Format-Table Id, @{n='Original';e={'{0:F2}'-f $_.Original}}, @{n='AfterDebt';e={'{0:F2}'-f $_.AfterDebt}}, @{n='Corrected';e={'{0:F2}'-f $_.Corrected}}, @{n='Raw';e={'{0:F2}'-f $_.Raw}}, @{n='Down';e={'{0:F2}'-f $_.Down}}, @{n='Up';e={'{0:F2}'-f $_.Up}}, @{n='NoBorrow';e={'{0:F2}'-f $_.NoBorrow}}, @{n='Hold';e={'{0:F2}'-f $_.HoldRatios}}
$summary | Format-Table
