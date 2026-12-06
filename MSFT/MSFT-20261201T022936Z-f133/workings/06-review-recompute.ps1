$ErrorActionPreference = 'Stop'

# Final factual inputs for R2 and C2, plus the filed revenue check. USD billions.
$fixedNoteSettlement = [datetime]'2026-11-04'
$fixedCouponDays = [decimal]360
$floatingCouponDays = [decimal]360
$previousCouponDays = [decimal]365
$anthropicShares = [decimal]12048192
$anthropicIssuePrice = [decimal]83
$annualRevenue = [decimal]'331.839'
$q1Revenue2026 = [decimal]'77.673'
$q1Revenue2027 = [decimal]'92.279'
$actualShares = [decimal]'7.426194552'
$awardDilution = [decimal]'.020'
$tolerance = [decimal]'.000000001'
$invariant = [cultureinfo]::InvariantCulture

# Read the original declarations as inputs. No valuation function is imported.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$original = Get-Content -Raw -LiteralPath $modelPath
$declarationEnd = $original.IndexOf('function Get-Total(')
if ($declarationEnd -lt 0) { throw 'Cannot locate the original driver declarations.' }
. ([scriptblock]::Create($original.Substring(0, $declarationEnd)))
$reportDirectory = Split-Path $PSScriptRoot -Parent

function Assert-EqualDecimal([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $tolerance) { throw "$Label failed ($Actual vs $Expected)." }
}

function Get-ReviewTotal([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    $total
}

function New-DiscountFactors([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    foreach ($year in 1..$Years) {
        $factor *= 1 + $Rate
        $factor
    }
}

function Read-OutcomeRows([string]$FileName) {
    $file = Join-Path $reportDirectory $FileName
    $markdown = Get-Content -Raw -Encoding UTF8 -LiteralPath $file
    foreach ($row in [regex]::Matches($markdown, '(?m)^\| ([A-E]) \| ([^|]+) \| (0\.\d+) \| \$([\d,.]+) \|\s*$')) {
        [pscustomobject]@{
            Id = $row.Groups[1].Value
            Name = $row.Groups[2].Value
            Probability = [decimal]::Parse($row.Groups[3].Value, $invariant)
            FairValue = [decimal]::Parse($row.Groups[4].Value, $invariant)
        }
    }
}

function Assert-ChangeLogRow([string]$Text, [string]$Finding, [object[]]$Before, [object[]]$After) {
    $arrow = [char]0x2192
    $ids = $After.Id -join ', '
    $probabilityChanges = for ($i = 0; $i -lt $After.Count; $i++) {
        $Before[$i].Probability.ToString('F2', $invariant) + " $arrow " + $After[$i].Probability.ToString('F2', $invariant)
    }
    $valueChanges = for ($i = 0; $i -lt $After.Count; $i++) {
        '$' + $Before[$i].FairValue.ToString('F2', $invariant) + " $arrow " + '$' + $After[$i].FairValue.ToString('F2', $invariant)
    }
    $expected = '| ' + $Finding + ' | ' + $ids + ' | ' + ($probabilityChanges -join ', ') + ' | ' + ($valueChanges -join ', ') + ' |'
    if ($Text -notmatch ('(?m)^' + [regex]::Escape($expected) + '\r?$')) { throw "Change log differs for $Finding and $ids." }
}

$example = @(New-DiscountFactors ([decimal]'.10') 2)
Assert-EqualDecimal ([decimal]121 / $example[-1]) 100 'Discount smoke test'
Assert-EqualDecimal ($annualRevenue + $q1Revenue2027 - $q1Revenue2026) $septemberTrailingRevenue 'Trailing revenue'
Assert-EqualDecimal ($actualShares + $awardDilution) $shares 'Diluted-share proxy'
$discountRate = $treasury + $erp
$investmentPurchase = $anthropicShares * $anthropicIssuePrice / [decimal]1000000000
$septemberDebt = $financialDebt + $financeLeaseCurrent + $financeLeaseLong
$septemberExcessCash = $liquid - $currentRestricted - $minCash
$septemberInvestments = $equityInvestments - $noncurrentRestricted
$septemberCapital = $bookEquity + $septemberDebt + $taxClaim + $dividendPayable - $septemberExcessCash - $septemberInvestments
$debtShare = $septemberDebt / $septemberCapital
$septemberPlant = $netPpe + $netIntangibles - $ppePayable
$septemberSupplier = $supplierReceivables + $currentRestricted + $noncurrentRestricted
$leaseAndOtherNet = $operatingLeaseAssets - $operatingLeaseLiability + $goodwill + $otherLongAssets -
    ($otherLongLiabilities - $financeLeaseLong + $deferredTax)
$septemberWc = $septemberCapital - $septemberPlant - $septemberSupplier - $leaseAndOtherNet

$guidedQuarter = [decimal[]]::new(6)
$guidedQuarter[0] = $fy26Q2[0] * (1 + $q2AzureGrowth)
$guidedQuarter[1] = $fy26Q2[1] * (1 + $q2M365Growth)
$guidedQuarter[2] = $q2Agents - $guidedQuarter[0] - $guidedQuarter[1]
$guidedQuarter[3] = $fy26Q2[3] * (1 + $q2SearchGrowth)
$guidedQuarter[5] = $fy26Q2[5] * (1 + $q2WindowsGrowth)
$guidedQuarter[4] = $q2Devices - $guidedQuarter[3] - $guidedQuarter[5]
$guidedRevenue = Get-ReviewTotal $guidedQuarter
$guidedEbit = $guidedRevenue - $q2Cogs - $q2Rd - $q2Selling - $q2Admin
$stubLeaseCash = ($q2NewFinanceLeases - $q2FinancePrincipal) * $stubTwoThirds
$stubReinvestment = ($q2Capex - $q2Da + $q2CoreWorkingCapitalInvestment + $q2SupplierInvestment) * $stubTwoThirds
$currentDebt = $septemberDebt + $newDebtBook + $stubLeaseCash
$currentPlant = $septemberPlant + ($q2Capex - $q2Da) * $stubTwoThirds
$currentSupplier = $septemberSupplier + $q2SupplierInvestment * $stubTwoThirds
$currentWorkingCapital = $septemberWc + $q2CoreWorkingCapitalInvestment * $stubTwoThirds

# Offering cover by fixed series, in USD billions. Floating series both have
# $1 billion principal, with 33 bp and 55 bp spreads, plus the modeled SOFR.
$fixedAnnual = [decimal]2 * [decimal]'.0485' + [decimal]'3.25' * [decimal]'.05' +
    [decimal]'3.25' * [decimal]'.052' + [decimal]'2.5' * [decimal]'.0535' +
    [decimal]4 * [decimal]'.0555' + [decimal]2 * [decimal]'.0615' +
    [decimal]4 * [decimal]'.0625' + [decimal]2 * [decimal]'.0635'
$floatAnnual = [decimal]'.0033' + [decimal]'.0055' + $floatingPrincipal * $illustrativeSofr
Assert-EqualDecimal ($fixedAnnual + $floatAnnual) ($newAnnualCouponBeforeSofr + $floatingPrincipal * $illustrativeSofr) 'Coupon input'
$fixedStub = [decimal](360 * ($valuationDate.Year - $fixedNoteSettlement.Year) +
    30 * ($valuationDate.Month - $fixedNoteSettlement.Month) +
    [math]::Min($valuationDate.Day, 30) - [math]::Min($fixedNoteSettlement.Day, 30))
$floatingStub = [decimal]($valuationDate - $fixedNoteSettlement).Days
$oldInterest = $stubOldQuarterInterest * $stubTwoThirds + ($fixedAnnual + $floatAnnual) * $floatingStub / $previousCouponDays
$newInterest = $stubOldQuarterInterest * $stubTwoThirds + $fixedAnnual * $fixedStub / $fixedCouponDays +
    $floatAnnual * $floatingStub / $floatingCouponDays
$changePerShare = ($oldInterest - $newInterest) * (1 - $taxRates[0]) / $shares
Write-Output "Baseline revenue=$septemberTrailingRevenue September finance debt=$septemberDebt capital=$septemberCapital r=$discountRate shares=$shares"
Write-Output "Guided quarter revenue=$guidedRevenue EBIT=$guidedEbit November debt=$currentDebt fixed days=$fixedStub floating days=$floatingStub old stub interest=$oldInterest new=$newInterest"

function Get-ReviewExcess([decimal]$PrivateFraction, [decimal]$Interest, [decimal]$Placement) {
    $cashAfterStub = $septemberExcessCash + $proceedsBeforeExpenses - $offeringExpenses +
        ($guidedEbit * $stubTwoThirds - $Interest) * (1 - $taxRates[0]) - $stubReinvestment + $stubLeaseCash - $stubBuybacks - $Placement
    $investmentsAfterPlacement = $septemberInvestments + $Placement
    $openAIValue = $privateRound * $asConvertedInterest * $PrivateFraction
    $saleTax = [math]::Max([decimal]0, $openAIValue - $equityMethodPool) * $privateDispositionTax
    $cashAfterStub + $investmentsAfterPlacement - $equityMethodPool + $openAIValue - $saleTax - $taxClaim - $dividendPayable - $remainingOpenAICommitment
}

function Invoke-ReviewForecast($Scenario, [decimal]$Rate, [switch]$NoBorrowing, [switch]$Freeze) {
    $periodFactors = @(New-DiscountFactors $Rate 10)
    $futureQuarters = @($fy26Q3, $fy26Q4, $fy27Q1, $guidedQuarter)
    $quarterWeights = [decimal[]]@(1, 1, 1, $stubTwoThirds)
    $remainingWeight = 1 - $stubTwoThirds
    $productGroups = [decimal[]]::new(6)
    foreach ($q in 0..3) {
        $quarterGrowth = @(ConvertTo-DecimalSeries $Scenario.Quarter[$q])
        foreach ($line in 0..5) {
            $productGroups[$line] += $quarterWeights[$q] * $futureQuarters[$q][$line] * (1 + $quarterGrowth[$line] / [decimal]100)
        }
    }
    $early = @(ConvertTo-DecimalSeries $Scenario.EarlyCosts)
    $laterSales = Get-ReviewTotal $productGroups
    $laterAgents = Get-ReviewTotal $productGroups[0..2]
    $firstEbit = $guidedEbit * $remainingWeight + $laterAgents * $early[0] + ($laterSales - $laterAgents) * $early[1] -
        $laterSales * ($early[2] + $early[3] + $early[4])
    foreach ($line in 0..5) { $productGroups[$line] += $guidedQuarter[$line] * $remainingWeight }

    $growthByLine = @((ConvertTo-DecimalSeries $Scenario.Azure), (ConvertTo-DecimalSeries $Scenario.M365),
        (ConvertTo-DecimalSeries $Scenario.Other), $searchGrowth, $xboxGrowth, $windowsGrowth)
    $path = @{}
    foreach ($key in 'AgentsGm','Rd','Sell','Admin','Capex','Da','Wc','Supplier','Interest') {
        $path[$key] = @(ConvertTo-DecimalSeries $Scenario[$key])
    }
    if ($Scenario.G -ge $Rate) { throw 'Terminal growth must be below the discount rate.' }
    $leverage = $debtShare
    if ($NoBorrowing) { $leverage = [decimal]0 }
    $debt = $currentDebt
    $workingCapital = $currentWorkingCapital
    $supplierCapital = $currentSupplier
    $plant = $currentPlant
    $equity = $workingCapital + $supplierCapital + $plant + $leaseAndOtherNet - $debt
    $pv = [decimal]0
    $rows = foreach ($p in 0..9) {
        if ($p -gt 0) {
            foreach ($line in 0..5) { $productGroups[$line] *= 1 + $growthByLine[$line][$p - 1] }
        }
        $sales = Get-ReviewTotal $productGroups
        if ($p -eq 0) {
            $ebit = $firstEbit
            $capexRatio = ($q2Capex * $remainingWeight + $laterSales * $early[5]) / $sales
            $daRatio = ($q2Da * $remainingWeight + $laterSales * $early[6]) / $sales
        } else {
            $agentSales = Get-ReviewTotal $productGroups[0..2]
            $ebit = $path.AgentsGm[$p - 1] * $agentSales + $deviceGrossMargins[$p - 1] * ($sales - $agentSales) -
                $sales * ($path.Rd[$p - 1] + $path.Sell[$p - 1] + $path.Admin[$p - 1])
            $daRatio = $path.Da[$p - 1]
            if ($p -lt 9) { $capexRatio = $path.Capex[$p - 1] }
        }
        $wcRatio = $path.Wc[$p]
        $supplierRatio = $path.Supplier[$p]
        $margin = $ebit / $sales
        if ($p -eq 9) {
            $capexRatio = $daRatio + $Scenario.G / $Scenario.R * $margin * (1 - $taxRates[$p]) -
                ($wcRatio + $supplierRatio) * $Scenario.G / (1 + $Scenario.G)
        }
        if ($p + 1 -eq $preFadePeriod) { $frozen = @($margin, $capexRatio, $daRatio, $wcRatio) }
        if ($Freeze -and $p + 1 -gt $preFadePeriod) {
            $margin, $capexRatio, $daRatio, $wcRatio = $frozen
            $ebit = $margin * $sales
        }

        $plantInvestment = ($capexRatio - $daRatio) * $sales
        $newSupplier = $supplierRatio * $sales
        $newWc = $wcRatio * $sales
        $reinvestment = $plantInvestment + $newSupplier - $supplierCapital + $newWc - $workingCapital
        $netIncome = ($ebit - $debt * $path.Interest[$p]) * (1 - $taxRates[$p])
        $borrowing = $leverage * $reinvestment
        $cashFlow = $netIncome - $reinvestment + $borrowing
        $pv += $cashFlow / $periodFactors[$p]
        $debt += $borrowing
        $equity += $netIncome - $cashFlow
        $plant += $plantInvestment
        $supplierCapital = $newSupplier
        $workingCapital = $newWc

        $cash = $cashRatio * $sales
        $coreAssets = $coreAssetRatio * $sales
        $coreLiabilities = $cash + $coreAssets - $workingCapital
        $lease = $leaseRatios[$p] * $sales
        $assets = $cash + $coreAssets + $supplierCapital + $plant + $lease + $operatingLeaseAssets - $operatingLeaseLiability + $goodwill + $otherLongAssets
        $liabEquity = $coreLiabilities + $lease + $otherLongLiabilities - $financeLeaseLong + $deferredTax + $debt + $equity
        Assert-EqualDecimal $assets $liabEquity "$($Scenario.Name) balance sheet P$($p + 1)"
        [pscustomobject]@{ Period = $p + 1; Date = $valuationDate.AddYears($p + 1); CashFlow = $cashFlow; Revenue = $sales; NetIncome = $netIncome
            Cash = $cash; CoreAssets = $coreAssets; CoreLiabilities = $coreLiabilities; Lease = $lease; Equity = $equity; Assets = $assets }
    }
    $nextSales = $sales * (1 + $Scenario.G)
    $terminalNopat = $margin * $nextSales * (1 - $taxRates[-1])
    $terminalInvestment = $Scenario.G * $terminalNopat / $Scenario.R
    $ratioInvestment = $nextSales * ($capexRatio - $daRatio) + ($nextSales - $sales) * ($wcRatio + $supplierRatio)
    if ($Freeze) { $terminalInvestment = $ratioInvestment }
    else { Assert-EqualDecimal $terminalInvestment $ratioInvestment "$($Scenario.Name) terminal investment" }
    $terminalCash = $terminalNopat - $debt * $path.Interest[-1] * (1 - $taxRates[-1]) - (1 - $leverage) * $terminalInvestment
    $terminalValue = $terminalCash / ($Rate - $Scenario.G)
    $terminalPv = $terminalValue / $periodFactors[-1]
    $beforeExcess = Get-ReviewExcess $Scenario.PrivateFraction $oldInterest 0
    $refuteExcess = Get-ReviewExcess $Scenario.PrivateFraction $newInterest 0
    $compareExcess = Get-ReviewExcess $Scenario.PrivateFraction $newInterest $investmentPurchase
    Assert-EqualDecimal $refuteExcess $compareExcess 'Placement at cost'
    [pscustomobject]@{
        Rows = $rows; CashPv = $pv; TerminalValue = $terminalValue; TerminalPv = $terminalPv; Excess = $compareExcess
        TerminalNopat = $terminalNopat; TerminalInvestment = $terminalInvestment; TerminalCashFlow = $terminalCash
        ModelValue = [math]::Max([decimal]0, ($pv + $terminalPv + $beforeExcess) / $shares)
        RefuteValue = [math]::Max([decimal]0, ($pv + $terminalPv + $refuteExcess) / $shares)
        CompareValue = [math]::Max([decimal]0, ($pv + $terminalPv + $compareExcess) / $shares)
    }
}

$referenceModel = @(Read-OutcomeRows '03-model.md')
$referenceRefute = @(Read-OutcomeRows '04-refute.md')
$referenceCompare = @(Read-OutcomeRows '05-compare.md')
$refuteText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $reportDirectory '04-refute.md')
$compareText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $reportDirectory '05-compare.md')
foreach ($table in $referenceModel, $referenceRefute, $referenceCompare) {
    if ($table.Count -ne 5 -or @($table.Id | Select-Object -Unique).Count -ne 5) { throw 'Expected five unique outcome IDs.' }
}
$finalRows = foreach ($i in 0..4) {
    $row = $referenceCompare[$i]
    $id = $row.Id
    foreach ($reference in $referenceModel[$i], $referenceRefute[$i]) {
        if ($id -ne $reference.Id -or $row.Name -cne $reference.Name) { throw "Outcome identity changed for $id." }
        Assert-EqualDecimal $row.Probability $reference.Probability "$id probability"
    }
    Assert-EqualDecimal $row.Probability $probabilities[$i] "$id model input probability"
    $step = [decimal]'.05'
    if ($row.Probability -lt [decimal]'.10') { $step = [decimal]'.01' }
    if ($row.Probability % $step -ne 0) { throw "$id probability step is invalid." }
    if ($id -eq 'E') {
        $assets = $distressCash + $distressCoreArRecovery * $accountsReceivable + $distressSupplierRecovery * $septemberSupplier +
            $distressInventoryRecovery * $inventory + $distressInvestmentRecovery * $septemberInvestments + $distressPpeRecovery * $netPpe + $distressSoftwareRecovery
        $claims = $totalFiledLiabilities - $financialDebt - $deferredRevenue + $financialDebtFace + $newDebtFace +
            $distressDeferredPerformanceRecovery * $deferredRevenue + $distressOtherUncommencedLeaseClaim * $notCommencedLeasePayments + $distressAdministration
        $recoveryFactor = @(New-DiscountFactors $discountRate $distressPeriod)[-1]
        $oldE = ($assets - $claims) / $recoveryFactor / $shares
        $newE = ($assets + $investmentPurchase * $distressInvestmentRecovery - $claims) / $recoveryFactor / $shares
        Write-Host "$id recovery before placement=$oldE after=$newE claims=$claims assets=$assets date=$($valuationDate.AddYears($distressPeriod).ToString('yyyy-MM-dd'))"
        Assert-EqualDecimal ([math]::Max([decimal]0, $oldE)) $referenceRefute[$i].FairValue 'E Refute value'
        $computed = [math]::Max([decimal]0, $newE)
    } else {
        $case = $scenarios[$id]
        if ($row.Name -cne $case.Name) { throw "Driver name differs for $id." }
        $actual = Invoke-ReviewForecast $case $discountRate
        $first = $actual.Rows[0]
        Assert-EqualDecimal ([decimal]::Round($actual.ModelValue, 2)) $referenceModel[$i].FairValue "$id Model value"
        Assert-EqualDecimal ([decimal]::Round($actual.RefuteValue, 2)) $referenceRefute[$i].FairValue "$id Refute value"
        Assert-EqualDecimal ($actual.RefuteValue - $actual.ModelValue) $changePerShare "$id R2 effect"
        Assert-ChangeLogRow $refuteText 'R2' @($referenceModel[$i]) @($referenceRefute[$i])
        Write-Host "$id P1 ended $($first.Date.ToString('yyyy-MM-dd')) revenue=$($first.Revenue) CF=$($first.CashFlow) P10 CF=$($actual.Rows[-1].CashFlow) P11 net investment=$($actual.TerminalInvestment) explicit PV=$($actual.CashPv) terminal PV=$($actual.TerminalPv) excess=$($actual.Excess) value=$($actual.CompareValue)"
        $sensitivity = foreach ($mode in 'Minus','Plus','NoBorrow','Freeze') {
            switch ($mode) {
                'Minus' { (Invoke-ReviewForecast $case ($discountRate - [decimal]'.01')).CompareValue }
                'Plus' { (Invoke-ReviewForecast $case ($discountRate + [decimal]'.01')).CompareValue }
                'NoBorrow' { (Invoke-ReviewForecast $case $discountRate -NoBorrowing).CompareValue }
                'Freeze' { (Invoke-ReviewForecast $case $discountRate -Freeze).CompareValue }
            }
        }
        $printedSensitivity = '\| ' + $id + ' \| ' + (($sensitivity | ForEach-Object { '\$' + [regex]::Escape($_.ToString('F2', $invariant)) }) -join ' \| ') + ' \|'
        if ($compareText -notmatch $printedSensitivity) { throw "Compare sensitivity differs for $id." }
        if ($id -eq 'C') {
            $p6 = $actual.Rows[5]; $p8 = $actual.Rows[7]
            $copies = [decimal[]]@($p6.CoreLiabilities, $p6.Lease, $p6.Assets, $p8.Equity)
            $refuteCopies = [decimal[]]@('167.62','66.02','1202.72','812.30')
            foreach ($j in 0..3) { Assert-EqualDecimal ([decimal]::Round($copies[$j], 2)) $refuteCopies[$j] 'R1 display correction' }
            Write-Host "R1 corrected cells: $($copies -join ' | ')"
        }
        $computed = $actual.CompareValue
    }
    Assert-EqualDecimal ([decimal]::Round($computed, 2)) $row.FairValue "$id Compare value"
    $row | Add-Member -NotePropertyName ExactValue -NotePropertyValue $computed -PassThru
}

Assert-EqualDecimal (Get-ReviewTotal $finalRows.Probability) 1 'Sum of final probabilities'
$compareFindingScopes = [ordered]@{ C1 = @(0,1,2); C2 = @(0,1,2,3,4); C3 = @(0,1,2,3); C4 = @(0,1,2,3) }
foreach ($finding in $compareFindingScopes.Keys) {
    $scope = $compareFindingScopes[$finding]
    Assert-ChangeLogRow $compareText $finding $referenceRefute[$scope] $referenceCompare[$scope]
}
$exactWeighted = Get-ReviewTotal @($finalRows | ForEach-Object { $_.Probability * $_.ExactValue })
$printedWeighted = Get-ReviewTotal @($finalRows | ForEach-Object { $_.Probability * $_.FairValue })
Assert-EqualDecimal ([decimal]::Round($exactWeighted, 2)) ([decimal]::Round($printedWeighted, 2)) 'Printed weighted value'
$weightedAsPrinted = [decimal]::Round($printedWeighted, 2).ToString('F2', $invariant)
$weightedTableRow = '| **Total** | **Probability-weighted fair value** | **1.00** | **$' + $weightedAsPrinted + '** |'
foreach ($text in $refuteText, $compareText) {
    if ($text -notmatch ('(?m)^' + [regex]::Escape($weightedTableRow) + '\r?$')) { throw 'Earlier published weighted total differs.' }
}
Write-Output "R2 signed probability-weighted effect=$($changePerShare * (1 - $finalRows[-1].Probability))"
Write-Output "Weighted exact=$exactWeighted printed products=$printedWeighted rounded=$([decimal]::Round($printedWeighted, 2))"

$jsonRows = foreach ($row in $finalRows) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name, $row.Probability.ToString('F2', $invariant), $row.FairValue.ToString('F2', $invariant)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $finalRows.Count) { throw 'JSON changed row count.' }
foreach ($i in 0..4) {
    $item = $decoded[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON schema differs.' }
    if ($item.name -cne $finalRows[$i].Name) { throw 'JSON name differs.' }
    Assert-EqualDecimal ([decimal]$item.probability) $finalRows[$i].Probability 'JSON probability'
    Assert-EqualDecimal ([decimal]$item.fair_value) $finalRows[$i].FairValue 'JSON per-share value'
}
Write-Output $json
