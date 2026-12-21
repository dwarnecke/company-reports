[CmdletBinding()]
param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
if (121d / (1.1d * 1.1d) -ne 100d -or .1d + .2d -ne .3d) { throw 'Decimal check failed.' }

# Read prior input declarations only. This script evaluates none of the original calculations or schedules.
$model = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$driverStart = $model.IndexOf('# USD billions')
$driverEnd = $model.IndexOf('if (121d', $driverStart)
if ($driverStart -lt 0 -or $driverEnd -lt 0) { throw 'Unable to locate source driver declarations.' }
. ([scriptblock]::Create($model.Substring($driverStart, $driverEnd - $driverStart)))
$a = @{}
foreach ($key in $inputs.Keys) { $a[$key] = $inputs[$key].Base }
$correctedBReturn = $requiredReturn

# Independently identified history and date bridge, USD billions except where noted.
$reported = @{
    FY25Revenue = 33.172d; FY25Ebit = 6.065d; FY25Net = 5.233d
    Sep25Revenue = 24.496d; Sep25Ebit = 4.554d; Sep25Net = 3.796d
    Sep26Revenue = 25.619d; Sep26Ebit = 4.317d; Sep26Net = 3.290d
}
$currentQuarter = 77d / 92d
$stub = 1d - $currentQuarter
$nextYear = 1d - .26d * $stub
$fy26Revenue = $reported.Sep26Revenue + $q4.CheckoutRevenue + $q4.ProcessingRevenue + $q4.ConsumerRevenue
$filingDebt = $september.Debt + $september.FinanceLeaseDebt
$openingDebt = $filingDebt - $september.Oct1DebtPrincipal
$septemberExcess = $september.CorporateLiquid + $september.StrategicAssets - $a.RequiredCash
$openingExcess = $septemberExcess - $q4.DeclaredDividend - $september.Oct1DebtPrincipal +
    $currentQuarter * ($q4.CorporateCashGeneration - $q4.BuybackBudget)
$shareCount = $september.Oct21Shares + $september.Dilution +
    56d * ($september.NineMonthNetAwardAndPlanIssuance / 273d - $q4.BuybackBudget / 92d / $september.Q3AverageRepurchasePrice)
$debtShare = $filingDebt / ($september.Equity + $filingDebt - $septemberExcess)

$baseCoreAssets = $september.Assets - ($septemberExcess + $a.RequiredCash + $september.SettlementAssets +
    $september.LoansHeld + $september.LoansSale + $september.FixedAssets + $september.Goodwill +
    $september.IntangibleAssets + $september.OperatingLeaseAsset)
$baseCoreLiabs = $september.Liabilities - ($filingDebt + $september.SettlementPayable + $september.OperatingLeaseLiability)
$openingGrossLoans = $september.LoansHeld + $september.LoansSale + $currentQuarter *
    ($q4.LoansHeld + $q4.LoansSale - $september.LoansHeld - $september.LoansSale)
$openingNetLoans = $openingGrossLoans - $september.RestrictedCreditFunding
$openingProduction = $september.FixedAssets + $september.IntangibleAssets + $currentQuarter * ($q4.Capex - $q4.DA)
$openingLease = $september.OperatingLeaseAsset - $september.OperatingLeaseLiability
$openingCore = $a.RequiredCash + $baseCoreAssets - $baseCoreLiabs + $openingLease
$openingEquity = $openingCore + $openingNetLoans + $openingProduction + $september.Goodwill - $openingDebt
$openingPayable = $september.SettlementPayable + $currentQuarter * ($q4.Settlement - $september.SettlementPayable)

function New-OperatingPath([string]$Id, [decimal]$Rate, [decimal]$NewReturn, [switch]$NoBorrow, [switch]$Freeze) {
    $case = $scenarios[$Id]
    $loanGrowthIndex = 1d
    $market = $initialCheckoutReach
    $psp = $initialProcessingTpv
    $consumerIndex = 1d
    $activity = 1d
    $price = 1d
    $previousRevenue = $fy26Revenue
    $previousCore = $openingCore
    $previousLoan = $openingNetLoans
    $lastGrossLoan = $openingGrossLoans
    $debt = $openingDebt
    $equity = $openingEquity
    $production = $openingProduction
    $intangibles = $september.IntangibleAssets - $currentQuarter * .045d
    $pv = 0d
    $discount = 1d
    $balances = [System.Collections.Generic.List[decimal]]::new()
    $rows = for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $ramp = $attachmentRamp[$i]
        $fade = $steadyRatioRamp[$i]
        $savings = $savingsRamp[$i]
        if ($i -gt 0) {
            $market *= 1d + $retailOnlineGrowth[$i]
            $psp *= 1d + [decimal]$case.ProcessingGrowth[$i] + $a.ProcessingGrowth * (1d - .65d * $fade)
            $consumerIndex *= 1d + [decimal]$case.CohortGrowth[$i]
            $activity *= 1d + [decimal]$case.ActivityGrowth[$i]
            $price *= 1d + $inflation
            $loanGrowthIndex *= 1d + $case.LoanGrowth * (1d - $fade) + .03d * $fade
        }
        $checkoutTicket = $initialCheckoutTick * $price
        $processingTicket = $initialProcessingTick * $price
        $unshockedCheckout = $market * [decimal]$case.Present[$i] * [decimal]$case.Select[$i] * $commonComplete[$i] *
            (1d + ($a.CheckoutSelection - 1d) * $ramp)
        $checkoutFee = [decimal]$case.CheckoutFee[$i] - [decimal]$case.Incentive[$i] + .00148d + .20d / $checkoutTicket + $a.CheckoutPrice * $ramp
        $pspFee = .01398d + ($a.ProcessingSpread - .00062d) * $ramp + .08d / $processingTicket
        $loanGross = .97d * $openingGrossLoans * $loanGrowthIndex * (1d + ($case.TerminalLoanScale - 1d) * $ramp)
        $averageLoans = ($lastGrossLoan + $loanGross) / 2d
        $standardPaid = $initialConsumerCohort * $consumerIndex * (4d * 96d * .015d + 14d * 38d * .0085d + 8d) * $price * $activity
        $extraPaid = $standardPaid * ($a.ConsumerAttachment - 1d) * $ramp
        $consumer = $standardPaid + $extraPaid + $averageLoans * ($a.CreditYield - .006d * $ramp) +
            27.85d * (.47d + .53d * $consumerIndex) * ($a.FloatYield - .0045d * $ramp) + .73d * (.40d + .60d * $consumerIndex) * $price
        $cycle = 1d
        if ($period -eq 3) { $cycle = $previousRevenue * (1d - $a.CycleDrop) / ($unshockedCheckout * $checkoutFee + $psp * $pspFee + $consumer) }
        if ($period -eq 4) { $cycle = .955d }
        $checkoutTpv = $unshockedCheckout * $cycle
        $pspTpv = $psp * $cycle
        $volume = ($checkoutTpv / $checkoutTicket + $pspTpv / $processingTicket) / 18.4d
        $flex = 1d + ($case.CostFlex - 1d) * $ramp
        $funding = ($checkoutTpv * ($checkoutFundingStart - .00073d * $ramp) + $pspTpv * ($processingFundingStart - .0004d * $ramp)) *
            (1d + ($case.FundingCost - 1d) * $ramp) +
            ((.49d + .24d * $activity) * $price * (1d + ($case.UsageCost - 1d) * $ramp) + $extraPaid * $incrementalPaidServiceCost) * $cycle
        $loss = (1d + 1.35d * (1d - $cycle)) * (($checkoutTpv * (.00098d - .0001d * $ramp) + .0004d * $pspTpv + .18d * $price * $cycle) *
            (1d + ($a.PaymentLossMultiple - 1d) * $ramp) + $averageLoans * (.042d - .004d * $ramp))
        $revenue = @($checkoutTpv * $checkoutFee; $pspTpv * $pspFee; $consumer * $cycle)
        $salesTotal = $revenue[0] + $revenue[1] + $revenue[2]
        $runCost = [math]::Max(0d, $salesTotal - 35.5d * $price) * $a.GrowthSupportCost
        $plannedSavings = $a.NetOverheadSavings * $savings * $price
        $change = .175d * $price + .21d * (1d - $savings)
        if ($Id -eq 'D') { $change += .37d * $ramp * (1d - $fade) }
        $overhead = @(
            (1.22d * $price + .66d * $volume) * $flex + .15d * $runCost - .18d * $plannedSavings
            (1.24d * $price + .74d * $checkoutTpv / 580d + .43d * $consumerIndex) * (1d + ($case.SalesScale - 1d) * $ramp) + .35d * $runCost
            (1.75d * $price + .44d * $volume + .29d * $consumerIndex) * $flex + .40d * $runCost - .46d * $plannedSavings
            1.60d * $price + .47d * $volume + .10d * $runCost - .36d * $plannedSavings
            $change
        )
        $da = $salesTotal * (.027d - .003d * $ramp)
        $capex = $salesTotal * ($a.CapexToRevenue + .001d * (1d - $ramp))
        if ($i -eq 0) {
            $q4Sales = @($q4.CheckoutRevenue, $q4.ProcessingRevenue, $q4.ConsumerRevenue)
            $q4Overhead = @($q4.Support, $q4.Sales, $q4.TechCash, $q4.Admin, $q4.ChangeExpense)
            for ($j = 0; $j -lt 3; $j++) { $revenue[$j] = $nextYear * $revenue[$j] + $stub * $q4Sales[$j] }
            for ($j = 0; $j -lt 5; $j++) { $overhead[$j] = $nextYear * $overhead[$j] + $stub * $q4Overhead[$j] }
            $salesTotal = $revenue[0] + $revenue[1] + $revenue[2]
            $funding = $nextYear * $funding + $stub * $q4.PayExpense
            $loss = $nextYear * $loss + $stub * $q4.LossExpense
            $da = $nextYear * $da + $stub * $q4.DA
            $capex = $nextYear * $capex + $stub * $q4.Capex
            $checkoutTpv = $nextYear * $checkoutTpv + $stub * $q4.CheckoutTpv
            $pspTpv = $nextYear * $pspTpv + $stub * $q4.ProcessingTpv
        }
        $ebit = $salesTotal - $funding - $loss - $da
        foreach ($cost in $overhead) { $ebit -= $cost }
        $wcRatio = $a.CoreWorkingCapitalPerSales
        if ($period -eq 7) { $annualRatios = @($ebit / $salesTotal; $da / $salesTotal; $capex / $salesTotal; $wcRatio) }
        if ($Freeze -and $period -gt 7) {
            $ebit = $salesTotal * $annualRatios[0]
            $da = $salesTotal * $annualRatios[1]
            $capex = $salesTotal * $annualRatios[2]
            $wcRatio = $annualRatios[3]
        }
        $revRatio = $salesTotal / $fy26Revenue
        $leaseAdjustment = 1d + .30d * ($revRatio - 1d)
        $cash = $a.RequiredCash * $leaseAdjustment
        $coreAsset = $baseCoreAssets * (1d + .22d * ($revRatio - 1d))
        $coreLiability = $coreAsset - ($baseCoreAssets - $baseCoreLiabs + $wcRatio * ($salesTotal - $fy26Revenue) - $cash + $a.RequiredCash)
        $leaseAsset = $september.OperatingLeaseAsset * $leaseAdjustment
        $leaseLiability = $september.OperatingLeaseLiability * $leaseAdjustment
        $core = $cash + $coreAsset + $leaseAsset - $coreLiability - $leaseLiability
        $wc = $core - $previousCore
        $retainedLoan = $loanGross * (.62d + .025d * $ramp) * (.76d + .24d * $cycle)
        $toSell = $loanGross * (.38d - .025d * $ramp) * (1d + ($a.LoanInventoryScale - 1d) * $ramp) * (1.55d - .55d * $cycle)
        $funded = $september.RestrictedCreditFunding * (.62d + .38d * $loanGross / $openingGrossLoans)
        $netLoan = $retainedLoan + $toSell - $funded
        $tools = (.09d + $case.ExtraAcquiredTools * $ramp) * $price
        $other = $netLoan - $previousLoan + $tools
        $investment = $wc + $capex + $other - $da
        $newDebt = 0d
        if (-not $NoBorrow) { $newDebt = $investment * $debtShare }
        $coupon = $couponPath[$i] + $a.DebtCost - .044d
        if ($Id -in 'C', 'D') { $coupon += .0035d * $ramp }
        $interest = $debt * $coupon
        $tax = [math]::Max(0d, ($ebit - $interest) * ($a.NormalTax - .01d * (1d - $ramp)))
        $income = $ebit - $interest - $tax
        $flow = $income + $da - $capex - $wc - $other + $newDebt
        $production += $capex + $tools - $da
        $intangibles += $tools - [math]::Min(.07d, $intangibles)
        $payable = $openingPayable * (.38d + .62d * ($checkoutTpv + $pspTpv) / 1553d)
        $assets = $cash + $coreAsset + $leaseAsset + $production + $september.Goodwill + $retainedLoan + $toSell + $payable - $funded
        $liabilities = $coreLiability + $leaseLiability + $payable
        $debt += $newDebt
        $equity += $income - $flow
        $gap = $assets - $liabilities - $debt - $equity
        $balances.Add([math]::Abs($gap))
        if ([math]::Abs($gap) -gt .000000001d) { throw "Balance failed for $Id at P$period." }
        $discount *= 1d + $Rate
        $pv += $flow / $discount
        [pscustomobject][ordered]@{
            Period=$period; Revenue=$salesTotal; Checkout=$revenue[0]; Processing=$revenue[1]; Consumer=$revenue[2]
            Growth=$salesTotal / $previousRevenue - 1d; Funding=$funding; Loss=$loss; Overhead=($overhead -join ', ')
            EBIT=$ebit; Margin=$ebit / $salesTotal; Interest=$interest; Tax=$tax; NI=$income; DA=$da; Capex=$capex
            WC=$wc; Other=$other; NewDebt=$newDebt; Owner=$flow; Discount=1d/$discount; PvFlow=$flow/$discount
            Assets=$assets; Liabilities=$liabilities; PPE=$production-$intangibles; Intangibles=$intangibles; Debt=$debt; Equity=$equity; Balance=$gap
        }
        $previousRevenue = $salesTotal
        $previousCore = $core
        $previousLoan = $netLoan
        $lastGrossLoan = $retainedLoan + $toSell
    }
    $last = $rows[-1]
    $growth = $a.TerminalGrowth
    $nextRevenue = $last.Revenue * (1d + $growth)
    $nextEbit = $nextRevenue * $last.Margin
    $nopat = $nextEbit * (1d - $a.NormalTax)
    $nextInterest = $last.Debt * $coupon
    $nextIncome = $nopat - $nextInterest * (1d - $a.NormalTax)
    $netInvestment = $nopat * $growth / $NewReturn
    $terminalDebt = 0d
    if (-not $NoBorrow) { $terminalDebt = $netInvestment * $debtShare }
    $terminalCash = $nextIncome - $netInvestment + $terminalDebt
    $terminalValue = $terminalCash / ($Rate - $growth)
    $terminalPv = $terminalValue / $discount
    $raw = ($pv + $terminalPv + $openingExcess) / $shareCount
    [pscustomobject][ordered]@{
        Id=$Id; Name=$case.Name; Probability=$case.Probability; Rate=$Rate; R=$NewReturn; ShareOfNopat=$growth/$NewReturn
        Revenue=$nextRevenue; EBIT=$nextEbit; Interest=$nextInterest; NOPAT=$nopat; NI=$nextIncome; Investment=$netInvestment
        TerminalBorrowing=$terminalDebt; TerminalCash=$terminalCash; TerminalValue=$terminalValue; TerminalPV=$terminalPv
        ExplicitPV=$pv; Excess=$openingExcess; Shares=$shareCount; Raw=$raw; Value=[math]::Max(0d,$raw)
        MaxBalanceGap=($balances | Measure-Object -Maximum).Maximum; Rows=$rows
    }
}

function Get-Recovery([decimal]$Rate) {
    $loans = $september.LoansHeld + $september.LoansSale
    $intangibles = $september.Goodwill + $september.IntangibleAssets
    $other = $september.Assets - ($september.CorporateLiquid + $september.StrategicAssets + $september.SettlementAssets + $loans + $intangibles)
    $proceeds = $september.CorporateLiquid * $failure.CorporateRecovery + $september.StrategicAssets * $failure.StrategicRecovery +
        $september.SettlementAssets * $failure.SettlementRecovery + $loans * $failure.LoanRecovery +
        $intangibles * $failure.GoodwillAndIntangibleRecovery + $other * $failure.OtherAssetRecovery
    $claims = $september.Liabilities + $failure.PriorityAndWindDownCost
    $discount = 1d
    for ($year = 1; $year -le $failure.YearsToDistribution; $year++) { $discount *= 1d + $Rate }
    $raw = ($proceeds - $claims) / ($discount * $shareCount)
    [pscustomobject]@{ Id='E'; Name='Settlement failure'; Probability=$defaultProbability; Proceeds=$proceeds; Claims=$claims; Raw=$raw; Value=[math]::Max(0d,$raw) }
}

function Get-RoundedWeightedValue($Paths) {
    $weighted = 0d
    $probability = 0d
    foreach ($path in $Paths) {
        $weighted += $path.Probability * [decimal]::Round($path.Value, 2)
        $probability += $path.Probability
        if ($path.Probability -ge .1d -and ($path.Probability % .05d) -ne 0d) { throw 'Probability step failed.' }
        if (($path.Probability % .01d) -ne 0d) { throw 'Probability precision failed.' }
    }
    if ([math]::Abs($probability - 1d) -gt .000000001d) { throw 'Probabilities do not sum to one.' }
    [decimal]::Round($weighted, 2)
}

$original = @(
    foreach ($id in $scenarios.Keys) {
        $return = $requiredReturn
        if ($id -eq 'B') { $return = $a.TerminalReturnB }
        New-OperatingPath $id $requiredReturn $return
    }
    Get-Recovery $requiredReturn
)
$corrected = @(
    foreach ($path in $original) {
        if ($path.Id -eq 'B') { New-OperatingPath $path.Id $requiredReturn $correctedBReturn }
        else { $path }
    }
)
$sensitivity = [ordered]@{
    LowerRate = (New-OperatingPath B ($requiredReturn - .01d) ($correctedBReturn - .01d)).Value
    HigherRate = (New-OperatingPath B ($requiredReturn + .01d) ($correctedBReturn + .01d)).Value
    NoBorrowing = (New-OperatingPath B $requiredReturn $correctedBReturn -NoBorrow).Value
    FrozenRatios = (New-OperatingPath B $requiredReturn $correctedBReturn -Freeze).Value
}
$originalFades = [ordered]@{}
foreach ($id in $scenarios.Keys) {
    $return = $requiredReturn
    if ($id -eq 'B') { $return = $a.TerminalReturnB }
    $originalFades[$id] = (New-OperatingPath $id $requiredReturn $return -Freeze).Value
}
$audit = [pscustomobject]@{
    Treasury=$treasury; ERP=$erp; R=$requiredReturn; Shares=$shareCount; DebtShare=$debtShare; Excess=$openingExcess
    OpeningEquity=$openingEquity; OpeningDebt=$openingDebt; FY26Revenue=$fy26Revenue
    TtmRevenue=$reported.FY25Revenue+$reported.Sep26Revenue-$reported.Sep25Revenue
    TtmEbit=$reported.FY25Ebit+$reported.Sep26Ebit-$reported.Sep25Ebit
    TtmNI=$reported.FY25Net+$reported.Sep26Net-$reported.Sep25Net
    Original=$original; Corrected=$corrected; Sensitivity=$sensitivity; OriginalFades=$originalFades
    WeightedBefore=(Get-RoundedWeightedValue $original); WeightedAfter=(Get-RoundedWeightedValue $corrected)
}
if ($WriteFiles) {
    $audit | ConvertTo-Json -Depth 6 | Set-Content (Join-Path $PSScriptRoot '03-refute-recompute.json') -Encoding utf8
}
$audit
