param([switch]$Save,[switch]$NormalizeFinalNote,[switch]$IncludeFacilityFees)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Total($Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += [decimal]$value }
    $total
}
function RunCase($case,[decimal]$rate,[bool]$zeroDraw,[bool]$freeze) {
    $income = [decimal]0
    $capital = $open.PPE
    $taxAsset = [decimal]108
    $common = $open.Equity
    $wcLast = $open.WC
    $growthBase = $open.Sales
    $draw = [decimal]0
    $retired = [decimal]0
    $factor = [decimal]1
    $pvTotal = [decimal]0
    $area = [decimal]5.52
    $trafficIndex = [decimal]1
    $storePriceIndex = [decimal]1
    $directOrderIndex = [decimal]1
    $directBasketIndex = [decimal]1
    $shipIndex = [decimal]1
    $partners = [decimal]623
    $sellThrough = [decimal]1
    $intlPrice = [decimal]1
    $intlRoyalty = [decimal]1
    $ultaDoors = [decimal]600
    $amazonIndex = [decimal]1
    $marketPrice = [decimal]1
    $wageIndex = [decimal]1
    $rentIndex = [decimal]1
    $overhead = [decimal]1
    $lastFourth = $openingQuarter
    $lastHolidayCosts = [decimal[]]@($q4Rates | ForEach-Object { $_ * $quarterSales })
    $lastHolidayCapex = [decimal]60
    $lastHolidayDA = [decimal]59
    $AROther = 177 - ($baseRev[2] + $baseRev[3]) * 57 / 365
    $p0Collateral = [decimal]0.6375 * 177 + [decimal]0.37125 * 1000
    $shieldMix = [decimal[]](0.30,0.25,0.20,0.15,0.10,0,0,0,0,0)
    $costAnchors = [decimal[]](0.412,0.164,0.173,0.043,0.075,0.0043)
    $rows = foreach ($i in 0..9) {
        $period = $i + 1
        $portion = [decimal]$period / 10
        $pLift = $case.PartnerPrice
        $area *= 1 + $case.Space[$i]
        $trafficIndex *= (1 + $case.Traffic[$i]) * (1 + $ModelInputs.BasketUnits[$i])
        $storePriceIndex *= 1 + $ModelInputs.StorePrice[$i] + $pLift
        $directOrderIndex *= 1 + $case.Orders[$i]
        $directBasketIndex *= 1 + $ModelInputs.StorePrice[$i] + $pLift
        $shipIndex *= [decimal]1.005
        $partners *= 1 + $case.IntlDoors[$i]
        $sellThrough *= 1 + $case.PartnerVelocity[$i]
        $intlPrice *= [decimal]1.018 + $pLift
        $intlRoyalty *= [decimal]1.018
        $ultaDoors *= 1 + $case.UltaDoors[$i]
        $amazonIndex *= 1 + $case.AmazonOrders[$i]
        $marketPrice *= [decimal]1.009 + $pLift
        $fy = [decimal[]](
            ($baseRev[0] * ($area / [decimal]5.52) * $trafficIndex * $storePriceIndex),
            ($baseRev[1] * $directOrderIndex * ([decimal]0.975 * $directBasketIndex + [decimal]0.025 * $shipIndex)),
            ($baseRev[2] * ($partners / 623) * $sellThrough * ([decimal]0.75 * $intlPrice + [decimal]0.25 * $intlRoyalty)),
            ($baseRev[3] * ($ultaDoors / 600 + $amazonIndex) * $marketPrice / 2)
        )
        $nextFourth = [decimal[]]@(0..3 | ForEach-Object { $fy[$_] * $openingQuarter[$_] / $baseRev[$_] })
        if ($period -eq 3) {
            $target = $growthBase * [decimal]0.8779 - $remaining * (Total $lastFourth)
            $volumeCut = $target / ((Total $fy) - $remaining * (Total $nextFourth))
            $trafficIndex *= $volumeCut
            $directOrderIndex *= $volumeCut
            $sellThrough *= $volumeCut
            $marketPrice *= $volumeCut
            $fy = [decimal[]]@($fy | ForEach-Object { $_ * $volumeCut })
            $nextFourth = [decimal[]]@($nextFourth | ForEach-Object { $_ * $volumeCut })
        }
        $annual = Total $fy
        $rolling = [decimal[]]@(0..3 | ForEach-Object { $fy[$_] + $remaining * ($lastFourth[$_] - $nextFourth[$_]) })
        $sales = Total $rolling
        $lastFourth = $nextFourth

        $areaRelative = $area / [decimal]5.52
        $wageIndex *= [decimal]1.029
        $overhead *= [decimal]1.023
        $rentIndex *= [decimal]1.022
        $yearlyDA = $capital * [decimal]0.211
        $yearlyCapex = $annual * [decimal]0.023 + $case.Projects[$i]
        $support = $case.RecurringReinvestment * $annual * $portion
        $prune = $case.PruningSavings[$i]
        $productRate = $case.Product[$i] + [decimal]0.25 * ($fy[3] / $annual - $baseRev[3] / $open.Sales) +
            [decimal]0.10 * ($fy[2] / $annual - $baseRev[2] / $open.Sales)
        $cost = [decimal[]](
            ($productRate * $annual),
            (700 * $areaRelative * $rentIndex + 286 * $annual / 7291 + [decimal]0.73 * $yearlyDA - [decimal]0.35 * $prune),
            (805 * $areaRelative * $wageIndex * (1 - $portion * $case.LaborSavings) + $fy[0] * [decimal]0.046 +
                $fy[1] * [decimal]0.119 + $fy[2] * [decimal]0.020 + $fy[3] * [decimal]0.028 - [decimal]0.40 * $prune),
            ($annual * $case.Marketing[$i] + $support * [decimal]0.60),
            (415 * $overhead - $case.FixedSavings * $portion + $annual * [decimal]0.0036 + $yearlyDA * [decimal]0.27 +
                $support * [decimal]0.40 - $prune * [decimal]0.25 + $case.PruningCharges[$i]),
            ($annual * [decimal]0.0043)
        )
        $holiday = Total $nextFourth
        foreach ($j in 0..5) {
            $holidayCost = ($q4Rates[$j] + $cost[$j] / $annual - $costAnchors[$j]) * $holiday
            $cost[$j] += $remaining * ($lastHolidayCosts[$j] - $holidayCost)
            $lastHolidayCosts[$j] = $holidayCost
        }
        $holidayCapex = $yearlyCapex * 60 / 215
        $holidayDA = $yearlyDA / 4
        $da = $yearlyDA + (1 - $elapsed) * ($lastHolidayDA - $holidayDA)
        $capex = $yearlyCapex + [decimal]0.49 * ($lastHolidayCapex - $holidayCapex)
        $lastHolidayCapex = $holidayCapex
        $lastHolidayDA = $holidayDA
        $days = $case.StockDays
        if ($period -eq 3) { $days += $case.InventoryStress }
        $wcBalances = [decimal[]](
            ($AROther * ($rolling[0] + $rolling[1]) / ($baseRev[0] + $baseRev[1]) + ($rolling[2] + $rolling[3]) * 57 / 365),
            ($cost[0] * $days / 365),
            (139 * $sales / $open.Sales),
            ($cost[0] * $case.PayDays / 365),
            ($open.Accrued * (Total ($cost[2..5])) / 2080)
        )
        if ($period -eq 6) {
            $freezeCost = [decimal[]]@($cost | ForEach-Object { $_ / $sales })
            $freezeWC = [decimal[]]@($wcBalances | ForEach-Object { $_ / $sales })
            $freezeDA = $da / $sales
            $freezeCapex = $capex / $sales
        }
        if ($freeze -and $period -gt 6) {
            $cost = [decimal[]]@($freezeCost | ForEach-Object { $_ * $sales })
            $wcBalances = [decimal[]]@($freezeWC | ForEach-Object { $_ * $sales })
            $da = $freezeDA * $sales
            $capex = $freezeCapex * $sales
        }
        $ebit = $sales - (Total $cost)
        $openDebt = $open.Debt + $draw - $retired
        $fee = FacilityFee $draw $period
        $interest = (BondInterest $case $period) + $draw * [decimal]0.06 - $retired * $case.RefiRate + $fee
        $tax = [math]::Max([decimal]0, ($ebit - $interest) * [decimal]0.26)
        $income = $ebit - $interest - $tax
        $taxSaved = [math]::Min($tax, 20 * $shieldMix[$i])
        $wc = $wcBalances[0] + $wcBalances[1] + $wcBalances[2] - $wcBalances[3] - $wcBalances[4]
        $delta = $wc - $wcLast
        $investment = $capex - $da + $delta - $taxSaved
        $collateralIncrease = [decimal]0.6375 * $wcBalances[0] + [decimal]0.37125 * $wcBalances[1] - $p0Collateral
        $nextDraw = [decimal]0
        if (!$zeroDraw -and $case.CreditHaircut -gt 0) {
            $nextDraw = [math]::Max([decimal]0, [math]::Min([decimal]666,
                [math]::Min($collateralIncrease, $draw + $open.L * $investment)))
        }
        $borrowing = $nextDraw - $draw - $case.DebtRetirement[$i]
        $closeDebt = $openDebt + $borrowing
        $fcfe = $income + $da - $capex - $delta + $taxSaved + $borrowing
        $capital = $capital + $capex - $da
        $taxAsset -= $taxSaved
        $rou = 996 * $areaRelative
        $lease = $rou + 116
        $assets = (Total ($wcBalances[0..2])) + $capital + $rou + $taxAsset + 250 + 793 + 58
        $opLiab = $wcBalances[3] + $wcBalances[4] + $lease + 118 + 72
        $common = $common + $income - $fcfe
        $gap = $assets - $opLiab - $closeDebt - 2 - $common
        if ([math]::Abs($gap) -gt [decimal]0.000001) { throw "Unbalanced P${period}: $gap" }
        $factor *= 1 + $rate
        $pv = $fcfe / $factor
        $pvTotal += $pv
        $growthBase = $sales
        $wcLast = $wc
        $draw = $nextDraw
        $retired += $case.DebtRetirement[$i]
        [pscustomobject]@{
            P=$period; Sales=$sales; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Fee=$fee; Tax=$tax;
            CashTax=$tax-$taxSaved; Income=$income; DA=$da; Capex=$capex; WC=$wc; DeltaWC=$delta; Other=-$taxSaved;
            Debt=$closeDebt; Borrowing=$borrowing; FCFE=$fcfe; PV=$pv; Assets=$assets; OperatingLiabilities=$opLiab;
            Equity=$common; Balance=$gap
        }
    }
    $g = [decimal]0.025
    $terminalEbit = $ebit * (1 + $g)
    $terminalNopat = $terminalEbit * [decimal]0.74
    $endFee = FacilityFee $draw 11
    $actualInterest = (BondInterest $case 11) + $draw * [decimal]0.06 - $retired * $case.RefiRate + $endFee
    $stableInterest = $actualInterest
    if ($NormalizeFinalNote) { $stableInterest += 201 * ($case.RefiRate - [decimal]0.076) }
    $firstInterest = $actualInterest
    $stableIncome = $terminalEbit - $stableInterest -
        [math]::Max([decimal]0, ($terminalEbit - $stableInterest) * [decimal]0.26)
    $actualIncome = $terminalEbit - $firstInterest -
        [math]::Max([decimal]0, ($terminalEbit - $firstInterest) * [decimal]0.26)
    $termInvestment = $terminalNopat * $g / $rate
    $termBorrow = [decimal]0
    if (!$zeroDraw -and $case.CreditHaircut -gt 0) {
        $extraCollateral = ($wcBalances[0] * [decimal]0.6375 + $wcBalances[1] * [decimal]0.37125) * $g
        $termBorrow = [math]::Min($open.L * $termInvestment, $extraCollateral)
    }
    $terminalFCFE = $stableIncome - $termInvestment + $termBorrow
    $terminal = $terminalFCFE / ($rate - $g) + ($actualIncome - $stableIncome) / (1 + $rate)
    $raw = ($pvTotal + $terminal / $factor + $open.Excess) / $shares
    [pscustomobject]@{
        Rows=$rows; Raw=$raw; Value=[math]::Max([decimal]0,$raw); PVPeriods=$pvTotal;
        PVTerminal=$terminal/$factor; Terminal=$terminal; TerminalDebtInterest=$stableInterest;
        FirstInterest=$firstInterest; TerminalNopat=$terminalNopat; TerminalInvestment=$termInvestment;
        TermBorrow=$termBorrow; TerminalFCFE=$terminalFCFE; TerminalIncome=$stableIncome; P11Adjustment=$actualIncome-$stableIncome
    }
}
function FacilityFee([decimal]$balance,[int]$period) {
    if (!$IncludeFacilityFees) { return [decimal]0 }
    $credit = [decimal]750
    $lc = [decimal]9
    $unused = $credit - $lc - $balance
    $feeRate = [decimal]0.0030
    if ($unused -lt ($credit / 2)) { $feeRate = [decimal]0.0025 }
    $lcRate = [decimal]0.0125
    if ($unused / $credit -lt [decimal]0.667) { $lcRate = [decimal]0.0150 }
    if ($unused / $credit -lt [decimal]0.333) { $lcRate = [decimal]0.0175 }
    $days = ($ModelInputs.ValuationDate.AddYears($period) - $ModelInputs.ValuationDate.AddYears($period - 1)).Days
    ($unused*$feeRate + $lc*$lcRate) * [decimal]$days / 360
}
function BondInterest($case,[int]$period) {
    $leaseRate = [decimal]0.065
    if ($period -ge 3) { $leaseRate = $case.RefiRate }
    $interest = 24 * $leaseRate
    foreach ($note in $Bonds) {
        $coupon = $note.Coupon
        if ($note.Refi -lt $period) { $coupon = $case.RefiRate }
        $interest += $note.Principal * $coupon
    }
    $interest
}

$rate = [decimal]0.0490 + [decimal]0.0462
$shares = [decimal]197.824759 + 1
$remaining = [decimal]0.41
$elapsed = [decimal]46 / 91
$quarterSales = (7291 - 4567) * [decimal]0.9625
$openingQuarter = [decimal[]](($quarterSales - 700),585,88,27)
$baseRev = [decimal[]]((3363+$openingQuarter[0]),1412,309,85)
$q4Rates = [decimal[]](0.429,0.147,0.140,0.040,0.066,0.004)
$stubIncome = ($quarterSales * (1-$remaining) * (1-(Total $q4Rates)) - 57*$elapsed) * [decimal]0.743
$stubFCF = (600 - (251 - 155)) * [decimal]0.60
$dividend = [decimal]197.824759 * [decimal]0.20
$cash = 318 + $stubFCF - $dividend
$pp = 1103 + 60 * [decimal]0.51 - 59 * $elapsed
$wc0 = 177 + 1281 + 139 - 916 - (601 - 12) + $stubIncome + 59 * $elapsed - 60 * [decimal]0.51 - $stubFCF
$easton = (81 + 35) * [decimal]0.85
$open = @{
    Sales = Total $baseRev
    Cash = $cash
    Excess = $cash - 250 + $easton
    WC = $wc0
    Accrued = 177 + 1000 + 139 - 740 - $wc0
    PPE = $pp
    L = [decimal](3367 + 24) / (3367 + 24 - 1109 - (318 - 250) - (81 + 35))
    Equity = -1111 - (3382 - 3367) + $stubIncome - $dividend - ($cash - 250) - (81 + 35)
    Debt = 3382 + 24
}
$known = [decimal]110/[decimal]1.1 + [decimal]121/([decimal]1.1*[decimal]1.1)
if ($known -ne 200) { throw 'Known discount calculation failed.' }

$terminalRows = [System.Collections.Generic.List[object]]::new()
$summary = foreach ($key in $Cases.Keys) {
    $case = $Cases[$key]
    $v = RunCase $case $rate $false $false
    $lo = RunCase $case ($rate-[decimal]0.01) $false $false
    $hi = RunCase $case ($rate+[decimal]0.01) $false $false
    $nb = RunCase $case $rate $true $false
    $fr = RunCase $case $rate $false $true
    $terminalRows.Add([pscustomobject]@{
        ID=$key; PVPeriods=$v.PVPeriods; PVTerminal=$v.PVTerminal; Terminal=$v.Terminal;
        R=$rate; NetInvestment=$v.TerminalInvestment; NOPAT=$v.TerminalNopat; NetIncome=$v.TerminalIncome;
        Borrowing=$v.TermBorrow; FCFE=$v.TerminalFCFE; P11Interest=$v.FirstInterest;
        NormalizedInterest=$v.TerminalDebtInterest; P11Adjustment=$v.P11Adjustment
    })
    if ($Save) { $v.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$key.csv") }
    [pscustomobject]@{
        ID=$key; Name=$case.Name; Probability=$case.Probability; Value=$v.Value; Raw=$v.Raw;
        Minus100=$lo.Value; Plus100=$hi.Value; NoDraw=$nb.Value; Freeze=$fr.Value;
        P1Sales=$v.Rows[0].Sales; P1NI=$v.Rows[0].Income; P2Sales=$v.Rows[1].Sales; P2NI=$v.Rows[1].Income;
        P5Sales=$v.Rows[4].Sales; P10Sales=$v.Rows[9].Sales;
        Diff5=$v.Rows[4].Sales/$case.Size[0]-1; Diff10=$v.Rows[9].Sales/$case.Size[1]-1
    }
}
$recovery = $open.Cash + [decimal]0.8*177 + [decimal]0.45*1000 + [decimal]0.35*$pp + $easton + 275
$claims = $open.Debt + 740 + 300 + 125
$unflooredDistress = ($recovery - $claims)/$shares
$summary += [pscustomobject]@{
    ID='D'; Name=$Distress.Name; Probability=$Distress.Probability; Value=[math]::Max([decimal]0,$unflooredDistress);
    Raw=$unflooredDistress; Minus100=0; Plus100=0; NoDraw=0; Freeze=0
}
$weighted = Total ($summary | ForEach-Object { $_.Value*$_.Probability })
$weightedPrinted = Total ($summary | ForEach-Object { [math]::Round($_.Value,2)*$_.Probability })
if ((Total $summary.Probability) -ne 1) { throw 'Probability does not sum to one.' }
"Discount rate $rate. Weighted $weighted. Weighted from printed $([math]::Round($weightedPrinted,2)). Opening sales $($open.Sales). Excess $($open.Excess). Debt share $($open.L)."
$summary | Format-Table ID,Probability,Value,Raw,Minus100,Plus100,NoDraw,Freeze -AutoSize | Out-String -Width 220
$summary | Format-Table ID,P1Sales,P1NI,P2Sales,P2NI,P5Sales,P10Sales,Diff5,Diff10 -AutoSize | Out-String -Width 250
$terminalRows | Format-Table -AutoSize | Out-String -Width 320
if ($Save) {
    $summary | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $terminalRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
}



