$ErrorActionPreference = 'Stop'

# Valuation inputs. USD millions, millions of shares, rates as decimals.
$valuationDate = Get-Date -Year 2026 -Month 11 -Day 30
[decimal]$treasury = 0.0493     # U.S. Treasury daily par curve, November 30, 2026, 10 YR
[decimal]$erp = 0.0441          # Damodaran November 1, trailing 12 months, adjusted payout
[decimal]$r = $treasury + $erp
[decimal]$shares = 122.242077   # October common count + quarter economic dilution proxy from research
[decimal]$taxRate = 0.24
[decimal]$federalTax = 0.21
[decimal]$dividendPerQuarter = 1.25
[decimal]$dividendShares = 121.147396
[decimal]$minimumCash = 180
[decimal]$interestCoverage = 4
[decimal]$annualNciEarnings = 15
[decimal]$targetLeverage = 2.5
[decimal]$earlyCashInterest = 0.0405
[decimal]$longTermCreditsAndNol = 26
[decimal[]]$creditUse = 5, 5, 5, 4, 3, 2, 2, 0, 0, 0
[decimal[]]$amortization = 52.36, 43.92, 34, 34, 32.33, 29.17, 27.58, 26.58, 25.58, 24.58
[decimal]$gojoTaxBasis = 1772   # September preliminary goodwill + trademarks + other intangibles
[decimal]$gojoTaxLife = 15
[decimal]$gojoBookAmortization = [decimal]547 / 20 + [decimal]22 / 7 + [decimal]22 / 15
[decimal]$gojoTechAmortization = [decimal]22 / 7
[decimal]$stubWorkingInvestment = -10
[decimal]$filedFy26Sales = 6720
[decimal]$approxFy27Interest = 208
[decimal]$guidanceTaxRate = 0.23
[decimal]$ecolabFy25Capex = 1048.3
[decimal]$ecolabFy25Sales = 16081.2

# September 30, 2026 balance sheet. Finance lease balances are June 30 proxies.
$sep = @{
    Cash = 184; Receivables = 745; Inventory = 774; Prepaid = 228; PPE = 1482
    OperatingRou = 384; Goodwill = 1944; Trademarks = 988; Intangibles = 593; OtherAssets = 510
    Notes = 1175; CurrentLongDebt = 1; LongDebt = 3982; Payables = 1689; OtherLiabilities = 412
    LeaseCurrent = 89; LeaseLong = 347; DeferredLiability = 16; Equity = 121; Nci = 160
    FinanceLeaseAsset = 73; FinanceLeaseCurrent = 16; FinanceLeaseLong = 62
    IndefiniteTrademarks = 959
}

# Revenue arrays are legacy Health and Wellness, GOJO, Household, Lifestyle, International.
# Filed December 2025 and March 2026 quarterly segment data, and FY26 residual June quarter.
[decimal[]]$lastQ2 = 643, 0, 419, 321, 294
[decimal[]]$lastQ3 = 629, 0, 482, 277, 285
[decimal[]]$lastQ4 = 649, 211, 524, 280, 281
[decimal[]]$actualQ1 = 698, 220, 423, 283, 281  # GOJO split estimated from 39 point H&W bridge
[decimal[]]$q1Timing = 10, 0, 6, 4, 0
[decimal[]]$actualQ1Ratios = 0.409, 0.144, 0.09974, 0.01522
[decimal[]]$q2Growth = -0.020, 0, -0.035, -0.005, 0.010
[decimal]$q2Gojo = 211
[decimal[]]$q2Ratios = 0.412, 0.153, 0.100, 0.0155 # Gross, S&A, advertising, R&D
[decimal]$q2CapexRatio = 0.031
[decimal]$q2PhysicalDaRatio = 0.0295
[decimal]$q2Amortization = [decimal]40 / 3
[decimal]$q2CashIntegration = 4

# Scenarios. Three knots are P2, P5, P10; intermediate years interpolate each item.
# Each Volume and Price vector follows the segment order above. Price includes net trade and mix.
$cases = [ordered]@{
    A = @{
        Name = 'Institutional Platform'; Probability = [decimal]0.25; G = [decimal]0.0260; Return = [decimal]0.19
        Q3Growth = [decimal[]](0.0175, 0, -0.025, 0.025, 0.020); Q3Gojo = 217
        Q4Growth = [decimal[]](0.0275, 0, 0.0075, 0.030, 0.025); Q4Gojo = 224
        Q3Cost = [decimal[]](0.423, 0.151, 0.100, 0.0155); Q4Cost = [decimal[]](0.431, 0.148, 0.101, 0.0155)
        Volume = @([decimal[]](0.015, 0.058, 0.005, 0.013, 0.016), [decimal[]](0.015, 0.047, 0.007, 0.011, 0.017), [decimal[]](0.010, 0.021, 0.006, 0.009, 0.015))
        Price = @([decimal[]](0.016, 0.017, 0.012, 0.014, 0.015), [decimal[]](0.016, 0.018, 0.014, 0.015, 0.017), [decimal[]](0.017, 0.018, 0.015, 0.016, 0.016))
        Cost = @([decimal[]](0.427, 0.150, 0.100, 0.0155), [decimal[]](0.442, 0.144, 0.101, 0.0160), [decimal[]](0.437, 0.145, 0.101, 0.0160))
        Reinvest = @([decimal[]](0.0350, 0.0300, 0.0325), [decimal[]](0.0360, 0.0305, 0.0350), [decimal[]](0.0360, 0.0305, 0.0340))
        P1Capex = [decimal]0.0335; P1PhysicalDa = [decimal]0.0298; P1TradeWc = [decimal]0.0310
        CashIntegration = [decimal[]](15, 8, 0, 0, 0, 0, 0, 0, 0, 0)
        OpeningDebtRates = [decimal[]](0.0410, 0.0440, 0.0460, 0.0475, 0.0485, 0.0500, 0.0510, 0.0520, 0.0525, 0.0530)
        PaydownThrough = 5
    }
    B = @{
        Name = 'Retail Recovery'; Probability = [decimal]0.45; G = [decimal]0.0200; Return = [decimal]0.17
        Q3Growth = [decimal[]](0.0125, 0, -0.030, 0.020, 0.020); Q3Gojo = 213
        Q4Growth = [decimal[]](0.020, 0, 0, 0.025, 0.022); Q4Gojo = 218
        Q3Cost = [decimal[]](0.421, 0.152, 0.100, 0.0155); Q4Cost = [decimal[]](0.428, 0.149, 0.102, 0.0155)
        Volume = @([decimal[]](0.014, 0.023, 0.003, 0.010, 0.012), [decimal[]](0.013, 0.018, 0.005, 0.008, 0.013), [decimal[]](0.008, 0.012, 0.005, 0.007, 0.011))
        Price = @([decimal[]](0.015, 0.014, 0.012, 0.013, 0.015), [decimal[]](0.015, 0.015, 0.013, 0.014, 0.015), [decimal[]](0.015, 0.015, 0.014, 0.014, 0.015))
        Cost = @([decimal[]](0.423, 0.151, 0.101, 0.0155), [decimal[]](0.436, 0.1435, 0.103, 0.0155), [decimal[]](0.430, 0.145, 0.103, 0.0155))
        Reinvest = @([decimal[]](0.0320, 0.0295, 0.0295), [decimal[]](0.0330, 0.0300, 0.0315), [decimal[]](0.0330, 0.0290, 0.0310))
        P1Capex = [decimal]0.0315; P1PhysicalDa = [decimal]0.0295; P1TradeWc = [decimal]0.0290
        CashIntegration = [decimal[]](13, 5, 0, 0, 0, 0, 0, 0, 0, 0)
        OpeningDebtRates = [decimal[]](0.0410, 0.0450, 0.0470, 0.0485, 0.0495, 0.0510, 0.0520, 0.0530, 0.0535, 0.0540)
        PaydownThrough = 5
    }
    C = @{
        Name = 'Shelf Erosion'; Probability = [decimal]0.25; G = [decimal]0.0075; Return = $null
        Q3Growth = [decimal[]](-0.008, 0, -0.075, -0.015, 0.0175); Q3Gojo = 207
        Q4Growth = [decimal[]](-0.0125, 0, -0.055, -0.015, 0.015); Q4Gojo = 211
        Q3Cost = [decimal[]](0.410, 0.156, 0.103, 0.0155); Q4Cost = [decimal[]](0.411, 0.155, 0.105, 0.0155)
        Volume = @([decimal[]](-0.019, 0.007, -0.037, -0.023, 0.005), [decimal[]](-0.007, 0.004, -0.013, -0.007, 0.008), [decimal[]](0.001, 0.006, -0.003, 0.001, 0.010))
        Price = @([decimal[]](0.011, 0.012, 0.004, 0.008, 0.014), [decimal[]](0.013, 0.012, 0.009, 0.011, 0.015), [decimal[]](0.015, 0.013, 0.012, 0.014, 0.016))
        Cost = @([decimal[]](0.403, 0.155, 0.105, 0.0150), [decimal[]](0.399, 0.151, 0.105, 0.0145), [decimal[]](0.401, 0.150, 0.104, 0.0145))
        Reinvest = @([decimal[]](0.0300, 0.0295, 0.0305), [decimal[]](0.0290, 0.0290, 0.0295), [decimal[]](0.0290, 0.0285, 0.0295))
        P1Capex = [decimal]0.0305; P1PhysicalDa = [decimal]0.0295; P1TradeWc = [decimal]0.0310
        CashIntegration = [decimal[]](15, 6, 0, 0, 0, 0, 0, 0, 0, 0)
        OpeningDebtRates = [decimal[]](0.0425, 0.0490, 0.0520, 0.0540, 0.0555, 0.0565, 0.0570, 0.0575, 0.0580, 0.0580)
        PaydownThrough = 0
    }
}
$distress = @{
    Name = 'Creditor Restructuring'; Probability = [decimal]0.05
    Period = 2; EBITDA = 700; RealizationMultiple = [decimal]6.5; CostsAndPriority = 180; IncrementalDraw = 100
}
$pastReturns = @(
    @{ Year = 2024; AdjustedAfterTaxProfit = 853; AverageCapital = 2978 }
    @{ Year = 2025; AdjustedAfterTaxProfit = 1041; AverageCapital = 3009 }
    @{ Year = 2026; AdjustedAfterTaxProfit = 789; AverageCapital = 4202 }
)

# Sanity checks before forecast. Factors are all repeated decimal products.
[decimal]$trialFactor = 1
$trialFactor *= [decimal]1 / [decimal]1.10
if ($trialFactor * [decimal]110 -ne [decimal]100) { throw 'Known discount check failed.' }
[decimal]$sharesDividend = $dividendPerQuarter * $dividendShares
[decimal]$periodDividend = $sharesDividend * 4
[decimal]$sepGrossDebt = [decimal]$sep.Notes + $sep.CurrentLongDebt + $sep.LongDebt + $sep.FinanceLeaseCurrent + $sep.FinanceLeaseLong
[decimal]$sepOperatingCash = $minimumCash
[decimal]$sepExcess = [decimal]$sep.Cash - $sepOperatingCash
# A declared distribution payable has already reduced equity and still finances net assets until paid.
[decimal]$investedCapital = $sepGrossDebt + $sep.Equity + $sharesDividend - $sepExcess
[decimal]$L = $sepGrossDebt / $investedCapital
[decimal]$sepTradeWc = [decimal]$sep.Receivables + $sep.Inventory + $sep.Prepaid - ($sep.Payables - $sep.FinanceLeaseCurrent - $sharesDividend)
[decimal]$otherOpAssets = [decimal]$sep.OtherAssets - $sep.FinanceLeaseAsset - $longTermCreditsAndNol
[decimal]$otherOpLiabs = [decimal]$sep.OtherLiabilities - $sep.FinanceLeaseLong + $sep.DeferredLiability +
    $sep.LeaseCurrent + $sep.LeaseLong
[decimal]$legacyOtherAssets = $otherOpAssets + $sep.OperatingRou
[decimal]$indefiniteAssets = [decimal]$sep.Goodwill + $sep.IndefiniteTrademarks
[decimal]$sepFinite = [decimal]$sep.Trademarks - $sep.IndefiniteTrademarks + $sep.Intangibles

function Get-Sum {
    param([decimal[]]$Values)
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}

function Get-Knot {
    param($Knots, [int]$Period)
    if ($Period -le 5) {
        $left = $Knots[0]
        $right = $Knots[1]
        [decimal]$fraction = ([decimal]$Period - 2) / 3
    } else {
        $left = $Knots[1]
        $right = $Knots[2]
        [decimal]$fraction = ([decimal]$Period - 5) / 5
    }
    [decimal[]]$result = for ($i = 0; $i -lt $left.Count; $i++) {
        $left[$i] + ($right[$i] - $left[$i]) * $fraction
    }
    return ,$result
}

function Grow-Revenue {
    param([decimal[]]$Starting, [decimal[]]$Volume, [decimal[]]$Price)
    [decimal[]]$result = for ($i = 0; $i -lt $Starting.Count; $i++) {
        $Starting[$i] * (1 + $Volume[$i]) * (1 + $Price[$i])
    }
    return ,$result
}

function Get-QuarterRevenue {
    param([decimal[]]$Previous, [decimal[]]$Growth, [decimal]$Gojo)
    [decimal[]]$result = for ($i = 0; $i -lt $Previous.Count; $i++) {
        $Previous[$i] * (1 + $Growth[$i])
    }
    $result[1] = $Gojo
    return ,$result
}

function Get-Quarter {
    param([string]$Name, [decimal[]]$Revenue, [decimal[]]$Rates)
    [decimal]$sales = Get-Sum $Revenue
    @{
        Name = $Name; Revenue = $Revenue; Sales = $sales; Gross = $sales * $Rates[0]
        Admin = $sales * $Rates[1]; Ads = $sales * $Rates[2]; Rnd = $sales * $Rates[3]
        Ebit = $sales * ($Rates[0] - $Rates[1] - $Rates[2] - $Rates[3])
    }
}

$q2Revenue = Get-QuarterRevenue $lastQ2 $q2Growth $q2Gojo
$q2 = Get-Quarter 'FY27 Q2' $q2Revenue $q2Ratios
[decimal]$twoThirds = [decimal]2 / 3
[decimal]$oneThird = [decimal]1 - $twoThirds
[decimal]$stubSales = $q2.Sales * $twoThirds
[decimal]$stubEbit = $q2.Ebit * $twoThirds
[decimal]$stubInterest = $sepGrossDebt * $earlyCashInterest / 6
[decimal]$stubCashTax = ($stubEbit - $stubInterest) * $taxRate
[decimal]$stubNci = $annualNciEarnings / 6
[decimal]$stubNi = $stubEbit - $stubInterest - $stubCashTax - $stubNci
[decimal]$stubCapex = $stubSales * $q2CapexRatio
[decimal]$stubPhysicalDa = $stubSales * $q2PhysicalDaRatio
[decimal]$stubAmort = $q2Amortization * $twoThirds
[decimal]$stubIntegration = $q2CashIntegration * $twoThirds
[decimal]$stubUnfundedCash = [decimal]$sep.Cash + $stubNi + $stubPhysicalDa + $stubAmort -
    $stubCapex - $stubWorkingInvestment - $stubIntegration - $sharesDividend
[decimal]$stubBorrow = [math]::Max([decimal]0, $minimumCash - $stubUnfundedCash)
[decimal]$stubCash = $stubUnfundedCash + $stubBorrow
# Treat the forecast cash reserve, including foreign operating cash, as entirely operating.
# Sweep any excess separately outside the operating balance sheet.
[decimal]$extraAssets = [math]::Max([decimal]0, $stubCash - $minimumCash)
$opening = @{
    Debt = $sepGrossDebt + $stubBorrow
    Cash = $minimumCash
    TradeWc = $sepTradeWc + $stubWorkingInvestment
    Ppe = [decimal]$sep.PPE + $sep.FinanceLeaseAsset + $stubCapex - $stubPhysicalDa
    Finite = $sepFinite - $stubAmort
    TaxAsset = $longTermCreditsAndNol
    DeferredTax = [decimal]0
    Equity = [decimal]$sep.Equity + $stubNi - $stubIntegration - $extraAssets
    Nci = [decimal]$sep.Nci
    CostOfSales = [decimal]4178  # 7,196 minus 3,018 of trailing gross profit
    Sales = [decimal]7196
}
[decimal]$openingNetAssets = $opening.Cash + $opening.TradeWc + $opening.Ppe + $opening.Finite +
    $opening.TaxAsset + $indefiniteAssets + $legacyOtherAssets - $otherOpLiabs
if ([math]::Abs($openingNetAssets - $opening.Debt - $opening.Equity) -gt [decimal]0.0000001) {
    throw 'Opening balance sheet does not balance.'
}

function Get-FirstPeriod {
    param($Case)
    $q3Revenue = Get-QuarterRevenue $lastQ3 $Case.Q3Growth $Case.Q3Gojo
    $q4Revenue = Get-QuarterRevenue $lastQ4 $Case.Q4Growth $Case.Q4Gojo
    $q3 = Get-Quarter 'FY27 Q3' $q3Revenue $Case.Q3Cost
    $q4 = Get-Quarter 'FY27 Q4' $q4Revenue $Case.Q4Cost
    [decimal[]]$cleanQ1 = for ($i = 0; $i -lt 5; $i++) { $actualQ1[$i] - $q1Timing[$i] }
    $q5Revenue = Grow-Revenue $cleanQ1 $Case.Volume[0] $Case.Price[0]
    $q6Revenue = Grow-Revenue $q2Revenue $Case.Volume[0] $Case.Price[0]
    $cost = $Case.Cost[0]
    $q5 = Get-Quarter 'FY28 Q1' $q5Revenue @(($cost[0] - [decimal]0.003), ($cost[1] + [decimal]0.002), $cost[2], $cost[3])
    $q6 = Get-Quarter 'FY28 Q2' $q6Revenue @(($cost[0] - [decimal]0.006), ($cost[1] + [decimal]0.001), $cost[2], $cost[3])
    [decimal[]]$revenue = for ($i = 0; $i -lt 5; $i++) {
        $q2.Revenue[$i] * $oneThird + $q3.Revenue[$i] + $q4.Revenue[$i] + $q5.Revenue[$i] + $q6.Revenue[$i] * $twoThirds
    }
    $actual = Get-Quarter 'FY27 Q1 normalized' $actualQ1 $actualQ1Ratios
    $rest = @(
        [pscustomobject]@{ Q = $q2; Weight = $oneThird }
        [pscustomobject]@{ Q = $q3; Weight = [decimal]1 }
        [pscustomobject]@{ Q = $q4; Weight = [decimal]1 }
        [pscustomobject]@{ Q = $q5; Weight = [decimal]1 }
        [pscustomobject]@{ Q = $q6; Weight = $twoThirds }
    )
    $result = @{ Revenue = $revenue; Sales = (Get-Sum $revenue); Quarters = $rest }
    foreach ($line in 'Gross', 'Admin', 'Ads', 'Rnd') {
        [decimal]$total = 0
        foreach ($chunk in $rest) { $total += [decimal]$chunk.Q[$line] * $chunk.Weight }
        $result[$line] = $total
    }
    $result.Fy27Sales = $actual.Sales + $q2.Sales + $q3.Sales + $q4.Sales
    $result.Fy27Ebit = $actual.Ebit + $q2.Ebit + $q3.Ebit + $q4.Ebit
    $result.Fy27Gross = $actual.Gross + $q2.Gross + $q3.Gross + $q4.Gross
    $result
}

function Get-Forecast {
    param($Case, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$FreezeRatios)
    $start = $opening
    $first = Get-FirstPeriod $Case
    [decimal]$cashToSales = $minimumCash / $first.Sales
    [decimal]$g = $Case.G
    [decimal]$baseReturn = $r
    if ($null -ne $Case.Return) { $baseReturn = $Case.Return }
    $period10Revenue = $first.Revenue
    for ($year = 2; $year -le 10; $year++) {
        $period10Revenue = Grow-Revenue $period10Revenue (Get-Knot $Case.Volume $year) (Get-Knot $Case.Price $year)
    }
    [decimal]$period10Sales = Get-Sum $period10Revenue
    $terminalCost = $Case.Cost[2]
    [decimal]$stableOpMargin = $terminalCost[0] - $terminalCost[1] - $terminalCost[2] - $terminalCost[3]
    [decimal]$stableDaRatio = $Case.Reinvest[2][1] + $amortization[-1] / $period10Sales
    [decimal]$stableWcRatio = $Case.Reinvest[2][2] + $cashToSales
    # Align the last explicit capex ratio with the net investment required by sustainable growth.
    [decimal]$stableCapexRatio = ($g / $baseReturn) * $stableOpMargin * (1 - $taxRate) +
        $stableDaRatio - $stableWcRatio * $g / (1 + $g)
    [decimal]$factor = 1
    [decimal]$oneYearFactor = [decimal]1 / (1 + $DiscountRate)
    [decimal]$pv = 0
    $rows = @(
        for ($period = 1; $period -le 10; $period++) {
            $index = $period - 1
            [decimal]$amort = $amortization[$index]
            if ($period -eq 1) {
                $revenue = $first.Revenue
                [decimal]$sales = $first.Sales
                [decimal]$gross = $first.Gross
                [decimal]$admin = $first.Admin
                [decimal]$ads = $first.Ads
                [decimal]$rnd = $first.Rnd
                [decimal]$capexRatio = $Case.P1Capex
                [decimal]$physicalDaRatio = $Case.P1PhysicalDa
                [decimal]$tradeWcRatio = $Case.P1TradeWc
                $growthPct = $null
            } else {
                $volume = Get-Knot $Case.Volume $period
                $price = Get-Knot $Case.Price $period
                $revenue = Grow-Revenue $previousRevenue $volume $price
                [decimal]$sales = Get-Sum $revenue
                [decimal]$growthPct = $sales / $start.Sales - 1
                [int]$ratioPeriod = $period
                if ($FreezeRatios -and $period -gt 5) { $ratioPeriod = 5 }
                $cost = Get-Knot $Case.Cost $ratioPeriod
                [decimal]$gross = $sales * $cost[0]
                [decimal]$admin = $sales * $cost[1]
                [decimal]$ads = $sales * $cost[2]
                [decimal]$rnd = $sales * $cost[3]
                $reinvest = Get-Knot $Case.Reinvest $ratioPeriod
                [decimal]$capexRatio = $reinvest[0]
                [decimal]$physicalDaRatio = $reinvest[1]
                [decimal]$tradeWcRatio = $reinvest[2]
                if ($period -gt 5 -and -not $FreezeRatios) {
                    [decimal]$fade = ([decimal]$period - 5) / 5
                    $capexRatio += ($stableCapexRatio - $capexRatio) * $fade
                }
            }
            [decimal]$costOfSales = $sales - $gross
            [decimal]$ebit = $gross - $admin - $ads - $rnd
            [decimal]$capex = $sales * $capexRatio
            [decimal]$physicalDa = $sales * $physicalDaRatio
            [decimal]$da = $physicalDa + $amort
            if ($FreezeRatios -and $period -gt 5) {
                $da = $sales * $prefadeTotalDaRatio
                $physicalDa = $da - $amort
            }
            if ($period -eq 5) { [decimal]$prefadeTotalDaRatio = $da / $sales }

            [decimal]$cash = $cashToSales * $sales
            [decimal]$receivables = $sales * [decimal]0.104
            [decimal]$inventory = $costOfSales * [decimal]0.183
            [decimal]$prepaid = $sales * [decimal]0.025
            [decimal]$tradeWc = $sales * $tradeWcRatio
            [decimal]$payables = $receivables + $inventory + $prepaid - $tradeWc
            [decimal]$wcInvestment = $tradeWc + $cash - $start.TradeWc - $start.Cash
            [decimal]$otherReinvest = $Case.CashIntegration[$index]
            [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvest

            [decimal]$debtRate = $Case.OpeningDebtRates[$index]
            [decimal]$interest = $start.Debt * $debtRate
            [decimal]$ebt = $ebit - $interest
            [decimal]$bookTax = $ebt * $taxRate
            [decimal]$credits = $creditUse[$index]
            [decimal]$gojoBook = $gojoBookAmortization
            if ($period -eq 7) { $gojoBook -= $gojoTechAmortization * ([decimal]8 / 12) }
            if ($period -gt 7) { $gojoBook -= $gojoTechAmortization }
            [decimal]$gojoShield = ($gojoTaxBasis / $gojoTaxLife - $gojoBook) * $federalTax
            [decimal]$cashTax = $bookTax - $credits - $gojoShield
            [decimal]$nciEarnings = $annualNciEarnings * $revenue[4] / $first.Revenue[4]
            [decimal]$bookNi = $ebt - $bookTax - $nciEarnings
            [decimal]$cashNi = $ebt - $cashTax - $nciEarnings
            [decimal]$cashBeforeNetBorrow = $cashNi - $netInvestment

            [decimal]$ebitda = $ebit + $da
            [decimal]$lenderLimit = [math]::Max([decimal]0, $ebitda / ($interestCoverage * $debtRate) - $start.Debt)
            [decimal]$netBorrow = [math]::Min($L * $netInvestment, $lenderLimit)
            if ($period -le $Case.PaydownThrough) {
                [decimal]$cashAvailable = [math]::Max([decimal]0, $cashBeforeNetBorrow - $periodDividend)
                [decimal]$roomAboveTarget = [math]::Max([decimal]0, $start.Debt - $cash - $targetLeverage * $ebitda)
                [decimal]$repayment = [math]::Min($cashAvailable, $roomAboveTarget)
                if ($repayment -gt 0) { $netBorrow = [math]::Min($netBorrow, -$repayment) }
            }
            if ($NoBorrow) { $netBorrow = [math]::Min($netBorrow, [decimal]0) }
            $netBorrow = [math]::Max(-$start.Debt, $netBorrow)
            [decimal]$fcfe = $cashBeforeNetBorrow + $netBorrow
            $factor *= $oneYearFactor
            $pv += $fcfe * $factor

            [decimal]$ppe = $start.Ppe + $capex - $physicalDa
            [decimal]$finite = $start.Finite - $amort
            [decimal]$taxAsset = $start.TaxAsset - $credits
            [decimal]$deferredTax = $start.DeferredTax + $gojoShield
            [decimal]$debt = $start.Debt + $netBorrow
            [decimal]$equity = $start.Equity + $bookNi - $otherReinvest - $fcfe
            [decimal]$assets = $cash + $receivables + $inventory + $prepaid + $ppe + $finite +
                $taxAsset + $indefiniteAssets + $legacyOtherAssets
            [decimal]$liabilities = $payables + $otherOpLiabs + $deferredTax + $debt
            [decimal]$balanceError = $assets - $liabilities - $equity
            if ([math]::Abs($balanceError) -gt [decimal]0.0000001) { throw "Period $period balance error: $balanceError" }
            if ($taxAsset -lt 0 -or $finite -lt 0 -or $ppe -lt 0) { throw "Invalid operating asset in period $period." }

            [pscustomobject]@{
                Period = $period; LegacyHealth = $revenue[0]; GOJO = $revenue[1]; Health = $revenue[0] + $revenue[1]
                Household = $revenue[2]; Lifestyle = $revenue[3]; International = $revenue[4]; Sales = $sales
                Growth = $growthPct; Gross = $gross; Admin = $admin; Ads = $ads; Rnd = $rnd
                Ebit = $ebit; Margin = $ebit / $sales; Ebitda = $ebitda
                Interest = $interest; CashTax = $cashTax; NciEarnings = $nciEarnings; CashNi = $cashNi; BookNi = $bookNi
                Credits = $credits; GojoShield = $gojoShield; DA = $da; Capex = $capex
                WcInvestment = $wcInvestment; Other = $otherReinvest; NetInvestment = $netInvestment
                Borrow = $netBorrow; OpeningDebt = $start.Debt; Rate = $debtRate
                FCFE = $fcfe; Factor = $factor; PvFCFE = $fcfe * $factor
                Cash = $cash; Receivables = $receivables; Inventory = $inventory; Prepaid = $prepaid; Payables = $payables
                TradeWc = $tradeWc; Ppe = $ppe; Finite = $finite; TaxAsset = $taxAsset; DeferredTax = $deferredTax
                Debt = $debt; Equity = $equity; Assets = $assets; Liabilities = $liabilities; BalanceError = $balanceError
            }
            $start = @{
                Debt = $debt; Cash = $cash; TradeWc = $tradeWc; Ppe = $ppe; Finite = $finite
                TaxAsset = $taxAsset; DeferredTax = $deferredTax; Equity = $equity; Sales = $sales
            }
            $previousRevenue = $revenue
        }
    )

    $last = $rows[-1]
    [decimal]$terminalReturn = $DiscountRate
    if ($null -ne $Case.Return) { $terminalReturn = $Case.Return }
    if ($g -ge $DiscountRate -or $g -ge $terminalReturn) { throw 'Invalid perpetuity growth.' }
    [decimal]$terminalSales = $last.Sales * (1 + $g)
    [decimal]$terminalEbit = $last.Ebit * (1 + $g)
    [decimal]$terminalNci = $last.NciEarnings * (1 + $g)
    [decimal]$terminalInterest = $last.Debt * $last.Rate
    [decimal]$terminalNOPAT = $terminalEbit * (1 - $taxRate)
    [decimal]$terminalNI = ($terminalEbit - $terminalInterest) * (1 - $taxRate) - $terminalNci
    [decimal]$reinvestShare = $g / $terminalReturn
    [decimal]$terminalNetInvestment = $reinvestShare * $terminalNOPAT
    [decimal]$terminalBorrow = $L * $terminalNetInvestment
    if ($NoBorrow) { $terminalBorrow = 0 }
    [decimal]$terminalFcfe = $terminalNI - $terminalNetInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalFcfe / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $factor
    [decimal]$unfloored = ($pv + $pvTerminal + $extraAssets) / $shares
    [pscustomobject]@{
        Rows = $rows; First = $first; Return = $terminalReturn; G = $g; ReinvestShare = $reinvestShare
        TerminalSales = $terminalSales; TerminalEbit = $terminalEbit; TerminalInterest = $terminalInterest
        TerminalNci = $terminalNci; TerminalNOPAT = $terminalNOPAT; TerminalNI = $terminalNI
        TerminalNetInvestment = $terminalNetInvestment; TerminalBorrow = $terminalBorrow
        TerminalFCFE = $terminalFcfe; TerminalValue = $terminalValue; PV = $pv; PVTerminal = $pvTerminal
        StableCapexRatio = $stableCapexRatio; StableDaRatio = $stableDaRatio; StableWcRatio = $stableWcRatio
        EquityValue = $pv + $pvTerminal + $extraAssets
        Raw = $unfloored; PerShare = [math]::Max([decimal]0, $unfloored)
    }
}

function Get-Distress {
    param([decimal]$DiscountRate)
    [decimal]$realization = [decimal]$distress.EBITDA * $distress.RealizationMultiple
    [decimal]$financingClaims = $opening.Debt + $distress.IncrementalDraw
    [decimal]$raw = $realization + $extraAssets - $financingClaims - $distress.CostsAndPriority - $sep.Nci
    [decimal]$factor = 1
    for ($period = 1; $period -le $distress.Period; $period++) {
        $factor *= [decimal]1 / (1 + $DiscountRate)
    }
    [pscustomobject]@{
        Enterprise = $realization; FinancingClaims = $financingClaims; NetProceeds = $raw; Factor = $factor
        Raw = $raw * $factor / $shares; PerShare = [math]::Max([decimal]0, $raw) * $factor / $shares
    }
}

function Write-Table {
    param([string[]]$Columns, [object[]]$Data)
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Data) {
        $cells = foreach ($col in $Columns) {
            $value = $row.$col
            if ($null -eq $value) { '-' }
            elseif ($value -is [decimal]) { '{0:0.0}' -f $value }
            else { [string]$value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
}

"Constants: r=$r; Treasury=$treasury; ERP=$erp; shares=$shares; excess=$extraAssets; L=$L"
"September: Debt=$sepGrossDebt; InvestedCapital=$investedCapital; DeclaredDividend=$sharesDividend; Wc=$sepTradeWc; BookEquity=$($sep.Equity)"
"Stub: sales=$stubSales; EBIT=$stubEbit; int=$stubInterest; tax=$stubCashTax; NCI=$stubNci; NI=$stubNi; physicalDA=$stubPhysicalDa; amort=$stubAmort; capex=$stubCapex; WC=$stubWorkingInvestment; integration=$stubIntegration; preFundingCash=$stubUnfundedCash; borrowing=$stubBorrow"
"Opening: debt=$($opening.Debt); cash=$($opening.Cash); tradeWC=$($opening.TradeWc); fixed=$($opening.Ppe); finite=$($opening.Finite); bookequity=$($opening.Equity); deferredAsset=$($opening.TaxAsset); otherOpAsset=$legacyOtherAssets; indefinite=$indefiniteAssets; otherOpLiabs=$otherOpLiabs"
"Ecolab FY2025 cash capex to sales: $($ecolabFy25Capex / $ecolabFy25Sales)"

foreach ($history in $pastReturns) {
    [decimal]$return = [decimal]$history.AdjustedAfterTaxProfit / [decimal]$history.AverageCapital
    "Historical adjusted ROIC FY$($history.Year): $return"
}

[decimal]$weighted = 0
[decimal]$probabilityTotal = $distress.Probability
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Get-Forecast $case $r $false $false
    $low = Get-Forecast $case ($r - [decimal]0.01) $false $false
    $high = Get-Forecast $case ($r + [decimal]0.01) $false $false
    $noDebt = Get-Forecast $case $r $true $false
    $frozen = Get-Forecast $case $r $false $true
    $weighted += $case.Probability * $base.PerShare
    $probabilityTotal += $case.Probability
    if ([math]::Abs($base.Rows[-1].Growth - $case.G) -gt [decimal]0.02) { throw "$id growth did not converge." }

    "$id $($case.Name)"
    [decimal]$fiscalEPS = (($base.First.Fy27Ebit - $approxFy27Interest) * (1 - $guidanceTaxRate) - $annualNciEarnings) / $shares
    "FY27 guidance bridge sales=$($base.First.Fy27Sales); salesGrowth=$($base.First.Fy27Sales / $filedFy26Sales - 1); normalizedGrossPct=$($base.First.Fy27Gross / $base.First.Fy27Sales); normalizedEbit=$($base.First.Fy27Ebit); approximateAdjustedEPS=$fiscalEPS"
    $chunks = foreach ($chunk in $base.First.Quarters) {
        [pscustomobject]@{
            Quarter = $chunk.Q.Name; Fraction = ('{0:0.000}' -f $chunk.Weight)
            QuarterSales = $chunk.Q.Sales; QuarterEBIT = $chunk.Q.Ebit
            P1Sales = $chunk.Q.Sales * $chunk.Weight; P1EBIT = $chunk.Q.Ebit * $chunk.Weight
        }
    }
    Write-Table @('Quarter','Fraction','QuarterSales','QuarterEBIT','P1Sales','P1EBIT') $chunks
    Write-Table @('Period','LegacyHealth','GOJO','Health','Household','Lifestyle','International','Sales') $base.Rows
    Write-Table @('Period','Gross','Admin','Ads','Rnd','Ebit','Interest','CashTax','NciEarnings','CashNi') $base.Rows
    Write-Table @('Period','DA','Capex','WcInvestment','Other','Borrow','FCFE','PvFCFE') $base.Rows
    Write-Table @('Period','Cash','TradeWc','Ppe','Finite','TaxAsset','DeferredTax','Assets','Liabilities','Debt','Equity') $base.Rows
    foreach ($row in $base.Rows) {
        "Year $($row.Period): growth=$($row.Growth) margin=$('{0:P2}' -f $row.Margin) coverage=$('{0:0.00}' -f ($row.Ebitda / $row.Interest)) net leverage=$('{0:0.00}' -f (($row.Debt - $row.Cash) / $row.Ebitda))"
    }
    $base | Select-Object G,Return,ReinvestShare,StableCapexRatio,StableDaRatio,StableWcRatio,TerminalSales,TerminalEbit,TerminalInterest,TerminalNci,TerminalNOPAT,TerminalNI,TerminalNetInvestment,TerminalBorrow,TerminalFCFE,TerminalValue,PV,PVTerminal,EquityValue,Raw,PerShare | Format-List | Out-String
    "$id sensitivity low=$($low.PerShare) high=$($high.PerShare) noNetBorrow=$($noDebt.PerShare) frozen=$($frozen.PerShare)"
}

$recovery = Get-Distress $r
$weighted += $distress.Probability * $recovery.PerShare
if ($probabilityTotal -ne 1) { throw 'Scenario probabilities do not add to one.' }
'D Creditor Restructuring'
$recovery | Format-List | Out-String
"D common recovery break-even EV/EBITDA: $(($recovery.Enterprise - $recovery.NetProceeds) / $distress.EBITDA)"
"Probability-weighted per share: $weighted"


