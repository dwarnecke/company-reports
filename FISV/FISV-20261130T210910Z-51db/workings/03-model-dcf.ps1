param([switch]$SummaryOnly, [switch]$Compact)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, millions of common shares, and annual basis points in case arrays.
# Treasury November 30 2026 par curve and Damodaran November 1 2026 adjusted payout ERP.
$treasury = [decimal]'0.0493'
$premium = [decimal]'0.0441'
$r = $treasury + $premium
$shares = [decimal]'533.847720'
$valuationDate = [datetime]'2026-11-30'
$probability = [ordered]@{ A = [decimal]'0.40'; B = [decimal]'0.20'; C = [decimal]'0.20'; D = [decimal]'0.15'; E = [decimal]'0.05' }
$preFadeYear = 5

# September 2026 Form 10-Q, balance sheet, Notes 1, 5, 6, 8, 9, 10, 14 and 16.
$sep = @{
    Cash = 545; AvailableCash = 193; PrivateInvestments = 109; Receivables = 3826; OtherCurrent = 3030
    Payables = 4435; ContractLiability = 1014; ContractCosts = 1056; OperatingLeaseCurrent = 112
    InterestPayable = 184; MerchantAdvances = 350; SettlementAdvances = 1004; LocalFunding = 641
    Property = 3367; ExistingAcquiredIntangibles = (4274 + 624 + 128); OtherOperatingIntangibles = (988 + 3450)
    Goodwill = 30953; OperatingAssociates = 1122; OtherLongAssets = 2885; DeferredTaxLiability = 1434
    OtherLongLiabilities = 1218; Equity = 21084; Debt = 27063; DebtHedgeLiability = 99; DebtIssueCost = 142
}
$minimumAvailableCash = [decimal]193
$preValuationBuybacks = [decimal]0 # No verified execution at valuation date. Change to test the cash bridge alone.
$corporateNearTermRate = [decimal]'0.0485'
$localAdvanceFundingRate = [decimal]'0.16548'
$localAdvanceTerminalRate = [decimal]'0.14'
$tax = [decimal]'0.24'
$nearTermLossAndCreditBenefit = @(30, 25, 15, 10, 5, 0, 0, 0, 0, 0)
$associateIncome = [decimal]30 # After investee tax, recurring cash earnings proxy.
$minorityProfit = [decimal]10
$contractAmortizationRatio = [decimal]'0.0108' # FY2025 Note 3: 228 on 21,193 sales.
$laterPostageGrowth = 100
$acquiredAmortization = @(1100, 950, 790, 620, 490, 370, 245, 155, 100, 0)
$covenantMultiple = [decimal]'3.75' # August 2025 credit agreement, Section 6.05.
$covenantOperatingLease = [decimal]763 # FY2025 Note 11 benchmark; September total unavailable.
$sagentGuarantee = [decimal]262 # Q3 2026 Note 8, guarantee term through March 2030.

# Lines: Small Business Clover, other Small Business, Enterprise, Processing,
# Digital Payments, Issuing, Banking, and Corporate postage and other.
# 2025 10-K Note 3 minus nine-month 2025 comparatives. Clover split is estimated.
$priorQ4 = @(740, 946, 587, 265, 960, 792, 610, 384)
$nineMonths26 = @(2100, 2982, 1657, 763, 2854, 2393, 1741, 1025)
# Judgment for Oct-Dec 2026, informed by November earnings call and Q3 results.
$currentQ4 = @(844, 993, 630, 249, 933, 782, 600, 360)
$q4Cost = @{
    MerchantGross = 5550; FinancialGross = 6700; Sales = 1030; RD = 190; Overhead = 810; SBC = 200
    RecurringDA = 520; AcquiredDA = 310; Capex = 690; CloseWorkingCapital = 1400; CloseNetAdvances = 690
    Tax = 2300
}

# First five forecast years, then linear fade to the final inputs in year 10.
# A year-1 rate refers to calendar 2027, with a seasonally weighted November cut.
# Cash gross margins exclude all D&A, SBC, operating advance interest and the separately listed operating costs.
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

# Distressed sale in year three. Growth zero and maintenance equal to D&A in the sale value.
$distress = @{ SaleYear = 3; EBIT = 2250; AdminAndPriority = 500; PrivateAssetRecovery = [decimal]'0.5' }

[decimal]$testDiscount = 1
$testDiscount *= [decimal]'1.10'
$testDiscount *= [decimal]'1.10'
if (([decimal]121 / $testDiscount) -ne 100) { throw 'Known calculation failed.' }

[decimal]$nonOperating = $sep.PrivateInvestments + [math]::Max([decimal]0, [decimal]($sep.AvailableCash - $minimumAvailableCash))
[decimal]$sepOperatingCash = $sep.Cash - ($nonOperating - $sep.PrivateInvestments)
[decimal]$sepDebt = $sep.Debt - $sep.LocalFunding + $sep.DebtHedgeLiability
[decimal]$sepWC = $sep.Receivables + $sep.OtherCurrent - $sep.MerchantAdvances - $sep.SettlementAdvances - $sep.Payables - $sep.ContractLiability + $sep.ContractCosts + $sep.InterestPayable + $sep.OperatingLeaseCurrent
[decimal]$sepNetAdvances = $sep.MerchantAdvances + $sep.SettlementAdvances - $sep.LocalFunding
[decimal]$sepOtherOperating = $sep.OtherLongAssets - $sep.PrivateInvestments - $sep.DeferredTaxLiability - $sep.OtherLongLiabilities - $sep.OperatingLeaseCurrent + $sep.DebtHedgeLiability
[decimal]$fixedOperating = $sepOperatingCash + $sep.Goodwill + $sep.OperatingAssociates + $sepOtherOperating
[decimal]$sepIC = $fixedOperating + $sepWC + $sepNetAdvances + $sep.Property + $sep.OtherOperatingIntangibles + $sep.ExistingAcquiredIntangibles
[decimal]$L = $sepDebt / $sepIC
[decimal]$localToNet = [decimal]$sep.LocalFunding / $sepNetAdvances
if ($sepIC -ne ($sepDebt + $sep.InterestPayable + $sep.Equity - $nonOperating)) { throw 'September balance sheet does not reconcile.' }

function Get-Revenue([decimal[]]$lines) {
    [decimal]$merchant = $lines[0] + $lines[1] + $lines[2] + $lines[3]
    [decimal]$financial = $lines[4] + $lines[5] + $lines[6]
    @{ Merchant = $merchant; Financial = $financial; Total = $merchant + $financial + $lines[7]; Lines = $lines }
}

function Get-OperatingProfit($revenue, $ratios, [decimal]$da, [decimal]$acquiredDA, [decimal]$advanceCost) {
    [decimal]$activeRevenue = $revenue.Merchant + $revenue.Financial
    [decimal]$gross = ($revenue.Merchant * $ratios.MerchantGross + $revenue.Financial * $ratios.FinancialGross) / 10000
    [decimal]$sales = $activeRevenue * $ratios.Sales / 10000
    [decimal]$rd = $activeRevenue * $ratios.RD / 10000
    [decimal]$overhead = $activeRevenue * $ratios.Overhead / 10000
    [decimal]$sbc = $revenue.Total * $ratios.SBC / 10000
    @{ Gross = $gross; Sales = $sales; RD = $rd; Overhead = $overhead; SBC = $sbc
        EBIT = $gross - $sales - $rd - $overhead - $sbc - $da - $acquiredDA - $advanceCost }
}

function Get-Fade([decimal]$start, [decimal]$finish, [decimal]$fraction) {
    $start + ($finish - $start) * $fraction
}

function Get-DebtCapacity([decimal]$ebitda, [decimal]$netAdvances, [int]$year) {
    [decimal]$guarantee = 0
    if ($year -le 3) { $guarantee = $sagentGuarantee }
    $covenantMultiple * $ebitda - $netAdvances * $localToNet - $guarantee - $sep.DebtIssueCost - $covenantOperatingLease + $minimumAvailableCash
}

$fy26 = Get-Revenue @(for ($i = 0; $i -lt 8; $i++) { [decimal]$nineMonths26[$i] + $currentQ4[$i] })
$nov26Revenue = Get-Revenue @(for ($i = 0; $i -lt 8; $i++) { $fy26.Lines[$i] + ([decimal]$priorQ4[$i] - $currentQ4[$i]) / 3 })
$q4 = Get-Revenue $currentQ4
[decimal]$q4AdvanceCost = $sep.LocalFunding * $localAdvanceFundingRate / 4
$q4Profit = Get-OperatingProfit $q4 $q4Cost $q4Cost.RecurringDA $q4Cost.AcquiredDA $q4AdvanceCost
[decimal]$q4Interest = $sepDebt * $corporateNearTermRate / 4
[decimal]$q4NI = ($q4Profit.EBIT - $q4Interest) * (1 - [decimal]$q4Cost.Tax / 10000) + ($associateIncome - $minorityProfit) / 4
[decimal]$stubShare = [decimal]2 / 3
[decimal]$novWC = Get-Fade $sepWC $q4Cost.CloseWorkingCapital $stubShare
[decimal]$novAdvance = Get-Fade $sepNetAdvances $q4Cost.CloseNetAdvances $stubShare
[decimal]$novCoreAsset = $sep.Property + $sep.OtherOperatingIntangibles + ($q4Cost.Capex - $q4Cost.RecurringDA + $q4.Total * $contractAmortizationRatio) * $stubShare
[decimal]$novAcquired = $sep.ExistingAcquiredIntangibles - $q4Cost.AcquiredDA * $stubShare
[decimal]$novIC = $fixedOperating + $novWC + $novAdvance + $novCoreAsset + $novAcquired
[decimal]$stubInvestment = $novIC - $sepIC
[decimal]$stubBorrowing = $L * $stubInvestment
[decimal]$novDebt = $sepDebt + $stubBorrowing
[decimal]$stubOwnerCash = $q4NI * $stubShare - $stubInvestment + $stubBorrowing
[decimal]$excess = $nonOperating + $stubOwnerCash - $preValuationBuybacks
[decimal]$novEquity = $sep.Equity - $nonOperating + $q4NI * $stubShare - $stubOwnerCash
if ([math]::Abs([decimal]($novIC - $novDebt - $sep.InterestPayable - $novEquity)) -gt [decimal]'0.00000001') { throw 'November opening balance sheet does not reconcile.' }

function Invoke-Case($case, [decimal]$discount, [bool]$noBorrowing, [bool]$freeze) {
    [decimal]$g = [decimal]$case.G / 10000
    [decimal]$terminalReturn = $discount
    if ($case.R -gt 0) { $terminalReturn = [decimal]$case.R / 10000 }
    if ($discount -le $g -or $terminalReturn -lt $discount) { throw 'Invalid terminal rate.' }
    [decimal]$debt = $novDebt
    [decimal]$wc = $novWC
    [decimal]$adv = $novAdvance
    [decimal]$coreAsset = $novCoreAsset
    [decimal]$acquired = $novAcquired
    [decimal]$equity = $novEquity
    [decimal]$factor = 1
    [decimal]$pv = 0
    $previous = $nov26Revenue
    $prefade = $null

    $rows = @(for ($p = 1; $p -le 10; $p++) {
        $i = [math]::Min($p - 1, 4)
        [decimal]$fade = [decimal][math]::Max(0, $p - 5) / 5
        [decimal]$cloverYield = (Get-Fade $case.CloverYield[$i] $case.LongCloverYield $fade) / 10000
        [decimal]$enterpriseYield = (Get-Fade $case.EnterpriseYield[$i] $case.LongEnterpriseYield $fade) / 10000
        [decimal]$cloverMatureVolume = 10000 * ((1 + $g) / (1 + [decimal]$case.LongCloverYield / 10000) - 1)
        [decimal]$enterpriseMatureVolume = 10000 * ((1 + $g) / (1 + [decimal]$case.LongEnterpriseYield / 10000) - 1)
        $rates = @(
            ((1 + (Get-Fade $case.CloverVolume[$i] $cloverMatureVolume $fade) / 10000) * (1 + $cloverYield) - 1)
            ((Get-Fade $case.OtherSMB[$i] $case.G $fade) / 10000)
            ((1 + (Get-Fade $case.EnterpriseVolume[$i] $enterpriseMatureVolume $fade) / 10000) * (1 + $enterpriseYield) - 1)
            ((Get-Fade $case.Processing[$i] $case.G $fade) / 10000)
            ((Get-Fade $case.Digital[$i] $case.G $fade) / 10000)
            ((Get-Fade $case.Issuing[$i] $case.G $fade) / 10000)
            ((Get-Fade $case.Banking[$i] $case.G $fade) / 10000)
            ((Get-Fade $laterPostageGrowth $case.G $fade) / 10000)
        )
        if ($p -eq 1) {
            $calendar27 = Get-Revenue @(for ($j = 0; $j -lt 8; $j++) { $fy26.Lines[$j] * (1 + $rates[$j]) })
            $revenue = Get-Revenue @(for ($j = 0; $j -lt 8; $j++) {
                [decimal]$dec26 = $q4.Lines[$j] / 3
                [decimal]$dec27 = $q4.Lines[$j] * (1 + $rates[$j]) / 3
                $dec26 + $calendar27.Lines[$j] - $dec27
            })
            $december26 = Get-Revenue @(foreach ($line in $q4.Lines) { $line / 3 })
            $janNov27 = Get-Revenue @(for ($j = 0; $j -lt 8; $j++) { $revenue.Lines[$j] - $december26.Lines[$j] })
        } else {
            $revenue = Get-Revenue @(for ($j = 0; $j -lt 8; $j++) { $previous.Lines[$j] * (1 + $rates[$j]) })
        }
        $ratios = @{
            MerchantGross = (Get-Fade $case.MerchantGross[$i] $case.MerchantGross[5] $fade)
            FinancialGross = (Get-Fade $case.FinancialGross[$i] $case.FinancialGross[5] $fade)
            Sales = (Get-Fade $case.Sales[$i] $case.Sales[5] $fade)
            Overhead = (Get-Fade $case.Overhead[$i] $case.Overhead[5] $fade)
            RD = $case.RD; SBC = $case.SBC
        }
        [decimal]$wcRatio = (Get-Fade (Get-Fade $case.WC[0] $case.WC[1] ([decimal]$i / 4)) $case.WC[2] $fade) / 10000
        [decimal]$advRatio = (Get-Fade (Get-Fade $case.Advance[0] $case.Advance[1] ([decimal]$i / 4)) $case.Advance[2] $fade) / 10000
        if ($freeze -and $p -gt $preFadeYear) { $wcRatio = $prefade.WCRatio }
        [decimal]$newWC = $revenue.Total * $wcRatio
        [decimal]$newAdvance = $revenue.Merchant * $advRatio
        [decimal]$deltaWC = $newWC - $wc
        [decimal]$deltaAdvance = $newAdvance - $adv
        [decimal]$advanceRate = Get-Fade $localAdvanceFundingRate $localAdvanceTerminalRate $fade
        [decimal]$advanceCost = $adv * $localToNet * $advanceRate
        [decimal]$loanRate = Get-Fade $corporateNearTermRate ([decimal]$case.CostDebt / 10000) ([decimal][math]::Min($p - 1, 4) / 4)
        [decimal]$acquiredDA = [math]::Min($acquired, [decimal]$acquiredAmortization[$p - 1])
        [decimal]$contractDA = $revenue.Total * $contractAmortizationRatio
        [decimal]$coreDA = $revenue.Total * (Get-Fade $case.DA[$i] $case.DA[5] $fade) / 10000
        if ($p -eq 1) { $coreDA = $janNov27.Total * $case.DA[0] / 10000 + [decimal]$q4Cost.RecurringDA / 3 }
        if ($freeze -and $p -gt $preFadeYear) { $coreDA = $prefade.TotalDA / $prefade.Revenue * $revenue.Total - $acquiredDA + $contractDA }
        if ($p -eq 1) {
            $op = Get-OperatingProfit $janNov27 $ratios ($coreDA - [decimal]$q4Cost.RecurringDA / 3) ($acquiredDA - [decimal]$q4Cost.AcquiredDA / 3) ($advanceCost - $q4AdvanceCost / 3)
            foreach ($key in @('Gross', 'Sales', 'RD', 'Overhead', 'SBC', 'EBIT')) { $op[$key] += $q4Profit[$key] / 3 }
        } else {
            $op = Get-OperatingProfit $revenue $ratios $coreDA $acquiredDA $advanceCost
        }
        if ($freeze -and $p -gt $preFadeYear) {
            [decimal]$heldEBIT = $revenue.Total * $prefade.Margin
            $op.Overhead += $op.EBIT - $heldEBIT
            $op.EBIT = $heldEBIT
        }

        # Compute the sustainable gross capex ratio from the specified year-11 net investment.
        # Working capital and advances have revenue ratios, so the remaining investment is capacity capex.
        $matureRatios = @{ MerchantGross = $case.MerchantGross[5]; FinancialGross = $case.FinancialGross[5]
            Sales = $case.Sales[5]; RD = $case.RD; Overhead = $case.Overhead[5]; SBC = $case.SBC }
        [decimal]$matureDA = $revenue.Total * $case.DA[5] / 10000
        [decimal]$matureAdvanceCost = $revenue.Merchant * $case.Advance[2] / 10000 * $localToNet * $localAdvanceTerminalRate / (1 + $g)
        $matureOp = Get-OperatingProfit $revenue $matureRatios $matureDA 0 $matureAdvanceCost
        if ($p -eq 10 -and !$freeze) { $matureOp.EBIT = $op.EBIT }
        [decimal]$matureOther = ($revenue.Total * $case.WC[2] / 10000 + $revenue.Merchant * $case.Advance[2] / 10000) * $g / (1 + $g)
        # Use the base reinvestment hurdle to set the operating forecasts under discount sensitivities.
        [decimal]$baseR = $r
        if ($case.R -gt 0) { $baseR = [decimal]$case.R / 10000 }
        [decimal]$matureCapex = $matureDA - $contractDA + $g / $baseR * $matureOp.EBIT * (1 - $tax) - $matureOther
        [decimal]$capex = Get-Fade ($revenue.Total * $case.Capex[$i] / 10000) $matureCapex $fade
        if ($p -eq 1) { $capex = $janNov27.Total * $case.Capex[0] / 10000 + [decimal]$q4Cost.Capex / 3 }
        if ($freeze -and $p -gt $preFadeYear) { $capex = $prefade.Capex / $prefade.Revenue * $revenue.Total }
        [decimal]$interest = $debt * $loanRate
        [decimal]$pretax = $op.EBIT - $interest
        [decimal]$incomeTax = [math]::Max([decimal]0, [decimal]($pretax * $tax - $nearTermLossAndCreditBenefit[$p - 1]))
        if ($p -eq 1) { $incomeTax -= (($q4Profit.EBIT - $q4Interest) / 3) * ($tax - [decimal]$q4Cost.Tax / 10000) }
        [decimal]$ni = $pretax - $incomeTax + $associateIncome - $minorityProfit
        [decimal]$da = $coreDA - $contractDA + $acquiredDA
        [decimal]$investment = $capex - $da + $deltaWC + $deltaAdvance
        [decimal]$covenantEBITDA = $op.EBIT + $da + $contractDA + $op.SBC + $advanceCost
        [decimal]$capacity = Get-DebtCapacity $covenantEBITDA $newAdvance $p
        [decimal]$desiredBorrowing = $L * $investment
        if ($noBorrowing) { $desiredBorrowing = [math]::Min([decimal]0, $desiredBorrowing) }
        [decimal]$borrowing = [math]::Min($desiredBorrowing, [decimal]($capacity - $debt))
        [decimal]$fcfe = $ni - $investment + $borrowing
        [decimal]$beginDebt = $debt
        $debt += $borrowing
        $wc = $newWC
        $adv = $newAdvance
        $coreAsset += $capex - $coreDA + $contractDA
        $acquired -= $acquiredDA
        $equity += $ni - $fcfe
        [decimal]$ic = $fixedOperating + $wc + $adv + $coreAsset + $acquired
        [decimal]$balanceError = $ic - ($debt + $sep.InterestPayable + $equity)
        if ([math]::Abs($balanceError) -gt [decimal]'0.00000001') { throw "Balance sheet error at ${p}: $balanceError" }
        $factor *= 1 + $discount
        $pv += $fcfe / $factor
        $row = [pscustomobject]@{
            Year = $p; End = $valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue = $revenue.Total
            Merchant = $revenue.Merchant; Financial = $revenue.Financial; Other = $revenue.Lines[7]
            Growth = $revenue.Total / $previous.Total - 1; Gross = $op.Gross; Sales = $op.Sales; RD = $op.RD; Overhead = $op.Overhead
            SBC = $op.SBC; AdvanceCost = $advanceCost; EBIT = $op.EBIT; Margin = $op.EBIT / $revenue.Total
            DebtRate = $loanRate; OpeningDebt = $beginDebt; Interest = $interest; Tax = $incomeTax; NI = $ni
            DA = $coreDA - $contractDA; ContractDA = $contractDA; AcqDA = $acquiredDA; TotalDA = $da; Capex = $capex; ChangeWC = $deltaWC; OtherInvestment = $deltaAdvance
            NetInvestment = $investment; NetBorrow = $borrowing; FCFE = $fcfe; PV = $fcfe / $factor
            WCRatio = $wcRatio; WC = $wc; Advances = $adv; ProductiveAssets = $coreAsset; LegacyIntangibles = $acquired
            FixedOperating = $fixedOperating; IC = $ic; Debt = $debt; TimingPayable = $sep.InterestPayable; Equity = $equity; Check = $balanceError
            Headroom = $capacity - $debt; DesiredBorrow = $desiredBorrowing; BorrowingConstrained = ($borrowing -lt $desiredBorrowing)
            Clover = $revenue.Lines[0]; Legacy = $revenue.Lines[1]; Enterprise = $revenue.Lines[2]; Processing = $revenue.Lines[3]
            Digital = $revenue.Lines[4]; Issuing = $revenue.Lines[5]; Banking = $revenue.Lines[6]
        }
        if ($p -eq $preFadeYear) { $prefade = $row }
        $previous = $revenue
        $row
    })
    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * (1 + $g)
    [decimal]$ebit11 = $last.Margin * $revenue11
    [decimal]$interest11 = $last.DebtRate * $last.Debt
    [decimal]$nopat11 = $ebit11 * (1 - $tax)
    [decimal]$ni11 = ($ebit11 - $interest11) * (1 - $tax) + ($associateIncome - $minorityProfit) * (1 + $g)
    [decimal]$investment11 = $g / $terminalReturn * $nopat11
    [decimal]$capex11 = $last.Capex * (1 + $g)
    [decimal]$da11 = $last.TotalDA * (1 + $g)
    [decimal]$wc11 = $last.WC * $g
    [decimal]$advance11 = $last.Advances * $g
    [decimal]$investmentAllocationDifference = $investment11 - ($capex11 - $da11 + $wc11 + $advance11)
    [decimal]$covenantEBITDA11 = $ebit11 + $da11 + $revenue11 * $contractAmortizationRatio + $last.SBC * (1 + $g) + $last.Advances * $localToNet * $localAdvanceTerminalRate
    [decimal]$capacity11 = Get-DebtCapacity $covenantEBITDA11 ($last.Advances * (1 + $g)) 11
    [decimal]$desiredBorrowing11 = $L * $investment11
    if ($noBorrowing) { $desiredBorrowing11 = [math]::Min([decimal]0, $desiredBorrowing11) }
    [decimal]$borrow11 = [math]::Min($desiredBorrowing11, [decimal]($capacity11 - $last.Debt))
    [decimal]$flow11 = $ni11 - $investment11 + $borrow11
    [decimal]$tv = $flow11 / ($discount - $g)
    [decimal]$pvTV = $tv / $factor
    [decimal]$raw = ($pv + $pvTV + $excess) / $shares
    [pscustomobject]@{
        Rows = $rows; P1Dec = $december26; P1JanNov = $janNov27; Calendar27 = $calendar27
        PVExplicit = $pv; P10 = $last; G = $g; R = $terminalReturn; ReinvestmentRate = $g / $terminalReturn; Rev11 = $revenue11
        EBIT11 = $ebit11; Int11 = $interest11; NOPAT11 = $nopat11; NI11 = $ni11; Inv11 = $investment11
        Capex11 = $capex11; DA11 = $da11; WC11 = $wc11; Advance11 = $advance11; ExtraTerminalInvestment = $investmentAllocationDifference
        DebtChange11 = $borrow11; FCFE11 = $flow11; TV = $tv; PVTV = $pvTV; Raw = $raw; FairValue = [math]::Max([decimal]0, $raw)
    }
}

function Get-Distress([decimal]$rate) {
    [decimal]$df = 1
    for ($p = 0; $p -lt $distress.SaleYear; $p++) { $df *= 1 + $rate }
    [decimal]$sale = $distress.EBIT * (1 - $tax) / $rate
    [decimal]$claims = $sep.Debt + $sep.DebtIssueCost + $sep.DebtHedgeLiability - $sep.LocalFunding + $sep.InterestPayable + $distress.AdminAndPriority
    [decimal]$assets = $sale + $nonOperating * $distress.PrivateAssetRecovery
    [decimal]$raw = ($assets - $claims) / $df / $shares
    [pscustomobject]@{ Assets = $assets; Sale = $sale; Claims = $claims; Raw = $raw; FairValue = [math]::Max([decimal]0, $raw) }
}

# Historical ROIC: normalized EBIT before geographic interest reclassification, constant 24% tax,
# average operating capital inclusive of acquisition goodwill, financing accrual similar to opening.
$histIC23 = [decimal](23118 - 442 + 30508 + 298 - 156)
$histIC24 = [decimal](24840 - 784 + 27686 + 335 - 250)
$histIC25 = [decimal](28997 - 762 + 25809 + 417 - 126)
$histICSep25 = [decimal](30199 - 876 + 25144 + 212 - 254)
[pscustomobject]@{ Discount = $r; L = $L; Shares = $shares; SepOperatingCapital = $sepIC; SepFinancingDebt = $sepDebt
    SepWorkingCapital = $sepWC; SepNetAdvances = $sepNetAdvances; SepFixedOperating = $fixedOperating
    NovOperatingCapital = $novIC; NovDebt = $novDebt; NovWC = $novWC; NovAdvance = $novAdvance; NovProductive = $novCoreAsset
    NovAcquired = $novAcquired; NovEquity = $novEquity; ExcessAssets = $excess; SepPrivateAssets = $nonOperating
    Q4Merchant = $q4.Merchant; Q4Financial = $q4.Financial; Q4Other = $q4.Lines[7]; Q4Revenue = $q4.Total
    Q4EBIT = $q4Profit.EBIT; Q4Interest = $q4Interest; Q4NI = $q4NI; StubNI = $q4NI * $stubShare
    StubInvestment = $stubInvestment; StubDebtChange = $stubBorrowing; StubOwnerCash = $stubOwnerCash
    HistIC23 = $histIC23; HistIC24 = $histIC24; HistIC25 = $histIC25; HistICSep25 = $histICSep25
    FY24ROIC = 5879 * (1 - $tax) / (($histIC23 + $histIC24) / 2)
    FY25ROIC = 5698 * (1 - $tax) / (($histIC24 + $histIC25) / 2)
    TTMROIC = 3988 * (1 - $tax) / (($histICSep25 + $sepIC) / 2)
} | Format-List

[decimal]$weighted = 0
$summaries = foreach ($key in $probability.Keys) {
    if ($key -eq 'E') {
        $base = Get-Distress $r
        $low = Get-Distress ($r - [decimal]'0.01')
        $high = Get-Distress ($r + [decimal]'0.01')
        $weighted += $probability[$key] * $base.FairValue
        if (!$SummaryOnly) { $base | Format-List | Out-Host }
        [pscustomobject]@{ ID = $key; Prob = $probability[$key]; Equity = $base.FairValue; Raw = $base.Raw
            Less100bp = $low.FairValue; Plus100bp = $high.FairValue; NoBorrowing = $base.FairValue; HoldRatios = $base.FairValue }
        continue
    }
    $case = $cases[$key]
    $base = Invoke-Case $case $r $false $false
    $low = Invoke-Case $case ($r - [decimal]'0.01') $false $false
    $high = Invoke-Case $case ($r + [decimal]'0.01') $false $false
    $unfunded = Invoke-Case $case $r $true $false
    $held = Invoke-Case $case $r $false $true
    $weighted += $probability[$key] * $base.FairValue
    if ([math]::Abs([decimal]$base.ExtraTerminalInvestment) -gt [decimal]'0.000001') { throw "Base terminal reinvestment does not reconcile for $key." }
    if (!$SummaryOnly) {
        "$key $($case.Name)" | Out-Host
        if ($Compact) {
            foreach ($row in $base.Rows) {
                $cells = foreach ($col in @('Year','Merchant','Financial','Other','Revenue','Growth','EBIT','Margin','Interest','Tax','NI','TotalDA','Capex','ChangeWC','OtherInvestment','NetBorrow','FCFE','PV')) {
                    if ($col -eq 'Growth' -or $col -eq 'Margin') { [decimal]::Round($row.$col * 100, 2) }
                    else { [decimal]::Round([decimal]$row.$col, 0) }
                }
                ('| ' + ($cells -join ' | ') + ' |') | Out-Host
            }
            'Balance snapshots' | Out-Host
            foreach ($row in $base.Rows) {
                $cells = foreach ($col in @('Year','WC','Advances','ProductiveAssets','LegacyIntangibles','IC','Debt','Equity','Headroom')) { [decimal]::Round([decimal]$row.$col, 0) }
                ('| ' + ($cells -join ' | ') + ' |') | Out-Host
            }
        } else { $base.Rows | ConvertTo-Csv -NoTypeInformation | Out-Host }
        $base | Select-Object PVExplicit, G, R, ReinvestmentRate, Rev11, EBIT11, Int11, NOPAT11, NI11, Inv11, Capex11, DA11, WC11, Advance11, DebtChange11, FCFE11, TV, PVTV, Raw, FairValue | Format-List | Out-Host
        $base.P1Dec, $base.P1JanNov, $base.Calendar27 | ForEach-Object { 'P1 components: ' + ($_.Lines -join ', ') + ' | ' + $_.Total } | Out-Host
        'Held terminal reinvestment allocation residual: ' + $held.ExtraTerminalInvestment | Out-Host
        'Constrained base borrowing years: ' + (($base.Rows | Where-Object BorrowingConstrained | ForEach-Object Year) -join ', ') | Out-Host
    }
    [pscustomobject]@{ ID = $key; Prob = $probability[$key]; Equity = $base.FairValue; Raw = $base.Raw
        Less100bp = $low.FairValue; Plus100bp = $high.FairValue; NoBorrowing = $unfunded.FairValue; HoldRatios = $held.FairValue }
}
if ($Compact) {
    foreach ($summary in $summaries) {
        $cells = foreach ($col in @('Prob','Equity','Raw','Less100bp','Plus100bp','NoBorrowing','HoldRatios')) { [decimal]::Round([decimal]$summary.$col, 2).ToString('F2') }
        ('| ' + $summary.ID + ' | ' + ($cells -join ' | ') + ' |') | Out-Host
    }
} else { $summaries | Format-Table -AutoSize }
'Probability-weighted equity per share: ' + $weighted
