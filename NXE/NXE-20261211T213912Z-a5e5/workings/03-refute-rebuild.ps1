param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Inputs in USD millions, millions of pounds, or millions of shares unless described.
$date = [datetime]'2026-12-11'
$fx = [decimal]1.4371
$rate = [decimal]0.0493 + [decimal]0.0462
$shares = [decimal]734.504012
$g = [decimal]0
$baseCash = [decimal]60
$sepCurrent = ([decimal]5.926 + [decimal]9.856 - [decimal]67.308) / $fx
$sepPpe = ([decimal]979.026 - [decimal]3.312) / $fx
$sepExploration = [decimal]161.796 / $fx
$restrictedStart = [decimal]5.266 / $fx
$provisionStart = [decimal]5.455 / $fx
$sepInvested = $sepCurrent + $baseCash + $sepPpe + $sepExploration + $restrictedStart - $provisionStart
$debtRatio = [decimal]320 / $sepInvested
$loan = [decimal]250
$noteRate = [decimal]0.09
$refinanceRate = [decimal]0.085
$maturity = [datetime]'2029-05-29'
$calendarFraction = [decimal](($maturity - $date.AddYears(2)).Days) / [decimal](($date.AddYears(3) - $date.AddYears(2)).Days)
$quarterCapex = ([decimal]104.908 + [decimal]4.909) / $fx
$quarterExploration = [decimal]11.280 / $fx
$quarterOverhead = ([decimal]3.004 + [decimal]10.533 + [decimal]3.640) / $fx
$quarterSbc = [decimal]30.128 / $fx
$closedFraction = [decimal]72 / 92
$futureFraction = [decimal]20 / 92
$management2027CadCapex = [decimal]600
$peakFirstBuild = $quarterCapex * $futureFraction + $management2027CadCapex / $fx * ([decimal]345 / 365)
$peakSecondBuild = [decimal]405
$peakThirdBuild = [decimal]405
$peakFourthBuild = [decimal]1550 - $peakFirstBuild - $peakSecondBuild - $peakThirdBuild
$realignedBuild = @($peakFirstBuild,$peakSecondBuild,$peakThirdBuild,$peakFourthBuild)
$blockBuild = @($peakFirstBuild,([decimal]790-$peakFirstBuild),[decimal]80)
$capexSoFar = $quarterCapex * $closedFraction
$cash = ([decimal]567.172 + [decimal]254.398) / $fx
$cash -= ($quarterCapex + $quarterExploration + [decimal]30.474 / $fx) * $closedFraction + [decimal]8
$cash += ([decimal]1.166667 + [decimal]0.708063) * [decimal]6.24 / $fx
$conversionCashCorrection = [decimal]0.5
$inventory = [decimal]2.702411 * [decimal]80 * [decimal]0.95
$iso = [decimal]229.721 / $fx
$excess = $cash - $baseCash + $inventory + $iso
$projectPpe = $sepPpe + $capexSoFar
$projectExploration = $sepExploration + $quarterExploration * $closedFraction
$openingWc = $baseCash + $sepCurrent
$openingEquity = $projectPpe + $projectExploration + $openingWc + $restrictedStart - $provisionStart - $loan

$arrow = @(0,0,0,4,24,29,29,29,29,16,17,18,15,16,7.6)
$arrowFeed = @(0,0,0,55,335,432,455,455,455,455,455,455,455,417,263)
$build = @(430,505,435,180)
$exploration = @(31,27,22,22,15,15,12,8,8,6,6,6,5,4,2)
$oreAddition = @(0,0,0,0,0,0,0,0,0,9,8,7,8,8,9,8,8,6)
$feedAddition = @(0,0,0,0,0,0,0,0,0,105,95,90,100,100,112,104,104,90)
$realPrice = @(75,75,75,73,75,78,67,78,63,70,73,75,76,75,72,77,65,70,74,75)
$remedial = @{3=50;4=125;5=100;6=50}
$pauseCost = @{2=12;3=13;4=14}
$extraBuild = @{7=45;8=[decimal]101.25;9=[decimal]78.75}
$caseData = [ordered]@{
    A=@{Name='Arrow Mine Plan'; P=[decimal]0.55; Output=$arrow; Feed=$arrowFeed; Build=$build; Explore=$exploration; Closure=@{16=24;17=19;18=13;19=4}; Stop=19; PriceYears=20; Anchor=6; Cost=1; Recovery=[decimal]0.975}
    B=@{Name='PCE Integration'; P=[decimal]0.10; Output=$arrow; Feed=$arrowFeed; Build=$build; Explore=$exploration; Closure=@{18=15;19=25;20=32}; Stop=20; PriceYears=20; Anchor=6; Cost=1; Recovery=[decimal]0.975}
    C=@{Name='Cost Advantage Lost'; P=[decimal]0.15; Output=@(0,0,0,0,8,15,20,21,19,14,15,16,14,15,12,10,7); Feed=@(0,0,0,0,185,340,415,435,435,420,425,430,425,400,345,310,260); Build=$build; Explore=$exploration; Closure=@{18=31;19=32;20=25}; Stop=20; PriceYears=20; Anchor=11; Cost=[decimal]1.38; Recovery=[decimal]0.91}
    D=@{Name='Funding Pause'; P=[decimal]0.10; Output=@(0,0,0,0,0,0,0,0,8,24,29,29,29,29,16,17,18,15,16); Feed=@(0,0,0,0,0,0,0,0,115,335,432,455,455,455,455,455,455,455,417); Build=@(300,0,0,0,210,420,480,370,90); Explore=@(21,8,7,9,15,17,18,18,15,15,12,10,8,8,6,6,5,4,3); Closure=@{18=11;19=15;20=55}; Stop=20; PriceYears=20; Anchor=11; Cost=[decimal]1.08; Recovery=[decimal]0.975}
    E=@{Name='Operating Licence Block'; P=[decimal]0.05; Output=@(); Feed=@(); Build=@(430,360,80); Explore=@(28,23,10,6,5,3); Closure=@{4=30;5=55;6=40;7=20}; Stop=8; PriceYears=10; Anchor=0; Cost=1; Recovery=0}
    F=@{Name='Creditor Restructuring'; P=[decimal]0.05}
}
$profitTier = [decimal]28.732 / [decimal]2.20462262185 / $fx
$original = @{A=[decimal]4.305726;B=[decimal]5.495318;C=[decimal]1.776643;D=[decimal]2.782727;E=0;F=0}

function Min-Amount([decimal]$a, [decimal]$b) { [math]::Min($a, $b) }
function Max-Amount([decimal]$a, [decimal]$b) { [math]::Max($a, $b) }
function Get-Factor([decimal]$annual, [int]$years) {
    $result = [decimal]1
    for ($i=0; $i -lt $years; $i++) { $result *= 1 + $annual }
    $result
}
if (([decimal]121 / (Get-Factor ([decimal]0.1) 2)) -ne 100) { throw 'Known two-year PV check failed.' }

function Invoke-Case([string]$id, [decimal]$annualRate, [int]$revision, [switch]$NoBorrow, [switch]$HoldFade) {
    $path = $caseData[$id]
    if ($id -eq 'F') {
        $estate = [decimal]90 + $inventory * [decimal]0.87 + $iso * [decimal]0.68 + 75
        $claims = $loan + 160 + 100
        $equityPv = ($estate - $claims) / (Get-Factor $annualRate 3)
        return [pscustomobject]@{ Id=$id; Name=$path.Name; P=$path.P; Raw=$equityPv; Value=(Max-Amount 0 ($equityPv / $shares)); Pv=$equityPv; Tv=0; Estate=$estate; Claims=$claims; Schedule=@() }
    }

    $produced = [decimal[]]::new($path.PriceYears + 1)
    $originalOre = [decimal[]]::new($path.PriceYears + 1)
    $addOre = [decimal[]]::new($path.PriceYears + 1)
    $throughput = [decimal[]]::new($path.PriceYears + 1)
    $remainingOre = [decimal[]]::new($path.PriceYears + 2)
    $remainingAdd = [decimal[]]::new($path.PriceYears + 2)
    $last = 0
    for ($year=$path.PriceYears; $year -ge 1; $year--) {
        $i = $year - 1
        $throughput[$year] = [decimal]$path.Feed[$i]
        $baseOutput = [decimal]$path.Output[$i]
        $increment = [decimal]0
        if ($id -eq 'B') {
            $throughput[$year] += [decimal]$feedAddition[$i]
            $increment = [decimal]$oreAddition[$i]
        }
        $planned = $baseOutput + $increment
        if ($throughput[$year] -gt 0) {
            if ($last -eq 0) { $last = $year }
            $produced[$year] = $planned
            if ($revision -lt 1) {
                $tonnesToPounds = [decimal]2204.62262185
                $headGrade = $planned * 1000 / ($throughput[$year] * $tonnesToPounds * $path.Recovery)
                $produced[$year] = $throughput[$year] * $headGrade * $tonnesToPounds * $path.Recovery / 1000
            }
            $originalOre[$year] = $produced[$year]
            if ($id -eq 'B') {
                $originalOre[$year] = $baseOutput * $path.Recovery / $path.Recovery
                $addOre[$year] = Max-Amount 0 ($produced[$year] - $originalOre[$year])
            }
        }
        $remainingOre[$year] = $remainingOre[$year+1] + $originalOre[$year]
        $remainingAdd[$year] = $remainingAdd[$year+1] + $addOre[$year]
    }
    $oreHeld = [decimal]0
    $oreCost = [decimal]0
    $ppe = $projectPpe
    $pceNetBook = [decimal]0
    $exploreNetBook = $projectExploration
    $nwc = $openingWc
    $restricted = $restrictedStart
    $provision = $provisionStart
    $principal = $loan
    $couponPrincipal = $loan
    $equity = $openingEquity
    $lossPool = [decimal]470
    $royaltyPool = [decimal]480
    $ccaPool = [decimal]625 + $capexSoFar * [decimal]0.8
    $credit = [decimal]0.427 / $fx
    $firstDelivery = 0
    $commercial = 0
    $discount = [decimal]1
    $deflator = [decimal]1
    $pv = [decimal]0
    $fade = $null

    $rows = for ($year=1; $year -le $path.PriceYears; $year++) {
        $i = $year - 1
        $discount *= 1 + $annualRate
        $deflator *= [decimal]1.02
        $output = $produced[$year]
        $feed = $throughput[$year]
        $delivered = $output
        $price = [decimal]$realPrice[$i]
        switch ($year) {
            7 { $delivered *= [decimal]0.90 }
            8 { $delivered *= [decimal]0.70; $price *= [decimal]0.71 }
            9 { if ($id -ne 'D') { $delivered *= [decimal]0.95 } }
            16 { if ($id -eq 'D') { $delivered *= [decimal]0.82; $price *= [decimal]0.77 } }
        }
        if ($year -ge 11 -and $output -gt 0) {
            $delivered += Min-Amount $oreHeld (Min-Amount 3 (Max-Amount 0 (30 - $output)))
        }
        if ($year -eq $last) { $delivered = $output + $oreHeld }
        $priorPounds = $oreHeld
        $oreHeld += $output - $delivered
        if ($firstDelivery -eq 0 -and $delivered -gt 0) { $firstDelivery = $year }
        if ($commercial -eq 0 -and $delivered -ge 8) { $commercial = $year }
        $bookOne = [decimal]0
        $bookTwo = [decimal]0
        $firstBookStart = $firstDelivery
        if ($revision -ge 6) { $firstBookStart = $commercial }
        if ($firstBookStart -gt 0 -and $year -lt $firstBookStart + 5) { $bookOne = Min-Amount 1 $delivered }
        if ($commercial -gt 0 -and $year -lt $commercial + 5) { $bookTwo = Min-Amount 1 ($delivered - $bookOne) }
        $revenue = ($delivered * $price - $bookOne - $bookTwo * [decimal]0.50) * $deflator

        $firstBuild = [decimal]$path.Build[$i]
        if ($revision -ge 7) {
            if ($id -in @('A','B','C')) { $firstBuild = [decimal]$realignedBuild[$i] }
            if ($id -eq 'E') { $firstBuild = [decimal]$blockBuild[$i] }
        }
        $development = $firstBuild
        if ($year -eq 1) { $development = $quarterCapex * $futureFraction + ($firstBuild - $quarterCapex * $futureFraction) }
        $pceDevelopment = [decimal]0
        if ($id -eq 'B') { $pceDevelopment = [decimal]$extraBuild[$year]; $development += $pceDevelopment }
        if ($id -eq 'C') { $development += [decimal]$remedial[$year] }
        $freight = [decimal]0.80 * $delivered * $deflator
        $site = [decimal]0
        $sustain = [decimal]0
        if ($feed -gt 0) {
            $load = Min-Amount 1 ([decimal]0.50 + $feed / 700)
            $site = (108 * $load + [decimal]0.180 * $feed) * $path.Cost * [decimal]1.14 * $deflator + $freight
            $sustain = 50 * ([decimal]0.45 + [decimal]0.55 * $feed / 455) * $deflator
        }
        $capex = $development + $sustain
        $pceSustain = [decimal]0
        if ($addOre[$year] -gt 0) { $pceSustain = $sustain * [decimal]$feedAddition[$i] / $feed }
        $regional = [decimal]$path.Explore[$i] * $deflator
        if ($year -eq 1) { $regional += $quarterExploration * $futureFraction * (1 - $deflator) }
        $closure = [decimal]$path.Closure[$year] * $deflator
        $salvage = [decimal]0
        if ($id -eq 'E' -and $year -eq 6) { $salvage = 40 }
        if ($id -ne 'E' -and $year -eq $path.Stop) { $salvage = 10 }

        $officeLoad = [decimal]1
        if ($id -eq 'D' -and $pauseCost.ContainsKey($year)) { $officeLoad = [decimal]0.75; $site = [decimal]$pauseCost[$year] * $deflator }
        if (($id -eq 'E' -and $year -ge 4) -or ($last -gt 0 -and $year -gt $last)) { $officeLoad = [decimal]0.30 }
        if ($year -ge $path.Stop) { $officeLoad = 0 }
        $overhead = 40 * $officeLoad * $deflator
        $sbc = 24 * $officeLoad * $deflator
        if ($year -eq 1) {
            $overhead += $quarterOverhead * $futureFraction * (1 - $deflator)
            $sbc += $quarterSbc * $futureFraction * (1 - $deflator)
        }
        $dep = Min-Amount ($ppe - $pceNetBook + $capex - $pceDevelopment - $pceSustain) ([decimal]1.25 * $officeLoad)
        if ($originalOre[$year] -gt 0) {
            $available = $ppe - $pceNetBook + $sustain - $pceSustain - $dep
            if ($revision -ge 4) { $available += $firstBuild }
            $dep += (Max-Amount 0 $available) * $originalOre[$year] / $remainingOre[$year]
        }
        $pceDep = [decimal]0
        if ($addOre[$year] -gt [decimal]0.000001) { $pceDep = ($pceNetBook + $pceSustain) * $addOre[$year] / $remainingAdd[$year] }
        $dep += $pceDep

        $realSiteCash = $site
        $openingOreCost = $oreCost
        $oreCost = $oreHeld * 12 * $deflator
        if ($revision -ge 3) {
            $oreCost = $openingOreCost
            if ($oreHeld -lt $priorPounds) { $oreCost = $openingOreCost * $oreHeld / $priorPounds }
            if ($oreHeld -gt $priorPounds) { $oreCost += ($oreHeld - $priorPounds) * 12 * $deflator }
        }
        $site += $openingOreCost - $oreCost
        $salesRoyalty = [decimal]0.0725 * (Max-Amount 0 ($revenue - $freight))
        $ebit = $revenue - $site - $salesRoyalty - $overhead - $sbc - $dep
        $minCash = $baseCash
        $trade = -[decimal]0.06 * $development
        $receivables = [decimal]0
        if ($development -gt 0) { $receivables = 6 }
        if ($revenue -gt 0) { $trade = $revenue * [decimal]0.055; $receivables = $revenue * [decimal]0.09 }
        if ($year -ge $path.Stop) { $minCash = 0; $trade = 0; $receivables = 0; $oreCost = 0 }
        $endWc = $minCash + $trade + $oreCost

        if ($year -eq $path.Anchor -and $revenue -gt 0) {
            $fade = @($ebit / $revenue; $sustain / $revenue; $dep / $revenue; ($endWc - $minCash) / $revenue)
        }
        if ($HoldFade -and $year -gt $path.Anchor -and $revenue -gt 0 -and $null -ne $fade) {
            $ebit = $fade[0] * $revenue
            $sustain = $fade[1] * $revenue
            $capex = $development + $sustain
            $dep = Min-Amount ($ppe + $capex) ($fade[2] * $revenue)
            $pceSustain = Min-Amount $sustain $pceSustain
            $pceDep = Min-Amount $dep $pceDep
            $site = $revenue - $salesRoyalty - $overhead - $sbc - $dep - $ebit
            $endWc = $minCash + $fade[3] * $revenue
            $realSiteCash = $site
        }
        $changeWc = $endWc - $nwc

        $royaltyBase = $revenue - $realSiteCash - $capex - $regional - $closure
        $royalty = [decimal]0
        if ($royaltyBase -le 0) { $royaltyPool -= $royaltyBase }
        else {
            $deduction = Min-Amount $royaltyPool $royaltyBase
            $royaltyPool -= $deduction
            $afterShield = $royaltyBase - $deduction
            $tierOne = Min-Amount $afterShield ($profitTier * $deflator * $delivered)
            $royalty = [decimal]0.10 * $tierOne + [decimal]0.15 * ($afterShield - $tierOne)
        }
        $oldWeight = [decimal]0.5
        if ($revision -ge 2) { $oldWeight = $calendarFraction }
        $coupon = $noteRate
        if ($year -eq 3) { $coupon = $noteRate * $oldWeight + $refinanceRate * (1 - $oldWeight) }
        $interest = $couponPrincipal * $coupon + ($principal - $couponPrincipal) * $refinanceRate
        if ($year -ge 3) { $couponPrincipal = 0 }
        $ccaPool += $capex * [decimal]0.80
        $taxable = $ebit + $dep + $sbc - $interest - $royalty
        if ($firstDelivery -gt 0 -and $taxable -gt 0) {
            $deduction = Min-Amount $taxable ($ccaPool / 4)
            $ccaPool -= $deduction
            $taxable -= $deduction
        }
        if ($year -eq 5 -or ($year -gt 5 -and $firstDelivery -eq 0)) { $lossPool = Max-Amount 0 ($lossPool - 10) }
        $tax = [decimal]0
        if ($taxable -le 0) { $lossPool -= $taxable }
        else {
            $deduction = Min-Amount $lossPool $taxable
            $lossPool -= $deduction
            $tax = [decimal]0.27 * ($taxable - $deduction)
            if ($year -le 6) {
                $creditUsed = Min-Amount $credit $tax
                $credit -= $creditUsed
                $tax -= $creditUsed
            }
        }
        $normalized = $ebit - $interest - $royalty - $tax
        $restrictedChange = [decimal]0
        if ($year -eq 3) { $restrictedChange = -$restricted; $restricted = 0 }
        $release = [decimal]0
        if ($closure -gt 0 -and $provision -gt 0) { $release = $provision; $provision = 0 }
        $other = $regional + $closure - $salvage + $restrictedChange
        $investment = $capex - $dep + $changeWc + $other
        $newDebt = $debtRatio * $investment
        if ($NoBorrow -or ($id -eq 'D' -and $pauseCost.ContainsKey($year)) -or ($id -eq 'E' -and $year -ge 4)) {
            $newDebt = Min-Amount 0 $newDebt
        }
        $newDebt = Max-Amount (-$principal) $newDebt
        if ($year -ge $path.Stop -or ($id -eq 'E' -and $year -eq 6)) { $newDebt = -$principal }
        $principal += $newDebt
        $couponPrincipal = Min-Amount $couponPrincipal $principal
        $ocf = $normalized - $investment + $newDebt
        $present = $ocf / $discount
        $pv += $present

        $ppe += $capex - $dep
        $pceNetBook = Min-Amount $ppe (Max-Amount 0 ($pceNetBook + $pceDevelopment + $pceSustain - $pceDep))
        $exploreNetBook += $regional
        $impairment = [decimal]0
        if ($year -eq $path.Stop -or ($id -eq 'E' -and $year -ge 4)) {
            $impairment = $ppe + $exploreNetBook
            $ppe = 0
            $pceNetBook = 0
            $exploreNetBook = 0
        }
        $operatingCurrent = Max-Amount ($minCash + $receivables + $oreCost) $endWc
        $assets = $ppe + $exploreNetBook + $restricted + $operatingCurrent
        $liabilities = $operatingCurrent - $endWc + $provision
        $equity += $normalized - $impairment - $closure + $salvage + $release - $ocf
        if ([math]::Abs($assets - $liabilities - $principal - $equity) -gt [decimal]0.0000001) {
            throw "Unbalanced $id at $year, revision $revision."
        }
        $nwc = $endWc
        $margin = $null
        if ($revenue -gt 0) { $margin = $ebit / $revenue }
        [pscustomobject]@{
            Period=$year; End=$date.AddYears($year).ToString('yyyy-MM-dd'); Produced=$output; Delivered=$delivered; FedKt=$feed
            Revenue=$revenue; RealRevenue=$revenue/$deflator; Site=$site; SalesRoyalty=$salesRoyalty; Overhead=$overhead; SBC=$sbc
            Dep=$dep; EBIT=$ebit; Margin=$margin; Interest=$interest; ProfitRoyalty=$royalty; Tax=$tax; NI=$normalized
            Capex=$capex; DeltaWC=$changeWc; Other=$other; DeltaDebt=$newDebt; OCF=$ocf; PV=$present
            Assets=$assets; Liabilities=$liabilities; Debt=$principal; Equity=$equity; Inventory=$oreCost; Contract2=$bookTwo
        }
    }
    $terminalNopat = [decimal]0
    $terminalNi = [decimal]0
    $terminalReinvestment = $g / $annualRate * $terminalNopat
    $terminalOwner = $terminalNi - $terminalReinvestment + $debtRatio * $terminalReinvestment
    $terminalPv = $terminalOwner / ($annualRate - $g) / $discount
    $caseExcess = $excess
    if ($revision -ge 5) { $caseExcess += $conversionCashCorrection }
    $total = $pv + $terminalPv + $caseExcess
    [pscustomobject]@{ Id=$id; Name=$path.Name; P=$path.P; Raw=$total; Value=(Max-Amount 0 ($total / $shares)); Pv=$pv; Tv=$terminalPv; Schedule=$rows }
}
function Get-Weighted($outcomes) {
    $total = [decimal]0
    foreach ($outcome in $outcomes) { $total += $outcome.P * $outcome.Value }
    $total
}

'Basis | r {0:F4} | L {1:F8} | Sep IC {2:F6} | cash {3:F6} | excess {4:F6} | opening equity {5:F6} | old note fraction {6:F9}' -f $rate,$debtRatio,$sepInvested,$cash,$excess,$openingEquity,$calendarFraction
$all = @{}
for ($rev=0; $rev -le 7; $rev++) {
    $all[$rev] = @(foreach ($id in $caseData.Keys) { Invoke-Case $id $rate $rev })
}
$final = $all[7]
$weights = [decimal]0
$printedWeighted = [decimal]0
$jsonRows = foreach ($outcome in $final) {
    $weights += $outcome.P
    $printed = [math]::Round([decimal]$outcome.Value,2)
    $printedWeighted += $outcome.P * $printed
    [ordered]@{name=$outcome.Name; probability=$outcome.P; fair_value=$printed}
}
if ([math]::Abs($weights - 1) -gt [decimal]0.000000001) { throw 'Probabilities fail.' }
for ($rev=0; $rev -le 7; $rev++) {
    'Revision {0} | W {1:F9} | {2}' -f $rev,(Get-Weighted $all[$rev]),(($all[$rev] | ForEach-Object { '{0} {1:F9} ({2:F6})' -f $_.Id,$_.Value,$_.Raw }) -join ' | ')
}
'Printed-weight result {0:F5} -> {1:F2}' -f $printedWeighted,$printedWeighted
'Realigned capex {0:F6}/{1:F6}/{2:F6}/{3:F6}; operating block P1/P2 {0:F6}/{4:F6}' -f $peakFirstBuild,$peakSecondBuild,$peakThirdBuild,$peakFourthBuild,$blockBuild[1]
foreach ($outcome in $final) {
    $old = $all[0] | Where-Object Id -eq $outcome.Id
    if ([math]::Abs($old.Value - $original[$outcome.Id]) -gt [decimal]0.000001) { throw "Original value mismatch for $($outcome.Id)." }
    $down = Invoke-Case $outcome.Id ($rate-[decimal]0.01) 7
    $up = Invoke-Case $outcome.Id ($rate+[decimal]0.01) 7
    $zero = Invoke-Case $outcome.Id $rate 7 -NoBorrow
    $unchanged = Invoke-Case $outcome.Id $rate 7 -HoldFade
    'Sensitivity {0} | {1:F6} | {2:F6} | {3:F6} | {4:F6}' -f $outcome.Id,$down.Value,$up.Value,$zero.Value,$unchanged.Value
    if ($outcome.Schedule.Count -gt 0) {
        'Case {0} | PV {1:F6} | TV {2:F6} | P1/P2 NI {3:F6}/{4:F6} | P5/P10 real {5:F6}/{6:F6}' -f $outcome.Id,$outcome.Pv,$outcome.Tv,$outcome.Schedule[0].NI,$outcome.Schedule[1].NI,$outcome.Schedule[4].RealRevenue,$outcome.Schedule[9].RealRevenue
        if ($Export) { $outcome.Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-case-$($outcome.Id.ToLowerInvariant()).csv") }
    } else {
        'Estate {0:F6} | claims {1:F6}' -f $outcome.Estate,$outcome.Claims
    }
}
foreach ($p in 1,2) {
    $ni = [decimal]0
    foreach ($outcome in $final) {
        if ($outcome.Schedule.Count -ge $p) { $ni += $outcome.P * $outcome.Schedule[$p-1].NI }
    }
    'P{0} weighted cash-normalized NI, ex estate realization {1:F6} EPS {2:F6}' -f $p,$ni,($ni/$shares)
}
$jsonLines = foreach ($row in $jsonRows) {
    $name = ConvertTo-Json -InputObject $row.name -Compress
    $fields = [string]::Format([cultureinfo]::InvariantCulture, '"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}', $name, $row.probability, $row.fair_value)
    '  {' + $fields + '}'
}
$newline = [Environment]::NewLine
$json = '[' + $newline + ($jsonLines -join (',' + $newline)) + $newline + ']'
$checked = ConvertFrom-Json -InputObject $json
if ($checked.Count -ne $final.Count) { throw 'JSON row count mismatch.' }
for ($index=0; $index -lt $checked.Count; $index++) {
    $current = $checked[$index]
    $expected = $jsonRows[$index]
    if (@($current.PSObject.Properties).Count -ne 3 -or $current.name -cne $expected.name -or
        [decimal]$current.probability -ne $expected.probability -or [decimal]$current.fair_value -ne $expected.fair_value) {
        throw "JSON row $index differs from the final table."
    }
}
$json
