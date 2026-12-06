param(
    [ValidateSet('Original','F1','F2','F3')][string]$Stage = 'F3',
    [switch]$WriteAudit
)
$ErrorActionPreference = 'Stop'

# The original forecast inputs are read as assumptions. The original engine and schedules are not used in this calculation.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '02-model-ranges.ps1')

# Re-entered from the FIS Q3 2026 10-Q balance sheet and notes and the FY25 10-K.
$accountsReceivableAndPrepaids = [decimal]2357 + [decimal]247 + [decimal]1294
$operatingCurrentObligations = [decimal]2361 + [decimal]939
$interestPayable = [decimal]0
$earnout = [decimal]110
$otherHedgeNet = [decimal]0
if ($Stage -ne 'Original') { $interestPayable = [decimal]93 }
if ($Stage -in 'F2','F3') { $earnout = [decimal]125 }
if ($Stage -eq 'F3') { $otherHedgeNet = [decimal]326 - [decimal]51 - [decimal]16 }
$initialWC = $accountsReceivableAndPrepaids - $operatingCurrentObligations + $interestPayable
$netSettlement = [decimal]587 - [decimal]638
$netProductive = [decimal]1103 + [decimal]5119 + [decimal]4127
$contractStock = [decimal]1306
$goodwillAndOther = [decimal]25002 + [decimal]1840 - [decimal]832 - [decimal]1965
$operatingCash = [decimal]740
$surplusInvestments = [decimal]13 + [decimal]196
$reportedDebt = [decimal]20769
$netSwapClaim = [decimal]482 - [decimal]65 - [decimal]171 + $otherHedgeNet
$debtLikePensions = [decimal]164
$debtLikeSoftware = [decimal]98
$reclassified = $netSwapClaim + $debtLikePensions + $debtLikeSoftware + $earnout
$fixedOther = $goodwillAndOther + $reclassified - [decimal]196
$investedCapital = $operatingCash + $initialWC + $netSettlement + $netProductive + $contractStock + $fixedOther
$economicDebt = $reportedDebt + $reclassified + $interestPayable
$lenderShare = $economicDebt / $investedCapital
$saleCashSweep = [decimal]90
$commonEquity = [decimal]16228
$minorityBalance = [decimal]3
$dilutedShares = ([decimal]515470244 + [decimal]1000000) / [decimal]1000000
$discount = [decimal]0.0508 + [decimal]0.0462
$growth = [decimal]0.035

# The valuation stub uses FY26 GAAP guidance midpoint and reported nine-month segment inputs.
$fiscalBase = [ordered]@{ Core=[decimal]4180; Legacy=[decimal]3055; Issuer=[decimal]2570; Capital=[decimal]3340; Other=[decimal]330 }
$reportedNine = [ordered]@{ Core=[decimal]3127; Legacy=([decimal]7405-[decimal]3127-[decimal]1920); Issuer=[decimal]1920; Capital=[decimal]2456; Other=[decimal]265 }
$revenueGuide = ([decimal]13445 + [decimal]13505) / [decimal]2
$knownNine = [decimal]10126
$auditChecks = @(
    (($fiscalBase.Values | Measure-Object -Sum).Sum -eq $revenueGuide),
    (($reportedNine.Values | Measure-Object -Sum).Sum -eq $knownNine),
    ($investedCapital + $surplusInvestments -eq $economicDebt + $commonEquity + $minorityBalance),
    ([decimal]::Round([decimal]121 * ([decimal]1/[decimal]1.1) * ([decimal]1/[decimal]1.1),8) -eq [decimal]100)
)
if ($auditChecks -contains $false) { throw 'Opening control check failed.' }

function Evaluate-Scenario {
    param([string]$ID, [decimal]$Rate, [switch]$NoDebt, [switch]$Freeze)
    $scenario = $outcomes[$ID]
    if ($ID -eq 'E') {
        $residual = [decimal]2450 * [decimal]6 + [decimal]300 - [decimal]20700 - [decimal]950
        $df = [decimal]1 / (1 + $Rate)
        $raw = $residual * $df * $df * $df / $dilutedShares
        return [pscustomobject]@{ ID=$ID; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Residual=$residual }
    }

    $borrowFraction = $lenderShare
    if ($NoDebt) { $borrowFraction = [decimal]0 }
    $newReturn = [math]::Max([decimal]$scenario.Return,$Rate)
    $debtOpening = $economicDebt - $saleCashSweep
    $longAssets = $netProductive
    $deferredCosts = $contractStock
    $currentWC = $initialWC
    $bookCommon = $commonEquity
    $periods = [System.Collections.Generic.List[object]]::new()
    $salesFY = @{}
    $recurringFY = @{}
    $oneOffFY = @{}
    $platformCost = @{}
    foreach ($line in $fiscalBase.Keys) {
        $salesFY[$line] = $fiscalBase[$line]
        $recurringFY[$line] = $salesFY[$line] * [decimal]$lines[$line].Recurring
        $oneOffFY[$line] = $salesFY[$line] - $recurringFY[$line]
        $platformCost[$line] = [decimal]$lines[$line].Fixed
    }

    $factor = [decimal]1
    $discountOne = [decimal]1 / (1 + $Rate)
    $pvCash = [decimal]0
    $previousRevenue = $revenueGuide
    for ($period = 1; $period -le 10; $period++) {
        $j = $period - 1
        $year = 2026 + $period
        $calendarDays = [decimal]([datetime]::new($year,12,31)-[datetime]::new($year-1,12,31)).Days
        $lastCalendarDays = [decimal]([datetime]::new($year-1,12,31)-[datetime]::new($year-2,12,31)).Days
        $currentYearShare = ($calendarDays - [decimal]27) / $calendarDays
        $pastYearShare = [decimal]27 / $lastCalendarDays
        $window = [ordered]@{}
        $revenue = [decimal]0
        $delivery = [decimal]0
        $selling = [decimal]0
        $fixed = [decimal]0
        $fiscalTotal = [decimal]0
        foreach ($line in $fiscalBase.Keys) {
            $priorFiscal = $salesFY[$line]
            $fixedInflation = [decimal]0.023
            if ($line -eq 'Other') {
                $salesFY[$line] = [decimal]$lines[$line].Runoff[$j]
                $fixedInflation = [decimal]0.017
            } else {
                $unitsKey = $line + 'Units'
                $feeKey = $line + 'Yield'
                $unitChange = [decimal]$commonDrivers[$unitsKey][$j]
                $feeChange = [decimal]$commonDrivers[$feeKey][$j]
                if ($scenario.Drivers.ContainsKey($unitsKey)) { $unitChange = [decimal]$scenario.Drivers[$unitsKey][$j] }
                if ($scenario.Drivers.ContainsKey($feeKey)) { $feeChange = [decimal]$scenario.Drivers[$feeKey][$j] }
                if ($line -in 'Legacy','Issuer') { $unitChange += [decimal]$macroVolume[$j]; $feeChange += [decimal]$finalChanges.PaymentYield }
                if ($line -eq 'Core') { $fixedInflation = [decimal]$scenario.CoreFixedGrowth }
                if ($line -eq 'Issuer') { $fixedInflation = [decimal]$scenario.IssuerFixedGrowth }
                $recurringFY[$line] = $recurringFY[$line] * (1+$unitChange) * (1+$feeChange)
                $oneOffFY[$line] = $oneOffFY[$line] * (1+[decimal]$lines[$line].NonRecurring[$j])
                $salesFY[$line] = $recurringFY[$line] + $oneOffFY[$line]
            }
            $window[$line] = $salesFY[$line] * $currentYearShare + $priorFiscal * $pastYearShare
            if ($period -eq 1) { $window[$line] = $salesFY[$line] * $currentYearShare + ($priorFiscal - $reportedNine[$line]) * ([decimal]27/[decimal]92) }
            $revenue += $window[$line]
            $fiscalTotal += $salesFY[$line]
            $ratio = [decimal]$lines[$line].Direct
            if ($line -ne 'Other') { $ratio += ([decimal]$finalChanges.DeliveryCost - [decimal]$scenario.ServiceSavings) * [decimal]$fadeWeight[$j] }
            $delivery += $window[$line] * $ratio
            $selling += $window[$line] * [decimal]$lines[$line].Commercial
            $platformCost[$line] *= (1 + $fixedInflation)
            $fixed += $platformCost[$line]
        }

        $programCash = $revenue * ([decimal]0.016 - [decimal]0.010 * [decimal]$fadeWeight[$j] + [decimal]$scenario.Stress[$j])
        $ordinaryDA = $revenue * ($plantAmortRate + [decimal]$acceleratedOrganicDA[$j])
        $contractDA = $revenue * $contractAmortRate
        $acquiredDA = [decimal]$ppa[$j]
        $da = $ordinaryDA + $contractDA + $acquiredDA
        $ebit = $revenue - $delivery - $selling - $fixed - $programCash - $da
        $startCapex = [decimal]$scenario.CapexStart + $financedCapexStart
        $endCapex = [decimal]$scenario.CapexEnd + $financedCapexEnd
        $capex = $revenue * ($startCapex + ($endCapex-$startCapex) * [decimal]$capexFade[$j])
        $contractCash = $revenue * $contractInvestmentRate
        $nextWC = $revenue * $wcRatio
        if ($period -eq 1) { $nextWC = $currentWC + ($nextWC-$currentWC) * $wcInitialAbsorption }

        if ($period -eq 5) { $frozen = @(($ebit/$revenue),($capex/$revenue),($da/$revenue),($nextWC/$revenue),($ordinaryDA/$revenue)) }
        if ($Freeze -and $period -gt 5) {
            $ebit = $frozen[0] * $revenue
            $capex = $frozen[1] * $revenue
            $da = $frozen[2] * $revenue
            $nextWC = $frozen[3] * $revenue
            $ordinaryDA = $frozen[4] * $revenue
            $acquiredDA = $da - $ordinaryDA - $contractDA
        }

        $fundingCost = $initialInterest + ([decimal]$scenario.DebtEnd-$initialInterest)*[decimal]$fadeWeight[$j]
        $interest = $debtOpening * $fundingCost
        $cashTaxRate = [decimal]$tax[$j]
        $taxBill = [math]::Max([decimal]0,($ebit-$interest)*$cashTaxRate)
        $commonNet = $ebit - $interest - $taxBill - $noncontrollingIncome
        $wcCash = $nextWC - $currentWC
        $organicNet = $capex + $wcCash + $contractCash - $da
        $capitalGap = $growth * $ebit * (1-$cashTaxRate) / $newReturn - $organicNet
        $replacement = [math]::Max([decimal]0,$capitalGap) * [decimal]$reinvestmentFade[$j]
        $netInvest = $organicNet + $replacement
        $borrowing = $netInvest * $borrowFraction
        $toCommon = $commonNet + $da - $capex - $wcCash - $contractCash - $replacement + $borrowing
        $factor *= $discountOne
        $periodPV = $toCommon * $factor
        $pvCash += $periodPV
        $debtClosing = $debtOpening + $borrowing
        $bookCommon += $commonNet - $toCommon
        $longAssets += $capex + $replacement - $ordinaryDA - $acquiredDA
        $deferredCosts += $contractCash - $contractDA
        $netAssets = $operatingCash + $nextWC + $netSettlement + $longAssets + $deferredCosts + $fixedOther - $saleCashSweep + $surplusInvestments
        $equationError = $netAssets - $debtClosing - $bookCommon - $minorityBalance
        if ([math]::Abs($equationError) -gt [decimal]0.000000001) { throw "Balance sheet fails for $ID P$period." }
        $periods.Add([pscustomobject]@{
            Period=$period; Core=$window.Core; Legacy=$window.Legacy; Issuer=$window.Issuer; Capital=$window.Capital; Other=$window.Other
            Revenue=$revenue; FiscalRevenue=$fiscalTotal; Growth=$revenue/$previousRevenue-1
            Delivery=$delivery; Selling=$selling; Fixed=$fixed; Program=$programCash; EBIT=$ebit; Margin=$ebit/$revenue; SBC=$revenue*[decimal]0.0145
            Interest=$interest; Tax=$taxBill; Net=$commonNet; DA=$da; Capex=$capex; WC=$nextWC; DeltaWC=$wcCash
            OtherInvestment=$replacement+$contractCash; NetInvestment=$netInvest; Borrow=$borrowing; OwnerCash=$toCommon; PV=$periodPV
            Assets=$netAssets; Debt=$debtClosing; CommonEquity=$bookCommon; Minority=$minorityBalance; BalanceResidual=$equationError
        })
        $currentWC = $nextWC
        $previousRevenue = $revenue
        $debtOpening = $debtClosing
    }
    $last = $periods[9]
    $p11Revenue = $last.Revenue * (1+$growth)
    $p11EBIT = $p11Revenue * $last.Margin
    $p11NOPAT = $p11EBIT * (1-$cashTaxRate)
    $p11Interest = $last.Debt * $fundingCost
    $p11Common = ($p11EBIT-$p11Interest) * (1-$cashTaxRate) - $noncontrollingIncome*(1+$growth)
    $p11Invest = $p11NOPAT * ($growth/$newReturn)
    $p11Borrow = $p11Invest * $borrowFraction
    $p11Owner = $p11Common - $p11Invest + $p11Borrow
    $pvTV = $p11Owner * $factor / ($Rate-$growth)
    $raw = ($pvCash + $pvTV + $surplusInvestments) / $dilutedShares
    [pscustomobject]@{
        ID=$ID; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Schedule=$periods; PVExplicit=$pvCash; PVTerminal=$pvTV
        TerminalRevenue=$p11Revenue; TerminalEBIT=$p11EBIT; TerminalNOPAT=$p11NOPAT; TerminalInterest=$p11Interest; TerminalNI=$p11Common
        R=$newReturn; ReinvestmentRate=$growth/$newReturn; TerminalNetInvestment=$p11Invest; TerminalBorrowing=$p11Borrow; TerminalOwner=$p11Owner
    }
}

$modeled = [ordered]@{ A=[decimal]74.30; B=[decimal]92.96; C=[decimal]47.51; D=[decimal]51.96; E=[decimal]0 }
$weightSum = [decimal]0
$rawSum = [decimal]0
$printedSum = [decimal]0
$diagnostics = @()
$terminal = @()
$results = foreach ($id in $outcomes.Keys) {
    $base = Evaluate-Scenario $id $discount
    $minus = Evaluate-Scenario $id ($discount-[decimal]0.01)
    $plus = Evaluate-Scenario $id ($discount+[decimal]0.01)
    $noNew = Evaluate-Scenario $id $discount -NoDebt
    $freeze = Evaluate-Scenario $id $discount -Freeze
    $p = [decimal]$outcomes[$id].Probability
    $weightSum += $p
    $rawSum += $p * $base.Value
    $printedSum += $p * [decimal]::Round($base.Value,2)
    if ($id -ne 'E') {
        $diagnostics += foreach ($period in 1,2,5,10) { $base.Schedule[$period-1] | Select-Object @{Name='ID';Expression={$id}},Period,Revenue,FiscalRevenue,Net,EBIT,Margin,NetInvestment,Assets,Debt,CommonEquity }
        $terminal += $base | Select-Object ID,PVExplicit,PVTerminal,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalNI,R,ReinvestmentRate,TerminalNetInvestment,TerminalBorrowing,TerminalOwner
        if ($WriteAudit -and $Stage -eq 'F3') { $base.Schedule | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-check.csv") -NoTypeInformation }
    }
    [pscustomobject]@{ ID=$id; Name=$outcomes[$id].Name; Probability=$p; Prior=$modeled[$id]; Recomputed=$base.Value; Unfloored=$base.Raw; Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$noNew.Value; Freeze=$freeze.Value }
}
if ([math]::Abs($weightSum-1) -gt [decimal]0.000000001) { throw 'Probability sum fails.' }
"Stage=$Stage | r=$discount | L=$lenderShare | economic debt=$economicDebt | invested capital=$investedCapital | probabilities=$weightSum | weighted unrounded=$rawSum | weighted from printed values=$printedSum"
$results | Format-Table -AutoSize | Out-String -Width 350
if ($WriteAudit) {
    $results | Export-Csv (Join-Path $PSScriptRoot "03-refute-$Stage-values.csv") -NoTypeInformation
    if ($Stage -eq 'F3') {
        $terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal-check.csv') -NoTypeInformation
        $diagnostics | Export-Csv (Join-Path $PSScriptRoot '03-refute-diagnostics.csv') -NoTypeInformation
    }
}
