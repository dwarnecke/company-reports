param(
    [hashtable]$Override = @{},
    [decimal]$RateChange = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios,
    [switch]$PassThru
)
$ErrorActionPreference = 'Stop'

# USD millions and million shares. Rates in decimal.
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$shares = [decimal]1485.908829
$valuationDate = [datetime]'2026-12-04'
$probability = [ordered]@{ A = [decimal]0.35; B = [decimal]0.45; C = [decimal]0.15; D = [decimal]0.04; E = [decimal]0.01 }
$name = @{ A='Broad Renewal'; B='Western Repair'; C='Shelf Displacement'; D='China Exclusion'; E='Debt Restructuring' }
$sizes = @{ A=@(53000,67000); B=@(47000,55000); C=@(36000,40000); D=@(43000,50000) }

# August 10-Q p. 3, plus the known October dividend and assumed November debt payment.
$opening = @{
    CashInv=8368; Debt=7893; Equity=15220; Receivables=5242; Stock=7846
    OtherCurrent=2217; Payables=3420; Accrual=5338; TaxPayable=178
    PPE=4887; LeaseAsset=2947; LeaseLiability=3179; Intangibles=499
    OtherNoncurrentAssets=5788; OtherNoncurrentLiabilities=2566
    Maturity=1000; Dividend=613; DecemberRecordDividend=609
}
# Inputs to P1 in order NA, EMEA, China, APLA, Converse, Global Brand Divisions, Corporate.
$fy26 = @(20511,12572,5847,6243,1174,49,2)
$fy27August = @(5127,3176,1180,1463,263,6,-2)
$fy27 = @(19600,11650,4620,5740,990,50,36)
$fy28 = @{
    A=@(20300,11700,4500,5900,950,50,0)
    B=@(19750,11500,4050,5800,930,50,0)
    C=@(18200,10850,3920,5630,910,40,0)
    D=@(19650,11500,3750,5800,930,50,0)
}
$fy27H2Share = [decimal]0.48
$fy28H1Share = [decimal]0.52
$labels = @('North America','EMEA','Greater China','APLA','Converse','Global Brand Divisions','Corporate')
# Product revenue shares, wholesale revenue shares, and FY26 segment cost anchors, Note 15.
$footwearMix = @(0.668,0.619,0.716,0.659,0.93)
$apparelMix = @(0.285,0.337,0.263,0.305,0.05)
$wholesaleMix = @(0.604,0.634,0.557,0.618,0.63)
$localDemand = @(1730,1286,455,416,95)
$localOverhead = @(2259,1555,993,828,402)
$openingGM = @(0.437,0.404,0.425,0.410,0.382)
$priceOpen = @(@(43,85),@(24,47),@(18,34))
$paceCash = @(300,220,200,160,120,0,0,0,0,0)
$paceRamp = @(0.10,0.18,0.35,0.68,0.88,1,1,1,1,1)
$paceGrossShare = [decimal]0.50
# Circana and JD support a slightly slower early Western unit recovery.
$westernLaunchAdjustment = [decimal](-0.004)
$gmRamp = @(0.00,0.12,0.32,0.56,0.76,0.90,0.90,1,0.97,0.94)
$terminalTaxRamp = @(0,0,0,0,0.25,0.6,1,1,1,1)
$legacyInterest = @(0.031,0.034,0.034,0.037,0.040,0.040,0.041,0.041,0.042,0.042)
$taxCashBenefits = @(35,35,31,25,20,15,10,5,0,0)

# Unit growth before pricing and the inventory cycle. Array entries P2 to P10.
$cases = @{
    A=@{
        West=@(0.015,0.037,0.049,0.049,0.033,0.037,0.029,0.029,0.019)
        China=@(0.010,0.095,0.120,0.115,0.075,0.072,0.062,0.050,0.030)
        APLA=@(0.035,0.046,0.046,0.043,0.038,0.040,0.038,0.030,0.022)
        Converse=@(-0.035,0.01,0.025,0.04,0.025,0.02,0.02,0.02,0.017)
        Price=@(0.007,0.014,0.018,0.018,0.018,0.017,0.017,0.017,0.017)
        GM=@(0.033,0.032,0.048,0.034,0.035); Pace=1150; R=0.145; Capex=0.019; DA=0.0165
        DD=39; ID=106; PD=56; Levy=0; Tax=0.235; Marketing=1.00; Overhead=0.97
    }
    B=@{
        West=@(0.006,0.025,0.039,0.040,0.027,0.024,0.026,0.021,0.017)
        China=@(-0.14,-0.085,-0.027,-0.025,0.005,0.005,0.009,0.009,0.010)
        APLA=@(0.033,0.040,0.047,0.047,0.036,0.037,0.033,0.030,0.021)
        Converse=@(-0.040,0.005,0.020,0.035,0.020,0.018,0.019,0.017,0.015)
        Price=@(0.003,0.010,0.014,0.016,0.017,0.016,0.016,0.016,0.016)
        GM=@(0.029,0.024,-0.008,0.028,0.020); Pace=925; R=0.13; Capex=0.0175; DA=0.016
        DD=40; ID=108; PD=55; Levy=0; Tax=0.24; Marketing=1.00; Overhead=0.97
    }
    C=@{
        West=@(-0.076,-0.043,-0.027,-0.005,0.011,0.015,0.019,0.017,0.013)
        China=@(-0.24,-0.18,-0.10,-0.045,-0.015,0.00,0.012,0.014,0.015)
        APLA=@(-0.007,0.020,0.025,0.032,0.037,0.035,0.035,0.032,0.023)
        Converse=@(-0.060,-0.02,0.00,0.017,0.017,0.019,0.020,0.018,0.013)
        Price=@(-0.020,-0.014,-0.004,0.006,0.012,0.013,0.014,0.014,0.014)
        GM=@(-0.004,-0.006,-0.022,0.015,0.000); Pace=625; R=0; Capex=0.016; DA=0.016
        DD=43; ID=120; PD=51; Levy=0.006; Tax=0.25; Marketing=0.965; Overhead=0.94
    }
    D=@{
        West=@(0.001,0.020,0.037,0.039,0.024,0.021,0.020,0.019,0.015)
        China=@(-0.75,-0.90,-0.60,-0.35,0.00,0.00,0.00,0.00,0.00)
        APLA=@(0.025,0.037,0.044,0.044,0.039,0.037,0.033,0.030,0.020)
        Converse=@(-0.040,0.005,0.020,0.032,0.020,0.018,0.018,0.016,0.015)
        Price=@(0.002,0.008,0.013,0.015,0.016,0.016,0.016,0.016,0.016)
        GM=@(0.026,0.022,-0.06,0.024,0.016); Pace=850; R=0.125; Capex=0.0178; DA=0.016
        DD=41; ID=109; PD=54; Levy=0.002; Tax=0.245; Marketing=0.99; Overhead=0.97
    }
}

# Single-variable overrides used by the evidence screen.
$assumptions = @{
    MarginRecovery=[decimal]0; WestVolume=[decimal]0; ChinaVolume=[decimal]0
    Pace=[decimal]1; G=[decimal]0.030; ROIC=[decimal]0
    Capex=[decimal]0; DA=[decimal]0; WCDays=[decimal]0
    Tax=[decimal]0; Interest=[decimal]0; CashBridge=[decimal]0
    CashMinimum=[decimal]2500; CycleDepth=[decimal]0.061; RealizedPrice=[decimal]0
    ExitCost=[decimal]650; P1Sales=[decimal]0; BrandCosts=[decimal]0
}
foreach ($key in $Override.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown assumption $key" }
    $assumptions[$key] = [decimal]$Override[$key]
}
$rate = $treasury + $premium + $RateChange
$g = $assumptions.G
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) {
    throw 'Decimal and discount-factor check failed.'
}
if ($rate -le $g) { throw 'Terminal growth must be below the discount rate.' }

$minimumCash = $assumptions.CashMinimum
$filedExcess = [decimal]$opening.CashInv - $minimumCash
$latestInvested = [decimal]$opening.Debt + $opening.Equity - $filedExcess
$debtShare = [decimal]$opening.Debt / $latestInvested
$loanShare = $debtShare
if ($NoNewBorrowing) { $loanShare = [decimal]0 }
$excess = $filedExcess - $opening.Maturity - $opening.Dividend - $opening.DecemberRecordDividend + $assumptions.CashBridge
$initialDebt = [decimal]$opening.Debt - $opening.Maturity
$initialAccrual = [decimal]$opening.Accrual - $opening.Dividend
$initialWorking = $minimumCash + $opening.Receivables + $opening.Stock + $opening.OtherCurrent - $opening.Payables - $initialAccrual
$otherNetAssets = [decimal]$opening.Intangibles + $opening.OtherNoncurrentAssets - $opening.OtherNoncurrentLiabilities - $opening.TaxPayable
$leaseNet = [decimal]$opening.LeaseAsset - $opening.LeaseLiability

function Limit-Value([decimal]$value,[decimal]$floor,[decimal]$ceiling) {
    return [math]::Min($ceiling,[math]::Max($floor,$value))
}

$allRows = New-Object 'System.Collections.Generic.List[object]'
$allSegments = New-Object 'System.Collections.Generic.List[object]'
$allDrivers = New-Object 'System.Collections.Generic.List[object]'
$summary = New-Object 'System.Collections.Generic.List[object]'
$terminal = New-Object 'System.Collections.Generic.List[object]'
$stub = New-Object 'System.Collections.Generic.List[object]'

foreach ($id in @('A','B','C','D')) {
    $scenario = $cases[$id]
    $periodStart = [decimal]0
    $p1 = for ($s=0; $s -lt $labels.Count; $s++) {
        $base = ([decimal]$fy27[$s] * $fy27H2Share + [decimal]$fy28[$id][$s] * $fy28H1Share) * (1 + $assumptions.P1Sales)
        $periodStart += $base
        $stub.Add([pscustomobject]@{
            ID=$id; Segment=$labels[$s]; FY26=$fy26[$s]; ActualFY27Q1=$fy27August[$s]
            EstimateFY27Rest=$fy27[$s]-$fy27August[$s]; MidpointFY27=$fy27[$s]
            FY27H2=$fy27[$s]*$fy27H2Share; FY28H1=$fy28[$id][$s]*$fy28H1Share; P1=$base
        })
        $base
    }
    $driverGrid = @{}
    for ($s=0; $s -lt 5; $s++) {
        for ($c=0; $c -lt 3; $c++) {
            $productShare = @([decimal]$footwearMix[$s],[decimal]$apparelMix[$s],(1-[decimal]$footwearMix[$s]-[decimal]$apparelMix[$s]))[$c]
            for ($d=0; $d -lt 2; $d++) {
                $channelShare = @([decimal]$wholesaleMix[$s],(1-[decimal]$wholesaleMix[$s]))[$d]
                $price = [decimal]$priceOpen[$c][$d]
                $driverGrid["$s/$c/$d"] = @{ Price=$price; Units=([decimal]$p1[$s]*$productShare*$channelShare/$price) }
            }
        }
    }
    $debt = $initialDebt
    $working = $initialWorking
    $ppe = [decimal]$opening.PPE
    $discount = [decimal]1
    $pvAnnual = [decimal]0
    $equity = $working + $ppe + $otherNetAssets + $leaseNet - $debt
    $oldTotal = [decimal]0
    $preFade = $null
    $p5Sales = [decimal]0

    for ($y=1; $y -le 10; $y++) {
        $i=$y-1
        $j=$y-2
        $fade = [decimal]$gmRamp[$i]
        $closedSales = New-Object 'decimal[]' 7
        $wholesale = New-Object 'decimal[]' 5
        $actualGrid = @{}
        $trendSales = [decimal]0

        for ($s=0; $s -lt 5; $s++) {
            for ($c=0; $c -lt 3; $c++) {
                for ($d=0; $d -lt 2; $d++) {
                    $cell=$driverGrid["$s/$c/$d"]
                    if ($y -gt 1) {
                        $unitGrowth = switch ($s) {
                            0 { [decimal]$scenario.West[$j] + $assumptions.WestVolume }
                            1 { [decimal]$scenario.West[$j] + $assumptions.WestVolume - [decimal]0.004 }
                            2 {
                                $chinaAdd = $assumptions.ChinaVolume
                                if ($id -eq 'D') { $chinaAdd = [decimal]0 }
                                [decimal]$scenario.China[$j] + $chinaAdd
                            }
                            3 { [decimal]$scenario.APLA[$j] }
                            4 { [decimal]$scenario.Converse[$j] }
                        }
                        if ($s -le 1 -and $y -le 5) { $unitGrowth += $westernLaunchAdjustment }
                        $productUnit = @([decimal]0.002,[decimal]0,[decimal](-0.008))[$c]
                        $channelUnit = @([decimal]0.007,[decimal](-0.008))[$d]
                        if ($y -ge 6) { $channelUnit /= 2 }
                        $cell.Units *= 1 + $unitGrowth + $productUnit + $channelUnit
                        $priceGrowth = [decimal]$scenario.Price[$j] + @([decimal]0.002,[decimal]0,[decimal](-0.002))[$c]
                        if ($s -eq 2 -and ($id -eq 'B' -or $id -eq 'C')) { $priceGrowth -= [decimal]0.006 }
                        $cell.Price *= 1 + $priceGrowth + $assumptions.RealizedPrice
                    }
                    $trendSales += $cell.Units * $cell.Price
                }
            }
        }
        $closedSales[5] = $p1[5] * (1 + [decimal]0.018 * $i)
        $closedSales[6] = $p1[6] * (1 - [decimal]$i / 9)
        $unitMultiplier = [decimal]1
        if ($y -eq 7) {
            $unitMultiplier = ($oldTotal * (1 - $assumptions.CycleDepth) - $closedSales[5] - $closedSales[6]) / $trendSales
        }
        if ($y -eq 8) { $unitMultiplier = [decimal]0.965 }

        for ($s=0; $s -lt 5; $s++) {
            for ($c=0; $c -lt 3; $c++) {
                for ($d=0; $d -lt 2; $d++) {
                    $cell=$driverGrid["$s/$c/$d"]
                    $units = $cell.Units * $unitMultiplier
                    $sales = $units * $cell.Price
                    $closedSales[$s] += $sales
                    if ($d -eq 0) { $wholesale[$s] += $sales }
                    if ($PassThru -eq $false) {
                        $allDrivers.Add([pscustomobject]@{
                            ID=$id; Period=$y; Segment=$labels[$s]; Product=@('Footwear','Apparel','Equipment')[$c]
                            Channel=@('Wholesale','Direct')[$d]; IndexedUnits=$units; AssumedNetPrice=$cell.Price; Revenue=$sales
                        })
                    }
                }
            }
        }

        $salesTotal = [decimal]0
        foreach ($s in $closedSales) { $salesTotal += $s }
        $gross = [decimal]0
        $demand = [decimal]0
        $overhead = [decimal]0
        $fixedEscalator = 1 + [decimal]0.019 * $i
        $pace = [decimal]$scenario.Pace * $assumptions.Pace * [decimal]$paceRamp[$i]
        $grossPace = $pace * $paceGrossShare
        $overheadPace = $pace - $grossPace
        $productSales = $salesTotal - $closedSales[5] - $closedSales[6]
        $cycleProvision = [decimal]0
        if ($y -eq 7) { $cycleProvision = [decimal]0.0172 * $assumptions.CycleDepth / [decimal]0.061 }
        if ($y -eq 8) { $cycleProvision = [decimal]0.004 }

        for ($s=0; $s -lt 5; $s++) {
            $sales = $closedSales[$s]
            $gMargin = [decimal]$openingGM[$s] + ([decimal]$scenario.GM[$s] + $assumptions.MarginRecovery) * $fade
            $dutyAndFreight = [decimal]0.055 + [decimal]$scenario.Levy * $fade
            $gMargin -= $cycleProvision + [decimal]$scenario.Levy * $fade
            $gMargin += ([decimal]$wholesaleMix[$s] - $wholesale[$s]/$sales) * [decimal]0.075
            $gMargin += $grossPace / $productSales
            $regionDemand = $sales * [decimal]$localDemand[$s] / [decimal]$fy26[$s] * [decimal]$scenario.Marketing
            $regionFixed = [decimal]$localOverhead[$s] * [decimal]0.48 * $fixedEscalator * [decimal]$scenario.Overhead
            if ($s -eq 2 -and $id -eq 'C') {
                $regionFixed *= 1 - [decimal]0.40 * $fade
            }
            if ($s -eq 2 -and $id -eq 'D') {
                $regionFixed *= Limit-Value ($sales / [decimal]$p1[$s] + [decimal]0.10 * (1-$fade)) ([decimal]0.015) 1
            }
            $regionOverhead = $regionFixed + $sales * [decimal]$localOverhead[$s] / [decimal]$fy26[$s] * [decimal]0.52
            $gross += $sales * $gMargin
            $demand += $regionDemand
            $overhead += $regionOverhead
            $allSegments.Add([pscustomobject]@{
                ID=$id; Period=$y; Segment=$labels[$s]; Sales=$sales; Wholesale=$wholesale[$s]; Direct=$sales-$wholesale[$s]
                LandedCost=$sales*(1-$gMargin); ProductAndOtherCost=$sales*(1-$gMargin-$dutyAndFreight-$cycleProvision)
                DutiesAndFreight=$sales*$dutyAndFreight; InventoryProvision=$sales*$cycleProvision
                Gross=$sales*$gMargin; Demand=$regionDemand
                Overhead=$regionOverhead; EBIT=$sales*$gMargin-$regionDemand-$regionOverhead
            })
        }
        $activity = $salesTotal / [decimal]42686
        $gbGross = $closedSales[5] - ([decimal]600 * $fixedEscalator * ([decimal]0.75 + [decimal]0.25 * $activity))
        $gbDemand = [decimal]763 * ([decimal]0.62*$fixedEscalator+[decimal]0.38*$activity)
        $gbOverhead = [decimal]3070 * ([decimal]0.68*$fixedEscalator+[decimal]0.32*$activity) - $overheadPace * [decimal]0.57
        $corpGross = $closedSales[6]
        $corpDemand = [decimal]9 * $activity
        $corpOverhead = ([decimal]1930 + $assumptions.BrandCosts * $fade) * ([decimal]0.77*$fixedEscalator+[decimal]0.23*$activity) - $overheadPace * [decimal]0.43
        $gross += $gbGross + $corpGross
        $demand += $gbDemand + $corpDemand
        $overhead += $gbOverhead + $corpOverhead
        $allSegments.Add([pscustomobject]@{
            ID=$id; Period=$y; Segment=$labels[5]; Sales=$closedSales[5]; Wholesale=$null; Direct=$null
            LandedCost=$closedSales[5]-$gbGross; ProductAndOtherCost=$closedSales[5]-$gbGross
            DutiesAndFreight=0; InventoryProvision=0; Gross=$gbGross; Demand=$gbDemand; Overhead=$gbOverhead; EBIT=$gbGross-$gbDemand-$gbOverhead
        })
        $allSegments.Add([pscustomobject]@{
            ID=$id; Period=$y; Segment=$labels[6]; Sales=$closedSales[6]; Wholesale=$null; Direct=$null
            LandedCost=0; ProductAndOtherCost=0; DutiesAndFreight=0; InventoryProvision=0
            Gross=$corpGross; Demand=$corpDemand; Overhead=$corpOverhead; EBIT=$corpGross-$corpDemand-$corpOverhead
        })

        $normalizedEBIT = $gross - $demand - $overhead
        $capRate = [decimal]$scenario.Capex + $assumptions.Capex
        $daRate = [decimal]$scenario.DA + $assumptions.DA
        if ($y -lt 5) { $capRate += [decimal]0.0015 * (5 - $y) / 4 }
        if ($id -eq 'D' -and $y -ge 2 -and $y -le 4) { $capRate += [decimal]0.003 }
        $wcPremium = [decimal]0
        if ($y -eq 7) { $wcPremium = [decimal]13 }
        if ($y -eq 8) { $wcPremium = [decimal]5 }
        $cost = $salesTotal - $gross
        $stockDays = [decimal]$scenario.ID + $wcPremium + $assumptions.WCDays
        if ($y -le 3) { $stockDays += (4-$y) * 3 }
        $receivables = $salesTotal * [decimal]$scenario.DD / 365
        $inventory = $cost * $stockDays / 365
        $payables = $cost * [decimal]$scenario.PD / 365
        $otherCurrent = $salesTotal * [decimal]0.046
        $operatingAccruals = $salesTotal * [decimal]0.105
        $requiredCash = $minimumCash * $activity
        $workingNext = $requiredCash + $receivables + $inventory + $otherCurrent - $payables - $operatingAccruals

        if ($y -eq 8) {
            $preFade = @{ Margin=$normalizedEBIT/$salesTotal; Capex=$capRate; DA=$daRate; Working=$workingNext/$salesTotal }
        }
        $ratioAdjustment = [decimal]0
        if ($HoldRatios -and $y -gt 8) {
            $normalizedEBIT = $salesTotal * $preFade.Margin
            $capRate = $preFade.Capex
            $daRate = $preFade.DA
            $ratioAdjustment = $salesTotal * $preFade.Working - $workingNext
            $workingNext += $ratioAdjustment
        }
        $capex = $salesTotal * $capRate
        $da = $salesTotal * $daRate
        $wc = $workingNext - $working
        $working = $workingNext
        $otherReinvestment = [decimal]0
        $investment = $capex - $da + $wc + $otherReinvestment
        $netBorrow = $loanShare * $investment

        $cashPace = [decimal]$paceCash[$i]
        $exitCash = [decimal]0
        if ($id -eq 'D' -and $y -eq 2) { $exitCash = $assumptions.ExitCost * [decimal]0.65 }
        if ($id -eq 'D' -and $y -eq 3) { $exitCash = $assumptions.ExitCost * [decimal]0.35 }
        $interestRate = [decimal]$legacyInterest[$i] + $assumptions.Interest
        if ($id -eq 'C') { $interestRate += [decimal]0.004 }
        if ($id -eq 'D') { $interestRate += [decimal]0.002 }
        $interest = $debt * $interestRate
        $taxRate = [decimal]0.213 + ([decimal]$scenario.Tax + $assumptions.Tax - [decimal]0.213) * [decimal]$terminalTaxRamp[$i]
        $pretax = $normalizedEBIT - $interest
        $cashTax = [math]::Max([decimal]0,($pretax * $taxRate - [decimal]$taxCashBenefits[$i]))
        $normalNI = $pretax - $cashTax
        $chargeNet = $cashPace * (1-$taxRate) + $exitCash
        $ownerEarnings = $normalNI - $chargeNet
        $ownerCF = $ownerEarnings - $investment + $netBorrow
        $discount *= 1 + $rate
        $pv = $ownerCF / $discount
        $pvAnnual += $pv

        $openingDebt = $debt
        $debt += $netBorrow
        $ppe += $capex - $da
        $leaseAsset = [decimal]$opening.LeaseAsset * $activity
        $leaseLiability = $leaseAsset - $leaseNet
        $assets = $requiredCash + $receivables + $inventory + $otherCurrent + $ppe + $leaseAsset + $opening.Intangibles + $opening.OtherNoncurrentAssets
        $liabilities = $payables + $operatingAccruals + $leaseLiability + $opening.OtherNoncurrentLiabilities + $opening.TaxPayable
        $equity += $ownerEarnings - $ownerCF
        $capital = $assets + $ratioAdjustment - $liabilities
        $balance = $capital - $debt - $equity
        if ([decimal]::Round($balance, 6) -ne [decimal]0) { throw "$id period $y operating balance-sheet mismatch $balance" }
        $totalGrowth = [decimal]0
        if ($y -gt 1) { $totalGrowth = $salesTotal / $oldTotal - 1 }
        $allRows.Add([pscustomobject]@{
            ID=$id; Period=$y; Ends=$valuationDate.AddYears($y).ToString('yyyy-MM-dd')
            Revenue=$salesTotal; Growth=$totalGrowth; Gross=$gross; Demand=$demand; Overhead=$overhead
            OpIncome=$normalizedEBIT; OpMargin=$normalizedEBIT/$salesTotal
            PaceGrossSavings=$grossPace; PaceOverheadSavings=$overheadPace
            PaceCost=$cashPace; ChinaExit=$exitCash; AllInEBIT=$normalizedEBIT-$cashPace-$exitCash
            SBCEmbedded=$salesTotal*[decimal]0.0155; Interest=$interest; CashTax=$cashTax
            NormNI=$normalNI; NICommon=$ownerEarnings
            DA=$da; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$otherReinvestment
            NetInvestment=$investment; NetBorrow=$netBorrow; OwnerCF=$ownerCF; PV=$pv
            Cash=$requiredCash; Receivables=$receivables; Inventory=$inventory; OtherCurrent=$otherCurrent
            PPE=$ppe; IdentifiableAndGoodwill=$opening.Intangibles; OtherNoncurrentAssets=$opening.OtherNoncurrentAssets
            LeaseAssets=$leaseAsset; Payables=$payables; Accruals=$operatingAccruals; LeaseLiabilities=$leaseLiability
            OtherNoncurrentLiabilities=$opening.OtherNoncurrentLiabilities; TaxPayable=$opening.TaxPayable
            WorkingCapital=$working; InvestedCapital=$capital; Assets=$assets+$ratioAdjustment
            OperatingLiabilities=$liabilities; OpeningDebt=$openingDebt; ClosingDebt=$debt; Equity=$equity; BalanceDiff=$balance
        })
        if ($y -eq 5) { $p5Sales=$salesTotal }
        $oldTotal = $salesTotal
    }
    $last = $allRows[$allRows.Count-1]
    $R = [decimal]$scenario.R + $assumptions.ROIC
    if ($scenario.R -eq 0) { $R = $rate }
    $terminalSales = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalSales * $last.OpMargin
    $terminalInterest = $last.ClosingDebt * $interestRate
    $terminalNOPAT = $terminalEBIT * (1-$taxRate)
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1-$taxRate)
    $terminalNet = $g / $R * $terminalNOPAT
    $terminalBorrow = $loanShare * $terminalNet
    $terminalCF = $terminalNI - $terminalNet + $terminalBorrow
    $terminalValue = $terminalCF / ($rate - $g)
    $pvTerminal = $terminalValue / $discount
    $equityPV = $pvAnnual+$pvTerminal+$excess
    $unfloored = $equityPV / $shares
    $value = [math]::Max([decimal]0,$unfloored)
    $terminal.Add([pscustomobject]@{
        ID=$id; Rate=$rate; G=$g; R=$R; ReinvestmentRate=$g/$R; Sales=$terminalSales
        EBIT=$terminalEBIT; NOPAT=$terminalNOPAT; Interest=$terminalInterest; NetIncome=$terminalNI
        NetInvestment=$terminalNet; NetBorrow=$terminalBorrow; OwnerCF=$terminalCF; Value=$terminalValue; PV=$pvTerminal
    })
    $summary.Add([pscustomobject]@{
        ID=$id; Name=$name[$id]; Probability=$probability[$id]; P1=$periodStart; P5=$p5Sales; P10=$last.Revenue
        P5Gap=$p5Sales/[decimal]$sizes[$id][0]-1; P10Gap=$last.Revenue/[decimal]$sizes[$id][1]-1
        P10Margin=$last.OpMargin; P10Growth=$last.Growth; PVAnnual=$pvAnnual; PVTerminal=$pvTerminal
        Excess=$excess; EquityPV=$equityPV; Unfloored=$unfloored; PerShare=$value; Weighted=$value*$probability[$id]
    })
}

# Distress in P5, millions. These are stressed realizations, without a separate surplus cash addback.
$recoveries = [ordered]@{ ResidualCash=600; Receivables=2400; Inventory=2400; PPE=2000; BrandAndOther=1800 }
$claims = [ordered]@{ AdministrationAndPriority=850; SecuredAndUnsecuredDebt=8200; TradeAndAccruals=5400; LeaseAndContractClaims=1500 }
$deficit = [decimal]0
foreach ($n in $recoveries.Values) { $deficit += $n }
foreach ($n in $claims.Values) { $deficit -= $n }
$distressDiscount = [decimal]1
for ($y=1; $y -le 5; $y++) { $distressDiscount *= 1+$rate }
$unflooredDistress=$deficit/$distressDiscount/$shares
$distress=[math]::Max([decimal]0,$unflooredDistress)
$summary.Add([pscustomobject]@{ ID='E'; Name=$name.E; Probability=$probability.E; P1=$null; P5=$null; P10=$null
    P5Gap=$null; P10Gap=$null; P10Margin=$null; P10Growth=$null; PVAnnual=0; PVTerminal=0; Excess=0
    EquityPV=0; Unfloored=$unflooredDistress; PerShare=$distress; Weighted=$distress*$probability.E
})
$total = [decimal]0
$sumWeight=[decimal]0
foreach ($item in $summary) {
    $total += $item.Weighted
    $sumWeight += $item.Probability
}
if ($sumWeight -ne 1) { throw 'Probabilities must sum to one.' }

$result = [pscustomobject]@{
    Date=$valuationDate; Rate=$rate; Treasury=$treasury; ERP=$premium; Shares=$shares; Excess=$excess
    DebtShare=$debtShare; LatestInvested=$latestInvested; InitialDebt=$initialDebt; InitialWorking=$initialWorking
    Summary=$summary; Rows=$allRows; Segments=$allSegments; Terminal=$terminal; Weighted=$total; Stub=$stub
    DistressRecoveries=$recoveries; DistressClaims=$claims; DistressDeficit=$deficit
}
if ($PassThru) { return $result }

$allRows | Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
$allSegments | Export-Csv (Join-Path $PSScriptRoot '02-model-segments.csv') -NoTypeInformation
$allDrivers | Export-Csv (Join-Path $PSScriptRoot '02-model-unit-drivers.csv') -NoTypeInformation
$stub | Export-Csv (Join-Path $PSScriptRoot '02-model-stub.csv') -NoTypeInformation
$terminal | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
$summary | Export-Csv (Join-Path $PSScriptRoot '02-model-summary.csv') -NoTypeInformation
$result | Select-Object Date,Rate,Treasury,ERP,Shares,Excess,DebtShare,LatestInvested,InitialDebt,InitialWorking,Weighted,DistressDeficit | Format-List
$summary | Format-Table ID,P1,P5,P10,P10Margin,PVAnnual,PVTerminal,PerShare -AutoSize


