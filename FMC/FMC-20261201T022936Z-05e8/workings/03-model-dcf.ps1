# FMC model as of 2026-11-30. All money values are USD millions except per-share amounts.
# References and locations are in the Model report. Ratios expressed as percentage points
# in scenario arrays are divided by 100 when used. Array elements are periods 2 through 10.
$treasury = [decimal] 0.0493
$erp = [decimal] 0.0441
$valuationDate = [datetime] '2026-11-30'
$shares = [decimal] 156.0
$rateShock = [decimal] 0.01

# FMC September 2026 10-Q balance sheet, Notes 3, 8, 9, 11 and October dividend.
$opening = @{
    Assets = [decimal] 7909.8; Debt = [decimal] 4177.7; Common = [decimal] -19.4
    Nci = [decimal] 28.9; Cash = [decimal] 735.8; ForeignCash = [decimal] 486.1
    DomesticOperatingCash = [decimal] 150; OctoberDividend = [decimal] 12.6
    TradeAssets = [decimal[]] @(1723.1, 1326.5)
    TradeLiabilities = [decimal[]] @(723.9, 67.8, 811.9, 51.6)
    ProductiveAssets = [decimal] 2487.8; IndiaNetAssets = [decimal] 282.6
    Environmental = [decimal] 679.1; Restructuring = [decimal] 152.2
    Corteva = [decimal] 200; OtherInvestments = [decimal] 21
    OperatingLeaseLiability = [decimal] 118.6; PostretirementLiability = [decimal] 19.8
}
# Adjusted Q4 guidance midpoint and model timing assumptions.
$fourthQuarter = @{
    Revenue = [decimal] 1090; AdjustedEbitda = [decimal] 220
    NewActiveSales = [decimal] 75; Da = [decimal] 42; Sga = [decimal] 185
    Research = [decimal] 65; AnnualCapexGuidanceMid = [decimal] 50
    YtdCapex = [decimal] 29.7; DecShare = [decimal] .40
    NextYearQ4RevenueShare = [decimal] .31; NextYearDa = [decimal] 158
}
$common = @{
    SaleProceeds = [decimal] 300; DelawareBasis = [decimal] 40
    TotalRevolver = [decimal] 2000; UnusedRevolver = [decimal] 1661.4
    EnvironmentalCash = [decimal[]] @(85,80,75,72,70,68,65,60,55,49.1)
    NciRate = [decimal] .0006; SbcRate = [decimal] .007
    DebtRepaymentShare = [decimal] .55; IncrementalLeverageLimit = [decimal] 3.75
    PreFadePeriod = 5; SalePeriod = 2
    ArystaPrice = [decimal] 4200; ArystaEbitda = [decimal] 424
    SaleMultiple = [decimal] 8
}
$probabilities = [ordered] @{ A = [decimal] .25; B = [decimal] .45; C = [decimal] .05; D = [decimal] .25 }
$scenarios = [ordered] @{
    A = @{
        Name = 'Protected Renewal'; LongGrowth = [decimal] .020
        Fiscal27Legacy = [decimal] 3100; Fiscal27New = [decimal] 440
        Fiscal27Gross = [decimal] .390; Fiscal27Sga = [decimal] .159
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 95; EarlyCashSweep = [decimal] 1
        LegacyGrowth = [decimal[]] @(1.8,1.8,2,2,2,2,1.8,1.6,1.5)
        NewGrowth = [decimal[]] @(29,24,18,15,12,9,7,5.5,4.5)
        Gross = [decimal[]] @(40.6,41.6,42.2,42.4,42.1,41.7,41.3,40.9,40.5)
        Sga = [decimal[]] @(15.6,15.5,15.3,15.2,15.2,15.2,15.3,15.4,15.4)
        Research = [decimal[]] @(7.4,7.3,7.2,7.1,7.1,7.1,7.1,7.1,7.1)
        Capex = [decimal[]] @(2.8,2.9,3,3,3.05,3.1,3.1,3.15,3.2)
        Da = [decimal[]] @(4.1,3.9,3.7,3.55,3.4,3.25,3.1,3.0,2.9)
        Wc = [decimal[]] @(37.5,36.8,36,35.8,35.5,35.2,34.9,34.6,34.3,34)
        Tax = [decimal[]] @(13,14,15,16,17,18,19,20,20,20)
        Coupon = [decimal[]] @(6.85,7.10,7.25,7.15,7.10,7,6.9,6.8,6.75,6.75)
        Software = [decimal[]] @(10,11,12,13,14,15,15,16,16,17)
        Restructuring = [decimal[]] @(110,75,25,0,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,15,35,40,40,35,35,0,0,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,25,25,25,25,25)
    }
    B = @{
        Name = 'Competitive Reset'; LongGrowth = [decimal] .0175
        Fiscal27Legacy = [decimal] 3050; Fiscal27New = [decimal] 320
        Fiscal27Gross = [decimal] .378; Fiscal27Sga = [decimal] .162
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 85; EarlyCashSweep = [decimal] .85
        LegacyGrowth = [decimal[]] @(-.5,.6,1,1.3,1.5,1.5,1.4,1.3,1.2)
        NewGrowth = [decimal[]] @(16,15,12,9,7.5,6,5,4.3,3.8)
        Gross = [decimal[]] @(38.2,38.7,39.0,39.2,39.1,38.9,38.7,38.4,38.2)
        Sga = [decimal[]] @(16.1,16,15.9,15.8,15.8,15.85,15.9,15.9,15.9)
        Research = [decimal[]] @(7.3,7.2,7.1,7,7,7,7,7,7)
        Capex = [decimal[]] @(2.55,2.65,2.7,2.7,2.75,2.8,2.8,2.85,2.9)
        Da = [decimal[]] @(4.35,4.15,3.95,3.75,3.5,3.3,3.1,2.9,2.75)
        Wc = [decimal[]] @(39,38.5,38.2,38,37.9,37.8,37.7,37.6,37.5,37.5)
        Tax = [decimal[]] @(13,14,15,16,17,18,19,20,21,21)
        Coupon = [decimal[]] @(6.85,7.45,8.15,8.25,8.25,8.15,8.1,8,7.9,7.9)
        Software = [decimal[]] @(9,9,10,10,10,11,11,11,12,12)
        Restructuring = [decimal[]] @(115,85,30,0,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,0,0,30,30,35,35,35,35,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name = 'Strategic Sale'; LongGrowth = [decimal] .020
        Fiscal27Legacy = [decimal] 3070; Fiscal27New = [decimal] 365
        Fiscal27Gross = [decimal] .384; Fiscal27Sga = [decimal] .161
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 90; EarlyCashSweep = [decimal] .75
        LegacyGrowth = [decimal[]] @(1,1.5,1.8,2,1.8,1.8,1.7,1.6,1.5)
        NewGrowth = [decimal[]] @(22,18,15,13,10,8,6,5,4)
        Gross = [decimal[]] @(39.0,40.3,41.3,41.7,41.5,41.2,40.9,40.6,40.3)
        Sga = [decimal[]] @(16,15.2,14.9,14.7,14.8,14.9,15,15.1,15.1)
        Research = [decimal[]] @(7.4,7.3,7.2,7.1,7.1,7.1,7.1,7.1,7.1)
        Capex = [decimal[]] @(2.7,2.9,3,3,3.05,3.1,3.1,3.15,3.15)
        Da = [decimal[]] @(4.25,4,3.8,3.6,3.4,3.2,3.1,3,2.9)
        Wc = [decimal[]] @(38.6,38,37,36.4,36,35.7,35.4,35.2,35.1,35)
        Tax = [decimal[]] @(13,14,16,17,18,19,20,20,20.5,20.5)
        Coupon = [decimal[]] @(6.85,7.35,6.75,6.75,6.7,6.65,6.6,6.6,6.6,6.6)
        Software = [decimal[]] @(10,11,14,14,14,15,15,15,16,16)
        Restructuring = [decimal[]] @(110,80,40,10,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,10,30,40,40,40,40,0,0,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,40,40,40,40,40)
    }
}
$distress = @{
    EventPeriod = 2; SustainableEbitda = [decimal] 420; EnterpriseMultiple = [decimal] 6
    IndiaNetProceeds = [decimal] 175; DelawareNetProceeds = [decimal] 90
    DipAndAdministration = [decimal] 90; SecuredNotes = [decimal] 1200
    Revolver = [decimal] 150; CortevaClaim = [decimal] 200
    EstateEnvironmentalClaim = [decimal] 420; Hybrid = [decimal] 750
}

function Get-Sum {
    param([decimal[]] $Values)
    $result = [decimal] 0
    foreach ($value in $Values) { $result += $value }
    return $result
}

function Get-DiscountFactors {
    param([decimal] $DiscountRate, [int] $Periods)
    $factor = [decimal] 1
    $factor
    for ($period = 1; $period -le $Periods; $period++) {
        $factor /= 1 + $DiscountRate
        $factor
    }
}

$testFactors = @(Get-DiscountFactors -DiscountRate .25 -Periods 2)
if ($testFactors[2] * [decimal] 156.25 -ne [decimal] 100) {
    throw 'Known two-period present-value example failed.'
}
if ((Get-Sum @($probabilities.Values)) -ne 1) { throw 'Probability total failed.' }

$discountRate = $treasury + $erp
$cashInOperations = $opening.ForeignCash + $opening.DomesticOperatingCash
$excess = $opening.Cash - $cashInOperations - $opening.OctoberDividend
$investedCapital = $opening.Debt + $opening.Common + $opening.Nci
$debtShare = $opening.Debt / $investedCapital
$openingWorkingCapital = (Get-Sum $opening.TradeAssets) - (Get-Sum $opening.TradeLiabilities)
$otherOperatingNet = $investedCapital - $opening.Cash - $openingWorkingCapital -
    $opening.ProductiveAssets - $opening.IndiaNetAssets + $opening.Environmental +
    $opening.Restructuring + $opening.Corteva
$openingCommonOperating = $opening.Common - $opening.OctoberDividend - $excess

# First fiscal stub uses October guidance and a reinvestment timing convention, all ex India.
$q4Gross = $fourthQuarter.AdjustedEbitda - $fourthQuarter.Da + $fourthQuarter.Sga + $fourthQuarter.Research
$q4Capex = $fourthQuarter.AnnualCapexGuidanceMid - $fourthQuarter.YtdCapex
$nextYearRemaining = 1 - $fourthQuarter.DecShare * $fourthQuarter.NextYearQ4RevenueShare

function Get-Case {
    param(
        [string] $Id, [decimal] $Rate,
        [switch] $NoNewBorrowing, [switch] $HoldRatios
    )

    $s = $scenarios[$Id]
    $df = @(Get-DiscountFactors $Rate 10)
    $openingDebt = $opening.Debt
    $equity = $openingCommonOperating
    $workingCapital = $openingWorkingCapital
    $fixedAssets = $opening.ProductiveAssets
    $heldAssets = $opening.IndiaNetAssets
    $env = $opening.Environmental
    $restructure = $opening.Restructuring
    $deferred = $opening.Corteva
    $previousRevenue = [decimal] 0
    $legacy = [decimal] 0
    $newProducts = [decimal] 0
    $pvExplicit = [decimal] 0
    $rows = @(
        for ($year = 1; $year -le 10; $year++) {
            $i = $year - 1
            if ($year -eq 1) {
                $legacy = ($fourthQuarter.Revenue - $fourthQuarter.NewActiveSales) * $fourthQuarter.DecShare +
                    $s.Fiscal27Legacy * $nextYearRemaining
                $newProducts = $fourthQuarter.NewActiveSales * $fourthQuarter.DecShare + $s.Fiscal27New * $nextYearRemaining
                $fiscalStubRevenue = ($s.Fiscal27Legacy + $s.Fiscal27New) * $nextYearRemaining
                $gross = $q4Gross * $fourthQuarter.DecShare + $s.Fiscal27Gross * $fiscalStubRevenue
                $sga = $fourthQuarter.Sga * $fourthQuarter.DecShare + $s.Fiscal27Sga * $fiscalStubRevenue
                $research = $fourthQuarter.Research * $fourthQuarter.DecShare + $s.Fiscal27Research * $fiscalStubRevenue
                $capex = $q4Capex * $fourthQuarter.DecShare + $s.Fiscal27Capex * $nextYearRemaining
                $da = $fourthQuarter.Da * $fourthQuarter.DecShare + $fourthQuarter.NextYearDa * $nextYearRemaining
                $revenue = $legacy + $newProducts
                $growth = $null
                $wcRatio = $s.Wc[$i] / 100
            }
            else {
                $driver = $year - 2
                $legacy *= 1 + $s.LegacyGrowth[$driver] / 100
                $newProducts *= 1 + $s.NewGrowth[$driver] / 100
                $revenue = $legacy + $newProducts
                $growth = $revenue / $previousRevenue - 1
                $ratioYear = $year
                if ($HoldRatios -and $year -gt $common.PreFadePeriod) { $ratioYear = $common.PreFadePeriod }
                $ratioIndex = $ratioYear - 2
                $gross = $revenue * $s.Gross[$ratioIndex] / 100
                $sga = $revenue * $s.Sga[$ratioIndex] / 100
                $research = $revenue * $s.Research[$ratioIndex] / 100
                $capex = $revenue * $s.Capex[$ratioIndex] / 100
                $da = $revenue * $s.Da[$ratioIndex] / 100
                $wcRatio = $s.Wc[$ratioYear-1] / 100
            }

            $sbc = $revenue * $common.SbcRate
            $ebit = $gross - $sga - $research
            $ebitda = $ebit + $da
            $interest = $openingDebt * $s.Coupon[$i] / 100
            $pretax = $ebit - $interest
            $tax = [math]::Max([decimal] 0, $pretax * $s.Tax[$i] / 100)
            $nciProfit = $revenue * $common.NciRate
            $ni = $pretax - $tax - $nciProfit

            $endWc = $revenue * $wcRatio
            $changeWc = $endWc - $workingCapital
            $envSpend = $common.EnvironmentalCash[$i]
            $newRestructuringExpense = [math]::Max([decimal] 0, $s.Restructuring[$i] - $restructure)
            $env -= $envSpend
            $restructure -= $s.Restructuring[$i] - $newRestructuringExpense
            $deferred -= $s.CortevaUse[$i]
            $otherBeforeSales = $s.Software[$i] + $envSpend + $s.Restructuring[$i] + $s.CortevaUse[$i]
            $saleCash = [decimal] 0
            $bookSold = [decimal] 0
            $delawareBookSold = [decimal] 0
            if ($year -eq 1) {
                $saleCash = $common.SaleProceeds
                $delawareBookSold = $common.DelawareBasis
                $bookSold = $heldAssets + $delawareBookSold
                $heldAssets = 0
            }
            $netInvestment = $capex - $da + $changeWc + $otherBeforeSales
            $surplus = $ni - $netInvestment
            $sweep = $common.DebtRepaymentShare
            if ($year -le 3 -and ($Id -ne 'C' -or $year -le $common.SalePeriod)) { $sweep = $s.EarlyCashSweep }
            $discretionaryRepay = [math]::Max([decimal] 0, $surplus) * $sweep
            $creditRoom = [math]::Max([decimal] 0, $common.IncrementalLeverageLimit * $ebitda - $openingDebt)
            $newBorrowing = [decimal] 0
            if (-not $NoNewBorrowing) {
                $newBorrowing = [math]::Min($s.CreditLimit[$i], [math]::Min($creditRoom,
                    [math]::Max([decimal] 0, $debtShare * $netInvestment)))
            }
            $netBorrowing = $newBorrowing - $discretionaryRepay - $saleCash
            $endDebt = $openingDebt + $netBorrowing
            $other = $otherBeforeSales - $saleCash
            $ownerCash = $ni + $da - $capex - $changeWc - $other + $netBorrowing

            $fixedAssets += $capex + $s.Software[$i] - $da - $delawareBookSold
            $equity += $ni - $ownerCash + $saleCash - $bookSold - $newRestructuringExpense
            $netOperatingAssets = $cashInOperations + $endWc + $fixedAssets + $otherOperatingNet +
                $heldAssets - $env - $restructure - $deferred
            $capital = $endDebt + $equity + $opening.Nci
            if ([math]::Abs($netOperatingAssets - $capital) -gt [decimal] .000001) {
                throw "Unbalanced $Id period $year."
            }
            if ($deferred -lt 0 -or $env -lt 0 -or $endDebt -lt 0) { throw "Negative liability in $Id period $year." }
            $presentCash = $ownerCash * $df[$year]
            if ($Id -ne 'C' -or $year -le $common.SalePeriod) { $pvExplicit += $presentCash }

            [pscustomobject] @{
                Period = $year; Date = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
                Legacy = $legacy; NewProducts = $newProducts; Revenue = $revenue; Growth = $growth
                Gross = $gross; Sga = $sga; Sbc = $sbc; Research = $research
                Ebit = $ebit; Margin = $ebit / $revenue; Ebitda = $ebitda
                Interest = $interest; Pretax = $pretax; Tax = $tax; NciIncome = $nciProfit; NetIncome = $ni
                Da = $da; Capex = $capex; WorkingCapitalInvestment = $changeWc; Other = $other
                CashReinvestment = $otherBeforeSales; SaleCash = $saleCash
                NetBorrowing = $netBorrowing; NewBorrowing = $newBorrowing; DiscretionaryRepay = $discretionaryRepay
                OwnerCash = $ownerCash; PresentCash = $presentCash; DiscountFactor = $df[$year]
                OpCash = $cashInOperations; Wc = $endWc; Fixed = $fixedAssets; OtherOpNet = $otherOperatingNet
                Held = $heldAssets; Environment = $env; Restructuring = $restructure; Deferred = $deferred
                NetOpAssets = $netOperatingAssets; Debt = $endDebt; Equity = $equity; Nci = $opening.Nci
                Capital = $capital; LeverageProxy = $endDebt / $ebitda; CoverageProxy = $ebitda / $interest
            }
            $workingCapital = $endWc
            $previousRevenue = $revenue
            $openingDebt = $endDebt
        }
    )
    $last = $rows[9]
    $g = $s.LongGrowth
    $return = $Rate
    $terminalEbit = $last.Ebit * (1 + $g)
    $terminalNopat = $terminalEbit * (1 - $s.Tax[9] / 100)
    $terminalInterest = $last.Debt * $s.Coupon[9] / 100
    $terminalNci = $last.NciIncome * (1 + $g)
    $terminalNi = ($terminalEbit - $terminalInterest) * (1 - $s.Tax[9] / 100) - $terminalNci
    $terminalReinvestment = $terminalNopat * $g / $return
    $terminalRatioBasedReinvestment = ($last.Capex - $last.Da + $s.Software[9]) * (1 + $g) + $last.Wc * $g
    $terminalBorrow = [decimal] 0
    if (-not $NoNewBorrowing) { $terminalBorrow = $debtShare * $terminalReinvestment }
    $terminalOwner = $terminalNi - $terminalReinvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($Rate - $g)
    $pvTerminal = $terminalValue * $df[10]
    $closingEv = [decimal] 0
    $closingClaims = [decimal] 0
    $closingEquity = [decimal] 0
    $pvTransaction = [decimal] 0
    if ($Id -eq 'C') {
        # Seller receives the operating flows through closing, then consideration only.
        $lastSeller = $rows[$common.SalePeriod - 1]
        $firstBuyer = $rows[$common.SalePeriod]
        $closingEv = $common.SaleMultiple * $firstBuyer.Ebitda
        $closingClaims = $lastSeller.Debt + $lastSeller.Environment + $lastSeller.Restructuring +
            $lastSeller.Deferred + $lastSeller.Nci
        $closingEquity = $closingEv - $closingClaims
        $pvTransaction = $closingEquity * $df[$common.SalePeriod]
        $pvTerminal = [decimal] 0
    }
    $unfloored = $pvExplicit + $pvTerminal + $pvTransaction + $excess
    return [pscustomobject] @{
        Id = $Id; Rows = $rows; Rate = $Rate; G = $g; R = $return
        TerminalNopat = $terminalNopat; TerminalNi = $terminalNi; TerminalInterest = $terminalInterest
        TerminalReinvestment = $terminalReinvestment; TerminalRatioBasedReinvestment = $terminalRatioBasedReinvestment; ReinvestmentShare = $g / $return; TerminalBorrow = $terminalBorrow; DebtAtStableGrowth = $last.Debt * $g
        TerminalOwner = $terminalOwner; TerminalValue = $terminalValue; PvTerminal = $pvTerminal
        PvExplicit = $pvExplicit; ClosingEv = $closingEv; ClosingClaims = $closingClaims
        ClosingEquity = $closingEquity; PvTransaction = $pvTransaction
        UnflooredEquity = $unfloored; PerShareRaw = $unfloored / $shares
        PerShare = [math]::Max([decimal] 0, $unfloored / $shares)
    }
}

function Get-Distress {
    param([decimal] $Rate)
    $df = @(Get-DiscountFactors $Rate $distress.EventPeriod)
    $pool = $distress.SustainableEbitda * $distress.EnterpriseMultiple +
        $distress.IndiaNetProceeds + $distress.DelawareNetProceeds + $excess
    $senior = $distress.DipAndAdministration + $distress.SecuredNotes + $distress.Revolver +
        $distress.CortevaClaim + $distress.EstateEnvironmentalClaim
    $unsecured = $opening.Debt - $distress.Hybrid - $distress.SecuredNotes - $distress.Revolver
    $residual = $pool - $senior - $unsecured - $distress.Hybrid - $opening.Nci
    return [pscustomobject] @{
        Pool = $pool; PriorityClaims = $senior; UnsecuredDebt = $unsecured; Hybrid = $distress.Hybrid
        Nci = $opening.Nci; EquityAtEvent = $residual; Factor = $df[$distress.EventPeriod]
        UnflooredEquity = $residual * $df[$distress.EventPeriod]
        PerShareRaw = $residual * $df[$distress.EventPeriod] / $shares
        PerShare = [math]::Max([decimal] 0, $residual * $df[$distress.EventPeriod] / $shares)
    }
}

# Print reproducible schedules in Markdown.
function Write-Grid {
    param([object[]] $Rows, [string[]] $Fields, [string[]] $Headers)
    '| ' + ($Headers -join ' | ') + ' |'
    '| ' + (('-' * 3 * 1 | ForEach-Object { @($_) * $Headers.Count }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $items = foreach ($key in $Fields) {
            $value = $row.$key
            if ($null -eq $value) { '-' }
            elseif ($value -is [decimal]) {
                if ($key -in @('Margin','Growth')) { '{0:F2}%' -f ($value * 100) }
                elseif ($key -eq 'DiscountFactor') { '{0:F6}' -f $value }
                else { '{0:F1}' -f $value }
            }
            else { "$value" }
        }
        '| ' + ($items -join ' | ') + ' |'
    }
}

[pscustomobject] @{
    Rate = $discountRate; Treasury = $treasury; ERP = $erp; Shares = $shares
    Excess = $excess; L = $debtShare; InvestedCapital = $investedCapital
    OperatingCash = $cashInOperations; OpeningTradingNwc = $openingWorkingCapital
    ProductiveAssets = $opening.ProductiveAssets; OtherOperatingNet = $otherOperatingNet
    HeldForSale = $opening.IndiaNetAssets; Env = $opening.Environmental
    Restructuring = $opening.Restructuring; Corteva = $opening.Corteva
    AdjustedOpeningCommon = $openingCommonOperating; ContributedNetAssets = $investedCapital - $opening.OctoberDividend - $excess
    ArystaMultiple = $common.ArystaPrice / $common.ArystaEbitda
    DecStubRevenue = $fourthQuarter.Revenue * $fourthQuarter.DecShare
    DecStubEbit = ($fourthQuarter.AdjustedEbitda - $fourthQuarter.Da) * $fourthQuarter.DecShare
    StubShareOfNextYear = $nextYearRemaining
} | Format-List | Out-String

$weighted = [decimal] 0
foreach ($id in $scenarios.Keys) {
    $base = Get-Case $id $discountRate
    $low = Get-Case $id ($discountRate - $rateShock)
    $high = Get-Case $id ($discountRate + $rateShock)
    $noBorrow = Get-Case $id $discountRate -NoNewBorrowing
    $holdRatios = Get-Case $id $discountRate -HoldRatios
    $weighted += $probabilities[$id] * $base.PerShare

    "## $id $($scenarios[$id].Name)"
    Write-Grid $base.Rows @('Period','Legacy','NewProducts','Revenue','Growth','Gross','Sga','Sbc','Research','Ebit','Margin','Interest','Tax','NciIncome','NetIncome') @('P','Core','New','Revenue','Growth','Gross profit','SG&A','SBC in SG&A','R&D','EBIT','Margin','Interest','Tax','NCI income','NI common')
    Write-Grid $base.Rows @('Period','Da','Capex','WorkingCapitalInvestment','CashReinvestment','SaleCash','NetBorrowing','OwnerCash','DiscountFactor','PresentCash') @('P','D&A','Capex','Change NWC','Other uses','Sales cash','Net borrowing','Owner cash','Discount factor','PV')
    Write-Grid $base.Rows @('Period','Wc','Fixed','Environment','Restructuring','Deferred','NetOpAssets','Debt','Equity','Capital','LeverageProxy','CoverageProxy') @('P','Trade NWC','Fixed and intangibles','Env reserve','Restruct reserve','Corteva deferred','Net op assets','Debt','Common equity','Capital','Debt/EBITDA','EBITDA/interest')
    $base | Select-Object -ExcludeProperty Rows -Property * | Format-List | Out-String
    [pscustomobject] @{ Down100 = $low.PerShare; Up100 = $high.PerShare
        NoNewBorrowing = $noBorrow.PerShare; HoldRatios = $holdRatios.PerShare
        P5Margin = $base.Rows[4].Margin; P10Margin = $base.Rows[9].Margin
        P5Capex = $base.Rows[4].Capex / $base.Rows[4].Revenue
        P5Da = $base.Rows[4].Da / $base.Rows[4].Revenue
        P5Wc = $base.Rows[4].Wc / $base.Rows[4].Revenue
        P10NetInvest = $base.Rows[9].Capex - $base.Rows[9].Da +
            $base.Rows[9].WorkingCapitalInvestment + $base.Rows[9].CashReinvestment
        Fiscal27Ebitda = ($scenarios[$id].Fiscal27Legacy + $scenarios[$id].Fiscal27New) *
            ($scenarios[$id].Fiscal27Gross - $scenarios[$id].Fiscal27Sga - $scenarios[$id].Fiscal27Research) +
            $fourthQuarter.NextYearDa
    } | Format-List | Out-String
}
'## D Creditor Restructuring'
$d = Get-Distress $discountRate
$d | Format-List | Out-String
$weighted += $probabilities.D * $d.PerShare
[pscustomobject] @{
    Down100 = (Get-Distress ($discountRate - $rateShock)).PerShare
    Up100 = (Get-Distress ($discountRate + $rateShock)).PerShare
    ProbabilityWeighted = $weighted
} | Format-List | Out-String
