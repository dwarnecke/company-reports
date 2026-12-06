$ErrorActionPreference = 'Stop'

# USD millions, except per-share values, percentages and dates.
# Source constants are the November 30 Treasury curve and the November 1 Damodaran ERP.
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0441
$rateSensitivity = [decimal]0.01
$shares = [decimal]459.0
$commonSharesForDividend = [decimal]457.194174
$dividendPerShare = [decimal]1.63
$taxRate = [decimal]0.23
$cashTaxCredits = [decimal[]]@(10,10,10,0,0,0,0,0,0,0)

# September Form 10-Q, consolidated statement, Notes 3, 8, 11 and 18,
# and supplemental position for Financial Products PP&E.
$sep = @{
    Cash=7929; Trade=16788; Finance=25453; Inventory=22214; Prepaid=3200
    PPE=16011; LeasePPE=4237; TaxAsset=2235; Intangibles=409; Goodwill=5905; OtherAssets=6699
    Payables=10573; Accrued=6038; Wages=2663; OtherCurrent=3028; ContractLiability=8706
    PortfolioWholesale=3131; SecuredProgram=1260; IndustrialDebt=10650; FinanceDebt=34551
    Equity=21482; Liabilities=85361; TotalAssets=106843
}
$operatingIndustrialCash = [decimal]3000
$operatingFinanceCash = [decimal]827
$additionalAccessibleSecurities = [decimal]1572
$estimatedCurrentSecurities = [decimal]700
$fabickClosingCash = [decimal]1240
$fabickHoldback = [decimal]165
$postQuarterNetOrdinaryDebt = [decimal]0
$ordinaryDebtRatesQ4 = [decimal[]]@(0.048,0.0435)
$programInterestRate = [decimal]0.045

# Revenue order: Construction, Resource, Power Generation, Oil & Gas, Industrial,
# All Other, Financial Products. 9M 2026 first six are before shared sales eliminations.
$nineMonthSales = [decimal[]]@(23275,12807,9336,5703,4757,42,2932)
$nineMonthIndustrialSales = [decimal]55708
$priorQ4ConsolidatedSales = [decimal]19133
$priorFYConsolidatedSales = [decimal]67589
$q4Sales = [decimal[]]@(6846,4780,3500,2220,1930,175,980)
$annualOther2027 = [decimal]950
# 2025 recast Q4/fiscal shares translated to December weights; shared weight for P&E applications.
$decWeights = [decimal[]]@(0.0920,0.0918,0.0999,0.0999,0.0999,0.0833333333333333333333333333)
# Q4 cost and cash inputs. Amounts include one-third in period 1.
$q4GrossRates = [decimal[]]@(0.293,0.269,0.359,0.345,0.323,0.21)
$q4CostRates = [decimal[]]@(0.098,0.0305,0.0035,0.007)
$q4FinanceContribution = [decimal]0.51
$q4MPExpenditure = [decimal]3300 - [decimal]2009
$q4LeaseExpenditure = [decimal]440
$q4IndustrialDA = [decimal]435
$q4FinanceDA = [decimal]215
$q4IndustrialProceeds = [decimal]18
$q4FinanceProceeds = [decimal]210
$q4IndustrialWC = [decimal]-250
$q4GrossCreditGrowth = [decimal]450
$licenseIncomeRate = [decimal]0.0015
$affiliateIncomeRate = [decimal]0.0014
$industrialDisposalRate = [decimal]0.0004
$leaseExpenditureRate = [decimal]0.41
$leaseDARate = [decimal]0.195
$leaseDisposalRate = [decimal]0.17

# History: fiscal year, total debt, dedicated debt, equity, cash, operating profit,
# Financial Products interest, pretax earnings, income tax and cash tax plus tax interest.
$historical = @(
    @{Year=2023; Debt=37878; Program=1350; Equity=19503; Cash=6978; Securities=3850; OP=12966; FPInterest=1030; Pretax=13050; Tax=2781; Paid=2949}
    @{Year=2024; Debt=38409; Program=1140; Equity=19494; Cash=6889; Securities=1980; OP=13072; FPInterest=1286; Pretax=13373; Tax=2629; Paid=3126}
    @{Year=2025; Debt=43330; Program=1190; Equity=21318; Cash=9980; Securities=1230; OP=11151; FPInterest=1359; Pretax=11541; Tax=2768; Paid=2206}
)

# Revenue arrays are FY2027–FY2036 volume/mix contributions in percent. Add Price
# as a sales bridge, excluding currency. Order is C, R, PG, OG, I, Other.
# The credit portfolio has a separate growth path. Cost/capital anchor years are periods 1,3,6,10.
# Gross is the industrial six-segment matrix; Costs is SG&A ex-SBC, R&D ex-SBC, SBC,
# and net other operating expense. Capital is gross industrial capex, industrial D&A,
# industrial working-capital stock and ongoing acquisitions, as shares of industrial sales.
# Finance is pooled revenue yield and pre-interest contribution, both in percent.
# Yield is on average net contractual receivables before secured funding and opening leased PP&E.
# DebtRates are MP&E and Financial Products borrowing rates in percent.
$scenarios = [ordered]@{
    W1 = @{
        Name='Dealer Franchise'; Probability=[decimal]0.55; G=[decimal]0.025; Return=[decimal]0.12; PreFade=3
        Price=[decimal[]]@(2,2,2,2,2,0)
        VolumeMix=@(
            ,@(5,3.5,2.5,2,2,1.5,1,1,0.8,0.6)
            ,@(6,4,3,2.5,2,1.5,1,1,0.8,0.6)
            ,@(17,12,7,2,0,0,1,1,0.9,0.7)
            ,@(5,4,3,2,1.5,1.5,1,1,0.8,0.6)
            ,@(3,3,2,2,1.5,1,1,1,0.8,0.6)
            ,@(0,4,4,3.5,3.5,3,3,3,2.8,2.6)
        )
        Credit=@(6.5,5,4.5,4,4,3.5,3,3,2.8,2.5)
        Gross=@(
            ,@(31,31.8,31.1,30.8)
            ,@(27.5,28.4,28.5,28.4)
            ,@(35.5,36.3,35.7,35.5)
            ,@(34.3,35,34.7,34.5)
            ,@(32.4,33,32.8,32.7)
            ,@(23,23,23,23)
        )
        Costs=@(,@(9,8.8,8.75,8.7); ,@(3.08,2.99,2.95,2.9); ,@(0.36,0.37,0.37,0.37); ,@(0.72,0.71,0.69,0.67))
        Capital=@(,@(4.6,4.7,4.15,4.0); ,@(2.34,2.48,2.52,2.48); ,@(11.0,11.8,12.4,12.4); ,@(0.20,0.18,0.15,0.12))
        Finance=@(,@(12.1,12.05,11.9,11.8); ,@(52,52.5,52.3,52))
        DebtRates=@(,@(4.8,5.0,5.2,5.2); ,@(4.45,4.7,4.8,4.8))
    }
    W2 = @{
        Name='Prime Power'; Probability=[decimal]0.35; G=[decimal]0.03; Return=[decimal]0.14; PreFade=4
        Price=[decimal[]]@(2,2,2,2,2,0)
        VolumeMix=@(
            ,@(6,4,3,2.5,2,2,1.5,1.5,1.2,1.1)
            ,@(6,4,3,2.5,2,1.7,1.5,1.5,1.2,1.1)
            ,@(22,20,17,13,9,6,4,3,2,1.6)
            ,@(6,5,4,3,2.5,2,1.7,1.5,1.3,1.2)
            ,@(4,4,3,2.5,2,2,1.5,1.5,1.2,1.1)
            ,@(0,5,5,4.5,4,4,3.5,3.5,3.2,3.1)
        )
        Credit=@(8,7,7,6.5,6,5,4.5,4,3.5,3)
        Gross=@(
            ,@(31.1,31.8,31.3,31)
            ,@(27.5,28.4,28.5,28.4)
            ,@(36,37,38.1,37.8)
            ,@(34.5,35.5,35.5,35.3)
            ,@(32.6,33.2,33.1,33)
            ,@(23,23.5,23.5,23.5)
        )
        Costs=@(,@(9.15,8.98,8.7,8.55); ,@(3.2,3.13,3.04,2.98); ,@(0.38,0.39,0.39,0.39); ,@(0.77,0.77,0.73,0.70))
        Capital=@(,@(5.2,5.55,4.90,4.35); ,@(2.36,2.57,2.68,2.65); ,@(10.8,11.1,11.9,12.0); ,@(0.28,0.26,0.22,0.18))
        Finance=@(,@(12.15,12.2,12.1,12); ,@(51.5,53,54,54))
        DebtRates=@(,@(4.8,5.0,5.2,5.2); ,@(4.45,4.7,4.85,4.85))
    }
    W3 = @{
        Name='Open Aftermarket'; Probability=[decimal]0.08; G=[decimal]0.02; Return=$null; PreFade=2
        Price=[decimal[]]@(1,1,2,2,2,0)
        VolumeMix=@(
            ,@(5,3,1.5,0,-1,0,0.5,1,1,1)
            ,@(6,4,2,0.5,0,0.2,0.5,1,1,1)
            ,@(15,10,6,2,0,-1,-0.5,0,0,0)
            ,@(5,3.5,2,1,0.5,0,0,0,0,0)
            ,@(3,2,1,0.5,0,0,0,0,0,0)
            ,@(0,3,2,1,1,1.5,2,2,2,2)
        )
        Credit=@(5,4,3,2,1.5,1.5,1.7,2,2,2)
        Gross=@(
            ,@(30.4,29.6,27.9,27.2)
            ,@(27,26.4,25.2,24.7)
            ,@(35.4,35.6,34.9,34.6)
            ,@(34.1,34.4,34.1,33.8)
            ,@(32.3,32.4,31.8,31.5)
            ,@(22.5,22,20.8,20.4)
        )
        Costs=@(,@(9.4,9.7,10.1,9.7); ,@(3.17,3.22,3.2,3.1); ,@(0.38,0.39,0.39,0.38); ,@(0.85,0.92,0.95,0.85))
        Capital=@(,@(4.6,4.75,4.0,3.70); ,@(2.34,2.48,2.50,2.42); ,@(12.0,13.3,13.7,13.5); ,@(0.22,0.23,0.14,0.10))
        Finance=@(,@(12,11.8,11.5,11.4); ,@(51,49,46,46))
        DebtRates=@(,@(4.85,5.15,5.45,5.5); ,@(4.5,4.85,5.1,5.15))
    }
}

# W4 order of haircuts follows the asset names. The estimated asset realization shares
# describe the creditor-led middle case, not going-concern carrying values.
$recoveryRates = @{
    Cash=[decimal]1; Trade=[decimal]0.75; Finance=[decimal]0.80; Inventory=[decimal]0.48
    PPE=[decimal]0.55; Prepaid=[decimal]0.15; Intangibles=[decimal]0.10
    TaxAsset=[decimal]0; Goodwill=[decimal]0; OtherAssets=[decimal]0.30
}
$distressedFabickRecovery = [decimal]0.25
$estateCostRate = [decimal]0.05
$otherClaimsSettlement = [decimal]0.90
$recoveryPeriod = 2
$distressProbability = [decimal]0.02

function Get-Sum {
    param([decimal[]]$Numbers)
    $total = [decimal]0
    foreach ($number in $Numbers) { $total += $number }
    return $total
}

function Get-Rate {
    param([decimal[]]$Points, [int]$Period)
    $years = @(1,3,6,10)
    for ($i = 1; $i -lt $years.Count; $i++) {
        if ($Period -le $years[$i]) {
            $weight = [decimal]($Period - $years[$i-1]) / [decimal]($years[$i] - $years[$i-1])
            return ($Points[$i-1] + $weight * ($Points[$i] - $Points[$i-1])) / [decimal]100
        }
    }
    throw "Invalid rate period $Period"
}

function Get-Discount {
    param([decimal]$Rate, [int]$Periods)
    $discount = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $discount *= [decimal]1 / ([decimal]1 + $Rate) }
    return $discount
}

if ((Get-Discount ([decimal]0.25) 2) -ne [decimal]0.64 -or (Get-Sum @(1,2,3)) -ne [decimal]6) {
    throw 'Known calculation failed.'
}

$r = $treasury + $equityPremium
$oneThird = [decimal]1 / [decimal]3
$octNovFraction = [decimal]2 / [decimal]3
$janNovFraction = [decimal]11 / [decimal]12
$minimumCash = $operatingIndustrialCash + $operatingFinanceCash
$sepExcess = [decimal]$sep.Cash - $minimumCash + $additionalAccessibleSecurities
$dep = [decimal]$sep.SecuredProgram
$ordinaryFinanceDebt = [decimal]$sep.FinanceDebt - $dep
$financingDebt = [decimal]$sep.IndustrialDebt + $ordinaryFinanceDebt
$investedCapital = $financingDebt + [decimal]$sep.Equity - $sepExcess
$L = $financingDebt / $investedCapital
$sepPortfolio = [decimal]$sep.Finance + [decimal]$sep.PortfolioWholesale
$programShare = $dep / $sepPortfolio
$sepWC = (Get-Sum @($sep.Trade,$sep.Inventory,$sep.Prepaid)) -
    (Get-Sum @($sep.PortfolioWholesale,$sep.Payables,$sep.Accrued,$sep.Wages,$sep.OtherCurrent,$sep.ContractLiability)) -
    $estimatedCurrentSecurities
$sepOther = $investedCapital - $minimumCash - $sepWC - ($sepPortfolio - $dep) - [decimal]$sep.PPE

$externalScale = $nineMonthIndustrialSales / (Get-Sum $nineMonthSales[0..5])
$fy2026 = [decimal[]]::new(6)
$q4Industrial = [decimal]0
$q4Gross = [decimal]0
for ($j = 0; $j -lt 6; $j++) {
    $fy2026[$j] = ($nineMonthSales[$j] + $q4Sales[$j]) * $externalScale
    $q4Industrial += $q4Sales[$j] * $externalScale
    $q4Gross += $q4Sales[$j] * $externalScale * $q4GrossRates[$j]
}
$q4Revenue = $q4Industrial + $q4Sales[6]
$q4IndustrialOp = $q4Gross - $q4Industrial * (Get-Sum $q4CostRates)
$q4FinanceBeforeInterest = $q4Sales[6] * $q4FinanceContribution
$q4ProgramInterest = $dep * $programInterestRate / [decimal]4
$q4OrdinaryFinanceInterest = $ordinaryFinanceDebt * $ordinaryDebtRatesQ4[1] / [decimal]4
$q4IndustrialInterest = [decimal]$sep.IndustrialDebt * $ordinaryDebtRatesQ4[0] / [decimal]4
$q4Op = $q4IndustrialOp + $q4FinanceBeforeInterest - $q4ProgramInterest - $q4OrdinaryFinanceInterest
$q4Pretax = $q4Op - $q4IndustrialInterest + $q4Industrial * $licenseIncomeRate
$q4NI = $q4Pretax * ([decimal]1 - $taxRate) + $q4Industrial * $affiliateIncomeRate
$q4GrossCapex = $q4MPExpenditure + $q4LeaseExpenditure
$q4Proceeds = $q4IndustrialProceeds + $q4FinanceProceeds
$q4DA = $q4IndustrialDA + $q4FinanceDA
$q4NetCredit = $q4GrossCreditGrowth * ([decimal]1 - $programShare)
$q4Investment = $q4GrossCapex - $q4Proceeds - $q4DA + $q4IndustrialWC + $q4NetCredit
$octNovCashFlow = ($q4NI - $q4Investment) * $octNovFraction
$dividend = $dividendPerShare * $commonSharesForDividend
$fabickRequired = $fabickClosingCash + $fabickHoldback
$availableCash = [decimal]$sep.Cash + $octNovCashFlow - $fabickClosingCash - $dividend + $postQuarterNetOrdinaryDebt
$excess = $availableCash - $minimumCash - $fabickHoldback + $additionalAccessibleSecurities
$postDebt = $financingDebt + $postQuarterNetOrdinaryDebt
$open = @{
    Cash=$minimumCash; WC=($sepWC + $octNovFraction*$q4IndustrialWC)
    Portfolio=($sepPortfolio + $octNovFraction*$q4GrossCreditGrowth)
    IndustrialPPE=([decimal]$sep.PPE - [decimal]$sep.LeasePPE + $octNovFraction*($q4MPExpenditure-$q4IndustrialProceeds-$q4IndustrialDA))
    LeasePPE=([decimal]$sep.LeasePPE + $octNovFraction*($q4LeaseExpenditure-$q4FinanceProceeds-$q4FinanceDA))
    Other=($sepOther + $fabickRequired); DebtM=[decimal]$sep.IndustrialDebt
    DebtF=($ordinaryFinanceDebt + $postQuarterNetOrdinaryDebt)
    Equity=([decimal]$sep.Equity - $sepExcess + $octNovFraction*$q4NI - $dividend + $sepExcess - $excess)
}

function Get-Model {
    param([hashtable]$Scenario, [decimal]$DiscountRate, [decimal]$StableCapexAddition = 0,
        [switch]$NoBorrow, [switch]$HoldRatios)
    $rows = New-Object System.Collections.Generic.List[object]
    $previous = $open.Clone()
    $previousFY = $fy2026.Clone()
    $factor = [decimal]1
    $pv = [decimal]0
    $netDebtRatio = $L
    if ($NoBorrow) { $netDebtRatio = [decimal]0 }

    for ($year = 1; $year -le 10; $year++) {
        $salesByLine = [decimal[]]::new(6)
        $fiscalSales = [decimal[]]::new(6)
        $gross = [decimal]0
        $decIndustrial = [decimal]0
        for ($j=0; $j -lt 6; $j++) {
            $salesChange = ($Scenario.Price[$j] + [decimal]$Scenario.VolumeMix[$j][$year-1]) / [decimal]100
            $fiscalSales[$j] = $previousFY[$j] * ([decimal]1 + $salesChange)
            if ($year -eq 1 -and $j -eq 5) { $fiscalSales[$j] = $annualOther2027 }
            $december = $previousFY[$j] * $decWeights[$j]
            $newSales = $fiscalSales[$j] * ([decimal]1 - $decWeights[$j])
            $gm = Get-Rate $Scenario.Gross[$j] $year
            if ($year -eq 1) {
                $december = $q4Sales[$j] * $externalScale * $oneThird
                $gross += $december * $q4GrossRates[$j] + $newSales * $gm
            } else {
                $gross += ($december + $newSales) * $gm
            }
            $decIndustrial += $december
            $salesByLine[$j] = $december + $newSales
        }
        $mpSales = Get-Sum $salesByLine
        $currentIndustrial = $mpSales
        $currentFraction = [decimal]1
        $creditOnJan1 = [decimal]$previous.Portfolio
        $leaseOnJan1 = [decimal]$previous.LeasePPE
        if ($year -eq 1) {
            $currentIndustrial -= $decIndustrial
            $currentFraction = $janNovFraction
            $creditOnJan1 += $q4GrossCreditGrowth * $oneThird
            $leaseOnJan1 += ($q4LeaseExpenditure - $q4FinanceProceeds - $q4FinanceDA) * $oneThird
        }
        $creditGrowth = [decimal]$Scenario.Credit[$year-1] / [decimal]100
        $closingPortfolio = $creditOnJan1 * ([decimal]1 + $creditGrowth * $currentFraction)
        $finYield = Get-Rate $Scenario.Finance[0] $year
        $finContribution = Get-Rate $Scenario.Finance[1] $year
        $finNew = (($creditOnJan1 + $closingPortfolio) / [decimal]2 + $leaseOnJan1) * $finYield * $currentFraction
        $finSales = $finNew
        $finPreInterest = $finNew * $finContribution
        $mpCost = [decimal[]]::new(4)
        for ($j=0; $j -lt 4; $j++) {
            $mpCost[$j] = $currentIndustrial * (Get-Rate $Scenario.Costs[$j] $year)
            if ($year -eq 1) { $mpCost[$j] += $decIndustrial * $q4CostRates[$j] }
        }
        $mpCapexRate = Get-Rate $Scenario.Capital[0] $year
        if ($year -gt 6) { $mpCapexRate += $StableCapexAddition * [decimal]($year-6) / [decimal]4 }
        $mpCapex = $currentIndustrial * $mpCapexRate
        $mpDA = $currentIndustrial * (Get-Rate $Scenario.Capital[1] $year)
        $mpProceeds = $currentIndustrial * $industrialDisposalRate
        $finCapex = $finNew * $leaseExpenditureRate
        $finDA = $finNew * $leaseDARate
        $finProceeds = $finNew * $leaseDisposalRate
        if ($year -eq 1) {
            $finSales += $q4Sales[6]*$oneThird
            $finPreInterest += $q4FinanceBeforeInterest*$oneThird
            $mpCapex += $q4MPExpenditure*$oneThird
            $mpDA += $q4IndustrialDA*$oneThird
            $mpProceeds += $q4IndustrialProceeds*$oneThird
            $finCapex += $q4LeaseExpenditure*$oneThird
            $finDA += $q4FinanceDA*$oneThird
            $finProceeds += $q4FinanceProceeds*$oneThird
        }
        $revenue = $mpSales + $finSales
        $cash = $minimumCash * $revenue / ((Get-Sum $fy2026) + $nineMonthSales[6] + $q4Sales[6])
        $wc = $mpSales * (Get-Rate $Scenario.Capital[2] $year)
        $hold = $HoldRatios -and $year -gt $Scenario.PreFade
        if ($hold) {
            $pre = $rows[$Scenario.PreFade-1]
            $mpCapex = $revenue * $pre.Capex / $pre.Sales - $finCapex
            $mpDA = $revenue * $pre.DA / $pre.Sales - $finDA
            $mpProceeds = $revenue * $pre.Disposals / $pre.Sales - $finProceeds
            $wc = $revenue * ($pre.WC+$pre.Cash) / $pre.Sales - $cash
        }
        $wcInvestment = $wc - $previous.WC + $cash - $previous.Cash
        $acquisitions = $currentIndustrial * (Get-Rate $Scenario.Capital[3] $year)
        $netCredit = ($closingPortfolio - $previous.Portfolio) * ([decimal]1 - $programShare)
        $otherInvestment = $acquisitions + $netCredit
        $capex = $mpCapex + $finCapex
        $disposals = $mpProceeds + $finProceeds
        $da = $mpDA + $finDA
        $mpInvestment = $mpCapex - $mpProceeds - $mpDA + $wcInvestment + $acquisitions
        $fpInvestment = $finCapex - $finProceeds - $finDA + $netCredit
        $investment = $mpInvestment + $fpInvestment

        $mpDebtRate = Get-Rate $Scenario.DebtRates[0] $year
        $fpDebtRate = Get-Rate $Scenario.DebtRates[1] $year
        $mpInterest = $previous.DebtM * $mpDebtRate
        $fpInterest = $previous.DebtF * $fpDebtRate
        $matchedInterest = $previous.Portfolio * $programShare * $programInterestRate
        $op = $gross - (Get-Sum $mpCost) + $finPreInterest - $matchedInterest - $fpInterest
        if ($hold) {
            $op = $revenue * $pre.EconomicMargin - $fpInterest
        }
        $pretax = $op - $mpInterest + $mpSales * $licenseIncomeRate
        $tax = $pretax * $taxRate - $cashTaxCredits[$year-1]
        $affiliate = $mpSales * $affiliateIncomeRate
        $ni = $pretax - $tax + $affiliate
        $borrowing = $netDebtRatio * $investment
        $ownerCF = $ni - $investment + $borrowing
        $closingDebtM = $previous.DebtM + $netDebtRatio * $mpInvestment
        $closingDebtF = $previous.DebtF + $netDebtRatio * $fpInvestment
        $close = @{
            Cash=$cash; WC=$wc; Portfolio=$closingPortfolio
            IndustrialPPE=($previous.IndustrialPPE + $mpCapex-$mpProceeds-$mpDA)
            LeasePPE=($previous.LeasePPE + $finCapex-$finProceeds-$finDA)
            Other=($previous.Other + $acquisitions); DebtM=$closingDebtM; DebtF=$closingDebtF
            Equity=($previous.Equity + $ni - $ownerCF)
        }
        $capital = $close.Cash + $close.WC + $close.Portfolio*([decimal]1-$programShare) +
            $close.IndustrialPPE + $close.LeasePPE + $close.Other
        $debt = $close.DebtM + $close.DebtF
        if ([math]::Abs([decimal]($capital - $debt - $close.Equity)) -gt [decimal]0.00000001) {
            throw "Operating balance sheet failed in period $year."
        }
        $factor *= [decimal]1 / ([decimal]1 + $DiscountRate)
        $discounted = $ownerCF * $factor
        $pv += $discounted
        $rows.Add([pscustomobject]@{
            Year=$year; Sales=$revenue; MP=$mpSales; SalesByLine=$salesByLine; FinSales=$finSales
            MPGross=$gross; SGA=$mpCost[0]; RD=$mpCost[1]; SBC=$mpCost[2]; Corp=$mpCost[3]
            FinBeforeDebt=($finPreInterest-$matchedInterest); MatchedInterest=$matchedInterest; Op=$op
            Margin=($op/$revenue); EconomicMargin=(($op+$fpInterest)/$revenue)
            InterestM=$mpInterest; InterestF=$fpInterest; Tax=$tax; NI=$ni; Affiliate=$affiliate
            DA=$da; Capex=$capex; Disposals=$disposals; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetCredit=$netCredit; Acquisitions=$acquisitions
            Investment=$investment; Borrow=$borrowing; CF=$ownerCF; PV=$discounted
            Cash=$close.Cash; WC=$close.WC; Credit=($close.Portfolio*([decimal]1-$programShare))
            PPE=($close.IndustrialPPE+$close.LeasePPE); Other=$close.Other; Debt=$debt; Equity=$close.Equity
            IC=$capital; DebtM=$close.DebtM; DebtF=$close.DebtF; InterestRateM=$mpDebtRate; InterestRateF=$fpDebtRate
        })
        $previous = $close
        $previousFY = $fiscalSales
    }

    $last = $rows[9]
    $g = [decimal]$Scenario.G
    $newReturn = $DiscountRate
    if ($null -ne $Scenario.Return) { $newReturn = [decimal]$Scenario.Return }
    $scale = [decimal]1 + $g
    # Hold the pre-ordinary-funding operating margin. Charge actual opening period-11 debt.
    $terminalEbit = ($last.Op + $last.InterestF) * $scale
    $terminalInterestF = $last.DebtF * $last.InterestRateF
    $terminalInterestM = $last.DebtM * $last.InterestRateM
    $terminalOp = $terminalEbit - $terminalInterestF
    $terminalPretax = $terminalOp - $terminalInterestM + $last.MP*$scale*$licenseIncomeRate
    $terminalNI = $terminalPretax * ([decimal]1 - $taxRate) + $last.Affiliate*$scale
    $terminalNopat = $terminalEbit * ([decimal]1 - $taxRate)
    $reinvestmentShare = $g / $newReturn
    $terminalInvestment = $reinvestmentShare * $terminalNopat
    $terminalBorrow = $netDebtRatio * $terminalInvestment
    $terminalCF = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCF / ($DiscountRate - $g)
    $pvTerminal = $terminalValue * $factor
    $equity = $pv + $pvTerminal + $excess
    $unfloored = $equity / $shares
    $value = [math]::Max([decimal]0, $unfloored)
    return [pscustomobject]@{
        Rows=$rows; G=$g; Return=$newReturn; ShareReinvest=$reinvestmentShare
        TerminalRevenue=($last.Sales*$scale); TerminalEBIT=$terminalEbit; TerminalOp=$terminalOp
        TerminalNI=$terminalNI; TerminalNOPAT=$terminalNopat; TermInvestment=$terminalInvestment
        TerminalOrdinaryInterest=($terminalInterestM+$terminalInterestF)
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; TerminalValue=$terminalValue
        TerminalRatioNetCapex=(($last.Capex-$last.Disposals-$last.DA)*$scale)
        TerminalRatioWC=(($last.Cash+$last.WC)*$g); TerminalRatioCredit=($last.Credit*$g)
        TerminalRatioAcquisitions=($last.Acquisitions*$scale)
        PV=$pv; PVTerminal=$pvTerminal; Equity=$equity; Unfloored=$unfloored; Value=$value
    }
}

function Write-Row {
    param([object[]]$Values)
    $cells = foreach ($entry in $Values) {
        if ($entry -is [decimal]) { $entry.ToString('0.00',[cultureinfo]::InvariantCulture) } else { [string]$entry }
    }
    Write-Output ('| ' + ($cells -join ' | ') + ' |')
}

$openCapital = $open.Cash + $open.WC + $open.Portfolio*([decimal]1-$programShare) +
    $open.IndustrialPPE + $open.LeasePPE + $open.Other
if ([math]::Abs([decimal]($openCapital - $postDebt - $open.Equity)) -gt [decimal]0.00000001) {
    throw 'Opening operating balance sheet failed.'
}
Write-Output 'CONSTANTS r L debt IC SeptemberExcess NovemberCash NovemberExcess'
Write-Row @(($r*100),($L*100),$financingDebt,$investedCapital,$sepExcess,$availableCash,$excess)
Write-Output 'BRIDGE q4Revenue q4Op q4NI q4Capex q4DA q4Disposals q4WC q4NetCredit OctNovCashFlow CashDividend FY26Sales FY26Growth q4YoYGrowth q4Margin'
$fy26Sales = (Get-Sum $fy2026) + $nineMonthSales[6]+$q4Sales[6]
Write-Row @($q4Revenue,$q4Op,$q4NI,$q4GrossCapex,$q4DA,$q4Proceeds,$q4IndustrialWC,$q4NetCredit,$octNovCashFlow,$dividend,$fy26Sales,
    (100*($fy26Sales/$priorFYConsolidatedSales-1)),(100*($q4Revenue/$priorQ4ConsolidatedSales-1)),(100*$q4Op/$q4Revenue))
Write-Output 'OPEN cash wc netCredit PPE other debt equity'
Write-Row @($open.Cash,$open.WC,($open.Portfolio*([decimal]1-$programShare)),($open.IndustrialPPE+$open.LeasePPE),$open.Other,$postDebt,$open.Equity)

$previousIC = [decimal]0
Write-Output 'HISTORY fiscal-year IC reported-effective-tax cash-tax ROIC'
foreach ($line in $historical) {
    $ic = [decimal]$line.Debt - [decimal]$line.Program + [decimal]$line.Equity -
        [decimal]$line.Cash - [decimal]$line.Securities + $minimumCash
    $effective = [decimal]$line.Tax/[decimal]$line.Pretax
    $cashRate = [decimal]$line.Paid/[decimal]$line.Pretax
    $roic = $null
    if ($previousIC -gt 0) {
        $historicalEbit = [decimal]$line.OP + [decimal]$line.FPInterest - [decimal]$line.Program*$programInterestRate
        $roic = 100*$historicalEbit*([decimal]1-$effective)/(($ic+$previousIC)/[decimal]2)
    }
    Write-Row @($line.Year,$ic,(100*$effective),(100*$cashRate),$roic)
    $previousIC = $ic
}

$probabilityTotal = $distressProbability
foreach ($case in $scenarios.GetEnumerator()) {
    $s = $case.Value
    $probabilityTotal += $s.Probability
    $preliminary = Get-Model $s $r
    $steadyReinvestment = $preliminary.TerminalRatioNetCapex + $preliminary.TerminalRatioWC +
        $preliminary.TerminalRatioCredit + $preliminary.TerminalRatioAcquisitions
    $stableCapexAddition = ($preliminary.TermInvestment-$steadyReinvestment) /
        (([decimal]1+$s.G)*$preliminary.Rows[9].MP)
    $base = Get-Model $s $r $stableCapexAddition
    $low = Get-Model $s ($r-$rateSensitivity) $stableCapexAddition
    $high = Get-Model $s ($r+$rateSensitivity) $stableCapexAddition
    $cashOnly = Get-Model $s $r $stableCapexAddition -NoBorrow
    $hold = Get-Model $s $r $stableCapexAddition -HoldRatios
    Write-Output "$($case.Key) $($s.Name) REVENUE AND EARNINGS"
    foreach ($row in $base.Rows) {
        Write-Row (@($row.Year) + $row.SalesByLine + @($row.FinSales,$row.Sales,$row.MPGross,$row.SGA,$row.RD,$row.SBC,$row.Corp,$row.FinBeforeDebt,$row.InterestF,$row.Op,(100*$row.Margin),$row.InterestM,$row.Tax,$row.NI))
    }
    Write-Output "$($case.Key) CASH"
    foreach ($row in $base.Rows) {
        Write-Row @($row.Year,$row.NI,$row.DA,$row.Capex,$row.Disposals,$row.WCInvestment,$row.OtherInvestment,$row.Investment,$row.Borrow,$row.CF,$row.PV)
    }
    Write-Output "$($case.Key) BALANCE"
    foreach ($row in $base.Rows) {
        Write-Row @($row.Year,$row.Cash,$row.WC,$row.PPE,$row.Credit,$row.Other,$row.IC,$row.Debt,$row.Equity)
    }
    Write-Output "$($case.Key) VALUE pctG pctR pctReinvest rev11 EBIT11 OP11 NI11 NOPAT11 NInv11 Debt11 CF11 TV PVflows PVTV Equity Unfloored Floored Low High NoBorrow Held"
    Write-Row @((100*$base.G),(100*$base.Return),(100*$base.ShareReinvest),$base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalOp,$base.TerminalNI,$base.TerminalNOPAT,$base.TermInvestment,$base.TerminalBorrow,$base.TerminalCF,$base.TerminalValue,$base.PV,$base.PVTerminal,$base.Equity,$base.Unfloored,$base.Value,$low.Value,$high.Value,$cashOnly.Value,$hold.Value)
    Write-Output "$($case.Key) TERMINAL COMPONENT CHECK NetCapex WC NetPortfolio Acquisitions P10GrossMPcapexPct P10EconomicMarginPct"
    $componentTotal = $base.TerminalRatioNetCapex + $base.TerminalRatioWC +
        $base.TerminalRatioCredit + $base.TerminalRatioAcquisitions
    if ([math]::Abs([decimal]($base.TermInvestment-$componentTotal)) -gt [decimal]0.00000001) {
        throw "Terminal component reconciliation failed for $($case.Key)."
    }
    Write-Row @($base.TerminalRatioNetCapex,$base.TerminalRatioWC,$base.TerminalRatioCredit,$base.TerminalRatioAcquisitions,
        ([decimal]$s.Capital[0][3]+100*$stableCapexAddition),(100*$base.Rows[9].EconomicMargin))
}

if ($probabilityTotal -ne [decimal]1) { throw 'Probability sum failed.' }
$stressedAssets = $sep.Clone()
$stressedAssets.Cash = $availableCash
$stressedAssets.Trade += $octNovFraction*$q4IndustrialWC
$stressedAssets.Finance += $octNovFraction*$q4GrossCreditGrowth
$stressedAssets.PPE = $open.IndustrialPPE+$open.LeasePPE
$stressedAssets.Prepaid -= $estimatedCurrentSecurities
$stressedAssets.OtherAssets -= $additionalAccessibleSecurities - $estimatedCurrentSecurities
$grossRecovery = $fabickRequired*$distressedFabickRecovery + $additionalAccessibleSecurities
foreach ($asset in $recoveryRates.Keys) { $grossRecovery += [decimal]$stressedAssets[$asset]*$recoveryRates[$asset] }
$estateCosts = $grossRecovery*$estateCostRate
$debtClaims = [decimal]$sep.IndustrialDebt + [decimal]$sep.FinanceDebt + $postQuarterNetOrdinaryDebt
$otherClaims = ([decimal]$sep.Liabilities - [decimal]$sep.IndustrialDebt - [decimal]$sep.FinanceDebt)*$otherClaimsSettlement + $fabickHoldback
$residual = $grossRecovery-$estateCosts-$debtClaims-$otherClaims
$unflooredRecovery = $residual*(Get-Discount $r $recoveryPeriod)/$shares
Write-Output 'W4 grossRecovery estateCost debtClaims otherClaims residual unflooredPVperShare floored'
Write-Row @($grossRecovery,$estateCosts,$debtClaims,$otherClaims,$residual,$unflooredRecovery,[math]::Max([decimal]0,$unflooredRecovery))
