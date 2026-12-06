param(
    [ValidateSet('Base', 'Rank', 'Final')]
    [string]$Mode = 'Final'
)

$ErrorActionPreference = 'Stop'
$Inputs = & (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$Culture = [cultureinfo]::InvariantCulture
$DaysInYear = [decimal]365
$StubDays = [decimal]27
$CalendarWeight = $StubDays / $DaysInYear
$QuarterStubWeight = $StubDays / [decimal]92

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) {
    throw 'Decimal discount-factor control failed.'
}

function Get-ActivityMetrics($Activity) {
    $cloverVolume = [decimal]$Activity.CloverLocations * [decimal]$Activity.CloverSpend
    [ordered]@{
        CloverVolume = $cloverVolume
        Locations = [decimal]$Activity.CloverLocations
        CloverPayments = $cloverVolume * [decimal]$Activity.CloverFees
        CloverAddOns = [decimal]$Activity.CloverLocations * (
            [decimal]$Activity.CloverServices + [decimal]$Activity.CloverHardwareAndCredit)
        SmbVolume = [decimal]$Activity.SmbVolume
        Smb = [decimal]$Activity.SmbVolume * [decimal]$Activity.SmbYield
        EnterpriseVolume = [decimal]$Activity.EnterpriseVolume
        Enterprise = [decimal]$Activity.EnterpriseVolume * [decimal]$Activity.EnterpriseYield
        WholesaleVolume = [decimal]$Activity.WholesaleVolume
        Wholesale = [decimal]$Activity.WholesaleVolume * [decimal]$Activity.WholesaleYield
        CoreAccounts = [decimal]$Activity.CoreAccounts
        Banking = [decimal]$Activity.CoreAccounts * [decimal]$Activity.CoreDollars / [decimal]1000
        IssuerIndex = [decimal]$Activity.IssuerIndex
        Issuing = [decimal]$Activity.IssuerIndex * [decimal]$Activity.IssuerYield
        DigitalIndex = [decimal]$Activity.DigitalIndex
        Digital = [decimal]$Activity.DigitalIndex * [decimal]$Activity.DigitalYield
        Postage = [decimal]$Activity.Postage
    }
}

function Get-Revenue($a) {
    $merchant = $a.CloverPayments + $a.CloverAddOns + $a.Smb + $a.Enterprise + $a.Wholesale
    $financial = $a.Banking + $a.Issuing + $a.Digital
    @{ Merchant = $merchant; Financial = $financial; Economic = $merchant + $financial
        Total = $merchant + $financial + $a.Postage }
}

function Get-NextActivity($Activity, $Path, [int]$Index, $Parameters) {
    $percent = [decimal]100
    $demand = [decimal]$Inputs.Macro[$Index]
    $next = $Activity.Clone()
    $next.CloverLocations *= 1 + ([decimal]$Path.Locations[$Index] +
        [decimal]$Parameters.CloverLocationAdjustment) / $percent
    $next.CloverSpend *= 1 + ([decimal]$Path.Spend[$Index] + $demand) / $percent
    $next.CloverFees *= 1 + [decimal]$Path.Yield[$Index] / $percent
    $next.CloverServices *= 1 + ([decimal]$Path.Attach[$Index] +
        [decimal]$Parameters.CloverAttachmentAdjustment) / $percent
    $next.CloverHardwareAndCredit *= [decimal]1.018
    $legacyActivity = $demand + [decimal]$Parameters.LegacyVolumeAdjustment
    $next.SmbVolume *= 1 + ([decimal]$Path.Smb[$Index] + $legacyActivity) / $percent
    $next.EnterpriseVolume *= 1 + ([decimal]$Path.Enterprise[$Index] + $legacyActivity) / $percent
    $next.WholesaleVolume *= 1 + ([decimal]$Path.Wholesale[$Index] + $legacyActivity) / $percent
    $legacyPriceFactor = 1 + [decimal]$Path.LegacyYield[$Index] / $percent
    $next.SmbYield *= $legacyPriceFactor
    $next.EnterpriseYield *= $legacyPriceFactor
    $next.WholesaleYield *= $legacyPriceFactor
    $next.CoreAccounts *= 1 + ([decimal]$Path.CoreAdds[$Index] -
        [decimal]$Path.CoreLosses[$Index] + [decimal]$Parameters.CoreRetentionAdjustment) / $percent
    $next.CoreDollars *= 1 + [decimal]$Path.CorePrice[$Index] / $percent
    $noncore = $demand / 2 + [decimal]$Parameters.NoncoreActivityAdjustment
    $next.IssuerIndex *= 1 + ([decimal]$Path.Issuer[$Index] + $noncore) / $percent
    $next.DigitalIndex *= 1 + ([decimal]$Path.Digital[$Index] + $noncore) / $percent
    $financialPriceFactor = 1 + [decimal]$Path.FinYield[$Index] / $percent
    $next.IssuerYield *= $financialPriceFactor
    $next.DigitalYield *= $financialPriceFactor
    $next.Postage *= [decimal]0.994
    $next
}

function Get-OpeningBalance {
    $b = $Inputs.Balance
    $s = $Inputs.Stub
    $funded = [decimal]$b.OperatingLines
    $debt = [decimal]$b.ShortDebt + [decimal]$b.LongDebt - $funded
    $invested = $debt + [decimal]$b.CommonBook + [decimal]$b.MinorityBook - [decimal]$b.ExcessInvestmentBook
    $elapsed = 1 - $QuarterStubWeight
    $stubInterest = $debt * [decimal]$Inputs.Costs.InitialInterest / 4
    $stubNetIncome = ([decimal]$s.QuarterEbit - $stubInterest) * (1 - [decimal]$s.QuarterlyTaxRate) +
        [decimal]$s.QuarterAffiliate - [decimal]$s.QuarterMinority
    $stubCapex = [decimal]$s.QuarterCashCapex + [decimal]$s.QuarterFundedCapex
    $stubOpInvestment = ($stubCapex - [decimal]$s.QuarterDA +
        [decimal]$s.QuarterWorkingCapital + [decimal]$s.QuarterOtherReinvestment) * $elapsed
    $stubCash = $stubNetIncome * $elapsed - $stubOpInvestment
    $initialWorking = [decimal]$b.Cash + [decimal]$b.Receivables + [decimal]$b.Prepaids +
        [decimal]$b.ContractCosts - [decimal]$b.CurrentOperatingLiabilities - $funded
    $goodwillShare = [decimal]$Inputs.Costs.GoodwillFraction
    $physicalShare = [decimal]0.64
    $balances = @{
        Cash = [decimal]$b.Cash; Receivables = [decimal]$b.Receivables
        OtherWorkingAssets = [decimal]$b.Prepaids - [decimal]$b.Advances +
            [decimal]$b.ContractCosts + [decimal]$s.QuarterWorkingCapital * $elapsed
        Advances = [decimal]$b.Advances; OperatingFunding = $funded
        Payables = [decimal]$b.CurrentOperatingLiabilities
        Working = $initialWorking + [decimal]$s.QuarterWorkingCapital * $elapsed
        Productive = [decimal]$b.PPandE + [decimal]$b.CapitalizedSoftware +
            ($stubCapex - [decimal]$s.QuarterDA * $physicalShare) * $elapsed
        Acquired = [decimal]$b.OtherAmortizing + ([decimal]$s.QuarterOtherReinvestment *
            (1 - $goodwillShare) - [decimal]$s.QuarterDA * (1 - $physicalShare)) * $elapsed
        Goodwill = [decimal]$b.Goodwill + [decimal]$s.QuarterOtherReinvestment * $goodwillShare * $elapsed
        OtherAssets = [decimal]$b.OtherAssets + [decimal]$b.Affiliates - [decimal]$b.ExcessInvestmentBook
        OtherLiabilities = [decimal]$b.OtherLongLiabilities
        Settlement = [decimal]$b.Settlement
        Debt = $debt; Minority = [decimal]$b.MinorityBook
        Equity = [decimal]$b.CommonBook - [decimal]$b.ExcessInvestmentBook + $stubOpInvestment
    }
    $minimum = [decimal]$b.Minimum + [decimal]$b.Trapped
    $excess = [decimal]$b.Cash - $minimum + [decimal]$b.ExcessInvestmentValue + $stubCash
    @{ Balance = $balances; Invested = $invested; DebtShare = $debt / $invested
        Excess = $excess; StubCash = $stubCash; StubNI = $stubNetIncome * $elapsed
        StubInvestment = $stubOpInvestment; ActualSeptemberWorking = $initialWorking }
}

function Get-ProjectedWorking($b, $Opening, [decimal]$SalesRatio, [decimal]$CreditVolume,
    [decimal]$FinancialRatio, [decimal]$WorkingIntensity) {
    $targetRatio = 1 + ($SalesRatio - 1) * $WorkingIntensity
    $cash = [decimal]$Inputs.Balance.Trapped + [decimal]$Inputs.Balance.Minimum * $SalesRatio
    $receivables = $Opening.Receivables * $targetRatio
    $otherCurrent = $Opening.OtherWorkingAssets * $targetRatio
    $advances = $Opening.Advances * $CreditVolume
    $funding = $Opening.OperatingFunding * $CreditVolume
    $deposits = [decimal]$Inputs.Balance.ClientDeposits
    $payables = ($Opening.Payables - $deposits) * (1 + ($SalesRatio - 1) * [decimal]0.92) +
        $deposits * $FinancialRatio
    @{ Cash = $cash; Receivables = $receivables; OtherWorkingAssets = $otherCurrent
        Advances = $advances; OperatingFunding = $funding; Payables = $payables
        Total = $cash + $receivables + $otherCurrent + $advances - $funding - $payables }
}

function Get-SegmentCosts($a, $base, $sales, $baseSales, $case, $c, [int]$Year,
    [decimal]$Wage, [decimal]$Network, [decimal]$OperatingFunding) {
    $clover = $a.CloverVolume / $base.CloverVolume
    $locations = $a.Locations / $base.Locations
    $smb = $a.SmbVolume / $base.SmbVolume
    $enterprise = $a.EnterpriseVolume / $base.EnterpriseVolume
    $wholesale = $a.WholesaleVolume / $base.WholesaleVolume
    $merchantActivity = [decimal]0.38 * $clover + [decimal]0.32 * $smb +
        [decimal]0.22 * $enterprise + [decimal]0.08 * $wholesale
    $core = $a.CoreAccounts / $base.CoreAccounts
    $finTriad = ([decimal]0.36 * $core + [decimal]0.34 * ($a.IssuerIndex / $base.IssuerIndex) +
        [decimal]0.30 * ($a.DigitalIndex / $base.DigitalIndex))
    $merchantLoss = [decimal]$c.ChargebackRate * $sales.Merchant * [decimal]$c.CreditLossMultiplier
    $partnerFactor = 1 + ([decimal]$case.PartnerCost * [decimal]$c.MerchantUnitCost - 1) * $Year / 10
    $merchantDirect = ([decimal]$c.MerchantDirect - [decimal]$c.ChargebackRate * $baseSales.Merchant) *
        $merchantActivity * $Network * $partnerFactor + $merchantLoss
    $merchantPeople = ([decimal]$c.MerchantPersonnel - [decimal]$c.MerchantSbc) *
        ([decimal]0.64 + [decimal]0.36 * $locations) * $Wage
    $merchantOther = [decimal]$c.MerchantOther *
        ([decimal]0.65 + [decimal]0.35 * $merchantActivity) * $Wage
    $merchantAlloc = [decimal]$c.MerchantAllocated *
        ([decimal]0.72 + [decimal]0.28 * $merchantActivity) * $Wage
    $finDirect = [decimal]$c.FinancialDirect * $finTriad * $Network
    $finPeople = ([decimal]$c.FinancialPersonnel - [decimal]$c.FinancialSbc) *
        ([decimal]0.56 + [decimal]0.44 * $finTriad) * $Wage
    $finOther = [decimal]$c.FinancialOther * ([decimal]0.70 + [decimal]0.30 * $finTriad) * $Wage
    $finAlloc = [decimal]$c.FinancialAllocated * ([decimal]0.64 + [decimal]0.36 * $finTriad) * $Wage
    $sbc = [decimal]$c.SbcSales * $sales.Total
    $savingsRamp = @([decimal]0.18, 0.42, 0.70, 0.85, 0.93, 1, 1, 1, 1, 1)
    $savings = [decimal]$c.Savings * [decimal]$case.ServiceFactor * [decimal]$savingsRamp[$Year - 1]
    $conversionSpend = [decimal]0.075 * [math]::Max([decimal]0,
        $a.CloverPayments + $a.CloverAddOns - $base.CloverPayments - $base.CloverAddOns)
    $supportReserve = (1 - [decimal]$case.ServiceFactor) * [decimal]0.55 *
        (1 - [decimal]0.04 * $Year)
    $fundingCost = $OperatingFunding * [decimal]$c.AdvanceFundingRate
    $corp = ([decimal]$c.CorporateCash - [decimal]$c.CorporateSbc) * $Wage +
        [decimal]0.20 * $sbc + $supportReserve - [decimal]0.20 * $savings
    $merchant = $merchantDirect + $merchantPeople + $merchantOther + $merchantAlloc +
        $conversionSpend + $fundingCost + [decimal]0.35 * $sbc - [decimal]0.35 * $savings
    $financial = $finDirect + $finPeople + $finOther + $finAlloc +
        [decimal]0.45 * $sbc - [decimal]0.45 * $savings
    $consolidationRamp = @(0, 0, 0.15, 0.35, 0.62, 0.78, 0.90, 0.97, 1, 1)
    $consolidation = [decimal]$case.ConsolidationSavings * [decimal]$consolidationRamp[$Year - 1]
    $merchant -= [decimal]0.40 * $consolidation
    $financial -= [decimal]0.40 * $consolidation
    $corp -= [decimal]0.20 * $consolidation
    @{ Merchant = $merchant; Financial = $financial; Corporate = $corp
        MerchantDirect = $merchantDirect; MerchantPeople = $merchantPeople
        MerchantOther = $merchantOther; MerchantAllocation = $merchantAlloc
        FinancialDirect = $finDirect; FinancialPeople = $finPeople
        FinancialOther = $finOther; FinancialAllocation = $finAlloc
        FundingCost = $fundingCost; MerchantRiskCost = $merchantLoss; Savings = $savings
        Sbc = $sbc; SalesAndIntegration = $conversionSpend; SupportReserve = $supportReserve
        ConsolidationSavings = $consolidation }
}

function Get-EquityCashFlow($OperatingIncome, [decimal]$Rate, [decimal]$OpeningDebt,
    [decimal]$Tax, [decimal]$Relief, [decimal]$Affiliate, [decimal]$MinorityRate) {
    $interest = $OpeningDebt * $Rate
    $preTax = $OperatingIncome - $interest
    $cashTax = [math]::Max([decimal]0, $preTax * $Tax - $Relief)
    $owned = $preTax - $cashTax + $Affiliate
    $minority = [math]::Max([decimal]0, $owned * $MinorityRate)
    @{ Interest = $interest; Pretax = $preTax; Taxes = $cashTax
        Affiliate = $Affiliate; Minority = $minority; Net = $owned - $minority }
}

function Get-ProjectedValue($Id, $Override, [decimal]$RateMove = 0,
    [switch]$NoNewBorrowing, [switch]$FreezeRatios) {
    $case = $Inputs.Outcomes[$Id].Clone()
    $c = $Inputs.Costs.Clone()
    foreach ($parameter in $Override.Keys) {
        if ($c.ContainsKey($parameter)) { $c[$parameter] = [decimal]$Override[$parameter] }
    }
    $growth = [decimal]$Inputs.StableGrowth
    $moatReturn = [decimal]$Inputs.MoatReturn
    if ($Override.ContainsKey('StableGrowth')) { $growth = [decimal]$Override.StableGrowth }
    if ($Override.ContainsKey('MoatReturn')) { $moatReturn = [decimal]$Override.MoatReturn }
    if ($Id -eq 'E' -and $Override.ContainsKey('ConsolidationSavings')) {
        $case.ConsolidationSavings = [decimal]$Override.ConsolidationSavings
    }
    if ($Id -eq 'F' -and $Override.ContainsKey('DistressedSaleMultiple')) {
        $case.SaleMultiple = [decimal]$Override.DistressedSaleMultiple
    }
    $r = $Inputs.Treasury + $Inputs.Premium + $RateMove
    if ($r -le $growth) { throw 'The discount rate must exceed perpetual growth.' }
    $open = Get-OpeningBalance
    $opening = $open.Balance
    $l = $open.DebtShare
    if ($NoNewBorrowing) { $l = [decimal]0 }
    $factor = [decimal]1
    if ($Id -eq 'F') {
        for ($period = 1; $period -le $case.Year; $period++) { $factor *= 1 + $r }
        $grossProceeds = [decimal]$case.DistressedEbitda * [decimal]$case.SaleMultiple + $open.Excess
        $residual = $grossProceeds - $opening.Debt - [decimal]$case.PriorityDrain
        $unfloored = $residual / $factor / $Inputs.Shares
        return [pscustomobject]@{ ID = $Id; Probability = [decimal]$case.Probability; Rows = @()
            SaleProceeds = $grossProceeds; RawRecovery = $residual; Unfloored = $unfloored
            Value = [math]::Max([decimal]0, $unfloored); PVYears = 0; PVTerminal = 0 }
    }
    $b = $opening.Clone()
    $base = Get-ActivityMetrics $Inputs.Fiscal26
    $baseSales = Get-Revenue $base
    $activities = @{}
    foreach ($key in $Inputs.Fiscal26.Keys) { $activities[$key] = [decimal]$Inputs.Fiscal26[$key] }
    $lastFiscal = $base
    $pv = [decimal]0
    $wage = [decimal]1
    $network = [decimal]1
    $freeze = @{}
    $rows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $baseSales.Total
    for ($i = 1; $i -le 10; $i++) {
        $activities = Get-NextActivity $activities $case ($i - 1) $c
        $fiscal = Get-ActivityMetrics $activities
        $a = [ordered]@{}
        foreach ($key in $fiscal.Keys) {
            $a[$key] = $lastFiscal[$key] * $CalendarWeight + $fiscal[$key] * (1 - $CalendarWeight)
        }
        if ($i -eq 1) {
            $mCorrection = ($baseSales.Merchant - [decimal]$Inputs.Fiscal26.NineMonthsMerchant) *
                $QuarterStubWeight / $baseSales.Merchant - $CalendarWeight
            foreach ($key in @('CloverPayments','CloverAddOns','Smb','Enterprise','Wholesale')) {
                $a[$key] += $base[$key] * $mCorrection
            }
            $fCorrection = ($baseSales.Financial - [decimal]$Inputs.Fiscal26.NineMonthsFinancial) *
                $QuarterStubWeight / $baseSales.Financial - $CalendarWeight
            foreach ($key in @('Banking','Issuing','Digital')) { $a[$key] += $base[$key] * $fCorrection }
            $a.Postage += ($base.Postage - [decimal]$Inputs.Fiscal26.NineMonthsPostage) *
                $QuarterStubWeight - $base.Postage * $CalendarWeight
        }
        $feeFactor = 1 + ([decimal]$c.MerchantTakeRate - 1) * $i / 10
        foreach ($key in @('CloverPayments','Smb','Enterprise','Wholesale')) { $a[$key] *= $feeFactor }
        $sales = Get-Revenue $a
        $salesRatio = $sales.Economic / $baseSales.Economic
        $finRatio = $sales.Financial / $baseSales.Financial
        $creditVolume = [decimal]0.72 * $a.SmbVolume / $base.SmbVolume +
            [decimal]0.28 * $a.CloverVolume / $base.CloverVolume
        $work = Get-ProjectedWorking $b $opening $salesRatio $creditVolume $finRatio (
            [decimal]$case.WorkingIntensity * [decimal]$c.WorkingCapitalMultiplier)
        $wage *= [decimal]1.025
        $network *= [decimal]1.009
        $cost = Get-SegmentCosts $a $base $sales $baseSales $case $c $i $wage $network $work.OperatingFunding
        $early = @([decimal]1, 0.75, 0.45, 0.20, 0.10, 0, 0, 0, 0, 0)[$i - 1]
        $capex = $sales.Economic * ([decimal]$c.CoreCapexRate + [decimal]$case.CapexAdd +
            [decimal]$c.EarlyCapexAdd * [decimal]$early)
        $fundedCapex = $capex * ([decimal]0.20 + [decimal]0.10 * [decimal]$early)
        $physicalDa = $b.Productive * [decimal]$c.DAPhysicalRate
        $acquiredDa = $b.Acquired * [decimal]$c.DAAcquiredRate
        $da = $physicalDa + $acquiredDa
        $merchantEbit = $sales.Merchant - $cost.Merchant - $da * [decimal]$c.MerchantDAFraction
        $financialEbit = $sales.Financial - $cost.Financial - $da * [decimal]$c.FinancialDAFraction
        $corporateEbit = -$cost.Corporate -
            $da * (1 - [decimal]$c.MerchantDAFraction - [decimal]$c.FinancialDAFraction)
        $ebit = $merchantEbit + $financialEbit + $corporateEbit
        if ($i -eq $Inputs.PreFade) {
            $freeze = @{ Ebit = $ebit / $sales.Total; Capex = $capex / $sales.Total
                PhysicalDA = $physicalDa / $sales.Total; AcquiredDA = $acquiredDa / $sales.Total
                Working = $work.Total / $sales.Total }
        }
        if ($FreezeRatios -and $i -gt $Inputs.PreFade) {
            $ebit = $freeze.Ebit * $sales.Total
            $capex = $freeze.Capex * $sales.Total
            $physicalDa = $freeze.PhysicalDA * $sales.Total
            $acquiredDa = $freeze.AcquiredDA * $sales.Total
            $da = $physicalDa + $acquiredDa
            $work.OtherWorkingAssets += $freeze.Working * $sales.Total - $work.Total
            $work.Total = $freeze.Working * $sales.Total
        }
        $workInvestment = $work.Total - $b.Working
        $other = $sales.Economic * [decimal]$c.NetOtherReinvestment * [decimal]$case.InvestScale
        if ($Id -eq 'E' -and $i -in @(3, 4, 5)) { $other -= [decimal]0.32 }
        $netInvestment = $capex - $da + $workInvestment + $other
        $borrow = $l * $netInvestment
        $lenderDebtLimit = [decimal]0
        if ($case.ContainsKey('DebtCap')) {
            $covenantEarningsProxy = $ebit + $da + $cost.Sbc
            $lenderDebtLimit = [decimal]$case.DebtCap * $covenantEarningsProxy - $work.OperatingFunding
            $borrow = [math]::Min($borrow, $lenderDebtLimit - $b.Debt)
        }
        $debtRateStep = [math]::Min([decimal]1, ([decimal]$i - 1) / [decimal]5)
        $debtRate = ([decimal]$c.InitialInterest +
            ([decimal]$case.DebtRate - [decimal]$c.InitialInterest) * $debtRateStep +
            [decimal]$c.RefinancingAdjustment * $debtRateStep)
        $tax = [decimal]$c.BaseTax + [decimal]$c.EarlyTaxLoad * [decimal]$early
        $creditProfile = @([decimal]0.5, 0.3, 0.2, 0, 0, 0, 0, 0, 0, 0)
        $income = Get-EquityCashFlow $ebit $debtRate $b.Debt $tax (
            [decimal]$c.CreditRelief * [decimal]$creditProfile[$i - 1]) (
            [decimal]$c.AffiliateIncome * $finRatio) ([decimal]$c.MinorityShare)
        $owner = $income.Net - $netInvestment + $borrow
        $factor *= 1 + $r
        $present = $owner / $factor
        $pv += $present
        $b.Productive += $capex - $physicalDa
        $b.Acquired += $other * (1 - [decimal]$c.GoodwillFraction) - $acquiredDa
        $b.Goodwill += $other * [decimal]$c.GoodwillFraction
        $b.Equity += $income.Net - $owner
        $debtAtOpen = $b.Debt
        $b.Debt += $borrow
        $b.Working = $work.Total
        $settlement = $opening.Settlement * $creditVolume
        $assets = $work.Cash + $work.Receivables + $work.OtherWorkingAssets + $work.Advances +
            $b.Productive + $b.Acquired + $b.Goodwill + $b.OtherAssets + $settlement
        $liabilities = $work.Payables + $work.OperatingFunding + $b.OtherLiabilities + $settlement + $b.Debt
        $balanceError = $assets - $liabilities - $b.Equity - $b.Minority
        if ([math]::Abs($balanceError) -gt [decimal]0.000001) {
            throw ('Balance sheet fails for {0} year {1} by {2}' -f $Id, $i, $balanceError)
        }
        $rows.Add([pscustomobject]@{
            ID = $Id; Period = $i; End = $Inputs.ValuationDate.AddYears($i).ToString('yyyy-MM-dd')
            Revenue = $sales.Total; Growth = ($sales.Total / $priorRevenue) - 1
            Merchant = $sales.Merchant; Financial = $sales.Financial; Postage = $a.Postage
            Clover = $a.CloverPayments + $a.CloverAddOns; CloverLocations = $a.Locations
            CloverVolume = $a.CloverVolume; CloverPaymentRevenue = $a.CloverPayments
            CloverServicesHardwareCredit = $a.CloverAddOns
            SmbExClover = $a.Smb; EnterpriseExClover = $a.Enterprise; WholesaleExClover = $a.Wholesale
            SMBBillingsVolume = $a.SmbVolume; EnterpriseVolume = $a.EnterpriseVolume
            WholesaleVolume = $a.WholesaleVolume; CoreAccounts = $a.CoreAccounts
            Banking = $a.Banking; Issuing = $a.Issuing; Digital = $a.Digital
            IssuerIndex = $a.IssuerIndex; DigitalIndex = $a.DigitalIndex
            MerchantDirect = $cost.MerchantDirect; MerchantPeople = $cost.MerchantPeople
            MerchantOther = $cost.MerchantOther; MerchantAllocation = $cost.MerchantAllocation
            FinancialDirect = $cost.FinancialDirect; FinancialPeople = $cost.FinancialPeople
            FinancialOther = $cost.FinancialOther; FinancialAllocation = $cost.FinancialAllocation
            MerchantEbit = $merchantEbit; FinancialEbit = $financialEbit; CorporateEbit = $corporateEbit
            Savings = $cost.Savings; AdvanceFundingExpense = $cost.FundingCost
            ConsolidationSavings = $cost.ConsolidationSavings; LenderDebtLimit = $lenderDebtLimit
            MerchantRiskCost = $cost.MerchantRiskCost; Sbc = $cost.Sbc
            IntegrationSpend = $cost.SalesAndIntegration; ServiceReserve = $cost.SupportReserve
            Ebit = $ebit; Margin = $ebit / $sales.Total; TaxRate = $tax
            InterestRate = $debtRate; Interest = $income.Interest; Pretax = $income.Pretax
            Taxes = $income.Taxes; AffiliateAfterTax = $income.Affiliate; NonControllingIncome = $income.Minority
            NI = $income.Net; DA = $da; Capex = $capex; FundedCapex = $fundedCapex
            WCInvestment = $workInvestment; OtherReinvestment = $other; NetInvestment = $netInvestment
            DebtOpening = $debtAtOpen; Borrowing = $borrow; OCF = $owner; PV = $present
            Cash = $work.Cash; Receivables = $work.Receivables; OtherWorkingAssets = $work.OtherWorkingAssets
            Advances = $work.Advances; Working = $work.Total; OperatingFunding = $work.OperatingFunding
            Productive = $b.Productive; Acquired = $b.Acquired; Goodwill = $b.Goodwill
            OtherAssets = $b.OtherAssets; Settlement = $settlement; OperatingPayables = $work.Payables
            OtherOperatingLiabilities = $b.OtherLiabilities; Assets = $assets; Liabilities = $liabilities
            Debt = $b.Debt; CommonBook = $b.Equity; MinorityBook = $b.Minority; BalanceError = $balanceError
        })
        $lastFiscal = $fiscal
        $priorRevenue = $sales.Total
    }
    $last = $rows[$rows.Count - 1]
    $RIncremental = $r
    if ($case.Moat) { $RIncremental = [math]::Max($r, $moatReturn) }
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalIncome = Get-EquityCashFlow $terminalEbit $last.InterestRate $last.Debt (
        [decimal]$c.BaseTax) 0 ($last.AffiliateAfterTax * (1 + $growth)) ([decimal]$c.MinorityShare)
    $terminalNopat = $terminalEbit * (1 - [decimal]$c.BaseTax)
    $terminalReinvestment = $growth / $RIncremental * $terminalNopat
    $terminalBorrowing = $l * $terminalReinvestment
    $terminalOcf = $terminalIncome.Net - $terminalReinvestment + $terminalBorrowing
    $terminalValue = $terminalOcf / ($r - $growth)
    $terminalPv = $terminalValue / $factor
    $raw = ($pv + $terminalPv + $open.Excess) / $Inputs.Shares
    [pscustomobject]@{
        ID = $Id; Probability = [decimal]$case.Probability; Rows = $rows
        Unfloored = $raw; Value = [math]::Max([decimal]0, $raw)
        PVYears = $pv; PVTerminal = $terminalPv; TerminalValue = $terminalValue
        R = $RIncremental; g = $growth; ReinvestShare = $growth / $RIncremental
        TerminalSales = $terminalRevenue; TerminalEbit = $terminalEbit
        TerminalNopat = $terminalNopat; TerminalNI = $terminalIncome.Net
        TerminalInvestment = $terminalReinvestment; TerminalBorrowing = $terminalBorrowing
        TerminalOCF = $terminalOcf
    }
}

function Get-Portfolio($Override) {
    $weighted = [decimal]0
    foreach ($id in $Inputs.Outcomes.Keys) {
        $value = Get-ProjectedValue $id $Override
        $weighted += $value.Probability * $value.Value
    }
    $weighted
}

function Format-Decimal([decimal]$Number, [string]$Format = '0.00') {
    $Number.ToString($Format, $Culture)
}

$baseFiscal = Get-ActivityMetrics $Inputs.Fiscal26
$p0Sales = Get-Revenue $baseFiscal
$open = Get-OpeningBalance
if ([math]::Abs($open.Invested - ($open.Balance.Debt + $open.Balance.Equity +
    $open.Balance.Minority - $open.StubInvestment)) -gt [decimal]0.000001) {
    throw 'Opening valuation capital does not reconcile.'
}
$probabilityCheck = [decimal]0
foreach ($case in $Inputs.Outcomes.Values) { $probabilityCheck += [decimal]$case.Probability }
if ($probabilityCheck -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

$baseResults = @(foreach ($id in $Inputs.Outcomes.Keys) { Get-ProjectedValue $id @{} })
$weighted = [decimal]0
foreach ($result in $baseResults) { $weighted += $result.Probability * $result.Value }
'r={0}; g={1}; L={2}; excess={3}; shares={4}; pre-date cash={5}; operating investments={6}' -f (
    $Inputs.Treasury + $Inputs.Premium), $Inputs.StableGrowth, $open.DebtShare, $open.Excess,
    $Inputs.Shares, $open.StubCash, $open.StubInvestment
'FY26 merchant={0} financial={1} postage={2} total={3}; weighted={4}' -f $p0Sales.Merchant,
    $p0Sales.Financial, $baseFiscal.Postage, $p0Sales.Total, $weighted

if ($Mode -ne 'Rank') {
    $allRows = foreach ($result in $baseResults) { $result.Rows }
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (
        Join-Path $PSScriptRoot '02-model-schedules.csv')
    $baseResults | Select-Object ID,Probability,Unfloored,Value,PVYears,PVTerminal,TerminalValue,
        R,g,ReinvestShare,TerminalSales,TerminalEbit,TerminalNopat,TerminalNI,TerminalInvestment,
        TerminalBorrowing,TerminalOCF,SaleProceeds,RawRecovery |
        Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    $sensitivity = foreach ($id in $Inputs.Outcomes.Keys) {
        [pscustomobject]@{ ID = $id
            LowRate = (Get-ProjectedValue $id @{} -0.01).Value
            HighRate = (Get-ProjectedValue $id @{} 0.01).Value
            NoBorrowing = (Get-ProjectedValue $id @{} -NoNewBorrowing).Value
            Freeze = (Get-ProjectedValue $id @{} -FreezeRatios).Value }
    }
    $sensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (
        Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    foreach ($result in $baseResults) {
        if ($result.Rows.Count -eq 0) {
            '{0} recovery {1}; unfloored {2}; share {3}' -f $result.ID, $result.RawRecovery,
                $result.Unfloored, $result.Value
            continue
        }
        '{0} P1 {1:N2} P5 {2:N2} P10 {3:N2} growth {4:P2} margin {5:P2} value {6:N2}' -f $result.ID,
            $result.Rows[0].Revenue, $result.Rows[4].Revenue, $result.Rows[9].Revenue,
            $result.Rows[9].Growth, $result.Rows[9].Margin, $result.Value
    }
    $sensitivity | Format-Table
}
if ($Mode -ne 'Base') {
    $ranking = foreach ($name in $Inputs.Ranges.Keys) {
        $ends = $Inputs.Ranges[$name]
        $low = Get-Portfolio @{ $name = [decimal]$ends[0] }
        $high = Get-Portfolio @{ $name = [decimal]$ends[1] }
        [pscustomobject]@{ Assumption = $name; Lower = $ends[0]; Higher = $ends[1]
            WeightedLow = $low; WeightedHigh = $high; Range = [math]::Abs($high - $low) }
    }
    $ranking = $ranking | Sort-Object Range -Descending
    $ranking | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (
        Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    $ranking | Format-Table
}
