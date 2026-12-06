$ErrorActionPreference = 'Stop'

# Reuse only the recorded Model inputs above its first function. No prior
# valuation, projection, balance, tax, or discounting function is executed.
$modelPath = Join-Path $PSScriptRoot '03-model-owner-dcf.ps1'
$modelText = Get-Content -LiteralPath $modelPath -Raw
$inputEnd = $modelText.IndexOf('function Get-Midpoint', [StringComparison]::Ordinal)
if ($inputEnd -lt 0) { throw 'Cannot locate the end of the Model inputs.' }
. ([scriptblock]::Create($modelText.Substring(0, $inputEnd)))

# StandardAero Q3 2026 10-Q, Note 16. November mark is the Refute judgment.
$exactEarnout = [decimal]5.250
$reportedSeptemberCap = [decimal]1.727
$capShareAtValuation = [decimal]1 / 3
$publishedEffects = [ordered]@{
    R1 = [decimal]-0.000798191; R2 = [decimal]0.000001761
    R3 = [decimal]0.000574200; R4 = [decimal]-0.234724324
}
# FY2025 10-K and Q3 2026 10-Q consolidated statements.
$trailingInputs = @'
Item,FY2025,NineMonths2026,NineMonths2025
Revenue,6062.513,4783.999,4462.493
EBIT,551.069,472.645,401.835
NetIncome,277.417,270.007,198.776
DA,193.664,147.193,145.329
SBC,13.237,15.743,10.017
CFO,316.705,81.671,-6.304
Capex,82.408,67.343,66.733
CashIntangibles,30.403,180.595,30.000
CashAcquisitions,-1.285,33.142,-1.285
CashReceivables,-73.722,-257.237,-122.580
CashContractAssets,-156.503,-263.884,-210.300
CashInventory,19.327,75.159,-109.713
CashPrepaids,-15.816,4.756,-21.150
CashPayablesAndAccruals,41.385,140.367,92.353
CashContractLiabilities,11.296,-35.836,28.633
CashRelatedParties,-0.907,-0.438,-0.475
'@ | ConvertFrom-Csv

$culture = [Globalization.CultureInfo]::InvariantCulture
$expectedNames = [ordered]@{
    A = 'Authorized Incumbent'; B = 'Repair Integration'
    C = 'Bargaining Power Erodes'; D = 'Credit Restructuring'
}
$expectedSensitivities = @{
    A = @([decimal]29.99, [decimal]22.66, [decimal]22.60, [decimal]25.81)
    B = @([decimal]40.83, [decimal]29.21, [decimal]30.36, [decimal]32.95)
    C = @([decimal]13.80, [decimal]10.89, [decimal]10.95, [decimal]11.31)
}

function Get-DiscountMultipliers([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    $factor
    for ($year = 1; $year -le $Years; $year++) {
        $factor *= 1 + $Rate
        $factor
    }
}
function Get-Trailing([decimal]$Annual, [decimal]$CurrentNine, [decimal]$PriorNine) {
    $Annual + ($CurrentNine - $PriorNine)
}
if ((Get-Trailing 100 80 60) -ne 120 -or (Get-DiscountMultipliers 0.10 2)[2] -ne [decimal]1.21) {
    throw 'Known trailing and discount tests failed.'
}

$trailing = [ordered]@{}
$trailingWC = [decimal]0
foreach ($item in $trailingInputs) {
    $amount = Get-Trailing $item.FY2025 $item.NineMonths2026 $item.NineMonths2025
    if ($item.Item -like 'Cash*' -and $item.Item -notin 'CashIntangibles','CashAcquisitions') {
        $trailingWC -= $amount
    } else {
        $trailing.Add($item.Item, $amount)
    }
}
$trailing.Add('WorkingCapitalInvestment', $trailingWC)
[pscustomobject]$trailing | Format-List | Out-String -Width 150

$oneMonthOfQuarter = [decimal]1 / 3
$elevenMonths = [decimal]11 / 12
$fyEngine = ($guidance.EngineLow + $guidance.EngineHigh) / 2
$fyComponent = ($guidance.ComponentLow + $guidance.ComponentHigh) / 2
$q4Engine = $fyEngine - $yearToDate.EngineRevenue
$q4Component = $fyComponent - $yearToDate.ComponentRevenue
$q4Da = $quarter.Depreciation + $quarter.LicenseAmort + $quarter.LegacyAmort
$q4Ebit = ($guidance.EBITDA_Low + $guidance.EBITDA_High) / 2 -
    $yearToDate.AdjustedEBITDA - ($q4Da + $quarter.SBC + $quarter.RecurringAdjustments)
$q4Income = ($q4Ebit - $quarter.Interest) * (1 - $normalTaxRate)
$q4Cfo = ($guidance.CashFlowLow + $guidance.CashFlowHigh) / 2 -
    $yearToDate.CFO + $yearToDate.Capex - $yearToDate.DisposalProceeds + $quarter.Capex
$twoMonths = 1 - $oneMonthOfQuarter
$stubCfo = $q4Cfo * $november.QuarterCfoThroughNovember
$stubFreeCash = $stubCfo - $quarter.Capex * $twoMonths
$minimumCash = $cashMinimumRatio * ($fyEngine + $fyComponent) + $trappedCashReserve
$cash = $september.Cash + $stubFreeCash + $november.IncrementalTerm -
    ($november.ASR + $november.RevolverRepayment + $november.OpenMarketBuybacks + $november.FinancingFees)
$excess = $cash - $minimumCash
$loanOpening = $september.GrossDebt + $november.IncrementalTerm - $november.RevolverRepayment
$openingPpe = $september.PPE + ($quarter.Capex - $quarter.Depreciation) * $twoMonths
$openingIntangibles = $september.Intangibles - ($quarter.LicenseAmort + $quarter.LegacyAmort) * $twoMonths
$noncashWorkingAssets = $september.AccountsReceivable + $september.ContractAssets +
    $september.Inventory + $september.Prepaids
$workingClaims = $september.Payables + $september.Accruals + $september.EmployeeAccruals +
    $september.CustomerAdvances
$annualOtherCapital = $september.LeaseROU + $september.TaxReceivable + $september.DTA +
    $september.OtherAssets + $september.Goodwill - ($september.OperatingLeaseLiability +
    $september.IncomeTaxesPayable + $september.DTL + $september.OtherNoncurrentLiabilities)
$openingEquity = $september.BookEquity - ($september.GrossDebt - $september.CarryingDebt) +
    ($q4Income + $quarter.SBC) * $twoMonths - $november.ASR - $november.OpenMarketBuybacks -
    $november.FinancingFees - $excess
$operatingOpeningWorkingCapital = $noncashWorkingAssets - $workingClaims + $minimumCash +
    ($q4Income + $q4Da + $quarter.SBC) * $twoMonths - $stubCfo

function Get-ReviewPlan($Scenario) {
    $engine = $fyEngine
    $component = $fyComponent
    foreach ($row in $Scenario.Inputs) {
        $period = [int]$row.Period
        $engine = $engine * (1 + [decimal]$row.EngVol / 100) * (1 + [decimal]$row.EngPrice / 100)
        $component = $component * (1 + [decimal]$row.CompVol / 100) * (1 + [decimal]$row.CompPrice / 100)
        $sales = $engine + $component
        $capex = $sales * [decimal]$row.Capex / 100
        $dep = $sales * [decimal]$row.PPEDep / 100
        $amort = $sales * ([decimal]$row.LicenseAmort + [decimal]$row.LegacyAmort) / 100
        $ebit = ($engine * [decimal]$row.EngGross + $component * [decimal]$row.CompGross -
            $sales * ([decimal]$row.SGA + [decimal]$row.LegacyAmort)) / 100
        $other = $sales * [decimal]$row.OtherRate / 100
        if ($period -eq 1) {
            $engine = $elevenMonths * $engine + $oneMonthOfQuarter * $q4Engine
            $component = $elevenMonths * $component + $oneMonthOfQuarter * $q4Component
            $ebit = $elevenMonths * $ebit + $oneMonthOfQuarter * $q4Ebit
            $capex = $elevenMonths * $capex + $oneMonthOfQuarter * $quarter.Capex
            $dep = $elevenMonths * $dep + $oneMonthOfQuarter * $quarter.Depreciation
            $amort = $elevenMonths * $amort + $oneMonthOfQuarter * ($quarter.LicenseAmort + $quarter.LegacyAmort)
            $other *= $elevenMonths
        }
        [pscustomobject]@{
            Year = $period; Revenue = $engine + $component
            EBIT = $ebit; Capex = $capex; Dep = $dep; Amort = $amort; Other = $other
            WcRatio = [decimal]$row.WC / 100 + $cashMinimumRatio
        }
    }
}

function Get-TaxAmounts([decimal]$Ebit, [decimal]$Da, [decimal]$Interest, [decimal]$UnusedShield, [bool]$Correct) {
    $limit = ($Ebit + $Da) * $atiFraction * $interestDeductionLimit
    $domesticInterest = $domesticInterestFraction * $Interest
    $excessInterest = [math]::Max([decimal]0, $domesticInterest - $limit)
    $carryAllowable = [math]::Min($annualCarryDeductionCap, [math]::Max([decimal]0, $limit - $domesticInterest))
    $carryUsed = [math]::Min($UnusedShield, $carryAllowable * $federalTaxRate)
    $expense = [math]::Max([decimal]0, $normalTaxRate * ($Ebit - $Interest) - $carryUsed)
    if ($Correct) { $expense += $excessInterest * $federalTaxRate }
    [pscustomobject]@{ Tax = $expense; TaxShieldUsed = $carryUsed; ExcludedInterest = $excessInterest }
}

function Measure-ReviewCase($Scenario, $Plan, [decimal]$Earnout, [decimal]$Cap,
    [bool]$TaxCorrection, [bool]$NoPremium, [decimal]$Rate, [bool]$NoNewBorrowing, [bool]$HoldRatios) {
    $financingClaim = $Earnout + $Cap * $capShareAtValuation
    $investedCapital = $september.BookEquity + $september.CarryingDebt + $Earnout + $Cap -
        ($september.Cash - $minimumCash)
    $leverage = ($september.GrossDebt + $Earnout + $Cap) / $investedCapital
    $wc = $operatingOpeningWorkingCapital + $financingClaim
    $debt = $loanOpening
    $ppe = $openingPpe
    $intangibles = $openingIntangibles
    $equity = $openingEquity
    $oldTaxShield = $carryTaxPool
    $ref = $Plan[$fadeYear - 1]
    $last = $Plan[-1]
    $g = $Scenario.Growth
    $terminalReturn = $Rate
    $fadeReturn = $discountRate
    if (-not $NoPremium -and $Scenario.MoatReturn -gt 0) {
        $terminalReturn = $Scenario.MoatReturn
        $fadeReturn = $terminalReturn
    }
    $p10TargetInvestment = $last.EBIT * (1 - $normalTaxRate) * $g / $fadeReturn
    $p10MaintenanceIntangible = $last.Dep + $last.Amort - $last.Capex
    $p10ContinuingWorkingCapital = $last.Revenue * $last.WcRatio * $g / (1 + $g)
    $targetOtherRatio = ($p10TargetInvestment + $p10MaintenanceIntangible -
        $p10ContinuingWorkingCapital) / $last.Revenue
    $otherRefRatio = $ref.Other / $ref.Revenue
    $discount = Get-DiscountMultipliers $Rate ($Plan.Count)
    $openingCapital = $ppe + $intangibles + $wc + $annualOtherCapital
    if ([math]::Abs($openingCapital - ($equity + $debt + $financingClaim)) -gt [decimal]0.00001) {
        throw 'Opening balance does not tie.'
    }
    $pvAnnual = [decimal]0
    $largestImbalance = [decimal]0
    $schedule = foreach ($row in $Plan) {
        $p = $row.Year
        $ebit = $row.EBIT
        $capex = $row.Capex
        $dep = $row.Dep
        $amort = $row.Amort
        $other = $row.Other
        $wcRatio = $row.WcRatio
        if ($p -gt $fadeYear) {
            $fade = [decimal]($p - $fadeYear) / ($Plan.Count - $fadeYear)
            $other = $row.Revenue * ((1 - $fade) * $otherRefRatio + $fade * $targetOtherRatio)
            if ($HoldRatios) {
                $scale = $row.Revenue / $ref.Revenue
                $ebit = $ref.EBIT * $scale
                $capex = $ref.Capex * $scale
                $dep = $ref.Dep * $scale
                $amort = $ref.Amort * $scale
                $wcRatio = $ref.WcRatio
            }
        }
        $da = $dep + $amort
        $currentWc = $row.Revenue * $wcRatio + $trappedCashReserve
        $changeWc = $currentWc - $wc
        $netInvestment = $capex - $da + $other + $changeWc
        $interest = $debt * $Scenario.RefinanceCoupon
        if ($p -le $refinanceYear) {
            $interest = $debt * $startingLoanCoupon + $unusedRevolverFeePreRefinance
        }
        $tax = Get-TaxAmounts $ebit $da $interest $oldTaxShield $TaxCorrection
        $oldTaxShield -= $tax.TaxShieldUsed
        $income = $ebit - $interest - $tax.Tax
        $borrowing = $netInvestment * $leverage
        if ($NoNewBorrowing) { $borrowing = [math]::Min([decimal]0, $borrowing) }
        $flow = $income - $netInvestment + $borrowing
        if ($p -eq 1) { $flow -= $financingClaim }
        $pvAnnual += $flow / $discount[$p]
        $debt += $borrowing
        $equity += $income - $flow
        $ppe += $capex - $dep
        $intangibles += $other - $amort
        $wc = $currentWc
        $difference = $wc + $ppe + $intangibles + $annualOtherCapital - $debt - $equity
        $largestImbalance = [math]::Max($largestImbalance, [math]::Abs($difference))
        [pscustomobject]@{
            P = $p; End = $valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue = $row.Revenue; EBIT = $ebit; DA = $da; Interest = $interest; Tax = $tax.Tax
            Income = $income; DisallowedInterest = $tax.ExcludedInterest; OwnerCashFlow = $flow
            NetInvestment = $netInvestment; ClosingDebt = $debt; OtherReinvestment = $other
        }
    }
    if ($largestImbalance -gt [decimal]0.00001) { throw 'Annual balance does not tie.' }
    $terminalEbit = $schedule[-1].EBIT * (1 + $g)
    $terminalInterest = $debt * $Scenario.RefinanceCoupon
    $terminalTax = Get-TaxAmounts $terminalEbit ($schedule[-1].DA * (1 + $g)) $terminalInterest 0 $TaxCorrection
    $terminalNopat = $terminalEbit * (1 - $normalTaxRate)
    $terminalInvestment = $g / $terminalReturn * $terminalNopat
    $terminalDebtFlow = $terminalInvestment * $leverage
    if ($NoNewBorrowing) { $terminalDebtFlow = [decimal]0 }
    $terminalFlow = $terminalEbit - $terminalInterest - $terminalTax.Tax -
        $terminalInvestment + $terminalDebtFlow
    $terminalValue = $terminalFlow / ($Rate - $g)
    $terminalPv = $terminalValue / $discount[-1]
    $raw = ($pvAnnual + $terminalPv + $excess) / $shares
    [pscustomobject]@{
        Value = [math]::Max([decimal]0, $raw); Unfloored = $raw; L = $leverage
        PvAnnual = $pvAnnual; TerminalValue = $terminalValue; TerminalPv = $terminalPv
        TerminalNopat = $terminalNopat; TerminalInvestment = $terminalInvestment; TerminalFlow = $terminalFlow
        EquityPv = $pvAnnual + $terminalPv + $excess; MaxBalanceDifference = $largestImbalance
        EndOfForecastDiscount = $discount[-1]; TerminalReturn = $terminalReturn; Schedule = $schedule
    }
}

$assetsInD = $cash + $september.AccountsReceivable * $recoveryHaircuts.Receivables +
    $september.ContractAssets * $recoveryHaircuts.ContractAssets + $september.Inventory * $recoveryHaircuts.Inventory +
    $openingPpe * $recoveryHaircuts.PPE + $openingIntangibles * $recoveryHaircuts.Intangibles
$claimsInD = $loanOpening + $workingClaims + $september.IncomeTaxesPayable +
    $september.OtherNoncurrentLiabilities + $recoveryCosts
$rawD = ($assetsInD - $claimsInD) / (Get-DiscountMultipliers $discountRate $recoveryPeriod)[-1] / $shares
$valueD = [math]::Max([decimal]0, $rawD)
[pscustomobject]@{
    DiscountRate = $discountRate; NovemberCash = $cash; Excess = $excess; NovemberDebt = $loanOpening
    CashThroughNovember = $stubFreeCash; Q4Engine = $q4Engine; Q4Component = $q4Component; Q4EBIT = $q4Ebit
    DRecoveryAssets = $assetsInD; DRecoveryClaims = $claimsInD; DUnfloored = $rawD; D = $valueD
} | Format-List | Out-String -Width 150

$steps = @(
    @{ Id = 'Original'; FixTax = $false; Earnout = $september.Earnout; Cap = [decimal]0; RemovePremium = $false },
    @{ Id = 'R1'; FixTax = $true; Earnout = $september.Earnout; Cap = [decimal]0; RemovePremium = $false },
    @{ Id = 'R2'; FixTax = $true; Earnout = $exactEarnout; Cap = [decimal]0; RemovePremium = $false },
    @{ Id = 'R3'; FixTax = $true; Earnout = $exactEarnout; Cap = $reportedSeptemberCap; RemovePremium = $false },
    @{ Id = 'R4'; FixTax = $true; Earnout = $exactEarnout; Cap = $reportedSeptemberCap; RemovePremium = $true }
)
$planById = @{}
foreach ($id in $scenarios.Keys) { $planById[$id] = @(Get-ReviewPlan $scenarios[$id]) }

$models = @{}
$weightsByStage = @{}
foreach ($step in $steps) {
    $outcomes = @{ D = [pscustomobject]@{ Value = $valueD } }
    $weightedValue = $probabilities.D * $valueD
    foreach ($id in $scenarios.Keys) {
        $remove = $step.RemovePremium -and ($id -eq 'A')
        $outcome = Measure-ReviewCase $scenarios[$id] $planById[$id] $step.Earnout $step.Cap $step.FixTax $remove $discountRate $false $false
        $outcomes[$id] = $outcome
        $weightedValue += $probabilities[$id] * $outcome.Value
    }
    $models[$step.Id] = $outcomes
    $weightsByStage[$step.Id] = $weightedValue
}
$final = $models.R4

function Get-OutcomeRows([string]$Path) {
    $document = Get-Content -LiteralPath $Path -Encoding UTF8 -Raw
    $rowPattern = '(?m)^\|\s*([A-D])\s*\|\s*([^|\r\n]+?)\s*\|\s*(0\.\d{2})\s*\|\s*\$([0-9]+\.[0-9]{2})\s*\|'
    foreach ($match in [regex]::Matches($document, $rowPattern)) {
        [pscustomobject]@{
            ID = $match.Groups[1].Value; Name = $match.Groups[2].Value
            Probability = [decimal]$match.Groups[3].Value; Value = [decimal]$match.Groups[4].Value
        }
    }
}
$priorRoot = Split-Path -Parent $PSScriptRoot
$refuteReport = Join-Path $priorRoot '04-refute.md'
$compareReport = Join-Path $priorRoot '05-compare.md'
$originalRows = @(Get-OutcomeRows (Join-Path $priorRoot '03-model.md'))
$refuteRows = @(Get-OutcomeRows $refuteReport)
$compareRows = @(Get-OutcomeRows $compareReport)
$refuteText = Get-Content -LiteralPath $refuteReport -Encoding UTF8 -Raw
$logged = [regex]::Matches($refuteText, '(?m)^\|\s*(R[1-4])\s*\|\s*([ABC])\s*\|\s*(0\.\d\d)\s*\u2192\s*(0\.\d\d)\s*\|\s*\$(\d+\.\d\d)\s*\u2192\s*\$(\d+\.\d\d)\s*\|')
$changeLog = @{}
foreach ($entry in $logged) { $changeLog.Add("$($entry.Groups[1].Value)$($entry.Groups[2].Value)", $entry) }
$verifiedChanges = 0
for ($i = 1; $i -lt $steps.Count; $i++) {
    $finding = $steps[$i].Id
    $previous = $steps[$i - 1].Id
    $effect = $weightsByStage[$finding] - $weightsByStage[$previous]
    'Effect {0} {1:F9}' -f $finding, $effect
    if ([math]::Round($effect, 9) -ne $publishedEffects[$finding]) { throw "$finding effect mismatch." }
    foreach ($id in $expectedNames.Keys) {
        $old = $models[$previous][$id].Value
        $new = $models[$finding][$id].Value
        if ($old -eq $new) { continue }
        $entry = $changeLog["$finding$id"]
        if ($null -eq $entry -or
            [decimal]$entry.Groups[3].Value -ne $probabilities[$id] -or
            [decimal]$entry.Groups[4].Value -ne $probabilities[$id] -or
            [decimal]$entry.Groups[5].Value -ne [math]::Round($old, 2) -or
            [decimal]$entry.Groups[6].Value -ne [math]::Round($new, 2)) {
            throw "$finding $id change-log mismatch."
        }
        $verifiedChanges++
    }
}
if ($verifiedChanges -ne $changeLog.Count) { throw 'The count of change-log entries differs.' }
foreach ($rowSet in @($originalRows, $refuteRows, $compareRows)) {
    if ($rowSet.Count -ne 4 -or (@($rowSet.ID | Select-Object -Unique)).Count -ne 4) {
        throw 'Outcome table has missing or duplicate IDs.'
    }
}
foreach ($row in $originalRows) {
    if ($row.Value -ne [math]::Round($models.Original[$row.ID].Value, 2)) { throw 'Original value mismatch.' }
}
$printedWeightedValue = [decimal]0
$probabilitySum = [decimal]0
$jsonRows = foreach ($row in $compareRows) {
    $prior = $refuteRows | Where-Object ID -eq $row.ID
    $expected = $final[$row.ID].Value
    if ($row.Name -ne $expectedNames[$row.ID] -or $row.Probability -ne $probabilities[$row.ID] -or
        $row.Value -ne [math]::Round($expected, 2) -or $prior.Value -ne $row.Value -or
        $prior.Probability -ne $row.Probability -or $prior.Name -ne $row.Name) {
        throw "Reported outcome $($row.ID) differs from the recomputation."
    }
    $stepSize = [decimal]0.05
    if ($row.Probability -lt [decimal]0.10) { $stepSize = [decimal]0.01 }
    if ($row.Probability -le 0 -or $row.Probability % $stepSize -ne 0) { throw 'Probability step invalid.' }
    $probabilitySum += $row.Probability
    $printedWeightedValue += $row.Probability * $row.Value
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,
        $row.Probability.ToString('F2', $culture), $row.Value.ToString('F2', $culture)
}
if ([math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001 -or
    [math]::Round($printedWeightedValue, 2) -ne [math]::Round($weightsByStage.R4, 2)) {
    throw 'Final total does not tie.'
}
$json = '[' + [Environment]::NewLine + ($jsonRows -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $compareRows.Count) { throw 'Wrong JSON length.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $record = $parsed[$i]
    $tableRow = $compareRows[$i]
    if (($record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $record.name -isnot [string] -or $record.probability -is [string] -or $record.fair_value -is [string] -or
        $record.name -ne $tableRow.Name -or [decimal]$record.probability -ne $tableRow.Probability -or
        [decimal]$record.fair_value -ne $tableRow.Value) { throw 'JSON fields differ from table.' }
}

$checkCases = foreach ($id in $scenarios.Keys) {
    $remove = $id -eq 'A'
    $outcome = $final[$id]
    $sensitivityValues = @(
        (Measure-ReviewCase $scenarios[$id] $planById[$id] $exactEarnout $reportedSeptemberCap $true $remove ($discountRate - [decimal]0.01) $false $false).Value
        (Measure-ReviewCase $scenarios[$id] $planById[$id] $exactEarnout $reportedSeptemberCap $true $remove ($discountRate + [decimal]0.01) $false $false).Value
        (Measure-ReviewCase $scenarios[$id] $planById[$id] $exactEarnout $reportedSeptemberCap $true $remove $discountRate $true $false).Value
        (Measure-ReviewCase $scenarios[$id] $planById[$id] $exactEarnout $reportedSeptemberCap $true $remove $discountRate $false $true).Value
    )
    for ($i = 0; $i -lt $sensitivityValues.Count; $i++) {
        if ([math]::Round($sensitivityValues[$i], 2) -ne $expectedSensitivities[$id][$i]) {
            throw "$id sensitivity mismatch."
        }
    }
    [pscustomobject]@{
        ID = $id; Prior = ($compareRows | Where-Object ID -eq $id).Value
        Rebuilt = $outcome.Value; EquityPv = $outcome.EquityPv; L = $outcome.L
        P1End = $outcome.Schedule[0].End; P10End = $outcome.Schedule[-1].End
        P1Revenue = $outcome.Schedule[0].Revenue; P1OwnerCashFlow = $outcome.Schedule[0].OwnerCashFlow
        P10OwnerCashFlow = $outcome.Schedule[-1].OwnerCashFlow
        TerminalNopat = $outcome.TerminalNopat; TerminalInvestment = $outcome.TerminalInvestment
        TerminalFlow = $outcome.TerminalFlow; TerminalValue = $outcome.TerminalValue
        TerminalPv = $outcome.TerminalPv; PvAnnual = $outcome.PvAnnual
        P10Discount = $outcome.EndOfForecastDiscount; R = $outcome.TerminalReturn
        Other10Ratio = $outcome.Schedule[-1].OtherReinvestment / $outcome.Schedule[-1].Revenue
        BalanceError = $outcome.MaxBalanceDifference
    }
}
$checkCases | Format-List | Out-String -Width 150
foreach ($row in $models.R1.C.Schedule | Where-Object DisallowedInterest -gt 0) {
    'R1 P{0}, disallowed current interest {1:F6}, federal tax {2:F6}' -f $row.P,
        $row.DisallowedInterest, ($row.DisallowedInterest * $federalTaxRate)
}
'PROBABILITY SUM {0}; WEIGHTED FROM PRINTED VALUES {1:F4}; UNROUNDED {2:F9}; LOG ROWS {3}' -f
    $probabilitySum, $printedWeightedValue, $weightsByStage.R4, $verifiedChanges
$json

