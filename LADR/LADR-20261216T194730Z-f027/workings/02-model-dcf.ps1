param([switch]$WriteFiles, [switch]$SchedulesOnly, [hashtable]$AssumptionOverride = @{})
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

[decimal]$control = 1
foreach ($period in 1..2) { $control *= [decimal]'1.10' }
if ([decimal]121 / $control -ne 100) { throw 'Decimal discount control failed.' }
$BaseRate = $Treasury + $Premium
$FinancingShare = $Filed.Debt / ($Filed.Debt + $Filed.Common)
$ForecastAssumptions = $Base.Clone()
foreach ($key in $AssumptionOverride.Keys) {
    if (!$ForecastAssumptions.ContainsKey($key)) { throw "Unknown assumption: $key" }
    $ForecastAssumptions[$key] = [decimal]$AssumptionOverride[$key]
}

function Get-Assets($state) {
    $state.Loan + $state.Warehouse + $state.Securities + $state.Property + $state.JV + $state.Cash + $state.Restricted + $state.OtherAssets
}

function Get-AttachedDebt($state) {
    $state.LoanRepo + $state.SecurityRepo + $state.PropertyDebt
}

function Get-InvestedCapital($state) {
    (Get-Assets $state) - (Get-AttachedDebt $state) - $state.OtherLiabilities - $state.Dividend - $state.NCI
}

function Get-WorkingCapital($state) {
    $state.Cash + $state.Restricted + $state.OtherAssets - $state.OtherLiabilities
}

function Get-OpeningState {
    $state = $Filed.Clone()
    $state.Loan += $Bridge.LoanGrowth
    $state.Property += $Bridge.PropertyMovement
    $state.LoanRepo += $Bridge.LoanRepoDraws
    $state.SecurityRepo += $Bridge.SecRepoDraws
    $state.OtherLiabilities += $Filed.Dividend - $Bridge.DividendPaid - $Bridge.SecuritySettlement
    $state.Dividend = [decimal]0
    $state.Common += $Bridge.RetainedEarnings
    $state.Debt = (Get-InvestedCapital $state) - $state.Common
    $state
}

function Get-RemainingFraction([datetime]$start, [datetime]$end, [datetime]$maturity) {
    $days = [decimal]($end - $start).Days
    $remainingDays = [decimal]($maturity - $start).Days
    [math]::Max([decimal]0, [math]::Min([decimal]1, $remainingDays / $days))
}

function Get-CorporateInterest([decimal]$debt, [decimal]$sofr, [decimal]$newCost, [datetime]$start, [datetime]$end) {
    # Legacy balances that remain outstanding use their contracts. The part maturing within
    # the period pays the replacement rate after maturity. All interest is on opening debt.
    [decimal]$remaining = $debt
    [decimal]$interest = 0
    foreach ($note in $OpeningNotes) {
        $balance = [math]::Min($remaining, $note.Balance * (Get-RemainingFraction $start $end $note.Maturity))
        $interest += $balance * $note.Rate
        $remaining -= $balance
    }
    $revolver = [math]::Min($remaining, $RevolverBalance * (Get-RemainingFraction $start $end $RevolverMaturity))
    $remaining -= $revolver
    $term = [math]::Min($remaining, $TermBalance * (Get-RemainingFraction $start $end $TermMaturity))
    $remaining -= $term
    $interest + $revolver * ($sofr + [decimal]'.0125') + $term * ($sofr + [decimal]'.0140') + $remaining * $newCost
}

function Get-Valuation([string]$id, $assumptions, [decimal]$rate, [bool]$noNewDebt, [bool]$freezeRatios) {
    $case = $Cases[$id]
    $open = Get-OpeningState
    $state = $open
    [decimal]$discount = 1
    [decimal]$interimPv = 0
    [decimal]$residualPv = 0
    [decimal]$costIndex = 1
    [decimal]$rentIndex = 1
    [decimal]$priorRevenue = 0
    [decimal]$priorPlannedProperty = $open.Property
    $reference = $null
    $rows = foreach ($year in 1..10) {
        $i = $year - 1
        $start = $ForecastDate.AddYears($i)
        $end = $ForecastDate.AddYears($year)
        $late = [math]::Max([decimal]0, [decimal]($year - 6) / 4)
        $phase = [math]::Min([decimal]1, [decimal]$year / 4)
        $cycle = $LossCycle[$i] + $assumptions.CycleAverage * $late
        $sofr = $Benchmark[$i] + ($assumptions.BenchmarkLong - [decimal]'.034') * $BenchmarkWeight[$i]
        $seasonal = [decimal]0
        if ($year -eq 1) { $seasonal = $Quarter4Days / $YearOneDays }
        $loanSofr = $sofr * (1 - $seasonal) + [decimal]'.0405' * $seasonal
        $endLoan = $open.Loan + ([decimal]$case.LoanEnd[$i] - $open.Loan) * $assumptions.LoanDeployment
        $funded = ([decimal]$case.Funded[$i] * (1 - $seasonal) + $Quarter4Pace.HeldFunding * $seasonal) * $assumptions.LoanDeployment
        $sold = [decimal]$case.Sold[$i] * (1 - $seasonal) + $Quarter4Pace.ConduitSold * $seasonal
        if ($id -eq 'B') { $sold *= $assumptions.ConduitProduction }
        $warehouseDays = [decimal]75 + [decimal]45 * $cycle
        $warehouse = [math]::Max([decimal]15, $sold * $warehouseDays / 365)
        $endSecurities = [decimal]$case.Securities[$i]
        $endProperty = [decimal]$case.Property[$i]

        $avgLoan = ($state.Loan + $endLoan) / 2
        $avgSecurities = ($state.Securities + $endSecurities) / 2
        $avgProperty = ($state.Property + $endProperty) / 2
        $assetScale = ($endLoan + $endSecurities + $endProperty) / ($open.Loan + $open.Securities + $open.Property)
        $creditRate = $assumptions.LoanLoss + $assumptions.StressLoss * $cycle + $case.CreditPenalty * ($cycle + [decimal]'.35')
        if ($year -eq 1) { $creditRate -= [decimal]'.0012' }
        $creditLoss = $avgLoan * $creditRate
        $loanYield = [decimal]'.90' * [math]::Max($loanSofr, [decimal]'.029') + [decimal]'.10' * [decimal]'.041' + $assumptions.LoanSpread + $LoanSpreadCycle[$i]
        $loanRevenue = $avgLoan * $loanYield * (1 - $seasonal) + $state.Loan * $Quarter4Pace.LoanYield * $seasonal + ($state.Warehouse + $warehouse) / 2 * [decimal]'.050'
        $loanFees = $funded * [decimal]'.0036' + $avgLoan * [decimal]'.0012'
        $conduitGain = $sold * ($assumptions.ConduitGain - [decimal]'.006' * $cycle)
        $securitiesYield = [decimal]'.78' * $loanSofr + [decimal]'.22' * [decimal]'.0365' + $assumptions.SecSpread
        $securitiesIncome = $avgSecurities * $securitiesYield * (1 - $seasonal) + $state.Securities * $Quarter4Pace.SecurityYield * $seasonal
        $cashIncome = $state.Cash * [math]::Max([decimal]0, $loanSofr - [decimal]'.002')

        $areaScale = [decimal]'.45' + [decimal]'.55' * $avgProperty / $open.Property
        $netLeaseOccupied = [decimal]'2.6' * $areaScale * ([decimal]'.985' - [decimal]'.025' * $cycle)
        $otherOccupied = [decimal]'2.530614' * $areaScale * ($PropertyOccupancy[$i] - [decimal]'.08' * $assumptions.CycleAverage * $late + ($assumptions.PropertyRetention - 1) * [decimal]'.5')
        $netLeaseRent = $netLeaseOccupied * [decimal]'15.95' * $rentIndex * $case.RealEstateChange
        $otherRent = $otherOccupied * [decimal]'18.00' * $rentIndex * $case.RealEstateChange
        $hotelAndRecoveries = [decimal]19 * $areaScale * $rentIndex * (1 - [decimal]'.21' * $cycle) * $case.RealEstateChange
        $rent = ($netLeaseRent + $otherRent + $hotelAndRecoveries) * (1 - $seasonal) + $Quarter4Pace.PropertyRevenue * $seasonal
        $propertyCosts = $netLeaseRent * [decimal]'.22' + $otherRent * [decimal]'.51' + $hotelAndRecoveries * [decimal]'.78' + [decimal]3 * $cycle
        $rentIndex *= 1 + [decimal]'.020' - [decimal]'.015' * $cycle

        $loanRepo = $endLoan * $case.LoanRepoShare + $warehouse * [decimal]'.54'
        $secRepo = $endSecurities * ($assumptions.SecAdvance - [decimal]'.04' * $cycle - [decimal]'.035' * $case.CreditPenalty / [decimal]'.004')
        $assetInterest = $state.LoanRepo * ($loanSofr + [decimal]'.0140' + [decimal]'.004' * $cycle)
        $assetInterest += $state.SecurityRepo * ($loanSofr + [decimal]'.0048' + [decimal]'.0035' * $cycle)
        $assetInterest += $state.PropertyDebt * ([decimal]'.060' + [decimal]'.004' * $cycle)
        $newCost = $assumptions.RefiRate + $RefiCycle[$i] + $case.RefiPenalty * $phase * (1 - [decimal]'.5' * $late)
        $unsecuredInterest = Get-CorporateInterest $state.Debt $loanSofr $newCost $start $end
        $cashOverhead = $assumptions.CashOverhead * $costIndex * (1 + $case.StaffChange * $phase)
        $sbc = $assumptions.SBC * $costIndex * (1 + $case.StaffChange * $phase)
        $costIndex *= 1 + $assumptions.CashCostGrowth
        $servicing = $funded * [decimal]'.0015' + $avgLoan * [decimal]'.00065' + $avgSecurities * [decimal]'.00040'
        $conduitCosts = $sold * ($assumptions.ConduitHedgeCost + $case.SaleStaffVariable + [decimal]'.0045' * $cycle)
        $jvIncome = [decimal]'.065' * $state.JV
        $revenue = $loanRevenue + $loanFees + $conduitGain + $securitiesIncome + $cashIncome + $rent
        $capex = $avgProperty * $assumptions.CapexRate + [decimal]2 * $cycle
        $da = $avgProperty * $assumptions.DepRate + [decimal]'.45'
        $wc = $assumptions.WorkingRate * $revenue + [decimal]11 * $cycle
        if ($freezeRatios -and $year -gt $PrefadeYear) {
            $capex = $revenue * $reference.CapexRatio
            $da = $revenue * $reference.DaRatio
            $wc = $revenue * $reference.WcRatio
        }

        # Keep cash acquisitions and dispositions fixed to the case plan when testing capex or depreciation.
        $plannedAverageProperty = ($priorPlannedProperty + $endProperty) / 2
        $plannedCycle = $LossCycle[$i] + $Base.CycleAverage * $late
        $plannedCapex = $plannedAverageProperty * $Base.CapexRate + [decimal]2 * $plannedCycle
        $plannedDa = $plannedAverageProperty * $Base.DepRate + [decimal]'.45'
        $propertyAcquisition = $endProperty - $priorPlannedProperty - $plannedCapex + $plannedDa
        $propertyAtClose = $state.Property + $capex - $da + $propertyAcquisition
        $propDebt = $propertyAtClose * ($assumptions.PropertyAdvance - [decimal]'.06' * $cycle - [decimal]'.04' * $case.CreditPenalty / [decimal]'.004')

        $proxy = $revenue - $creditLoss - $propertyCosts - $cashOverhead - $sbc - $servicing - $conduitCosts - $assetInterest - $unsecuredInterest - $da
        if ($freezeRatios -and $year -gt $PrefadeYear) { $proxy = $revenue * $reference.Margin }
        $trs = $assumptions.TRSBase * (1 + $case.StaffChange * $phase) + [decimal]'.65' * [math]::Max([decimal]0, $conduitGain - $conduitCosts) + $rent * [decimal]'.035'
        $nol = [decimal]0
        if ($year -eq 1) { $nol = [math]::Min($StartingNol, $trs * [decimal]'.8') }
        $tax = [math]::Max([decimal]0, ($trs - $nol) * $assumptions.TaxRate)
        $netIncome = $proxy + $jvIncome - $tax
        $nopat = $netIncome + $unsecuredInterest

        $next = @{
            Loan=$endLoan; Warehouse=$warehouse; Securities=$endSecurities; Property=$propertyAtClose; JV=$open.JV * (1 + [decimal]'.12' * ($assetScale - 1))
            Cash=$MinCash * $assetScale; Restricted=$open.Restricted * $assetScale; OtherAssets=$open.OtherAssets * $assetScale
            LoanRepo=$loanRepo; SecurityRepo=$secRepo; PropertyDebt=$propDebt; Dividend=[decimal]0; NCI=$open.NCI
        }
        $next.OtherLiabilities = $next.Cash + $next.Restricted + $next.OtherAssets - $wc
        $wcInvestment = $wc - (Get-WorkingCapital $state)
        $attachedMovement = (Get-AttachedDebt $next) - (Get-AttachedDebt $state)
        $otherInvestment = $next.Loan - $state.Loan + $next.Warehouse - $state.Warehouse + $next.Securities - $state.Securities + $propertyAcquisition + $next.JV - $state.JV - $attachedMovement
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $debtShare = $FinancingShare
        if ($id -eq 'C') {
            # During impaired access, released capital repays corporate creditors first.
            # Replacement assets use more internally generated common capital until recovery.
            $debtShare = [decimal]'.30' + ($FinancingShare - [decimal]'.30') * $late
            if ($netInvestment -lt 0) { $debtShare = [decimal]1 }
        }
        $netBorrowing = [math]::Max(-$state.Debt, $netInvestment * $debtShare)
        if ($noNewDebt) { $netBorrowing = [math]::Min([decimal]0, $netBorrowing) }
        $owner = $netIncome - $netInvestment + $netBorrowing
        $next.Debt = $state.Debt + $netBorrowing
        $next.Common = $state.Common + $netIncome - $owner
        $check = (Get-InvestedCapital $next) - $next.Debt - $next.Common
        if ([math]::Abs($check) -gt [decimal]'.00000001') { throw "$id P$year balance sheet fails by $check" }
        $expectedPrincipalCash = $state.Loan + $funded - $creditLoss - $endLoan
        if ($expectedPrincipalCash -lt 0) { throw "$id P$year requires more loan fundings to attain its ending loans." }

        $discount *= 1 + $rate
        $pv = $owner / $discount
        $interimPv += $pv
        $residualPv += ($netIncome - $rate * $state.Common) / $discount
        $growth = [decimal]0
        if ($priorRevenue -gt 0) { $growth = $revenue / $priorRevenue - 1 }
        $row = [pscustomobject]@{
            ID=$id; Period=$year; End=$end.ToString('yyyy-MM-dd'); SOFR=$loanSofr; Funded=$funded; SentForSale=$sold
            PrincipalCollected=$expectedPrincipalCash; LoanYield=$loanYield; LoanInterest=$loanRevenue; LoanFees=$loanFees; ConduitGain=$conduitGain
            SecuritiesInterest=$securitiesIncome; CashInterest=$cashIncome; PropertyRevenue=$rent; Revenue=$revenue; Growth=$growth
            PropertyCost=$propertyCosts; CreditLoss=$creditLoss; CashOverhead=$cashOverhead; SBC=$sbc; Servicing=$servicing; ConduitCost=$conduitCosts
            AssetInterest=$assetInterest; CorporateInterest=$unsecuredInterest; JVIncome=$jvIncome; OperatingIncome=$proxy; Margin=$proxy / $revenue
            Tax=$tax; CommonIncome=$netIncome; NOPAT=$nopat; DA=$da; Capex=$capex; WC=$wc; WcInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$owner; PV=$pv
            Loan=$next.Loan; Warehouse=$next.Warehouse; Securities=$next.Securities; Property=$next.Property; JV=$next.JV
            Cash=$next.Cash; Restricted=$next.Restricted; OtherAssets=$next.OtherAssets; Assets=(Get-Assets $next)
            LoanRepo=$next.LoanRepo; SecurityRepo=$next.SecurityRepo; PropertyDebt=$next.PropertyDebt; AttachedDebt=(Get-AttachedDebt $next)
            OtherLiabilities=$next.OtherLiabilities; CorporateDebt=$next.Debt; Common=$next.Common; NCI=$next.NCI; BalanceCheck=$check
            CapexRatio=$capex / $revenue; DaRatio=$da / $revenue; WcRatio=$wc / $revenue
        }
        if ($year -eq $PrefadeYear) { $reference = $row }
        $priorRevenue = $revenue
        $priorPlannedProperty = $endProperty
        $state = $next
        $row
    }
    $g = $assumptions.TerminalGrowth
    if ($g -ge $rate) { throw 'Growth must be lower than discount rate.' }
    $last = $rows[-1]
    $terminalNetIncome = $last.CommonIncome * (1 + $g)
    $terminalNopat = $last.NOPAT * (1 + $g)
    $terminalInvestment = $g / $rate * $terminalNopat
    $terminalBorrowing = $terminalInvestment * $FinancingShare
    if ($noNewDebt) { $terminalBorrowing = [math]::Min([decimal]0, $terminalBorrowing) }
    $terminalCash = $terminalNetIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalCash / ($rate - $g)
    $terminalPv = $terminalValue / $discount
    $raw = ($interimPv + $terminalPv + $Excess) / $Shares
    $residualEquity = $open.Common + $residualPv + ($terminalValue - $state.Common) / $discount + $Excess
    if ([math]::Abs($residualEquity / $Shares - $raw) -gt [decimal]'.00000001') {
        throw "$id residual-income reconciliation failed."
    }
    [pscustomobject]@{
        ID=$id; Rows=$rows; InterimPV=$interimPv; TerminalPV=$terminalPv; Raw=$raw; Value=[math]::Max([decimal]0, $raw)
        TerminalNetIncome=$terminalNetIncome; TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; TerminalValue=$terminalValue; R=$rate; ReinvestmentShare=$g / $rate
        InterimResidualPv=$residualPv; ResidualEquity=$residualEquity
    }
}

function Get-Recovery($anchor, $assumptions, [decimal]$rate) {
    $loan = ($anchor.Loan + $anchor.Warehouse) * $assumptions.RecoveryLoan
    $securities = $anchor.Securities * $assumptions.RecoverySecurity
    $property = $anchor.Property * $assumptions.RecoveryProperty
    $jv = $anchor.JV * $assumptions.RecoveryJV
    $other = ($anchor.Restricted + $anchor.OtherAssets) * $assumptions.RecoveryOther
    $gross = $loan + $securities + $property + $jv + $other + $anchor.Cash
    $nonrecourseLoss = [math]::Max([decimal]0, $anchor.PropertyDebt - $property)
    # Include outstanding gross instead of GAAP carrying senior claims. The residual
    # debt-issuance cost adjustment is a small estimate at the resolution date.
    $payable = (Get-AttachedDebt $anchor) + $anchor.Debt + $anchor.OtherLiabilities + [decimal]'13.324' - $nonrecourseLoss
    $equity = $gross - $payable - $assumptions.RecoveryCost
    [decimal]$discount = 1
    foreach ($p in 1..$Cases.D.RecoveryPeriod) { $discount *= 1 + $rate }
    $raw = $equity / $discount / $Shares
    [pscustomobject]@{
        ID='D'; RecoveryPeriod=$Cases.D.RecoveryPeriod; Loan=$loan; Securities=$securities; Property=$property; JV=$jv
        Other=$other; FreeCash=$anchor.Cash; Gross=$gross; Claims=$payable; Costs=$assumptions.RecoveryCost
        NetRecovery=$equity; Raw=$raw; Value=[math]::Max([decimal]0, $raw)
    }
}

function Get-OutcomeValues($assumptions, [decimal]$rate, [bool]$noNewDebt=$false, [bool]$freeze=$false) {
    $values = [ordered]@{}
    foreach ($id in @('A','B','C')) { $values[$id] = Get-Valuation $id $assumptions $rate $noNewDebt $freeze }
    # Failed deleveraging is part of D. Use the bridged exposure as the scale at the
    # funding break, before forced selling and claims, without C's successful repayments.
    $anchor = Get-OpeningState
    $values.D = Get-Recovery $anchor $assumptions $rate
    $values
}

function Get-WeightedValue($values) {
    [decimal]$weight = 0
    [decimal]$value = 0
    foreach ($id in $Cases.Keys) {
        $weight += $Cases[$id].Probability
        $value += $values[$id].Value * $Cases[$id].Probability
    }
    if ($weight -ne 1) { throw 'Probability total must be one.' }
    $value
}

$open = Get-OpeningState
if ((Get-InvestedCapital $Filed) - $Filed.Debt - $Filed.Common -ne 0) { throw 'Filed balance sheet fails.' }
$results = Get-OutcomeValues $ForecastAssumptions $BaseRate
$minus = Get-OutcomeValues $ForecastAssumptions ($BaseRate - [decimal]'.0100')
$plus = Get-OutcomeValues $ForecastAssumptions ($BaseRate + [decimal]'.0100')
$noDebt = Get-OutcomeValues $ForecastAssumptions $BaseRate $true
$frozen = Get-OutcomeValues $ForecastAssumptions $BaseRate $false $true

$summary = foreach ($id in $Cases.Keys) {
    [pscustomobject]@{
        ID=$id; Name=$Cases[$id].Name; Probability=$Cases[$id].Probability; Raw=$results[$id].Raw; Value=$results[$id].Value
        Minus100=$minus[$id].Value; Plus100=$plus[$id].Value; WithoutNewDebt=$noDebt[$id].Value; HoldPrefade=$frozen[$id].Value
        Minus100Raw=$minus[$id].Raw; Plus100Raw=$plus[$id].Raw; WithoutNewDebtRaw=$noDebt[$id].Raw; HoldPrefadeRaw=$frozen[$id].Raw
    }
}
$weighted = Get-WeightedValue $results
$summary | Format-Table -AutoSize
"Decimal check: 121 / 1.1 / 1.1 = 100. Discount rate: $BaseRate. Financing share: $FinancingShare. Weighted value: $weighted."
"Opening assets: $(Get-Assets $open). Opening corporate debt: $($open.Debt). Opening invested capital: $(Get-InvestedCapital $open)."
$historicalReturns = foreach ($record in $Historical) {
    $averageIC = ($record.StartEquity + $record.StartDebt + $record.EndEquity + $record.EndDebt) / 2
    $return = ($record.OpIncome + $record.CorporateInterest - $record.Tax) / $averageIC
    [pscustomobject]@{Year=$record.Year; AverageIC=$averageIC; Return=$return; EffectiveTax=$record.Tax / $record.Pretax; CashTaxRate=$record.CashTax / $record.Pretax}
}
$historicalReturns | Format-Table -AutoSize
$ranges = @()
if (!$SchedulesOnly) {
    $ranges = foreach ($key in $Bounds.Keys) {
        $low, $high = [decimal[]]$Bounds[$key]
        $bumped = $ForecastAssumptions.Clone()
        $bumped[$key] = $low
        $lowValue = Get-WeightedValue (Get-OutcomeValues $bumped $BaseRate)
        $bumped[$key] = $high
        $highValue = Get-WeightedValue (Get-OutcomeValues $bumped $BaseRate)
        [pscustomobject]@{Assumption=$key; Base=$ForecastAssumptions[$key]; Low=$low; High=$high; LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($highValue-$lowValue)}
    }
    $ranges = @($ranges | Sort-Object Span -Descending)
    $ranges | Format-Table -AutoSize
}

if ($WriteFiles) {
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
    if (!$SchedulesOnly) { $ranges | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranges.csv') }
    $open | ConvertTo-Json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-opening.json')
    $results | ConvertTo-Json -Depth 9 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.json')
    $historicalReturns | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-returns.csv')
}
