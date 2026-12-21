param(
    [string]$Assumption = '',
    [decimal]$Value = 0,
    [ValidateSet('Base','Minus100','Plus100','NoNewDebt','PreFade')][string]$Mode = 'Base',
    [switch]$BeforeEvidence,
    [switch]$Export,
    [switch]$ReturnObject
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# All dollars and payment volumes are in billions, shares and users in billions.
# Source: 19 Dec 2026 as-of, Treasury par curve (18 Dec) and Damodaran monthly ERP (1 Dec).
$treasury10 = [decimal]0.0498
$equityPremium = [decimal]0.0462
$valuationDate = [datetime]'2026-12-19'
$basicShares = [decimal]0.830658298
$dilutedIncrement = [decimal]0.009

# PayPal Q3 2026 Form 10-Q, balance sheet, Notes 5, 8, 11, 12 and liquidity.
$bookEquity = [decimal]19.483
$grossCompanyDebt = [decimal]13.472
$financeLeaseDebt = [decimal]0.011
$liquidPortfolio = [decimal]13.337
$investmentsBook = [decimal]1.728
$requiredCash = [decimal]5.50
$trappedCash = [decimal]2.00
$customerAssets = [decimal]38.424
$customerLiabilities = [decimal]40.924
$designatedLoanFunding = [decimal]2.50
$loansHeldForSale = [decimal]3.687
$loansHeldForInvestment = [decimal]5.618
$tradeReceivable = [decimal]0.716
$prepaids = [decimal]1.824
$accountsPayable = [decimal]0.152
$accruals = [decimal]4.281
$otherLongAssets = [decimal]3.461
$otherLongLiab = [decimal]3.310
$operatingLeaseAsset = [decimal]0.579
$operatingLeaseCurrent = [decimal]0.140
$operatingLeaseLong = [decimal]0.628
$financeLeaseCurrent = [decimal]0.005
$financeLeaseLong = [decimal]0.006
$fixedAssets = [decimal]1.705 + [decimal]0.154
$goodwill = [decimal]10.968

# Calendar bridge. Q4 2026 revenue/outlook anchor from PYPL 27 Oct 2026 earnings materials.
$quarterDays = [decimal]92
$q4AfterValuation = [decimal]12
$quarterShareOf27 = [decimal]0.26
$q4Revenue = [decimal]8.85
$q4Ebit = [decimal]1.57
$q4DA = [decimal]0.24
$q4Capex = [decimal]0.27
$q4CoreWcInvest = [decimal]0.05
$q4NetLoanInvest = [decimal]0.15
$q4Tax = [decimal]0.205
$octoberMaturity = [decimal]1.250
$octoberBuybackCash = [decimal]0.350
$declaredDividendPerShare = [decimal]0.14

# 2026E allocation is calibrated to FY26E $34.469B group revenue (9M actual plus Q4).
# Annual FY26E operating volume is approximately $1.945T (9M actual $1.438T + Q4E $0.507T).
$checkoutEligible2026 = [decimal]8150
$presentment2026 = [decimal]0.53
$selection2026 = [decimal]0.13
$approval2026 = [decimal]0.955
$checkoutYield2026 = [decimal]0.0303
$checkoutTicket2026 = [decimal]80
$averageFixedCheckoutFee = [decimal]0.30
$checkoutCrossBorderShare = [decimal]0.14
$checkoutCrossBorderPremium = [decimal]0.0075
$pspTpv2026 = [decimal]943
$pspCoreYield2026 = [decimal]0.01325
$pspAttachYield2026 = [decimal]0.00060
$monthlyActive2026 = [decimal]0.228
$consumerAdoption2026 = [decimal]0.35
$consumerPaidEvents2026 = [decimal]32
$consumerEffectivePrice2026 = [decimal]1.125
$consumerActivity2026 = $consumerAdoption2026 * $consumerPaidEvents2026 * $consumerEffectivePrice2026
$eligibleFloatYield2026 = [decimal]0.029
$creditYield2026 = [decimal]0.168
$baseCredit = $loansHeldForSale + $loansHeldForInvestment - $designatedLoanFunding

# Cyclical shock calibrated to a 10% absolute fall from P2 for a market otherwise growing 4.5%.
$cycleLevels = @([decimal]1, 1, ([decimal]0.90 / [decimal]1.045), [decimal]0.93, 1, 1, 1, 1, 1, 1)
$lossMultipliers = @([decimal]1, 1, [decimal]1.45, [decimal]1.15, 1, 1, 1, 1, 1, 1)
$marketRates = @([decimal]0.065,0.055,0.050,0.047,0.045,0.042,0.040,0.038,0.036,0.034)
$approvalRates = @([decimal]0.955,0.957,0.948,0.951,0.958,0.959,0.960,0.960,0.960,0.960)
$baseCashCost = @{Support=[decimal]1.50; Marketing=[decimal]1.80; Tech=[decimal]2.55; Admin=[decimal]1.70; Change=[decimal]0.20}
$fixedCostInflation = [decimal]0.023
$daeStart = [decimal]0.0275
$sbcStart = [decimal]0.0315
$ordinaryCreditLoss = [decimal]0.064
$consumerPaymentLossPerActive = [decimal]0.70
$consumerTransactionCostPerActive = [decimal]5.40
$checkoutFraud = [decimal]0.00095
$processorFraud = [decimal]0.00044
$throughCycleLossLoad = [decimal]0.055
$startingInterest = [decimal]0.040
$rateFade = @([decimal]0,0.16,0.33,0.48,0.60,0.70,0.79,0.84,0.90,0.95)
$capitalFade = @([decimal]0,0,0,0,0.1,0.25,0.45,0.65,0.85,1)
$preFadeYear = 7

# D occurs at the end of P4. Consideration is unlevered transaction proceeds.
$processorRetained = [decimal]0.10
$processorOverheadAllocation = [decimal]0.18
$divestedFixed = [decimal]0.55
$divestedWc = [decimal]1.60
$divestedGoodwill = [decimal]3.60
$dealTaxAndCosts = [decimal]0.12
$dealDebtRetired = [decimal]3.00
$tradeStandaloneMultiples = [decimal]9.75

# E waterfall is a stress estimation, not a mark of assets in the going concerns.
$distressPeriod = 2
$distressUnrestrictedCash = [decimal]9.50
$distressInvestmentProceeds = [decimal]0.85
$distressLoanRecovery = [decimal]0.58
$distressResidualBusiness = [decimal]2.0
$distressOtherOperatingClaims = [decimal]7.50
$distressWindDown = [decimal]3.50
$probability = [ordered]@{A=[decimal]0.50;B=[decimal]0.30;C=[decimal]0.15;D=[decimal]0.04;E=[decimal]0.01}

# Adjustable evidence inputs. CheckoutSelection is a multiplicative mature cohort choice factor.
# TerminalCheckoutYieldShift and ProcessorSpreadShift are absolute decimal prices per routed dollar.
# Only one input is varied on each sensitivity run. R is absolute for the moated outcomes.
$inputs = [ordered]@{
    TerminalGrowth=[decimal]0.030
    TerminalCheckoutYieldShift=[decimal]-0.0004
    CheckoutSelection=[decimal]1
    CheckoutFundingRate=[decimal]0.0110
    ProcessorSpreadShift=[decimal]0.0002
    NetOperatingSavings=[decimal]0.65
    CashTax=[decimal]0.210
    RefinanceCost=[decimal]0.0535
    MatureSbc=[decimal]0.027
    ConsumerMonetization=[decimal]1
    MatureLoanIntensityShift=[decimal]0
    CapexShift=[decimal]0
    MatureWcShift=[decimal]0
    MoatReturn=[decimal]0.14
    StrategicRecovery=[decimal]0.80
    MinimumOperatingCash=[decimal]5.50
    CarveoutMultiple=$tradeStandaloneMultiples
    CycleRetention=[decimal]1
}
if ($BeforeEvidence) {
    $inputs.TerminalCheckoutYieldShift = [decimal]0
    $inputs.ProcessorSpreadShift = [decimal]0
}
if ($Assumption) {
    if (-not $inputs.Contains($Assumption)) { throw "Unknown input $Assumption" }
    $inputs[$Assumption] = $Value
}
$requiredCash = $inputs.MinimumOperatingCash

# These are conditional paths for prices, traffic and monetized use, not consolidated revenue targets.
$path = @{
    A=@{
        Present=@(.012,.012,.010,.009,.008,.006,.004,.003,.002,0)
        Selection=@(-.022,-.010,-.005,0,.002,.002,.001,.001,0,0)
        WalletPrice=@(302,301,299,297,296,295,294,293,293,293)
        PspGrowth=@(.086,.081,.074,.070,.065,.058,.051,.045,.040,.036)
        PspPrice=@(132.1,131,130,129,128,127,126.5,126,125.5,125)
        Attach=@(6.5,7.0,7.6,8.1,8.6,9.0,9.4,9.7,10.0,10.2)
        Active=@(.013,.015,.017,.019,.019,.018,.016,.014,.011,.009)
        Adoption=@(.36,.375,.382,.395,.409,.420,.431,.442,.451,.460)
        PaidEvents=@(33,33.2,34,34.6,35,36,36.7,37.2,37.5,38)
        PaidPrice=[decimal]1.09; IncrementalConsumerCost=[decimal]0.19; CrossBorderChange=[decimal]0
        NetLoanRatio=@(.201,.194,.188,.178,.170,.163,.156,.151,.147,.144)
        Capex=@(.026,.027,.028,.028,.028,.0275,.027,.0265,.026,.026)
        WcMature=[decimal]0.155; DaMature=[decimal]0.0250; DebtRisk=[decimal]0
        CheckoutCostEnd=[decimal]0.0108; ProcessorCostEnd=[decimal]0.01020; TaxDiff=[decimal]0
    }
    B=@{
        Present=@(-.005,-.013,-.012,-.011,-.007,-.005,-.003,-.001,0,0)
        Selection=@(-.069,-.110,-.098,-.077,-.055,-.040,-.025,-.011,-.004,0)
        WalletPrice=@(298,291,284,276,270,266,263,261,260,260)
        PspGrowth=@(.078,.070,.065,.060,.054,.050,.045,.041,.037,.034)
        PspPrice=@(131.8,130.5,129,128,127,126,125,124.8,124.5,124.2)
        Attach=@(6.4,6.8,7.2,7.6,8.0,8.4,8.8,9.0,9.2,9.3)
        Active=@(.008,.008,.010,.009,.008,.008,.007,.006,.005,.005)
        Adoption=@(.353,.358,.362,.367,.371,.375,.379,.383,.387,.390)
        PaidEvents=@(32.8,33.2,33.6,34,34.3,34.6,35,35.3,35.6,36)
        PaidPrice=[decimal]1.125; IncrementalConsumerCost=[decimal]0.19; CrossBorderChange=[decimal]-0.02
        NetLoanRatio=@(.200,.188,.174,.158,.145,.135,.129,.126,.125,.125)
        Capex=@(.026,.027,.028,.027,.026,.0255,.025,.0245,.0245,.0245)
        WcMature=[decimal]0.165; DaMature=[decimal]0.0240; DebtRisk=[decimal]0.006
        CheckoutCostEnd=[decimal]0.0116; ProcessorCostEnd=[decimal]0.01065; TaxDiff=[decimal]0.005
    }
    C=@{
        Present=@(.018,.024,.025,.025,.020,.015,.011,.007,.004,.001)
        Selection=@(-.006,.014,.027,.037,.043,.036,.026,.014,.006,.001)
        WalletPrice=@(304,305,307,309,312,313,313,312,310,308)
        PspGrowth=@(.093,.086,.081,.075,.068,.061,.054,.047,.041,.037)
        PspPrice=@(132.4,131.7,131,130.3,129.8,129.3,129,128.7,128.5,128.3)
        Attach=@(6.7,7.3,8,8.8,9.6,10.4,11.1,11.7,12.0,12.3)
        Active=@(.022,.037,.050,.052,.048,.041,.034,.026,.019,.012)
        Adoption=@(.366,.407,.456,.483,.521,.552,.581,.600,.612,.620)
        PaidEvents=@(32,32.5,35,39,43,46,48.5,50.1,52,53)
        PaidPrice=[decimal]1.23; IncrementalConsumerCost=[decimal]0.32; CrossBorderChange=[decimal]0.01
        NetLoanRatio=@(.207,.221,.241,.247,.246,.238,.228,.215,.200,.187)
        Capex=@(.029,.032,.033,.034,.034,.033,.032,.030,.0285,.028)
        WcMature=[decimal]0.153; DaMature=[decimal]0.0265; DebtRisk=[decimal]0.001
        CheckoutCostEnd=[decimal]0.0104; ProcessorCostEnd=[decimal]0.01005; TaxDiff=[decimal]0
    }
}
$path.D = $path.A

function Get-Factor([decimal]$step, [int]$periods) {
    [decimal]$answer = 1
    for ($j=0; $j -lt $periods; $j++) { $answer *= $step }
    return $answer
}
if ((Get-Factor ([decimal]1.10) 2) -ne [decimal]1.21) { throw 'Decimal compound test failed.' }
if (([decimal]121 / (Get-Factor ([decimal]1.10) 2)) -ne 100) { throw 'Known discount check failed.' }

# Reclassify the September balance sheet and verify the sources and uses relationship.
$septDebt = $grossCompanyDebt + $financeLeaseDebt
$septFinancialSurplus = $liquidPortfolio - $requiredCash - $trappedCash
$septWc = $requiredCash + $trappedCash + $tradeReceivable + $prepaids - ($accountsPayable + $accruals - $operatingLeaseCurrent - $financeLeaseCurrent)
$leaseLiab = $operatingLeaseCurrent + $operatingLeaseLong
$septOtherAssets = $otherLongAssets - $operatingLeaseAsset
$septOtherLiab = $otherLongLiab - $operatingLeaseLong - $financeLeaseLong
$septOtherNet = $septOtherAssets - $septOtherLiab
$septLeaseNet = $operatingLeaseAsset - $leaseLiab
$septSettlementNet = $customerAssets - ($customerLiabilities - $designatedLoanFunding)
$septIc = $septWc + $baseCredit + $fixedAssets + $goodwill + $septOtherNet + $septLeaseNet + $septSettlementNet
if ($septIc -ne ($bookEquity + $septDebt - $septFinancialSurplus - $investmentsBook)) { throw 'September operating balance sheet does not reconcile.' }
$leverage = $septDebt / $septIc

$stubFraction = $q4AfterValuation / $quarterDays
$elapsed = 1 - $stubFraction
$q4NormalizedNi = ($q4Ebit - $septDebt * $startingInterest / 4) * (1 - $q4Tax)
$q4Investment = $q4Capex - $q4DA + $q4CoreWcInvest + $q4NetLoanInvest
$preValOperatingCash = ($q4NormalizedNi - $q4Investment) * $elapsed
$declaredDividend = $basicShares * $declaredDividendPerShare
$openingDebt = $septDebt - $octoberMaturity
$excess = $septFinancialSurplus + $investmentsBook * $inputs.StrategicRecovery - $octoberMaturity - $octoberBuybackCash - $declaredDividend + $preValOperatingCash
$openingWc = $septWc + $q4CoreWcInvest * $elapsed
$openingLoan = $baseCredit + $q4NetLoanInvest * $elapsed
$openingFixed = $fixedAssets + ($q4Capex - $q4DA) * $elapsed
$valuationIc = $septIc + $q4Investment * $elapsed
$shares = $basicShares + $dilutedIncrement
$baseRate = $treasury10 + $equityPremium
$rate = $baseRate
if ($Mode -eq 'Minus100') { $rate -= [decimal]0.01 }
if ($Mode -eq 'Plus100') { $rate += [decimal]0.01 }
$g = $inputs.TerminalGrowth
if ($rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
$onePeriodDiscount = 1 / (1 + $rate)
$fy26CheckTpv = $checkoutEligible2026 * $presentment2026 * $selection2026 * $approval2026
$fy26CheckoutRevenue = $fy26CheckTpv * $checkoutYield2026
$fy26PspRevenue = $pspTpv2026 * ($pspCoreYield2026 + $pspAttachYield2026)
$fy26ConsumerRevenue = $monthlyActive2026 * $consumerActivity2026 + $customerAssets * $eligibleFloatYield2026 + $baseCredit * $creditYield2026
$fy26Revenue = $fy26CheckoutRevenue + $fy26PspRevenue + $fy26ConsumerRevenue
$fy26ModelScale = ([decimal]25.619 + $q4Revenue) / $fy26Revenue
$fy26ConsumerRevenue *= $fy26ModelScale
$fy26CheckoutRevenue *= $fy26ModelScale
$fy26PspRevenue *= $fy26ModelScale
$fy26Revenue = [decimal]25.619 + $q4Revenue

function Get-Scenario([string]$id) {
    $a = $path[$id]
    [decimal]$market = $checkoutEligible2026
    [decimal]$present = $presentment2026
    [decimal]$selection = $selection2026
    [decimal]$pspVolume = $pspTpv2026
    [decimal]$actives = $monthlyActive2026
    [decimal]$debt = $openingDebt
    [decimal]$wc = $openingWc
    [decimal]$loan = $openingLoan
    [decimal]$fixed = $openingFixed
    [decimal]$gw = $goodwill
    [decimal]$otherNet = $septOtherNet
    [decimal]$leaseNet = $septLeaseNet
    [decimal]$opEquity = $valuationIc - $openingDebt
    [decimal]$priorRevenue = $fy26Revenue
    [decimal]$df = 1
    [decimal]$pv = 0
    $rows = New-Object 'System.Collections.Generic.List[object]'
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $phase = [decimal]$i / 9
        $inflation = Get-Factor (1 + $fixedCostInflation) $year
        $cycle = 1 - (1 - [decimal]$cycleLevels[$i]) * $inputs.CycleRetention
        $consumerCycle = 1 - (1 - $cycle) * [decimal]0.45
        $market *= 1 + [decimal]$marketRates[$i]
        $present *= 1 + [decimal]$a.Present[$i]
        $selection *= 1 + [decimal]$a.Selection[$i]
        $pspVolume *= 1 + [decimal]$a.PspGrowth[$i]
        $actives *= 1 + [decimal]$a.Active[$i]
        $selected = $selection * (1 + ($inputs.CheckoutSelection - 1) * $phase)
        $checkoutTpv = $market * $present * $selected * [decimal]$approvalRates[$i] * $cycle
        $pspTpvFull = $pspVolume * $cycle
        $domesticWalletYield = [decimal]$a.WalletPrice[$i] / 10000 - $averageFixedCheckoutFee / $checkoutTicket2026 - $checkoutCrossBorderShare * $checkoutCrossBorderPremium
        $checkoutTicket = $checkoutTicket2026 * $inflation
        $crossBorderMix = ($checkoutCrossBorderShare + [decimal]$a.CrossBorderChange * $phase) * (1 - [decimal]0.45 * (1 - $cycle))
        $checkoutYield = $domesticWalletYield + $averageFixedCheckoutFee / $checkoutTicket + $crossBorderMix * $checkoutCrossBorderPremium + $inputs.TerminalCheckoutYieldShift * $phase
        $pspYield = ([decimal]$a.PspPrice[$i] + [decimal]$a.Attach[$i]) / 10000
        $checkoutRevenue = $checkoutTpv * $checkoutYield * $fy26ModelScale
        $pspFullRevenue = $pspTpvFull * $pspYield * $fy26ModelScale
        $floatBalance = $customerAssets * ($actives / $monthlyActive2026) * $consumerCycle
        if ($id -eq 'C') { $floatBalance *= 1 + [decimal]0.33 * $phase }
        $floatInterest = $floatBalance * $eligibleFloatYield2026
        $consumerFeeRevenue = $actives * [decimal]$a.Adoption[$i] * [decimal]$a.PaidEvents[$i] * [decimal]$a.PaidPrice * $consumerCycle * (1 + ($inputs.ConsumerMonetization - 1) * $phase)
        # Solve the loan interest and loan balance simultaneously, using the modeled loan book and
        # the ratio of net loan assets to consolidated revenue on the relevant operating perimeter.
        $scope = [decimal]1
        if ($id -eq 'D' -and $year -ge 5) { $scope = $processorRetained }
        $pspRevenue = $pspFullRevenue * $scope
        $loanRatio = [decimal]$a.NetLoanRatio[$i] + $inputs.MatureLoanIntensityShift * $phase
        if ($scope -lt 1) { $loanRatio *= [decimal]1.38 }
        if ($year -eq 3) { $loanRatio += ([decimal]0.018 * $inputs.CycleRetention) }
        $otherConsumer = ($consumerFeeRevenue + $floatInterest) * $fy26ModelScale
        $revenueBeforeCredit = $checkoutRevenue + $pspRevenue + $otherConsumer
        $creditYield = $creditYield2026 * $fy26ModelScale
        $loanTarget = $loanRatio * $revenueBeforeCredit / (1 - $loanRatio * $creditYield)
        $creditRevenue = $loanTarget * $creditYield
        $consumerRevenue = $otherConsumer + $creditRevenue
        if ($year -eq 1) {
            $fyKeep = 1 - $quarterShareOf27 * $stubFraction
            $checkoutRevenue = $checkoutRevenue * $fyKeep + $fy26CheckoutRevenue * ($q4Revenue / $fy26Revenue) * $stubFraction
            $pspRevenue = $pspRevenue * $fyKeep + $fy26PspRevenue * ($q4Revenue / $fy26Revenue) * $stubFraction
            $pspFullRevenue = $pspRevenue
            $consumerRevenue = $consumerRevenue * $fyKeep + $fy26ConsumerRevenue * ($q4Revenue / $fy26Revenue) * $stubFraction
            $creditRevenue = $creditRevenue * $fyKeep + $baseCredit * $creditYield * ($q4Revenue / $fy26Revenue) * $stubFraction
            $checkoutTpv = $checkoutTpv * $fyKeep + $fy26CheckTpv * ([decimal]143 / $fy26CheckTpv) * $stubFraction
            $pspTpvFull = $pspTpvFull * $fyKeep + [decimal]246 * $stubFraction
        }
        $rev = $checkoutRevenue + $pspRevenue + $consumerRevenue
        $fullRev = $rev + ($pspFullRevenue - $pspRevenue)
        $ratio = $fullRev / $fy26Revenue
        $checkoutCost = $inputs.CheckoutFundingRate + ([decimal]$a.CheckoutCostEnd - [decimal]0.0110) * $phase
        $pspCost = [decimal]0.01060 + ([decimal]$a.ProcessorCostEnd - [decimal]0.01060 + $inputs.ProcessorSpreadShift) * $phase
        $checkoutTx = $checkoutTpv * $checkoutCost
        $pspTx = $pspTpvFull * $pspCost * $scope
        $consumerTx = $actives * $consumerTransactionCostPerActive * ($inflation * [decimal]0.55 + [decimal]0.45) * $consumerCycle
        $incrementalConsumer = $consumerFeeRevenue - $actives * $consumerActivity2026 * $inflation * $consumerCycle
        if ($incrementalConsumer -gt 0) { $consumerTx += [decimal]$a.IncrementalConsumerCost * $incrementalConsumer }
        $lossMult = 1 + ([decimal]$lossMultipliers[$i] - 1) * $inputs.CycleRetention + $throughCycleLossLoad * [decimal]$capitalFade[$i]
        $walletLoss = $checkoutTpv * $checkoutFraud * $lossMult
        $pspLoss = $pspTpvFull * $scope * $processorFraud * $lossMult
        $creditLossRate = $ordinaryCreditLoss
        if ($id -eq 'C') { $creditLossRate += [decimal]0.009 * $phase }
        $consumerLoss = ($loanTarget * $creditLossRate + $actives * $consumerPaymentLossPerActive) * $lossMult
        $support = $baseCashCost.Support * ([decimal]0.50 * $inflation + [decimal]0.50 * $ratio)
        $marketing = $baseCashCost.Marketing * $ratio
        $technology = $baseCashCost.Tech * ([decimal]0.56 * $inflation + [decimal]0.44 * $ratio)
        $admin = $baseCashCost.Admin * ([decimal]0.73 * $inflation + [decimal]0.27 * $ratio)
        $transformation = $baseCashCost.Change * $inflation
        if ($id -eq 'B') { $marketing *= (1 + [decimal]0.09 * $phase); $support *= (1 - [decimal]0.09 * $phase) }
        if ($id -eq 'C') { $marketing *= (1 + [decimal]0.16 * (1 - $phase)); $technology *= (1 + [decimal]0.08 * (1 - $phase)) }
        [decimal]$ramp = $year / [decimal]3
        if ($ramp -gt 1) { $ramp = 1 }
        $saving = $inputs.NetOperatingSavings * $ramp * $inflation
        if ($scope -lt 1) {
            $support *= [decimal]0.68; $marketing *= [decimal]0.76; $technology *= [decimal]0.70; $admin *= [decimal]0.82
            $saving *= [decimal]0.76
            $transformation += [decimal]0.35
            if ($year -eq 5) { $transformation += [decimal]0.30 }
            if ($year -eq 6) { $transformation += [decimal]0.12 }
        }
        $cashOpex = $support + $marketing + $technology + $admin + $transformation - $saving
        $sbcRatio = $sbcStart + ($inputs.MatureSbc - $sbcStart) * $phase
        $sbc = $rev * $sbcRatio
        $daRatio = $daeStart + ([decimal]$a.DaMature - $daeStart) * [decimal]$capitalFade[$i]
        $capexRatio = [decimal]$a.Capex[$i] + $inputs.CapexShift * $phase
        $wcRatio = $septWc / $fy26Revenue + ([decimal]$a.WcMature + $inputs.MatureWcShift - $septWc / $fy26Revenue) * $phase
        $da = $rev * $daRatio
        $capex = $rev * $capexRatio
        $tx = $checkoutTx + $pspTx + $consumerTx
        $losses = $walletLoss + $pspLoss + $consumerLoss
        $ebit = $rev - $tx - $losses - $cashOpex - $sbc - $da
        if ($Mode -eq 'PreFade' -and $year -gt $preFadeYear) {
            $pre = $rows[$preFadeYear-1]
            $ebit = $rev * $pre.EbitMargin
            $daRatio = $pre.DaRatio
            $capexRatio = $pre.CapexRatio
            $wcRatio = $pre.WcRatio
            $da = $rev * $daRatio
            $capex = $rev * $capexRatio
            $cashOpex = $rev - $tx - $losses - $sbc - $da - $ebit
        }
        $interestRate = $startingInterest + ($inputs.RefinanceCost + [decimal]$a.DebtRisk - $startingInterest) * [decimal]$rateFade[$i]
        $interest = $debt * $interestRate
        # Earnings on customer float already enter revenue. Only yield on the retained corporate
        # operating liquidity appears separately below EBIT. Excess portfolio earnings are removed.
        $retainedLiquidityYield = [decimal]0.019
        $liquidityBalance = ($requiredCash + $trappedCash) * ($rev / $fy26Revenue)
        $operatingInterest = $liquidityBalance * $retainedLiquidityYield
        $taxRate = $inputs.CashTax + [decimal]$a.TaxDiff
        if ($year -eq 1) { $taxRate -= [decimal]0.005 }
        $pretax = $ebit + $operatingInterest - $interest
        [decimal]$incomeTax = 0
        if ($pretax -gt 0) { $incomeTax = $pretax * $taxRate }
        $ni = $pretax - $incomeTax

        $endWc = $rev * $wcRatio
        if ($year -eq 3) { $endWc += [decimal]0.22 * $inputs.CycleRetention }
        if ($year -eq 4) { $endWc += [decimal]0.09 * $inputs.CycleRetention }
        $endOther = $septOtherNet * $rev / $fy26Revenue
        $endLease = $septLeaseNet * $rev / $fy26Revenue
        $endLoan = $loanTarget
        $endFixed = $fixed + $capex - $da
        if ($endFixed -lt 0) { throw "$id P$year has negative book PP&E and intangibles." }
        $workingInvestment = $endWc - $wc + $endOther - $otherNet + $endLease - $leaseNet
        $loanInvestment = $endLoan - $loan
        $investment = $capex - $da + $workingInvestment + $loanInvestment
        $borrowing = $investment * $leverage
        if ($Mode -eq 'NoNewDebt') { $borrowing = 0 }
        $ordinaryOwnerCash = $ni - $investment + $borrowing
        [decimal]$disposalBook = 0
        [decimal]$netProceeds = 0
        [decimal]$retiredDebt = 0
        [decimal]$pspSoldEbitda = 0
        if ($id -eq 'D' -and $year -eq 4) {
            $pspSoldEbitda = ($pspRevenue - $pspTx - $pspLoss - ($cashOpex + $sbc) * $processorOverheadAllocation) * (1 - $processorRetained)
            $netProceeds = $pspSoldEbitda * $inputs.CarveoutMultiple * (1 - $dealTaxAndCosts)
            $endWc -= $divestedWc
            $endFixed -= $divestedFixed
            $gw -= $divestedGoodwill
            $disposalBook = $divestedWc + $divestedFixed + $divestedGoodwill
            $retiredDebt = $dealDebtRetired
        }
        $endDebt = $debt + $borrowing - $retiredDebt
        $owner = $ordinaryOwnerCash + $netProceeds - $retiredDebt
        $endEquity = $opEquity + $ni - $ordinaryOwnerCash - $disposalBook + $retiredDebt
        $operatingAssets = $endWc + $endOther + $endLease + $endLoan + $endFixed + $gw
        $balanceError = $operatingAssets - $endDebt - $endEquity
        if ([math]::Abs([decimal]$balanceError) -gt [decimal]0.00000001) { throw "$id P$year operating balance sheet fails by $balanceError." }
        $df *= $onePeriodDiscount
        $pv += $df * $owner
        $row = [pscustomobject][ordered]@{
            Id=$id; P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$rev; Growth=$rev/$priorRevenue-1; Checkout=$checkoutRevenue; PSP=$pspRevenue; Consumer=$consumerRevenue
            WalletTpv=$checkoutTpv; PspTpv=$pspTpvFull*$scope; ConsumerActives=$actives; WalletYield=$checkoutYield
            WalletTicket=$checkoutTicket; WalletCrossBorderMix=$crossBorderMix; ConsumerAdoption=$a.Adoption[$i]; ConsumerPaidEvents=$a.PaidEvents[$i]; ConsumerPrice=$a.PaidPrice
            PspYield=$pspYield; TxCost=$tx; FraudAndCredit=$losses; Support=$support; Marketing=$marketing; Technology=$technology
            Admin=$admin; Transformation=$transformation; NetSaving=$saving; CashOpex=$cashOpex; SBC=$sbc; DA=$da
            EBIT=$ebit; EbitMargin=$ebit/$rev; RetainedLiquidityIncome=$operatingInterest; Interest=$interest
            Tax=$incomeTax; TaxRate=$taxRate; NetIncome=$ni; Capex=$capex; WorkingInvestment=$workingInvestment
            OtherInvestment=$loanInvestment; Investment=$investment; Borrowing=$borrowing; SaleProceeds=$netProceeds
            DisposedBook=$disposalBook; ProcessorSoldEbitda=$pspSoldEbitda; DebtRetired=$retiredDebt
            OwnerCF=$owner; DiscountFactor=$df; PVCF=$df*$owner; CoreWc=$endWc; LoansNet=$endLoan; FixedNet=$endFixed
            Goodwill=$gw; OtherAndLease=$endOther+$endLease; InvestedCapital=$operatingAssets
            Debt=$endDebt; OperatingEquity=$endEquity; BalanceError=$balanceError; DaRatio=$daRatio
            WcRatio=$wcRatio; CapexRatio=$capexRatio; DebtRate=$interestRate; InterestOpeningDebt=$debt
        }
        $rows.Add($row)
        $wc=$endWc; $loan=$endLoan; $fixed=$endFixed; $otherNet=$endOther; $leaseNet=$endLease; $debt=$endDebt; $opEquity=$endEquity
        $priorRevenue=$rev
    }
    $last = $rows[9]
    [decimal]$returnOnNew = $inputs.MoatReturn
    if ($id -eq 'B') { $returnOnNew = $rate }
    $terminalRev = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRev * $last.EbitMargin
    $terminalOperatingInterest = $last.RetainedLiquidityIncome * (1 + $g)
    $terminalNopat = ($terminalEbit + $terminalOperatingInterest) * (1 - $last.TaxRate)
    $terminalInterest = $last.Debt * $last.DebtRate
    $terminalNi = $terminalNopat - $terminalInterest * (1 - $last.TaxRate)
    $terminalInvest = $g / $returnOnNew * $terminalNopat
    $terminalDa = $last.DA * (1 + $g)
    $terminalCapex = $last.Capex * (1 + $g)
    $terminalWcInvestment = ($last.CoreWc + $last.OtherAndLease) * $g
    $terminalBorrow = $leverage * $terminalInvest
    if ($Mode -eq 'NoNewDebt') { $terminalBorrow = 0 }
    $terminalOwner = $terminalNi - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOwner / ($rate - $g)
    $terminalPv = $terminalValue * $last.DiscountFactor
    $equity = $pv + $terminalPv + $excess
    $price = $equity / $shares
    if ($price -lt 0) { $price = 0 }
    [pscustomobject][ordered]@{
        Id=$id; Probability=$probability[$id]; Unfloored=$equity/$shares; Value=$price; Rows=$rows.ToArray()
        R=$returnOnNew; ReinvestmentRate=$g/$returnOnNew; TerminalRevenue=$terminalRev
        TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNopat=$terminalNopat
        TerminalNi=$terminalNi; TerminalInvestment=$terminalInvest; TerminalBorrow=$terminalBorrow
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment
        TerminalOtherInvestment=$terminalInvest - ($terminalCapex - $terminalDa) - $terminalWcInvestment
        TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; TerminalPV=$terminalPv; PeriodPV=$pv
        Excess=$excess; TotalEquity=$equity; P5Revenue=$rows[4].Revenue; P10Revenue=$last.Revenue
        P10Growth=$last.Growth; P10Margin=$last.EbitMargin
    }
}

$cases = @(foreach ($id in @('A','B','C','D')) { Get-Scenario $id })
$waterfallAssets = $distressUnrestrictedCash + $distressInvestmentProceeds + ($loansHeldForSale + $loansHeldForInvestment)*$distressLoanRecovery + $distressResidualBusiness
$waterfallClaims = $openingDebt + ($customerLiabilities-$customerAssets) + $distressOtherOperatingClaims + $distressWindDown
$waterfallResidual = $waterfallAssets - $waterfallClaims
$distressPrice = $waterfallResidual / (Get-Factor (1 + $rate) $distressPeriod) / $shares
$distressValue = $distressPrice
if ($distressValue -lt 0) { $distressValue=0 }
$cases += [pscustomobject]@{Id='E'; Probability=$probability.E; Unfloored=$distressPrice; Value=$distressValue}
[decimal]$weighted = 0
[decimal]$totalProbability = 0
foreach ($c in $cases) { $weighted += $c.Probability * $c.Value; $totalProbability += $c.Probability }
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to one.' }
$constants = [pscustomobject][ordered]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury10; ERP=$equityPremium; Rate=$rate; Growth=$g
    Shares=$shares; Excess=$excess; LatestInvestedCapital=$septIc; LatestDebt=$septDebt
    DebtShare=$leverage; OpeningDebt=$openingDebt; OpeningInvestedCapital=$valuationIc; QuarterOwnerCash=$q4NormalizedNi-$q4Investment
    BeforeDateOwnerCash=$preValOperatingCash; DeclaredDividend=$declaredDividend; Q4EstimatedNi=$q4NormalizedNi
    FY26Total=$fy26Revenue; FY26Checkout=$fy26CheckoutRevenue; FY26PSP=$fy26PspRevenue; FY26Consumer=$fy26ConsumerRevenue
    FY26AllocationScale=$fy26ModelScale; DistressAssets=$waterfallAssets; DistressClaims=$waterfallClaims; DistressResidual=$waterfallResidual
}
$result = [pscustomobject]@{Constants=$constants; Cases=$cases; Weighted=$weighted; Mode=$Mode; Input=$Assumption; InputValue=$Value}
if ($Export) {
    $caseRows = @(foreach ($c in $cases) { if ($c.Id -ne 'E') { $c.Rows } })
    $caseRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $result | ConvertTo-Json -Depth 12 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json')
}
if ($ReturnObject) { $result; return }
$constants | Format-List
$cases | Format-Table Id,Probability,Value,Unfloored,P5Revenue,P10Revenue,P10Growth,P10Margin,PeriodPV,TerminalPV -AutoSize
'Weighted owner value per share: {0:F4}' -f $weighted
