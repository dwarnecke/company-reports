param([switch]$Schedules)
$ErrorActionPreference = 'Stop'

# USD millions, including shares in millions. Filed inputs in the report.
$asOf = [datetime]'2026-12-01'
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$r = $treasury + $erp
$shares = [decimal]404.620975 + 24

# Moderna FY2025 Form 10-K and September 2026 Form 10-Q (pp. 7 and 11).
$history = [ordered]@{
    FY25 = [decimal[]](1944,1818,126,868,3132,1018,-3074,-2822,215,192,483,-1873,156,-34,-92,-2,41,0,10,0)
    FY24 = [decimal[]](3236,3109,127,1464,4543,1174,-3945,-3561,189,1051,429,-3004,534,83,-69,-385,-439,0,0,0)
    FY23 = [decimal[]](6848,6671,177,4693,4845,1549,-4239,-4714,621,707,305,-3118,493,747,13,-340,-2060,85,0,23)
    Sep26 = [decimal[]](1847,1719,128,1366,1883,671,-2073,-1963,190,146,351,-2715,-1184,-159,-32,35,160,0,74,0)
    Sep25 = [decimal[]](1266,1172,94,416,2357,710,-2217,-1996,148,153,370,-2803,-703,-213,-114,-196,108,0,10,0)
}
$historyNames = 'Revenue','Products','OtherRevenue','Cost','RD','SGA','EBIT','NetIncome','DA','Capex','SBC','CFO',
    'AR','Inventory','AP','Accrued','Deferred','Acquisitions','BoughtIntangibles','StrategicSecurities'
$history.LTM = [decimal[]]$(for ($i = 0; $i -lt $historyNames.Count; $i++) {
    $history.FY25[$i] + $history.Sep26[$i] - $history.Sep25[$i]
})
$paidSettlement = [decimal]876
$blackstoneRevision = [decimal]33
$settlementIntangibleCash = [decimal]74

# September 2026 balance, Notes 8–11, and December bridge.
$septCash = [decimal]1195 + 3976 + 2805
$interestReceivable = [decimal]45
$septEquity = [decimal]6837
$septBookDebt = [decimal]591 + 2958 + 27
$principalTerm = [decimal]600
$principalNotes = [decimal]3000
$principalLease = [decimal]27 - 2
$septWC = [decimal]1367 + 313 + 493 - 259 - 1395 - 268 - 139 - (106 - 27 - 23)
$fixedStart = [decimal]2036 + 102 + 30 - 36
$otherOperating = [decimal]687 - 653 + 596 - 102 - 285
$reserve = [decimal]750
$autumnWCRelease = [decimal]780
$autumnUses = [decimal]548 + 30 + 2
$cashBridge = $septCash + $autumnWCRelease - $autumnUses
$legal = [decimal]650
$termRate = [decimal]0.0923 - [decimal]0.0075
$leaseRate = [decimal]0.06
$draw0 = [decimal]400
$contingentDraw = [decimal]500
$fees = [decimal[]](0.005,0.010,0.015)
$feeFirstStep = [datetime]'2027-11-10'
$feeSecondStep = [datetime]'2028-11-10'
$drawDeadline = [datetime]'2029-11-24'
$termMaturity = [datetime]'2031-11-24'
$noteMaturity = [datetime]'2032-03-01'

# Annual case inputs are transcribed inputs, with a separate valuation engine.
$december = @{ Covid=104; OtherVax=6; Ready=12; Other=8; Cost=100; RD=275; SGA=110; DA=22; Capex=17 }
$octNovSales = [decimal]360
$revisedStarts = @{ A=[decimal]72; B=[decimal]24 }
$oldPriceFactor = [decimal]0.50 / [decimal]0.60
$taxInputs = @{
    Domestic=[decimal]0.80; Federal=[decimal]0.21; State=[decimal]0.04; Foreign=[decimal]0.22
    FedLimit=[decimal]0.80; StateLimit=[decimal]0.60; NewFed=[decimal]0.65; NewState=[decimal]0.50
    NOL=[decimal]5000; StateNOL=[decimal]1600; Credits=[decimal]111; Expiry=[decimal]22; MaxCredits=[decimal]25
}
$distress = @{ Probability=[decimal]0.03; Years=4; Burn=[decimal]1150
    Contingency=[decimal]1300; Sale=[decimal]1050; OtherPriority=[decimal]550
}

$cases = [ordered]@{
    A = @{
        Probability = [decimal]0.25; Growth = [decimal]0.025; Return = [decimal]0.13; FadeYear = 7
        CovidDoses = [decimal[]](41,42,41,39,37,35,34,33,32,32)
        CovidPrice = [decimal[]](48,48,48,47,47,46,46,46,45,45)
        OtherDoses = [decimal[]](5.5,8,10,13,16,19,21,23,24,25)
        OtherPrice = [decimal[]](35,35,36,37,37,37,37,37,37,37)
        Ready = [decimal[]](112,135,140,145,145,145,145,140,135,135)
        OtherRevenue = [decimal[]](55,70,80,90,110,125,145,150,155,160)
        OncologyStarts = [decimal[]](1,8,16,23.5,35,50,65,76,82.5,85.5)
        OncologyPrice = [decimal[]](70,72,73,73,73,72,72,71,70,70)
        VaxCost = [decimal[]](0.37,0.37,0.365,0.36,0.36,0.36,0.36,0.365,0.37,0.37)
        OncCost = [decimal[]](0.52,0.48,0.42,0.38,0.355,0.32,0.30,0.30,0.31,0.32)
        RD = [decimal[]](2550,2740,2640,2575,2490,2420,2350,2330,2320,2320)
        SGA = [decimal[]](920,1100,1190,1280,1380,1450,1490,1520,1550,1580)
        SBC = [decimal[]](475,485,490,505,520,535,555,570,580,590)
        Capex = [decimal[]](200,320,410,475,520,580,630,635,610,590)
        DA = [decimal[]](235,285,330,365,375,385,395,395,390,385)
        WC = [decimal[]](-0.25,-0.19,-0.12,-0.06,0.005,0.03,0.045,0.05,0.055,0.06)
        OtherInvestment = [decimal[]](10,20,25,35,40,50,55,60,60,60)
        TermRefi = [decimal]0.065; NoteRefi = [decimal]0.075; Draw = $true
        Weigh5 = [decimal]5000; Weigh10 = [decimal]9000
    }
    B = @{
        Probability = [decimal]0.45; Growth = [decimal]0.020; Return = $r; FadeYear = 7
        CovidDoses = [decimal[]](41,42,41,39,37,34,31,29,27,27)
        CovidPrice = [decimal[]](48,48,48,47,47,46,46,46,45,45)
        OtherDoses = [decimal[]](5.5,8,10,12,14,15,16,16,17,18)
        OtherPrice = [decimal[]](35,35,36,37,37,37,37,37,37,37)
        Ready = [decimal[]](112,135,140,145,140,125,110,100,90,90)
        OtherRevenue = [decimal[]](55,65,70,80,85,85,90,95,95,100)
        OncologyStarts = [decimal[]](1,7.5,14.5,18.5,22.4,25,26.6,27.6,28.7,29.2)
        OncologyPrice = [decimal[]](70,72,73,73,72,72,71,70,69,69)
        VaxCost = [decimal[]](0.37,0.37,0.37,0.37,0.375,0.38,0.38,0.39,0.39,0.40)
        OncCost = [decimal[]](0.52,0.49,0.44,0.405,0.38,0.36,0.35,0.35,0.36,0.365)
        RD = [decimal[]](2490,2500,2080,1700,1430,1260,1150,1130,1130,1140)
        SGA = [decimal[]](900,1060,1000,940,880,830,790,780,780,790)
        SBC = [decimal[]](465,455,425,380,345,320,305,300,295,295)
        Capex = [decimal[]](195,265,295,310,310,310,315,305,295,285)
        DA = [decimal[]](235,265,270,260,250,240,225,220,215,210)
        WC = [decimal[]](-0.25,-0.20,-0.14,-0.08,-0.03,0,0.015,0.02,0.025,0.025)
        OtherInvestment = [decimal[]](10,15,18,20,20,20,20,20,20,20)
        TermRefi = [decimal]0.075; NoteRefi = [decimal]0.085; Draw = $true
        Weigh5 = [decimal]3800; Weigh10 = [decimal]3800
    }
    C = @{
        Probability = [decimal]0.20; Growth = [decimal]0.020; Return = [decimal]0.11; FadeYear = 7
        CovidDoses = [decimal[]](41,42,40,38,36,35,35,35,35,35.5)
        CovidPrice = [decimal[]](48,48,48,47,47,47,47,47,47,47)
        OtherDoses = [decimal[]](5.5,9,12,16,21,24,26,28,29,30.5)
        OtherPrice = [decimal[]](35,35,36,36,36,36,36,36,36,36)
        Ready = [decimal[]](112,150,170,185,185,170,175,180,185,188)
        OtherRevenue = [decimal[]](55,55,55,60,65,65,65,65,65,66)
        OncologyStarts = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        OncologyPrice = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        VaxCost = [decimal[]](0.37,0.38,0.375,0.365,0.36,0.355,0.35,0.36,0.365,0.37)
        OncCost = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        RD = [decimal[]](2090,1550,1150,900,760,680,625,610,610,620)
        SGA = [decimal[]](845,890,830,790,760,740,720,720,730,740)
        SBC = [decimal[]](410,330,275,235,210,195,185,185,185,190)
        Capex = [decimal[]](180,195,205,215,220,219,211,205,199,200)
        DA = [decimal[]](220,217,200,184,168,155,143,133,126,129)
        WC = [decimal[]](-0.26,-0.24,-0.21,-0.18,-0.16,-0.15,-0.14,-0.13,-0.13,-0.13)
        OtherInvestment = [decimal[]](5,10,10,12,12,12,12,12,12,12)
        TermRefi = [decimal]0.080; NoteRefi = [decimal]0.095; Draw = $true
        Weigh5 = [decimal]2900; Weigh10 = [decimal]3000
    }
    D = @{
        Probability = [decimal]0.07; Growth = [decimal]0.015; Return = $r; FadeYear = 8
        CovidDoses = [decimal[]](39,36,31,26,22,18,15,14,13,13)
        CovidPrice = [decimal[]](48,44,40,36,34,31,31,31,31,31.30)
        OtherDoses = [decimal[]](5.2,7,8,8,9,9,9,9,10,10.1)
        OtherPrice = [decimal[]](34,32,31,30,29,28,27,27,28,28)
        Ready = [decimal[]](108,115,105,85,65,55,30,20,18,18)
        OtherRevenue = [decimal[]](53,60,65,65,75,80,85,90,90,92)
        OncologyStarts = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        OncologyPrice = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        VaxCost = [decimal[]](0.39,0.445,0.46,0.45,0.44,0.42,0.40,0.38,0.39,0.40)
        OncCost = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        RD = [decimal[]](1975,1130,670,430,335,270,235,210,200,203)
        SGA = [decimal[]](825,755,560,440,345,285,240,210,188,191)
        SBC = [decimal[]](395,280,190,125,85,65,55,45,40,40)
        Capex = [decimal[]](160,120,85,62,49,42,39,38,38,39)
        DA = [decimal[]](213,205,175,135,100,75,56,38,26,23)
        WC = [decimal[]](-0.24,-0.22,-0.16,-0.10,-0.04,0.015,0.03,0.04,0.04,0.04)
        OtherInvestment = [decimal[]](0,-95,-100,-85,-40,0,0,0,0,0)
        NoncashExit = [decimal[]](0,105,150,115,190,0,0,0,0,0)
        TermRefi = [decimal]0.095; NoteRefi = [decimal]0.095; Draw = $false
        Weigh5 = [decimal]1100; Weigh10 = [decimal]800
    }
}

function Get-OverlapDays {
    param([datetime]$Start, [datetime]$End, [datetime]$BandStart, [datetime]$BandEnd)
    if ($BandStart -gt $Start) { $Start = $BandStart }
    if ($BandEnd -lt $End) { $End = $BandEnd }
    [math]::Max(0, ($End - $Start).Days)
}

function Get-CommitmentFee {
    param([datetime]$Start, [datetime]$End, [decimal]$Undrawn, [decimal]$Draw)
    $bandStarts = @($asOf, $feeFirstStep, $feeSecondStep)
    $bandEnds = @($feeFirstStep, $feeSecondStep, $drawDeadline)
    $fee = [decimal]0
    for ($band = 0; $band -lt 3; $band++) {
        $days = Get-OverlapDays $Start $End $bandStarts[$band] $bandEnds[$band]
        $fee += $Undrawn * $fees[$band] * $days / [decimal]360
    }
    # Draws are at period end, except the P3 advance one day before expiry.
    if ($End -gt $drawDeadline -and $Start -lt $drawDeadline) {
        $fee -= $Draw * $fees[2] / [decimal]360
    }
    $fee
}

function Get-AuditTax {
    param([decimal]$Pretax, [decimal]$Sales, [int]$Year, $Carry)
    $domestic = $Pretax * $taxInputs.Domestic
    $positive = [math]::Max([decimal]0, $domestic)
    $loss = [math]::Max([decimal]0, -$domestic)
    $useFed = [math]::Min($Carry.Federal, $positive * $taxInputs.FedLimit)
    $useState = [math]::Min($Carry.State, $positive * $taxInputs.StateLimit)
    $Carry.Federal += $loss * $taxInputs.NewFed - $useFed
    $Carry.State += $loss * $taxInputs.NewState - $useState
    $fedBill = ($positive - $useFed) * $taxInputs.Federal
    $stateBill = ($positive - $useState) * $taxInputs.State
    $foreignBill = [math]::Max(
        [math]::Min([decimal]25, $Sales / [decimal]100),
        $Pretax * (1 - $taxInputs.Domestic) * $taxInputs.Foreign
    )
    $credit = [math]::Min([math]::Min($Carry.Credit, $taxInputs.MaxCredits), $fedBill / [decimal]2)
    $Carry.Credit -= $credit
    if ($Year -ge 4) { $Carry.Credit = [math]::Max([decimal]0, $Carry.Credit - $taxInputs.Expiry) }
    [pscustomobject]@{
        Cash = $fedBill + $stateBill + $foreignBill - $credit
        Relief = $useFed * $taxInputs.Federal + $useState * $taxInputs.State + $credit
    }
}

function Measure-AuditCase {
    param([string]$ID, [decimal]$Rate, [int]$Step, [switch]$NoDraws, [switch]$Freeze, [switch]$NoLossBenefit)
    $plan = $cases[$ID]
    $carry = @{ Federal=$taxInputs.NOL; State=$taxInputs.StateNOL; Credit=$taxInputs.Credits }
    $receivable = if ($Step -ge 7) { $interestReceivable } else { [decimal]0 }
    $financialAssets = $cashBridge + $receivable
    $excess = $financialAssets - $reserve
    $septCapital = $septEquity + $septBookDebt - ($septCash + $receivable - $reserve)
    $leverage = $septBookDebt / $septCapital
    $priorWC = $septWC - $autumnWCRelease - $receivable
    $fixed = $fixedStart
    $term = $principalTerm
    $notes = $principalNotes
    $lease = $principalLease
    $equity = $priorWC + $fixed + $otherOperating + $reserve - $term - $notes - $lease
    $commitment = $draw0
    $factor = [decimal]1
    $previousSales = [decimal]0
    $presentCash = [decimal]0
    $cumulativeCash = [decimal]0
    $leastLiquidity = $financialAssets
    $maxGap = [decimal]0
    $receiptFactor = if ($Step -ge 1) { [decimal]1 } else { $oldPriceFactor }
    $taxRate = $taxInputs.Domestic * ($taxInputs.Federal + $taxInputs.State) + (1 - $taxInputs.Domestic) * $taxInputs.Foreign

    $years = for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $start = $asOf.AddYears($i)
        $end = $start.AddYears(1)
        $stub = [int]($year -eq 1)
        $covid = $plan.CovidDoses[$i] * $plan.CovidPrice[$i]
        $otherVax = $plan.OtherDoses[$i] * $plan.OtherPrice[$i]
        $readiness = $plan.Ready[$i]
        $other = $plan.OtherRevenue[$i]
        $starts = $plan.OncologyStarts[$i]
        if ($starts -gt 0 -and $year -gt 1) { $starts *= $revisedStarts[$ID] / $plan.OncologyStarts[9] }
        $oncology = $starts * $plan.OncologyPrice[$i] * $receiptFactor
        $oncologyCost = $starts * ($plan.OncologyPrice[$i] * $plan.OncCost[$i])
        $cost = ($covid + $otherVax + $readiness) * $plan.VaxCost[$i] +
            $oncologyCost + $other * [decimal]0.15 + $stub * $december.Cost
        $sales = $covid + $otherVax + $readiness + $other + $oncology +
            $stub * ($december.Covid + $december.OtherVax + $december.Ready + $december.Other)
        $rd = $plan.RD[$i] + $stub * $december.RD
        $sga = $plan.SGA[$i] + $stub * $december.SGA
        $ebit = $sales - $cost - $rd - $sga
        $da = $plan.DA[$i] + $stub * $december.DA
        $capex = $plan.Capex[$i] + $stub * $december.Capex
        $wcRatio = $plan.WC[$i]
        if ($year -eq $plan.FadeYear) {
            $frozen = @{ Margin=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; WC=$wcRatio }
        }
        if ($Freeze -and $year -gt $plan.FadeYear) {
            $ebit = $frozen.Margin * $sales
            $capex = $frozen.Capex * $sales
            $da = $frozen.DA * $sales
            $wcRatio = $frozen.WC
        }
        $nextWC = $wcRatio * $sales
        $wcInvestment = $nextWC - $priorWC
        $otherInvestment = $plan.OtherInvestment[$i]
        $fixedInvestment = $capex - $da + $otherInvestment
        $investment = $fixedInvestment + $wcInvestment

        $newDebt = [decimal]0
        if ($plan.Draw -and -not $NoDraws -and $year -le 3) {
            $candidate = [math]::Min($commitment, [math]::Max([decimal]0, $investment * $leverage))
            $firstDraw = $commitment -eq $draw0
            $minimum = if ($firstDraw) { 10 } else { 5 }
            $increment = if ($firstDraw) { [decimal]1 } else { [decimal]0.5 }
            if ($candidate -ge $minimum) { $newDebt = [math]::Floor($candidate / $increment) * $increment }
        }
        $termPaid = if ($ID -eq 'D' -and $year -eq 5) { [decimal]200 } else { [decimal]0 }
        $notesPaid = if ($ID -eq 'D' -and $year -eq 6) { $notes } else { [decimal]0 }
        $termInterest = if ($year -le 5) { $term * $termRate } else { $term * $plan.TermRefi }
        $noteInterest = [decimal]0
        if ($plan.Draw -and $year -ge 6) {
            $fraction = if ($year -eq 6) { [decimal]0.75 } else { [decimal]1 }
            $noteInterest = $notes * $plan.NoteRefi * $fraction
        }
        $fee = if ($year -le 3) { ($commitment + $contingentDraw) * $fees[$i] } else { [decimal]0 }
        if ($Step -ge 4) {
            if ($year -le 3) { $fee = Get-CommitmentFee $start $end ($commitment + $contingentDraw) $newDebt }
            $days = [decimal]($end - $start).Days
            if ($year -eq 5) {
                $refiDays = [decimal]($end - $termMaturity).Days
                $termInterest = ($term * $termRate * ($days - $refiDays) +
                    ($term - $termPaid) * $plan.TermRefi * $refiDays) / $days
            }
            if ($plan.Draw -and $year -eq 6) {
                $noteInterest = $notes * $plan.NoteRefi * [decimal]($end - $noteMaturity).Days / $days
            }
        }
        $interest = $termInterest + $noteInterest + $lease * $leaseRate + $fee
        $pretax = $ebit - $interest
        $tax = Get-AuditTax $pretax $sales $year $carry
        $income = $pretax - $tax.Cash
        $borrowing = $newDebt - $termPaid - $notesPaid - $lease
        $ownerCash = $income + $da - $capex - $wcInvestment - $otherInvestment + $borrowing
        $impairment = if ($ID -eq 'D') { $plan.NoncashExit[$i] } else { [decimal]0 }
        $fixed += $fixedInvestment - $impairment
        $priorWC = $nextWC
        $term += $newDebt - $termPaid
        $notes -= $notesPaid
        $lease = [decimal]0
        $commitment -= $newDebt
        $debt = $term + $notes
        $equity += $income - $ownerCash - $impairment
        $assets = $fixed + $nextWC + $reserve + $otherOperating
        $gap = [math]::Abs($assets - ($debt + $equity))
        $maxGap = [math]::Max($maxGap, $gap)
        if ($gap -gt [decimal]0.00000001) { throw "Unbalanced operating balance sheet in $ID P$year" }
        $factor *= 1 + $Rate
        $presentCash += $ownerCash / $factor
        $cumulativeCash += $ownerCash
        $liquidity = $financialAssets + $cumulativeCash - $legal
        $leastLiquidity = [math]::Min($leastLiquidity,$liquidity)
        $growth = if ($previousSales -gt 0) { $sales / $previousSales - 1 } else { [decimal]0 }
        $previousSales = $sales
        [pscustomobject][ordered]@{
            Period=$year; Sales=$sales; INTStarts=$starts; INTReceipts=$oncology; COGS=$cost; RD=$rd; SGA=$sga
            EBIT=$ebit; Margin=$ebit/$sales; Growth=$growth; Interest=$interest; Tax=$tax.Cash; NI=$income
            SBC=$plan.SBC[$i]; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            Investment=$investment; Borrowing=$borrowing; OwnerCash=$ownerCash; Factor=$factor
            WC=$nextWC; Fixed=$fixed; Assets=$assets; Debt=$debt; Equity=$equity; FedNOL=$carry.Federal
            PreFundingLiquidity=$liquidity
        }
    }

    $last = $years[-1]
    $g = $plan.Growth
    $marginalReturn = if ($plan.Return -eq $r -or
        ($ID -eq 'C' -and $Step -ge 2) -or ($ID -eq 'A' -and $Step -ge 3)) { $Rate } else { $plan.Return }
    $nextEBIT = $last.EBIT * (1 + $g)
    $nextSales = $last.Sales * (1 + $g)
    $terminalInterest = $term * $plan.TermRefi + $notes * $plan.NoteRefi
    $nextPretax = $nextEBIT - $terminalInterest
    $operatingTax = $taxRate * $nextEBIT
    $incomeTax = $taxRate * $nextPretax
    if ($Step -ge 5 -or $NoLossBenefit) {
        $incomeTax = [math]::Max([decimal]0,$incomeTax)
        $operatingTax = [math]::Max([decimal]0,$operatingTax)
    }
    $nopat = $nextEBIT - $operatingTax
    $terminalInvestment = $g / $marginalReturn * $nopat
    $nextCash = $nextPretax - $incomeTax - $terminalInvestment
    $terminal = $nextCash / ($Rate - $g)
    $terminalCapex = $terminalInvestment + $last.DA * (1 + $g) -
        $last.WC * $g - $last.OtherInvestment * (1 + $g)
    $pvShields = [decimal]0
    $runoffEBIT = $nextEBIT
    $runoffPretax = $nextPretax
    $runoffSales = $nextSales
    $tailFactor = $factor
    for ($year = 11; $year -le 40 -and $carry.Federal + $carry.State + $carry.Credit -gt 0; $year++) {
        $tailFactor *= 1 + $Rate
        $tailTax = Get-AuditTax $runoffPretax $runoffSales $year $carry
        $pvShields += $tailTax.Relief / $tailFactor
        $runoffSales *= 1 + $g
        $runoffEBIT *= 1 + $g
        $runoffPretax = if ($Step -ge 6) { $runoffEBIT - $terminalInterest } else { $runoffPretax * (1 + $g) }
    }
    $value = $presentCash + $terminal / $factor + $pvShields + $excess - $legal / (1 + $Rate)
    $unfloored = $value / $shares
    [pscustomobject][ordered]@{
        ID=$ID; Probability=$plan.Probability; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored
        EquityValue=$value; P5Sales=$years[4].Sales; P10Sales=$last.Sales
        P5Gap=$years[4].Sales/$plan.Weigh5-1; P10Gap=$last.Sales/$plan.Weigh10-1
        P10Growth=$last.Growth; P10Margin=$last.Margin; P10Investment=$last.Investment
        P11Sales=$nextSales; P11EBIT=$nextEBIT; P11Interest=$terminalInterest; P11Nopat=$nopat; P11NI=$nextPretax-$incomeTax
        P11Investment=$terminalInvestment; ImpliedP11Capex=$terminalCapex; P10Capex=$last.Capex
        P11Cash=$nextCash; Terminal=$terminal; P11IncomeTax=$incomeTax
        R=$marginalReturn; Reinvestment=$g/$marginalReturn
        PV1To10=$presentCash; PVTerminal=$terminal/$factor; PVShields=$pvShields; MaxBalanceGap=$maxGap
        LiquidityAtP6=$years[5].PreFundingLiquidity; MinLiquidity=$leastLiquidity; L=$leverage; Excess=$excess
        P1Sales=$years[0].Sales; P1CashCosts=$years[0].COGS+$years[0].RD+$years[0].SGA-$years[0].DA-$years[0].SBC
        PreFadeMargin=$frozen.Margin; PreFadeCapex=$frozen.Capex; PreFadeDA=$frozen.DA; PreFadeWC=$frozen.WC
        AddedSales=$last.Sales-$years[4].Sales; AddedEBIT=$last.EBIT-$years[4].EBIT
        Rows=$years
    }
}


function Measure-Restructuring {
    param([int]$Step, [decimal]$Rate = $r)
    $accrual = if ($Step -ge 7) { $interestReceivable } else { [decimal]0 }
    $cash = $cashBridge + $accrual - $distress.Years * $distress.Burn - $distress.Contingency
    $residual = $cash + $distress.Sale - $principalTerm - $principalNotes - $distress.OtherPriority
    $factor = [decimal]1
    for ($i=0; $i -lt $distress.Years; $i++) { $factor *= 1 + $Rate }
    $raw = $residual / $factor / $shares
    [pscustomobject]@{ ID='E'; Probability=$distress.Probability; Value=[math]::Max([decimal]0,$raw)
        Unfloored=$raw; RecoveryAtP4=$residual; LiquidityAtP4=$cash }
}

function Measure-Weighted {
    param($Outcomes)
    $total = [decimal]0
    $weight = [decimal]0
    foreach ($item in $Outcomes) {
        $total += $item.Probability * $item.Value
        $weight += $item.Probability
    }
    if ($weight -ne 1) { throw 'Probabilities do not sum to one.' }
    $total
}

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100 -or $r -ne [decimal]0.0955) {
    throw 'Decimal or rate test failed.'
}
$baseline = foreach ($key in $history.Keys) {
    $values = $history[$key]
    $record = [ordered]@{ Period=$key }
    for ($i = 0; $i -lt $historyNames.Count; $i++) { $record[$historyNames[$i]]=$values[$i] }
    if ($record.Products+$record.OtherRevenue -ne $record.Revenue -or
        $record.Revenue-$record.Cost-$record.RD-$record.SGA -ne $record.EBIT) { throw "Historical earnings mismatch for $key" }
    $record.CoreWCInvestment = -($record.AR+$record.Inventory+$record.AP+$record.Accrued+$record.Deferred)
    [pscustomobject]$record
}
'Baseline'
$baseline | ConvertTo-Csv -NoTypeInformation
"Trailing EBIT excluding litigation and Blackstone adjustment: $($history.LTM[6]+$paidSettlement-$blackstoneRevision)"
"Trailing cash flow after PP&E excluding operating settlement cash: $($history.LTM[11]-$history.LTM[9]+$paidSettlement)"
"Settlement cash: $($paidSettlement+$settlementIntangibleCash)"
"FY26 guidance range and sales bridge: $($history.FY25[0]*[decimal]1.15) / $($history.FY25[0]*[decimal]1.25) / $($history.Sep26[0]+$octNovSales+130)"
"Discount rate and shares: $r / $shares"

$priorCases = @{}
$priorValue = [decimal]0
$reproValues = @{
    A=[decimal]'-5.58015220930468'; B=[decimal]'-1.226064381143042'; C=[decimal]'10.64413697804689'
    D=[decimal]'5.410127120022645'; E=[decimal]'-1.334763322275159'
}
for ($step = 0; $step -le 7; $step++) {
    $outcomes = @($(foreach ($id in $cases.Keys) { Measure-AuditCase $id $r $step })) + @(Measure-Restructuring $step)
    $weighted = Measure-Weighted $outcomes
    if ($step -eq 0) {
        foreach ($item in $outcomes) {
            if ([math]::Abs($item.Unfloored - $reproValues[$item.ID]) -gt [decimal]0.00000001) {
                throw "Reproduction gap in $($item.ID): $($item.Unfloored)"
            }
        }
        "Reproduced Reinforce weighted: $weighted"
    } else {
        "R$($step) weighted: $weighted; delta=$($weighted - $priorValue)"
    }
    foreach ($item in $outcomes) {
        $prior = $priorCases[$item.ID]
        "R$($step) $($item.ID): old=$($prior.Value); value=$($item.Value); raw=$($item.Unfloored)"
        $priorCases[$item.ID] = $item
    }
    $priorValue = $weighted
}

'Corrected outcomes'
$outcomes | Select-Object -Property * -ExcludeProperty Rows | ConvertTo-Csv -NoTypeInformation
$beforeReceiptRestoration = Measure-AuditCase 'B' $r 0
$withLossTaxFloor = Measure-AuditCase 'B' $r 0 -NoLossBenefit
"R5 old B terminal tax and standalone raw equity: $($beforeReceiptRestoration.P11IncomeTax); $($beforeReceiptRestoration.Unfloored) -> $($withLossTaxFloor.Unfloored)"
$sepBaseFromAssets = $septWC + ($fixedStart - 30 + 36) + $otherOperating + $reserve
$sepBaseFromClaims = $septEquity + $septBookDebt - ($septCash - $reserve)
if ($sepBaseFromAssets -ne $sepBaseFromClaims) { throw 'September operating capital failed to reconcile.' }
"Operating capital and working capital after accrual reclass: $($sepBaseFromClaims-$interestReceivable) / $($septWC-$interestReceivable)"
$correctedDistress = Measure-Restructuring 7
"E at P4: cash=$($correctedDistress.LiquidityAtP4); residual=$($correctedDistress.RecoveryAtP4)"
"E raw discount sensitivities: $((Measure-Restructuring 7 ($r-[decimal]0.01)).Unfloored) / $((Measure-Restructuring 7 ($r+[decimal]0.01)).Unfloored)"
'Corrected sensitivities'
foreach ($id in $cases.Keys) {
    $low = Measure-AuditCase $id ($r - [decimal]0.01) 7
    $high = Measure-AuditCase $id ($r + [decimal]0.01) 7
    $without = Measure-AuditCase $id $r 7 -NoDraws
    $freeze = Measure-AuditCase $id $r 7 -Freeze
    [pscustomobject][ordered]@{
        ID=$id; Minus100=$low.Value; Plus100=$high.Value; NoNewBorrowing=$without.Value; PreFade=$freeze.Value
        MinusRaw=$low.Unfloored; PlusRaw=$high.Unfloored; NoBorrowRaw=$without.Unfloored; PreFadeRaw=$freeze.Unfloored
        FrozenP10Margin=$freeze.P10Margin
    } | ConvertTo-Csv -NoTypeInformation
}
if ($Schedules) {
    foreach ($item in $outcomes) {
        if ($item.ID -eq 'E') { continue }
        "Corrected P1-P10: $($item.ID)"
        $item.Rows | ConvertTo-Csv -NoTypeInformation
    }
}

