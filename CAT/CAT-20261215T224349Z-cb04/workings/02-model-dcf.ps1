[CmdletBinding()]
param(
    [ValidateSet('Base','Sensitivity','Evidence','All')]
    [string]$Mode = 'All',
    [hashtable]$Override = @{},
    [switch]$Export
)

$ErrorActionPreference = 'Stop'
$inputPath = Join-Path $PSScriptRoot '02-model-inputs.psd1'
$inputs = Import-PowerShellDataFile -LiteralPath $inputPath
foreach ($key in $Override.Keys) {
    if (-not $inputs.ContainsKey($key)) { throw "Unknown assumption: $key" }
    $inputs[$key] = $Override[$key]
}
$ids = @('A','B','C','D','E')
$baseRate = [decimal]$inputs.Treasury + [decimal]$inputs.EquityPremium

function Get-Compounded([decimal]$onePlusRate, [int]$periodCount) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $periodCount; $i++) { $factor *= $onePlusRate }
    $factor
}

function Get-WeightedValue($outcomeResults) {
    [decimal]$total = 0
    foreach ($result in $outcomeResults) { $total += $result.Probability * $result.Value }
    $total
}

function Get-Opening($config) {
    $b = $config.Balance
    $s = $config.Stub
    [decimal]$minimumCash = $config.CashFloor
    [decimal]$cash = $b.Cash
    [decimal]$debt = $b.Debt
    $nonOperatingBook = $cash + [decimal]$b.LiquidSecurities - $minimumCash + [decimal]$b.ClaimsBook
    $invested = [decimal]$b.Equity + $debt - $nonOperatingBook
    $loan = [decimal]$b.EarningLoans
    $portfolioDebt = [decimal]$b.PortfolioDebt
    $fundedFraction = $portfolioDebt / $loan
    $wc = [decimal]$b.IndustrialAR + [decimal]$b.Inventory + [decimal]$b.Prepaids -
        [decimal]$b.Payables - [decimal]$b.Accruals - [decimal]$b.Deposits
    $otherFinance = [decimal]$b.FinanceBookEquity - [decimal]$b.FinancePPE - ($loan - $portfolioDebt)
    $otherNet = $invested - $minimumCash - $wc - [decimal]$b.IndustrialPPE -
        [decimal]$b.FinancePPE - ($loan - $portfolioDebt) - $otherFinance
    $elapsed = [decimal]$b.SepToDec / [decimal]$b.QuarterDays
    $stubIndustrialSales = [decimal]$s.Construction + [decimal]$s.Resource +
        [decimal]$s.PowerGen + [decimal]$s.Oil + [decimal]$s.OtherPower
    $stubOperatingIncome = $stubIndustrialSales - [decimal]$s.ConstructionCost -
        [decimal]$s.ResourceCost - [decimal]$s.PowerCost - [decimal]$s.ConstructionOverhead -
        [decimal]$s.ResourceOverhead - [decimal]$s.PowerOverhead - [decimal]$s.Central -
        [decimal]$s.SBC + [decimal]$s.FinanceEBIT + [decimal]$s.CorporateRevenue
    $stubCommonProfit = ($stubOperatingIncome - $debt * [decimal]$config.IndustrialInterest / 4) * (1 - [decimal]$s.Tax)
    $stubDebtFreeOwnerCash = $stubCommonProfit + [decimal]$s.IndustrialDA + [decimal]$s.FinanceDA -
        [decimal]$s.IndustrialCapex - [decimal]$s.FinanceCapex - [decimal]$s.WorkingCapital -
        [decimal]$s.OperatingPortfolioInvestment - [decimal]$s.Other
    $cashMovement = $stubDebtFreeOwnerCash * $elapsed
    $excess = $cash + [decimal]$b.LiquidSecurities - $minimumCash - [decimal]$b.TrappedReserve +
        $cashMovement - [decimal]$b.OctoberDividend - [decimal]$b.FabickCash -
        [decimal]$b.FabickHoldback + [decimal]$b.ClaimsPV - [decimal]$config.AdditionalCashUse

    # Fabick allocation is unknown. Put consideration into other net operating assets
    # pending the purchase-price allocation. The future holdback is deducted from excess once.
    $openingPortfolioIncrease = [decimal]$s.OperatingPortfolioInvestment * $elapsed
    $openingLoans = $loan + $openingPortfolioIncrease / (1 - $fundedFraction)
    $open = [ordered]@{
        L = $debt / $invested; SepInvested = $invested; Excess = $excess
        Reserve = $minimumCash; PreDateOwnerCash = $cashMovement; QuarterProfit = $stubCommonProfit
        QuarterRevenue = $stubIndustrialSales + [decimal]$s.Finance + [decimal]$s.CorporateRevenue
        Debt = $debt; FundedFraction = $fundedFraction; Loans = $openingLoans
        PortfolioDebt = $openingLoans * $fundedFraction
        IndustryPPE = [decimal]$b.IndustrialPPE + ([decimal]$s.IndustrialCapex - [decimal]$s.IndustrialDA) * $elapsed
        FinancePPE = [decimal]$b.FinancePPE + ([decimal]$s.FinanceCapex - [decimal]$s.FinanceDA) * $elapsed
        OtherFinance = $otherFinance
        OtherNet = $otherNet + [decimal]$b.FabickCash + [decimal]$b.FabickHoldback + [decimal]$s.Other * $elapsed
        AR = [decimal]$b.IndustrialAR
        Inventory = [decimal]$b.Inventory + [decimal]$s.WorkingCapital * $elapsed
        Prepaids = [decimal]$b.Prepaids; Payables = [decimal]$b.Payables
        Accruals = [decimal]$b.Accruals; Advances = [decimal]$b.Deposits
    }
    $open.WC = $open.AR + $open.Inventory + $open.Prepaids - $open.Payables - $open.Accruals - $open.Advances
    $open.Equity = $open.Reserve + $open.WC + $open.IndustryPPE + $open.FinancePPE +
        $open.Loans - $open.PortfolioDebt + $open.OtherFinance + $open.OtherNet - $debt
    $open
}

function Get-OperatingPlan($config, $case, [int]$i) {
    $d = $config.Drivers
    $fadeIn = [decimal]($i + 1) / 10
    $core = 1 + ([decimal]$config.CoreDemand - 1) * $fadeIn
    $powerDemand = 1 + ([decimal]$config.PowerDemand - 1) * $fadeIn
    $erosion = [decimal]$case.ChannelErosion[$i]
    $price = [decimal]$d.HardwarePrice[$i]
    $servicePrice = [decimal]$d.ServicePrice[$i]
    $cost = [decimal]$d.HardwareCostIndex[$i]
    $labor = [decimal]$d.EmployeeCostIndex[$i]
    $tariff = [decimal]$d.Tariffs[$i]
    $utilization = [decimal]$d.Utilization[$i]
    $fixed = [decimal]$d.FixedOverheadShare

    # Volume times a constant-mix base-year realization. Services use fleet/use indices.
    $constructionPlant = [decimal]$d.ConstructionNew * [decimal]$case.Construction[$i] * $core
    $constructionService = [decimal]$d.ConstructionService * [decimal]$case.ConstructionService[$i] * $core
    $dealer = [decimal]$case.Dealer[$i]
    $construction = ($constructionPlant * $price * (1 - $erosion / 3)) +
        $constructionService * $servicePrice * (1 - $erosion) + $dealer
    $constructionCost = ($constructionPlant + $dealer / $price) * ([decimal]$d.ConstructionEquipmentCost * $cost + $tariff + $utilization) +
        $constructionService * ([decimal]$d.ConstructionServiceCost * $labor + $erosion / 3)
    $constructionOH = [decimal]$d.ConstructionOH * ($fixed * $labor + (1 - $fixed) * $construction / 30.15)
    $constructionCost -= $construction * [decimal]$config.CoreMarginDelta * $fadeIn

    $miningPlant = [decimal]$d.MiningNew * [decimal]$case.Mining[$i] * $core
    $miningService = [decimal]$d.ResourceService * [decimal]$case.MiningService[$i] * $core
    $rail = [decimal]$d.Rail * [decimal]$case.Rail[$i]
    $resource = $miningPlant * $price * (1 - $erosion / 3) + $miningService * $servicePrice * (1 - $erosion) + $rail * $price
    $resourceCost = $miningPlant * ([decimal]$d.MiningEquipmentCost * $cost + $tariff + $utilization) +
        $miningService * ([decimal]$d.ResourceServiceCost * $labor + $erosion / 3) +
        $rail * ([decimal]$d.RailCost * $cost + $utilization / 3)
    $resourceCost -= $resource * [decimal]$config.CoreMarginDelta * $fadeIn
    $resourceOH = [decimal]$d.ResourceOH * ($fixed * $labor + (1 - $fixed) * $resource / 17.50)

    $backup = [decimal]$d.Backup * [decimal]$case.Backup[$i] * (1 + ($powerDemand - 1) * 0.55)
    $prime = [decimal]$d.Prime * [decimal]$case.Prime[$i] * $powerDemand
    $service = [decimal]$d.PowerService * [decimal]$case.PowerService[$i] * (1 + ($powerDemand - 1) * 0.55)
    $oil = [decimal]$d.Oil * [decimal]$case.Oil[$i]
    $otherPower = [decimal]$d.OtherPower * [decimal]$case.OtherPower[$i]
    $pgSales = ($backup + $prime) * $price + $service * $servicePrice
    $power = $pgSales + ($oil + $otherPower) * $price
    $ramp = [decimal]$case.PowerRamp[$i]
    $powerCost = $backup * ([decimal]$d.BackupCost * $cost + $ramp + $tariff / 2) +
        $prime * ([decimal]$d.PrimeCost * $cost + $ramp + $tariff / 2) +
        $service * ([decimal]$d.PowerServiceCost * $labor + $ramp / 4) +
        $oil * ([decimal]$d.OilCost * $cost + $tariff / 2 + $utilization / 4) +
        $otherPower * ([decimal]$d.OtherPowerCost * $cost + $tariff / 2 + $utilization / 4)
    $powerCost -= $power * [decimal]$config.PowerMarginDelta * $fadeIn
    $powerOH = [decimal]$d.PowerOH * ($fixed * $labor + (1 - $fixed) * $power / 27.85)

    $industry = $construction + $resource + $power
    [ordered]@{
        Construction = $construction; Resource = $resource; PowerGen = $pgSales
        Oil = $oil * $price; OtherPower = $otherPower * $price
        ConstructionCost = $constructionCost; ResourceCost = $resourceCost; PowerCost = $powerCost
        ConstructionOverhead = $constructionOH; ResourceOverhead = $resourceOH; PowerOverhead = $powerOH
        Central = [decimal]$d.CorporateExpense[$i] + $industry * $erosion / 9
        CorporateRevenue = $industry * [decimal]$d.ResidualRevenue
        IndustrialDA = $industry * [decimal]$d.DepreciationRate[$i]
        IndustrialCapex = $industry * ([decimal]$case.Capex[$i] + [decimal]$config.CapexDelta)
    }
}

function Get-Terminal($case, $last, [decimal]$rate, [decimal]$leverage, $config) {
    [decimal]$g = $config.Growth
    if ($g -ge $rate) { throw 'Terminal growth must be below the discount rate.' }
    $return = if ($case.Name -eq 'Aftermarket Opening') { $rate } else { [decimal]$config.MoatReturn }
    if ($case.Name -ne 'Aftermarket Opening' -and $return -le $rate) { throw 'Moat return must exceed the discount rate.' }
    $sales = $last.Revenue * (1 + $g)
    $opIncome = $last.EBIT * (1 + $g)
    $interest = $last.Debt * $last.InterestRate
    $nopat = $opIncome * (1 - [decimal]$config.CashTax)
    $income = ($opIncome - $interest) * (1 - [decimal]$config.CashTax)
    $investment = $g / $return * $nopat
    $borrowing = $leverage * $investment
    $cash = $income - $investment + $borrowing
    $value = $cash / ($rate - $g)
    # Scale normal reinvestment ratios as a diagnostic. Marginal capital productivity
    # supplies the balancing amount required by the terminal return formula.
    $dAndA = $last.DA * (1 + $g)
    $capex = $last.Capex * (1 + $g)
    $wcInvestment = $last.WC * $g
    $otherInvestment = $last.RecurringOther * (1 + $g) +
        ($last.Loans - $last.PortfolioDebt) * $g
    $reinvestmentAdjustment = $investment - ($capex - $dAndA + $wcInvestment + $otherInvestment)
    $terminalEquity = $last.Equity + $income - $cash
    $terminalDebt = $last.Debt + $borrowing
    $terminalOperatingCapital = $last.Invested + $investment
    if ([math]::Abs([decimal]($terminalOperatingCapital - $terminalDebt - $terminalEquity)) -gt [decimal]0.00000001) {
        throw "Terminal balance sheet fails in $($case.Name)."
    }
    [pscustomobject]@{
        Revenue = $sales; EBIT = $opIncome; Interest = $interest; NetIncome = $income; NOPAT = $nopat
        R = $return; ReinvestShare = $g / $return; NetInvestment = $investment; Borrowing = $borrowing
        CashFlow = $cash; Value = $value; PV = $value / $last.DiscountFactor
        Capex = $capex; DA = $dAndA; WCInvestment = $wcInvestment; OtherInvestment = $otherInvestment
        MarginalAdjustment = $reinvestmentAdjustment
        Invested = $terminalOperatingCapital; Debt = $terminalDebt; Equity = $terminalEquity
    }
}

function Get-Outcome($config, [string]$id, [decimal]$rate, [string]$variant, $open) {
    $case = $config.Outcomes[$id]
    [decimal]$prob = $case.Probability
    if ($id -eq 'E') {
        # Conditional creditor impairment. Liquidation schedule in USD billions.
        $windDown = $config.Restructuring
        $recoveryYear = $windDown.RecoveryPeriod
        $claims = [decimal]$windDown.Debt + [decimal]$windDown.OtherLiabilities
        $realizedAssets = [decimal]$windDown.Cash * [decimal]$windDown.CashRecovery +
            [decimal]$windDown.TradeReceivables * [decimal]$windDown.TradeRecovery +
            [decimal]$windDown.FinancedReceivables * [decimal]$windDown.FinanceRecovery +
            [decimal]$windDown.Inventory * [decimal]$windDown.InventoryRecovery +
            [decimal]$windDown.Property * [decimal]$windDown.PropertyRecovery +
            [decimal]$windDown.OtherAssets * [decimal]$windDown.OtherRecovery
        $priorityAndCosts = [decimal]$windDown.Admin
        $unfloored = ($realizedAssets - $claims - $priorityAndCosts) /
            (Get-Compounded (1 + $rate) $recoveryYear) / [decimal]$config.Shares
        return [pscustomobject]@{
            ID = $id; Name = $case.Name; Probability = $prob; Value = [math]::Max([decimal]0,$unfloored)
            Unfloored = $unfloored; RealizedAssets = $realizedAssets; Claims = $claims
            RestructuringCosts = $priorityAndCosts; RecoveryYear = $recoveryYear
        }
    }
    $d = $config.Drivers
    $b = $config.Balance
    $previousPlan = $config.Stub
    $prev = $open
    $freeze = $null
    [decimal]$factor = 1
    [decimal]$cumulativePV = 0
    [decimal]$leverage = $open.L
    if ($variant -eq 'NoBorrow') { $leverage = 0 }

    $schedule = for ($i = 0; $i -lt 10; $i++) {
        $year = 2027 + $i
        $yearDays = if ([datetime]::IsLeapYear($year)) { 366 } else { 365 }
        $priorYearDays = if ([datetime]::IsLeapYear($year - 1)) { 366 } else { 365 }
        if ($i -eq 0) { $priorYearDays = $b.QuarterDays }
        $priorWeight = [decimal]$b.YearStubDays / $priorYearDays
        $currentWeight = 1 - [decimal]$b.YearStubDays / $yearDays
        $calendar = Get-OperatingPlan $config $case $i
        $p = [ordered]@{}
        foreach ($field in $calendar.Keys) {
            $p[$field] = [decimal]$previousPlan[$field] * $priorWeight + [decimal]$calendar[$field] * $currentWeight
        }

        $priorCalendarLoans = if ($i -eq 0) { $open.Loans } else { [decimal]$case.Loans[$i - 1] }
        $loans = $priorCalendarLoans + ([decimal]$case.Loans[$i] - $priorCalendarLoans) * $currentWeight
        $funding = $loans * $open.FundedFraction
        $averageLoans = ($loans + $prev.Loans) / 2
        $financePPE = [decimal]$b.FinancePPE / [decimal]$b.EarningLoans * $loans
        $averageLeasedAssets = ($financePPE + $prev.FinancePPE) / 2
        $financeRevenue = $averageLoans * ([decimal]$d.LoanYield + [decimal]$d.InsuranceRate) +
            $averageLeasedAssets * [decimal]$d.LeaseRevenueRate
        $financeDep = $prev.FinancePPE * [decimal]$d.FinanceDepRate
        $financeCapex = $financePPE - $prev.FinancePPE + $financeDep
        if ($financeCapex -lt 0) { throw "Finance asset investment is negative at $id $year." }
        $financeFundingCost = $prev.PortfolioDebt * [decimal]$d.FundingRates[$i]
        $creditRate = [decimal]$case.Credit[$i] + [decimal]$config.FinanceCreditDelta
        $credit = $averageLoans * $creditRate
        $financeOH = $averageLoans * [decimal]$d.FinanceOverhead
        $financeOperating = $financeRevenue - $financeFundingCost - $financeDep - $credit - $financeOH

        $power = $p.PowerGen + $p.Oil + $p.OtherPower
        $industry = $p.Construction + $p.Resource + $power
        $revenue = $industry + $p.CorporateRevenue + $financeRevenue
        $industryCost = $p.ConstructionCost + $p.ResourceCost + $p.PowerCost
        $industryOH = $p.ConstructionOverhead + $p.ResourceOverhead + $p.PowerOverhead + $p.Central
        $sbc = $revenue * [decimal]$d.StockCompRate
        $eConstruction = $p.Construction - $p.ConstructionCost - $p.ConstructionOverhead
        $eResource = $p.Resource - $p.ResourceCost - $p.ResourceOverhead
        $ePower = $power - $p.PowerCost - $p.PowerOverhead
        $operatingIncome = $eConstruction + $eResource + $ePower + $financeOperating + $p.CorporateRevenue - $p.Central - $sbc

        $ar = $industry * [decimal]$d.CollectionDays[$i] / 365
        $inventory = $industryCost * ([decimal]$d.InventoryDays[$i] + [decimal]$config.InventoryDaysDelta) / 365
        $prepaid = $industry * [decimal]$d.PrepaidRate
        $payable = $industryCost * [decimal]$d.SupplierDays / 365
        $accrual = $industry * [decimal]$d.AccrualRate
        $advance = $power * [decimal]$case.Advances[$i] + $industry * [decimal]0.014
        $working = $ar + $inventory + $prepaid - $payable - $accrual - $advance

        $capex = $p.IndustrialCapex + $financeCapex
        $dep = $p.IndustrialDA + $financeDep
        if ($variant -eq 'Held' -and $i -eq 5) {
            $freeze = @{ Margin = $operatingIncome / $revenue; Capex = $capex / $revenue; DA = $dep / $revenue; WC = $working / $revenue }
        }
        if ($variant -eq 'Held' -and $i -gt 5) {
            $operatingIncome = $revenue * $freeze.Margin
            $capex = $revenue * $freeze.Capex
            $dep = $revenue * $freeze.DA
            $inventory += $revenue * $freeze.WC - $working
            $working = $revenue * $freeze.WC
        }

        $industryPPE = $prev.IndustryPPE + ($capex - $financeCapex) - ($dep - $financeDep)
        $workingInvestment = $working - $prev.WC
        $recurringOther = $industry * [decimal]$config.OtherRate
        $taxAssetRealization = [decimal]$b.DiscreteTaxRealizations[$i]
        $otherNet = $prev.OtherNet + $recurringOther - $taxAssetRealization
        $operatingPortfolioInvestment = ($loans - $funding) - ($prev.Loans - $prev.PortfolioDebt)
        $other = $recurringOther - $taxAssetRealization + $operatingPortfolioInvestment
        $investment = $capex - $dep + $workingInvestment + $other
        $borrowing = $leverage * $investment
        $closingDebt = $prev.Debt + $borrowing
        $interestRate = [decimal]$config.IndustrialInterest + [decimal]0.0015 * [math]::Min($i, 3) / 3
        $interest = $prev.Debt * $interestRate
        $taxRate = if ($i -eq 0) { ([decimal]$config.CashTax + [decimal]0.230) / 2 } else { [decimal]$config.CashTax }
        $tax = ($operatingIncome - $interest) * $taxRate
        $income = $operatingIncome - $interest - $tax
        $cash = $income - $investment + $borrowing
        $equity = $prev.Equity + $income - $cash
        $assets = $open.Reserve + $ar + $inventory + $prepaid + $industryPPE + $financePPE +
            $loans + $open.OtherFinance + $otherNet
        $liabilities = $payable + $accrual + $advance + $funding + $closingDebt
        $balanceError = $assets - $liabilities - $equity
        if ([math]::Abs([decimal]$balanceError) -gt [decimal]0.00000001) {
            throw "Balance sheet fails at $id ${year}: $balanceError"
        }
        $factor *= (1 + $rate)
        $pv = $cash / $factor
        $cumulativePV += $pv
        $row = [pscustomobject]@{
            ID = $id; Period = $i + 1; Year = $year; Construction = $p.Construction; Resource = $p.Resource
            PowerGen = $p.PowerGen; Oil = $p.Oil; OtherPower = $p.OtherPower; Finance = $financeRevenue
            CorporateRevenue = $p.CorporateRevenue; Revenue = $revenue
            ConstructionCost = $p.ConstructionCost; ResourceCost = $p.ResourceCost; PowerCost = $p.PowerCost
            SegmentAndCentralOH = $industryOH; FinanceFundingCost = $financeFundingCost
            FinanceCredit = $credit; FinanceOH = $financeOH; FinanceDA = $financeDep
            ConstructionProfit = $eConstruction; ResourceProfit = $eResource; PowerProfit = $ePower
            FinanceProfit = $financeOperating; SBC = $sbc; Central = $p.Central
            EBIT = $operatingIncome; Margin = $operatingIncome / $revenue
            Interest = $interest; Tax = $tax; NetIncome = $income
            DA = $dep; Capex = $capex; IndustryCapex = $capex - $financeCapex; FinanceCapex = $financeCapex
            WCInvestment = $workingInvestment; Other = $other; RecurringOther = $recurringOther
            TaxAssetRelease = $taxAssetRealization; LoanCapitalChange = $operatingPortfolioInvestment
            NetInvestment = $investment; Borrowing = $borrowing; OwnerCash = $cash; PV = $pv
            DiscountFactor = $factor; InterestRate = $interestRate
            CashReserve = $open.Reserve; AR = $ar; Inventory = $inventory; Prepaids = $prepaid
            Payables = $payable; Accruals = $accrual; Advances = $advance; WC = $working
            IndustryPPE = $industryPPE; FinancePPE = $financePPE; Loans = $loans
            PortfolioDebt = $funding; OtherFinance = $open.OtherFinance; OtherNet = $otherNet
            Assets = $assets; Liabilities = $liabilities; Debt = $closingDebt; Equity = $equity
            Invested = $assets - ($liabilities - $closingDebt); BalanceError = $balanceError
        }
        $previousPlan = $calendar
        $prev = $row
        $row
    }
    $last = $schedule[-1]
    $terminal = Get-Terminal $case $last $rate $leverage $config
    $unfloored = ($cumulativePV + $terminal.PV + $open.Excess) / [decimal]$config.Shares
    [pscustomobject]@{
        ID = $id; Name = $case.Name; Probability = $prob; Value = [math]::Max([decimal]0,$unfloored)
        Unfloored = $unfloored; PVPeriods = $cumulativePV; PVTerminal = $terminal.PV; Excess = $open.Excess
        Size5 = [decimal]$case.Size5; Size10 = [decimal]$case.Size10; Schedule = $schedule; Terminal = $terminal
    }
}

function Invoke-Valuation($settings, [decimal]$rate, [string]$variant = 'Base') {
    $open = Get-Opening $settings
    foreach ($id in $ids) { Get-Outcome $settings $id $rate $variant $open }
}

if (([decimal]121 / (Get-Compounded ([decimal]1.10) 2)) -ne 100) { throw 'Known present-value test failed.' }
[decimal]$probabilityTotal = 0
foreach ($id in $ids) { $probabilityTotal += [decimal]$inputs.Outcomes[$id].Probability }
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities must sum to one.' }
Write-Output 'Known check passed: two-year PV of 121 at 10% equals 100. All forecasts check balance-sheet equality.'

$base = Invoke-Valuation $inputs $baseRate
$opening = Get-Opening $inputs
if ($Mode -in @('Base','All')) {
    'r={0:P4}; L={1:P6}; excess={2:N6}; September invested={3:N6}; quarter revenue={4:N3}; pre-date ordinary owner cash={5:N6}' -f $baseRate,$opening.L,$opening.Excess,$opening.SepInvested,$opening.QuarterRevenue,$opening.PreDateOwnerCash
    $base | Select-Object ID,Name,Probability,Value,Unfloored,PVPeriods,PVTerminal,Excess | Format-Table -AutoSize
    foreach ($result in $base) {
        if ($result.ID -eq 'E') { continue }
        $p = $result.Schedule
        'Outcome {0} | 2031 {1:N2} vs {2}; 2036 {3:N2} vs {4}; P10 growth {5:P2}' -f $result.ID,$p[4].Revenue,$result.Size5,$p[9].Revenue,$result.Size10,($p[9].Revenue / $p[8].Revenue - 1)
        $p | Select-Object Period,Revenue,EBIT,Margin,NetIncome,DA,Capex,WCInvestment,Other,Borrowing,OwnerCash,PV | Format-Table -AutoSize
        $result.Terminal | Format-List
    }
    'Probability-weighted value/share: {0:N6}' -f (Get-WeightedValue $base)
}
if ($Mode -in @('Sensitivity','All')) {
    $minus = Invoke-Valuation $inputs ($baseRate - [decimal]0.01)
    $plus = Invoke-Valuation $inputs ($baseRate + [decimal]0.01)
    $noBorrow = Invoke-Valuation $inputs $baseRate 'NoBorrow'
    $held = Invoke-Valuation $inputs $baseRate 'Held'
    $sens = for ($i = 0; $i -lt $ids.Count; $i++) {
        [pscustomobject]@{ ID = $ids[$i]; Minus100 = $minus[$i].Value; Plus100 = $plus[$i].Value; NoBorrow = $noBorrow[$i].Value; RatiosHeld = $held[$i].Value }
    }
    $sens | Format-Table -AutoSize
    'Weighted sensitivity: {0:N2} / {1:N2} / {2:N2} / {3:N2}' -f (Get-WeightedValue $minus),(Get-WeightedValue $plus),(Get-WeightedValue $noBorrow),(Get-WeightedValue $held)
}
if ($Mode -in @('Evidence','All')) {
    $rank = foreach ($assumption in $inputs.Ranges.Keys) {
        $lo = $inputs.Clone()
        $hi = $inputs.Clone()
        $lo[$assumption] = $inputs.Ranges[$assumption][0]
        $hi[$assumption] = $inputs.Ranges[$assumption][1]
        $lowValue = Get-WeightedValue (Invoke-Valuation $lo $baseRate)
        $highValue = Get-WeightedValue (Invoke-Valuation $hi $baseRate)
        [pscustomobject]@{
            Assumption = $assumption; Current = $inputs[$assumption]; Low = $lo[$assumption]; High = $hi[$assumption]
            ValueAtLow = $lowValue; ValueAtHigh = $highValue; Span = [math]::Abs([decimal]($highValue - $lowValue))
        }
    }
    $rank | Sort-Object Span -Descending | Format-Table -AutoSize
}
if ($Export) {
    $scheduleRows = foreach ($result in $base) {
        if ($result.ID -ne 'E') { $result.Schedule }
    }
    $scheduleRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $base | Select-Object ID,Name,Probability,Value,Unfloored,PVPeriods,PVTerminal,Excess | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $terminalRows = foreach ($result in $base) {
        if ($result.ID -ne 'E') { $result.Terminal | Select-Object @{Name='ID';Expression={$result.ID}},* }
    }
    $terminalRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
    $opening | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.json') -Encoding UTF8
    if ($sens) { $sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation }
    if ($rank) { $rank | Sort-Object Span -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv') -NoTypeInformation }
}
