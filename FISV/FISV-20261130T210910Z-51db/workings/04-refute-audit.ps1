param([switch]$FullSchedule)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Declared scenario inputs from the Model stage. Dollar amounts are USD millions.
# November 3 Ex. 99.1 operating reconciliation and CFO outlook; FY25 Form 10-K Notes 3, 11, 16.
$guide = @{ AdjustedEBIT9M=4482; AdjustedEPS9M=[decimal]'5.38'; AdjustedEPSLow=[decimal]'7.20'; AdjustedEPSHigh=[decimal]'7.40'
    MarginLow=[decimal]'.31'; MarginHigh=[decimal]'.315'; Q3GAAPSales=5196; Q3Adjustments=31+158+83; CashCapexIllustration=[decimal]'.09' }
$historicCapital = @{ Dec23=23118-442+30508+298-156; Dec24=24840-784+27686+335-250
    Dec25=28997-762+25809+417-126; Sep25=30199-876+25144+212-254 }
# SEC FY25 Form 10-K and 9M26 Form 10-Q. Column order FY25, 9M26, 9M25.
$history = [ordered]@{
    Revenue = @(21193,15515,15909); EBIT = @(5818,-3561,4527)
    ConsolidatedNI = @(3490,-4736,2677); ParentNI = @(3480,-4743,2669)
    OtherDA = @(1857,1595,1365); AcquiredDA = @(1304,923,993); FinancingDA = @(46,36,34)
    CashCapex = @(1763,1438,1321); SoftwareFinance = @(578,170,554)
    HardwareFinance = @(202,31,202); FinanceLeaseAdditions = @(924,597,763)
    ReceivablesCash = @(-123,186,-111); PrepaidsCash = @(-528,-220,-561)
    ContractCostCash = @(-252,-197,-179); PayablesCash = @(878,-740,117)
    ContractLiabilityCash = @(16,12,24); SBC = @(357,345,302); Acquisitions = @(820,0,369)
    AdvanceCash = @(-636,227,-614); OperatingCashFlow = @(6062,3094,4118)
    GoodwillImpairment = @(0,6452,0); DispositionGain = @(120,191,117)
}
$weights = [ordered]@{ A = [decimal]'.40'; B = [decimal]'.20'; C = [decimal]'.20'; D = [decimal]'.15'; E = [decimal]'.05' }
[decimal]$baseRate = [decimal]'.0493' + [decimal]'.0441'
[decimal]$shares = [decimal]'532.047720' + ([decimal]'533.6' - [decimal]'531.8')
[decimal]$taxRate = [decimal]'.24'
[decimal]$contractRate = [decimal]'.0108'
[decimal]$firstLoanRate = [decimal]'.0485'
[decimal]$initialLocalRate = [decimal]'.16548'
[decimal]$matureLocalRate = [decimal]'.14'
[decimal]$localFunding = 641
[decimal]$interestPayable = 184
[decimal]$privateAssets = 109
[decimal]$minimumCash = 193
[decimal]$costAdjustment = 142
[decimal]$swapMark = 99
[decimal]$recordedDebt = 1254 + 25809
[decimal]$sagent = 262
[decimal]$limit = [decimal]'3.75'
[decimal]$originalLeaseAllowance = 126 + 637
$oldQ4 = @(740,946,587,265,960,792,610,384)
$yearToDate = @(2100,2982,1657,763,2854,2393,1741,1025)
$q4 = @(844,993,630,249,933,782,600,360)
$quarterRates = @(5550,6700,1030,190,810,200)
$taxBenefits = @(30,25,15,10,5,0,0,0,0,0)
$legacyAmort = @(1100,950,790,620,490,370,245,155,100,0)
$published = @{
    A = @('93.64361892885466570624266975',111.81,80.46,79.75,87.65)
    B = @('111.94455509399486892249800464',136.49,94.63,93.87,104.05)
    C = @('65.192641767707662838554600628',76.10,57.00,58.16,59.64)
    D = @('51.676371442634218132747172789',59.39,45.67,45.45,45.91)
    E = @(0,0,0,0,0)
}

$cases = [ordered]@{
    A = @{
        Name = 'Franchise Repair'; G = 300; R = 1100; CostDebt = 515; SBC = 200; RD = 200
        CloverVolume = @(850, 800, 750, 650, 550); CloverYield = @(70, 85, 90, 80, 60); LongCloverYield = 40
        OtherSMB = @(-150, -100, 0, 50, 100); EnterpriseVolume = @(500, 500, 475, 450, 425)
        EnterpriseYield = @(-100, -60, -40, 0, 20); LongEnterpriseYield = 0
        Processing = @(-450, -300, -150, 0, 100); Digital = @(110, 300, 400, 400, 375)
        Issuing = @(180, 350, 425, 425, 375); Banking = @(30, 225, 350, 400, 375)
        MerchantGross = @(5600, 5650, 5700, 5700, 5700, 5650); FinancialGross = @(6700, 6730, 6770, 6800, 6800, 6780)
        Sales = @(1050, 1040, 1030, 1020, 1010, 1030); Overhead = @(830, 810, 780, 760, 740, 750)
        DA = @(1000, 1000, 980, 960, 940, 850); Capex = @(1360, 1370, 1380, 1370, 1360)
        WC = @(680, 640, 620); Advance = @(660, 600, 600)
    }
    B = @{
        Name = 'Workflow Adoption'; G = 350; R = 1250; CostDebt = 505; SBC = 210; RD = 220
        CloverVolume = @(1050, 1150, 1200, 1080, 950); CloverYield = @(140, 220, 280, 270, 230); LongCloverYield = 70
        OtherSMB = @(-275, -350, -350, -250, -100); EnterpriseVolume = @(600, 675, 700, 650, 600)
        EnterpriseYield = @(0, 60, 100, 95, 85); LongEnterpriseYield = 35
        Processing = @(-400, -250, -100, 50, 150); Digital = @(140, 375, 480, 480, 440)
        Issuing = @(205, 390, 480, 480, 425); Banking = @(70, 300, 425, 475, 450)
        MerchantGross = @(5640, 5720, 5820, 5920, 6000, 5950); FinancialGross = @(6710, 6760, 6800, 6840, 6850, 6820)
        Sales = @(1070, 1060, 1050, 1040, 1020, 1020); Overhead = @(840, 810, 770, 740, 720, 740)
        DA = @(1020, 1030, 1030, 1020, 1010, 900); Capex = @(1470, 1510, 1540, 1520, 1500)
        WC = @(700, 720, 700); Advance = @(660, 600, 580)
    }
    C = @{
        Name = 'Merchant Commoditization'; G = 225; R = 1050; CostDebt = 565; SBC = 200; RD = 200
        CloverVolume = @(550, 450, 350, 300, 275); CloverYield = @(-125, -175, -175, -140, -100); LongCloverYield = -30
        OtherSMB = @(-500, -500, -450, -350, -250); EnterpriseVolume = @(380, 350, 325, 300, 275)
        EnterpriseYield = @(-200, -215, -220, -200, -150); LongEnterpriseYield = -25
        Processing = @(-550, -475, -350, -250, -100); Digital = @(110, 280, 375, 375, 350)
        Issuing = @(180, 325, 400, 400, 350); Banking = @(30, 200, 325, 375, 350)
        MerchantGross = @(5490, 5400, 5320, 5250, 5250, 5200); FinancialGross = @(6700, 6730, 6770, 6800, 6800, 6780)
        Sales = @(1100, 1130, 1150, 1150, 1150, 1150); Overhead = @(840, 840, 830, 820, 810, 800)
        DA = @(1000, 1000, 980, 960, 940, 880); Capex = @(1320, 1280, 1220, 1170, 1140)
        WC = @(700, 750, 750); Advance = @(630, 530, 500)
    }
    D = @{
        Name = 'Core Displacement'; G = 200; R = 0; CostDebt = 600; SBC = 200; RD = 230
        CloverVolume = @(750, 700, 650, 550, 475); CloverYield = @(55, 65, 70, 55, 45); LongCloverYield = 25
        OtherSMB = @(-200, -150, -50, 20, 75); EnterpriseVolume = @(475, 450, 425, 400, 350)
        EnterpriseYield = @(-110, -80, -60, -10, 0); LongEnterpriseYield = 0
        Processing = @(-450, -325, -200, -50, 50); Digital = @(-50, 25, -50, -75, 0)
        Issuing = @(100, 120, 100, 110, 150); Banking = @(-500, -750, -850, -650, -450)
        MerchantGross = @(5560, 5600, 5640, 5660, 5660, 5600); FinancialGross = @(6600, 6480, 6340, 6200, 6150, 6150)
        Sales = @(1080, 1100, 1100, 1120, 1120, 1100); Overhead = @(860, 860, 850, 850, 830, 810)
        DA = @(1010, 1010, 1000, 980, 960, 900); Capex = @(1420, 1400, 1350, 1300, 1280)
        WC = @(710, 780, 770); Advance = @(660, 600, 580)
    }
}



$factorForTest = [decimal]1
foreach ($period in 1..2) { $factorForTest *= [decimal]'1.10' }
if (121 / $factorForTest -ne 100) { throw 'Known present value check failed.' }

$trailing = [ordered]@{}
foreach ($name in $history.Keys) {
    $flow = $history[$name]
    $trailing[$name] = [decimal]$flow[0] - $flow[2] + $flow[1]
}
$trailing.NormalizedEBIT = $trailing.EBIT + $trailing.GoodwillImpairment - $trailing.DispositionGain
$trailing.OperatingDA = $trailing.OtherDA + $trailing.AcquiredDA
$trailing.FinancedCapex = $trailing.SoftwareFinance + $trailing.HardwareFinance + $trailing.FinanceLeaseAdditions
$trailing.TotalCapex = $trailing.CashCapex + $trailing.FinancedCapex
$trailing.WCInvestment = -($trailing.ReceivablesCash + $trailing.PrepaidsCash + $trailing.ContractCostCash + $trailing.PayablesCash + $trailing.ContractLiabilityCash)
$trailing.WCExContract = $trailing.WCInvestment + $trailing.ContractCostCash

[decimal]$sepWC = 3826 + (3030 - 350 - 1004) - (4435 - 184 - 112) + 1056 - 1014
[decimal]$sepAdvances = 350 + 1004 - $localFunding
[decimal]$sepProductive = 3367 + 988 + 3450
[decimal]$sepLegacy = 4274 + 624 + 128
[decimal]$fixedAssetsNet = 545 + 30953 + 1122 + (2885 - 109) - 1434 - (1218 - 99) - 112
[decimal]$sepDebt = $recordedDebt - $localFunding + $swapMark
[decimal]$sepEquity = 21084 - $privateAssets
[decimal]$sepCapital = $fixedAssetsNet + $sepWC + $sepAdvances + $sepProductive + $sepLegacy
[decimal]$leverage = $sepDebt / $sepCapital
[decimal]$localMultiple = $localFunding / $sepAdvances
if ($sepCapital - $sepDebt - $interestPayable - $sepEquity -ne 0) { throw 'September balance fails.' }

function SegmentTotals([decimal[]]$lines) {
    [decimal]$merchant = $lines[0] + $lines[1] + $lines[2] + $lines[3]
    [decimal]$financial = $lines[4] + $lines[5] + $lines[6]
    return @{ M = $merchant; F = $financial; T = $merchant + $financial + $lines[7] }
}

function CostsBeforeAmort([hashtable]$sales, [decimal[]]$rates) {
    $active = $sales.M + $sales.F
    return @{
        Gross = ($rates[0] * $sales.M + $rates[1] * $sales.F) / 10000
        Selling = $active * $rates[2] / 10000
        Research = $active * $rates[3] / 10000
        Overhead = $active * $rates[4] / 10000
        SBC = $sales.T * $rates[5] / 10000
    }
}

$quarterSales = SegmentTotals $q4
$quarterCosts = CostsBeforeAmort $quarterSales $quarterRates
[decimal]$q4LocalInterest = $localFunding * $initialLocalRate / 4
[decimal]$q4EBIT = $quarterCosts.Gross - $quarterCosts.Selling - $quarterCosts.Research - $quarterCosts.Overhead - $quarterCosts.SBC - 520 - 310 - $q4LocalInterest
[decimal]$q4FinancingInterest = $sepDebt * $firstLoanRate / 4
[decimal]$q4NI = ($q4EBIT - $q4FinancingInterest) * [decimal]'.77' + 5
[decimal]$stub = [decimal]2 / 3
[decimal]$initialWC = $sepWC + (1400 - $sepWC) * $stub
[decimal]$initialAdvances = $sepAdvances + (690 - $sepAdvances) * $stub
[decimal]$initialProductive = $sepProductive + (690 - 520 + $quarterSales.T * $contractRate) * $stub
[decimal]$initialLegacy = $sepLegacy - 310 * $stub
[decimal]$initialCapital = $fixedAssetsNet + $initialWC + $initialAdvances + $initialProductive + $initialLegacy
[decimal]$initialNetInvestment = $initialCapital - $sepCapital
[decimal]$initialDebt = $sepDebt + $initialNetInvestment * $leverage
[decimal]$stubOwnerCash = $stub * $q4NI - $initialNetInvestment + ($initialDebt - $sepDebt)
[decimal]$excess = $privateAssets + $stubOwnerCash
[decimal]$initialEquity = $sepEquity + $stub * $q4NI - $stubOwnerCash
[decimal[]]$calendar26 = @(foreach ($i in 0..7) { $yearToDate[$i] + $q4[$i] })
[decimal[]]$openingLines = @(foreach ($i in 0..7) { $calendar26[$i] + ([decimal]$oldQ4[$i] - $q4[$i]) / 3 })
[decimal[]]$decemberLines = @(foreach ($i in 0..7) { [decimal]$q4[$i] / 3 })
$decemberSales = SegmentTotals $decemberLines
if ([math]::Abs($initialCapital - $initialDebt - $interestPayable - $initialEquity) -gt [decimal]'.00000001') { throw 'November balance fails.' }

function Interpolate([decimal]$early, [decimal]$late, [decimal]$weight) {
    return (1 - $weight) * $early + $weight * $late
}

function LoanHeadroom([decimal]$profit, [decimal]$grossDA, [decimal]$sbc, [decimal]$localCost, [decimal]$advances, [decimal]$debt, [int]$year, [decimal]$lease) {
    $guarantee = 0
    if ($year -le 3) { $guarantee = $sagent }
    return $limit * ($profit + $grossDA + $sbc + $localCost) - ($advances * $localMultiple + $debt + $costAdjustment + $guarantee + $lease - $minimumCash)
}

function AuditCase($case, [decimal]$discount, [decimal]$lease, [bool]$correctTax, [string]$mode = 'Base') {
    [decimal]$g = [decimal]$case.G / 10000
    [decimal]$returnOnCapital = $discount
    [decimal]$investmentHurdle = $baseRate
    if ($case.R) {
        $investmentHurdle = [decimal]$case.R / 10000
        $returnOnCapital = $investmentHurdle
    }
    [decimal[]]$salesLines = $openingLines.Clone()
    $wc = $initialWC
    $advances = $initialAdvances
    $productive = $initialProductive
    $legacy = $initialLegacy
    $debt = $initialDebt
    $equity = $initialEquity
    $initialSales = SegmentTotals $openingLines
    $priorSales = $initialSales.T
    [decimal]$df = 1
    [decimal]$presentCash = 0
    $hold = $null
    $firstJanNov = [decimal]0
    $rows = @(foreach ($year in 1..10) {
        $index = [math]::Min($year - 1, 4)
        [decimal]$firstLeg = [decimal]$index / 4
        [decimal]$fade = [decimal][math]::Max(0, $year - 5) / 5
        $held = $mode -eq 'Held' -and $year -gt 5
        $matureRates = @($case.MerchantGross[5],$case.FinancialGross[5],$case.Sales[5],$case.RD,$case.Overhead[5],$case.SBC)
        $expenseRates = @(
            (Interpolate $case.MerchantGross[$index] $matureRates[0] $fade)
            (Interpolate $case.FinancialGross[$index] $matureRates[1] $fade)
            (Interpolate $case.Sales[$index] $matureRates[2] $fade)
            $case.RD
            (Interpolate $case.Overhead[$index] $matureRates[4] $fade)
            $case.SBC
        )
        $ordinary = @($case.OtherSMB[$index],$case.Processing[$index],$case.Digital[$index],$case.Issuing[$index],$case.Banking[$index],100)
        $newRates = [decimal[]]::new(8)
        $k = 0
        foreach ($slot in @(1,3,4,5,6,7)) {
            $newRates[$slot] = (Interpolate $ordinary[$k] $case.G $fade) / 10000
            $k++
        }
        $volumes = @($case.CloverVolume[$index],$case.EnterpriseVolume[$index])
        $yields = @($case.CloverYield[$index],$case.EnterpriseYield[$index])
        $finalYields = @($case.LongCloverYield,$case.LongEnterpriseYield)
        foreach ($k in 0..1) {
            [decimal]$terminalYield = [decimal]$finalYields[$k] / 10000
            [decimal]$terminalVolume = (1 + $g) / (1 + $terminalYield) - 1
            [decimal]$yield = Interpolate ([decimal]$yields[$k] / 10000) $terminalYield $fade
            [decimal]$volume = Interpolate ([decimal]$volumes[$k] / 10000) $terminalVolume $fade
            $newRates[2 * $k] = $yield + $volume + $yield * $volume
        }
        foreach ($slot in 0..7) {
            $change = $newRates[$slot]
            if ($year -eq 1) {
                $salesLines[$slot] = $calendar26[$slot] + ($calendar26[$slot] - $decemberLines[$slot]) * $change
            } else {
                $salesLines[$slot] += $salesLines[$slot] * $change
            }
        }
        $sales = SegmentTotals $salesLines
        $cashCosts = CostsBeforeAmort $sales $expenseRates
        [decimal]$recurringDA = $sales.T * (Interpolate $case.DA[$index] $case.DA[5] $fade) / 10000
        [decimal]$acquiredDA = [math]::Min($legacy, [decimal]$legacyAmort[$year - 1])
        [decimal]$contractDA = $sales.T * $contractRate
        if ($year -eq 1) {
            $janNov = @{ M = $sales.M - $decemberSales.M; F = $sales.F - $decemberSales.F; T = $sales.T - $decemberSales.T }
            $firstJanNov = $janNov.T
            $cashCosts = CostsBeforeAmort $janNov $expenseRates
            foreach ($line in @('Gross','Selling','Research','Overhead','SBC')) {
                $cashCosts[$line] += $quarterCosts[$line] / 3
            }
            $recurringDA = $janNov.T * $case.DA[0] / 10000 + [decimal]520 / 3
        }
        [decimal]$eligibleDA = $recurringDA + $acquiredDA - $contractDA
        [decimal]$localCost = $advances * $localMultiple * (Interpolate $initialLocalRate $matureLocalRate $fade)
        [decimal]$profit = $cashCosts.Gross - $cashCosts.Selling - $cashCosts.Research - $cashCosts.Overhead - $cashCosts.SBC - $eligibleDA - $contractDA - $localCost
        [decimal]$wcRate = (Interpolate (Interpolate $case.WC[0] $case.WC[1] $firstLeg) $case.WC[2] $fade) / 10000
        [decimal]$advanceRatio = (Interpolate (Interpolate $case.Advance[0] $case.Advance[1] $firstLeg) $case.Advance[2] $fade) / 10000
        [decimal]$endAdvances = $sales.M * $advanceRatio
        [decimal]$capex = $sales.T * $case.Capex[$index] / 10000
        if ($year -eq 1) { $capex = [decimal]690 / 3 + $firstJanNov * $case.Capex[0] / 10000 }
        if ($fade -gt 0 -and -not $held) {
            [decimal]$stableDA = $sales.T * $case.DA[5] / 10000
            [decimal]$stableWC = $sales.T * $case.WC[2] / 10000
            [decimal]$stableAdvances = $sales.M * $case.Advance[2] / 10000
            $stableCosts = CostsBeforeAmort $sales $matureRates
            [decimal]$stableEBIT = $stableCosts.Gross - $stableCosts.Selling - $stableCosts.Research - $stableCosts.Overhead - $stableCosts.SBC - $stableDA - $stableAdvances * $localMultiple * $matureLocalRate / (1 + $g)
            if ($year -eq 10) { $stableEBIT = $profit }
            [decimal]$stableCapex = $stableDA - $contractDA + $g / $investmentHurdle * $stableEBIT * (1 - $taxRate) - ($stableWC + $stableAdvances) * $g / (1 + $g)
            $capex = Interpolate $capex $stableCapex $fade
        }
        if ($held) {
            $wcRate = $hold.WC / $hold.Sales
            $capex = $sales.T * $hold.Capex / $hold.Sales
            $eligibleDA = $sales.T * $hold.DA / $hold.Sales
            $profit = $sales.T * $hold.EBIT / $hold.Sales
        }
        [decimal]$endWC = $sales.T * $wcRate
        [decimal]$dWC = $endWC - $wc
        [decimal]$dAdvance = $endAdvances - $advances
        [decimal]$investment = $capex - $eligibleDA + $dWC + $dAdvance
        [decimal]$corporateRate = Interpolate $firstLoanRate ([decimal]$case.CostDebt / 10000) $firstLeg
        [decimal]$interest = $corporateRate * $debt
        [decimal]$tax = [math]::Max([decimal]0, ($profit - $interest) * $taxRate - $taxBenefits[$year - 1])
        if ($year -eq 1) {
            [decimal]$decemberInterest = $q4FinancingInterest / 3
            if ($correctTax) { $decemberInterest = $interest / 12 }
            $tax -= ($q4EBIT / 3 - $decemberInterest) * [decimal]'.01'
        }
        [decimal]$ni = $profit - $interest - $tax + 20
        [decimal]$wanted = $investment * $leverage
        if ($mode -eq 'NoBorrow') { $wanted = [math]::Min([decimal]0,$wanted) }
        [decimal]$room = LoanHeadroom $profit ($eligibleDA + $contractDA) $cashCosts.SBC $localCost $endAdvances $debt $year $lease
        [decimal]$borrow = [math]::Min($wanted,$room)
        [decimal]$cash = $ni + $eligibleDA - $capex - $dWC - $dAdvance + $borrow
        if ([math]::Abs($cash - ($ni - $investment + $borrow)) -gt [decimal]'.00000001') { throw "Cash flow fails in period $year." }
        $df *= 1 + $discount
        $presentCash += $cash / $df
        $productive += $capex - ($eligibleDA - $acquiredDA)
        $legacy -= $acquiredDA
        $debt += $borrow
        $equity += $ni - $cash
        $wc = $endWC
        $advances = $endAdvances
        [decimal]$balance = $fixedAssetsNet + $productive + $legacy + $wc + $advances - $debt - $equity - $interestPayable
        if ([math]::Abs($balance) -gt [decimal]'.00000001') { throw "Balance sheet fails in period $year." }
        $row = [pscustomobject]@{
            Year=$year; Sales=$sales.T; Merchant=$sales.M; Financial=$sales.F; Banking=$salesLines[6]; Clover=$salesLines[0]
            Growth=$sales.T/$priorSales-1; EBIT=$profit; AcquiredDA=$acquiredDA; Margin=$profit/$sales.T
            SBC=$cashCosts.SBC; NI=$ni; Interest=$interest; Tax=$tax; DA=$eligibleDA; Capex=$capex; WC=$wc; Advances=$advances
            DeltaWC=$dWC; DeltaAdvances=$dAdvance; NetInv=$investment; Borrow=$borrow; Unmet=$wanted-$borrow
            Cash=$cash; DiscountFactor=$df; PV=$cash/$df; Debt=$debt; Equity=$equity; Balance=$balance
            Gross=$cashCosts.Gross; Selling=$cashCosts.Selling; RD=$cashCosts.Research; Overhead=$cashCosts.Overhead
        }
        $priorSales = $sales.T
        if ($year -eq 5) { $hold = $row }
        $row
    })

    $end = $rows[9]
    [decimal]$scale = 1 + $g
    [decimal]$terminalEBIT = $end.EBIT * $scale
    [decimal]$nopat = $terminalEBIT * (1 - $taxRate)
    [decimal]$terminalNI = $nopat - $debt * $corporateRate * (1 - $taxRate) + 20 * $scale
    [decimal]$terminalInvestment = $nopat * $g / $returnOnCapital
    [decimal]$terminalRoom = LoanHeadroom $terminalEBIT (($end.DA + $end.Sales * $contractRate) * $scale) ($end.SBC * $scale) ($advances * $localMultiple * $matureLocalRate) ($advances * $scale) $debt 11 $lease
    [decimal]$requested = $terminalInvestment * $leverage
    if ($mode -eq 'NoBorrow') { $requested = 0 }
    [decimal]$terminalBorrow = [math]::Min($requested,$terminalRoom)
    [decimal]$terminalCash = $terminalNI - $terminalInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalCash / ($discount - $g)
    [decimal]$terminalPV = $terminalValue / $df
    [decimal]$raw = ($presentCash + $terminalPV + $excess) / $shares
    [decimal]$holdResidual = $terminalInvestment - (($end.Capex - $end.DA) * $scale + ($wc + $advances) * $g)
    if ($mode -eq 'Base' -and $discount -eq $baseRate -and [math]::Abs($holdResidual) -gt [decimal]'.000001') { throw 'Terminal investment does not tie to its allocations.' }
    return [pscustomobject]@{ Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows; PV=$presentCash; PVTerminal=$terminalPV
        EBIT11=$terminalEBIT; NOPAT=$nopat; NI11=$terminalNI; NetInv11=$terminalInvestment; Borrow11=$terminalBorrow
        FCFE11=$terminalCash; TV=$terminalValue; Residual=$holdResidual; JanNov=$firstJanNov; G=$g; R=$returnOnCapital }
}

function AuditWorkout([decimal]$discount, [bool]$includeSwap) {
    [decimal]$factor = 1
    foreach ($year in 1..3) { $factor *= 1 + $discount }
    [decimal]$sale = 2250 * (1 - $taxRate) / $discount
    [decimal]$claims = $recordedDebt + $costAdjustment + $swapMark - $localFunding + $interestPayable + 500
    if ($includeSwap) { $claims += $swapMark }
    [decimal]$recovery = ($sale + $privateAssets / 2 - $claims) / ($factor * $shares)
    return [pscustomobject]@{ Value=[math]::Max([decimal]0,$recovery); Raw=$recovery; Claims=$claims; Sale=$sale; Factor=$factor }
}

function RunValues([string]$id, [decimal]$lease, [bool]$taxFixed, [bool]$swapIncluded) {
    $basis = [decimal]'.01'
    if ($id -eq 'E') {
        $base = AuditWorkout $baseRate $swapIncluded
        return @($base,(AuditWorkout ($baseRate - $basis) $swapIncluded),(AuditWorkout ($baseRate + $basis) $swapIncluded),$base,$base)
    }
    $c = $cases[$id]
    return @(
        (AuditCase $c $baseRate $lease $taxFixed)
        (AuditCase $c ($baseRate - $basis) $lease $taxFixed)
        (AuditCase $c ($baseRate + $basis) $lease $taxFixed)
        (AuditCase $c $baseRate $lease $taxFixed 'NoBorrow')
        (AuditCase $c $baseRate $lease $taxFixed 'Held')
    )
}

function PrintRow([string]$label, [object[]]$data) {
    "$label | " + (($data | ForEach-Object { if ($_ -is [decimal]) { $_.ToString('0.000000000') } else { $_ } }) -join ' | ')
}

PrintRow 'Source check' @($baseRate,$shares,$sepDebt,$sepCapital,$leverage,$sepWC,$sepAdvances,$fixedAssetsNet,$initialCapital,$initialDebt,$initialEquity,$excess,$stubOwnerCash)
PrintRow 'Revenue Q4 M/F/Other/All, EBIT, finance int, NI, December revenue' @($quarterSales.M,$quarterSales.F,$q4[7],$quarterSales.T,$q4EBIT,$q4FinancingInterest,$q4NI,$decemberSales.T)
[decimal]$fy25AdjustedSales = $history.Revenue[0] - 1389
[decimal]$fy26AdjustedSales = $quarterSales.T + $history.Revenue[1] - 1025 - $q4[7]
[decimal]$q4MarginLow = $guide.MarginLow * $fy26AdjustedSales - $guide.AdjustedEBIT9M
[decimal]$q4MarginHigh = $guide.MarginHigh * $fy26AdjustedSales - $guide.AdjustedEBIT9M
[decimal]$q4ComparableEBIT = $q4EBIT + $q4LocalInterest + 310
PrintRow 'Guidance Q4 Merchant/Financial growth, FY26 adjusted revenue growth, Q4 GAAP sales growth from Q3' @(
    ($quarterSales.M/2538 - 1),($quarterSales.F/2362 - 1),($fy26AdjustedSales/$fy25AdjustedSales - 1),($quarterSales.T/$guide.Q3GAAPSales - 1))
PrintRow 'Guidance Q4 EBIT low/high, before other adjustments, Q3 comparable adjustment total, Q4 EPS low/high, model EPS, gross-capex financing at 9% cash FY' @(
    $q4MarginLow,$q4MarginHigh,$q4ComparableEBIT,$guide.Q3Adjustments,
    ($guide.AdjustedEPSLow-$guide.AdjustedEPS9M),($guide.AdjustedEPSHigh-$guide.AdjustedEPS9M),($q4NI/$shares),
    (690 - ($fy26AdjustedSales*$guide.CashCapexIllustration-$history.CashCapex[1])))
PrintRow 'Acquisition inclusive ROIC FY24/FY25/TTM and normalized FY25/TTM pre-acquired D&A margins' @(
    (5879*(1-$taxRate)/(($historicCapital.Dec23+$historicCapital.Dec24)/2)),
    ((5818-120)*(1-$taxRate)/(($historicCapital.Dec24+$historicCapital.Dec25)/2)),
    ($trailing.NormalizedEBIT*(1-$taxRate)/(($historicCapital.Sep25+$sepCapital)/2)),
    ((5818-120+1304)/[decimal]21193),(($trailing.NormalizedEBIT+$trailing.AcquiredDA)/$trailing.Revenue))
PrintRow 'December tax change' @((($q4FinancingInterest / 3) - ($initialDebt * $firstLoanRate / 12)) * [decimal]'.01')
foreach ($line in $trailing.Keys) { PrintRow "TTM $line" @($trailing[$line]) }
[decimal]$probSum=0
[decimal]$originalWeighted=0
[decimal]$leaseWeighted=0
[decimal]$taxWeighted=0
[decimal]$finalWeighted=0
foreach ($id in $weights.Keys) {
    $original = RunValues $id $originalLeaseAllowance $false $false
    $afterLease = RunValues $id 0 $false $false
    $afterTax = RunValues $id 0 $true $false
    $final = RunValues $id 0 $true $true
    if ([math]::Abs($original[0].Value - [decimal]$published[$id][0]) -gt [decimal]'.000000001') { throw "Original base fails for $id." }
    foreach ($column in 1..4) {
        if ([decimal]::Round($original[$column].Value,2) -ne [decimal]$published[$id][$column]) { throw "Original sensitivity $column fails for $id." }
    }
    $probSum += $weights[$id]
    $originalWeighted += $weights[$id] * $original[0].Value
    $leaseWeighted += $weights[$id] * $afterLease[0].Value
    $taxWeighted += $weights[$id] * $afterTax[0].Value
    $finalWeighted += $weights[$id] * $final[0].Value
    PrintRow "$id probability, original, lease, tax, final, original raw, final raw" @($weights[$id],$original[0].Value,$afterLease[0].Value,$afterTax[0].Value,$final[0].Value,$original[0].Raw,$final[0].Raw)
    PrintRow "$id original shock-/shock+/no debt/held" @($original[1].Value,$original[2].Value,$original[3].Value,$original[4].Value)
    PrintRow "$id corrected shock-/shock+/no debt/held" @($final[1].Value,$final[2].Value,$final[3].Value,$final[4].Value)
    if ($id -eq 'E') {
        PrintRow 'E claims original/final, sale, shocked raw low/high' @($original[0].Claims,$final[0].Claims,$final[0].Sale,$final[1].Raw,$final[2].Raw)
        continue
    }
    $f = $final[0]
    PrintRow "$id corrected PV explicit/terminal, EBIT11/NOPAT/NI11/net investment/borrow/FCFE/TV, held residual" @($f.PV,$f.PVTerminal,$f.EBIT11,$f.NOPAT,$f.NI11,$f.NetInv11,$f.Borrow11,$f.FCFE11,$f.TV,$final[4].Residual)
    PrintRow "$id original net debt P3/P4; corrected P3/P4/P10; pre-fade and P10 EBIT margin/capex ratio" @($original[0].Rows[2].Borrow,$original[0].Rows[3].Borrow,$f.Rows[2].Borrow,$f.Rows[3].Borrow,$f.Rows[9].Debt,$f.Rows[4].Margin,($f.Rows[4].Capex/$f.Rows[4].Sales),$f.Rows[9].Margin,($f.Rows[9].Capex/$f.Rows[9].Sales))
    PrintRow "$id P1 Jan-Nov/P1 sales, P5 and P10 sales, P1/P5/P10 EBIT, P1/P5/P10 pre-acquired DA EBIT, P10 Financial, Banking and Clover" @($f.JanNov,$f.Rows[0].Sales,$f.Rows[4].Sales,$f.Rows[9].Sales,$f.Rows[0].EBIT,$f.Rows[4].EBIT,$f.Rows[9].EBIT,
       ($f.Rows[0].EBIT+$f.Rows[0].AcquiredDA),($f.Rows[4].EBIT+$f.Rows[4].AcquiredDA),($f.Rows[9].EBIT+$f.Rows[9].AcquiredDA),$f.Rows[9].Financial,$f.Rows[9].Banking,$f.Rows[9].Clover)
    PrintRow "$id incremental EBIT/sales P1-5 and P5-10 before acquired amortization" @(
        (($f.Rows[4].EBIT+$f.Rows[4].AcquiredDA-$f.Rows[0].EBIT-$f.Rows[0].AcquiredDA)/($f.Rows[4].Sales-$f.Rows[0].Sales)),
        (($f.Rows[9].EBIT+$f.Rows[9].AcquiredDA-$f.Rows[4].EBIT-$f.Rows[4].AcquiredDA)/($f.Rows[9].Sales-$f.Rows[4].Sales)))
    PrintRow "$id debt actually sought / grows at g, min owner cash, implied protected benchmark weight, g and g/R" @($f.Borrow11,($f.Rows[9].Debt*$f.G),
      ($f.Rows.Cash | Sort-Object | Select-Object -First 1),(($f.R-$baseRate)/([decimal]'.232'-$baseRate)),$f.G,($f.G/$f.R))
    PrintRow "$id P1 and P10 net investment, P10 growth, latter year capex ratios, WC, SBC" @($f.Rows[0].NetInv,$f.Rows[9].NetInv,$f.Rows[9].Growth,($f.Rows[5].Capex/$f.Rows[5].Sales),
      ($f.Rows[9].WC/$f.Rows[9].Sales),($f.Rows[9].SBC/$f.Rows[9].Sales))
    PrintRow "$id P1 NI/DA/capex/changeWC/changeAdvances/new borrowing/owner cash/factor/PV" @($f.Rows[0].NI,$f.Rows[0].DA,$f.Rows[0].Capex,$f.Rows[0].DeltaWC,
      $f.Rows[0].DeltaAdvances,$f.Rows[0].Borrow,$f.Rows[0].Cash,$f.Rows[0].DiscountFactor,$f.Rows[0].PV)
    if ($FullSchedule) { $f.Rows | ConvertTo-Csv -NoTypeInformation }
}
if ($probSum -ne 1) { throw 'Probabilities do not total one.' }
PrintRow 'Weighted original, after lease, after tax, after swap, effects R1/R2/R3' @($originalWeighted,$leaseWeighted,$taxWeighted,$finalWeighted,
    ($leaseWeighted-$originalWeighted),($taxWeighted-$leaseWeighted),($finalWeighted-$taxWeighted))





