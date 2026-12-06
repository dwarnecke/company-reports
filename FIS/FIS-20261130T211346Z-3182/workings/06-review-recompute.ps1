$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# FIS September 2026 Form 10-Q, Note 3, and FY2025 Form 10-K, Note 17.
# USD millions, except shares in millions, rates and per-share values.
$deductibleBasis = [decimal]5600
$acquiredMonth = [datetime]'2026-01-01'
$deductionYears = 15
$federalRate = [decimal]0.21
$firstReviewedTaxPeriod = 10
$reported2026NineMonthRevenue = [decimal]10126
$reported2025NineMonthRevenue = [decimal]7865
$reported2025FullYearRevenue = [decimal]10677
$reportedProForma2026NineMonthRevenue = [decimal]10181
$reportedCombined2025Q4Revenue = [decimal]3468
$rateChange = [decimal]0.01
$culture = [Globalization.CultureInfo]::InvariantCulture

# Rebuild operations with Model's original driver engine. Review independently
# discounts the cash flows and values each tax deduction as a separate tranche.
$modelSource = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$modelStop = $modelSource.IndexOf('function Write-Schedule')
if ($modelStop -lt 1) { throw 'Could not isolate Model calculations.' }
. ([scriptblock]::Create($modelSource.Substring(0,$modelStop)))

function Get-DiscountDivisor([decimal]$rate,[int]$period) {
    $divisor = [decimal]1
    for ($index=0;$index -lt $period;$index++) { $divisor *= 1+$rate }
    $divisor
}

Assert-Close ([decimal]121 / (Get-DiscountDivisor 0.10 2)) 100 'Review known PV'
$rate = $treasury + $equityPremium
Assert-Close $rate ([decimal]0.0934) 'Dated equity discount rate'
$reportedTrailing = $reported2025FullYearRevenue + $reported2026NineMonthRevenue - $reported2025NineMonthRevenue
$combinedTrailing = $reportedProForma2026NineMonthRevenue + $reportedCombined2025Q4Revenue
Assert-Close $reportedTrailing 12938 'Reported trailing revenue'
Assert-Close $combinedTrailing 13649 'Combined revenue comparator'

function Get-AvoidedBorrowing([decimal]$cashTaxRelief,$last,[bool]$noNewBorrowing) {
    $creditEbitda = $last.EBIT + $last.DA + $last.Integration + $last.SBC
    $headroom = $credit.MaximumNetLeverage * $creditEbitda +
        $credit.QualifiedCash - $credit.PrincipalOverCarryingValue - $last.OpeningDebt
    if ($noNewBorrowing) { $headroom = [math]::Min([decimal]0,$headroom) }
    $withRelief = [math]::Min($headroom,($last.NetInvestment-$cashTaxRelief)*$debtShare)
    $last.Borrowing - $withRelief
}

function Get-ReviewedPrice([string]$id,[decimal]$discountRate,[bool]$noNewBorrowing,[bool]$holdRatios) {
    $forecast = Get-Forecast $id $discountRate $noNewBorrowing $holdRatios
    Assert-Close $forecast.Rows.Count 10 "$id forecast periods"
    $pvExplicit = [decimal]0
    foreach ($row in $forecast.Rows) {
        $periodEnd = $valuationDate.AddYears($row.Period).ToString('yyyy-MM-dd',$culture)
        if ($row.End -ne $periodEnd) { throw "$id has an inconsistent period $($row.Period) date." }
        $cashToCommon = $row.NetIncome + $row.DA - $row.Capex -
            $row.WorkingCapitalInvestment - $row.OtherInvestment + $row.Borrowing
        Assert-Close $cashToCommon $row.OwnerCash "$id P$($row.Period) owner cash"
        $pvExplicit += $cashToCommon / (Get-DiscountDivisor $discountRate $row.Period)
    }
    Assert-Close $pvExplicit $forecast.PVExplicit "$id explicit PV"
    $last = $forecast.Rows[-1]
    $growth = [decimal]$scenarios[$id].Growth
    $incrementalReturn = [decimal]$scenarios[$id].Return
    if ($incrementalReturn -eq 0) { $incrementalReturn = $discountRate }
    $nopatNext = $last.EBIT * (1+$growth) * (1-$normalizedBookTax)
    $investmentNext = $nopatNext * $growth / $incrementalReturn
    Assert-Close $investmentNext $forecast.Reinvestment11 "$id terminal investment"
    $borrowNext = $investmentNext * $debtShare
    if ($noNewBorrowing) { $borrowNext = [decimal]0 }
    $commonIncomeNext = $nopatNext - $last.ClosingDebt*$last.InterestRate*(1-$normalizedBookTax) - $nciIncome*(1+$growth)
    $terminalAt10 = ($commonIncomeNext-$investmentNext+$borrowNext) / ($discountRate-$growth)
    Assert-Close $terminalAt10 $forecast.TerminalValue "$id terminal value"
    $pvTerminal = $terminalAt10 / (Get-DiscountDivisor $discountRate 10)
    $baseTotal = $pvExplicit + $pvTerminal + $excess
    Assert-Close ($baseTotal/$shares) $forecast.UnflooredPerShare "$id uncorrected model value"

    $firstAdjustmentMonth = $valuationDate.AddYears($firstReviewedTaxPeriod-1).AddDays(1)
    $deductionEnd = $acquiredMonth.AddYears($deductionYears)
    $monthlyRelief = $deductibleBasis * $federalRate / ($deductionYears*12)
    $benefitByYear = @{}
    for ($month=$firstAdjustmentMonth;$month -lt $deductionEnd;$month=$month.AddMonths(1)) {
        $period = $month.Year-$valuationDate.Year
        if ($month.Month -gt $valuationDate.Month) { $period += 1 }
        if (!$benefitByYear.ContainsKey($period)) { $benefitByYear[$period] = [decimal]0 }
        $benefitByYear[$period] += $monthlyRelief
    }
    Assert-Close $benefitByYear[10] ([decimal]78.4) 'Period-10 federal deduction cash benefit'
    Assert-Close $benefitByYear[15] $monthlyRelief 'Last partial year'
    Assert-Close $benefitByYear.Count 6 'Affected forecast periods'

    $adjustmentPV = [decimal]0
    $afterTaxDebtCost = $last.InterestRate * (1-$normalizedBookTax)
    foreach ($period in ($benefitByYear.Keys | Sort-Object)) {
        $cashTaxRelief = $benefitByYear[$period]
        $savedBorrowing = [decimal]0
        if ($period -eq 10) {
            if ($cashTaxRelief -gt $last.CashTax) { throw "$id period-10 cash tax is inadequate." }
            $savedBorrowing = Get-AvoidedBorrowing $cashTaxRelief $last $noNewBorrowing
            $afterEquity = $last.Equity - ($cashTaxRelief-$savedBorrowing)
            $afterDebt = $last.ClosingDebt - $savedBorrowing
            $afterOperatingCapital = $last.NetOpCapital - $cashTaxRelief
            Assert-Close ($afterEquity+$afterDebt+$netFixedFinancing+$sep.Noncontrolling) `
                $afterOperatingCapital "$id corrected period-10 balance sheet"
        } elseif (!$noNewBorrowing) {
            $savedBorrowing = $cashTaxRelief * $debtShare
        }
        # Each avoided borrowing tranche lowers next year's interest onward.
        # Its principal gap is fixed after that tranche, so the saving is level.
        $cashValueAtPeriodEnd = $cashTaxRelief - $savedBorrowing +
            $savedBorrowing * $afterTaxDebtCost / $discountRate
        $adjustmentPV += $cashValueAtPeriodEnd / (Get-DiscountDivisor $discountRate $period)
    }

    [pscustomobject]@{
        Baseline = [math]::Max([decimal]0,$baseTotal/$shares)
        Corrected = [math]::Max([decimal]0,($baseTotal+$adjustmentPV)/$shares)
        AdjustmentPV = $adjustmentPV; PVExplicit = $pvExplicit; PVTerminal = $pvTerminal
        Period1Sales = $forecast.Rows[0].Revenue; Period1OwnerCash = $forecast.Rows[0].OwnerCash
        Excess = $excess
    }
}

function Read-Decimal([string]$value) { [decimal]::Parse($value,$culture) }

function Read-OutcomeTable([string]$report) {
    $pattern = '(?m)^\| (?<ID>[A-D]) \| (?<Name>[^|]+?) \| (?<Probability>\d+\.\d+) \| \$(?<Value>\d+\.\d{2}) \|\s*$'
    $result = @{}
    foreach ($match in [regex]::Matches($report,$pattern)) {
        $id = $match.Groups['ID'].Value
        if ($result.ContainsKey($id)) { throw "Repeated outcome $id." }
        $result[$id] = @{
            Name = $match.Groups['Name'].Value; Probability = Read-Decimal $match.Groups['Probability'].Value
            Value = Read-Decimal $match.Groups['Value'].Value
        }
    }
    if ($result.Count -ne 4) { throw 'A report outcome table is incomplete.' }
    $result
}

function Check-ChangeLog([string]$report,[string]$finding,[string]$id,$before,$after) {
    $pattern = '(?m)^\| {0} \| {1} \| ([\d.]+) \u2192 ([\d.]+) \| \$([\d.]+) \u2192 \$([\d.]+) \|' -f $finding,$id
    $matches = [regex]::Matches($report,$pattern)
    if ($matches.Count -ne 1) { throw "Missing or duplicate $finding change log for $id." }
    $row = $matches[0]
    Assert-Close (Read-Decimal $row.Groups[1].Value) $before.Probability "$finding $id prior probability"
    Assert-Close (Read-Decimal $row.Groups[2].Value) $after.Probability "$finding $id later probability"
    Assert-Close (Read-Decimal $row.Groups[3].Value) $before.Value "$finding $id prior value"
    Assert-Close (Read-Decimal $row.Groups[4].Value) $after.Value "$finding $id later value"
}

function Check-Sensitivities([string]$report,[string]$id,[decimal[]]$expected) {
    $pattern = '(?m)^\| {0} \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|' -f $id
    $matches = [regex]::Matches($report,$pattern)
    if ($matches.Count -ne 1) { throw "Missing or duplicate sensitivities for $id." }
    for ($column=0;$column -lt $expected.Length;$column++) {
        Assert-Close (Read-Decimal $matches[0].Groups[$column+1].Value) `
            ([decimal]::Round($expected[$column],2)) "$id sensitivity $column"
    }
}

$reports = @{}
foreach ($name in @('02-weigh','03-model','04-refute','05-compare')) {
    $reports[$name] = Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$name.md") -Encoding UTF8 -Raw
}
$modelTable = Read-OutcomeTable $reports.'03-model'
$refuteTable = Read-OutcomeTable $reports.'04-refute'
$compareTable = Read-OutcomeTable $reports.'05-compare'
$weightedOriginal = [decimal]0
$weightedRecomputed = [decimal]0
$weightedPrinted = [decimal]0
$probabilityTotal = [decimal]0
$jsonRows = [System.Collections.Generic.List[string]]::new()
$valuationRows = [System.Collections.Generic.List[object]]::new()

foreach ($id in $scenarios.Keys) {
    $outcomeName = $scenarios[$id].Name
    $probability = [decimal]$scenarios[$id].Probability
    $step = [decimal]0.01
    if ($probability -ge [decimal]0.10) { $step = [decimal]0.05 }
    if ($probability -le 0 -or $probability -ge 1 -or $probability % $step -ne 0) {
        throw "$id probability does not meet Weigh's step rule."
    }
    $weighPattern = '(?m)^\| {0} \| {1} \| [^|]+? \| \*\*([\d.]+)\*\* \|' -f $id,[regex]::Escape($outcomeName)
    $weighRow = [regex]::Match($reports.'02-weigh',$weighPattern)
    if (!$weighRow.Success) { throw "Missing Weigh outcome $id." }
    Assert-Close (Read-Decimal $weighRow.Groups[1].Value) $probability "$id Weigh probability"

    if ($id -eq 'D') {
        $distressCash = [decimal]$distress.Revenue*$distress.OperatingMargin*(1-$normalizedBookTax)-$distress.ReinvestmentNetOfDA
        $residual = $distressCash/$rate + $distress.FreeCashAtResolution - $distress.PendingDebtPrincipal - $distress.PriorityAndRestructuring
        $rawRecovery = $residual / (Get-DiscountDivisor $rate $distress.Year) / $shares
        Assert-Close $rawRecovery (Get-Recovery $rate).UnflooredPerShare 'Creditor recovery waterfall'
        $baselineValue = [math]::Max([decimal]0,$rawRecovery)
        $recomputedValue = $baselineValue
        "D unfloored recovery per share: $rawRecovery"
    } else {
        $reviewed = Get-ReviewedPrice $id $rate $false $false
        $baselineValue = $reviewed.Baseline
        $recomputedValue = $reviewed.Corrected
        $sensitivityValues = @(
            (Get-ReviewedPrice $id ($rate-$rateChange) $false $false).Corrected
            (Get-ReviewedPrice $id ($rate+$rateChange) $false $false).Corrected
            (Get-ReviewedPrice $id $rate $true $false).Corrected
            (Get-ReviewedPrice $id $rate $false $true).Corrected
        )
        Check-Sensitivities $reports.'04-refute' $id $sensitivityValues
        Check-Sensitivities $reports.'05-compare' $id $sensitivityValues
        Check-ChangeLog $reports.'04-refute' 'R1' $id $modelTable[$id] $refuteTable[$id]
        if ($id -in @('A','B')) {
            Check-ChangeLog $reports.'05-compare' 'C1' $id $refuteTable[$id] $compareTable[$id]
        }
        $reviewed | Add-Member -NotePropertyName ID -NotePropertyValue $id
        $reviewed | Format-List
    }

    $printedValue = [decimal]::Round($recomputedValue,2)
    Assert-Close ([decimal]::Round($baselineValue,2)) $modelTable[$id].Value "$id Model table value"
    foreach ($table in @($modelTable,$refuteTable,$compareTable)) {
        if ($table[$id].Name -cne $outcomeName) { throw "$id outcome name changed." }
        Assert-Close $table[$id].Probability $probability "$id listed probability"
    }
    foreach ($table in @($refuteTable,$compareTable)) {
        Assert-Close $table[$id].Value $printedValue "$id corrected table value"
    }

    $probabilityTotal += $probability
    $weightedOriginal += $probability*$baselineValue
    $weightedRecomputed += $probability*$recomputedValue
    $weightedPrinted += $probability*$printedValue
    $valuationRows.Add([pscustomobject]@{ID=$id; Name=$outcomeName; Probability=$probability; Value=$printedValue})
    $jsonRows.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f
        $outcomeName,$probability.ToString('F2',$culture),$printedValue.ToString('F2',$culture)))
}

Assert-Close $probabilityTotal 1 'Outcome probability total'
Assert-Close ([decimal]::Round($weightedRecomputed,2)) ([decimal]::Round($weightedPrinted,2)) 'Printed weighted total'
Assert-Close ([decimal]::Round($weightedRecomputed-$weightedOriginal,2)) ([decimal]0.17) 'R1 weighted effect'
$weightedText = ([decimal]::Round($weightedPrinted,2)).ToString('F2',$culture)
foreach ($name in @('04-refute','05-compare')) {
    if ($reports[$name] -notmatch ('Probability-weighted fair value[^\r\n]*\$' + [regex]::Escape($weightedText))) {
        throw "$name weighted table does not match the outcome values."
    }
}

$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $valuationRows.Count) { throw 'JSON outcome count differs from the final table.' }
for ($index=0;$index -lt $parsed.Count;$index++) {
    $obj = $parsed[$index]
    if (($obj.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $obj.name -cne $valuationRows[$index].Name -or $obj.probability -is [string] -or $obj.fair_value -is [string]) {
        throw "Malformed JSON outcome at row $index."
    }
    Assert-Close ([decimal]$obj.probability) $valuationRows[$index].Probability 'JSON probability'
    Assert-Close ([decimal]$obj.fair_value) $valuationRows[$index].Value 'JSON fair value'
}

"Reported trailing revenue: $reportedTrailing; combined comparator: $combinedTrailing"
"Probability total: $probabilityTotal; original unrounded: $weightedOriginal; corrected unrounded: $weightedRecomputed"
"Weighted value from printed outcomes: $weightedText"
$valuationRows | Format-Table -AutoSize
$json
