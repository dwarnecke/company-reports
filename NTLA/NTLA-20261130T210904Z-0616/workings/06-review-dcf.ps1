$ErrorActionPreference = 'Stop'
# Expected published values, in dollars per common share.
$expectedWeighted = [decimal[]]@(19.697173232,18.332652651,15.667336052,15.758616314,15.754463710,15.743538361,15.647186540)
$expectedCompareRaw = [decimal[]]@(52.715654,38.398523,14.178050,9.211746,6.578232,3.180444,32.287218,22.026189,-1.618134,-3.482381,-0.019717,-0.572552)
$expectedCompareSensitivity = @{
    A=@(60.67,46.13,51.56,51.45); B=@(44.18,33.60,37.55,38.20); C=@(15.78,12.81,13.94,14.89)
    D=@(10.22,8.35,9.06,10.36); E=@(7.17,6.06,6.51,7.38); F=@(3.41,2.98,3.16,4.30)
    G=@(38.13,27.50,31.44,28.55); H=@(26.21,18.60,21.41,19.38); I=@(0,0,0,0)
    J=@(0,0,0,0); K=@(0,0.02,0,0)
}
$culture = [Globalization.CultureInfo]::InvariantCulture
$epsilon = [decimal]0.0000001

# Reuse the stated inputs only. No earlier calculation function or output schedule is invoked.
$inputSource = Get-Content -Encoding UTF8 -Raw (Join-Path $PSScriptRoot '04-refute-dcf.ps1')
$endInputs = $inputSource.IndexOf('function Get-Factor(')
if ($endInputs -lt 0) { throw 'Unable to locate forecast declarations.' }
. ([scriptblock]::Create($inputSource.Substring(0,$endInputs)))
$leaseSource = Get-Content -Encoding UTF8 -Raw (Join-Path $PSScriptRoot '05-compare-diagnostics.ps1')
$startLease = $leaseSource.IndexOf('$fifthFloorTotal =')
$endLeaseInputs = $leaseSource.IndexOf('# Public pricing conventions')
if ($startLease -lt 0 -or $endLeaseInputs -le $startLease) { throw 'Unable to locate lease declarations.' }
. ([scriptblock]::Create($leaseSource.Substring($startLease,$endLeaseInputs-$startLease)))

function Get-Compound([decimal]$rate,[int]$periods) {
    [decimal]$factor = 1
    for ($year=1; $year -le $periods; $year++) { $factor *= 1+$rate }
    return $factor
}
if ([decimal]121/(Get-Compound 0.10 2) -ne 100) { throw 'Known discounted cash flow failed.' }

function Get-LeaseFlows([bool]$prorateFirstRent) {
    $firstRent = $fifthFloorDelivery.AddDays($fifthFloorRentDelayDays+$fifthFloorAbatementDays+1)
    $weights = [decimal[]]::new(12)
    $monthStart = [datetime]::new($fifthFloorDelivery.Year,$fifthFloorDelivery.Month,1)
    [decimal]$weight = 1
    [decimal]$weightSum = 0
    $duration = 0
    for ($month=$monthStart; $month -le $fifthFloorExpiry; $month=$month.AddMonths(1)) {
        $duration++
        $monthEnd = $month.AddMonths(1).AddDays(-1)
        if ($monthEnd -lt $firstRent) { continue }
        if ($month.Month -eq $fifthFloorRentIndexMonth -and $month -gt $firstRent) { $weight *= 1+$fifthFloorRentIndex }
        $weightedMonth = $weight
        if ($prorateFirstRent -and $month -lt $firstRent) {
            $weightedMonth *= [decimal]($monthEnd.Day-$firstRent.Day+1)/[decimal]$monthEnd.Day
        }
        $weights[[int][math]::Floor(($duration-1)/12)] += $weightedMonth
        $weightSum += $weightedMonth
    }
    [decimal]$cashSum = 0
    $cash = for ($year=0; $year -lt $weights.Count; $year++) {
        $payment = $fifthFloorTotal*$weights[$year]/$weightSum
        $cashSum += $payment
        $payment
    }
    if ([math]::Abs($cashSum-$fifthFloorTotal) -gt $epsilon -or $cash[0] -ne 0) { throw 'Rent cash flow failed.' }
    return @{ Cash=$cash; Expense=$fifthFloorTotal*12/$duration; FirstRent=$firstRent }
}
$compareRent = Get-LeaseFlows $false
$reviewRent = Get-LeaseFlows $true

$baseline = [ordered]@{}
foreach ($field in $trailingBridge.Keys) {
    $baseline[$field] = $trailingBridge[$field][0] + $trailingBridge[$field][2] - $trailingBridge[$field][1]
}
$baseline.EBIT = $baseline.Collaboration-$baseline.RD-$baseline.GA
$baseline.WorkingCapitalInvestment = -($baseline.AccountsReceivableCash+$baseline.PrepaidsCash+
    $baseline.AccountsPayableCash+$baseline.AccruedExpensesCash+$baseline.DeferredRevenueCash)
$openingWC = $septAR+$septPrepaid-$septAP-$septAccrued
$openingPPE = $septPPE + $stubFraction*($nineMonthCapex-$sixMonthCapex-$q3DA)
$openingLease = $septLeaseAssets-$septLeaseDebt-$leasePrepayUsePerYear/4*$stubFraction
$fixedAssets = $minCash+$restricted+$otherOpAssets
$septOperatingCapital = $fixedAssets+$openingWC+$septPPE+$septLeaseAssets-$septLeaseDebt
$leverage = $initialDebt/$septOperatingCapital
$stubLiquidity = $septLiquidity + ($nineMonthCFO-$sixMonthCFO-$nineMonthCapex+$sixMonthCapex)*$stubFraction
$excess = $stubLiquidity-$minCash+$kyverna+$privateInvestment*$privateRecovery
$price = [decimal[]]@($haeUsPrice,$haeExPrice,$cmPrice,$pnPrice)
$variableOperatingCost = [decimal[]]@(($haeVariableRD+$haeVariableGA),($haeVariableRD+$haeVariableGA),
    ($cmVariableRD+$cmVariableGA),($pnVariableRD+$pnVariableGA))
$incrementalInflation = [decimal[]]@($haeInflation,$haeInflation,$attrInflation,$attrInflation)
$volumeTypes = @(
    @{ Existing=$haeUsBacklog; New=$haeUsNew; UnitCost=$haeCogs; Segment='HAE' }
    @{ Existing=$haeExBacklog; New=$haeExNew; UnitCost=$haeCogs; Segment='HAE' }
    @{ Existing=$cmBacklog; New=$cmNew; Solo=$cmSoloVolume; UnitCost=$cmCogs; Segment='CM' }
    @{ Existing=$pnBacklog; New=$pnNew; Solo=$pnSoloVolume; UnitCost=$pnCogs; Segment='PN' }
)
function Get-OperatingForecast($profile,[bool]$exposed,[int]$index,[bool]$signSharing) {
    [decimal]$productRevenue = 0
    [decimal]$existingRevenue = 0
    [decimal]$contribution = 0
    [decimal]$attrSales = 0
    [decimal]$attrContribution = 0
    $royalty = [decimal]0
    $licenseFee = [decimal]0
    $priceFactor = [decimal]1
    if ($exposed) {
        $priceFactor -= $ipPriceHaircut[$index]
        if ($index+1 -ge $profile.AccessYear) { $royalty = $ipRoyalty }
        if ($index+1 -eq $profile.AccessYear) { $licenseFee = $ipAccessFee }
    }
    for ($drug=0; $drug -lt $volumeTypes.Count; $drug++) {
        $drivers = $volumeTypes[$drug]
        if (!$profile[$drivers.Segment]) { continue }
        $existing = $drivers.Existing[$index]
        $volume = $existing+$drivers.New[$index]
        if (!$profile.HAE) {
            $volume = $drivers.Solo[$index]
            if ($index -eq 9) { $existing = $volume*$existing/($drivers.Existing[$index]+$drivers.New[$index]) }
        }
        if ($drug -eq 3 -and $profile.CM) {
            $volume *= $pnIncrementInCardiac
            $existing *= $pnIncrementInCardiac
        }
        $netPrice = $price[$drug]*(Get-Compound $incrementalInflation[$drug] $index)*$priceFactor
        $sales = $volume*$netPrice
        $profit = $sales*(1-$variableOperatingCost[$drug]-$royalty)-$volume*$drivers.UnitCost[$index]
        $productRevenue += $sales
        $existingRevenue += $existing*$netPrice
        $contribution += $profit
        if ($drug -ge 2) { $attrContribution += $profit; $attrSales += $sales }
    }
    $collab = $profile.Collab[$index]
    $coreOperatingCost = $profile.RD[$index]+$profile.GA[$index]+$profile.SBC[$index]+$variableSBC*$productRevenue
    $plant = $fixedCapex[$index]*$profile.CapitalScale+$variableCapex[$index]*$productRevenue
    $dep = $fixedDA[$index]*$profile.CapitalScale+$variableDA*$productRevenue
    $wc = $legacyWC[$index]+$productWC[$index]*$productRevenue
    if (!$profile.HAE -and !$profile.CM -and !$profile.PN) {
        $plant=$pivotCapex[$index]; $dep=$pivotDA[$index]; $wc=$pivotWC[$index]
    }
    if ($index -eq 0) {
        $collab += $decCollab
        $coreOperatingCost += $decRD+$decGA+$decSBC
        $plant += $decCapex
        $dep += $decDA
    }
    $sharePayment = [decimal]0
    if ($attrSales -gt 0) {
        $offset = [math]::Max([decimal]0,$collab-$otherCollabBase)
        $shareableCost = [math]::Max([decimal]0,$profile.FixedAttrAllocation*($coreOperatingCost+$dep)-$offset)
        $sharePayment = $attrContribution-$shareableCost
        if (!$signSharing) { $sharePayment = [math]::Max([decimal]0,$sharePayment) }
        $sharePayment *= $regenShare
    }
    return @{
        Revenue=$productRevenue+$collab; ExistingRevenue=$existingRevenue; Capex=$plant; DA=$dep
        EBIT=$contribution+$collab-$coreOperatingCost-$dep-$sharePayment-$licenseFee
        WC=$wc+$collabWC*$collab
    }
}

function Get-RebuiltValue([string]$id,[int]$step,[decimal]$discount,[bool]$noBorrow,[bool]$frozen) {
    if ($id -eq 'L') {
        $cash = $defaultCash+$defaultWorkingAndFixedAssetProceeds+$defaultInvestmentProceeds-
            $defaultWindDown-$defaultOtherSeniorClaims-$initialDebt*(1+$exitFee)
        $raw = $cash/(Get-Compound $discount $defaultPeriod)/$shares
        return @{ Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
    }
    $descriptor = $outcomes[$id]
    $profile = $profiles[$descriptor[1]]
    $pivot = $id -eq 'K'
    $rent = $null
    if ($step -ge 6) { $rent = $compareRent }
    if ($step -ge 7) { $rent = $reviewRent }
    $postRefiCoupon = $refiCoupon
    if ($pivot) { $postRefiCoupon = $pivotRefiCoupon }
    $loan = $initialDebt
    $available = $delayedCommitments
    $netLegacyLease = $openingLease
    $leaseAdjustment = [decimal]0
    $priorWC = $openingWC
    $priorPPE = $openingPPE
    $ownerCapital = $fixedAssets+$priorWC+$priorPPE+$netLegacyLease-$loan
    $priorGrossReceipts = [decimal[]]@(57.877,67.671,$calendar2026Receipts)
    $threshold = $receiptsTest2026
    $unusedInterest = [decimal]0
    $federalOldLoss = $oldFederalNOL
    $federalLoss = $postFederalNOL
    $stateLoss = $otherNOL
    $federalCredit = $federalCredits
    $stateCredit = $otherCredits
    [decimal]$pv = 0
    $schedule = for ($p=1; $p -le 10; $p++) {
        $index = $p-1
        $op = Get-OperatingForecast $profile $descriptor[2] $index ($step -ge 3)
        if ($p -eq $preFadePeriod) {
            $ratios = @{
                EBIT=$op.EBIT/$op.Revenue; Capex=$op.Capex/$op.Revenue; DA=$op.DA/$op.Revenue; WC=$op.WC/$op.Revenue
            }
        }
        if ($frozen -and $p -gt $preFadePeriod) {
            foreach ($field in $ratios.Keys) { $op[$field] = $ratios[$field]*$op.Revenue }
        }
        $fifthRentExpense = [decimal]0
        $fifthRentChange = [decimal]0
        if ($rent) {
            $fifthRentExpense=$rent.Expense
            $fifthRentChange=$rent.Cash[$index]-$rent.Expense
            $leaseAdjustment += $fifthRentChange
        }
        $operatingIncome = $op.EBIT-$fifthRentExpense
        $draw = [decimal]0
        if ($p -eq 1 -and $profile.HAE -and !$noBorrow) { $draw = $approvalLoan }
        $fees = $drawFee*$draw
        if ($p -lt 3) { $fees += $available*$commitmentFee }
        if ($p -eq 3) { $fees += $available*$commitmentFee/3 }
        $coupon = $baseCoupon
        if ($p -eq $refiPeriod) {
            $coupon = $baseCoupon*$refiPeriodOldFraction+$postRefiCoupon*(1-$refiPeriodOldFraction)
            $fees += $loan*$exitFee
        }
        if ($p -gt $refiPeriod) { $coupon = $postRefiCoupon }
        $couponInterest = $loan*$coupon
        $profit = $operatingIncome-$couponInterest-$fees
        $threshold *= 1+$receiptsTestIndex
        $federalProfit = $profit
        if ($step -ge 4) {
            $allowedInterest = $couponInterest+$unusedInterest
            if (($priorGrossReceipts[0]+$priorGrossReceipts[1]+$priorGrossReceipts[2])/3 -gt $threshold) {
                $allowedInterest = [math]::Min($allowedInterest,$interestLimit*[math]::Max([decimal]0,$operatingIncome+$op.DA))
            }
            $unusedInterest += $couponInterest-$allowedInterest
            $federalProfit = $operatingIncome-$fees-$allowedInterest
        }
        $priorGrossReceipts = [decimal[]]@($priorGrossReceipts[1],$priorGrossReceipts[2],$op.Revenue)
        if ($p -eq $oldNOLAndFederalCreditsExpire) { $federalOldLoss=0; $federalCredit/=2 }
        if ($p -eq $otherCreditsExpire) { $stateCredit/=2 }
        $fedTax = [decimal]0
        $stateTax = [decimal]0
        if ($federalProfit -lt 0) { $federalLoss -= $federalProfit*$newNOLFraction }
        else {
            $existingLossUsed = [math]::Min($federalOldLoss,$federalProfit)
            $federalOldLoss -= $existingLossUsed
            $federalProfit -= $existingLossUsed
            $federalLossUsed = [math]::Min($federalLoss,$federalProfit*$annualNOLIncomeLimit)
            $federalLoss -= $federalLossUsed
            $fedTax = ($federalProfit-$federalLossUsed)*$federalRate
            $creditUsed = [math]::Min($federalCredit,$fedTax*$taxCreditUseLimit)
            $fedTax -= $creditUsed
            $federalCredit -= $creditUsed
        }
        if ($profit -lt 0) { $stateLoss -= $profit*$newNOLFraction }
        else {
            $stateLossUsed = [math]::Min($stateLoss,$profit*$annualNOLIncomeLimit)
            $stateLoss -= $stateLossUsed
            $stateTax = ($profit-$stateLossUsed)*$otherTaxRate
            $creditUsed = [math]::Min($stateCredit,$stateTax*$taxCreditUseLimit)
            $stateTax -= $creditUsed
            $stateCredit -= $creditUsed
        }
        $income = $profit-$fedTax-$stateTax
        $bookLease = [math]::Max([decimal]0,$netLegacyLease-$leasePrepayUsePerYear)
        if ($p -eq 1 -and $step -ge 5) { $bookLease += $janBrooklinePayment }
        $newPPE = $priorPPE+$op.Capex-$op.DA
        $netInvestment = $newPPE-$priorPPE+$op.WC-$priorWC+$bookLease-$netLegacyLease+$fifthRentChange
        $distribution = $income-$netInvestment+$draw
        $pv += $distribution/(Get-Compound $discount $p)
        $loan += $draw
        $available -= $draw
        $ownerCapital += $income-$distribution
        $operatingAssets = $fixedAssets+$op.WC+$newPPE+$bookLease+$leaseAdjustment
        if ([math]::Abs($operatingAssets-$loan-$ownerCapital) -gt $epsilon) { throw "Does not balance for $id year $p." }
        if ([math]::Abs($distribution-($income+$op.DA-$op.Capex-($op.WC-$priorWC)-
            ($bookLease-$netLegacyLease+$fifthRentChange)+$draw)) -gt $epsilon) { throw 'Owner cash identity failed.' }
        $priorPPE=$newPPE; $priorWC=$op.WC; $netLegacyLease=$bookLease
        [pscustomobject]@{
            Revenue=$op.Revenue; EBIT=$operatingIncome; NetIncome=$income; Cash=$distribution; DA=$op.DA
            RecurringEBIT=$op.EBIT; Existing=$op.ExistingRevenue; Investment=$netInvestment
            ClosingAssets=$operatingAssets; ClosingDebt=$loan; ClosingEquity=$ownerCapital; LeaseAdjustment=$leaseAdjustment
        }
    }
    $last = $schedule[-1]
    $growth = $profile.Growth
    $taxRate = $federalRate+$otherTaxRate
    $termLever = $leverage
    if ($noBorrow) { $termLever = 0 }
    $recurringSales = $last.Revenue
    $finiteSales = [decimal]0
    if ($step -ge 2) { $finiteSales=$last.Existing; $recurringSales-=$finiteSales }
    $margin = $last.RecurringEBIT/$last.Revenue
    $wcRatio = $productWC[-1]
    if ($frozen) { $wcRatio = $ratios.WC }
    $depRatio = $last.DA/$last.Revenue
    $firstInvestment = ($growth/$discount)*$margin*$recurringSales*(1+$growth)*(1-$taxRate)
    $carry = $recurringSales
    $tail = $finiteSales
    $terminal = [decimal]0
    $termFactor = [decimal]1
    if ($step -eq 0) {
        $firstPretax = $margin*$recurringSales*(1+$growth)-$loan*$postRefiCoupon
        $firstNet = $firstPretax-$taxRate*[math]::Max([decimal]0,$firstPretax)
        $terminal = ($firstNet-$firstInvestment*(1-$termLever))/($discount-$growth)
    } else {
        for ($n=1; $n -le $terminalYears; $n++) {
            $carry *= 1+$growth
            $releasedWC = (1-$legacyRunoff)*$tail*$wcRatio
            $tail *= $legacyRunoff
            $termEbit = ($carry+$tail)*$margin
            $termFifthInvestment = [decimal]0
            if ($rent -and $n -le 2) {
                $termEbit -= $rent.Expense
                $termFifthInvestment = $rent.Cash[9+$n]-$rent.Expense
                $leaseAdjustment += $termFifthInvestment
            }
            $newInvestment = ($growth/$discount)*$carry*$margin*(1-$taxRate)
            if ($n -eq 1 -and [math]::Abs($newInvestment-$firstInvestment) -gt $epsilon) { throw 'P11 investment failed.' }
            $interest = $loan*$postRefiCoupon
            $deduction = $interest
            if ($step -ge 4 -and !$pivot) {
                $deduction = [math]::Min($interest,[math]::Max([decimal]0,
                    $interestLimit*($termEbit+($carry+$tail)*$depRatio)))
            }
            $termIncome = $termEbit-$interest-$federalRate*[math]::Max([decimal]0,$termEbit-$deduction)-
                $otherTaxRate*[math]::Max([decimal]0,$termEbit-$interest)
            $newBorrow = $newInvestment*$termLever
            $termFactor *= 1+$discount
            $termCash = $termIncome-$newInvestment+$newBorrow+$releasedWC-$termFifthInvestment
            $terminal += $termCash/$termFactor
            $loan += $newBorrow
        }
        if ([math]::Abs($termCash/$termFactor) -gt [decimal]0.00001) { throw 'Terminal valuation has not converged.' }
        if ($rent -and [math]::Abs($leaseAdjustment) -gt $epsilon) { throw 'Expired lease has a net operating balance.' }
    }
    $value = ($pv+$terminal/(Get-Compound $discount 10)+$excess)/$shares
    return @{ Raw=$value; Value=[math]::Max([decimal]0,$value); PV=$pv; TV=$terminal; Schedule=$schedule }
}

function Read-OutcomeTable([string]$path) {
    $headerFound = $false
    $rows = [ordered]@{}
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $path) {
        if ($line -match '^\|\s*ID\s*\|\s*Name\s*\|\s*Probability\s*\|\s*Per-share value\s*\|') { $headerFound=$true }
        if ($headerFound -and $line -match '^\|\s*([A-L])\s*\|\s*(.*?)\s*\|\s*([\d.]+)\s*\|\s*\$([\d.]+)\s*\|') {
            $rows[$Matches[1]] = @($Matches[2],[decimal]::Parse($Matches[3],$culture),[decimal]::Parse($Matches[4],$culture))
        }
        if ($headerFound -and $rows.Count -eq $outcomes.Count) { return $rows }
    }
    throw "No complete outcome table in $path."
}
function Read-ChangeLog([string]$path) {
    $changes = @{}
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $path) {
        if ($line -match '^\|\s*([RC][1-6])\s*\|\s*([A-L])\s*\|\s*([\d.]+)\s*\u2192\s*([\d.]+)\s*\|\s*\$([\d.]+)\s*\u2192\s*\$([\d.]+)\s*\|') {
            $change = for ($column=3; $column -le 6; $column++) { [decimal]::Parse($Matches[$column],$culture) }
            $changes[$Matches[1]+$Matches[2]] = $change
        }
    }
    return $changes
}
$refuteTable = Read-OutcomeTable (Join-Path $PSScriptRoot '..\04-refute.md')
$compareTable = Read-OutcomeTable (Join-Path $PSScriptRoot '..\05-compare.md')
$changeRecords = Read-ChangeLog (Join-Path $PSScriptRoot '..\04-refute.md')
$changeRecords += Read-ChangeLog (Join-Path $PSScriptRoot '..\05-compare.md')
$probabilityTotal = [decimal]0
$printedWeighted = [decimal]0
$stageWeights = [decimal[]]::new(8)
$lines = [Collections.Generic.List[string]]::new()
$settings = @(
    @(($rate-[decimal]0.01),$false,$false),@(($rate+[decimal]0.01),$false,$false),
    @($rate,$true,$false),@($rate,$false,$true)
)
$records = foreach ($id in $outcomes.Keys) {
    $p = $outcomes[$id][3]
    $name = $outcomes[$id][0]
    if (!$name -or $p -le 0 -or $p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) {
        throw "Invalid weigh step or missing outcome name for $id."
    }
    $probabilityTotal += $p
    $versions = for ($step=0; $step -le 7; $step++) { Get-RebuiltValue $id $step $rate $false $false }
    $before = $versions[6]
    $after = $versions[7]
    $reference = $expectedCompareRaw[[int][char]$id-[int][char]'A']
    if ([math]::Abs($before.Raw-$reference) -gt [decimal]0.00000055) { throw "Compare raw value mismatch for $id ($($before.Raw))." }
    foreach ($row in @($refuteTable[$id],$compareTable[$id])) {
        if ($row[0] -cne $name -or $row[1] -ne $p) { throw "Outcome metadata mismatch for $id." }
    }
    if ([math]::Round($versions[5].Value,2) -ne $refuteTable[$id][2] -or
        [math]::Round($before.Value,2) -ne $compareTable[$id][2]) { throw "Published value mismatch for $id." }
    for ($step=1; $step -le 6; $step++) {
        $key = "R$step$id"
        if ($step -eq 6) { $key = "C1$id" }
        $priorValue = $versions[$step-1].Value
        $changedValue = $versions[$step].Value
        $entry = $changeRecords[$key]
        if ([math]::Abs($changedValue-$priorValue) -gt $epsilon -and !$entry) { throw "Missing change-log item $key." }
        if ($entry -and ($entry[0] -ne $p -or $entry[1] -ne $p -or $entry[2] -ne [math]::Round($priorValue,2) -or
            $entry[3] -ne [math]::Round($changedValue,2))) { throw "Wrong change-log item $key." }
    }
    for ($step=0; $step -le 7; $step++) { $stageWeights[$step] += $p*$versions[$step].Value }
    $printed = [math]::Round($after.Value,2)
    $printedWeighted += $p*$printed
    $lines.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f
        $name,$p.ToString('0.00',$culture),$printed.ToString('0.00',$culture)))
    $sensitivity = for ($column=0; $column -lt $settings.Count; $column++) {
        $setting = $settings[$column]
        if ($id -ne 'L') {
            $previous = Get-RebuiltValue $id 6 $setting[0] $setting[1] $setting[2]
            if ([math]::Round($previous.Value,2) -ne [decimal]$expectedCompareSensitivity[$id][$column]) {
                throw "Prior sensitivity mismatch for $id column $column."
            }
        }
        (Get-RebuiltValue $id 7 $setting[0] $setting[1] $setting[2]).Value
    }
    [pscustomobject][ordered]@{
        ID=$id; Refute=[math]::Round($versions[5].Value,6); Compare=[math]::Round($before.Value,6)
        Reviewed=[math]::Round($after.Value,9); Unfloored=[math]::Round($after.Raw,9)
        Delta=[math]::Round(($after.Value-$before.Value),9)
        P1=$(if ($after.Schedule) { [math]::Round($after.Schedule[0].Cash,6) })
        P2=$(if ($after.Schedule) { [math]::Round($after.Schedule[1].Cash,6) })
        PV=[math]::Round([decimal]$after.PV,6); TV=[math]::Round([decimal]$after.TV,6)
        Low=[math]::Round($sensitivity[0],2); High=[math]::Round($sensitivity[1],2)
        NoBorrowing=[math]::Round($sensitivity[2],2); FixedRatios=[math]::Round($sensitivity[3],2)
    }
}
for ($step=0; $step -lt $expectedWeighted.Count; $step++) {
    if ([math]::Abs($stageWeights[$step]-$expectedWeighted[$step]) -gt [decimal]0.000000002) {
        throw "Weighted historical step $step did not reproduce ($($stageWeights[$step]))."
    }
}
if ([math]::Abs($probabilityTotal-1) -gt [decimal]0.000000001 -or
    [math]::Round($printedWeighted,2) -ne [math]::Round($stageWeights[-1],2)) {
    throw 'Weighted value or probability check failed.'
}
$newline = [Environment]::NewLine
$json = '[' + $newline + ($lines -join (','+$newline)) + $newline + ']'
$parsed = ConvertFrom-Json -InputObject $json
for ($index=0; $index -lt $parsed.Count; $index++) {
    $row = $parsed[$index]
    $id = $records[$index].ID
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $row.name -cne $outcomes[$id][0] -or [decimal]$row.probability -ne $outcomes[$id][3] -or
        [decimal]$row.fair_value -ne [math]::Round($records[$index].Reviewed,2)) { throw "Invalid JSON row for $id." }
}
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON array length differs from outcome table.' }
[pscustomobject]$baseline | Format-List
"Opening capital $septOperatingCapital, excess assets $excess, debt fraction $leverage, discount rate $rate"
"First rent $($reviewRent.FirstRent.ToString('yyyy-MM-dd')), fraction 30/31"
'Fifth-floor lease by year before: ' + ($compareRent.Cash -join ', ')
'Fifth-floor lease by year after:  ' + ($reviewRent.Cash -join ', ')
for ($step=0; $step -le 7; $step++) {
    $difference = [decimal]0
    if ($step -gt 0) { $difference = $stageWeights[$step]-$stageWeights[$step-1] }
    'Step {0}: weighted {1:F12}, effect {2:+0.000000000000;-0.000000000000;0.000000000000}' -f $step,$stageWeights[$step],$difference
}
"Printed weights $probabilityTotal and printed weighted value $printedWeighted"
$records | Format-Table ID,Refute,Compare,Reviewed,Unfloored,Delta,P1,P2,PV,TV -AutoSize
$records | Format-Table ID,Low,High,NoBorrowing,FixedRatios -AutoSize
$json
