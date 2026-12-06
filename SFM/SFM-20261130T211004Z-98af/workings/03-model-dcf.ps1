$ErrorActionPreference = 'Stop'

# All cash amounts are USD millions. Percentage grids use percentage points.
# Treasury Daily Par Yield Curve, 2026-11-30; Damodaran home page, 2026-11-01.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]92.770635
$cashReserveRate = [decimal]0.01
$taxRate = [decimal]0.25
$sbcRate = [decimal]0.0033
$standaloneDepreciationShare = [decimal]0.95
$commonDebtRate = [decimal]0.0525
$freezeYear = 5
$receiptSettlementReserve = [decimal]5

# Sprouts Q3 FY2026 10-Q, cover, pp. 4, 5, 7 and Notes 4, 7, 8.
$filed = @{
    Cash = [decimal]228.664; RestrictedCash = [decimal]2.595
    Receivables = [decimal]31.539; Inventory = [decimal]440.434
    PrepaidAndOtherCurrent = [decimal]35.229; Payables = [decimal]224.740
    Accruals = [decimal]272.845; Payroll = [decimal]65.501
    CapitalPayables = [decimal]32.265; PPE = [decimal]1246.011
    LeaseAssets = [decimal]1863.438; CurrentOpLease = [decimal]192.553
    LongOpLease = [decimal]1909.922; Goodwill = [decimal]381.750
    Intangibles = [decimal]208.215; OtherAssets = [decimal]23.781
    OtherLiabilities = [decimal]44.656; DeferredTax = [decimal]86.430
    CurrentDebt = [decimal]3.509; LongDebt = [decimal]129.577
    CommonEquity = [decimal]1529.328; PostQuarterBuybacks = [decimal]30
    Sales39Weeks = [decimal]6959.703; EBIT39Weeks = [decimal]542.266
    FY25Sales = [decimal]8806.159; FY25GrossProfit = [decimal]3416.389
    Prior39WeekSales = [decimal]6657.468; Prior39WeekGrossProfit = [decimal]2600.014
    Q3Sales = [decimal]2304.720; Q3EBIT = [decimal]152.785
    PriorQ4CoreWorkingCapitalInvestment = [decimal](-2.871)
    FY25Pretax = [decimal]688.784; FY25CashTax = [decimal]120.076
    FY23Pretax = [decimal]343.740; FY23CashTax = [decimal]96.633
    FY24Pretax = [decimal]506.698; FY24CashTax = [decimal]102.226
    Current39WeekCashTax = [decimal]97.506; Prior39WeekCashTax = [decimal]111.438
    Current39WeekPretax = [decimal]540.908; Prior39WeekPretax = [decimal]565.131
}

# October 28 results and call. Q4 gross capex and D&A are model judgments.
$fiscal = @{
    FY26SalesGrowth52 = [decimal]0.043; FY26EBIT52 = [decimal]605
    ExtraWeekSales = [decimal]190; ExtraWeekEBIT = [decimal]20
    Q4CashCapex = [decimal]45; Q4DA13Weeks = [decimal]49
    Q4GrossMarginDecline = [decimal]0.009; ExtraWeekGrossMargin = [decimal]0.38
    Q4OtherOperatingCostRate = [decimal]0.001
    Q4Start = [datetime]'2026-09-28'; ExtraWeekStart = [datetime]'2026-12-28'
    FY27Start = [datetime]'2027-01-04'; FY28Start = [datetime]'2028-01-03'
    FY27Q4Start = [datetime]'2027-10-04'
}

# Years 2024-2026 net store additions. The pre-2024 fleet is the mature reference.
$oldFleet = 407
$pastOpenings = [int[]]@(33, 37, 42)
$storeWeights = [decimal[]]@(0.35, 0.75, 0.81, 0.85, 0.88, 0.91, 0.93, 0.94, 0.95)

$scenarios = [ordered]@{
    A = @{
        Name = 'Cluster Expansion'; Probability = [decimal]0.30; Growth = [decimal]0.030
        Return = [decimal]0.14; DebtRate = [decimal]0.0525
        Openings = [int[]]@(46,52,56,57,54,48,38,28,18,12)
        Traffic = [decimal[]]@(0.00,1.00,1.35,1.25,1.15,0.85,0.60,0.50,0.35,0.30)
        Basket = [decimal[]]@(1.45,1.75,1.80,1.85,1.85,1.90,1.90,1.90,1.90,1.90)
        Gross = [decimal[]]@(37.80,38.10,38.45,38.60,38.70,38.75,38.75,38.70,38.65,38.60)
        SGA = [decimal[]]@(29.87,29.70,29.45,29.25,29.15,29.10,29.05,29.02,29.00,29.00)
        DA = [decimal[]]@(2.10,2.15,2.14,2.10,2.08,2.05,2.03,2.00,1.98,1.96)
        Closure = [decimal[]]@(0.10,0.09,0.08,0.07,0.06,0.06,0.06,0.06,0.06,0.06)
        Capex = [decimal[]]@(3.85,4.00,4.05,3.95,3.80,3.70,3.55,3.40,3.24)
        WC = [decimal[]]@(-0.25,-0.27,-0.30,-0.34,-0.38,-0.42,-0.46,-0.48,-0.50,-0.50)
    }
    B = @{
        Name = 'Regional Focus'; Probability = [decimal]0.45; Growth = [decimal]0.025
        Return = [decimal]0.115; DebtRate = [decimal]0.0525
        Openings = [int[]]@(36,35,30,26,22,18,14,10,7,5)
        Traffic = [decimal[]]@(-1.30,-0.20,0.35,0.35,0.35,0.25,0.20,0.15,0.10,0.10)
        Basket = [decimal[]]@(1.60,1.65,1.75,1.85,1.85,1.90,1.90,1.95,1.95,1.95)
        Gross = [decimal[]]@(37.55,37.70,37.86,37.95,38.00,38.00,37.95,37.90,37.85,37.85)
        SGA = [decimal[]]@(29.85,29.80,29.65,29.60,29.55,29.53,29.50,29.45,29.40,29.40)
        DA = [decimal[]]@(2.06,2.05,2.01,1.99,1.95,1.92,1.90,1.88,1.86,1.85)
        Closure = [decimal[]]@(0.14,0.16,0.15,0.13,0.10,0.09,0.08,0.07,0.07,0.07)
        Capex = [decimal[]]@(3.55,3.35,3.15,3.05,3.00,2.99,2.96,2.93,2.90)
        WC = [decimal[]]@(-0.20,-0.23,-0.28,-0.34,-0.39,-0.44,-0.49,-0.52,-0.55,-0.55)
    }
    C = @{
        Name = 'Price Convergence'; Probability = [decimal]0.20; Growth = [decimal]0.020
        Return = $null; DebtRate = [decimal]0.0625
        Openings = [int[]]@(28,20,12,7,5,4,4,4,3,3)
        Traffic = [decimal[]]@(-2.50,-1.80,-1.10,-0.45,-0.20,-0.10,0.00,0.05,0.05,0.05)
        Basket = [decimal[]]@(0.85,1.05,1.20,1.45,1.55,1.65,1.75,1.80,1.85,1.85)
        Gross = [decimal[]]@(37.15,36.75,36.50,36.35,36.20,36.15,36.12,36.10,36.10,36.10)
        SGA = [decimal[]]@(29.90,29.95,29.96,29.90,29.75,29.64,29.52,29.42,29.38,29.35)
        DA = [decimal[]]@(2.02,2.03,2.00,1.96,1.92,1.88,1.85,1.83,1.82,1.82)
        Closure = [decimal[]]@(0.22,0.25,0.28,0.29,0.25,0.20,0.16,0.13,0.11,0.10)
        Capex = [decimal[]]@(3.25,2.90,2.65,2.50,2.42,2.42,2.45,2.49,2.53)
        WC = [decimal[]]@(-0.10,0.00,0.10,0.15,0.18,0.18,0.16,0.14,0.12,0.12)
    }
}

# Scenario D, middle-case proceeds and claims as a distressed asset sale.
$distress = @{
    Name = 'Lease Liquidity Crisis'; Probability = [decimal]0.05; Year = 4
    Cash = [decimal]0; ReceivablesRate = [decimal]0.80
    InventoryRate = [decimal]0.55; PPERate = [decimal]0.30; BrandAndOther = [decimal]40
    DrawnRevolver = [decimal]200; LeaseClaims = [decimal]90; Administration = [decimal]45
}

$knownFactor = [decimal]1
foreach ($period in 1..2) { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

$discountRate = $treasury + $erp
$hundred = [decimal]100
$one = [decimal]1
$normalQ4Days = [decimal]($fiscal.ExtraWeekStart - $fiscal.Q4Start).Days
$preValuationDays = [decimal]($valuationDate.AddDays(1) - $fiscal.Q4Start).Days
$normalStubDays = $normalQ4Days - $preValuationDays
$extraDays = [decimal]($fiscal.FY27Start - $fiscal.ExtraWeekStart).Days
$fy27Days = [decimal]($fiscal.FY28Start - $fiscal.FY27Start).Days
$postNewYearDays = [decimal]($valuationDate.AddYears(1).AddDays(1) - $fiscal.FY27Start).Days
$fy27StubQ4Days = [decimal]($valuationDate.AddYears(1).AddDays(1) - $fiscal.FY27Q4Start).Days
$fy27TimeShare = $postNewYearDays / $fy27Days
$fy26NormalSales = $filed.FY25Sales * ($one + $fiscal.FY26SalesGrowth52)
$normalQ4Sales = $fy26NormalSales - $filed.Sales39Weeks
$normalQ4EBIT = $fiscal.FY26EBIT52 - $filed.EBIT39Weeks
$normalQ4GrossMargin = ($filed.FY25GrossProfit - $filed.Prior39WeekGrossProfit) /
    ($filed.FY25Sales - $filed.Prior39WeekSales) - $fiscal.Q4GrossMarginDecline
$stub26Sales = $normalQ4Sales * $normalStubDays / $normalQ4Days + $fiscal.ExtraWeekSales
$stub26EBIT = $normalQ4EBIT * $normalStubDays / $normalQ4Days + $fiscal.ExtraWeekEBIT
$stub26Gross = ($stub26Sales - $fiscal.ExtraWeekSales) * $normalQ4GrossMargin +
    $fiscal.ExtraWeekSales * $fiscal.ExtraWeekGrossMargin
$stub26DA = $fiscal.Q4DA13Weeks * ($normalStubDays + $extraDays) / $normalQ4Days
$stub26Capex = $fiscal.Q4CashCapex * ($normalStubDays + $extraDays) / ($normalQ4Days + $extraDays)
$stub26OtherOperatingCost = $stub26Sales * $fiscal.Q4OtherOperatingCostRate
$stub26SGA = $stub26Gross - $stub26EBIT - $stub26Sales * $sbcRate -
    $standaloneDepreciationShare * $stub26DA - $stub26OtherOperatingCost
$priorComparablePartialSales = $filed.Sales39Weeks + $normalQ4Sales * $fy27StubQ4Days / $normalQ4Days
$openingDebt = $filed.CurrentDebt + $filed.LongDebt
$minimumCash = $fy26NormalSales * $cashReserveRate
$latestWorkingCapital = $filed.Receivables + $filed.Inventory + $filed.PrepaidAndOtherCurrent -
    $filed.RestrictedCash - $filed.Payables - $filed.Accruals - $filed.Payroll + $filed.CapitalPayables
$otherNetOperatingAssets = $filed.Goodwill + $filed.Intangibles + $filed.OtherAssets + $filed.RestrictedCash -
    $filed.OtherLiabilities - $filed.DeferredTax - $filed.CapitalPayables
$leaseLiabilities = $filed.CurrentOpLease + $filed.LongOpLease
$netOperatingLeases = $filed.LeaseAssets - $leaseLiabilities
$latestInvestedCapital = $minimumCash + $latestWorkingCapital + $filed.PPE + $otherNetOperatingAssets + $netOperatingLeases
$lendingShare = $openingDebt / $latestInvestedCapital
if ([math]::Abs($latestInvestedCapital + $filed.Cash - $minimumCash - $openingDebt - $filed.CommonEquity) -gt [decimal]0.000001) {
    throw 'Classification does not reconcile to filed equity.'
}

# Pre-valuation proxy uses FY2026 guidance and the FY2025 Q4 WC movement.
# Cash SBC is reversed in this historic cash estimate only.
$preSales = $normalQ4Sales * $preValuationDays / $normalQ4Days
$preEBIT = $normalQ4EBIT * $preValuationDays / $normalQ4Days
$preInterest = $openingDebt * $commonDebtRate * $preValuationDays / [decimal]365
$preIncome = ($preEBIT - $preInterest) * ($one - $taxRate)
$preDA = $fiscal.Q4DA13Weeks * $preValuationDays / $normalQ4Days
$preSBC = $preSales * $sbcRate
$preCapex = $fiscal.Q4CashCapex * $preValuationDays / ($normalQ4Days + $extraDays)
$preWC = $filed.PriorQ4CoreWorkingCapitalInvestment * $preValuationDays / $normalQ4Days
$cashAtValuation = $filed.Cash - $filed.PostQuarterBuybacks + $preIncome + $preDA + $preSBC - $preCapex - $preWC
$excessCash = [math]::Max([decimal]0, $cashAtValuation - $minimumCash - $receiptSettlementReserve)
$openingPPE = $filed.PPE + $preCapex - $preDA
$openingWC = $latestWorkingCapital + $preWC
$openingIC = $minimumCash + $openingWC + $openingPPE + $otherNetOperatingAssets + $netOperatingLeases

function Get-EquivalentStores {
    param([int[]]$Cohorts, [decimal]$NewStoreTimeShare)
    $equivalent = [decimal]$oldFleet
    $lastCohort = $Cohorts.Count - 1
    for ($cohort = 0; $cohort -le $lastCohort; $cohort++) {
        $age = $lastCohort - $cohort
        $weight = $storeWeights[[math]::Min($age, $storeWeights.Count - 1)]
        if ($age -eq 0) { $weight *= $NewStoreTimeShare }
        $equivalent += [decimal]$Cohorts[$cohort] * $weight
    }
    return $equivalent
}

function Invoke-Scenario {
    param(
        [hashtable]$Case,
        [decimal]$Rate,
        [decimal]$BorrowShare,
        [switch]$FreezeRatios,
        [switch]$FreezeTerminalCapex
    )
    $terminalReturn = $Case.Return
    $explicitTerminalReturn = $Case.Return
    if ($null -eq $terminalReturn) {
        $terminalReturn = $Rate
        $explicitTerminalReturn = $discountRate
    }
    $cohorts = $pastOpenings.Clone()
    $previousEquivalent = Get-EquivalentStores $cohorts $one
    $annualRevenue = $fy26NormalSales
    $debt = $openingDebt
    $ppe = $openingPPE
    $nwc = $openingWC
    $operatingCash = $minimumCash
    $previousIC = $openingIC
    $operatingEquity = $openingIC - $openingDebt
    $previousSales = $fy26NormalSales
    $discountFactor = [decimal]1
    $periodPV = [decimal]0
    $rows = @()
    $stub = $null

    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $ratioIndex = $index
        if ($FreezeRatios -and $period -gt $freezeYear) { $ratioIndex = $freezeYear - 1 }
        $cohorts += $Case.Openings[$index]
        $equivalent = Get-EquivalentStores $cohorts $one
        $comparable = ($one + $Case.Traffic[$index] / $hundred) *
            ($one + $Case.Basket[$index] / $hundred) - $one
        $annualRevenue *= $equivalent / $previousEquivalent * ($one + $comparable)
        $sales = $annualRevenue
        $grossRate = $Case.Gross[$ratioIndex] / $hundred
        $sgaRate = $Case.SGA[$ratioIndex] / $hundred
        $daRate = $Case.DA[$ratioIndex] / $hundred
        $closureRate = $Case.Closure[$ratioIndex] / $hundred
        $wcRate = $Case.WC[$ratioIndex] / $hundred
        $margin = $grossRate - $sgaRate - $sbcRate - $standaloneDepreciationShare * $daRate - $closureRate
        if ($period -eq 10 -and !$FreezeRatios) {
            # Keep period-10 capital intensity consistent with steady-state reinvestment.
            $terminalWC = ($wcRate + $cashReserveRate) * $Case.Growth / ($one + $Case.Growth)
            $capexRate = $daRate + ($Case.Growth / $explicitTerminalReturn) * $margin * ($one - $taxRate) - $terminalWC
        } else {
            if ($period -eq 10) { $ratioIndex = $freezeYear - 1 }
            $capexRate = $Case.Capex[$ratioIndex] / $hundred
        }
        $gross = $sales * $grossRate
        $sga = $sales * $sgaRate
        $da = $sales * $daRate
        $closure = $sales * $closureRate
        $capex = $sales * $capexRate
        if ($period -eq 1) {
            $priorPartialEquivalent = Get-EquivalentStores $pastOpenings $fy27TimeShare
            $partialEquivalent = Get-EquivalentStores $cohorts $fy27TimeShare
            $stub27Sales = $priorComparablePartialSales * $partialEquivalent / $priorPartialEquivalent * ($one + $comparable)
            $stub27EBIT = $stub27Sales * $margin
            $stub = [pscustomobject]@{
                Sales = $stub27Sales; EBIT = $stub27EBIT; DA = $stub27Sales * $daRate
                Capex = $stub27Sales * $capexRate; AnnualSales = $annualRevenue
            }
            $sales = $stub26Sales + $stub27Sales
            $gross = $stub26Gross + $stub27Sales * $grossRate
            $sga = $stub26SGA + $stub27Sales * $sgaRate
            $da = $stub26DA + $stub.DA
            $closure = $stub26OtherOperatingCost + $stub27Sales * $closureRate
            $capex = $stub26Capex + $stub.Capex
        }
        $sbc = $sales * $sbcRate
        $ebit = $gross - $sga - $sbc - $standaloneDepreciationShare * $da - $closure
        $interest = $debt * $Case.DebtRate
        $tax = ($ebit - $interest) * $taxRate
        $income = $ebit - $interest - $tax
        $nextNWC = $wcRate * $annualRevenue
        $nextOperatingCash = $cashReserveRate * $annualRevenue
        $deltaWC = ($nextNWC - $nwc) + ($nextOperatingCash - $operatingCash)
        $netInvestment = $capex - $da + $deltaWC
        $borrowing = [math]::Max(-$debt, $BorrowShare * $netInvestment)
        $ownerCF = $income - $netInvestment + $borrowing
        $debt += $borrowing
        $ppe += $capex - $da
        $nwc = $nextNWC
        $operatingCash = $nextOperatingCash
        $roU = $leaseLiabilities * $annualRevenue / $fy26NormalSales + $netOperatingLeases
        $leaseLiability = $roU - $netOperatingLeases
        $investedCapital = $ppe + $nwc + $operatingCash + $otherNetOperatingAssets + $roU - $leaseLiability
        $operatingEquity += $income - $ownerCF
        if ([math]::Abs($investedCapital - $debt - $operatingEquity) -gt [decimal]0.000001 -or
            [math]::Abs($investedCapital - $previousIC - $netInvestment) -gt [decimal]0.000001) {
            throw "Operating balance sheet fails in period $period."
        }
        $discountFactor *= $one + $Rate
        $pv = $ownerCF / $discountFactor
        $periodPV += $pv
        $storeCount = $oldFleet
        foreach ($netOpening in $cohorts) { $storeCount += $netOpening }
        if ($period -eq 1) {
            $storeCount = [decimal]($storeCount - $Case.Openings[$index]) + [decimal]$Case.Openings[$index] * $fy27TimeShare
        }
        $rows += [pscustomobject]@{
            Period = $period; End = $valuationDate.AddYears($period); Stores = $storeCount
            Comp = $comparable; Sales = $sales; Growth = $sales / $previousSales - $one
            Gross = $gross; SGA = $sga; SBC = $sbc; DA = $da; Closure = $closure
            EBIT = $ebit; Margin = $ebit / $sales; Interest = $interest; Tax = $tax; Income = $income
            Capex = $capex; DeltaWC = $deltaWC; NetInvestment = $netInvestment
            Borrowing = $borrowing; OwnerCF = $ownerCF; DF = $one / $discountFactor; PV = $pv
            PPE = $ppe; WC = $nwc; Cash = $operatingCash; ROU = $roU; LeaseLiability = $leaseLiability
            IC = $investedCapital; Debt = $debt; Equity = $operatingEquity
            CapexRate = $capexRate; DARate = $daRate; WCRate = $wcRate
        }
        $previousEquivalent = $equivalent
        $previousSales = $sales
        $previousIC = $investedCapital
    }

    $last = $rows[-1]
    $sales11 = $last.Sales * ($one + $Case.Growth)
    $ebit11 = $last.Margin * $sales11
    $nopat11 = $ebit11 * ($one - $taxRate)
    $interest11 = $last.Debt * $Case.DebtRate
    $tax11 = ($ebit11 - $interest11) * $taxRate
    $income11 = $ebit11 - $interest11 - $tax11
    $da11 = $sales11 * $last.DARate
    $wc11 = ($sales11 - $last.Sales) * ($last.WCRate + $cashReserveRate)
    $investment11 = ($Case.Growth / $terminalReturn) * $nopat11
    if ($FreezeTerminalCapex) {
        $investment11 = $sales11 * $last.CapexRate - $da11 + $wc11
    }
    $capex11 = $investment11 + $da11 - $wc11
    $borrowing11 = $BorrowShare * $investment11
    $ownerCF11 = $income11 - $investment11 + $borrowing11
    if ($Rate -le $Case.Growth) { throw 'Terminal discount rate must exceed growth.' }
    $tv = $ownerCF11 / ($Rate - $Case.Growth)
    $terminalPV = $tv / $discountFactor
    $rawEquity = $periodPV + $terminalPV + $excessCash
    return [pscustomobject]@{
        Rows = $rows; Stub = $stub; PeriodPV = $periodPV; TerminalPV = $terminalPV
        RawEquity = $rawEquity; Value = [math]::Max([decimal]0, $rawEquity) / $shares
        Return = $terminalReturn; ImpliedReturn = $Case.Growth * $nopat11 / $investment11
        Sales11 = $sales11; EBIT11 = $ebit11; NOPAT11 = $nopat11; Interest11 = $interest11
        Tax11 = $tax11; Income11 = $income11; DA11 = $da11; WC11 = $wc11; Capex11 = $capex11
        Investment11 = $investment11; Borrowing11 = $borrowing11
        ShareReinvested = $investment11 / $nopat11; OwnerCF11 = $ownerCF11; TV = $tv
    }
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Periods)
    $factor = [decimal]1
    foreach ($period in 1..$Periods) { $factor *= [decimal]1 + $Rate }
    return $factor
}

'r={0:P4} L={1:P6} date={2:yyyy-MM-dd} shares={3:F6} excess={4:F6}' -f $discountRate, $lendingShare, $valuationDate, $shares, $excessCash
'September: operating cash {0:F6}; core WC {1:F6}; PP&E {2:F6}; net leases {3:F6}; other net op assets {4:F6}; IC {5:F6}; debt {6:F6}' -f $minimumCash, $latestWorkingCapital, $filed.PPE, $netOperatingLeases, $otherNetOperatingAssets, $latestInvestedCapital, $openingDebt
'Valuation: cash {0:F6}; core WC {1:F6}; PP&E {2:F6}; IC {3:F6}; operating equity {4:F6}; cash excess from known buybacks alone, after settlement reserve {5:F6}' -f $cashAtValuation, $openingWC, $openingPPE, $openingIC, ($openingIC - $openingDebt), ($filed.Cash - $filed.PostQuarterBuybacks - $minimumCash - $receiptSettlementReserve)
'Pre-valuation cash bridge: sales {0:F6}; EBIT {1:F6}; NI {2:F6}; D&A {3:F6}; capex {4:F6}; cash SBC addback {5:F6}; WC investment {6:F6}' -f $preSales, $preEBIT, $preIncome, $preDA, $preCapex, $preSBC, $preWC
'FY26 regular sales {0:F6}; regular Q4 sales {1:F6}; regular Q4 EBIT {2:F6}; Q4 gross margin {3:P4}; prior matched 331-day sales {4:F6}' -f $fy26NormalSales, $normalQ4Sales, $normalQ4EBIT, $normalQ4GrossMargin, $priorComparablePartialSales
'FY26 regular Q4 EBIT margin {0:P4}; Q3 actual EBIT margin {1:P4}' -f ($normalQ4EBIT / $normalQ4Sales), ($filed.Q3EBIT / $filed.Q3Sales)
'FY26 stub: normal days {0}; extra days {1}; sales {2:F6}; EBIT {3:F6}; D&A {4:F6}; capex {5:F6}; FY27 stub days {6}' -f $normalStubDays, $extraDays, $stub26Sales, $stub26EBIT, $stub26DA, $stub26Capex, $postNewYearDays
$ttmCashTax = $filed.FY25CashTax + $filed.Current39WeekCashTax - $filed.Prior39WeekCashTax
$ttmPretax = $filed.FY25Pretax + $filed.Current39WeekPretax - $filed.Prior39WeekPretax
'Cash tax rates: FY2023 {0:P3}; FY2024 {1:P3}; FY2025 {2:P3}; TTM {3:P3}' -f ($filed.FY23CashTax / $filed.FY23Pretax), ($filed.FY24CashTax / $filed.FY24Pretax), ($filed.FY25CashTax / $filed.FY25Pretax), ($ttmCashTax / $ttmPretax)

$totalProbability = $distress.Probability
$weightedValue = [decimal]0
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $base = Invoke-Scenario $case $discountRate $lendingShare
    $low = Invoke-Scenario $case ($discountRate - [decimal]0.01) $lendingShare
    $high = Invoke-Scenario $case ($discountRate + [decimal]0.01) $lendingShare
    $unleveredIncrement = Invoke-Scenario $case $discountRate ([decimal]0)
    $frozen = Invoke-Scenario $case $discountRate $lendingShare -FreezeRatios
    $fullyFrozen = Invoke-Scenario $case $discountRate $lendingShare -FreezeRatios -FreezeTerminalCapex
    if ([math]::Abs($base.Rows[-1].Growth - $case.Growth) -gt [decimal]0.02) { throw "Period 10 growth is too far from g for $id." }
    if ([math]::Abs($base.Capex11 / $base.Sales11 - $base.Rows[-1].CapexRate) -gt [decimal]0.000001) {
        throw "Terminal capex intensity fails to match period 10 for $id."
    }
    $totalProbability += $case.Probability
    $weightedValue += $case.Probability * $base.Value
    ''
    '{0} | {1} | p={2:F2}' -f $id, $case.Name, $case.Probability
    'FY27 stub: sales {0:F6}; EBIT {1:F6}; capex {2:F6}; D&A {3:F6}; normalized annual sales {4:F6}' -f $base.Stub.Sales, $base.Stub.EBIT, $base.Stub.Capex, $base.Stub.DA, $base.Stub.AnnualSales
    'Period | Stores | Comp% | Sales | Gross | SG&A ex SBC | SBC | OtherOp | EBIT | EBIT% | Interest | Tax | NI'
    foreach ($row in $base.Rows) {
        '{0} | {1:F0} | {2:F2} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F2} | {10:F1} | {11:F1} | {12:F1}' -f $row.Period, $row.Stores, ($row.Comp * $hundred), $row.Sales, $row.Gross, $row.SGA, $row.SBC, $row.Closure, $row.EBIT, ($row.Margin * $hundred), $row.Interest, $row.Tax, $row.Income
    }
    'Period | D&A | Capex | WC investment incl min cash | Net investment | Net borrowing | Owner CF | PV'
    foreach ($row in $base.Rows) {
        '{0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1}' -f $row.Period, $row.DA, $row.Capex, $row.DeltaWC, $row.NetInvestment, $row.Borrowing, $row.OwnerCF, $row.PV
    }
    'Period | PP&E | Core WC | Minimum cash | ROU assets | Lease liability | Invested capital | Debt | Operating equity'
    foreach ($row in $base.Rows) {
        '{0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1}' -f $row.Period, $row.PPE, $row.WC, $row.Cash, $row.ROU, $row.LeaseLiability, $row.IC, $row.Debt, $row.Equity
    }
    'Period 10 growth {0:P4}; g {1:P2}; capex rate {2:P4}; D&A rate {3:P4}; core WC rate {4:P4}' -f $base.Rows[-1].Growth, $case.Growth, $base.Rows[-1].CapexRate, $base.Rows[-1].DARate, $base.Rows[-1].WCRate
    'Terminal: sales {0:F3}; EBIT {1:F3}; NOPAT {2:F3}; interest {3:F3}; tax {4:F3}; NI {5:F3}; D&A {6:F3}; capex {7:F3}; WC investment {8:F3}' -f $base.Sales11, $base.EBIT11, $base.NOPAT11, $base.Interest11, $base.Tax11, $base.Income11, $base.DA11, $base.Capex11, $base.WC11
    'Terminal: R {0:P4}; reinvested {1:P4}; NIvest {2:F3}; borrowing {3:F3}; owner CF {4:F3}; TV {5:F3}' -f $base.Return, $base.ShareReinvested, $base.Investment11, $base.Borrowing11, $base.OwnerCF11, $base.TV
    'PV first 10 {0:F3}; PV terminal {1:F3}; unfloored equity {2:F3}; per share {3:F6}; unfloored per share {4:F6}' -f $base.PeriodPV, $base.TerminalPV, $base.RawEquity, $base.Value, ($base.RawEquity / $shares)
    'Sensitivities: r-100 {0:F6}; r+100 {1:F6}; no new borrowing {2:F6}; P5 frozen through P10 {3:F6}; P5 frozen through terminal {4:F6}; implied R on fully frozen ratios {5:P4}' -f $low.Value, $high.Value, $unleveredIncrement.Value, $frozen.Value, $fullyFrozen.Value, $fullyFrozen.ImpliedReturn
}

$saleProceeds = $distress.Cash + $filed.Receivables * $distress.ReceivablesRate +
    $filed.Inventory * $distress.InventoryRate + $filed.PPE * $distress.PPERate + $distress.BrandAndOther
$claims = $filed.Payables + $filed.Accruals + $filed.Payroll + $openingDebt +
    $distress.DrawnRevolver + $distress.LeaseClaims + $distress.Administration
$rawRecovery = $saleProceeds - $claims
$distressRawValue = $rawRecovery / (Get-DiscountFactor $discountRate $distress.Year) / $shares
$distressValue = [math]::Max([decimal]0, $distressRawValue)
$weightedValue += $distress.Probability * $distressValue
if ($totalProbability -ne [decimal]1) { throw 'Scenario probabilities do not sum to one.' }
if ($postNewYearDays + $extraDays + $normalStubDays -ne [decimal]365) { throw 'First-period day bridge fails.' }
''
'D | {0} | p={1:F2}; proceeds {2:F3}; claims {3:F3}; raw undiscounted recovery {4:F3}; unfloored PV/share {5:F6}; equity value/share {6:F6}' -f $distress.Name, $distress.Probability, $saleProceeds, $claims, $rawRecovery, $distressRawValue, $distressValue
'D proceeds: cash {0:F3}; receivables {1:F3}; inventory {2:F3}; PP&E {3:F3}; brand and other {4:F3}; operating claims before lease and admin {5:F3}' -f $distress.Cash, ($filed.Receivables * $distress.ReceivablesRate), ($filed.Inventory * $distress.InventoryRate), ($filed.PPE * $distress.PPERate), $distress.BrandAndOther, ($filed.Payables + $filed.Accruals + $filed.Payroll)
'Probability-weighted USD per share: {0:F6}' -f $weightedValue
