param([switch]$PrintSchedules)

$ErrorActionPreference = 'Stop'

# In USD billions unless otherwise noted. 10-Q September 2026, pp. 45-59 and 92-96.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$equityPremium = [decimal]0.0462
$discountRate = $treasury + $equityPremium
$dilutedShares = [decimal]2.660010
$excessAssets = [decimal]0
$book = [decimal]351.328
$preferred = [decimal]21.040
$eligibleDebt = [decimal]255.3
$debtShare = $eligibleDebt / ($book + $preferred + $eligibleDebt)
$regulatoryCapital = [decimal]304.146
$riskAssets = [decimal]2177.516
$fixedAssets = [decimal]38.678
$netOperatingReceivables = [decimal]3.5
$assetReserve = [decimal]26.272
$minimumEligibleDebtToRwa = [decimal]0.105
$paymentsDailyTrillions = [decimal]12
$paymentsDays = [decimal]250
$paymentsFeePerTrillion = [decimal]0.00312
$deposits = [decimal]2780.793
$repo = [decimal]703.392
$otherOperatingLiabilities = [decimal]979.692
$stubElapsed = [decimal]64 / 92
$stubRemaining = [decimal]28 / 92
$nextYearFraction = [decimal]337 / 365
$quarter = @{
    Revenue=[decimal[]](21.0,22.5,7.0,-0.5)
    Expense=[decimal[]](11.7,10.75,4.45,0.6)
    Provision=[decimal]3.0
    NetInterest=[decimal]27.75
    ParentInterest=[decimal]3.2
    DandA=[decimal]2.5
    Preferred=[decimal]0.34
}
$openingMetric = [decimal[]](1097.118,252.684,341.622,2158,657.335,1240,($paymentsDailyTrillions*$paymentsDays),128,22,19,36,5150,305,181,28,262.675)
# Metrics: CCB deposits, card and other loans, annual card spend, CIB loans and deposits,
# payment flow ($T), underwriting fee pool, fixed income/equity activity indices,
# custody assets ($T), AWM AUM/loans/deposits, Corporate loans/deposits.
$metricGroups = @(0,0,0,0,1,1,1,1,1,1,1,2,2,2,3,3)
$metricGrowthOffset = [decimal[]](0.004,0.010,-0.007,0.010,0.004,0.007,0.004,-0.004,-0.005,0.002,0.005,0.009,0.001,-0.004,-0.013,0)
$normalReserveRates = [decimal[]](0.061,0.004,0.013,0.002,0.005)
$baseCost = [decimal[]](46.8,43,17.8,2.4)
$variableCostShare = [decimal[]](0.52,0.65,0.68,0.20)
$baseRevenue = [decimal[]](84,90,28,-2)
$baseInputs = @{
    TerminalGrowth=[decimal]0.035
    DepositSpread=[decimal]0.0275
    CostProductivity=[decimal]0.009
    VolumeDemand=[decimal]0
    MarketWallet=[decimal]0.96
    CapitalTarget=[decimal]0
    StressReserve=[decimal]1
    CardLoss=[decimal]0.032
    TaxRate=[decimal]0.225
    TerminalReturn=[decimal]0
    Capex=[decimal]0.053
    Depreciation=[decimal]0.047
    WorkingCapital=[decimal]0.018
    FundingCoupon=[decimal]0.050
    AumYield=[decimal]0.00365
    AppleLoans=[decimal]24
    PayoutRecovery=[decimal]0
}
$cases = [ordered]@{
    A=@{ Name='Franchise Compounding'; P=[decimal]0.60; Growth=[decimal[]](0.046,0.046,0.055,0.035); Cet=[decimal]0.137; R=[decimal]0.120; Capex=[decimal]0; Shift=[decimal]0; Cost=[decimal]0; Coupon=[decimal]0; Size5=224; Size10=314 }
    B=@{ Name='Relationship Deepening'; P=[decimal]0.20; Growth=[decimal[]](0.065,0.064,0.074,0.037); Cet=[decimal]0.139; R=[decimal]0.130; Capex=[decimal]0.006; Shift=[decimal]0.001; Cost=[decimal]0.012; Coupon=[decimal]0; Size5=241; Size10=378 }
    C=@{ Name='Deposit Disintermediation'; P=[decimal]0.15; Growth=[decimal[]](0.020,0.038,0.049,0.035); Cet=[decimal]0.142; R=[decimal]0.105; Capex=[decimal]-0.003; Shift=[decimal]-0.005; Cost=[decimal]0.017; Coupon=[decimal]0.004; Size5=208; Size10=261 }
    D=@{ Name='Regulatory Retrenchment'; P=[decimal]0.04; Growth=[decimal[]](0.031,0.018,0.041,0.025); Cet=[decimal]0.153; R=[decimal]0.105; Capex=[decimal]-0.003; Shift=[decimal]-0.001; Cost=[decimal]0.027; Coupon=[decimal]0.006; Size5=202; Size10=243 }
    E=@{ Name='Parent Resolution'; P=[decimal]0.01 }
}
# Ranges chosen against observed economics, before researching the largest sensitivities.
$tests = [ordered]@{
    TerminalGrowth = [decimal[]](0.030,0.040)
    DepositSpread = [decimal[]](0.021,0.031)
    CostProductivity = [decimal[]](0.003,0.021)
    VolumeDemand = [decimal[]](-0.010,0.009)
    MarketWallet = [decimal[]](0.88,1.12)
    CapitalTarget = [decimal[]](-0.009,0.010)
    StressReserve = [decimal[]](0.73,1.25)
    CardLoss = [decimal[]](0.027,0.042)
    TaxRate = [decimal[]](0.209,0.245)
    TerminalReturn = [decimal[]](-0.008,0.021)
    Capex = [decimal[]](0.043,0.061)
    Depreciation = [decimal[]](0.042,0.052)
    WorkingCapital = [decimal[]](0.008,0.029)
    FundingCoupon = [decimal[]](0.043,0.063)
    AumYield = [decimal[]](0.0033,0.0040)
    AppleLoans = [decimal[]](20,24)
}
$rangeEvidence = @{
    TerminalGrowth='Raise with sustained higher productivity and inflation consistent with policy; lower if demographics, productivity or long-run inflation weaken.'
    DepositSpread='Raise if primary transaction funds have a durable cost gap after hedging and the rate cycle; lower if newer deposit betas and competition absorb more of the gap.'
    CostProductivity='Raise if unit-cost, expenses and headcount show scalable realized savings net of reinvestment; lower if wage, compliance and infrastructure costs absorb them.'
    VolumeDemand='Raise if customer, payment, credit and fee-pool volumes grow sustainably faster across several comparable years; lower if cycle-normalized volumes or addressable market growth persistently lag.'
    MarketWallet='Raise if execution, wallet share or repeatable custody/finance volumes grow through different market regimes; lower if records show share loss, fee compression or Q3 equity revenue as an outlier.'
    CapitalTarget='Raise if binding CET1, leverage or funding constraints and stress losses demand a larger buffer; lower if effective final rules and observed management practice permit a smaller one.'
    StressReserve='Raise if vintage losses, scenario projections and allowance coverage imply heavier simultaneous losses; lower if realized portfolios are materially safer than crisis anchors.'
    CardLoss='Raise with weaker cohort performance or higher unemployment sensitivity; lower with stable delinquencies and better risk mix.'
    TaxRate='Raise with higher recurring state/foreign taxes or expiring offsets; lower with repeatable credits and lower marginal taxable mix.'
    TerminalReturn='Raise if large franchises repeatedly earn higher incremental after-tax returns on comparable capital; lower if separately funded comparable franchises or capital-normalized trends converge near the equity hurdle.'
    Capex='Raise with cash disclosures and persistent branch, software, or facility investment; lower if maintenance expenditure falls as programs finish.'
    Depreciation='Raise with more amortizable investment or shorter useful lives; lower with a different asset mix or durable life extension.'
    WorkingCapital='Raise if nonfunding receivables persist faster than payables; lower with contractual settlement efficiencies.'
    FundingCoupon='Raise with actual more expensive issuance and term premia; lower if actual issue costs and swap-adjusted funding normalize lower.'
    AumYield='Raise with durable alternatives/private bank fees; lower with flow mix into cash or low-fee passive products.'
    AppleLoans='Raise toward the booked exposure with retention evidence; lower with attrition or a smaller funded closing book.'
}

function Get-Sum([array]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

function Get-Factor([decimal]$rate,[int]$years) {
    $factor = [decimal]1
    for ($i=0; $i -lt $years; $i++) { $factor *= (1+$rate) }
    return $factor
}

function Get-Blend([decimal]$start,[decimal]$finish,[decimal]$weight) {
    return $start + ($finish-$start)*$weight
}

function Get-Opening($inputs) {
    # Bridge September to December with an elapsed-quarter earnings estimate.
    # September-declared dividend is payable then paid in the stub. No add-on cash.
    $pretax = (Get-Sum $quarter.Revenue) - (Get-Sum $quarter.Expense) - $quarter.Provision
    $stubCommon = (($pretax*(1-$inputs.TaxRate))-$quarter.Preferred)*$stubElapsed
    $payout = [decimal]1.65*[decimal]2.655609509
    $p0 = @{
        Book=$book+$stubCommon; Debt=$eligibleDebt+[decimal]1.5; Cet=$regulatoryCapital+$stubCommon
        Rwa=$riskAssets+[decimal]27; Fixed=$fixedAssets+[decimal]0.5; WC=$netOperatingReceivables
        Allowance=$assetReserve; Repo=$repo+[decimal]9; OpLiab=$otherOperatingLiabilities-$payout+[decimal]7
        Metrics=$openingMetric.Clone(); StubNet=$stubCommon; StubDividend=$payout
    }
    $p0.Metrics[0] += 9
    $p0.Metrics[1] += 5
    $p0.Metrics[2] += 2
    $p0.Metrics[4] += 9
    $p0.Metrics[5] += 11
    $p0.Metrics[11] += 60
    $p0.Metrics[12] += 4
    $p0.Metrics[13] += 2
    $p0.Metrics[15] += 1
    $p0.Invested = $p0.Book+$p0.Debt+$preferred
    return $p0
}

function Get-Forecast([string]$id,$inputs,[decimal]$rate,[bool]$noBorrow=$false,[bool]$holdRatios=$false) {
    $case = $cases[$id]
    if ($id -eq 'E') {
        # Timing is immaterial at zero recovery. No owner contributions after failure.
        return [pscustomobject]@{ Id=$id; Rows=@(); Value=$inputs.PayoutRecovery; Raw=$inputs.PayoutRecovery; Explicit=0; PvTerminal=0; R=0 }
    }
    $open = Get-Opening $inputs
    $balanceMetrics = $open.Metrics.Clone()
    $rows = [System.Collections.Generic.List[object]]::new()
    $prevDebt = [decimal]$open.Debt
    $prevFixed = [decimal]$open.Fixed
    $prevWC = [decimal]$open.WC
    $prevInvested = [decimal]$open.Invested
    $prevAllowance = [decimal]$open.Allowance
    $previousBook = [decimal]$open.Book
    $pv = [decimal]0
    $disc = [decimal]1
    $realizedGroup = [decimal[]](1,1,1,1)
    $loanStress = [decimal[]](0,0,0,0,0,1,0.58,0.16,0,0,0)
    $businessStress = [decimal[]](0,0,0,0,0,1,0.42,0.15,0,0,0)
    $transition = [decimal[]](0,0,0.25,0.52,0.78,1,1,1,1,1,1)
    $terminalFade = [decimal[]](0,0,0,0,0,0,0,0.25,0.5,0.75,1)
    $apple = [decimal]0
    for ($p=1; $p -le 10; $p++) {
        $y = $p + 2026
        $prevMetrics = $balanceMetrics.Clone()
        $effect = $transition[$p]
        $fade = $terminalFade[$p]
        $stress = $businessStress[$p]
        for ($group=0; $group -lt 4; $group++) {
            $trend = (Get-Blend $case.Growth[$group] $inputs.TerminalGrowth $fade) + $inputs.VolumeDemand*(1-$fade)
            $realizedGroup[$group] *= 1+$trend
        }
        for ($i=0; $i -lt $balanceMetrics.Length; $i++) {
            $group = $metricGroups[$i]
            $trend = (Get-Blend $case.Growth[$group] $inputs.TerminalGrowth $fade) + ($metricGrowthOffset[$i]+$inputs.VolumeDemand)*(1-$fade)
            if ($i -eq 0 -and $id -eq 'C') { $trend -= [decimal]0.016*$effect }
            if (($i -eq 4 -or $i -eq 8 -or $i -eq 9) -and $id -eq 'D' -and $p -eq 3) { $trend -= [decimal]0.135 }
            if ($i -eq 11) { $trend -= [decimal]0.105*$stress; if ($p -eq 6 -or $p -eq 7) { $trend += [decimal]0.052 } }
            if ($i -eq 0 -or $i -eq 5 -or $i -eq 13 -or $i -eq 15) { $trend += [decimal]0.006*$stress }
            $balanceMetrics[$i] *= 1+$trend
        }
        if ($p -eq 2) { $apple = $inputs.AppleLoans }
        $m = [decimal[]]::new($balanceMetrics.Length)
        for ($i=0; $i -lt $m.Length; $i++) { $m[$i] = ($prevMetrics[$i]+$balanceMetrics[$i])/2 }
        $cardAvg = $m[1]+$apple
        $cardEnd = $balanceMetrics[1]+$apple
        $grossLoans = $cardEnd+$balanceMetrics[2]+$balanceMetrics[4]+$balanceMetrics[12]+$balanceMetrics[14]
        $endDeposits = $balanceMetrics[0]+$balanceMetrics[5]+$balanceMetrics[13]+$balanceMetrics[15]
        $coupon = $inputs.FundingCoupon+$case.Coupon*$effect+[decimal]0.004*$stress
        $finInterest = $prevDebt*$coupon
        # 2027 run-rate drivers. Card spread before losses; net card fee yield after rewards.
        $ccSpread = (Get-Blend ([decimal]0.028) $inputs.DepositSpread $effect)+$case.Shift*$effect
        $ccDeposit = $m[0]*$ccSpread
        $ccCard = $cardAvg*([decimal]0.105-([decimal]0.003*$effect))
        $ccOtherLoans = $m[2]*[decimal]0.017
        $ccFee = $m[3]*([decimal]0.0066 - $(if ($id -eq 'C') { [decimal]0.0011*$effect } else { 0 }))
        $ccAdditional = [decimal]4.6*$realizedGroup[0] + $(if ($id -eq 'B') { [decimal]4.6*$effect*$realizedGroup[0] } else { 0 })
        $cibLoans = $m[4]*[decimal]0.020
        $cibDeposit = $m[5]*([decimal]0.0067+[decimal]0.23*($ccSpread-[decimal]0.0275))
        $cibPayments = $m[6]*$paymentsFeePerTrillion*(1+$(if ($id -eq 'B') { [decimal]0.065*$effect } else { 0 }))
        $cibUnderwriting = $m[7]*[decimal]0.091
        $cibFixed = $m[8]*[decimal]1.0*$inputs.MarketWallet
        $cibEquity = $m[9]*[decimal]1.0*$inputs.MarketWallet
        $cibCustody = $m[10]*[decimal]0.176
        $awmFees = $m[11]*$inputs.AumYield
        $awmLoans = $m[12]*[decimal]0.015
        $awmDeposits = $m[13]*[decimal]0.012
        $awmPerformance = [decimal]1.2*$realizedGroup[2]
        $corpBeforeParent = [decimal]11.3*$realizedGroup[3]
        $corpGaap = $corpBeforeParent-$finInterest
        $segments = [decimal[]](
            ($ccDeposit+$ccCard+$ccOtherLoans+$ccFee+$ccAdditional),
            ($cibLoans+$cibDeposit+$cibPayments+$cibUnderwriting+$cibFixed+$cibEquity+$cibCustody),
            ($awmFees+$awmLoans+$awmDeposits+$awmPerformance),$corpGaap
        )
        # Calibrate the common peak-to-trough revenue drop to the 2007-08 JPM observation.
        # Only cyclical pricing/turnover buckets absorb the overlay; balances remain in the capital model.
        $cyclical = $ccDeposit+$ccFee+$cibUnderwriting+$cibFixed+$cibEquity+$awmFees+$awmPerformance
        $revUnstressed = Get-Sum $segments
        $shock = [decimal]0
        if ($p -eq 5) { $shock = ($revUnstressed - $rows[3].Revenue*[decimal]0.942)/$cyclical }
        if ($p -eq 6) { $shock = [decimal]0.075 }
        if ($p -eq 7) { $shock = [decimal]0.025 }
        $segments[0] -= $shock*($ccDeposit+$ccFee)
        $segments[1] -= $shock*($cibUnderwriting+$cibFixed+$cibEquity)
        $segments[2] -= $shock*($awmFees+$awmPerformance)
        $segmentCosts = [decimal[]]::new(4)
        $productivity = 1/(Get-Factor $inputs.CostProductivity $p)
        $wageFootprint = Get-Factor ([decimal]0.040) $p
        for ($i=0; $i -lt 4; $i++) {
            $activity = $realizedGroup[$i]
            if ($i -lt 3) {
                $activity = (Get-Blend $activity ($segments[$i]/$baseRevenue[$i]) ([decimal]0.65))
            }
            $segmentCosts[$i] = $baseCost[$i]*((1-$variableCostShare[$i])*$wageFootprint+$variableCostShare[$i]*$activity)*$productivity*(1+$case.Cost*$effect)
        }
        if ($id -eq 'D' -and $p -ge 3 -and $p -le 6) { $segmentCosts[1] += [decimal]2.2 }
        if ($id -eq 'B' -and $p -le 5) { $segmentCosts[0] += [decimal]1.25*$effect; $segmentCosts[2] += [decimal]0.5*$effect }
        $rev = Get-Sum $segments
        $expense = Get-Sum $segmentCosts
        $seasonedLossMix = [decimal]0
        if ($p -ge 8) { $seasonedLossMix = ([decimal]$p-7)/3 }
        $charge = $cardAvg*($inputs.CardLoss+[decimal]0.054*$loanStress[$p]+[decimal]0.010*$seasonedLossMix) +
            $m[2]*([decimal]0.0016+[decimal]0.012*$loanStress[$p]) +
            $m[4]*([decimal]0.0034+[decimal]0.014*$loanStress[$p]+[decimal]0.006*$seasonedLossMix) +
            $m[12]*([decimal]0.0004+[decimal]0.0024*$loanStress[$p]) +
            $m[14]*[decimal]0.003
        $coreAllowance = $cardEnd*$normalReserveRates[0]+$balanceMetrics[2]*$normalReserveRates[1]+$balanceMetrics[4]*$normalReserveRates[2]+$balanceMetrics[12]*$normalReserveRates[3]+$balanceMetrics[14]*$normalReserveRates[4]
        $endAllowance = $coreAllowance+[decimal]0.019*$grossLoans*$inputs.StressReserve*$loanStress[$p]
        $provision = $charge+$endAllowance-$prevAllowance
        $prefCost = [decimal]1.35
        $parentExpense = $finInterest
        $operatingCreditTax = [decimal]0
        if ($p -le 5) { $operatingCreditTax = [decimal]0.24 }
        if ($p -eq 1) {
            for ($i=0; $i -lt 4; $i++) {
                $segments[$i] = $quarter.Revenue[$i]*$stubRemaining + $segments[$i]*$nextYearFraction
                $segmentCosts[$i] = $quarter.Expense[$i]*$stubRemaining + $segmentCosts[$i]*$nextYearFraction
            }
            $rev = Get-Sum $segments
            $expense = Get-Sum $segmentCosts
            $charge = [decimal]2.55*$stubRemaining+$charge*$nextYearFraction
            $provision = $charge+$endAllowance-$prevAllowance
            $prefCost = $quarter.Preferred*$stubRemaining+$prefCost*$nextYearFraction
            $parentExpense = $quarter.ParentInterest*$stubRemaining+$finInterest*$nextYearFraction
        }
        $capexRate = $inputs.Capex+$case.Capex*(1-$fade)+[decimal]0.0015*$stress
        $daRate = $inputs.Depreciation
        $wcRate = $inputs.WorkingCapital
        $preTax = $rev-$expense-$provision
        if ($holdRatios -and $p -ge 7) {
            $beforeFade = $rows[5]
            $capexRate = $beforeFade.Capex/$beforeFade.Revenue
            $daRate = $beforeFade.DA/$beforeFade.Revenue
            $wcRate = $beforeFade.WC/$beforeFade.Revenue
            $preTax = $rev*$beforeFade.Margin
            $expense = $rev-$provision-$preTax
        }
        $tax = $preTax*$inputs.TaxRate-$operatingCreditTax
        $commonIncome = $preTax-$tax-$prefCost
        $capex = $rev*$capexRate
        $da = $rev*$daRate
        if ($p -eq 1) { $da = $quarter.DandA*$stubRemaining + ($rev-((Get-Sum $quarter.Revenue)*$stubRemaining))*$daRate }
        $sbc = $expense*[decimal]0.040
        $fixed = $prevFixed+$capex-$da
        $wc = $rev*$wcRate
        $riskOperated = $open.Rwa*([decimal]0.65*$grossLoans/[decimal]1605 + [decimal]0.25*(($balanceMetrics[8]+$balanceMetrics[9])/[decimal]41) + [decimal]0.10*$expense/[decimal]110)
        $risk = $riskOperated*(1+[decimal]0.035*$stress)+($fixed-$open.Fixed)+($wc-$open.WC)
        $cetChoice = (Get-Blend ([decimal]0.1395) $case.Cet $effect)+$inputs.CapitalTarget+[decimal]0.004*$stress
        $regTarget = $risk*$cetChoice
        # Common carrying equity reconciles from required CET1 through net intangibles, AOCI and regulatory deductions.
        $commonBridge = ($open.Book-$open.Cet)*(Get-Factor ([decimal]0.010) $p)
        $capitalBook = $regTarget+$commonBridge
        $originalCommonCapital = $open.Book
        $structuralInvestment = ($capitalBook-$originalCommonCapital)/(1-$debtShare)
        $invested = $open.Invested+$structuralInvestment
        $fundingTarget = $open.Debt+$debtShare*$structuralInvestment
        $debt = [decimal]$prevDebt
        if (-not $noBorrow) {
            $debt = [math]::Max([decimal]$fundingTarget,[decimal]($minimumEligibleDebtToRwa*$risk))
            $invested += $debt-$fundingTarget
        }
        $netInvestment = $invested-$prevInvested
        $borrowing = $debt-$prevDebt
        $commonBook = $invested-$preferred-$debt
        $cet = $commonBook-$commonBridge
        $otherReinvestment = $netInvestment-($capex-$da)-($wc-$prevWC)
        $owner = $commonIncome+$da-$capex-($wc-$prevWC)-$otherReinvestment+$borrowing
        if ([math]::Abs($previousBook+$commonIncome-$owner-$commonBook) -gt [decimal]0.00001) { throw "Common equity roll-forward failed: $id $p" }
        # Repo, deposits, other operating obligations and net client assets are segregated.
        $endRepo = $open.Repo*($balanceMetrics[8]+$balanceMetrics[9])/[decimal]41
        $opLiab = $open.OpLiab*([decimal]0.62*$endRepo/$open.Repo+[decimal]0.38*$endDeposits/[decimal]2803)
        $liabilities = $endDeposits+$endRepo+$opLiab+$debt
        $netLoans = $grossLoans-$endAllowance
        $otherAssets = $open.OpLiab*[decimal]0.40*($opLiab/$open.OpLiab)
        $liquidityAndMarkets = $liabilities+$preferred+$commonBook-$netLoans-$fixed-$wc-$otherAssets
        $totalAssets = $netLoans+$fixed+$wc+$otherAssets+$liquidityAndMarkets
        if ($liquidityAndMarkets -lt 0 -or [math]::Abs($totalAssets-$liabilities-$preferred-$commonBook) -gt [decimal]0.00001) { throw "Balance sheet failed: $id $p" }
        $disc *= 1+$rate
        $pv += $owner/$disc
        $rows.Add([pscustomobject]@{
            ID=$id; P=$p; Year=$y; Revenue=$rev; CCB=$segments[0]; CIB=$segments[1]; AWM=$segments[2]; Corporate=$segments[3]
            CCBCost=$segmentCosts[0]; CIBCost=$segmentCosts[1]; AWMCost=$segmentCosts[2]; CentralCost=$segmentCosts[3]
            Opex=$expense; SBC=$sbc; Provision=$provision; Chargeoffs=$charge; PreTax=$preTax; Margin=$preTax/$rev
            Tax=$tax; PreferredDividend=$prefCost; ParentInterest=$parentExpense; CommonIncome=$commonIncome; DA=$da; Capex=$capex
            WCDelta=$wc-$prevWC; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; Owner=$owner; PV=$owner/$disc
            GrossLoans=$grossLoans; Reserve=$endAllowance; Loans=$netLoans; Deposits=$endDeposits; Repo=$endRepo
            Debt=$debt; OtherOperatingLiabilities=$opLiab; Fixed=$fixed; WC=$wc; OtherOperatingAssets=$otherAssets
            LiquidityAndMarkets=$liquidityAndMarkets; Assets=$totalAssets; Liabilities=$liabilities; CommonBook=$commonBook; Preferred=$preferred
            Invested=$invested; RWA=$risk; CET=$cet; CETRatio=$cet/$risk; EligibleDebtToRWA=$debt/$risk
            CCDepositContribution=$ccDeposit*(1-$shock); CCCardCarry=$ccCard; CCOtherLoanCarry=$ccOtherLoans; CCFees=$ccFee*(1-$shock)+$ccAdditional
            CIBLoans=$cibLoans; CIBDeposit=$cibDeposit; PaymentsFees=$cibPayments; Underwriting=$cibUnderwriting*(1-$shock)
            FixedIncome=$cibFixed*(1-$shock); Equities=$cibEquity*(1-$shock); CustodyFees=$cibCustody
            Aum=$m[11]; AumFees=$awmFees*(1-$shock); PrivateBankNII=$awmLoans+$awmDeposits; PerformanceFees=$awmPerformance*(1-$shock)
        })
        $prevDebt=$debt; $prevFixed=$fixed; $prevWC=$wc; $prevInvested=$invested; $prevAllowance=$endAllowance; $previousBook=$commonBook
    }
    $last = $rows[$rows.Count-1]
    $g = $inputs.TerminalGrowth
    $R = $case.R+$inputs.TerminalReturn
    if ($R -lt $discountRate) { $R=$discountRate }
    $termRevenue = $last.Revenue*(1+$g)
    $termOperatingPretax = ($last.PreTax+$last.ParentInterest)*(1+$g)
    $termIncome = ($termOperatingPretax-$last.Debt*($inputs.FundingCoupon+$case.Coupon))*(1-$inputs.TaxRate)-$last.PreferredDividend
    $nopat = $termOperatingPretax*(1-$inputs.TaxRate)
    $termInvest = $g/$R*$nopat
    $termBorrow = $debtShare*$termInvest
    if ($noBorrow) { $termBorrow = 0 }
    $termOwner = $termIncome-$termInvest+$termBorrow
    $termValue = $termOwner/($rate-$g)
    $raw = ($pv+$termValue/$disc+$excessAssets)/$dilutedShares
    $floored = [math]::Max([decimal]0,[decimal]$raw)
    return [pscustomobject]@{
        Id=$id; Rows=$rows; Value=$floored; Raw=$raw; Explicit=$pv; PvTerminal=$termValue/$disc; R=$R
        TermRev=$termRevenue; TermIncome=$termIncome; NOPAT=$nopat; ReinvestShare=$g/$R; TermInvest=$termInvest
        TermBorrow=$termBorrow; TermOwner=$termOwner; TermValue=$termValue; TermRetained=$termInvest-$termBorrow
        Start=$open; Size5Gap=$rows[4].Revenue/$case.Size5-1; Size10Gap=$last.Revenue/$case.Size10-1; FinalGrowth=$last.Revenue/$rows[8].Revenue-1
    }
}

function Get-Weighted($inputs,[decimal]$rate) {
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $weighted += (Get-Forecast $id $inputs $rate).Value*$cases[$id].P
    }
    return $weighted
}

if ([decimal]121/(Get-Factor ([decimal]0.10) 2) -ne [decimal]100) { throw 'Decimal check failed' }
if ((Get-Sum ($cases.Values | ForEach-Object P)) -ne 1) { throw 'Probability check failed' }
'Valuation {0:yyyy-MM-dd}, discount {1:P2}, LTD share {2:P5}, shares {3:F6}B' -f $valuationDate,$discountRate,$debtShare,$dilutedShares
$results = @{}
foreach ($id in $cases.Keys) {
    $r = Get-Forecast $id $baseInputs $discountRate
    $results[$id] = $r
    $down = (Get-Forecast $id $baseInputs ($discountRate-[decimal]0.01)).Value
    $up = (Get-Forecast $id $baseInputs ($discountRate+[decimal]0.01)).Value
    $noborrow = (Get-Forecast $id $baseInputs $discountRate $true).Value
    $hold = (Get-Forecast $id $baseInputs $discountRate $false $true).Value
    '{0} | {1:F2} raw {2:F2} | PV {3:F2} + {4:F2} | R {5:P2} | sensitivities {6:F2} {7:F2} {8:F2} {9:F2}' -f $id,$r.Value,$r.Raw,$r.Explicit,$r.PvTerminal,$r.R,$down,$up,$noborrow,$hold
    if ($id -ne 'E') {
        'Size P5 {0:F2} ({1:P2}); P10 {2:F2} ({3:P2}); P10 growth {4:P2}; P10 margin {5:P2}' -f $r.Rows[4].Revenue,$r.Size5Gap,$r.Rows[9].Revenue,$r.Size10Gap,$r.FinalGrowth,$r.Rows[9].Margin
        'Terminal: Revenue {0:F2}; common {1:F2}; NOPAT {2:F2}; reinv {3:P2} or {4:F2}; borrowing {5:F2}; owner {6:F2}; undiscounted TV {7:F2}' -f $r.TermRev,$r.TermIncome,$r.NOPAT,$r.ReinvestShare,$r.TermInvest,$r.TermBorrow,$r.TermOwner,$r.TermValue
        if ($PrintSchedules) {
            $r.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
            foreach ($row in $r.Rows) {
                ($row.P, $row.CCB,$row.CIB,$row.AWM,$row.Corporate,$row.Revenue,$row.Opex,$row.Provision,($row.Margin*100),$row.Tax,$row.CommonIncome,$row.DA,$row.Capex,$row.WCDelta,$row.OtherReinvestment,$row.Borrowing,$row.Owner,$row.PV,$row.Loans,$row.Deposits,$row.Assets,$row.Liabilities,$row.Debt,$row.CommonBook,$row.RWA,($row.CETRatio*100) | ForEach-Object { '{0:F2}' -f $_ }) -join ' | '
            }
        }
    }
}
$weighted = Get-Weighted $baseInputs $discountRate
'Weighted value: {0:F4}' -f $weighted
$sens = foreach ($key in $tests.Keys) {
    $lo=$baseInputs.Clone(); $lo[$key]=$tests[$key][0]
    $hi=$baseInputs.Clone(); $hi[$key]=$tests[$key][1]
    $lowValue=Get-Weighted $lo $discountRate
    $highValue=Get-Weighted $hi $discountRate
    [pscustomobject]@{ Input=$key; Base=$baseInputs[$key]; Low=$lo[$key]; High=$hi[$key]; LowValue=$lowValue; HighValue=$highValue; Swing=[math]::Abs($highValue-$lowValue); Hypothesis=$rangeEvidence[$key] }
}
$sens | Sort-Object Swing -Descending | ForEach-Object {
    '{0} | {1} [{2},{3}] | {4:F2}, {5:F2} | swing {6:F2}' -f $_.Input,$_.Base,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Swing
}
if ($PrintSchedules) { $sens | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-evidence-ends.csv') }


