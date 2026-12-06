param(
    [ValidateSet('Base','Initial','Scan')][string]$Mode = 'Base',
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '02-model-ranges.ps1')

function Get-Discount([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    $onePeriodFactor = [decimal]1 / (1 + $rate)
    for ($step = 1; $step -le $period; $step++) { $factor *= $onePeriodFactor }
    return $factor
}

if ([decimal]::Round(121 * (Get-Discount 0.10 2), 8) -ne [decimal]100) { throw 'Discount factor check failed.' }
$baseRate = $treasury + $erp
$coreOpeningWC = [decimal]$opening.Trade + $opening.OtherReceivable + $opening.Prepaid - $opening.TradeLiabilities - $opening.DeferredRevenue
$settlement = [decimal]$opening.SettlementAsset - $opening.SettlementLiability
$longAssets = [decimal]$opening.PPE + $opening.Software + $opening.Intangibles
$contractAssets = [decimal]$opening.ContractAsset
$financingClaims = [decimal]$opening.FinancingSwaps + $opening.PensionDeficit + $opening.DeferredSoftwareFinance + $opening.AcquisitionEarnout
$economicDebt = [decimal]$opening.Debt + $financingClaims
$otherOperating = [decimal]$opening.Goodwill + $opening.OtherLongAssets - $opening.DeferredTax - $opening.OtherLongLiabilities + $financingClaims - $opening.StrategicEquityInvestments
$excess = [decimal]$opening.Cash - $opening.OperatingCash + $opening.EquityInvestment + $opening.StrategicEquityInvestments
$capital0 = [decimal]$opening.OperatingCash + $coreOpeningWC + $settlement + $longAssets + $contractAssets + $otherOperating
$debtShare = $economicDebt / $capital0
if ($capital0 + $excess -ne $economicDebt + [decimal]$opening.ReportedEquity) { throw 'The filed balance sheet does not reconcile.' }

function Get-Outcome([string]$id, [hashtable]$changes, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
    $o = $outcomes[$id]
    if ($id -eq 'E') {
        $multiple = [decimal]$distress.Multiple + [decimal]$changes.RecoveryMultiple
        $gross = [decimal]$distress.EBITDA * $multiple + $distress.Cash
        $residual = $gross - $distress.Claims - $distress.Costs
        $raw = $residual * (Get-Discount $rate $distress.Period) / $shares
        return [pscustomobject]@{ ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Recovery=$gross; Residual=$residual }
    }

    $g = $terminalGrowth + [decimal]$changes.Growth
    $borrowingShare = $debtShare
    if ($noBorrow) { $borrowingShare = [decimal]0 }
    $return = [math]::Max($rate, [decimal]$o.Return + [decimal]$changes.Return)
    if ($g -ge $rate) { throw 'Terminal growth must be below the discount rate.' }
    $history = [System.Collections.Generic.List[object]]::new()
    $drivers = @{}
    $recurring = @{}
    $nonrecurring = @{}
    $calendarSales = @{}
    $priorSales = @{}
    foreach ($line in $lines.Keys) {
        $priorSales[$line] = [decimal]$lines[$line].FY26
        $recurring[$line] = $priorSales[$line] * [decimal]$lines[$line].Recurring
        $nonrecurring[$line] = $priorSales[$line] - $recurring[$line]
        $drivers[$line + 'Units'] = [decimal]100
        $drivers[$line + 'Yield'] = [decimal]100
    }
    $previousRevenue = [decimal]13475
    $wc = $coreOpeningWC
    $plant = $longAssets
    $contracts = $contractAssets
    $remainingOther = $otherOperating - [decimal]$opening.SaleDebtSweep
    $debt = $economicDebt - $opening.SaleDebtSweep
    $book = [decimal]$opening.ReportedEquity - $opening.Minority
    $factor = [decimal]1
    $onePeriodFactor = [decimal]1 / (1 + $rate)
    $pv = [decimal]0
    $fiscalYearEnd = [datetime]::new($valuationDate.Year,12,31)
    $stubDays = [decimal]($fiscalYearEnd - $valuationDate).Days
    $quarterDays = [decimal]($fiscalYearEnd - [datetime]::new($valuationDate.Year,9,30)).Days
    $quarterWeight = $stubDays / $quarterDays

    for ($n = 0; $n -lt 10; $n++) {
        $period = $n + 1
        $priorYearEnd = $fiscalYearEnd.AddYears($n)
        $yearDays = [decimal]($priorYearEnd.AddYears(1) - $priorYearEnd).Days
        $nextDays = [decimal]($valuationDate.AddYears($period) - $priorYearEnd).Days
        $yearWeight = $nextDays / $yearDays
        $priorYearDays = [decimal]($priorYearEnd - $priorYearEnd.AddYears(-1)).Days
        $fade = [decimal]$fadeWeight[$n]
        $capitalFade = [decimal]$capexFade[$n]
        $revenue = [decimal]0
        $delivery = [decimal]0
        $commercial = [decimal]0
        $platform = [decimal]0
        $fyRevenue = [decimal]0
        $lineNotes = @{}
        $sbc = [decimal]0
        foreach ($line in $lines.Keys) {
            $input = $lines[$line]
            $fixedGrowth = [decimal]0.023
            if ($line -eq 'Other') {
                $sales = [decimal]$input.Runoff[$n]
                $fixedGrowth = [decimal]0.017
            } else {
                $unitKey = $line + 'Units'
                $yieldKey = $line + 'Yield'
                $unitRates = $commonDrivers[$unitKey]
                $yieldRates = $commonDrivers[$yieldKey]
                if ($o.Drivers.ContainsKey($unitKey)) { $unitRates = $o.Drivers[$unitKey] }
                if ($o.Drivers.ContainsKey($yieldKey)) { $yieldRates = $o.Drivers[$yieldKey] }
                $unitGrowth = [decimal]$unitRates[$n]
                if ($line -in 'Issuer','Legacy') { $unitGrowth += [decimal]$macroVolume[$n] + [decimal]$changes.PaymentVolume }
                if ($line -eq 'Core') { $unitGrowth += [decimal]$changes.CoreAccounts; $fixedGrowth = [decimal]$o.CoreFixedGrowth }
                if ($line -eq 'Issuer') { $fixedGrowth = [decimal]$o.IssuerFixedGrowth }
                if ($line -eq 'Capital') { $unitGrowth += [decimal]$changes.CapitalClients }
                $yieldGrowth = [decimal]$yieldRates[$n] + [decimal]$changes.Yield
                if ($line -in 'Issuer','Legacy') { $yieldGrowth += [decimal]$changes.PaymentYield }
                $drivers[$unitKey] *= 1 + $unitGrowth
                $drivers[$yieldKey] *= 1 + $yieldGrowth
                $recurring[$line] *= (1 + $unitGrowth) * (1 + $yieldGrowth)
                $nonrecurring[$line] *= 1 + [decimal]$input.NonRecurring[$n]
                $sales = $recurring[$line] + $nonrecurring[$line]
                $lineNotes[$line + 'Units'] = $drivers[$unitKey]
                $lineNotes[$line + 'Fee'] = $drivers[$yieldKey]
                $lineNotes[$line + 'Recurring'] = $recurring[$line]
                $lineNotes[$line + 'NonRecurring'] = $nonrecurring[$line]
            }
            $fyRevenue += $sales
            if ($n -eq 0) { $windowSales = ([decimal]$input.FY26 - $input.YTD26) * $quarterWeight + $sales * $yearWeight }
            else { $windowSales = $priorSales[$line] * ($stubDays / $priorYearDays) + $sales * $yearWeight }
            $calendarSales[$line] = $windowSales
            $priorSales[$line] = $sales
            $revenue += $windowSales
            $deliveryRate = [decimal]$input.Direct
            if ($line -ne 'Other') { $deliveryRate -= ([decimal]$o.ServiceSavings - [decimal]$changes.DeliveryCost) * $fade }
            $delivery += $windowSales * $deliveryRate
            $lineCommercial = $windowSales * [decimal]$input.Commercial
            $commercial += $lineCommercial
            $sbc += $windowSales * [decimal]0.0145
            $platform += [decimal]$input.Fixed / (Get-Discount $fixedGrowth $period)
        }

        $program = $revenue * ([decimal]0.016 - [decimal]0.010 * $fade + [decimal]$o.Stress[$n] + [decimal]$changes.ProgramCost)
        $cashEarnings = $revenue - $delivery - $commercial - $platform - $program
        # SBC is included in personnel and overhead above. Show the embedded expense in the schedule.
        $plantDA = $revenue * ($plantAmortRate + [decimal]$acceleratedOrganicDA[$n] + [decimal]$changes.PlantAmort)
        $contractDA = $revenue * $contractAmortRate
        $acquiredDA = [decimal]$ppa[$n] * (1 + [decimal]$changes.PPA)
        $da = $plantDA + $contractDA + $acquiredDA
        $capexRate = [decimal]$o.CapexStart + ([decimal]$o.CapexEnd - [decimal]$o.CapexStart) * $capitalFade + [decimal]$changes.Capex
        $capexRate += $financedCapexStart + ($financedCapexEnd - $financedCapexStart) * $capitalFade
        $capex = $revenue * $capexRate
        $contractSpend = $revenue * ($contractInvestmentRate + [decimal]$changes.ContractSpend)
        $targetWC = $revenue * ($wcRatio + [decimal]$changes.WorkingCapital)
        if ($n -eq 0) { $targetWC = $wc + ($targetWC - $wc) * $wcInitialAbsorption }
        $wcInvestment = $targetWC - $wc
        $ebit = $cashEarnings - $da

        if ($period -eq $preFade) {
            $freezeMargin = $ebit / $revenue
            $freezeDA = $da / $revenue
            $freezeCapex = $capex / $revenue
            $freezeWC = $targetWC / $revenue
            $freezePlantDA = $plantDA / $revenue
        }
        if ($freeze -and $period -gt $preFade) {
            $da = $revenue * $freezeDA
            $plantDA = $revenue * $freezePlantDA
            $acquiredDA = $da - $plantDA - $contractDA
            $capex = $revenue * $freezeCapex
            $targetWC = $revenue * $freezeWC
            $wcInvestment = $targetWC - $wc
            $ebit = $revenue * $freezeMargin
        }
        $costOfDebt = $initialInterest + ([decimal]$o.DebtEnd - $initialInterest) * $fade + [decimal]$changes.DebtCost
        $interest = $debt * $costOfDebt
        $taxRate = [decimal]$tax[$n] + [decimal]$changes.Tax
        $incomeTax = [math]::Max([decimal]0, ($ebit - $interest) * $taxRate)
        $net = $ebit - $interest - $incomeTax - $noncontrollingIncome
        # Build toward the long-run total capital requirement before entering the perpetuity.
        $organicNetInvestment = $capex - $da + $wcInvestment + $contractSpend
        $matureRequirement = $g / $return * $ebit * (1 - $taxRate)
        $growthInvestment = [math]::Max([decimal]0, $matureRequirement - $organicNetInvestment) * [decimal]$reinvestmentFade[$n]
        $otherInvestment = $contractSpend + $growthInvestment
        $netInvestment = $organicNetInvestment + $growthInvestment
        $borrowing = $borrowingShare * $netInvestment
        $cashFlow = $net - $netInvestment + $borrowing
        $factor *= $onePeriodFactor
        $pv += $cashFlow * $factor

        $wc = $targetWC
        $plant += $capex + $growthInvestment - $plantDA - $acquiredDA
        $contracts += $contractSpend - $contractDA
        $debt += $borrowing
        $book += $net - $cashFlow
        $invested = [decimal]$opening.OperatingCash + $wc + $settlement + $plant + $contracts + $remainingOther
        $assets = $invested + $excess
        if ([math]::Abs($assets - $debt - $book - [decimal]$opening.Minority) -gt [decimal]0.00001) { throw "Balance sheet fails in $id P$period." }
        $row = [ordered]@{
            ID=$id; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Core=$calendarSales.Core; Legacy=$calendarSales.Legacy; Issuer=$calendarSales.Issuer; Capital=$calendarSales.Capital; Other=$calendarSales.Other
            Revenue=$revenue; FiscalRevenue=$fyRevenue; Growth=($revenue/$previousRevenue-1); Delivery=$delivery; Commercial=$commercial; Platform=$platform; Programs=$program; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$incomeTax; TaxRate=$taxRate; Net=$net
            DA=$da; OrganicDA=$plantDA; ContractDA=$contractDA; PpaDA=$acquiredDA; Capex=$capex; DeltaWC=$wcInvestment; ContractSpend=$contractSpend; GrowthInvestment=$growthInvestment; OtherReinvest=$otherInvestment; NetInvest=$netInvestment
            Borrow=$borrowing; OCF=$cashFlow; PV=$cashFlow*$factor
            Cash=[decimal]$opening.OperatingCash; WC=$wc; Settlement=$settlement; PlantAndSoftware=$plant; ContractAssets=$contracts; OtherOperating=$remainingOther
            InvestedCapital=$invested; Excess=$excess; NetAssets=$assets; Debt=$debt; Equity=$book; NCI=[decimal]$opening.Minority
        }
        foreach ($item in $lineNotes.Keys) { $row.Add($item,$lineNotes[$item]) }
        $history.Add([pscustomobject]$row)
        $previousRevenue = $revenue
    }

    $last = $history[9]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalNOPAT = $terminalEBIT * (1 - $last.TaxRate)
    $terminalInterest = $debt * $costOfDebt
    $terminalIncome = ($terminalEBIT - $terminalInterest) * (1 - $last.TaxRate) - $noncontrollingIncome * (1 + $g)
    $reinvestment = $g / $return
    $terminalInvestment = $reinvestment * $terminalNOPAT
    $terminalBorrow = $borrowingShare * $terminalInvestment
    $terminalOCF = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalPV = $terminalOCF / ($rate - $g) * $factor
    $raw = ($pv + $terminalPV + $excess) / $shares
    return [pscustomobject]@{
        ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Schedule=$history; ExplicitPV=$pv; TerminalPV=$terminalPV
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest
        TerminalNet=$terminalIncome; Return=$return; ReinvestRate=$reinvestment; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF
    }
}

function Get-Portfolio([hashtable]$changes, [decimal]$rate, [bool]$noBorrow=$false, [bool]$freeze=$false) {
    $results = [ordered]@{}
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($id in $outcomes.Keys) {
        $result = Get-Outcome $id $changes $rate $noBorrow $freeze
        $results.Add($id,$result)
        $p = [decimal]$outcomes[$id].Probability
        $weighted += $result.Value * $p
        $probability += $p
    }
    if ($probability -ne 1) { throw 'Probabilities must sum to one.' }
    return [pscustomobject]@{ Fair=$weighted; ByID=$results }
}

$baselineChanges = $finalChanges.Clone()
if ($Mode -eq 'Initial' -or $Mode -eq 'Scan') { $baselineChanges = @{} }
$base = Get-Portfolio $baselineChanges $baseRate
"r=$baseRate | L=$debtShare | excess=$excess | shares=$shares | IC=$capital0 | fair=$([decimal]::Round($base.Fair,4))"
if ($Mode -eq 'Scan') {
    $ranked = foreach ($entry in $ranges) {
        $low = Get-Portfolio @{ $entry.Key = $entry.Low } $baseRate
        $high = Get-Portfolio @{ $entry.Key = $entry.High } $baseRate
        [pscustomobject]@{ Key=$entry.Key; Low=$entry.Low; High=$entry.High; ValueAtLow=[decimal]::Round($low.Fair,3); ValueAtHigh=[decimal]::Round($high.Fair,3); Spread=[decimal]::Round([math]::Abs($high.Fair-$low.Fair),3) }
    }
    $ranked = $ranked | Sort-Object Spread -Descending
    if ($WriteSchedules) { $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-assumption-scan.csv') -NoTypeInformation }
    $ranked | Format-Table -AutoSize | Out-String -Width 150
    return
}
$minus = Get-Portfolio $baselineChanges ($baseRate - [decimal]0.01)
$plus = Get-Portfolio $baselineChanges ($baseRate + [decimal]0.01)
$noDebt = Get-Portfolio $baselineChanges $baseRate $true
$held = Get-Portfolio $baselineChanges $baseRate $false $true
$summary = foreach ($id in $outcomes.Keys) {
    $b = $base.ByID[$id]
    if ($id -eq 'E') { $revenue5 = 0; $revenue10 = 0; $margin = 0 }
    else { $revenue5 = $b.Schedule[4].Revenue; $revenue10 = $b.Schedule[9].Revenue; $margin = $b.Schedule[9].Margin }
    [pscustomobject]@{ ID=$id; Probability=$outcomes[$id].Probability; Value=$b.Value; Raw=$b.Raw; P5Revenue=$revenue5; P10Revenue=$revenue10; P10Margin=$margin; Minus100=$minus.ByID[$id].Value; Plus100=$plus.ByID[$id].Value; NoBorrow=$noDebt.ByID[$id].Value; Freeze=$held.ByID[$id].Value }
}
$summary | Format-Table -AutoSize | Out-String -Width 210
"Weighted sensitivity: -100=$($minus.Fair) +100=$($plus.Fair) no borrowing=$($noDebt.Fair) frozen=$($held.Fair)"

if ($WriteSchedules) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $terminalRows = foreach ($id in 'A','B','C','D') {
        $b = $base.ByID[$id]
        $target = $outcomes[$id]
        if ([math]::Abs($b.Schedule[4].Revenue / [decimal]$target.Target5 - 1) -gt [decimal]0.25 -or [math]::Abs($b.Schedule[9].Revenue / [decimal]$target.Target10 - 1) -gt [decimal]0.25) { throw "Revenue is outside research bounds for $id." }
        $b.Schedule | Export-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation
        $b | Select-Object -Property ID,ExplicitPV,TerminalPV,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalNet,Return,ReinvestRate,TerminalInvestment,TerminalBorrow,TerminalOCF
    }
    $terminalRows | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
}
