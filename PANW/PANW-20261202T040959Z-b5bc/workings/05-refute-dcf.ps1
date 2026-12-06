param(
    [ValidateSet('Reinforce','Receivables','Severance','Judgment','Amortization','Refute')][string]$Stage = 'Refute',
    [switch]$Annual,
    [switch]$Bridge
)
$ErrorActionPreference = 'Stop'

if ($Bridge) {
    $priorWeighted = $null
    foreach ($step in 'Reinforce','Receivables','Severance','Judgment','Amortization','Refute') {
        $output = @(& $PSCommandPath -Stage $step)
        $weightLine = $output | Where-Object { $_ -match '^Weighted value=' }
        if ($weightLine -notmatch '^Weighted value=([0-9.]+);') { throw "Missing weighted value at $step" }
        $newWeighted = [decimal]::Parse($Matches[1],[cultureinfo]::InvariantCulture)
        $difference = if ($null -eq $priorWeighted) { [decimal]0 } else { $newWeighted-$priorWeighted }
        Write-Output ('{0,-13} weighted {1:F6} change {2:+0.000000;-0.000000;0.000000}' -f $step,$newWeighted,$difference)
        $output | Where-Object { $_ -match '^\w P=|^E assets=' } | ForEach-Object {
            if ($_ -match '^([ABCD]) P=([0-9.]+) raw/share=([0-9.]+)') {
                Write-Output ('  {0} probability {1} value {2}' -f $Matches[1],$Matches[2],$Matches[3])
            } elseif ($_ -match 'floor=([0-9.]+)') {
                Write-Output ('  E probability 0.01 value {0}' -f $Matches[1])
            }
        }
        $priorWeighted = $newWeighted
    }
    return
}

# Source data in USD billions or billions of shares. PANW October 2026
# Form 10-Q and July 2026 Form 10-K unless otherwise indicated.
$rate = [decimal]'0.0506' + [decimal]'0.0462'
$g = [decimal]'0.035'
$normalizedTax = [decimal]'0.24'
$shareCount = ([decimal]821 + [decimal]17) / 1000
$cash = [decimal]'2.594' + [decimal]'0.461' + [decimal]'6.080'
$capCall = [decimal]'0.169'
$cashNeeded = [decimal]1
$note = [decimal]'1.930'
$bookEquity = [decimal]'28.665'
$excess = $cash + $capCall - $cashNeeded
$capital = $bookEquity + $note - $excess
$debtFraction = $note / $capital
$wc0 = [decimal]'2.045' + [decimal]'1.397' + [decimal]'1.161' + [decimal]'1.031' -
    ([decimal]'0.306' + [decimal]'0.590' + [decimal]'0.637' + [decimal]'14.589')
$ppe0 = [decimal]'0.602' + [decimal]'0.266'
$goodwill0 = [decimal]'22.559'
$intangibleFiled = [decimal]'6.869'
$netTax0 = [decimal]'2.509'
$carryingClaims = [decimal]'0.144' + [decimal]'0.153'
$misc0 = [decimal]'0.726' - [decimal]'1.300' + [decimal]'0.052' + [decimal]'0.153' -
    [decimal]'0.266' + [decimal]'0.688' - [decimal]'0.782'
$amort = [decimal[]]@('0.817','1.009','0.928','0.902','0.676','0.600','0.560','0.470','0.400','0.300','0.207')
$claimsSettlement = [decimal[]]@('0.100','0.044','0.153')
$taxRelease = [decimal[]]@('0.120','0.100','0.080','0.060','0.040')
$purchasePrice = [decimal]'4.500'
$purchaseIdentified = [decimal]'0.900'
$purchaseLife = 6
$currentQuarter = [decimal[]]@('2.282','0.647','0.353','0.163')
$q2Plan = [decimal[]]@('2.290','0.710','0.360','0.180')
$oldHistory = [ordered]@{
    Revenue=@(11480,3445,2474); EBIT=@(695,96,309); Pretax=@(536,25,412)
    NetIncome=@(307,482,334); DA=@(855,347,89); AcquiredAmort=@(640,283,40)
    Capex=@(440,87,84); EquityPay=@(1815,606,370); CFO=@(4553,1929,1771)
    NetCashAcquisitions=@(4663,624,2); ContingentCash=@(191,64,121); RD=@(2552,798,528)
}
$historicWorkingCash = @(
    ,@(-335,181,-795,-139,43,327,95,1202)
    ,@(1586,139,-135,-470,16,-455,-39,-173)
    ,@(1622,125,-82,-33,-2,-210,-53,-522)
)
$weigh = @{ A=@(25,39); B=@(20,27); C=@(15,17); D=@(27,50) }
$recoveryAssets = [decimal[]]@('2.100','1.230','0.980','0.300','2.500')
$recoveryClaims = [decimal[]]@('1.100','1.650','2.500','0.500','4.000','0.500','0.400')
$estateYears = 4
$estateOdds = [decimal]'0.01'
$usTaxReceipt = [decimal]'0.073'
$usTaxReceiptYear = 2
$israelGrantReceipt = [decimal]'0.081'
$israelGrantReceiptYear = 4
$accruedSeverance = [decimal]'0.012'
$severanceYear = 1
$latestQuarterJudgmentInterest = [decimal]'0.002'
$judgmentMonthsByPeriod = @(13,12,12)
$judgmentPaymentYear = 3
$cashCorrections = switch ($Stage) {
    Reinforce { 0 }
    Receivables { 1 }
    Severance { 2 }
    Judgment { 3 }
    Amortization { 4 }
    Refute { 5 }
}
$normalizeAmort = $cashCorrections -ge 4
$revisedComputeReturn = [decimal]'0.123'
$peerEbit = [decimal]'2.0847'
$peerIPGain = [decimal]'0.0104'
$peerAssets = [decimal[]]@('9.7631','10.3892')

# Driver literals transcribed from Model and Reinforce. All forecasts,
# financing, discounting and accounting recomputed below from these inputs.
# Rates are percent. Revenue arrays are annual segment growth from P2 to P10.
# Operating ratios are [period, network GM, Cortex GM, Idira GM, other GM,
# compute GM, core S&M, core R&D, core G&A, core SBC, core capex, core D&A,
# incremental core working capital, net routine growth investment].
$paths = @(
    @{
        Id='A'; Name='Suite consolidation'; P=[decimal]'0.40'; Years=20; PreFade=10; R=[decimal]'0.15'; Rate=[decimal]'0.060'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(14,24,20,10)
        RevenueGrowth=@(
            ,([decimal[]]@(14,12,10,9,8.5,8,7.5,7,6.5))
            ,([decimal[]]@(23,21,19,17,15,14,13,12,11))
            ,([decimal[]]@(21,19,17,15,14,13,12,11,10))
            ,([decimal[]]@(10,8,7,6,6,5.5,5,5,4.5))
        )
        Fade=[decimal[]]@(3.6,4.4,4.2,3.0)
        Compute=[decimal[]]@('0.16','0.24','0.29','0.34','0.40','0.45','0.47','0.49','0.50','0.51')
        ComputeCapex1=[decimal]'0.10'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,32,26.0,16.9,4.5,15.7,3.9,1.8,-19,1.5))
            ,([decimal[]]@(5,81.2,72.2,88.2,16,36,23.4,15.2,4.1,13.6,4.4,2.4,-22,1.5))
            ,([decimal[]]@(10,81.8,74.5,88.2,21,37,21.7,14.7,3.9,12.0,4.3,2.6,-18,1.5))
            ,([decimal[]]@(20,81.2,74,87,22,36,21.4,14.4,4.0,11.7,4.5,2.7,-16,1.5))
        )
    }
    @{
        Id='B'; Name='Core retention'; P=[decimal]'0.35'; Years=10; PreFade=5; R=[decimal]'0.12'; Rate=[decimal]'0.062'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(10,17,15,8)
        RevenueGrowth=@(
            ,([decimal[]]@(8.5,7.5,6.2,5.7,5.5,5.2,4.8,4.5,4.2))
            ,([decimal[]]@(15,11,9,8,8,7.5,7,6.5,6))
            ,([decimal[]]@(14,11,9,8.5,8,7.5,7,6.5,6))
            ,([decimal[]]@(7,6,5,5,5,5,4.5,4,4))
        )
        Compute=[decimal[]]@('0.14','0.20','0.24','0.27','0.29','0.30','0.31','0.32','0.33','0.34')
        ComputeCapex1=[decimal]'0.10'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,32,26.2,17.0,4.5,15.7,3.9,1.8,-16,1.2))
            ,([decimal[]]@(5,80,69,86,13,32,24.6,16.0,4.3,14.1,4.2,2.4,-16,1.2))
            ,([decimal[]]@(10,79.4,68.5,85,15,32,24.1,15.3,4.2,13.0,4.1,2.7,-13,1.2))
        )
    }
    @{
        Id='C'; Name='Rival migration'; P=[decimal]'0.15'; Years=10; PreFade=5; R=[decimal]0; Rate=[decimal]'0.075'
        FY27=[decimal[]]@('9.760','2.440','1.470','0.670'); StubGrowth=[decimal[]]@(3.5,8,10,4)
        RevenueGrowth=@(
            ,([decimal[]]@(1,-6,-4,-1,1.5,2,2,2.5,2.75))
            ,([decimal[]]@(5,-1,0,2.5,4,4,4.5,4.5,4.25))
            ,([decimal[]]@(9,4,1,2,4,4,4,4,4))
            ,([decimal[]]@(4,3,2,2,2,2,2,2.5,2.5))
        )
        Compute=[decimal[]]@('0.12','0.12','0.13','0.14','0.15','0.16','0.17','0.18','0.18','0.18')
        ComputeCapex1=[decimal]'0.08'
        Knots=@(
            ,([decimal[]]@(1,78.8,66.8,87,7,28,26.8,17.1,4.7,15.8,3.8,1.8,-9,1.0))
            ,([decimal[]]@(5,74,62,81,7,25,26.7,16.0,5.1,14.2,3.8,2.4,-4,0.9))
            ,([decimal[]]@(10,73,62,80,9,25,25.5,15.4,5.0,13.2,3.6,2.6,-2,0.9))
        )
    }
    @{
        Id='D'; Name='Secure compute'; P=[decimal]'0.09'; Years=20; PreFade=10; R=[decimal]'0.13'; Rate=[decimal]'0.070'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(13,22,18,8)
        RevenueGrowth=@(
            ,([decimal[]]@(12.5,11,9,8,7,6.8,6.5,6.2,6))
            ,([decimal[]]@(21,19,17,15,14,13,12,11,10))
            ,([decimal[]]@(19,17,15,13,12.5,12,11,10,9))
            ,([decimal[]]@(8,7,6,5,5,5,4.5,4.5,4))
        )
        Fade=[decimal[]]@(3.5,4.1,4,3)
        Compute=[decimal[]]@('0.23','0.70','1.45','2.45','3.85','5.15','7.00','9.20','11.80','14.80')
        ComputeFade=[decimal[]]@(17,15,13.5,12,10,8.5,7,6,5,4.4)
        ComputeCapex1=[decimal]'0.45'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,30,26.1,17.0,4.5,15.7,4.0,1.8,-17,1.5))
            ,([decimal[]]@(5,80.5,71,87,15,41,24.1,15.8,4.3,14.2,4.1,2.4,-18,1.5))
            ,([decimal[]]@(10,81,72.6,86.5,18,45,22.8,15.2,4.1,12.8,4.0,2.6,-15,1.5))
            ,([decimal[]]@(20,80,71.5,86,18,44,22.4,14.8,4.1,12.1,4.3,2.7,-13,1.5))
        )
    }
)
$computeCapexRates = [decimal[]]@(0,60,50,42,36,30,28,26,24,22,22,21,21,20,20,19,19,18,18,18)
$computeSmallCapexRate = [decimal]'0.08'
$computeDepOpeningRate = [decimal]'0.25'
$computeDepCurrentRate = [decimal]'0.125'
$leakageC = [decimal[]]@(0,'0.20','0.30','0.30','0.20')
$dealOpCosts = [decimal[]]@('0.10','0.05')
$grossAmortShare = [decimal]'0.65'
$sbcAlloc = [decimal[]]@('0.10','0.27','0.43','0.20')
$cashRatio = [decimal]'0.03'
$computeWC = [decimal]'0.08'
$lastFadeYears = 3

# Reinforce inputs N2 and N4.
foreach ($case in $paths) {
    if ($case.Id -in 'A','D') {
        $case.Knots[1][6] += [decimal]'0.4125'
        $case.Knots[2][6] += [decimal]'0.60'
        $case.Knots[3][6] += [decimal]'0.75'
    }
    if ($case.Id -in 'A','B','D') {
        $case.RevenueGrowth[0][0] += [decimal]1
        $case.RevenueGrowth[0][1] += [decimal]'0.50'
    }
}
$tol = [decimal]'0.0000001'
function Sum-Input($values) {
    $sum = [decimal]0
    foreach ($v in $values) { $sum += [decimal]$v }
    $sum
}
function Assert-Near([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs([decimal]($actual - $expected)) -gt $tol) {
        throw "$label differs: $actual vs $expected"
    }
}
function Discount-Denominator([decimal]$yield, [int]$years) {
    $denominator = [decimal]1
    for ($j=0; $j -lt $years; $j++) { $denominator *= 1 + $yield }
    $denominator
}
Assert-Near ([decimal]121 / (Discount-Denominator ([decimal]'0.10') 2)) 100 'Decimal discount check'
Write-Output 'Known calculation passed: 121 / (1.10 x 1.10) = 100.'
$trail = @{}
foreach ($item in $oldHistory.GetEnumerator()) {
    $v = $item.Value
    $trail[$item.Key] = ([decimal]$v[0] + $v[1] - $v[2]) / 1000
}
$trail.WC = ((Sum-Input $historicWorkingCash[2]) - (Sum-Input $historicWorkingCash[1]) - (Sum-Input $historicWorkingCash[0])) / 1000
$trail.CashMinusCapexEquity = $trail.CFO - $trail.Capex - $trail.EquityPay
$trail.AcquisitionCashNet = $trail.CFO - $trail.Capex - $trail.NetCashAcquisitions - $trail.ContingentCash
Write-Output ('TTM ' + (($trail.GetEnumerator() | Sort-Object Key | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '  '))
Assert-Near (Sum-Input $amort) $intangibleFiled 'Acquired-amortization schedule'
$novAmort = $amort[0] / 9
$intangible0 = $intangibleFiled - $novAmort
$other0 = $misc0 + $netTax0 - $carryingClaims
$operatingEquity0 = $bookEquity - $excess - $novAmort
$assets0 = $cashNeeded + $wc0 + $ppe0 + $goodwill0 + $intangible0 + $other0
Assert-Near $assets0 ($operatingEquity0 + $note) 'Opening operating balance'
Write-Output ("Constants r=$rate shares=$shareCount excess=$excess L=$debtFraction opening-operating-capital=$assets0 wc=$wc0")
$benchmarkReported = $peerEbit*(1-$normalizedTax)*2/(Sum-Input $peerAssets)
$benchmarkRecurring = ($peerEbit-$peerIPGain)*(1-$normalizedTax)*2/(Sum-Input $peerAssets)
Write-Output ('Fortinet gross assets return, with / excluding 2025 IP gain: {0:P5} / {1:P5}' -f $benchmarkReported,$benchmarkRecurring)

function Read-Knot($knots, [int]$year) {
    for ($j=0; $j -lt $knots.Count; $j++) {
        if ($knots[$j][0] -eq $year) { return $knots[$j] }
        if ($knots[$j][0] -gt $year) {
            $lo = $knots[$j-1]
            $hi = $knots[$j]
            $span = $hi[0] - $lo[0]
            $lowWeight = ($hi[0] - $year) / $span
            for ($metric=0; $metric -lt $lo.Count; $metric++) {
                $lo[$metric]*$lowWeight + $hi[$metric]*(1-$lowWeight)
            }
            return
        }
    }
    throw "Missing operating cost input for P$year"
}
function Build-Trade($case) {
    $previous = [decimal[]]::new(5)
    $previousCore = $trail.Revenue
    $computePPE = [decimal]0
    for ($y=1; $y -le $case.Years; $y++) {
        $vol = [decimal[]]::new(5)
        for ($i=0; $i -lt 4; $i++) {
            if ($y -eq 1) {
                $q = $currentQuarter[$i] + $q2Plan[$i]/3
                $vol[$i] = ($case.FY27[$i] - $q) + ($q + $q*$case.StubGrowth[$i]/100)
                continue
            }
            $pct = if ($y -le 10) { $case.RevenueGrowth[$i][$y-2] } else {
                ($case.RevenueGrowth[$i][8]*(20-[decimal]$y) + $case.Fade[$i]*([decimal]$y-10))/10
            }
            $vol[$i] = $previous[$i] + $previous[$i]*$pct/100
        }
        $vol[4] = if ($y -le 10) { $case.Compute[$y-1] } elseif ($case.Id -eq 'D') {
            $previous[4]*(100+$case.ComputeFade[$y-11])/100
        } else { $previous[4] + $g*$previous[4] }
        $turnover = Sum-Input $vol
        $compute = $vol[4]
        $security = $turnover - $compute
        $oldTotal = $previousCore + $previous[4]
        $ratio = @(Read-Knot $case.Knots $y)

        $grossBefore = [decimal]0
        for ($i=0; $i -lt 5; $i++) { $grossBefore += $vol[$i]*$ratio[$i+1]/100 }
        $sbc = ($security*$ratio[9] + $compute*7)/100
        $legacy = if ($y -eq 1) { $amort[0]-$novAmort+$amort[1]/3 } else {
            [decimal]$amort[$y-1]*2/3 + [decimal]$amort[$y]/3
        }
        $amortYears = if ($y -in @(1,($purchaseLife+1))) { [decimal]'0.5' } elseif ($y -le $purchaseLife) { 1 } else { 0 }
        $purchasedDA = $legacy + $amortYears*$purchaseIdentified/$purchaseLife
        $operatingSpend = $security*($ratio[6]+$ratio[7]+$ratio[8])/100 + $compute*[decimal]'0.22'
        $dealExpense = [decimal]$dealOpCosts[$y-1]
        $ebit = $grossBefore - $operatingSpend - $sbc - $purchasedDA - $dealExpense

        $computePlantSpend = if ($y -eq 1) { $case.ComputeCapex1 } elseif ($case.Id -eq 'D') {
            $compute*$computeCapexRates[$y-1]/100
        } else { $compute*$computeSmallCapexRate }
        $computeDA = $computePPE/4 + $computePlantSpend/8
        $computePPE += $computePlantSpend-$computeDA
        $corePlantSpend = $security*$ratio[10]/100
        $coreDA = $security*$ratio[11]/100
        $workingRate = $ratio[12]/100
        $wc = ($security-$previousCore)*$workingRate + ($compute-$previous[4])*$computeWC
        if ($case.Id -eq 'C') { $wc += [decimal]$leakageC[$y-1] }
        $cashChange = ($turnover-$oldTotal)*$cashRatio
        [pscustomobject]@{
            Year=$y; Revenue=$turnover; Segment=$vol; Growth=$turnover/$oldTotal-1
            EBIT=$ebit; Margin=$ebit/$turnover; EquityPay=$sbc
            GP=$grossBefore-$purchasedDA*[decimal]'0.65'-$sbc*[decimal]'0.10'
            CoreDA=$coreDA; ComputeDA=$computeDA; PurchasedDA=$purchasedDA
            Capex=$corePlantSpend+$computePlantSpend; ComputeCapex=$computePlantSpend
            ComputePPE=$computePPE; WC=$wc; Cash=$cashChange; WorkingRate=$workingRate
            GrowthSpend=$turnover*$ratio[13]/100
        }
        $previous = $vol
        $previousCore = $security
    }
}

function Rebuild-Value($case,$rows,[decimal]$yield,[bool]$noBorrow,[bool]$freeze) {
    $return = if ($case.R -eq 0) { $yield } else { $case.R }
    $returnForExplicitPlan = if ($case.R -eq 0) { $rate } else { $case.R }
    $l = if ($noBorrow) { [decimal]0 } else { $debtFraction }
    $benchmark = if ($freeze) { $rows[$case.PreFade-1] } else { $rows[-1] }
    $computeMix = $benchmark.Segment[4]/$benchmark.Revenue
    $steadyWC = $benchmark.WorkingRate*(1-$computeMix) + $computeWC*$computeMix
    $normalizedBenchmarkMargin = $benchmark.Margin
    $oneTimeDA = $benchmark.PurchasedDA
    if ($normalizeAmort) {
        $normalizedBenchmarkMargin += $oneTimeDA/$benchmark.Revenue
        $oneTimeDA = [decimal]0
    }
    $steadyNC = ($benchmark.Capex-$benchmark.CoreDA-$benchmark.ComputeDA-$oneTimeDA)/$benchmark.Revenue
    $otherRate = $g/$returnForExplicitPlan*$normalizedBenchmarkMargin*(1-$normalizedTax) -
        $steadyNC - ($g/(1+$g))*($steadyWC+$cashRatio)
    $loan = $note
    $operatingEquity = $operatingEquity0
    $operatingCash = $cashNeeded
    $workingCapital = $wc0
    $plant = $ppe0
    $goodwill = $goodwill0
    $purchased = $intangible0
    $otherAssets = $other0
    $discount = [decimal]1
    $runningCapital = $assets0
    $priorTurnover = $trail.Revenue
    $pv = [decimal]0
    $accruedNewJudgmentInterest = [decimal]0
    $annualRows = foreach ($x in $rows) {
        $y=$x.Year
        $turnover=$x.Revenue
        $opProfit=$x.EBIT
        $productive=$x.CoreDA+$x.ComputeDA
        $purchasedDA=$x.PurchasedDA
        $plantSpend=$x.Capex
        $workingFlow=$x.WC
        if ($freeze -and $y -gt $case.PreFade) {
            $opProfit=$turnover*$normalizedBenchmarkMargin
            $plantSpend=$turnover*$benchmark.Capex/$benchmark.Revenue
            $benchmarkDA=$turnover*($benchmark.CoreDA+$benchmark.ComputeDA+$oneTimeDA)/$benchmark.Revenue
            if ($normalizeAmort) {
                $opProfit -= $purchasedDA
                $productive = $benchmarkDA
            } else {
                if ($benchmarkDA -lt $purchasedDA) { $purchasedDA=$benchmarkDA }
                $productive=$benchmarkDA-$purchasedDA
            }
            $workingFlow=($turnover-$priorTurnover)*$steadyWC
        }
        if ($cashCorrections -ge 2 -and $y -eq $severanceYear) { $workingFlow += $accruedSeverance }

        $interest = if ($y -gt 1) { $loan*$case.Rate } else { [decimal]0 }
        $pretax = $opProfit-$interest
        $tax = if ($pretax -gt 0) { $pretax*$normalizedTax } else { [decimal]0 }
        $taxCashRelease = [decimal]$taxRelease[$y-1]
        if ($taxCashRelease -gt $tax) { $taxCashRelease = $tax }
        $recognizedJudgmentInterest = [decimal]0
        if ($cashCorrections -ge 3 -and $y -le $judgmentPaymentYear) {
            $recognizedJudgmentInterest = $latestQuarterJudgmentInterest*$judgmentMonthsByPeriod[$y-1]/3
            $accruedNewJudgmentInterest += $recognizedJudgmentInterest
        }
        $netProfit = $pretax-$tax-$recognizedJudgmentInterest

        $transitionYear = $y - ($case.Years-$lastFadeYears)
        $growthCap = $x.GrowthSpend
        if ($transitionYear -gt 0) {
            $growthCap += ($turnover*$otherRate-$growthCap)*[decimal]$transitionYear/$lastFadeYears
        }

        $claimCash = [decimal]$claimsSettlement[$y-1]
        if ($y -eq $judgmentPaymentYear) { $claimCash += $accruedNewJudgmentInterest }
        $claimBalanceMovement = $claimCash-$recognizedJudgmentInterest
        $deal = if ($y -eq 1) { $purchasePrice } else { [decimal]0 }
        $discreteReceipt = [decimal]0
        if ($cashCorrections -ge 1) {
            if ($y -eq $usTaxReceiptYear) { $discreteReceipt += $usTaxReceipt }
            if ($y -eq $israelGrantReceiptYear) { $discreteReceipt += $israelGrantReceipt }
        }
        $otherInvestment = $growthCap+$claimBalanceMovement-$taxCashRelease-$discreteReceipt+$deal
        $cashInvested = $plantSpend-$productive-$purchasedDA+$workingFlow+$x.Cash+$otherInvestment
        $newDebt = $l*($cashInvested-$deal)
        if ($newDebt -lt -$loan) { $newDebt = -$loan }
        $ownerCash = $netProfit-$cashInvested+$newDebt

        $operatingCash += $x.Cash
        $workingCapital += $workingFlow
        $plant += $plantSpend-$productive
        $purchased -= $purchasedDA
        if ($y -eq 1) {
            $purchased += $purchaseIdentified
            $goodwill += $deal-$purchaseIdentified
        }
        $otherAssets += $growthCap+$claimBalanceMovement-$taxCashRelease-$discreteReceipt
        $assetTotal = $operatingCash+$workingCapital+$plant+$goodwill+$purchased+$otherAssets

        $loan += $newDebt
        $operatingEquity += $netProfit-$ownerCash
        $runningCapital += $cashInvested
        Assert-Near $assetTotal ($operatingEquity+$loan) "$($case.Id) P$y operating balance"
        Assert-Near $assetTotal $runningCapital "$($case.Id) P$y capital roll"
        Assert-Near ($ownerCash-$newDebt) ($netProfit+$productive+$purchasedDA-$plantSpend-$workingFlow-$x.Cash-$otherInvestment) "$($case.Id) P$y cash-flow bridge"

        $discount *= 1+$yield
        $pv += $ownerCash/$discount
        [pscustomobject]@{
            Year=$y; Revenue=$turnover; EBIT=$opProfit; Growth=$x.Growth; GP=$x.GP
            EquityPay=$x.EquityPay; NI=$netProfit; Interest=$interest; Tax=$tax
            JudgmentInterest=$recognizedJudgmentInterest; ClaimCash=$claimCash
            DA=($productive+$purchasedDA); Capex=$plantSpend; WC=($workingFlow+$x.Cash)
            OtherInv=$otherInvestment; Invest=$cashInvested; Borrow=$newDebt; Owner=$ownerCash
            PV=($ownerCash/$discount); Balance=$assetTotal; Debt=$loan; Equity=$operatingEquity
        }
        $priorTurnover=$turnover
    }
    $end = $annualRows[-1]
    $terminalRevenue = (1+$g)*$end.Revenue
    $terminalEbit = $terminalRevenue*$normalizedBenchmarkMargin
    $terminalNopat = $terminalEbit*(1-$normalizedTax)
    $terminalIncome = $terminalNopat - $loan*$case.Rate*(1-$normalizedTax)
    $terminalInvestment = $terminalNopat*$g/$return
    if ($yield -eq $rate -and !$noBorrow) {
        $investmentFromRatios = $terminalRevenue*($steadyNC+$otherRate) +
            ($terminalRevenue-$end.Revenue)*($steadyWC+$cashRatio)
        Assert-Near $terminalInvestment $investmentFromRatios "$($case.Id) terminal investment"
    }
    $terminalBorrow = $terminalInvestment*$l
    $terminalOwner = $terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($yield-$g)
    $pvTerminal = $terminalValue/$discount
    $pvFiniteShield = [decimal]0
    if ($normalizeAmort) {
        for ($y=($case.Years+1); $y -le $amort.Count; $y++) {
            $tailAmort = [decimal]$amort[$y-1]*2/3 + [decimal]$amort[$y]/3
            $pvFiniteShield += $tailAmort*$normalizedTax/(Discount-Denominator $yield $y)
        }
    }
    $pv += $pvFiniteShield
    $raw = ($pv+$pvTerminal+$excess)/$shareCount
    $value = if ($raw -gt 0) { $raw } else { [decimal]0 }
    [pscustomobject]@{
        Annual=$annualRows; Value=$value; Raw=$raw; Return=$return; PV=$pv; PVTerminal=$pvTerminal
        TerminalSales=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalNI=$terminalIncome; TerminalInv=$terminalInvestment; TerminalDebt=$terminalBorrow
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; OtherRate=$otherRate
        TerminalMargin=$normalizedBenchmarkMargin; PVFiniteShield=$pvFiniteShield
    }
}

$probTotal = $estateOdds
$recovery = (Sum-Input $recoveryAssets) - (Sum-Input $recoveryClaims)
$estateRaw = $recovery / (Discount-Denominator $rate $estateYears) / $shareCount
$estateValue = if ($estateRaw -gt 0) { $estateRaw } else { [decimal]0 }
$weighted = $estateOdds*$estateValue
foreach ($case in $paths) {
    if ($cashCorrections -ge 5 -and $case.Id -eq 'D') { $case.R = $revisedComputeReturn }
    $rows = @(Build-Trade $case)
    $base = Rebuild-Value $case $rows $rate $false $false
    $lower = Rebuild-Value $case $rows ($rate-[decimal]'0.01') $false $false
    $higher = Rebuild-Value $case $rows ($rate+[decimal]'0.01') $false $false
    $noDebt = Rebuild-Value $case $rows $rate $true $false
    $flat = Rebuild-Value $case $rows $rate $false $true
    $probTotal += $case.P
    $weighted += $case.P*$base.Value
    $start = $base.Annual[0]
    $pre = $base.Annual[$case.PreFade-1]
    $end = $base.Annual[-1]
    $lastTrade = $rows[-1]
    $lastInputs = $case.Knots[-1]
    $sharedCostRate = ($lastInputs[6]+$lastInputs[7]+$lastInputs[8]+$lastInputs[9])/100
    $networkEbit = $lastTrade.Segment[0]*($lastInputs[1]/100-$sharedCostRate)
    $idiraEbit = $lastTrade.Segment[2]*($lastInputs[3]/100-$sharedCostRate)
    $cortexEbit = $lastTrade.Segment[1]*($lastInputs[2]/100-$sharedCostRate)
    $computeEbit = $lastTrade.Segment[4]*($lastInputs[5]/100-[decimal]'0.29')
    $positiveSegmentEbit = $networkEbit+$idiraEbit+$cortexEbit
    if ($computeEbit -gt 0) { $positiveSegmentEbit += $computeEbit }
    $protectedEbitShare = ($networkEbit+$idiraEbit)/$positiveSegmentEbit
    $computeEbitShare = $computeEbit/$end.EBIT
    $blendedReturn = 1 / ($protectedEbitShare/$benchmarkRecurring + (1-$protectedEbitShare)/$rate)
    $scaleRevenue = $end.Revenue-$pre.Revenue
    $scaleEbit = $end.EBIT-$pre.EBIT
    $scaleRecurringEbit = $scaleEbit + $lastTrade.PurchasedDA - $rows[$case.PreFade-1].PurchasedDA
    Write-Output ('{0} P={1:F2} raw/share={2:F6} floor={3:F6} P1 sales={4:F6} EBIT={5:F6} GP={6:F6} NI={7:F6} owner={8:F6} PV explicit={9:F6} PV terminal={10:F6}' -f
        $case.Id,$case.P,$base.Raw,$base.Value,$start.Revenue,$start.EBIT,$start.GP,$start.NI,$start.Owner,$base.PV,$base.PVTerminal)
    Write-Output ('P5={0:F6} gap={1:P4} P10={2:F6} gap={3:P4} end growth={4:P4} pre/end margins={5:P4}/{6:P4} pre/end D&A={7:P4}/{8:P4} pre/end capex={9:P4}/{10:P4}' -f
        $rows[4].Revenue,($rows[4].Revenue/$weigh[$case.Id][0]-1),$rows[9].Revenue,($rows[9].Revenue/$weigh[$case.Id][1]-1),
        $end.Growth,($pre.EBIT/$pre.Revenue),($end.EBIT/$end.Revenue),($pre.DA/$pre.Revenue),($end.DA/$end.Revenue),($pre.Capex/$pre.Revenue),($end.Capex/$end.Revenue))
    Write-Output ('Terminal revenue={0:F6} EBIT={1:F6} NOPAT={2:F6} NI={3:F6} R={4:P4} inv={5:F6} borrowing={6:F6} owner={7:F6} value={8:F6} other={9:P4}' -f
        $base.TerminalSales,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalNI,$base.Return,$base.TerminalInv,
        $base.TerminalDebt,$base.TerminalOwner,$base.TerminalValue,$base.OtherRate)
    Write-Output ('Sensitivity minus100={0:F6} plus100={1:F6} no-borrow={2:F6} frozen={3:F6} from P{4}' -f
        $lower.Value,$higher.Value,$noDebt.Value,$flat.Value,$case.PreFade)
    Write-Output ('Ending cash assets / borrowing mix checks: compute sales={0:F6} compute capex={1:F6} compute net plant={2:F6} debt={3:F6} equity={4:F6}; min owner CF={5:F6}; ending operating cap={6:F6}' -f
        $rows[-1].Segment[4],$rows[-1].ComputeCapex,$rows[-1].ComputePPE,$end.Debt,$end.Equity,($base.Annual | Measure-Object Owner -Minimum).Minimum,$end.Balance)
    Write-Output ('P-last EBIT by exposure: Network {0:F6} Idira {1:F6} Cortex {2:F6} compute {3:F6} total {4:F6}; Network+Idira share of positive segment EBIT {5:P4} and blended benchmark if durable {6:P4}; compute share of group EBIT {7:P4}; sales by segment {8}' -f
        $networkEbit,$idiraEbit,$cortexEbit,$computeEbit,$end.EBIT,$protectedEbitShare,$blendedReturn,$computeEbitShare,($lastTrade.Segment -join ', '))
    Write-Output ('From pre-fade: added sales={0:F6}, added EBIT={1:F6}; EBIT per extra sales dollar reported/without legacy amort={2:P4}/{3:P4}' -f
        $scaleRevenue,$scaleEbit,($scaleEbit/$scaleRevenue),($scaleRecurringEbit/$scaleRevenue))
    Write-Output ('Normalized terminal margin {0:P5}, PV of finite tax shield {1:F6}' -f $base.TerminalMargin,$base.PVFiniteShield)
    if ($Annual) {
        $base.Annual | ForEach-Object {
            'P{0:D2} sales={1:F6} EBIT={2:F6} NI={3:F6} DA={4:F6} capex={5:F6} WC={6:F6} other={7:F6} borrow={8:F6} owner={9:F6} pv={10:F6} cap={11:F6} debt={12:F6} eq={13:F6}' -f
            [int]$_.Year,$_.Revenue,$_.EBIT,$_.NI,$_.DA,$_.Capex,$_.WC,$_.OtherInv,$_.Borrow,$_.Owner,$_.PV,$_.Balance,$_.Debt,$_.Equity
        }
    }
}
Assert-Near $probTotal 1 'Probability sum'
Write-Output ('E assets={0:F6} claims={1:F6} raw/share={2:F6} floor={3:F6}' -f
    (Sum-Input $recoveryAssets),(Sum-Input $recoveryClaims),$estateRaw,$estateValue)
Write-Output ('Weighted value={0:F6}; probability sum={1:F2}' -f $weighted,$probTotal)
