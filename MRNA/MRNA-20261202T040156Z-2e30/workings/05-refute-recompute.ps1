$ErrorActionPreference = 'Stop'

# USD millions, millions of shares and vaccine doses, thousands of oncology courses.
$valuationDate = [datetime]'2026-12-01'
$rate = [decimal]0.0506 + [decimal]0.0462
$growth = [decimal]0.025
$shares = [decimal]404620975 / 1000000 + 24
$reserve = [decimal]600
$federalRate = [decimal]0.21
$otherTaxRate = [decimal]0.04
$nolUsage = [decimal]0.80
$eligibleLosses = [decimal]0.75
$openingNol = [decimal]5200
$openingCredits = [decimal]75
$openingInterestCarry = [decimal]0
$atiShare = [decimal]0.30
$baseTermRate = [decimal]0.0848
$contractChange = [datetime]'2026-11-09'
$lastDraw = [datetime]'2029-11-24'
$termMaturity = [datetime]'2031-11-24'
$noteMaturity = [datetime]'2032-03-01'
$firstDrawCommitment = [decimal]400
$undrawnAll = [decimal]900
$newFinancingFee = [decimal]0.01
$openingCapitalPayables = [decimal]32

# Re-entered reported history. Columns are FY2025, 9M2026, 9M2025.
# Positive WC inputs here denote cash released, as presented in the filings.
$history = [ordered]@{
    Revenue = @(1944,1847,1266); Vaccine = @(1818,1719,1172); Other = @(126,128,94)
    Costs = @(868,1366,416); RD = @(3132,1883,2357); SGA = @(1018,671,710)
    EBIT = @(-3074,-2073,-2217); NI = @(-2822,-1963,-1996); DA = @(215,190,148)
    SBC = @(483,351,370); CFO = @(-1873,-2715,-2803)
    Capex = @(192,146,153); BoughtIntangibles = @(10,74,10); Acquisitions = @(0,0,0)
    ARrelease = @(156,-1184,-703); InventoryRelease = @(-34,-159,-213)
    PrepaidRelease = @(153,-28,-84); PayableRelease = @(-92,-32,-114)
    AccruedRelease = @(-2,35,-196); DeferredRelease = @(41,160,108)
}
$q3Sales = [decimal]1313
$q3Costs = [decimal]318
$q3Rd = [decimal]583
$q3Sga = [decimal]282

# Reclassified September balance sheet, contract debt and timing of the Q4 stub.
$cash = 1195 + 3976 + 2805
$financialReceivable = 45
$quotedEquities = 2
$taxPayableNet = 258 - 161 - 40
$bookEquity = 6837
$carryingDebt = 591 + 2958
$openingTerm = [decimal]600
$openingNotes = [decimal]3000
$financeLeaseQ3 = [decimal]27
$taxAsset = 82
$restrictedCash = 1
$financialExcessSeptember = $cash - $reserve + $financialReceivable + $quotedEquities - $taxPayableNet
$wcSeptember = (1367 + 313 + 408 + 69 + 87) - (259 + 1395 + 268 + 56 + 139)
$fixedSeptember = (2036 + 102) + (52 + 687 - 653 + 43 - 2 - 1 - 27)
$capitalQ3 = $reserve + $wcSeptember + $fixedSeptember
$grossDebtQ3 = $openingTerm + $openingNotes + $financeLeaseQ3
$debtShare = $grossDebtQ3 / $capitalQ3

# P1 covers December 2026 and January through November 2027. Preserve the
# rounded FY26 guidance midpoint and Model's intra-quarter timing judgments.
$fy26 = @{ R = 2333; Costs = 1700; RD = 2700; SGA = 1000; Capex = 200 }
$december = @{ Vaccine = 125; Other = 12; Costs = 110; DA = 23; SBC = 40; Tax = 4; Lease = 4; Interest = 4; Yield = 21; WCRelease = 381 }
$octNov = @{ DA = 45; Tax = 8; Lease = 5; Interest = 10; Yield = 42; WCRelease = 795 }
$janNov = @{ Doses = 42.5; Price = 56; Other = 175; Costs = 885; RD = 2525; SGA = 950; DA = 217; SBC = 430; Capex = 205; Tax = 31 }
$decRd = ([decimal]$fy26.RD - $history.RD[1]) / 3
$decSga = ([decimal]$fy26.SGA - $history.SGA[1]) / 3
$decCapex = ([decimal]$fy26.Capex - $history.Capex[1]) / 3
$decEbit = $december.Vaccine + $december.Other - $december.Costs - $decRd - $decSga
$q4Ebit = ($fy26.R - $history.Revenue[1]) - ($fy26.Costs - $history.Costs[1]) -
    ($fy26.RD - $history.RD[1]) - ($fy26.SGA - $history.SGA[1])
$onCapex = $decCapex * 2
$stub = $q4Ebit - $decEbit + $octNov.DA - $onCapex - $octNov.Tax -
    $octNov.Lease - $octNov.Interest + $octNov.Yield + $octNov.WCRelease
$decCash = $decEbit + $december.DA - $decCapex - $december.Tax -
    $december.Lease - $december.Interest + $december.Yield + $december.WCRelease
$excess = $financialExcessSeptember + $stub
$openingWc = $wcSeptember - $octNov.WCRelease
$openingFixed = $fixedSeptember + $onCapex - $octNov.DA
$openingLease = $financeLeaseQ3 - $octNov.Lease

# Commercial paths from Weigh, Model and Reinforce. The stored oncology
# margins are repurposed only to derive original manufacturing cost per course.
$newPrice = [decimal]150000
$originalPrice = [decimal]170000
$split = [decimal]0.50
$oncWc = [decimal]0.12
$earlyLaunchCapex = [decimal]25
$core = @{
    Doses = @(0,47,49,50,51,50,48,45.3,44,45); Price = @(0,56,56,56,56,56,55,55,55,55)
    Other = @(0,190,190,190,190,170,168,167.5,167.5,175)
    GM = @(0,.650,.660,.665,.660,.650,.640,.625,.615,.605)
    WC = @(-.270,-.270,-.260,-.250,-.240,-.230,-.210,-.200,-.200,-.200)
}
$erosion = @{
    Doses = @(0,42.5,40,36.7,33,31,25,22.5,22.5,23); Price = @(0,55,55,55,55,55,55,55,55,55)
    Other = @(0,165,150,155,150,115,130,110,100,100)
    GM = @(0,.605,.580,.560,.545,.525,.500,.510,.520,.520)
    WC = @(-.270,-.250,-.220,-.180,-.150,-.120,-.080,-.060,-.057,-.055)
}
$mel = @(.4,2.5,7,11.5,16,19,21.5,22.5,23.4,24)
$lung = @(0,0,0,0,8.5,19,31,39,42.2,44)
$zeros = @(0,0,0,0,0,0,0,0,0,0)
$melMargin = @(.31,.46,.54,.59,.62,.63,.63,.615,.605,.60)
$lungMargin = @(0,0,0,0,.48,.55,.60,.63,.63,.625)
$inputs = [ordered]@{
    A = @{
        Weight = .30; Resp = $core; Mel = $mel; Lung = $lung; Draw = $true; Claim = 0
        RD = @(0,2800,2780,2750,2640,2375,2160,2070,2120,2200); SGA = @(0,1080,1120,1150,1210,1300,1350,1320,1450,1500)
        SBC = @(0,480,485,490,500,510,520,535,550,565); DA = @(0,245,265,285,310,335,350,360,370,380)
        Capex = @(0,310,390,450,525,600,660,690,665,625); Other = @(10,20,25,35,55,40,35,25,25,20)
        TaxFloor = @(35,32,28,26,24,22,20,20,20,20); RefiTerm = .080; RefiNote = .0725; TermPay = 0; NotePay = 0
    }
    B = @{
        Weight = .35; Resp = $core; Mel = $mel; Lung = $zeros; Draw = $true; Claim = 0
        RD = @(0,2420,2300,2100,1530,1340,1280,1130,1160,1190); SGA = @(0,1080,1090,1050,1000,970,950,910,925,945)
        SBC = @(0,450,420,390,360,330,320,310,315,320); DA = @(0,243,250,255,255,245,231,220,215,215)
        Capex = @(0,285,320,360,365,355,345,350,345,340); Other = @(10,15,25,30,25,20,15,15,10,10)
        TaxFloor = @(35,32,28,26,24,22,20,20,20,20); RefiTerm = .085; RefiNote = .0775; TermPay = 0; NotePay = 0
    }
    C = @{
        Weight = .20; Resp = $core; Mel = $zeros; Lung = $zeros; Draw = $true; Claim = 0
        RD = @(0,1820,1200,840,750,685,640,600,625,650); SGA = @(0,910,770,670,625,600,560,535,540,555)
        SBC = @(0,380,305,250,225,210,200,195,195,195); DA = @(0,220,205,185,175,160,150,145,142,140)
        Capex = @(0,175,175,185,195,200,205,210,212,215); Other = @(5,5,10,12,10,8,8,6,6,5)
        TaxFloor = @(35,30,25,20,17,15,15,15,15,15); RefiTerm = .090; RefiNote = .0825; TermPay = 0; NotePay = 1500
    }
    D = @{
        Weight = .10; Resp = $erosion; Mel = $zeros; Lung = $zeros; Draw = $false; Claim = 1300
        RD = @(0,1800,1150,700,520,455,420,345,365,370); SGA = @(0,905,715,545,460,400,325,260,265,270)
        SBC = @(0,350,270,200,170,145,130,120,120,120); DA = @(0,218,190,150,115,90,68,58,51,50)
        Capex = @(0,160,110,88,80,70,60,60,62,65); Other = @(0,0,-120,0,-90,0,-70,0,0,0)
        TaxFloor = @(35,27,20,16,12,10,10,10,10,10); RefiTerm = .095; RefiNote = .10; TermPay = 200; NotePay = 3000
    }
}
$recovery = @{ Weight = [decimal]0.05; Period = 5; Cash = 600; Assets = 900; WC = 200; Claims = 250; Litigation = 1300 }
$weighTargets = @{ A = @(5300,8400); B = @(4500,4700); C = @(3000,2650); D = @(2000,1400) }

# Set a flag to false to replay the impact of that finding without changing other inputs.
$approved = @{
    Contract = $true; AssetSweep = $true; InterestTax = $true
    SharedClaim = $true; LoanEligibility = $true; CapitalPayables = $true
}

function Discount([decimal]$R, [int]$Year) {
    $factor = [decimal]1
    for ($i = 1; $i -le $Year; $i++) { $factor *= 1 + $R }
    $factor
}

if (([decimal]121 / (Discount .10 2)) -ne 100) { throw 'Discount test failed.' }
if ($capitalQ3 -ne ($bookEquity + $carryingDebt + $financeLeaseQ3 - $financialExcessSeptember - $taxAsset - $restrictedCash)) {
    throw 'Reclassified balance sheet does not reconcile.'
}

function AmountExtant([datetime]$Start, [datetime]$End, [datetime]$First, [datetime]$Last) {
    if ($Start -lt $First) { $Start = $First }
    if ($End -gt $Last) { $End = $Last }
    [math]::Max(0, ($End - $Start).Days)
}

function Federal([decimal]$TaxBase, [decimal]$Loss, [decimal]$Credit) {
    $lossUsed = [math]::Min($Loss, [math]::Max([decimal]0, $TaxBase) * $nolUsage)
    $levy = $federalRate * [math]::Max([decimal]0, $TaxBase - $lossUsed)
    $creditUsed = [math]::Min($Credit, $levy / 2)
    @{
        Levy = $levy - $creditUsed
        Loss = $Loss - $lossUsed + $eligibleLosses * [math]::Max([decimal]0, -$TaxBase)
        Credit = $Credit - $creditUsed
    }
}

function InterestForTax([decimal]$Ebit, [decimal]$Da, [decimal]$BusinessInterest, [decimal]$Carry) {
    $maximum = $atiShare * [math]::Max([decimal]0, $Ebit + $Da)
    $deducted = [math]::Min($maximum, $BusinessInterest + $Carry)
    @{ Adjustment = $BusinessInterest - $deducted; Carry = $Carry + $BusinessInterest - $deducted }
}

function AuditCase([string]$Id, [decimal]$R, [hashtable]$Fix, [switch]$NoDraw, [switch]$PreFade) {
    $c = $inputs[$Id]
    $term = $openingTerm
    $notes = $openingNotes
    $lease = $openingLease
    $equity = $reserve + $openingWc + $openingFixed - $term - $notes - $lease
    $wc = $openingWc
    $fixed = $openingFixed
    if ($Fix.CapitalPayables) {
        # Remove unpaid capex from operating WC and net it against the opening
        # capital asset. Forecast capex continues to be cash purchases.
        $wc += $openingCapitalPayables
        $fixed -= $openingCapitalPayables
    }
    $nol = $openingNol
    $credit = $openingCredits
    $carry = $openingInterestCarry
    $usedCredit = [decimal]0
    $availableLiquidity = $excess
    $trough = $availableLiquidity
    $presentForecast = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $start = $valuationDate.AddYears($i)
        $end = $valuationDate.AddYears($year)
        $rd = [decimal]$c.RD[$i]
        $sga = [decimal]$c.SGA[$i]
        $da = [decimal]$c.DA[$i]
        $sbc = [decimal]$c.SBC[$i]
        $capex = [decimal]$c.Capex[$i]
        $otherInv = [decimal]$c.Other[$i]
        $respSales = [decimal]$c.Resp.Doses[$i] * [decimal]$c.Resp.Price[$i] + [decimal]$c.Resp.Other[$i]
        $respCost = $respSales * (1 - [decimal]$c.Resp.GM[$i])
        if ($year -eq 1) {
            $respSales = $december.Vaccine + [decimal]$janNov.Doses * $janNov.Price + $december.Other + $janNov.Other
            $respCost = [decimal]$december.Costs + $janNov.Costs
            $rd = $decRd + $janNov.RD
            $sga = $decSga + $janNov.SGA
            $da = [decimal]$december.DA + $janNov.DA
            $sbc = [decimal]$december.SBC + $janNov.SBC
            $capex = $decCapex + $janNov.Capex
            if ($c.Mel[$i] -gt 0) { $capex += $earlyLaunchCapex }
        }
        $melUnits = [decimal]$c.Mel[$i]
        $lungUnits = [decimal]$c.Lung[$i]
        $melSales = $melUnits * $newPrice * $split / 1000
        $lungSales = $lungUnits * $newPrice * $split / 1000
        $oncCost = $split * $originalPrice / 1000 *
            ($melUnits * (1 - [decimal]$melMargin[$i]) + $lungUnits * (1 - [decimal]$lungMargin[$i]))
        $sales = $respSales + $melSales + $lungSales
        $gross = $sales - $respCost - $oncCost
        $ebit = $gross - $rd - $sga
        $nextWc = $respSales * [decimal]$c.Resp.WC[$i] + ($melSales + $lungSales) * $oncWc
        if ($PreFade -and $year -gt 8) {
            $anchor = $rows[7]
            $scale = $sales / $anchor.Sales
            $ebit = $anchor.EBIT * $scale
            $capex = $anchor.Capex * $scale
            $da = $anchor.DA * $scale
            $nextWc = $anchor.WC * $scale
        }
        $wcInvestment = $nextWc - $wc
        $investment = $capex - $da + $wcInvestment + $otherInv

        $additional = [decimal]0
        if ($c.Draw -and !$NoDraw -and $year -le 3) {
            $facility = $firstDrawCommitment
            if ($Fix.LoanEligibility) { $facility = $undrawnAll }
            $additional = [math]::Min($facility - $usedCredit, [math]::Max([decimal]0, $investment * $debtShare))
            if ($Fix.Contract) {
                if ($usedCredit -eq 0) {
                    $additional = [math]::Floor($additional)
                    if ($additional -lt 10) { $additional = 0 }
                } else {
                    $additional = [math]::Floor($additional * 2) / 2
                    if ($additional -lt 5) { $additional = 0 }
                }
            }
        }
        $fee = [decimal]0
        $daysOnDrawInterest = 0
        if ($year -le 3) {
            $fee = ($undrawnAll - $usedCredit) * ([decimal]$year * [decimal]0.005)
            if ($Fix.Contract) {
                $anniversary1 = $contractChange.AddYears(1).AddDays(1)
                $anniversary2 = $contractChange.AddYears(2).AddDays(1)
                $exposure = (AmountExtant $start $end $contractChange $anniversary1) * [decimal]0.005 +
                    (AmountExtant $start $end $anniversary1 $anniversary2) * [decimal]0.010 +
                    (AmountExtant $start $end $anniversary2 $lastDraw) * [decimal]0.015
                $fee = ($undrawnAll - $usedCredit) * $exposure / 360
                if ($year -eq 3) {
                    # Draw before the November 24 termination, with cash discounted at year-end.
                    $daysOnDrawInterest = ($end - $lastDraw.AddDays(-1)).Days
                    $fee -= $additional * [decimal]0.015 / 360
                }
            }
        }
        $usedCredit += $additional

        $sweep = [decimal]0
        if ($Fix.AssetSweep -and $Id -eq 'D' -and $year -le 5 -and $otherInv -lt 0) {
            # Assumes covered dispositions, no lender waiver, and permanent withdrawal from this capacity.
            $sweep = [math]::Max([decimal]0, -$otherInv - [math]::Max([decimal]5, $sales * [decimal]0.0025))
        }
        $freshTerm = [decimal]$c.RefiTerm
        $freshNote = [decimal]$c.RefiNote
        $termPay = [decimal]0
        $notePay = [decimal]0
        $cashInterest = $term * $baseTermRate
        $days = [decimal]($end - $start).Days
        if ($Fix.Contract -and $year -lt 5) { $cashInterest *= $days / 360 }
        $costOfRefi = [decimal]0
        if ($year -eq 5) {
            $termPay = [math]::Max([decimal]0, $term - $sweep - ($openingTerm - [decimal]$c.TermPay + $usedCredit))
            $replacement = $term - $sweep - $termPay
            $costOfRefi = $replacement * $newFinancingFee
            if ($Fix.Contract) {
                $newDays = [decimal]($end - $termMaturity).Days
                $cashInterest = $term * $baseTermRate * ($days - $newDays) / 360 +
                    $replacement * $freshTerm * $newDays / $days
            }
        }
        if ($year -gt 5) { $cashInterest = $term * $freshTerm }
        if ($year -eq 6) {
            $notePay = [decimal]$c.NotePay
            $partYear = [decimal]0.75
            if ($Fix.Contract) { $partYear = [decimal]($end - $noteMaturity).Days / ($end - $start).Days }
            $cashInterest += ($notes - $notePay) * $freshNote * $partYear
            $costOfRefi += ($notes - $notePay) * $newFinancingFee
        }
        if ($year -gt 6) { $cashInterest += $notes * $freshNote }
        if ($year -eq 1) { $cashInterest += 1 }
        $cashInterest += $additional * $baseTermRate * $daysOnDrawInterest / 360
        $interestAndFees = $cashInterest + $fee + $costOfRefi
        $bookPretax = $ebit - $interestAndFees
        $fedPretax = $bookPretax
        if ($Fix.InterestTax) {
            $deduction = InterestForTax $ebit $da $cashInterest $carry
            $fedPretax += $deduction.Adjustment
            $carry = $deduction.Carry
        }
        if ($year -gt 7) { $credit = 0 }
        $fedTax = Federal $fedPretax $nol $credit
        $nol = $fedTax.Loss
        $credit = $fedTax.Credit
        $tax = $fedTax.Levy + [math]::Max([decimal]$c.TaxFloor[$i], $otherTaxRate * $bookPretax)
        if ($year -eq 1) { $tax = $fedTax.Levy + $december.Tax + $janNov.Tax }
        $income = $bookPretax - $tax

        $financing = $additional - $sweep - $termPay - $notePay - $lease
        $claim = [decimal]0
        if ($year -eq 1 -and !$Fix.SharedClaim) { $claim = [decimal]$c.Claim }
        $directCash = $income + $da - $capex - $wcInvestment - $otherInv + $financing - $claim
        $fixed += $capex + $otherInv - $da
        $wc = $nextWc
        $term += $additional - $sweep - $termPay
        $notes -= $notePay
        $debt = $term + $notes
        $lease = 0
        $capital = $reserve + $wc + $fixed
        $priorEquity = $equity
        $equity = $capital - $debt
        $equityCash = $income - $claim + $priorEquity - $equity
        if ([math]::Abs($directCash - $equityCash) -gt [decimal]0.000001 -or $fixed -lt 0 -or
            $term -lt 0 -or $notes -lt 0) { throw "Balance and owner cash check failed in $Id year $year. Direct $directCash, equity $equityCash, prior equity $priorEquity, ending equity $equity, fixed $fixed, debt $debt." }
        $pv = $equityCash / (Discount $R $year)
        $presentForecast += $pv
        $availableLiquidity += $equityCash
        $trough = [math]::Min($trough, $availableLiquidity)
        $rows.Add([pscustomobject]@{
            P = $year; Sales = $sales; Gross = $gross; RD = $rd; SGA = $sga; SBC = $sbc; EBIT = $ebit
            Interest = $interestAndFees; Fee = $fee; Tax = $tax; NI = $income; DA = $da; Capex = $capex
            DeltaWC = $wcInvestment; Other = $otherInv; Investment = $investment; Draw = $additional
            Sweep = $sweep; TermPay = $termPay; Borrowing = $financing; Claim = $claim; Cash = $equityCash; PV = $pv
            WC = $wc; Fixed = $fixed; Debt = $debt; Equity = $equity; NOL = $nol; InterestCarry = $carry
        })
    }
    $last = $rows[9]
    $risk = $R
    $terminalRevenue = $last.Sales * (1 + $growth)
    $terminalEbit = $last.EBIT * (1 + $growth)
    $terminalDa = $last.DA * (1 + $growth)
    $terminalInterest = $term * [decimal]$c.RefiTerm + $notes * [decimal]$c.RefiNote
    $terminalBook = $terminalEbit - $terminalInterest
    $terminalFederal = $terminalBook
    if ($Fix.InterestTax) {
        $normalized = InterestForTax $terminalEbit $terminalDa $terminalInterest 0
        $terminalFederal += [math]::Max([decimal]0, $normalized.Adjustment)
    }
    $terminalState = [math]::Max([decimal]$c.TaxFloor[9] * (1 + $growth), $terminalBook * $otherTaxRate)
    $terminalTax = [math]::Max([decimal]0, $terminalFederal) * $federalRate + $terminalState
    $terminalIncome = $terminalBook - $terminalTax
    $nopat = $terminalEbit * (1 - $federalRate - $otherTaxRate)
    $terminalInvestment = $growth * $nopat / $risk
    $terminalOther = $last.Other * (1 + $growth)
    $terminalWc = $last.WC * $growth
    $termCapex = $terminalInvestment + $terminalDa - $terminalOther - $terminalWc
    $terminalCash = $terminalIncome - $terminalInvestment
    $terminalValue = $terminalCash / ($R - $growth)

    $shieldPV = [decimal]0
    $shieldYear = 0
    $tailGrowth = [decimal]1
    while (($nol -gt 0 -or $carry -gt 0) -and $terminalFederal -gt 0 -and $shieldYear -lt 200) {
        $shieldYear++
        $pretax = $terminalBook * $tailGrowth
        $normalTax = $terminalFederal * $tailGrowth * $federalRate
        if ($Fix.InterestTax) {
            $deduction = InterestForTax ($terminalEbit * $tailGrowth) ($terminalDa * $tailGrowth) ($terminalInterest * $tailGrowth) $carry
            $pretax += $deduction.Adjustment
            $carry = $deduction.Carry
        }
        $cashTax = Federal $pretax $nol 0
        $nol = $cashTax.Loss
        $taxSaving = $normalTax - $cashTax.Levy
        $shieldPV += $taxSaving / (Discount $R $shieldYear)
        if ($nol -le 0 -and $taxSaving -eq 0 -and $Fix.InterestTax -and $deduction.Adjustment -gt 0) { break }
        $tailGrowth *= 1 + $growth
    }
    $pvTerminal = $terminalValue / (Discount $R 10)
    $shieldPV /= Discount $R 10
    $raw = ($presentForecast + $pvTerminal + $shieldPV + $excess) / $shares
    [pscustomobject]@{
        ID = $Id; Rows = $rows; ForecastPV = $presentForecast; TerminalEbit = $terminalEbit; TerminalRevenue = $terminalRevenue
        TerminalDA = $terminalDa; TerminalInterest = $terminalInterest; TerminalFedTaxable = $terminalFederal; TermTax = $terminalTax
        TermIncome = $terminalIncome; Nopat = $nopat; TerminalInvestment = $terminalInvestment; TermCapex = $termCapex
        TerminalCash = $terminalCash; TerminalValue = $terminalValue; TerminalPV = $pvTerminal; ShieldPV = $shieldPV
        Raw = $raw; Value = [math]::Max([decimal]0, $raw); Draws = $usedCredit; Trough = $trough
    }
}

function AuditAll([hashtable]$Fix) {
    $out = [ordered]@{}
    $weight = $recovery.Weight
    $weighted = [decimal]0
    foreach ($id in $inputs.Keys) {
        $out[$id] = AuditCase $id $rate $Fix
        $weight += [decimal]$inputs[$id].Weight
        $weighted += [decimal]$inputs[$id].Weight * $out[$id].Value
    }
    if ($weight -ne [decimal]1) { throw 'Probabilities do not total one.' }
    $asset = [decimal]($recovery.Cash + $recovery.Assets + $recovery.WC)
    $claims = $openingTerm + $openingNotes + $recovery.Claims + $recovery.Litigation
    $unfloored = ($asset - $claims) / (Discount $rate $recovery.Period) / $shares
    $out['E'] = [pscustomobject]@{ Value = [math]::Max([decimal]0, $unfloored); Raw = $unfloored }
    [pscustomobject]@{ Weighted = $weighted + $recovery.Weight * $out['E'].Value; Cases = $out }
}

function P([decimal]$Value, [int]$Digits = 0) {
    $Value.ToString("F$Digits", [cultureinfo]::InvariantCulture)
}
function Row([object[]]$Values) { '| ' + ($Values -join ' | ') + ' |' }

'Trailing September 2026 baseline'
$ttm = [ordered]@{}
foreach ($name in $history.Keys) { $ttm[$name] = [decimal]$history[$name][0] + $history[$name][1] - $history[$name][2] }
$ttmWorking = -($ttm.ARrelease + $ttm.InventoryRelease + $ttm.PrepaidRelease + $ttm.PayableRelease + $ttm.AccruedRelease + $ttm.DeferredRelease)
Row @($ttm.Revenue,$ttm.Vaccine,$ttm.Other,$ttm.Costs,$ttm.RD,$ttm.SGA,$ttm.EBIT,$ttm.NI,$ttm.DA,$ttm.SBC,$ttm.Capex,$ttmWorking,$ttm.BoughtIntangibles,$ttm.CFO)
Row @($q3Sales,($q3Sales-$q3Costs-$q3Rd-$q3Sga),$capitalQ3,$grossDebtQ3,$debtShare,$stub,$decCash,$excess,($cash + $stub + $decCash))

'Independent reconstruction, then corrections one at a time'
$fix = @{
    Contract = $false; AssetSweep = $false; InterestTax = $false
    SharedClaim = $false; LoanEligibility = $false; CapitalPayables = $false
}
$recomputed = AuditAll $fix
Row @('Reproduced', (P $recomputed.Weighted 8))
foreach ($id in $recomputed.Cases.Keys) { Row @($id,(P $recomputed.Cases[$id].Value 8)) }
$prior = $recomputed
foreach ($finding in @('Contract','AssetSweep','InterestTax','SharedClaim','LoanEligibility','CapitalPayables')) {
    $fix[$finding] = $approved[$finding]
    $updated = AuditAll $fix
    Row @($finding,(P $updated.Weighted 8),(P ($updated.Weighted - $prior.Weighted) 8))
    foreach ($id in $updated.Cases.Keys) {
        if ($updated.Cases[$id].Value -ne $prior.Cases[$id].Value) {
            Row @($id,(P $prior.Cases[$id].Value 6),(P $updated.Cases[$id].Value 6))
        }
    }
    $prior = $updated
}

'Corrected annual income, owner cash flow and closing balance sheets'
foreach ($id in $inputs.Keys) {
    $v = $prior.Cases[$id]
    foreach ($a in $v.Rows) {
        Row @($id,$a.P,(P $a.Sales),(P $a.EBIT),(P $a.Interest 2),(P $a.Tax 2),(P $a.NI),(P $a.Investment),(P $a.Draw 2),
            (P $a.Sweep 2),(P $a.Borrowing),(P $a.Claim),(P $a.Cash),(P $a.PV),(P $a.WC),(P $a.Fixed),(P $a.Debt),(P $a.Equity),
            (P $a.NOL),(P $a.InterestCarry))
    }
    'Terminal: Revenue EBIT DA Interest FedTaxable TotalTax NI NOPAT Reinvestment Capex CF TV PVForecast PVTerm PVShield Raw Draws Trough'
    Row @($id,(P $v.TerminalRevenue),(P $v.TerminalEbit),(P $v.TerminalDA),(P $v.TerminalInterest),(P $v.TerminalFedTaxable),
        (P $v.TermTax),(P $v.TermIncome),(P $v.Nopat),(P $v.TerminalInvestment),(P $v.TermCapex),(P $v.TerminalCash),
        (P $v.TerminalValue),(P $v.ForecastPV),(P $v.TerminalPV),(P $v.ShieldPV),(P $v.Raw 6),(P $v.Draws 2),(P $v.Trough))
    $p5 = $v.Rows[4].Sales
    $p10 = $v.Rows[9].Sales
    $early = $v.Rows[4]
    $late = $v.Rows[9]
    $preFadeRow = $v.Rows[7]
    Row @('Economics', $id, (P ($late.Sales - $early.Sales) 1), (P ($late.EBIT - $early.EBIT) 1),
        (P (100 * $preFadeRow.EBIT / $preFadeRow.Sales) 2), (P (100 * $late.EBIT / $late.Sales) 2),
        (P $late.Capex), (P $late.Investment), (P $late.InterestCarry))
    Row @('Size P5/P10', (P $p5 2), (P $p10 2), (P (($p5 / $weighTargets[$id][0] - 1) * 100) 2),
        (P (($p10 / $weighTargets[$id][1] - 1) * 100) 2), (P (($p10 / $v.Rows[8].Sales - 1) * 100) 2))
    $minus = AuditCase $id ($rate - [decimal]0.01) $fix
    $plus = AuditCase $id ($rate + [decimal]0.01) $fix
    $unborrowed = AuditCase $id $rate $fix -NoDraw
    $held = AuditCase $id $rate $fix -PreFade
    Row @('Sensitivity',$id,(P $minus.Value 2),(P $plus.Value 2),(P $unborrowed.Value 2),(P $held.Value 2))
}
Row @('E', (P $prior.Cases.E.Raw 2), (P $prior.Cases.E.Value 2))
Row @('Weighted', (P $prior.Weighted 8))
