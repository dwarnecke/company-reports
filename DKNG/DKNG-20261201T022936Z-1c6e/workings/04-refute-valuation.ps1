param([switch]$Annual)

$ErrorActionPreference = 'Stop'
# Prior stage's raw stated drivers only. This script does not call the Model valuation.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')
$revolverEnd = [datetime]'2031-08-25'
$ttmCapitalizedSBC = [decimal]23.500 - [decimal]17.466 + [decimal]19.173
$capitalizedAwardRate = $ttmCapitalizedSBC / ([decimal]6054.525 - [decimal]4065.332 + [decimal]4418.374)
$installmentOne = [decimal]1.50
$installmentTwo = [decimal]1.75
$termOneFeeRate = ([decimal]11.9 + [decimal]3.1) / [decimal]600
$termTwoFeeRate = ([decimal]10.8 + [decimal]2.9) / [decimal]700
$renewedTermYears = [decimal]7
$basisPoints = [decimal]10000
$afterTaxOperating = [decimal]0.74
$r = [decimal]0.0493 + [decimal]0.0462

function Min([decimal]$a, [decimal]$b) { if ($a -le $b) { $a } else { $b } }
function Max([decimal]$a, [decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function After([datetime]$start, [datetime]$end, [datetime]$event) {
    $days = [decimal]($end - $start).Days
    (Min $days (Max 0 ([decimal]($end - $event).Days))) / $days
}
function Check([decimal]$difference, [string]$message) {
    if ([math]::Abs($difference) -gt [decimal]0.0000001) { throw "$message ($difference)" }
}
function Quarterly-Payments([datetime]$start, [datetime]$end, [datetime]$maturity, [decimal]$amount) {
    $total = [decimal]0
    $quarterEndMonth = 3 * [int][math]::Ceiling([decimal]$start.Month / 3)
    $month = [datetime]::new($start.Year, $quarterEndMonth, 1)
    while ($month -le $end -and $month -lt $maturity) {
        $paymentDate = [datetime]::new($month.Year, $month.Month, [datetime]::DaysInMonth($month.Year, $month.Month))
        if ($paymentDate -gt $start -and $paymentDate -le $end -and $paymentDate -lt $maturity) { $total += $amount }
        $month = $month.AddMonths(3)
    }
    $total
}

Check ([decimal]105 / (1 + [decimal]0.05) - 100) 'Known PV calculation failed'
Check ($r - $treasury - $erp) 'Rate differs from Model'
$face = $balance.TermOne + $balance.TermTwo + $balance.Convert
$capacity = $balance.Revolver - $balance.Letters
$borrowLimit = $balance.Revolver * $balance.SpringingUse - $balance.Letters
$L = $balance.DebtCarrying / ($balance.DebtCarrying + $balance.BookEquity)
$products = 'Sports','Casino','Predictions','Other'
$costs = 'Marketing','Technology','Overhead','DA','Capex','Access','SBC'
$q4 = @{
    Sales = $stub.FYRevenue - $interim.Revenue
    Adj = $stub.FYAdjustedEBITDA - $interim.AdjustedEBITDA
    Sports = $stub.SportsHandle * $stub.SportsTake
    Casino = $stub.Casino; Predictions = $stub.Predictions
}
$q4.Other = $q4.Sales - $q4.Sports - $q4.Casino - $q4.Predictions
$q4.EBIT = $q4.Adj - $stub.DA - $stub.SBC
$q4Ratios = @{}
$q4Gross = [decimal]0
foreach ($product in $products) {
    $q4Ratios[$product] = $stub["${product}Gross"]
    $q4Gross += $q4[$product] * $q4Ratios[$product]
}
foreach ($field in $costs) { $q4[$field] = $stub[$field] }
$q4.Marketing = $q4Gross - $q4.Technology - $q4.Overhead - $q4.EBIT
$termInterestToday = $balance.TermOne * $balance.TermOneRate + $balance.TermTwo * $balance.TermTwoRate
$elapsed = $stub.OctoberNovemberShare
$bridgeEarnings = $elapsed * ($q4.EBIT - $stub.CashTax) - ($termInterestToday + $capacity * $operations.RevolverUndrawnFee) / 6
$cashChange = $bridgeEarnings + $elapsed * ($q4.DA + $q4.SBC - $q4.Capex - $q4.Access) + $stub.WCRelease - $stub.Withholding - $stub.Buybacks + $stub.OtherCashMovement
$excess = $balance.Cash + $cashChange - $operations.MinimumCash + $balance.Investments - $balance.UnfundedInvestments
$startingCurrentAssets = $balance.Receivables + $balance.Prepaid
$startingCurrentLiabs = $balance.Payables + $balance.OtherCurrent + $stub.WCRelease
$startingWC = $operations.MinimumCash + $startingCurrentAssets - $startingCurrentLiabs
$longAssets = $balance.Restricted + $balance.Goodwill + $balance.LeaseAssets + $balance.Deposits
$startingLongLiabs = $balance.LeaseLiability + $balance.LongTax + $balance.OtherLong
$clientGap = $balance.UsersLiability - $balance.UsersCash
$initialFixed = $balance.Property + $balance.Intangibles + $elapsed * ($stub.Capex + $stub.Access - $stub.DA)
$initialEquity = $startingWC + $initialFixed + $longAssets - $startingLongLiabs - $clientGap - $face
$translatedBookEquity = $balance.BookEquity + $bridgeEarnings + $elapsed * $stub.SBC - $stub.Withholding - $stub.Buybacks + $stub.OtherCashMovement - ($balance.Cash + $cashChange - $operations.MinimumCash) - $balance.Investments - ($face - $balance.DebtCarrying)
Check ($initialEquity - $translatedBookEquity) 'Opening equity does not reconcile'

$eventPriorVolume = [decimal]0
foreach ($bar in $predictionVolumeBars) { $eventPriorVolume += $bar / 12 }
$handle2026 = $interim.SportsVolume + $stub.SportsHandle - $eventPriorVolume
$casino2026 = $interim.Casino + $q4.Casino
$other2026 = $interim.Other + $q4.Other
Check ($interim.SportsRevenue - $interim.PredictionRevenue + $q4.Sports + $casino2026 + $other2026 + $interim.PredictionRevenue + $q4.Predictions - $stub.FYRevenue) 'FY2026 sales do not reconcile'

function Build-Periods($case) {
    $handle = $handle2026; $casino = $casino2026; $other = $other2026
    $eventVolume = [decimal]$case.PredictionInitial
    $previous = $q4; $previousRatios = $q4Ratios
    for ($i = 0; $i -lt 10; $i++) {
        $handle *= 1 + [decimal]$case.SportsGrowth[$i] / $basisPoints
        $casino *= (1 + [decimal]$case.CasinoGrowth[$i] / $basisPoints) * (1 + [decimal]$case.CasinoYield[$i] / $basisPoints)
        $other *= 1 + [decimal]$case.OtherGrowth[$i] / $basisPoints
        $eventVolume *= 1 + [decimal]$case.PredictionGrowth[$i] / $basisPoints
        $fiscal = @{ Sports = $handle * [decimal]$case.SportsTake[$i] / $basisPoints; Casino = $casino; Other = $other; Predictions = $eventVolume * [decimal]$case.PredictionTake[$i] / $basisPoints }
        $core = $fiscal.Sports + $fiscal.Casino + $fiscal.Other
        $fiscalSales = $core + $fiscal.Predictions
        $fiscal.Marketing = $core * [decimal]$case.CoreMarketing[$i] / $basisPoints + [decimal]$case.PredictionMarketing[$i]
        $fiscal.Technology = $core * [decimal]$case.CoreTech[$i] / $basisPoints + [decimal]0.70 * [decimal]$case.PredictionSupport[$i]
        $fiscal.Overhead = $core * [decimal]$case.CoreOverhead[$i] / $basisPoints + [decimal]0.30 * [decimal]$case.PredictionSupport[$i]
        foreach ($field in 'DA','Capex','Access','SBC') { $fiscal[$field] = $fiscalSales * [decimal]$case[$field][$i] / $basisPoints }
        $ratios = @{ Other = [decimal]0.50 }
        $grossKeys = @{ Sports = 'SportsGross'; Casino = 'CasinoGross'; Predictions = 'PredictionGross' }
        foreach ($product in $grossKeys.Keys) { $ratios[$product] = [decimal]$case[$grossKeys[$product]][$i] / $basisPoints }
        $period = @{ P = $i + 1; End = $valuationDate.AddYears($i + 1); Sales = [decimal]0; Gross = [decimal]0; FiscalSales = $fiscalSales }
        $fiscalGross = [decimal]0
        foreach ($field in ($products + $costs)) {
            $oldFraction = $december[$field]
            if ($i -eq 0) { $oldFraction = 1 - $elapsed }
            $oldDollars = $previous[$field] * $oldFraction
            $newDollars = $fiscal[$field] * (1 - $december[$field])
            $period[$field] = $oldDollars + $newDollars
            if ($field -in $products) {
                $period.Sales += $period[$field]
                $period.Gross += $oldDollars * $previousRatios[$field] + $newDollars * $ratios[$field]
                $fiscalGross += $fiscal[$field] * $ratios[$field]
            }
        }
        $period.FiscalProxy = $fiscalGross - $fiscal.Marketing - $fiscal.Technology - $fiscal.Overhead + $fiscal.DA + $fiscal.SBC
        $period.EBIT = $period.Gross - $period.Marketing - $period.Technology - $period.Overhead
        $previous = $fiscal; $previousRatios = $ratios
        $period
    }
}

function Value-Case([string]$id, $periods, [decimal]$rate, [int]$step, [switch]$NoNew, [switch]$Freeze) {
    $case = $scenarios[$id]
    $boundCredits = $step -ge 1
    $chargeCapitalizedSBC = $step -ge 2
    $stopAtMaturity = $step -ge 3
    $resetExchangeReturn = $step -ge 4 -and $id -eq 'A'
    $useTerminalLosses = $step -ge 5 -and $id -eq 'D'
    $amortizeTerms = $step -ge 6
    $chargeTermFees = $step -ge 7
    $priorDate = $valuationDate; $factor = [decimal]1; $cashPV = [decimal]0
    $annualDiscount = [decimal]1 / (1 + $rate)
    $equity = $initialEquity; $fixed = $initialFixed; $oldWC = $startingWC
    if ($chargeCapitalizedSBC) {
        # Noncash additions in the elapsed stub raise fixed assets and equity equally.
        $stubCapitalizedAwards = $q4.Sales * $elapsed * $capitalizedAwardRate
        $fixed += $stubCapitalizedAwards; $equity += $stubCapitalizedAwards
    }
    $debt = $face; $addDebt = [decimal]0; $longLiabs = $startingLongLiabs
    $termOne = $balance.TermOne; $termTwo = $balance.TermTwo
    $oldLoss = $operations.FederalPre2018Nol; $federalLoss = $operations.FederalNol; $stateLoss = $operations.StateNol
    $fedCredits = $operations.FederalCredits; $stateCredits = $operations.StateCredits
    $unusedFloorCredits = [decimal]0; $largestError = [decimal]0
    $priorSales = $operations.BaseTtmRevenue
    $rows = foreach ($p in $periods) {
        $i = $p.P - 1; $sales = $p.Sales; $ebit = $p.EBIT; $da = $p.DA; $capex = $p.Capex
        $opCash = $operations.MinimumCash + $operations.IncrementalCashRatio * (Max 0 ($sales - $operations.BaseTtmRevenue))
        $tradeWC = $p.Predictions * [decimal]0.125
        $wc = $opCash + $sales * [decimal]$case.WorkingCapital[$i] / $basisPoints + $tradeWC
        if ($Freeze -and $p.P -gt $operations.PreFadeYear) {
            $ebit = $sales * $held.Margin; $da = $sales * $held.DARatio
            $capex = $sales * $held.CapexRatio; $wc = $sales * $held.WCRatio
        }
        if ($p.P -eq $operations.PreFadeYear) { $held = @{ Margin = $ebit/$sales; DARatio = $da/$sales; CapexRatio = $capex/$sales; WCRatio = $wc/$sales } }
        $awards = [decimal]0
        if ($chargeCapitalizedSBC) { $awards = $sales * $capitalizedAwardRate }
        $settle = $operations.ContingentSettlement[$i]
        $licenseAndSettlements = $p.Access + $settle
        $wcChange = $wc - $oldWC
        $investment = $capex + $awards + $wcChange + $licenseAndSettlements - $da
        $revolverFeeShare = [decimal]1
        if ($stopAtMaturity) { $revolverFeeShare -= (After $priorDate $p.End $revolverEnd) }
        $convertElapsed = After $priorDate $p.End $convertMaturity
        $firstElapsed = After $priorDate $p.End $termB1Maturity
        $secondElapsed = After $priorDate $p.End $termB2Maturity
        $onePay = [decimal]0; $twoPay = [decimal]0
        if ($amortizeTerms) {
            $onePay = Quarterly-Payments $priorDate $p.End $termB1Maturity $installmentOne
            $twoPay = Quarterly-Payments $priorDate $p.End $termB2Maturity $installmentTwo
        }
        $interest = $termOne * $balance.TermOneRate * (1 - $firstElapsed) + ($termOne - $onePay) * $case.TermRefiRate * $firstElapsed
        $interest += $termTwo * $balance.TermTwoRate * (1 - $secondElapsed) + ($termTwo - $twoPay) * $case.TermRefiRate * $secondElapsed
        $interest += [decimal]$case.RefinanceConvert * $case.ConvertRate * $convertElapsed + $addDebt * $case.IncrementalRate + ($capacity - $addDebt) * $operations.RevolverUndrawnFee * $revolverFeeShare
        $termOne -= $onePay; $termTwo -= $twoPay
        $termFees = [decimal]0
        if ($chargeTermFees) {
            if ($priorDate -lt $termB1Maturity -and $p.End -ge $termB1Maturity) { $termFees += $termOne * $termOneFeeRate }
            if ($priorDate -lt $termB2Maturity -and $p.End -ge $termB2Maturity) { $termFees += $termTwo * $termTwoFeeRate }
        }
        $principalChange = -$onePay - $twoPay
        if ($priorDate -lt $convertMaturity -and $p.End -ge $convertMaturity) {
            $principalChange += [decimal]$case.RefinanceConvert - $balance.Convert
            $interest += [decimal]$case.RefinanceConvert * [decimal]$case.RefinanceFee / 100
        }
        $draw = [decimal]0
        if (-not $NoNew) {
            $limit = Min ([decimal]$case.IncrementalDebtCap) $borrowLimit
            $draw = Max (-$addDebt) (Min ($L * $investment) ($limit - $addDebt))
            if ($stopAtMaturity -and $p.End -ge $revolverEnd) { $draw = Min 0 $draw }
        }
        $borrowing = $principalChange + $draw; $addDebt += $draw; $debt += $borrowing
        $pretax = $ebit - $interest
        $taxBase = Max 0 $pretax
        $oldUsed = Min $oldLoss $taxBase; $oldLoss -= $oldUsed
        $fedUsed = Min $federalLoss (($taxBase - $oldUsed) * $operations.FederalNolLimit); $federalLoss -= $fedUsed
        $stateLoss = Max 0 ($stateLoss - $operations.StateNolAnnualExpiry)
        $stateUsed = Min $stateLoss ($taxBase * $operations.StateNolLimit); $stateLoss -= $stateUsed
        $fedTax = ($taxBase - $oldUsed - $fedUsed) * $operations.FederalRate
        $otherTax = ($taxBase - $stateUsed) * $operations.OtherTaxRate
        $fedUsedCredit = Min $fedTax (Min $fedCredits $operations.FederalAnnualCredit)
        $stateUsedCredit = Min $otherTax (Min $stateCredits $operations.StateAnnualCredit)
        $room = Max 0 ($fedTax + $otherTax - $operations.TaxFloor)
        $unusedFloorCredits += Max 0 ($fedUsedCredit + $stateUsedCredit - $room)
        if ($boundCredits) { $fedUsedCredit = Min $room $fedUsedCredit; $stateUsedCredit = Min ($room - $fedUsedCredit) $stateUsedCredit }
        $fedCredits -= $fedUsedCredit; $stateCredits -= $stateUsedCredit
        $tax = Max $operations.TaxFloor ($fedTax + $otherTax - $fedUsedCredit - $stateUsedCredit)
        # Use gross upfront cash fees and omit any future tax shield on them.
        $ni = $pretax - $tax - $termFees
        $owner = $ni + $da - $capex - $awards - $wcChange - $licenseAndSettlements + $borrowing
        $factor *= $annualDiscount; $cashPV += $owner * $factor
        $fixed += $capex + $awards + $p.Access - $da
        if ($fixed -lt 0) { throw 'Operating fixed assets are negative' }
        $longLiabs -= $settle; $equity += $ni - $owner
        $shortAssets = $sales * $operations.NoncashCurrentAssetRatio + $tradeWC
        $shortLiabs = $shortAssets + $opCash - $wc
        $clientCash = $balance.UsersCash * $sales / $operations.BaseTtmRevenue
        $assets = $shortAssets + $opCash + $fixed + $longAssets + $clientCash
        $liabilities = $shortLiabs + $longLiabs + $clientCash + $clientGap
        $error = $assets - $liabilities - $debt - $equity
        Check $error "$id balance sheet in P$($p.P)"
        Check ($owner - $ni + $investment - $borrowing) "$id owner cash flow in P$($p.P)"
        Check ($p.Sports + $p.Casino + $p.Predictions + $p.Other - $sales) "$id sales in P$($p.P)"
        $largestError = Max $largestError ([math]::Abs($error))
        [pscustomobject]@{ P=$p.P; End=$p.End; Sales=$sales; Sports=$p.Sports; Casino=$p.Casino; Predictions=$p.Predictions; Other=$p.Other; Growth=$sales/$priorSales-1; EBIT=$ebit; Gross=$p.Gross; Marketing=$p.Marketing; Technology=$p.Technology; Overhead=$p.Overhead; SBC=$p.SBC; Interest=$interest; TermFees=$termFees; Tax=$tax; NI=$ni; DA=$da; Capex=$capex; CapitalizedSBC=$awards; WC=$wc; WCInvestment=$wcChange; OtherInvestment=$licenseAndSettlements; Investment=$investment; Borrowing=$borrowing; Draw=$draw; TotalDraw=$addDebt; Owner=$owner; DF=$factor; PV=$owner*$factor; Assets=$assets; OpLiabs=$liabilities; Debt=$debt; Equity=$equity }
        $oldWC = $wc; $priorDate = $p.End; $priorSales = $sales
    }
    $last = $rows[-1]; $g = $case.G; $return = $rate
    if ($null -ne $case.R -and -not $resetExchangeReturn) { $return = $case.R }
    if ($rate -le $g) { throw 'Invalid terminal discount spread' }
    $terminalSales = $last.Sales * (1 + $g); $terminalEbit = $last.EBIT * (1 + $g)
    Check ($last.Debt - $termOne - $termTwo - [decimal]$case.RefinanceConvert - $addDebt) "$id debt composition"
    $terminalInterest = ($termOne + $termTwo) * $case.TermRefiRate + [decimal]$case.RefinanceConvert * $case.ConvertRate + $addDebt * $case.IncrementalRate
    if (-not $stopAtMaturity) { $terminalInterest += ($capacity - $addDebt) * $operations.RevolverUndrawnFee }
    $terminalFees = [decimal]0
    if ($chargeTermFees) { $terminalFees = ($termOne * $termOneFeeRate + $termTwo * $termTwoFeeRate) / $renewedTermYears }
    $terminalTaxBase = Max 0 ($terminalEbit - $terminalInterest)
    $terminalNI = $terminalEbit - $terminalInterest - $terminalTaxBase * (1 - $afterTaxOperating) - $terminalFees
    $terminalNOPAT = $terminalEbit * $afterTaxOperating
    $terminalInvestment = $terminalNOPAT * $g / $return
    Check ($terminalInvestment - $terminalNOPAT * ($g / $return)) "$id terminal reinvestment"
    $terminalCashCapex = $terminalInvestment + ($last.DA - $last.OtherInvestment - $last.CapitalizedSBC) * (1 + $g) - $last.WC * $g
    $terminalBorrowing = [decimal]0
    if (-not $NoNew -and $case.IncrementalDebtCap -gt 0) { $terminalBorrowing = Min ($L * $terminalInvestment) ($g * $last.Debt) }
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalBorrowing
    $terminalPV = $factor * $terminalOwner / ($rate - $g)
    $lossPV = [decimal]0; $lastShieldPeriod = 10
    $originalRemainingNol = $federalLoss
    if ($useTerminalLosses) {
        # The original indefinite pool is finite in dollars. Shield only federal tax;
        # no revaluation of expired/expiring, state, credit, or future-loss attributes.
        $shieldFactor = $factor
        $annualTaxBase = $terminalTaxBase
        while ($federalLoss -gt 0 -and $annualTaxBase -gt 0) {
            $lastShieldPeriod++
            $shieldFactor *= $annualDiscount
            $offset = Min $federalLoss ($annualTaxBase * $operations.FederalNolLimit)
            $lossPV += $shieldFactor * $offset * $operations.FederalRate
            $federalLoss -= $offset
            $annualTaxBase *= 1 + $g
        }
    }
    $price = ($cashPV + $terminalPV + $lossPV + $excess) / $shares
    [pscustomobject]@{ ID=$id; Step=$step; Price=Max 0 $price; Raw=$price; CashPV=$cashPV; TerminalPV=$terminalPV; NOLPV=$lossPV; NOLLast=$lastShieldPeriod; NOLLeft=$originalRemainingNol; LegacyLossLeft=$oldLoss; R=$return; G=$g; P11NOPAT=$terminalNOPAT; P11Invest=$terminalInvestment; P11Capex=$terminalCashCapex; P11Sales=$terminalSales; P11NI=$terminalNI; P11Borrow=$terminalBorrowing; P11Owner=$terminalOwner; P10Factor=$factor; MaxBSError=$largestError; FloorCredits=$unusedFloorCredits; FY27Sales=$periods[0].FiscalSales; FY27Proxy=$periods[0].FiscalProxy; Dec26Sales=$q4.Sales*(1-$elapsed); Rows=$rows }
}

$e = $scenarios.E
$estate = [decimal]$e.CashAtDistress + $balance.Receivables*$e.ReceivablesRecovery + $balance.Prepaid*$e.PrepaidsRecovery + $balance.Property*$e.PPERecovery + $balance.Intangibles*$e.IntangiblesRecovery + $balance.Deposits*$e.DepositsRecovery + $balance.Investments*$e.EquityInvestmentRecovery
$residual = $estate - $face - [decimal]$e.ClaimsAndCostsBeyondDebt
$distress = @{}
foreach ($shift in [decimal[]](-0.01,0,0.01)) {
    $recoveryDF = [decimal]1
    $annualDiscount = [decimal]1 / (1 + $r + $shift)
    for ($p = 1; $p -le $e.RecoveryPeriod; $p++) { $recoveryDF *= $annualDiscount }
    $distress[$shift] = $residual * $recoveryDF / $shares
}
$finalStep = 7
$all = @{}; $details = @{}; $sensitivities = @(); $originalSensitivities = @()
$totalProbability = $e.Probability
foreach ($id in 'A','B','C','D') {
    $totalProbability += $scenarios[$id].Probability
    $periods = @(Build-Periods $scenarios[$id])
    for ($step = 0; $step -le $finalStep; $step++) { $all["$id$step"] = Value-Case $id $periods $r $step }
    $details[$id] = $all["$id$finalStep"]
    $originalSensitivities += [pscustomobject]@{
        ID=$id; Base=$all["${id}0"].Price
        Minus100=(Value-Case $id $periods ($r - [decimal]0.01) 0).Price
        Plus100=(Value-Case $id $periods ($r + [decimal]0.01) 0).Price
        NoNew=(Value-Case $id $periods $r 0 -NoNew).Price
        Freeze=(Value-Case $id $periods $r 0 -Freeze).Price
    }
    $sensitivities += [pscustomobject]@{
        ID=$id; Base=$details[$id].Price
        Minus100=(Value-Case $id $periods ($r - [decimal]0.01) $finalStep).Price
        Plus100=(Value-Case $id $periods ($r + [decimal]0.01) $finalStep).Price
        NoNew=(Value-Case $id $periods $r $finalStep -NoNew).Price
        Freeze=(Value-Case $id $periods $r $finalStep -Freeze).Price
    }
}
Check ($totalProbability - 1) 'Probabilities do not sum to one'

function Print-Rows($objects, [string[]]$columns) {
    '| ' + ($columns -join ' | ') + ' |'
    '| ' + (($columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $objects) {
        $cells = foreach ($column in $columns) {
            $value = $row.$column
            if ($value -is [decimal]) { $value = $value.ToString('F4', [cultureinfo]::InvariantCulture) }
            $value
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

"r=$r, L=$L, excess=$excess, unrestricted cash=$($balance.Cash+$cashChange), shares=$shares, opening WC including operating cash=$startingWC, debt=$face; probability=$totalProbability"
"Q4 revenue=$($q4.Sales), EBITDA=$($q4.Adj), EBIT=$($q4.EBIT); modeled capitalized stock compensation rate=$capitalizedAwardRate"
"Restructuring assets=$estate; residual=$residual; raw per share -100/base/+100: $($distress[[decimal]-0.01]), $($distress[[decimal]0]), $($distress[[decimal]0.01]); floored per share 0"
$priorWeighted = [decimal]0
for ($step = 0; $step -le $finalStep; $step++) {
    $weighted = [decimal]0
    $entry = foreach ($id in 'A','B','C','D') {
        $result = $all["$id$step"]
        $weighted += $result.Price * $scenarios[$id].Probability
        [pscustomobject]@{ ID=$id; Price=$result.Price.ToString('F8'); CashPV=$result.CashPV.ToString('F4'); TerminalPV=$result.TerminalPV.ToString('F4'); LossPV=$result.NOLPV.ToString('F4'); FloorCredit=$result.FloorCredits.ToString('F4'); TotalDraw=$result.Rows[-1].TotalDraw.ToString('F4') }
    }
    'Step {0} weighted {1:F8} change {2:+0.00000000;-0.00000000;0.00000000}' -f $step, $weighted, ($weighted-$priorWeighted)
    Print-Rows $entry @('ID','Price','CashPV','TerminalPV','LossPV','FloorCredit','TotalDraw')
    $priorWeighted = $weighted
}
'Original sensitivities'
Print-Rows $originalSensitivities @('ID','Base','Minus100','Plus100','NoNew','Freeze')
'Corrected sensitivities'
Print-Rows $sensitivities @('ID','Base','Minus100','Plus100','NoNew','Freeze')
foreach ($id in 'A','B','C','D') {
    $result = $details[$id]; $rows = $result.Rows
    $p1 = $rows[0]; $p5 = $rows[4]; $p10 = $rows[-1]
    "Outcome $id. FY27 revenue/proxy, Dec26 revenue: $($result.FY27Sales), $($result.FY27Proxy), $($result.Dec26Sales); indefinite NOL, legacy NOL, last shield period: $($result.NOLLeft), $($result.LegacyLossLeft), $($result.NOLLast); maximum balance difference: $($result.MaxBSError)"
    'P10 EBIT margin {0:P4}, growth {1:P4}; P1-P5 and P5-P10 marginal EBIT {2:P4}, {3:P4}; P10 cash capex/revenue {4:P4}; P11 cash capex/revenue {5:P4}; P11 NOPAT reinvested {6:P4}' -f ($p10.EBIT/$p10.Sales),$p10.Growth,(($p5.EBIT-$p1.EBIT)/($p5.Sales-$p1.Sales)),(($p10.EBIT-$p5.EBIT)/($p10.Sales-$p5.Sales)),($p10.Capex/$p10.Sales),($result.P11Capex/$result.P11Sales),($result.G/$result.R)
    Print-Rows @($result) @('R','G','P11NOPAT','P11NI','P11Invest','P11Borrow','P11Owner','P10Factor','NOLPV')
    Print-Rows @($p10) @('Sports','Casino','Predictions','Other','Sales','Gross','EBIT','Capex','DA','WC')
    $sample = $rows
    if (-not $Annual) { $sample = $rows[0],$rows[3],$rows[4],$rows[9] }
    Print-Rows $sample @('P','Sales','Gross','Marketing','Technology','Overhead','EBIT','SBC','Interest','TermFees','Tax','NI','DA','Capex','CapitalizedSBC','WCInvestment','OtherInvestment','Investment','Borrowing','Owner','DF','PV','Assets','OpLiabs','Debt','Equity')
}
