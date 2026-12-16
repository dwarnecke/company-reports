[CmdletBinding()]
param([switch]$Export)
$ErrorActionPreference = 'Stop'
$spec = Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot '02-model-inputs.psd1')

# Filed inputs in USD billions and the existing research assumptions being tested.
$filed = @{
    Stock = 0.457594174; OctoberDelivery = 0.0004; Dilution = 0.0018
    ConsolidatedEquity = 21.482; ShortDebtIndustrial = 0.036; LongDebtIndustrial = 10.614
    CashIndustrial = 7.102; LiquidIndustrial = 1.572; CustomsCurrent = 0.195; CustomsLong = 1.000
    IndustrialCurrentAR = 5.001; IndustrialLongAR = 2.612; IndustrialCurrentPrepaids = 2.866
    Inventory = 22.214; TradePayables = 10.489; AccruedExpense = 5.322; CompensationPayable = 2.598
    OtherCurrentLiabilities = 2.315; Advances = 5.326; IndustrialPPE = 11.728; FinancePPE = 4.237
    ContractLiabilities = 8.706; ConsolidatedCurrentAdvances = 5.329
    FinanceEquity = 5.431; CurrentFinanceReceivables = 19.679; LongFinanceReceivables = 16.338
    FinanceCP = 4.855; FinanceCurrentTerm = 8.144; FinanceLongTerm = 21.552
    FabickPaid = 1.240; FabickHoldback = 0.165; NovemberDistributionEstimate = 0.747
    FY2025Sales = 67.589; FY2025Ebit = 11.151; FY2025Net = 8.884
    YTDSalesNow = 58.640; YTDEbitNow = 11.594; YTDNetNow = 9.429
    YTDSalesPrior = 48.456; YTDEbitPrior = 8.491; YTDNetPrior = 6.482
    Q4AdjustedMargin = 0.160; RestructuringGuidance = 0.300; RestructuringYTD = 0.284
    ContributionGuidance = 0.360; ContributionsYTD = 0.332; ServiceCostYTD = 0.078
    PriorPensionContributionProjection = 0.114
    FutureOPEBCash = @(0.225,0.220,0.215,0.210,0.202,0.202,0.202,0.202,0.202,0.202)
}
$longAdvanceToCurrent = @{
    A = @(0.56,0.52,0.43,0.38,0.36,0.36,0.38,0.40,0.40,0.40)
    B = @(0.62,0.64,0.60,0.57,0.52,0.48,0.45,0.43,0.42,0.41)
    C = @(0.50,0.36,0.20,0.18,0.22,0.26,0.32,0.36,0.39,0.40)
    D = @(0.55,0.49,0.40,0.35,0.34,0.35,0.37,0.39,0.39,0.40)
}
$refutedProbabilities = @{ A=0.40; B=0.25; C=0.25; D=0.09; E=0.01 }
$D = $spec.Drivers
$B = $spec.Balance
[decimal]$r = [decimal]$spec.Treasury + [decimal]$spec.EquityPremium
[decimal]$g = $spec.Growth
[datetime]$asOf = '2026-12-15'
[datetime]$quarterEnd = '2026-09-30'
[decimal]$shares = [decimal]$filed.Stock - [decimal]$filed.OctoberDelivery + [decimal]$filed.Dilution
[decimal]$openingDebt = [decimal]$filed.ShortDebtIndustrial + [decimal]$filed.LongDebtIndustrial
[decimal]$publishedLoans = [decimal]$filed.CurrentFinanceReceivables + [decimal]$filed.LongFinanceReceivables
[decimal]$publishedLoanFunding = [decimal]$filed.FinanceCP + [decimal]$filed.FinanceCurrentTerm + [decimal]$filed.FinanceLongTerm
$fundRatio = $publishedLoanFunding / $publishedLoans
$minimum = [decimal]$spec.CashFloor
$customs = [decimal]$filed.CustomsCurrent + [decimal]$filed.CustomsLong
$reportedOperatingCapital = [decimal]$filed.ConsolidatedEquity + $openingDebt + $minimum -
    [decimal]$filed.CashIndustrial - [decimal]$filed.LiquidIndustrial - $customs
$l = $openingDebt / $reportedOperatingCapital

function Sum-Decimal($items) {
    [decimal]$amount = 0
    foreach ($item in $items) { $amount += [decimal]$item }
    $amount
}

function New-Product([decimal]$units, [decimal]$price, [decimal]$cost) {
    [pscustomobject]@{ Sales = $units * $price; Cost = $units * $cost }
}

function Get-IndustrialCalendar($scenario, [int]$index) {
    $progress = [decimal]($index + 1) / 10
    [decimal]$price = $D.HardwarePrice[$index]
    [decimal]$servicePrice = $D.ServicePrice[$index]
    [decimal]$hardwareCost = $D.HardwareCostIndex[$index]
    [decimal]$labor = $D.EmployeeCostIndex[$index]
    [decimal]$tariff = $D.Tariffs[$index]
    [decimal]$util = $D.Utilization[$index]
    [decimal]$erosion = $scenario.ChannelErosion[$index]
    [decimal]$ramp = $scenario.PowerRamp[$index]
    $core = 1 + $progress * ([decimal]$spec.CoreDemand - 1)
    $primeFactor = 1 + $progress * ([decimal]$spec.PowerDemand - 1)
    $otherPowerFactor = 1 + ($primeFactor - 1) * [decimal]0.55
    $equipmentQuote = $price * (1 - $erosion / 3)
    $coreServiceQuote = $servicePrice * (1 - $erosion)
    $machines = New-Product ($core * [decimal]$scenario.Construction[$index] * [decimal]$D.ConstructionNew) $equipmentQuote ($tariff + $util + $hardwareCost * [decimal]$D.ConstructionEquipmentCost)
    $parts = New-Product ($core * [decimal]$scenario.ConstructionService[$index] * [decimal]$D.ConstructionService) $coreServiceQuote ($erosion / 3 + $labor * [decimal]$D.ConstructionServiceCost)
    $stock = New-Product ([decimal]$scenario.Dealer[$index] / $price) $price ($tariff + $util + $hardwareCost * [decimal]$D.ConstructionEquipmentCost)
    $mining = New-Product ($core * [decimal]$scenario.Mining[$index] * [decimal]$D.MiningNew) $equipmentQuote ($tariff + $util + $hardwareCost * [decimal]$D.MiningEquipmentCost)
    $rebuild = New-Product ($core * [decimal]$scenario.MiningService[$index] * [decimal]$D.ResourceService) $coreServiceQuote ($erosion / 3 + $labor * [decimal]$D.ResourceServiceCost)
    $rail = New-Product ([decimal]$scenario.Rail[$index] * [decimal]$D.Rail) $price ($util / 3 + $hardwareCost * [decimal]$D.RailCost)
    $backup = New-Product ([decimal]$scenario.Backup[$index] * [decimal]$D.Backup * $otherPowerFactor) $price ($ramp + $tariff / 2 + $hardwareCost * [decimal]$D.BackupCost)
    $prime = New-Product ([decimal]$scenario.Prime[$index] * [decimal]$D.Prime * $primeFactor) $price ($ramp + $tariff / 2 + $hardwareCost * [decimal]$D.PrimeCost)
    $overhaul = New-Product ([decimal]$scenario.PowerService[$index] * [decimal]$D.PowerService * $otherPowerFactor) $servicePrice ($ramp / 4 + $labor * [decimal]$D.PowerServiceCost)
    $oil = New-Product ([decimal]$scenario.Oil[$index] * [decimal]$D.Oil) $price ($tariff / 2 + $util / 4 + $hardwareCost * [decimal]$D.OilCost)
    $other = New-Product ([decimal]$scenario.OtherPower[$index] * [decimal]$D.OtherPower) $price ($tariff / 2 + $util / 4 + $hardwareCost * [decimal]$D.OtherPowerCost)
    $ci = $machines.Sales + $parts.Sales + $stock.Sales
    $ri = $mining.Sales + $rebuild.Sales + $rail.Sales
    $gen = $backup.Sales + $prime.Sales + $overhaul.Sales
    $power = $gen + $oil.Sales + $other.Sales
    $sales = $ci + $ri + $power
    $fixed = [decimal]$D.FixedOverheadShare

    @{
        CI=$ci; RI=$ri; Gen=$gen; Oil=$oil.Sales; Industrial=$other.Sales
        COGSCI=$machines.Cost + $parts.Cost + $stock.Cost - $ci * [decimal]$spec.CoreMarginDelta * $progress
        COGSRI=$mining.Cost + $rebuild.Cost + $rail.Cost - $ri * [decimal]$spec.CoreMarginDelta * $progress
        COGSPower=$backup.Cost + $prime.Cost + $overhaul.Cost + $oil.Cost + $other.Cost - $power * [decimal]$spec.PowerMarginDelta * $progress
        OHCI=[decimal]$D.ConstructionOH * ($fixed * $labor + (1 - $fixed) * $ci / [decimal]30.15)
        OHRI=[decimal]$D.ResourceOH * ($fixed * $labor + (1 - $fixed) * $ri / [decimal]17.50)
        OHPower=[decimal]$D.PowerOH * ($fixed * $labor + (1 - $fixed) * $power / [decimal]27.85)
        Central=[decimal]$D.CorporateExpense[$index] + $sales * $erosion / 9
        Elimination=$sales * [decimal]$D.ResidualRevenue
        DA=$sales * [decimal]$D.DepreciationRate[$index]
        Capex=$sales * ([decimal]$scenario.Capex[$index] + [decimal]$spec.CapexDelta)
    }
}

function Measure-Industrial($flows) {
    $power = $flows.Gen + $flows.Oil + $flows.Industrial
    $sales = $flows.CI + $flows.RI + $power
    $cogs = $flows.COGSCI + $flows.COGSRI + $flows.COGSPower
    $overhead = $flows.OHCI + $flows.OHRI + $flows.OHPower + $flows.Central
    @{ Power=$power; Sales=$sales; Cost=$cogs; EBIT=($sales + $flows.Elimination - $cogs - $overhead) }
}

function New-Stub([int]$stage) {
    $s = $spec.Stub
    $flows = @{
        CI=[decimal]$s.Construction; RI=[decimal]$s.Resource; Gen=[decimal]$s.PowerGen
        Oil=[decimal]$s.Oil; Industrial=[decimal]$s.OtherPower; Elimination=[decimal]$s.CorporateRevenue
        COGSCI=[decimal]$s.ConstructionCost; COGSRI=[decimal]$s.ResourceCost; COGSPower=[decimal]$s.PowerCost
        OHCI=[decimal]$s.ConstructionOverhead; OHRI=[decimal]$s.ResourceOverhead; OHPower=[decimal]$s.PowerOverhead
        Central=[decimal]$s.Central; DA=[decimal]$s.IndustrialDA; Capex=[decimal]$s.IndustrialCapex
    }
    $industrial = Measure-Industrial $flows
    $revenue = $industrial.Sales + [decimal]$s.Finance + $flows.Elimination
    $reportedNormalEBIT = $industrial.EBIT + [decimal]$s.FinanceEBIT - [decimal]$s.SBC
    if ($stage -ge 1) {
        $normalRestructuring = [decimal]$filed.RestructuringGuidance - [decimal]$filed.RestructuringYTD
        $increase = $revenue * [decimal]$filed.Q4AdjustedMargin - $normalRestructuring - $reportedNormalEBIT
        $flows.COGSCI -= $increase / 2
        $flows.COGSRI -= $increase / 4
        $flows.COGSPower -= $increase / 4
    }
    $industrial = Measure-Industrial $flows
    $ebit = $industrial.EBIT + [decimal]$s.FinanceEBIT - [decimal]$s.SBC
    $pretax = $ebit - $openingDebt * [decimal]$spec.IndustrialInterest / 4
    $income = $pretax * (1 - [decimal]$s.Tax)
    $reinvestment = $flows.Capex + [decimal]$s.FinanceCapex - $flows.DA - [decimal]$s.FinanceDA +
        [decimal]$s.WorkingCapital + [decimal]$s.OperatingPortfolioInvestment + [decimal]$s.Other
    $pension = [decimal]0
    if ($stage -ge 3) {
        $pension = ([decimal]$filed.ContributionGuidance - [decimal]$filed.ContributionsYTD - [decimal]$filed.ServiceCostYTD / 3) * (1 - [decimal]$s.Tax)
    }
    @{ Flows=$flows; Sales=$revenue; EBIT=$ebit; AfterTax=$income; Pension=$pension; OwnerCash=($income - $reinvestment - $pension) }
}

function Get-OpeningBalances($stub, [int]$stage) {
    $elapsed = [decimal]($asOf - $quarterEnd).Days / ([datetime]'2026-12-31' - $quarterEnd).Days
    $cashFromStub = $stub.OwnerCash * $elapsed
    $excess = [decimal]$filed.CashIndustrial + [decimal]$filed.LiquidIndustrial - $minimum - [decimal]$B.TrappedReserve +
        $cashFromStub - [decimal]$filed.NovemberDistributionEstimate - [decimal]$filed.FabickPaid -
        [decimal]$filed.FabickHoldback + [decimal]$B.ClaimsPV - [decimal]$spec.AdditionalCashUse
    $wcAtFiling = [decimal]$filed.IndustrialCurrentAR + [decimal]$filed.IndustrialLongAR - $customs +
        [decimal]$filed.IndustrialCurrentPrepaids - [decimal]$filed.LiquidIndustrial + [decimal]$filed.Inventory -
        [decimal]$filed.TradePayables - [decimal]$filed.AccruedExpense - [decimal]$filed.CompensationPayable -
        [decimal]$filed.OtherCurrentLiabilities - [decimal]$filed.Advances
    $otherAtFiling = $reportedOperatingCapital - $minimum - $wcAtFiling - [decimal]$filed.IndustrialPPE -
        [decimal]$filed.FinancePPE - ($publishedLoans - $publishedLoanFunding)
    $wc = $wcAtFiling + [decimal]$spec.Stub.WorkingCapital * $elapsed
    $loans = $publishedLoans + [decimal]$spec.Stub.OperatingPortfolioInvestment * $elapsed / (1 - $fundRatio)
    $industrialPPE = [decimal]$filed.IndustrialPPE + ($stub.Flows.Capex - $stub.Flows.DA) * $elapsed
    $leasePPE = [decimal]$filed.FinancePPE + ([decimal]$spec.Stub.FinanceCapex - [decimal]$spec.Stub.FinanceDA) * $elapsed
    $other = $otherAtFiling + [decimal]$filed.FabickPaid + [decimal]$filed.FabickHoldback +
        ([decimal]$spec.Stub.Other + $stub.Pension) * $elapsed
    if ($stage -ge 4) {
        $noncurrentAdvance = [decimal]$filed.ContractLiabilities - [decimal]$filed.ConsolidatedCurrentAdvances
        $wc -= $noncurrentAdvance
        $other += $noncurrentAdvance
    }
    $equity = $minimum + $wc + $industrialPPE + $leasePPE + $loans * (1 - $fundRatio) + $other - $openingDebt
    @{ WC=$wc; Loans=$loans; LeasePPE=$leasePPE; PPE=$industrialPPE; OtherNet=$other; Debt=$openingDebt; Equity=$equity; Excess=$excess }
}

function Test-Equivalent([decimal]$left, [decimal]$right, [string]$check) {
    if ([math]::Abs($left - $right) -gt [decimal]0.000000001) {
        throw "$check failed ($left versus $right)"
    }
}

function Invoke-Reconstruction([int]$stage, [decimal]$discountRate, [string]$test = 'Base') {
    $stub = New-Stub $stage
    $opening = Get-OpeningBalances $stub $stage
    $borrowShare = if ($test -eq 'NoBorrow') { [decimal]0 } else { $l }
    foreach ($id in @('A','B','C','D','E')) {
        $case = $spec.Outcomes[$id]
        if ($id -eq 'E') {
            $e = $spec.Restructuring
            $receipts = Sum-Decimal @(
                ([decimal]$e.Cash * [decimal]$e.CashRecovery), ([decimal]$e.TradeReceivables * [decimal]$e.TradeRecovery),
                ([decimal]$e.FinancedReceivables * [decimal]$e.FinanceRecovery), ([decimal]$e.Inventory * [decimal]$e.InventoryRecovery),
                ([decimal]$e.Property * [decimal]$e.PropertyRecovery), ([decimal]$e.OtherAssets * [decimal]$e.OtherRecovery))
            $claims = Sum-Decimal @($e.Debt,$e.OtherLiabilities,$e.Admin)
            [decimal]$discount = 1
            1..$e.RecoveryPeriod | ForEach-Object { $discount *= (1 + $discountRate) }
            $unfloored = ($receipts - $claims) / ($shares * $discount)
            [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=[decimal]$case.Probability; Raw=$unfloored; Value=[math]::Max([decimal]0,$unfloored) }
            continue
        }
        $before = $opening
        $priorCalendar = $stub.Flows
        $leaseRatio = [decimal]$filed.FinancePPE / $publishedLoans
        [decimal]$df = 1
        $freeze = $null
        $annual = for ($i = 0; $i -lt 10; $i++) {
            $period = $i + 1
            $end = $asOf.AddYears($period)
            $jan = Get-Date -Year $end.Year -Month 1 -Day 1 -Hour 0 -Minute 0 -Second 0 -Millisecond 0
            $priorEnd = $end.AddYears(-1)
            $leftDays = ($jan - $priorEnd).Days - 1
            $listDays = ($jan.AddYears(1) - $jan).Days
            $priorDays = if ($i -eq 0) { ([datetime]'2026-12-31' - $quarterEnd).Days } else { ($jan - $jan.AddYears(-1)).Days }
            $left = [decimal]$leftDays / $priorDays
            $right = [decimal]($listDays - $leftDays) / $listDays
            $calendar = Get-IndustrialCalendar $case $i
            $combined = @{}
            foreach ($column in $calendar.Keys) { $combined[$column] = $priorCalendar[$column] * $left + $calendar[$column] * $right }
            $industrial = Measure-Industrial $combined

            $startLoans = if ($i -eq 0) { $opening.Loans } else { [decimal]$case.Loans[$i-1] }
            $loanFlowFraction = [decimal]1
            $janLoans = $before.Loans
            $janLeased = $before.LeasePPE
            if ($i -eq 0 -and $stage -ge 2) {
                $startLoans += [decimal]$spec.Stub.OperatingPortfolioInvestment * $left / (1 - $fundRatio)
                $janLoans = $startLoans
                $janLeased += ([decimal]$spec.Stub.FinanceCapex - [decimal]$spec.Stub.FinanceDA) * $left
                $loanFlowFraction = $right
            }
            $loans = $startLoans * (1 - $right) + [decimal]$case.Loans[$i] * $right
            $leased = $loans * $leaseRatio
            $avgLoans = ($janLoans + $loans) / 2
            $financeSales = ($avgLoans * ([decimal]$D.LoanYield + [decimal]$D.InsuranceRate) +
                ($janLeased + $leased) / 2 * [decimal]$D.LeaseRevenueRate) * $loanFlowFraction
            $leaseDA = $janLeased * [decimal]$D.FinanceDepRate * $loanFlowFraction
            $financeEBIT = $financeSales - $leaseDA - ($janLoans * $fundRatio * [decimal]$D.FundingRates[$i] +
                $avgLoans * ([decimal]$case.Credit[$i] + [decimal]$spec.FinanceCreditDelta + [decimal]$D.FinanceOverhead)) * $loanFlowFraction
            $sales = $industrial.Sales + $combined.Elimination + $financeSales
            $sbc = $sales * [decimal]$D.StockCompRate
            if ($i -eq 0 -and $stage -ge 2) {
                $actualStubSales = [decimal]$spec.Stub.Finance * $left
                $financeSales += $actualStubSales
                $financeEBIT += [decimal]$spec.Stub.FinanceEBIT * $left
                $leaseDA += [decimal]$spec.Stub.FinanceDA * $left
                $sales += $actualStubSales
                $sbc = [decimal]$spec.Stub.SBC * $left + ($sales - $stub.Sales * $left) * [decimal]$D.StockCompRate
            }
            $ebit = $industrial.EBIT + $financeEBIT - $sbc
            $assetsWC = $industrial.Sales * ([decimal]$D.CollectionDays[$i] / 365 + [decimal]$D.PrepaidRate) +
                $industrial.Cost * ([decimal]$D.InventoryDays[$i] + [decimal]$spec.InventoryDaysDelta) / 365
            $shortAdvance = $industrial.Sales * [decimal]0.014 + $industrial.Power * [decimal]$case.Advances[$i]
            $longAdvance = if ($stage -ge 4) { $shortAdvance * [decimal]$longAdvanceToCurrent[$id][$i] } else { [decimal]0 }
            $liabWC = $industrial.Cost * [decimal]$D.SupplierDays / 365 +
                $industrial.Sales * [decimal]$D.AccrualRate + $shortAdvance + $longAdvance
            $working = $assetsWC - $liabWC
            $capex = $combined.Capex + $leased - $before.LeasePPE + $leaseDA
            $da = $combined.DA + $leaseDA
            if ($test -eq 'Held') {
                if ($i -eq 5) { $freeze = @(($ebit / $sales),($capex / $sales),($da / $sales),($working / $sales)) }
                if ($i -gt 5) {
                    $ebit = $freeze[0] * $sales
                    $capex = $freeze[1] * $sales
                    $da = $freeze[2] * $sales
                    $working = $freeze[3] * $sales
                }
            }
            $interestRate = [decimal]$spec.IndustrialInterest + [decimal]0.0005 * [math]::Min($i,3)
            $interest = $before.Debt * $interestRate
            $pretax = $ebit - $interest
            [decimal]$taxRate = $spec.CashTax
            $tax = $pretax * $taxRate
            if ($i -eq 0) {
                if ($stage -ge 2) {
                    $stubPretax = $stub.EBIT * $left - $interest * [decimal]$leftDays / $listDays
                    $tax = ($pretax - $stubPretax) * $taxRate + $stubPretax * [decimal]$spec.Stub.Tax
                } else {
                    $tax = $pretax * (($taxRate + [decimal]$spec.Stub.Tax) / 2)
                }
            }
            $income = $pretax - $tax
            $wcChange = $working - $before.WC
            $operatingOther = $industrial.Sales * [decimal]$spec.OtherRate
            if ($i -eq 0 -and $stage -ge 2) {
                $cal = Measure-Industrial $calendar
                $operatingOther = $cal.Sales * [decimal]$spec.OtherRate * $right + [decimal]$spec.Stub.Other * $left
            }
            [decimal]$pension = 0
            if ($stage -ge 3) {
                $pension = ([decimal]$filed.PriorPensionContributionProjection + [decimal]$filed.FutureOPEBCash[$i] -
                    [decimal]$filed.ServiceCostYTD * 4 / 3) * (1 - $taxRate)
                if ($i -eq 0) { $pension = $pension * $right + $stub.Pension * $left }
            }
            $otherNetChange = $operatingOther + $pension - [decimal]$B.DiscreteTaxRealizations[$i]
            $loanCapitalChange = ($loans - $before.Loans) * (1 - $fundRatio)
            $other = $otherNetChange + $loanCapitalChange
            $investment = $capex - $da + $wcChange + $other
            $borrow = $borrowShare * $investment
            $owner = $income - $investment + $borrow
            $ppe = $before.PPE + $capex - $da - ($leased - $before.LeasePPE)
            $otherNet = $before.OtherNet + $otherNetChange
            $debt = $before.Debt + $borrow
            $equity = $before.Equity + $income - $owner
            $capital = $minimum + $working + $ppe + $leased + $loans * (1 - $fundRatio) + $otherNet
            Test-Equivalent $capital ($debt + $equity) "$id period $period operating balance sheet"
            if ($test -eq 'Held' -and $i -gt 5) {
                Test-Equivalent ($ebit / $sales) $freeze[0] "$id held margin"
                Test-Equivalent ($capex / $sales) $freeze[1] "$id held capex"
                Test-Equivalent ($da / $sales) $freeze[2] "$id held depreciation"
                Test-Equivalent ($working / $sales) $freeze[3] "$id held working capital"
            }
            $df *= (1 + $discountRate)
            $discounted = $owner / $df
            $before = [pscustomobject]@{
                ID=$id; Period=$period; Year=$end.Year; CI=$combined.CI; RI=$combined.RI; PowerGen=$combined.Gen
                OtherPower=($industrial.Power - $combined.Gen); Finance=$financeSales; Sales=$sales; EBIT=$ebit
                SBC=$sbc; Interest=$interest; Tax=$tax; NI=$income; DA=$da; Capex=$capex; WCChange=$wcChange
                Other=$other; Pension=$pension; CurrentAdvances=$shortAdvance; LongAdvances=$longAdvance
                Investment=$investment; Borrow=$borrow; Owner=$owner; PV=$discounted
                WC=$working; PPE=$ppe; LeasePPE=$leased; Loans=$loans; NetLoans=($loans * (1 - $fundRatio))
                OtherNet=$otherNet; Debt=$debt; Equity=$equity; InterestRate=$interestRate; Capital=$capital
            }
            $priorCalendar = $calendar
            $before
        }
        $p10 = $annual[-1]
        $rNew = if ($id -eq 'D') { $discountRate } else { [decimal]$spec.MoatReturn }
        $terminalEbit = $p10.EBIT * (1 + $g)
        $terminalTaxMultiplier = 1 - [decimal]$spec.CashTax
        $terminalNopat = $terminalEbit * $terminalTaxMultiplier
        $terminalInvestment = $terminalNopat * $g / $rNew
        $terminalInterest = $p10.Debt * $p10.InterestRate
        $terminalNet = ($terminalEbit - $terminalInterest) * $terminalTaxMultiplier
        $terminalNetBorrow = $borrowShare * $terminalInvestment
        $terminalOwner = $terminalNet - $terminalInvestment + $terminalNetBorrow
        $terminalPV = $terminalOwner / (($discountRate - $g) * $df)
        $terminalCapital = $p10.Capital + $terminalInvestment
        $terminalDebt = $p10.Debt + $terminalNetBorrow
        $terminalEquity = $p10.Equity + $terminalNet - $terminalOwner
        Test-Equivalent $terminalCapital ($terminalDebt + $terminalEquity) "$id terminal balance sheet"
        Test-Equivalent $terminalInvestment ($g / $rNew * $terminalNopat) "$id terminal investment"
        $periodPV = Sum-Decimal $annual.PV
        $unfloored = ($periodPV + $terminalPV + $opening.Excess) / $shares
        [pscustomobject]@{
            ID=$id; Name=$case.Name; Probability=[decimal]$case.Probability; Raw=$unfloored
            Value=[math]::Max([decimal]0,$unfloored); Schedule=$annual; Excess=$opening.Excess
            PVPeriods=$periodPV; PVTerminal=$terminalPV; TerminalNOPAT=$terminalNopat; TerminalNI=$terminalNet
            TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalNetBorrow; TerminalOwner=$terminalOwner
        }
    }
}

Test-Equivalent ([decimal]121 / ([decimal]1.10 * [decimal]1.10)) 100 'Known present value'
Test-Equivalent $shares $spec.Shares 'Diluted share roll'
Test-Equivalent (Sum-Decimal @($spec.Outcomes.Values | ForEach-Object Probability)) 1 'Probability total'
$original = @(Invoke-Reconstruction 0 $r)
$guidance = @(Invoke-Reconstruction 1 $r)
$fiscal = @(Invoke-Reconstruction 2 $r)
$pensionCorrected = @(Invoke-Reconstruction 3 $r)
$corrected = @(Invoke-Reconstruction 4 $r)
$minus = @(Invoke-Reconstruction 4 ($r - [decimal]0.01))
$plus = @(Invoke-Reconstruction 4 ($r + [decimal]0.01))
$noBorrow = @(Invoke-Reconstruction 4 $r 'NoBorrow')
$held = @(Invoke-Reconstruction 4 $r 'Held')
$table = for ($i = 0; $i -lt $original.Count; $i++) {
    [pscustomobject]@{
        ID=$corrected[$i].ID; Name=$corrected[$i].Name; OriginalProbability=$corrected[$i].Probability
        Probability=[decimal]$refutedProbabilities[$corrected[$i].ID]
        Rebuilt=$original[$i].Value; Guidance=$guidance[$i].Value; Fiscal=$fiscal[$i].Value; Pension=$pensionCorrected[$i].Value
        Value=$corrected[$i].Value; Unfloored=$corrected[$i].Raw; Minus100=$minus[$i].Value
        Plus100=$plus[$i].Value; NoBorrow=$noBorrow[$i].Value; RatiosHeld=$held[$i].Value
    }
}
$beforeFile = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($row in $table) {
    $old = $beforeFile | Where-Object ID -eq $row.ID
    Test-Equivalent $row.Rebuilt ([decimal]$old.Value) "$($row.ID) independent value reproduction"
    if ($row.ID -eq 'E') { Test-Equivalent $row.Unfloored ([decimal]$old.Unfloored) 'E signed recovery' }
}
$baseSchedule = @($corrected | Where-Object ID -ne 'E' | ForEach-Object Schedule)
$oldSchedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
foreach ($result in $original | Where-Object ID -ne 'E') {
    foreach ($yr in $result.Schedule) {
        $old = $oldSchedule | Where-Object { $_.ID -eq $yr.ID -and $_.Period -eq $yr.Period }
        Test-Equivalent $yr.Sales ([decimal]$old.Revenue) "$($yr.ID) P$($yr.Period) pre-change sales"
        Test-Equivalent $yr.Owner ([decimal]$old.OwnerCash) "$($yr.ID) P$($yr.Period) pre-change owner cash"
    }
}
if ($Export) {
    $table | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $baseSchedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $corrected | Select-Object ID,PVPeriods,PVTerminal,Excess,TerminalNOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalOwner | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
}
$table | Format-Table ID,Probability,@{n='Rebuilt';e={'{0:N4}' -f $_.Rebuilt}},@{n='Guidance';e={'{0:N4}' -f $_.Guidance}},@{n='Fiscal';e={'{0:N4}' -f $_.Fiscal}},@{n='Pension';e={'{0:N4}' -f $_.Pension}},@{n='Corrected';e={'{0:N4}' -f $_.Value}} -AutoSize
foreach ($column in @('Rebuilt','Guidance','Fiscal','Pension','Value')) {
    $weighted = Sum-Decimal @($table | ForEach-Object { $_.OriginalProbability * $_.$column })
    '{0}: unrounded weighted {1:N9}' -f $column,$weighted
}
Test-Equivalent (Sum-Decimal $table.Probability) 1 'Final probability total'
$probabilityEffect = Sum-Decimal @($table | ForEach-Object { ($_.Probability - $_.OriginalProbability) * $_.Value })
'Probability update effect: {0:N9}' -f $probabilityEffect
$printed = Sum-Decimal @($table | ForEach-Object { $_.Probability * [math]::Round($_.Value,2) })
'Final printed-value weighted total: {0:N2}' -f $printed
