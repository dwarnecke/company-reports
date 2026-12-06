# USD millions, except share counts in millions and per-share amounts.
$ErrorActionPreference = 'Stop'
$cutoff = [datetime]'2026-11-30'
$treasuryYield = [decimal]'0.0493'
$impliedPremium = [decimal]'0.0441'
$weights = [ordered]@{ A = [decimal]'.65'; B = [decimal]'.09'; C = [decimal]'.25'; D = [decimal]'.01' }
$names = @{
    A = 'Direct Community'; B = 'Paid Data Access'; C = 'Community Erosion'; D = 'Forced Restructuring'
}

# Source statements in the FY25 10-K and September 2026 10-Q. Trade use is the
# negative sum of changes in receivables, prepaids, payables and accruals.
$reported = @'
Period,Sales,Ads,Other,EBIT,Net,SBC,DA,Capex,ARFlow,PrepaidFlow,APFlow,AccrualFlow
FY25,2202.506,2062.480,140.026,441.984,529.721,343.180,15.948,6.706,-241.356,-37.082,18.166,90.691
9M25,1476.899,1372.757,104.142,210.156,278.118,258.002,11.797,3.542,-138.754,-23.424,26.940,33.963
9M26,2363.273,2233.291,129.982,676.214,740.093,300.594,12.728,3.453,-139.278,-26.020,44.964,14.611
'@ | ConvertFrom-Csv
$balance = @{
    Cash = [decimal]'1357.583'; Securities = [decimal]'1675.849'; Receivables = [decimal]'730.083'
    Prepaid = [decimal]'93.009'; Payables = [decimal]'110.246'; Accruals = [decimal]'238.598'
    PPE = [decimal]'11.489'; Intangibles = [decimal]'10.086'; ROU = [decimal]'28.030'
    Goodwill = [decimal]'42.174'; OtherAssets = [decimal]'13.726'
    LeaseCurrent = [decimal]'8.364'; LeaseLong = [decimal]'23.045'; OtherLiabilities = [decimal]'.068'
    FundedDebt = [decimal]0; ClassA = [decimal]'146.964730'; ClassB = [decimal]'46.151604'
    Options = [decimal]'9.611808'; UnissuedRSU = [decimal]'3.564764'
}

# Q3 shareholder letter, p. 11, and Model's Q4 bridge, seasonality and tax judgments.
$salesGuide = [decimal[]]@(1000, 1030)
$ebitdaGuide = [decimal[]]@(480, 510)
$decemberWeightInQ4 = [decimal]'.35'
$decemberWeightInYear = [decimal]'.115'
$minimumCashShare = [decimal]'.05'
$q4 = @{
    SBC = [decimal]148; SBCPayroll = [decimal]8; DA = [decimal]'4.5'; InterestNet = [decimal]27
    TaxRate = [decimal]'.025'; License = [decimal]47; Direct = [decimal]2; CapexRate = [decimal]'.0025'
}
$cashTaxRate = [decimal[]]@('.21', '.04', '.24')
$taxPools = [decimal[]]@(1150, 425, 125, 35)
$domesticShare = [decimal]'.95'
$normalizedTax = [decimal]'.2495'
$depreciationRate = [decimal]'.33'
$prepaidRatio = [decimal]'.030'
$payablesRatio = [decimal]'.036'
$accrualRatio = [decimal]'.077'

# July 2025 amended credit agreement and September 10-Q liquidity disclosures.
$revolverLimit = [decimal]500
$lettersOfCredit = [decimal]'5.7'
$unusedCommitmentRate = [decimal]'.0015'
$participationRate = [decimal]'.0125'
$frontingRate = [decimal]'.00125'
$maturity = [datetime]'2030-07-01'
$feeDayBasis = [decimal]360
$formerOverseasHoldback = [decimal]'.03'
$icoGbp = [decimal]'14.4725'
$researchGbpUsd = [decimal]'1.3071'

# Read only the projection driver and recovery data assignments from the Model.
# No previous stage's cash-flow or valuation functions are executed.
$tokens = $null
$parseIssues = $null
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$parsedModel = [System.Management.Automation.Language.Parser]::ParseFile($modelPath, [ref]$tokens, [ref]$parseIssues)
if ($parseIssues.Count -gt 0) { throw 'Could not parse Model inputs.' }
$inputAssignments = $parsedModel.FindAll({
    param($ast)
    $ast -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $ast.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $ast.Left.VariablePath.UserPath -in 'profiles','distress'
}, $false)
if ($inputAssignments.Count -ne 2) { throw 'Expected exactly two sets of Model assumptions.' }
$modelInputs = @{}
foreach ($assignment in $inputAssignments) {
    $modelInputs[$assignment.Left.VariablePath.UserPath] = & ([scriptblock]::Create($assignment.Right.Extent.Text))
}

function Get-DiscountFactor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($period = 0; $period -lt $years; $period++) { $factor *= [decimal]1 + $rate }
    return $factor
}

if ([decimal]121 / (Get-DiscountFactor ([decimal]'.10') 2) -ne [decimal]100) { throw 'Known discount check failed.' }
$discountRate = $treasuryYield + $impliedPremium
$trailing = @{}
$priorQuarter = @{}
foreach ($key in $reported[0].PSObject.Properties.Name) {
    if ($key -eq 'Period') { continue }
    $priorQuarter[$key] = [decimal]$reported[0].$key - [decimal]$reported[1].$key
    $trailing[$key] = [decimal]$reported[2].$key + $priorQuarter[$key]
}
$priorWorkingInvestment = -($priorQuarter.ARFlow + $priorQuarter.PrepaidFlow + $priorQuarter.APFlow + $priorQuarter.AccrualFlow)
$trailing.WorkingInvestment = -($trailing.ARFlow + $trailing.PrepaidFlow + $trailing.APFlow + $trailing.AccrualFlow)
$q4Sales = ($salesGuide[0] + $salesGuide[1]) / [decimal]2
$q4Ebit = ($ebitdaGuide[0] + $ebitdaGuide[1]) / [decimal]2 - $q4.SBC - $q4.SBCPayroll - $q4.DA
$q4Ads = $q4Sales - $q4.License - $q4.Direct
$octNov = [decimal]1 - $decemberWeightInQ4
$q4Capex = $q4Sales * $q4.CapexRate
$openingTradeInvestment = $octNov * $priorWorkingInvestment * ($q4Sales / $priorQuarter.Sales)
$openingCashAdded = $octNov * (($q4Ebit + $q4.InterestNet) * ([decimal]1 - $q4.TaxRate) + $q4.DA - $q4Capex) - $openingTradeInvestment
$openingSales = $trailing.Sales + $octNov * ($q4Sales - $priorQuarter.Sales)
$openingOperatingCash = $openingSales * $minimumCashShare
$grossCash = $balance.Cash + $balance.Securities
$reviewExcess = $grossCash + $openingCashAdded - $openingOperatingCash
$formerExcess = $reviewExcess - $grossCash * $formerOverseasHoldback
$openingWC = $balance.Receivables + $balance.Prepaid - $balance.Payables - $balance.Accruals + $openingTradeInvestment
$openingProductive = $balance.PPE + $balance.Intangibles + $octNov * ($q4Capex - $q4.DA)
$opOtherAssets = $balance.ROU + $balance.Goodwill + $balance.OtherAssets
$opOtherLiabilities = $balance.LeaseCurrent + $balance.LeaseLong + $balance.OtherLiabilities
$sepCapital = $trailing.Sales * $minimumCashShare + $openingWC - $openingTradeInvestment +
    $balance.PPE + $balance.Intangibles + $opOtherAssets - $opOtherLiabilities
$leverageShare = $balance.FundedDebt / $sepCapital
if ($leverageShare -ne 0) { throw 'Recheck the owner cash flow for a funded starting debt balance.' }
$shareCount = $balance.ClassA + $balance.ClassB + $balance.Options + $balance.UnissuedRSU
$feeRunRate = ($revolverLimit - $lettersOfCredit) * $unusedCommitmentRate +
    $lettersOfCredit * ($participationRate + $frontingRate)

function Get-AnnualFacilityFee([datetime]$beginning, [datetime]$ending) {
    $days = [Math]::Max(0, [Math]::Min(($ending - $beginning).Days, ($maturity - $beginning).Days))
    return $feeRunRate * [decimal]$days / $feeDayBasis
}

function Get-CashTax([decimal]$earnings, [decimal]$stateUsage, [decimal[]]$carry) {
    $uSTaxable = $earnings * $domesticShare
    $nolCaps = [decimal[]]@(([decimal]'.80'), $stateUsage)
    $taxDue = ($earnings - $uSTaxable) * $cashTaxRate[2]
    foreach ($jurisdiction in 0..1) {
        $deduction = [Math]::Min($carry[$jurisdiction], $nolCaps[$jurisdiction] * $uSTaxable)
        $carry[$jurisdiction] -= $deduction
        $preCredit = ($uSTaxable - $deduction) * $cashTaxRate[$jurisdiction]
        $creditAccount = 2 + $jurisdiction
        $creditUsed = [Math]::Min($carry[$creditAccount], $preCredit / [decimal]2)
        $carry[$creditAccount] -= $creditUsed
        $taxDue += $preCredit - $creditUsed
    }
    return $taxDue
}

function Get-ReviewedScenario([string]$id, [decimal]$rate, [int]$revision, [switch]$HoldRatios) {
    $profile = $modelInputs.profiles[$id]
    $calendarSales = [System.Collections.Generic.List[decimal]]::new()
    $calendarAds = $q4Ads + [decimal]$reported[2].Ads
    for ($index = 0; $index -lt 10; $index++) {
        $volumeFactor = ([decimal]100 + $profile.Volume[$index]) / [decimal]100
        $yieldFactor = ([decimal]100 + $profile.Yield[$index]) / [decimal]100
        $calendarAds *= $volumeFactor * $yieldFactor
        $calendarSales.Add($calendarAds + $profile.License[$index] + $profile.Direct[$index])
    }
    $carry = [decimal[]]$taxPools.Clone()
    $wc = $openingWC
    $cash = $openingOperatingCash
    $productive = $openingProductive
    $equity = $wc + $cash + $productive + $opOtherAssets - $opOtherLiabilities
    $pvFlows = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $close = $cutoff.AddYears($period)
        $firstDecember = [decimal]0
        $priorDecemberSales = $q4Sales * $decemberWeightInQ4
        if ($period -eq 1) { $firstDecember = $priorDecemberSales }
        if ($period -gt 1) { $priorDecemberSales = $calendarSales[$index - 1] * $decemberWeightInYear }
        $sales = $priorDecemberSales + $calendarSales[$index] * ([decimal]1 - $decemberWeightInYear)
        $costShare = ($profile.COR[$index] + $profile.RD[$index] + $profile.SM[$index] + $profile.GA[$index]) / [decimal]100
        $ebit = ($sales - $firstDecember) * ([decimal]1 - $costShare) + ($q4Ebit / $q4Sales) * $firstDecember
        $capex = ($sales - $firstDecember) * $profile.Capex[$index] / [decimal]100 + $firstDecember * $q4.CapexRate
        $otherInvestment = $sales * $profile.Other[$index] / [decimal]100
        $da = ($productive + ($capex + $otherInvestment) / [decimal]2) * $depreciationRate
        if ($period -eq 1) {
            $decDA = $q4.DA * $decemberWeightInQ4
            $decCapex = $q4Capex * $decemberWeightInQ4
            $da = $decDA + ($productive - $decDA + ($decCapex + $capex + $otherInvestment) / [decimal]2) *
                $depreciationRate * [decimal]11 / [decimal]12
        }
        $nextWC = $sales * $profile.WC[$index] / [decimal]100
        if ($HoldRatios -and $period -gt $profile.PreFade) {
            $reference = $rows[$profile.PreFade - 1]
            $sizeRatio = $sales / $reference.Sales
            $ebit = $reference.EBIT * $sizeRatio
            $capex = $reference.Capex * $sizeRatio
            $da = $reference.DA * $sizeRatio
            $nextWC = $reference.WC * $sizeRatio
        }
        $fees = [decimal]0
        $decFee = [decimal]0
        if ($revision -ge 1) {
            $start = $cutoff.AddYears($index).AddDays(1)
            $fees = Get-AnnualFacilityFee $start $close.AddDays(1)
            if ($period -eq 1) { $decFee = Get-AnnualFacilityFee $start $start.AddMonths(1) }
        }
        $tax = [decimal]0
        $remainingEarnings = $ebit - $fees
        if ($period -eq 1) {
            $decPretax = $q4Ebit * $decemberWeightInQ4 - $decFee
            $tax = Get-CashTax $decPretax ([decimal]0) $carry
            $remainingEarnings -= $decPretax
        }
        $tax += Get-CashTax $remainingEarnings ([decimal]'.50') $carry
        $netIncome = $ebit - $fees - $tax
        $nextCash = $minimumCashShare * $sales
        $productive += $capex + $otherInvestment - $da
        $ownerCash = $netIncome + $da - $capex - $otherInvestment - ($nextWC - $wc) - ($nextCash - $cash)
        $pvFlows += $ownerCash / (Get-DiscountFactor $rate $period)
        $equity += $netIncome - $ownerCash
        $payables = $sales * $payablesRatio
        $accruals = $sales * $accrualRatio
        $prepaids = $sales * $prepaidRatio
        $receivables = $nextWC - $prepaids + $payables + $accruals
        $assets = $receivables + $prepaids + $nextCash + $productive + $opOtherAssets
        $liabilities = $payables + $accruals + $opOtherLiabilities
        if ([Math]::Abs($assets - $liabilities - $equity) -gt [decimal]'.000001') {
            throw "Operating balance sheet failed for $id period $period."
        }
        $wc = $nextWC
        $cash = $nextCash
        $rows.Add([pscustomobject]@{
            Close = $close; Sales = $sales; EBIT = $ebit; Fees = $fees; Tax = $tax; Net = $netIncome
            DA = $da; Capex = $capex; WC = $wc; OwnerCash = $ownerCash
        })
    }
    $newMoneyReturn = $profile.R
    if ($id -eq 'C' -or ($id -eq 'B' -and $revision -ge 3)) { $newMoneyReturn = $rate }
    $nopat = $rows[9].EBIT * ([decimal]1 + $profile.G) * ([decimal]1 - $normalizedTax)
    $requiredInvestment = $nopat * $profile.G / $newMoneyReturn
    $terminalOwnerCash = $nopat - $requiredInvestment
    $terminalValue = $terminalOwnerCash / ($rate - $profile.G)
    $terminalPV = $terminalValue / (Get-DiscountFactor $rate 10)
    $cashIncluded = $formerExcess
    if ($revision -ge 2) { $cashIncluded = $reviewExcess }
    $unfloored = ($pvFlows + $terminalPV + $cashIncluded) / $shareCount
    return [pscustomobject]@{
        Rows = $rows; ExplicitPV = $pvFlows; TerminalPV = $terminalPV; Terminal = $terminalValue
        P11NOPAT = $nopat; P11Investment = $requiredInvestment; P11OwnerCash = $terminalOwnerCash
        PerShare = [Math]::Max([decimal]0, $unfloored); Unfloored = $unfloored
    }
}

function Get-ReviewedRecovery([decimal]$rate) {
    $case = $modelInputs.distress
    $gross = $case.Cash + $balance.Receivables * $case.ARRemainingFraction * $case.ARRecoveryRate +
        $case.EquipmentRecovery + $case.PlatformAndIP
    $claims = $case.DrawnDebt + $case.TradeLeaseEmployee + $case.CloudAndLegal + $case.Administration
    $withoutFloor = ($gross - $claims) / (Get-DiscountFactor $rate $case.Period) / $shareCount
    return [pscustomobject]@{ Gross = $gross; Claims = $claims; Unfloored = $withoutFloor; PerShare = [Math]::Max([decimal]0, $withoutFloor) }
}

function Read-OutcomeTable([string]$path) {
    $section = (Get-Content -LiteralPath $path -Raw -Encoding UTF8) -split '(?m)^## Outcome table\s*$', 2
    if ($section.Count -ne 2) { throw "Outcome table missing in $path." }
    $rows = [ordered]@{}
    foreach ($line in ($section[1] -split '\r?\n')) {
        if ($line -match '^\| ([A-Z]) \| (.+?) \| (\d+\.\d+) \| \$(\d+(?:\.\d{2})?) \|$') {
            $rows[$Matches[1]] = @{ Name = $Matches[2]; Probability = [decimal]$Matches[3]; Value = [decimal]$Matches[4] }
        }
    }
    return $rows
}

function Read-ValueChanges([string]$path) {
    $changes = @{}
    foreach ($line in Get-Content -LiteralPath $path -Encoding UTF8) {
        if ($line -match '^\| ([RC]\d+) \| ([A-Z]) \| (\d+\.\d+) . (\d+\.\d+) \| \$(\d+\.\d+) . \$(\d+\.\d+) \|$') {
            $changes["$($Matches[1])/$($Matches[2])"] = [decimal[]]@($Matches[3], $Matches[4], $Matches[5], $Matches[6])
        }
    }
    return $changes
}

function Assert-PublishedChange([string]$finding, [string]$id, [decimal]$before, [decimal]$after, [hashtable]$changes) {
    $entry = $changes["$finding/$id"]
    if ($null -eq $entry -or $entry[0] -ne $weights[$id] -or $entry[1] -ne $weights[$id] -or
        $entry[2] -ne [decimal]::Round($before, 2) -or $entry[3] -ne [decimal]::Round($after, 2)) {
        throw "Change log mismatch for $finding/$id."
    }
}

$runFolder = Split-Path $PSScriptRoot -Parent
$refutePath = Join-Path $runFolder '04-refute.md'
$comparePath = Join-Path $runFolder '05-compare.md'
$refuteTable = Read-OutcomeTable $refutePath
$compareTable = Read-OutcomeTable $comparePath
$refuteChanges = Read-ValueChanges $refutePath
$compareChanges = Read-ValueChanges $comparePath
$weightedAtStep = [decimal[]]@(0, 0, 0, 0)
$calculated = @{}

foreach ($id in 'A','B','C') {
    $check = @(
        Get-ReviewedScenario $id $discountRate 0
        Get-ReviewedScenario $id $discountRate 1
        Get-ReviewedScenario $id $discountRate 2
        Get-ReviewedScenario $id $discountRate 3
    )
    foreach ($step in 0..3) { $weightedAtStep[$step] += $weights[$id] * $check[$step].PerShare }
    Assert-PublishedChange 'R1' $id $check[0].PerShare $check[1].PerShare $refuteChanges
    Assert-PublishedChange 'R2' $id $check[1].PerShare $check[2].PerShare $refuteChanges
    if ($id -eq 'B') { Assert-PublishedChange 'R3' $id $check[2].PerShare $check[3].PerShare $refuteChanges }
    $latest = $check[3]
    $calculated[$id] = $latest.PerShare
    $lowRate = Get-ReviewedScenario $id ($discountRate - [decimal]'.01') 3
    $highRate = Get-ReviewedScenario $id ($discountRate + [decimal]'.01') 3
    $hold = Get-ReviewedScenario $id $discountRate 3 -HoldRatios
    [pscustomobject][ordered]@{
        ID = $id; P1End = $latest.Rows[0].Close.ToString('yyyy-MM-dd'); P1Sales = $latest.Rows[0].Sales
        P1OwnerCash = $latest.Rows[0].OwnerCash; P11Investment = $latest.P11Investment; P11OwnerCash = $latest.P11OwnerCash
        ExplicitPV = $latest.ExplicitPV; Terminal = $latest.Terminal; TerminalPV = $latest.TerminalPV
        Price = $latest.PerShare; Below100bp = $lowRate.PerShare; Above100bp = $highRate.PerShare
        NoBorrow = $latest.PerShare; HeldRatios = $hold.PerShare
    } | Format-List
}
$recovery = Get-ReviewedRecovery $discountRate
$calculated.D = $recovery.PerShare
$recovery | Format-List
Assert-PublishedChange 'C1' 'A' $calculated.A $calculated.A $compareChanges
Assert-PublishedChange 'C2' 'D' $calculated.D $calculated.D $compareChanges
if ($refuteChanges.Count -ne 7 -or $compareChanges.Count -ne 2) { throw 'Unreconciled change-log rows.' }

$invariant = [cultureinfo]::InvariantCulture
$roundedValues = @{}
$printedWeighted = [decimal]0
$weightTotal = [decimal]0
$entries = foreach ($id in $weights.Keys) {
    $weight = $weights[$id]
    $increment = [decimal]'.05'
    if ($weight -lt [decimal]'.10') { $increment = [decimal]'.01' }
    if ($weight -le 0 -or $weight % $increment -ne 0) { throw "Invalid probability step for $id." }
    $roundedValues[$id] = [decimal]::Round($calculated[$id], 2)
    foreach ($table in $refuteTable, $compareTable) {
        if ($table.Count -ne 4 -or $table[$id].Name -ne $names[$id] -or
            $table[$id].Probability -ne $weight -or $table[$id].Value -ne $roundedValues[$id]) {
            throw "Outcome table mismatch for $id."
        }
    }
    $weightTotal += $weight
    $printedWeighted += $weight * $roundedValues[$id]
    '  {"name": "' + $names[$id] + '", "probability": ' + $weight.ToString('0.00', $invariant) +
        ', "fair_value": ' + $roundedValues[$id].ToString('0.00', $invariant) + '}'
}
if ([Math]::Abs($weightTotal - [decimal]1) -gt [decimal]'.000000001' -or
    [decimal]::Round($printedWeighted, 2) -ne [decimal]::Round($weightedAtStep[3], 2)) {
    throw 'Probability or printed weighted value check failed.'
}
$jsonText = "[`n" + ($entries -join ",`n") + "`n]"
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'JSON array length differs from the outcome table.' }
$index = 0
foreach ($id in $weights.Keys) {
    $data = $parsed[$index]
    if (($data.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $data.name -cne $names[$id] -or [decimal]$data.probability -ne $weights[$id] -or
        [decimal]$data.fair_value -ne $roundedValues[$id]) { throw "Invalid JSON outcome $id." }
    $index++
}

[pscustomobject][ordered]@{
    TTMRevenue = $trailing.Sales; TTMEBIT = $trailing.EBIT; TTMNet = $trailing.Net; TTMSBC = $trailing.SBC
    TTMDA = $trailing.DA; TTMCapex = $trailing.Capex; TTMTradeInvestment = $trailing.WorkingInvestment
    P1DecemberSales = $q4Sales * $decemberWeightInQ4; SeptemberCapital = $sepCapital; OctoberNovemberCash = $openingCashAdded
    OpeningMinimumCash = $openingOperatingCash; FormerExcess = $formerExcess; CorrectedExcess = $reviewExcess
    Rate = $discountRate; DilutedShares = $shareCount; FeePer360Days = $feeRunRate; ICOPenaltyUSD = $icoGbp * $researchGbpUsd
    WeightTotal = $weightTotal; RefuteR1 = $weightedAtStep[1] - $weightedAtStep[0]
    RefuteR2 = $weightedAtStep[2] - $weightedAtStep[1]; RefuteR3 = $weightedAtStep[3] - $weightedAtStep[2]
    ExactWeighted = $weightedAtStep[3]; WeightedFromPrintedRows = $printedWeighted
} | Format-List
$jsonText
