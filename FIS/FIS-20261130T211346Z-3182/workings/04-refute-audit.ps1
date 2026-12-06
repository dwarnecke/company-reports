param([switch]$Detailed)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent filing inputs. Columns are FY2025, 9M2026, 9M2025.
# FIS FY2025 Form 10-K earnings/cash flows and Note 20. September 2026
# Form 10-Q earnings/cash flows and Note 11. Cash flow signs preserved.
$filing = [ordered]@{
    Revenue = @(10677,10126,7865)
    OperatingIncome = @(1741,1590,1212)
    NetIncome = @(385,2956,-126)
    CommonIncome = @(382,2954,-128)
    EquityMethod = @(-526,2214,-692)
    DA = @(1883,1969,1415)
    PurchaseAmortization = @(668,931,517)
    SBC = @(181,146,136)
    CashPropertyCapex = @(154,142,135)
    CashSoftwareCapex = @(835,657,530)
    TotalCapex = @(1174,1086,806)
    Receivables = @(-246,-76,59)
    RelatedReceivables = @(44,39,50)
    Settlement = @(14,3,4)
    Prepaids = @(-135,-169,-1)
    DeferredContractAdditions = @(-469,-292,-304)
    DeferredRevenue = @(64,-88,-37)
    OtherPayables = @(218,-238,-101)
    Acquisitions = @(573,7859,574)
    OperatingCash = @(2608,2183,1850)
    AdjustedEBITDA = @(4331,4195,3134)
    Integration = @(689,532,503)
}
$balanceFiled = @{
    Cash = 740; Trade = 2357; OtherReceivable = 247; Prepaids = 1294; CustomerSettlementAssets = 587
    RestrictedCash = 25; Property = 1103; Software = 5119; Intangibles = 4127; Goodwill = 25002
    DefContracts = 1306; OtherAssets = 1840; Investments = @(13,196)
    APLiabs = 2361; SettlementLiabs = 638; DeferredRevenue = 939; DeferredTax = 832; OtherLiabs = 1965
    CommercialPaper = 3904; CurrentDebt = 1732; LongDebt = 15133
    CurrentOperatingLease = 77; CurrentDerivative = 96; InterestPayable = 93
    SwapsAsset = @(16,65,171,51); SwapsLiab = @(482,326); ConsiderationPayable = 125
    CommonEquity = 16228; NCI = 3
}
# November 4 deck historic/forward metrics, February pro forma, and prior disclosed shares.
$published = @{
    TreasuryYield = [decimal]0.0493; ERP = [decimal]0.0441; Shares = [decimal]516.470244
    RevenueFloor = 13445; RevenueCeiling = 13505; EbitdaFloor = 5565; EbitdaCeiling = 5605
    TransformationFloor = 680; TransformationCeiling = 700; Transformation9M = @(137,123,122)
    FullYearAdjustedDA = 1400; FreeCashFloor = 2150; FreeCashCeiling = 2250; FreeCash9M = 1861
    SaleTaxExpected = 700; SaleTaxPaid = 477; PrepaidSaleFloor = 100
    BankRecurring9M = 6285; Bank9M = 7405; MarketRecurring9M = 1829; Market9M = 2456; Corporate9M = 265
    PrepaidRevenue9M = @(19,21,21)
}
# Original judgment inputs only. The model's functions, schedules and results are never loaded.
$priorPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$inputText = Get-Content -LiteralPath $priorPath -Raw
$inputEnd = $inputText.IndexOf('$knownFactor =')
if ($inputEnd -lt 1) { throw 'Could not isolate the prior input declarations.' }
. ([scriptblock]::Create($inputText.Substring(0,$inputEnd)))

# FIS Note 3 identifies the beginning of deductible goodwill. IRC Section 197
# is straight-line from the acquisition month. Only the period explicitly
# omitted when the original cash-tax rate converges to the book rate.
$deductibleGoodwill = [decimal]5600
$federalStatutory = [decimal]0.21
$goodwillTaxYears = [decimal]15
$lastGoodwillTaxYear = 2040

function Get-Total([decimal[]]$values) {
    $result = [decimal]0
    foreach ($value in $values) { $result += $value }
    $result
}
function Test-Invariant([string]$name, [decimal]$value, [decimal]$target) {
    if ([math]::Abs($value - $target) -gt [decimal]0.00000001) {
        throw "$name failed: $value vs $target"
    }
}

$test = [decimal]1.05 * [decimal]1.05
Test-Invariant 'Known two-year PV' ([decimal]110.25 / $test) 100
$rate = $published.TreasuryYield + $published.ERP
$priorOdds = [decimal[]]@($scenarios.A.Probability,$scenarios.B.Probability,$scenarios.C.Probability,$scenarios.D.Probability)
Test-Invariant 'Probability sum' (Get-Total $priorOdds) 1

$ttm = [ordered]@{}
foreach ($line in $filing.Keys) {
    $values = $filing[$line]
    $ttm[$line] = [decimal]$values[1] + [decimal]$values[0] - [decimal]$values[2]
}
$ttm.NormalizedCommonBeforeAdjustments = $ttm.CommonIncome - $ttm.EquityMethod
$ttm.CashCapex = $ttm.CashPropertyCapex + $ttm.CashSoftwareCapex
$ttm.CoreInvestment = -($ttm.Receivables + $ttm.Prepaids + $ttm.DeferredRevenue + $ttm.OtherPayables)
$ttm.TotalWorkingInvestment = $ttm.CoreInvestment - $ttm.RelatedReceivables - $ttm.Settlement - $ttm.DeferredContractAdditions
$ttm.OperatingCashLessCashCapex = $ttm.OperatingCash - $ttm.CashCapex
$ttm.TaxedDisposalCashNormalized = $ttm.OperatingCashLessCashCapex + $published.SaleTaxPaid

$openingBookDebt = Get-Total @($balanceFiled.CommercialPaper,$balanceFiled.CurrentDebt,$balanceFiled.LongDebt)
$hedges = (Get-Total $balanceFiled.SwapsLiab) - (Get-Total $balanceFiled.SwapsAsset)
$fixedFunding = $hedges + [decimal]$balanceFiled.InterestPayable
$outsideInvestments = Get-Total $balanceFiled.Investments
$cashHeld = $minimumCash + $trappedCash
$septExcess = $balanceFiled.Cash - $cashHeld + $outsideInvestments
$nonOpDebtClaims = [decimal]$balanceFiled.ConsiderationPayable
$septCapital = $openingBookDebt + $fixedFunding + $balanceFiled.CommonEquity + $balanceFiled.NCI + $nonOpDebtClaims - $septExcess
$fundingShare = $openingBookDebt / $septCapital
$sepOperatingPayables = $balanceFiled.APLiabs - $balanceFiled.CurrentDerivative -
    $balanceFiled.InterestPayable - $balanceFiled.CurrentOperatingLease
$septWC = [decimal]$balanceFiled.Trade + $balanceFiled.OtherReceivable + $balanceFiled.Prepaids -
    $balanceFiled.RestrictedCash - $sepOperatingPayables - $balanceFiled.DeferredRevenue
# Independently identify the other operating bucket via the balance-sheet identity.
$septOtherNet = $septCapital - $cashHeld - $balanceFiled.Property - $balanceFiled.Software -
    $balanceFiled.Intangibles - $balanceFiled.Goodwill - $balanceFiled.DefContracts -
    $septWC + $balanceFiled.DeferredTax
$grossOtherAssets = $balanceFiled.OtherAssets - $balanceFiled.Investments[1] - (Get-Total $balanceFiled.SwapsAsset)
$otherDebtClaims = (Get-Total $balanceFiled.SwapsLiab) - $balanceFiled.CurrentDerivative + $nonOpDebtClaims
$grossOtherOperatingLiabs = $balanceFiled.OtherLiabs - $otherDebtClaims + $balanceFiled.CurrentOperatingLease
Test-Invariant 'Independent other operating balance' $septOtherNet (
    $grossOtherAssets - $grossOtherOperatingLiabs + $balanceFiled.RestrictedCash +
    $balanceFiled.CustomerSettlementAssets - $balanceFiled.SettlementLiabs
)

$qSales = ([decimal]$published.RevenueFloor + $published.RevenueCeiling) / 2 - $filing.Revenue[1]
$qEbitda = ([decimal]$published.EbitdaFloor + $published.EbitdaCeiling) / 2 - $filing.AdjustedEBITDA[1]
$qChange = ([decimal]$published.TransformationFloor + $published.TransformationCeiling) / 2 -
    (Get-Total $published.Transformation9M)
$qDA = [decimal]$published.FullYearAdjustedDA - ($filing.DA[1] - $filing.PurchaseAmortization[1]) + $q4.PurchaseAmortization
$qEbit = $qEbitda - $qChange - $qDA
$qFreeCash = ([decimal]$published.FreeCashFloor + $published.FreeCashCeiling) / 2 - $published.FreeCash9M
$expectedFinalSaleTaxes = [decimal]$published.SaleTaxExpected - $published.SaleTaxPaid
$valuationCash = $balanceFiled.Cash + ($qFreeCash - $expectedFinalSaleTaxes) * 2 / 3 +
    $published.PrepaidSaleFloor - $bridge.SaleFriction - $bridge.DebtRepayment
$remainingTaxes = $expectedFinalSaleTaxes / 3
$netBridgeAssets = $valuationCash - $cashHeld + $outsideInvestments - $nonOpDebtClaims - $remainingTaxes

$bal0 = @{
    Fixed = [decimal]$balanceFiled.Property + $balanceFiled.Software +
        (([decimal]$q4.Capex - $qDA + $q4.IntangibleAmortization + $q4.ContractAmortization) * 2 / 3)
    Intangible = [decimal]$balanceFiled.Intangibles - ([decimal]$q4.IntangibleAmortization * 2 / 3)
    Contract = [decimal]$balanceFiled.DefContracts + (([decimal]$q4.ContractAdditions - $q4.ContractAmortization) * 2 / 3)
    WC = $septWC + ([decimal]$q4.WorkingCapital * 2 / 3)
    Tax = [decimal]$balanceFiled.DeferredTax
    Debt = $openingBookDebt - $bridge.DebtRepayment
}
$otherOperatingWithCashAndGoodwill = $septOtherNet - $bridge.SaleOperatingBookValue +
    $balanceFiled.Goodwill + $cashHeld
function Get-Capital($balance) {
    $balance.Fixed + $balance.Intangible + $balance.Contract + $balance.WC - $balance.Tax +
        $otherOperatingWithCashAndGoodwill
}
$bal0.Equity = (Get-Capital $bal0) - $bal0.Debt - $fixedFunding - $balanceFiled.NCI

$qRevenue = [decimal[]]@(
    $q4.BankRecurring, $q4.BankNonrecurring, $q4.CapitalRecurring,
    ($qSales - $q4.BankRecurring - $q4.BankNonrecurring - $q4.CapitalRecurring - $q4.Corporate),
    $q4.Corporate
)
$full2026 = [decimal[]]@(
    ($published.BankRecurring9M + $qRevenue[0] - (Get-Total $published.PrepaidRevenue9M)),
    ($published.Bank9M - $published.BankRecurring9M + $qRevenue[1]),
    ($published.MarketRecurring9M + $qRevenue[2]),
    ($published.Market9M - $published.MarketRecurring9M + $qRevenue[3]),
    ($published.Corporate9M + $qRevenue[4])
)
$treasuryAndPremium = '{0:F4} + {1:F4} = {2:F4}' -f $published.TreasuryYield,$published.ERP,$rate

# Fiscal forecast split is a matrix over recurring and nonrecurring product groups.
# Expense treatment is independent from the prior model's row computations.
function Expand-Operations([string]$outcome, [bool]$flat) {
    $drivers = $scenarios[$outcome].Drivers
    $growthPaths = @('BankRecurringGrowth','BankNonrecurringGrowth','CapitalRecurringGrowth','CapitalNonrecurringGrowth','CorporateGrowth')
    $grossPaths = @('BankRecurringGross','BankNonrecurringGross','CapitalRecurringGross','CapitalNonrecurringGross')
    $estimates = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $full2026.Clone()
    for ($i=0; $i -lt 10; $i++) {
        $revenueByGroup = [decimal[]]::new(5)
        $gross = [decimal]0
        for ($segment=0; $segment -lt 5; $segment++) {
            $revenueByGroup[$segment] = $priorRevenue[$segment] * (1 + $drivers[$growthPaths[$segment]][$i])
            $segmentGross = $corporateGrossMargin
            if ($segment -lt 4) { $segmentGross = $drivers[$grossPaths[$segment]][$i] }
            $gross += $revenueByGroup[$segment] * $segmentGross
        }
        $revenue = Get-Total $revenueByGroup
        $sgar = $revenue * ($drivers.SalesRate[$i] + $drivers.ExpensedResearchRate[$i] + $drivers.AdminRate[$i])
        $sbc = $revenue * $sbcRate
        $transition = $drivers.Integration[$i]
        $purchase = $purchaseAmort[$i]
        $depreciation = $revenue * $ordinaryDARate[$i] + $purchase
        $intAmort = $intangibleAmort[$i]
        $contractAmort = $revenue * $contractAmortRate[$i]
        $contractAdd = $revenue * $drivers.ContractAdditionRate[$i]
        $investment = $revenue * $drivers.CapexRate[$i]
        $costDebt = $drivers.InterestRate[$i]
        $fiscalSales = [decimal]0
        $fiscalEBIT = [decimal]0
        if ($i -eq 0) {
            $fiscalSales = $revenue
            $fiscalEBIT = $gross - $sgar - $sbc - $transition - $depreciation
            # The December portion enters once, separately from 11 months of FY27.
            $grossQuarter = $qEbitda + $q4.StockCompensation +
                $qSales * ($incumbent.SalesRate[0] + $incumbent.ExpensedResearchRate[0] + $incumbent.AdminRate[0])
            $gross = (11 * $gross + 4 * $grossQuarter) / 12
            $quarterSGAR = $qSales * ($incumbent.SalesRate[0] + $incumbent.ExpensedResearchRate[0] + $incumbent.AdminRate[0])
            $sgar = (11 * $sgar + 4 * $quarterSGAR) / 12
            $sbc = (11 * $sbc + 4 * $q4.StockCompensation) / 12
            $transition = (11 * $transition + 4 * $qChange) / 12
            $purchase = (11 * $purchase + 4 * $q4.PurchaseAmortization) / 12
            $depreciation = (11 * $depreciation + 4 * $qDA) / 12
            $intAmort = (11 * $intAmort + 4 * $q4.IntangibleAmortization) / 12
            $contractAmort = (11 * $contractAmort + 4 * $q4.ContractAmortization) / 12
            $contractAdd = (11 * $contractAdd + 4 * $q4.ContractAdditions) / 12
            $investment = (11 * $investment + 4 * $q4.Capex) / 12
            $costDebt = (11 * $costDebt + $q4.InterestRate) / 12
            for ($segment=0; $segment -lt 5; $segment++) {
                $revenueByGroup[$segment] = (11 * $revenueByGroup[$segment] + 4 * $qRevenue[$segment]) / 12
            }
            $revenue = Get-Total $revenueByGroup
        }
        $priorRevenue = $revenueByGroup
        $closingWC = $revenue * $drivers.WorkingCapitalRate[$i]
        $railSale = [decimal]0
        if ($outcome -eq 'B') {
            $railSale = (1 - $rail.Substitution) *
                ($rail.PlatformFee * $rail.Participants[$i] + $rail.FeePerTransaction * $rail.Transactions[$i])
            $revenue += $railSale
            $gross += $railSale * $rail.DirectMargin[$i]
            $sgar += $rail.ExtraOverhead[$i]
            $sbc += $railSale * $sbcRate
            $depreciation += $rail.ExtraDA[$i]
            $investment += $rail.ExtraCapex[$i]
            $closingWC += $railSale * $rail.ExtraNetWorkingCapitalRate
        }
        $opProfit = $gross - $sgar - $sbc - $transition - $depreciation
        $g = [decimal]$scenarios[$outcome].Growth
        $incrementalReturn = [decimal]$scenarios[$outcome].Return
        if ($incrementalReturn -eq 0) { $incrementalReturn = $rate }
        $capexRequired = $opProfit * (1 - $normalizedBookTax) * $g / $incrementalReturn -
            $closingWC * $g / (1 + $g) + $depreciation - $contractAdd
        $investment = (1 - $capexFade[$i]) * $investment + $capexFade[$i] * $capexRequired
        if ($flat -and $i -ge $preFadeYear) {
            $preFade = $estimates[$preFadeYear-1]
            $revenueRatio = $revenue / $preFade.Revenue
            $intAmort *= ($preFade.DA * $revenueRatio / $depreciation)
            $contractAmort *= ($preFade.DA * $revenueRatio / $depreciation)
            $depreciation = $preFade.DA * $revenueRatio
            $opProfit = $preFade.EBIT * $revenueRatio
            $investment = $preFade.Capex * $revenueRatio
            $closingWC = $preFade.WC * $revenueRatio
        }
        $estimates.Add([pscustomobject]@{
            Year = $i + 1; Revenue = $revenue; RailSales = $railSale; FY27Revenue = $fiscalSales; FY27EBIT = $fiscalEBIT
            Gross = $gross; SBC = $sbc; DA = $depreciation; EBIT = $opProfit; Purchase = $purchase
            Change = $transition; IntangibleDA = $intAmort; ContractDA = $contractAmort
            ContractAdd = $contractAdd; Capex = $investment; WC = $closingWC
            InterestRate = $costDebt; CreditEBITDA = $opProfit + $depreciation + $transition + $sbc
        })
    }
    $estimates
}

function Get-GoodwillTaxBenefit([int]$period) {
    # Period 10 ends November 2036. 180 months runs Jan 2026 through Dec 2040.
    $start = ([datetime]'2026-11-30').AddYears($period-1).AddDays(1)
    $end = ([datetime]'2026-11-30').AddYears($period)
    $expiry = [datetime]::new($lastGoodwillTaxYear,12,31)
    if ($start -gt $expiry) { return [decimal]0 }
    if ($end -gt $expiry) { $end = $expiry }
    $months = [decimal](12 * ($end.Year - $start.Year) + ($end.Month - $start.Month) + 1)
    $months * $deductibleGoodwill * $federalStatutory / ($goodwillTaxYears * 12)
}

function Get-NetBorrow([decimal]$investment,[decimal]$headroom,[bool]$suspendBorrow) {
    $netBorrowing = [math]::Min($investment * $fundingShare,$headroom)
    if ($suspendBorrow) { return [math]::Min([decimal]0,$netBorrowing) }
    $netBorrowing
}

function Get-LateTaxPV([decimal]$hurdle,[decimal]$discountDivisor10,
    [decimal]$costDebt,[decimal]$growth,[decimal]$openingDebtDelta,[bool]$suspendBorrow) {
    $debtDelta = $openingDebtDelta
    $presentValue = [decimal]0
    $divisor = $discountDivisor10
    for ($p=11; $p -le 15; $p++) {
        $divisor *= (1 + $hurdle)
        $relief = Get-GoodwillTaxBenefit $p
        # Lower cash taxes supply operating funding and reduce debt issuance.
        $borrowingDelta = [decimal]0
        if (!$suspendBorrow) { $borrowingDelta = -$fundingShare * $relief }
        $savedInterestAfterTax = -$debtDelta * $costDebt * (1 - $normalizedBookTax)
        $presentValue += ($relief + $borrowingDelta + $savedInterestAfterTax) / $divisor
        $debtDelta += $borrowingDelta
    }
    # With identical steady-state net investment after expiry, the debt
    # difference accumulated while the deduction was available is constant.
    $permanentInterestDelta = -$debtDelta * $costDebt * (1 - $normalizedBookTax)
    # Remove the opening debt saving already included in the Gordon cash flow.
    $openingInterestDelta = -$openingDebtDelta * $costDebt * (1 - $normalizedBookTax)
    $presentValue + $permanentInterestDelta / $hurdle / $divisor -
        $openingInterestDelta / ($hurdle - $growth) / $discountDivisor10
}

function Price-Case([string]$outcome,[decimal]$hurdle,
    [bool]$suspendBorrow,[bool]$flat,[bool]$taxCorrection) {
    $ops = @(Expand-Operations $outcome $flat)
    $bs = $bal0.Clone()
    $previousCap = Get-Capital $bs
    $terminalOpeningDebtDelta = [decimal]0
    $discountDivisor = [decimal]1
    $npvOperating = [decimal]0
    $yearRows = [System.Collections.Generic.List[object]]::new()
    for ($j=0;$j -lt 10;$j++) {
        $v = $ops[$j]
        $yearOldDebt = $bs.Debt
        $interest = $yearOldDebt * $v.InterestRate
        $pretax = $v.EBIT - $interest
        $provision = [math]::Max([decimal]0,$pretax * $normalizedBookTax)
        $taxable = $pretax + ($v.Purchase + $v.Change) * $cashTaxAddbackWeight[$j]
        $relief = [decimal]0
        if ($taxCorrection -and $j -eq 9) { $relief = Get-GoodwillTaxBenefit 10 }
        $taxPayment = [math]::Max([decimal]0,$taxable * $cashTaxRate[$j] - $taxCarryBenefit[$j] - $relief)
        $bookEarnings = $pretax - $provision - $nciIncome
        $oldWorkingCapital = $bs.WC
        $taxAccrual = $provision - $taxPayment
        $intDA = [math]::Min($bs.Intangible,$v.IntangibleDA)
        $bs.Fixed += $v.Capex - $v.DA + $intDA + $v.ContractDA
        $bs.Intangible -= $intDA
        $bs.Contract += $v.ContractAdd - $v.ContractDA
        $bs.WC = $v.WC
        $bs.Tax += $taxAccrual
        $closingCapital = Get-Capital $bs
        $assetInvestment = $closingCapital - $previousCap
        $otherInvestment = $v.ContractAdd - $taxAccrual
        $formulaInvestment = $v.Capex - $v.DA + ($v.WC - $oldWorkingCapital) + $otherInvestment
        Test-Invariant "$outcome P$($j+1) investment from asset movement" $assetInvestment $formulaInvestment

        $headroom = $credit.MaximumNetLeverage * $v.CreditEBITDA -
            $yearOldDebt + $credit.QualifiedCash - $credit.PrincipalOverCarryingValue
        $issued = Get-NetBorrow $assetInvestment $headroom $suspendBorrow
        if ($relief -gt 0) {
            $terminalOpeningDebtDelta = $issued - (Get-NetBorrow ($assetInvestment + $relief) $headroom $suspendBorrow)
        }
        $cashToCommon = $bookEarnings + $v.DA - $v.Capex - ($v.WC - $oldWorkingCapital) -
            $otherInvestment + $issued
        Test-Invariant "$outcome P$($j+1) owner cash" $cashToCommon ($bookEarnings - $assetInvestment + $issued)
        $bs.Debt += $issued
        $bs.Equity += $bookEarnings - $cashToCommon
        Test-Invariant "$outcome P$($j+1) book balance" ($bs.Debt + $bs.Equity + $fixedFunding + $balanceFiled.NCI) $closingCapital
        $previousCap = $closingCapital
        $discountDivisor *= (1 + $hurdle)
        $npvOperating += $cashToCommon / $discountDivisor
        $yearRows.Add([pscustomobject][ordered]@{
            Period = $j+1; Revenue = $v.Revenue; EBIT = $v.EBIT; DA = $v.DA; Margin = $v.EBIT/$v.Revenue
            Capex = $v.Capex; WC = $v.WC; Investment = $assetInvestment; Borrowing = $issued
            TaxPaid = $taxPayment; NI = $bookEarnings; OwnerCash = $cashToCommon; PV = $cashToCommon/$discountDivisor
            Assets = $closingCapital; Debt = $bs.Debt; Equity = $bs.Equity; CostDebt = $v.InterestRate
        })
    }
    $end = $ops[-1]
    $g = [decimal]$scenarios[$outcome].Growth
    $capitalReturn = [decimal]$scenarios[$outcome].Return
    if ($capitalReturn -eq 0) { $capitalReturn = $hurdle }
    $termEBIT = $end.EBIT * (1 + $g)
    $termNOPAT = $termEBIT * (1 - $normalizedBookTax)
    $investmentNext = $g * $termNOPAT / $capitalReturn
    $nextBorrowing = $investmentNext * $fundingShare
    if ($suspendBorrow) { $nextBorrowing = [decimal]0 }
    $assetRatioTerm = ($end.Capex - $end.DA + $end.ContractAdd) * (1+$g) + $g * $end.WC
    if (!$flat -and $hurdle -eq $rate) {
        Test-Invariant "$outcome recurring asset-ratio terminal investment" $assetRatioTerm $investmentNext
    }
    $termInterest = $bs.Debt * $end.InterestRate
    $termNI = $termNOPAT - $termInterest * (1 - $normalizedBookTax) - $nciIncome * (1 + $g)
    $termCash = $termNI - $investmentNext + $nextBorrowing
    $term = $termCash / ($hurdle-$g)
    $retainedGoodwill = [decimal]0
    if ($taxCorrection) {
        $retainedGoodwill = Get-LateTaxPV $hurdle $discountDivisor $end.InterestRate $g `
            $terminalOpeningDebtDelta $suspendBorrow
    }
    $totalValue = $npvOperating + $term / $discountDivisor + $netBridgeAssets + $retainedGoodwill
    [pscustomobject][ordered]@{
        ID = $outcome; Corrected = $taxCorrection; PerShare = [math]::Max([decimal]0,$totalValue/$published.Shares)
        RawPerShare = $totalValue/$published.Shares; PresentExplicit = $npvOperating
        TerminalPV = $term/$discountDivisor; LateTaxPV = $retainedGoodwill
        TerminalInvestment = $investmentNext; TerminalNI = $termNI; TerminalDebtIssued = $nextBorrowing
        TerminalNOPAT = $termNOPAT; TerminalCash = $termCash; UndiscountedTerminal = $term
        TerminalR = $capitalReturn; Period1Debt = $yearRows[0].Debt
        FY2027 = $ops[0].FY27Revenue; FY2027EBIT = $ops[0].FY27EBIT
        Rows = $yearRows
    }
}

function Price-Distress([decimal]$hurdle) {
    $ownerResidual = ([decimal]$distress.Revenue * $distress.OperatingMargin * (1 - $normalizedBookTax) -
        $distress.ReinvestmentNetOfDA) / $hurdle + $distress.FreeCashAtResolution -
        $distress.PendingDebtPrincipal - $distress.PriorityAndRestructuring
    $discountDivisor = [decimal]1
    for ($p=0;$p -lt $distress.Year;$p++) { $discountDivisor *= (1+$hurdle) }
    $raw = $ownerResidual / $discountDivisor / $published.Shares
    [pscustomobject]@{ID='D';RawPerShare=$raw;PerShare=[math]::Max([decimal]0,$raw);NominalResidual=$ownerResidual}
}

'Dated inputs and opening balance'
[pscustomobject][ordered]@{
    Discount = $treasuryAndPremium; ProbabilityTotal = Get-Total $priorOdds; SeptFundedDebt = $openingBookDebt
    SeptOperatingCapital = $septCapital; DebtShare = $fundingShare; SeptemberWC = $septWC
    OtherFinancing = $fixedFunding; StartingDebt = $bal0.Debt; NovemberCash = $valuationCash
    NovemberCapital = Get-Capital $bal0; NetExcessAssets = $netBridgeAssets
    Q4Sales = $qSales; Q4EBITDA = $qEbitda; Q4TransitionCost = $qChange
    Q4DA = $qDA; Q4EBIT = $qEbit; Q4FCFBeforeDispositionTaxes = $qFreeCash
    AnnualFederalGoodwillCashRelief = Get-GoodwillTaxBenefit 10
    LastPartialPeriodTaxRelief = Get-GoodwillTaxBenefit 15
} | Format-List
[pscustomobject]$ttm | Format-List

$baselineWeighted = [decimal]0
$correctedWeighted = [decimal]0
'ID|Original|Refuted|Effect|BaseLess100|BasePlus100|NoNewBorrowing|PreFadeRatios'
foreach ($label in @('A','B','C')) {
    $original = Price-Case $label $rate $false $false $false
    $revised = Price-Case $label $rate $false $false $true
    $lower = Price-Case $label ($rate-[decimal]0.01) $false $false $true
    $upper = Price-Case $label ($rate+[decimal]0.01) $false $false $true
    $noBorrow = Price-Case $label $rate $true $false $true
    $hold = Price-Case $label $rate $false $true $true
    $preFade = $hold.Rows[6]
    foreach ($heldYear in $hold.Rows[7..9]) {
        foreach ($line in @('EBIT','DA','Capex','WC')) {
            Test-Invariant "$label P$($heldYear.Period) fixed $line ratio" `
                ($heldYear.$line / $heldYear.Revenue) ($preFade.$line / $preFade.Revenue)
        }
    }
    $bp = $scenarios[$label].Probability
    $baselineWeighted += $original.PerShare * $bp
    $correctedWeighted += $revised.PerShare * $bp
    '{0}|{1:F8}|{2:F8}|{3:F8}|{4:F8}|{5:F8}|{6:F8}|{7:F8}' -f $label,$original.PerShare,$revised.PerShare,
        ($revised.PerShare-$original.PerShare),$lower.PerShare,$upper.PerShare,$noBorrow.PerShare,$hold.PerShare
    foreach ($case in @($original,$revised)) {
        $case | Select-Object -Property * -ExcludeProperty Rows | Format-List
        $visibleRows = @($case.Rows[0],$case.Rows[6],$case.Rows[9])
        if ($Detailed) { $visibleRows = @($case.Rows) }
        foreach ($entry in $visibleRows) {
            'P{0} Sales={1:F3} EBIT={2:F3} DA={3:F3} Capex={4:F3} WC={5:F3} NI={6:F3} Tax={7:F3} Inv={8:F3} DebtFlow={9:F3} Owner={10:F3} PV={11:F3} Capital={12:F3} Debt={13:F3} Equity={14:F3}' -f
                $entry.Period,$entry.Revenue,$entry.EBIT,$entry.DA,$entry.Capex,$entry.WC,$entry.NI,$entry.TaxPaid,
                $entry.Investment,$entry.Borrowing,$entry.OwnerCash,$entry.PV,$entry.Assets,$entry.Debt,$entry.Equity
        }
    }
    if ($Detailed) {
        $first = $original.Rows[0]
        $last = $original.Rows[-1]
        $addedSales = $last.Revenue - $first.Revenue
        $addedEBIT = $last.EBIT - $first.EBIT
        $addedPreDAOperatingProfit = $addedEBIT + $last.DA - $first.DA
        'P1 to P10 added revenue={0:F3}, added EBIT={1:F3}, added EBIT before DA={2:F3}, incremental EBIT margin={3:P2}' -f `
            $addedSales,$addedEBIT,$addedPreDAOperatingProfit,($addedEBIT/$addedSales)
        'Unchanged-driver sensitivities, for original reproduction'
        $oldLower = Price-Case $label ($rate-[decimal]0.01) $false $false $false
        $oldUpper = Price-Case $label ($rate+[decimal]0.01) $false $false $false
        $oldNoBorrow = Price-Case $label $rate $true $false $false
        $oldHold = Price-Case $label $rate $false $true $false
        '{0}|{1:F8}|{2:F8}|{3:F8}|{4:F8}' -f $label,$oldLower.PerShare,$oldUpper.PerShare,$oldNoBorrow.PerShare,$oldHold.PerShare
        'Pre-fade sensitivity, P7 and P10'
        @($hold.Rows[6],$hold.Rows[9]) | Select-Object Period,Revenue,Margin,DA,Capex,WC,Debt | Format-List
    }
}
$d = Price-Distress $rate
$d | Format-List
'Original weighted: {0:F8}; corrected weighted: {1:F8}; effect: {2:+0.00000000;-0.00000000;0}' -f
    $baselineWeighted,$correctedWeighted,($correctedWeighted-$baselineWeighted)
