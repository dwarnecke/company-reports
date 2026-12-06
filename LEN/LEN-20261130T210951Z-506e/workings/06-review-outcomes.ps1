$ErrorActionPreference = 'Stop'

# Work in USD millions except per-share values. Carry forward driver inputs only
# from the refute calculation and verify against the two reports separately.
$driverPath = Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1'
$runFolder = Split-Path -Parent $PSScriptRoot
$refutePath = Join-Path $runFolder '04-refute.md'
$comparePath = Join-Path $runFolder '05-compare.md'
$valuationDate = [datetime]'2026-11-30'
$reviewRate = [decimal]0.0493 + [decimal]0.0441
$reviewShares = ([decimal]207876222 + [decimal]30024017) / 1000000
$reviewCases = @('A', 'B', 'C', 'D')
$reportedWeights = [decimal[]]@(105.29171100, 105.10527954, 105.10052916, 105.11642499, 104.99272485)
$publishedSens = @{
    A = [decimal[]]@(192.44, 140.29, 156.66, 165.24)
    B = [decimal[]]@(106.71, 82.05, 87.90, 88.82)
    C = [decimal[]]@(61.44, 44.82, 48.60, 41.12)
    D = [decimal[]]@(0.32, 0.31, 0.32, 0.32)
}

# Import the data declarations above the first function. The prior valuation
# functions and outputs are not executed in this review.
$driverText = Get-Content -LiteralPath $driverPath -Raw -Encoding UTF8
$firstFunction = $driverText.IndexOf('function Sum-Exact')
if ($firstFunction -lt 0) { throw 'Could not locate the end of the input declarations.' }
. ([scriptblock]::Create($driverText.Substring(0, $firstFunction)))

function Assert-Review([decimal]$actual, [decimal]$expected, [decimal]$tolerance, [string]$description) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) {
        throw ('{0}: expected {1}, calculated {2}' -f $description, $expected, $actual)
    }
}

function Round-Cent([decimal]$amount) {
    [decimal]::Round($amount, 2, [MidpointRounding]::AwayFromZero)
}

function Get-ReviewOpening([int]$iteration) {
    $closedCount = [decimal]$historical.HomeCount[1]
    $consolidation = [decimal]1
    if ($iteration -ge 1) { $consolidation -= $unconsolidatedHomes9m / $closedCount }
    $operatingNote = [decimal]0
    if ($iteration -ge 2) { $operatingNote = $bound.NonrecourseDebt }
    $vieCash = [decimal]0
    if ($iteration -ge 4) { $vieCash = $bound.Cash }

    $beforeCorporateDebt = $b.HomeDebt - $operatingNote
    $augustExcess = $b.Cash + $b.Listed - $reserve - $vieCash
    $augustInvestedCapital = $b.Equity + $b.Minority + $beforeCorporateDebt - $augustExcess
    $fourthQuarterHomeSales = $q4.Homes * $q4.ASP / 1000 * $consolidation
    $fourthQuarterProfit = $fourthQuarterHomeSales * ($q4.Gm - $q4.Selling)
    $fourthQuarterProfit += $q4.HbOther + $q4.FsProfit + $q4.MfProfit + $q4.OtherProfit - $q4.Corp - $q4.Homes / 1000
    $fourthQuarterCommon = $fourthQuarterProfit * (1 - $modelTax) - $q4.NCI
    $fourthQuarterCashBeforeFinancing = $fourthQuarterCommon + $q4.DA - $q4.Capex +
        $q4.InventoryRelease + $q4.DepositRelease - $q4.NetJVSpend
    $newFinancing = $q4.NetNotes + $q4.TermDraw
    $paidDividend = $q4.DividendPerShare * $reviewShares
    $cashAtValuation = $b.Cash + $fourthQuarterCashBeforeFinancing + $newFinancing - $paidDividend
    $excess = $cashAtValuation + $b.Listed - $reserve - $vieCash

    $workingCapital = $b.HomesLand - $b.LandFunding - $operatingNote - $q4.InventoryRelease +
        $b.Deposit - $q4.DepositRelease + $b.Receivables - $b.Payables + $b.Loans + $b.HTM - $b.Warehouse
    $longRunAssets = $b.Goodwill + $b.Ventures + $q4.NetJVSpend + $b.MiscAssets + $b.Private + $b.AFS +
        $q4.Capex - $q4.DA + $reserve + $b.Restricted + $vieCash
    $debt = $beforeCorporateDebt + $newFinancing
    $common = $b.Equity + $fourthQuarterCommon - $paidDividend - $excess
    Assert-Review ($workingCapital + $longRunAssets) ($debt + $common + $b.Minority) 0.000001 'Opening balance'

    [pscustomobject]@{
        Consolidation = $consolidation
        MatchedNote = $operatingNote
        AugustFinancingDebt = $beforeCorporateDebt
        AugustInvestedCapital = $augustInvestedCapital
        DebtShare = $beforeCorporateDebt / $augustInvestedCapital
        HomeSales4 = $fourthQuarterHomeSales
        Cash4 = $cashAtValuation
        Excess = $excess
        OpeningDebt = $debt
        OpeningCommon = $common
        OpeningWC = $workingCapital
        OpeningFixed = $longRunAssets
        Fiscal26Sales = [decimal]$historical.Revenue[1] + $fourthQuarterHomeSales * [decimal]1.0034 +
            $q4.Homes * $q4.FsSalesPerHome / 1000 + $q4.MfSales + $q4.OtherSales
    }
}

function Get-ReviewGoingConcern(
    [string]$caseId,
    [int]$iteration,
    [decimal]$discount,
    [bool]$incrementalBorrowing,
    [bool]$holdRatios
) {
    $start = Get-ReviewOpening $iteration
    $scenario = $outcomes[$caseId]
    $debt = $start.OpeningDebt
    $fixedAssets = $start.OpeningFixed
    $previousCapital = $fixedAssets + $start.OpeningWC
    $common = $start.OpeningCommon
    $cashPV = [decimal]0
    $annualFactor = [decimal]1 / (1 + $discount)
    $discountFactor = [decimal]1
    $remainingLoss = [decimal]0
    $cashFlows = [System.Collections.Generic.List[object]]::new()
    $startingUnits = [decimal]0
    $startingSalesThousands = [decimal]0
    $keptMargin = [decimal]0
    for ($quarter = 0; $quarter -lt 4; $quarter++) {
        $startingUnits += $firstYear[$caseId].Homes[$quarter]
        $startingSalesThousands += $firstYear[$caseId].Homes[$quarter] * $firstYear[$caseId].Price[$quarter]
    }

    for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        $units = [decimal]$scenario.Homes[$index]
        $homePrice = [decimal]$scenario.Price[$index]
        if ($year -eq 1) {
            $units = $startingUnits
            $homePrice = $startingSalesThousands / $startingUnits
        }

        $homeSales = $units * ($homePrice / 1000) * $start.Consolidation
        $financeSales = $units * [decimal]$scenario.LoanPct[$index] / 100 * [decimal]0.0173 *
            ([decimal]0.5 + $homePrice / 750)
        $multifamilySales = [decimal]$scenario.MultiSales[$index]
        $revenue = $homeSales + $homeSales * [decimal]0.0034 + $financeSales + $multifamilySales +
            [decimal]$scenario.OtherSales[$index]
        $grossProfit = $homeSales * [decimal]$scenario.GrossPct[$index] / 100
        $sellingExpense = $homeSales * [decimal]$scenario.SgaPct[$index] / 100
        $corporateCost = $revenue * [decimal]$scenario.CorporatePct[$index] / 100
        $earningsBeforeCorporateInterest = $grossProfit - $sellingExpense + $homeSales * [decimal]0.0005 +
            $financeSales * [decimal]$scenario.FinanceMarginPct[$index] / 100 +
            $multifamilySales * [decimal]$scenario.MultiMarginPct[$index] / 100 +
            [decimal]$scenario.OtherProfit[$index] - $corporateCost - $units / 1000 -
            [decimal]$scenario.Transition[$index] - $start.MatchedNote * $scenario.Interest

        $ratioIndex = $index
        if ($year -eq $pre) { $keptMargin = $earningsBeforeCorporateInterest / $revenue }
        if ($holdRatios -and $year -gt $pre) {
            $ratioIndex = $pre - 1
            $earningsBeforeCorporateInterest = $keptMargin * $revenue
        }

        $pretax = $earningsBeforeCorporateInterest - $debt * $scenario.Interest
        $deduction = [decimal]0
        if ($pretax -lt 0) { $remainingLoss -= $pretax }
        else {
            $federalLimit = [math]::Max([decimal]0, $pretax * $nolLimit - $allowed[$index] / $federal)
            $deduction = [math]::Min($remainingLoss, $federalLimit)
            $remainingLoss -= $deduction
        }
        $tax = [math]::Max([decimal]0, $pretax * $modelTax - $allowed[$index] - $deduction * $federal)
        $netToMinority = $financeSales * [decimal]0.009
        $netIncome = $pretax - $tax - $netToMinority

        # The period's net investment is independently obtained by taking
        # the change in total operating capital, including long-lived assets.
        $inventory = $homeSales * [decimal]$scenario.InventoryPct[$ratioIndex] / 100 - $start.MatchedNote
        $deposit = $homeSales * [decimal]$scenario.DepositPct[$ratioIndex] / 100
        $trade = $homeSales * [decimal]$scenario.TradePct[$ratioIndex] / 100
        $netLoans = $financeSales * [decimal]0.32
        $fixedAssets += $revenue * ([decimal]$scenario.CapexPct[$ratioIndex] - [decimal]$scenario.DAPct[$ratioIndex]) / 100 +
            [decimal]$scenario.OtherInvestment[$index]
        $capital = $inventory + $deposit + $trade + $netLoans + $fixedAssets
        $netInvestment = $capital - $previousCapital
        $borrowed = [decimal]0
        if ($incrementalBorrowing) { $borrowed = $start.DebtShare * $netInvestment }
        $ownerCash = $netIncome - $netInvestment + $borrowed
        $debt += $borrowed
        $common += $netIncome - $ownerCash
        Assert-Review $capital ($debt + $common + $b.Minority) 0.000001 "Operating capital $caseId year $year"
        $previousCapital = $capital
        $discountFactor *= $annualFactor
        $cashPV += $ownerCash * $discountFactor
        $cashFlows.Add([pscustomobject]@{
            Date = $valuationDate.AddYears($year)
            Owner = $ownerCash
            Revenue = $revenue
            Capital = $capital
            Df = $discountFactor
        })
    }

    $growth = $scenario.Growth
    $returnOnCapital = $discount
    if ($scenario.Durable) { $returnOnCapital = $vantageR }
    $terminalOperating = $earningsBeforeCorporateInterest * (1 + $growth)
    $terminalNopat = $terminalOperating * (1 - $modelTax)
    $terminalNetInvestment = $growth / $returnOnCapital * $terminalNopat
    $terminalCommon = $terminalNopat - $debt * $scenario.Interest * (1 - $modelTax) -
        $netToMinority * (1 + $growth)
    $terminalCash = $terminalCommon - $terminalNetInvestment
    if ($incrementalBorrowing) { $terminalCash += $start.DebtShare * $terminalNetInvestment }
    $terminalEnd = $terminalCash / ($discount - $growth)
    $terminalPV = $terminalEnd * $discountFactor
    $perShare = ($cashPV + $terminalPV + $start.Excess) / $reviewShares
    [pscustomobject]@{
        Price = [math]::Max([decimal]0, $perShare)
        Raw = $perShare
        P1Cash = $cashFlows[0].Owner
        P1Date = $cashFlows[0].Date
        P10Date = $cashFlows[9].Date
        PV = $cashPV
        TerminalEnd = $terminalEnd
        TerminalPV = $terminalPV
        Nopat = $terminalNopat
        Investment = $terminalNetInvestment
        Rows = $cashFlows
    }
}

function Get-ReviewDistress([int]$iteration, [decimal]$discount) {
    $assetBook = [decimal[]]@(
        ($distress.CashLeft + $b.Restricted),
        $b.Receivables,
        ($b.HomesLand - $q4.InventoryRelease),
        ($b.Deposit - $q4.DepositRelease),
        ($b.Ventures + $q4.NetJVSpend),
        ($b.Loans + $b.HTM),
        $b.Listed, $b.Private, $b.AFS,
        ($b.MiscAssets + $q4.Capex - $q4.DA)
    )
    $realization = [decimal[]]@(
        1, $distress.Receivable, $distress.Inventory, $distress.Deposit, $distress.JV, $distress.Loan,
        $distress.Listed, $distress.Unlisted, $distress.AFS, $distress.Other
    )
    $grossRealization = [decimal]0
    for ($asset = 0; $asset -lt $assetBook.Count; $asset++) {
        $grossRealization += $assetBook[$asset] * $realization[$asset]
    }
    $bookClaims = $b.HomeDebt + $q4.NoteFace + $q4.TermDraw + $distress.OldDebtCosts +
        $b.Warehouse + $b.LandFunding + $b.Payables + $distress.PriorityCosts
    $vieProceed = $bound.Cash + $distress.Inventory * ($bound.WorkInProcess + $bound.Land + $bound.NotOwned) +
        $distress.Deposit * $bound.Deposit + $distress.JV * $bound.JV + $distress.Other * $bound.Multifamily
    $residual = $grossRealization - $bookClaims
    if ($iteration -ge 3) {
        $shortfallInVIEs = [math]::Max([decimal]0, $bound.AllLiabilities - $vieProceed)
        $residual += $shortfallInVIEs
        if ($residual -gt 0) { $residual *= $b.Equity / ($b.Equity + $b.Minority) }
    }
    $discountFactor = [decimal]1
    $oneYear = [decimal]1 / (1 + $discount)
    for ($year = 1; $year -le $distress.Period; $year++) { $discountFactor *= $oneYear }
    $perShare = $residual * $discountFactor / $reviewShares
    [pscustomobject]@{
        Price = [math]::Max([decimal]0, $perShare)
        Raw = $perShare
        RecoveryDate = $valuationDate.AddYears($distress.Period)
        GrossRealization = $grossRealization
        TotalClaims = $bookClaims
        VIERealization = $vieProceed
        Residual = $residual
    }
}

# PowerShell Decimal check, including the exact midpoint used in the case total.
$testFactor = [decimal]1 / [decimal]1.1
Assert-Review (100 * $testFactor * $testFactor) 82.644628099173553719 0.000000000001 'Known two-year PV'
Assert-Review (Round-Cent 104.995) 105.00 0 'Known midpoint rounding'
Assert-Review $reviewRate ($survey + $payoutERP) 0 'Discount rate input'
Assert-Review $reviewShares $shareMillions 0 'Share count input'
Assert-Review ([decimal]$historical.Revenue[0] + [decimal]$historical.Revenue[1] - [decimal]$historical.Revenue[2]) 31973.076 0.000001 'TTM revenue'
Assert-Review ([decimal]$historical.CommonIncome[0] + [decimal]$historical.CommonIncome[1] - [decimal]$historical.CommonIncome[2]) 1308.268 0.000001 'TTM common income'

$valuation = @{}
$oldWeight = [decimal]0
for ($iteration = 0; $iteration -le 4; $iteration++) {
    $cases = @{}
    $weighted = [decimal]0
    foreach ($caseId in $reviewCases) {
        if ($caseId -eq 'D') {
            $cases[$caseId] = Get-ReviewDistress $iteration $reviewRate
            $odds = $distress.Probability
        } else {
            $cases[$caseId] = Get-ReviewGoingConcern $caseId $iteration $reviewRate $true $false
            $odds = $outcomes[$caseId].Probability
        }
        $weighted += $cases[$caseId].Price * $odds
    }
    Assert-Review $weighted $reportedWeights[$iteration] 0.00000001 "Weighted result revision $iteration"
    'Revision {0}: weighted {1:F10}, incremental {2:F10}' -f $iteration, $weighted, ($weighted - $oldWeight)
    $oldWeight = $weighted
    $valuation[$iteration] = $cases
}
Get-ReviewOpening 4 | Format-List
foreach ($caseId in $reviewCases) {
    'Recomputed {0}' -f $caseId
    $valuation[4][$caseId] | Select-Object * -ExcludeProperty Rows | Format-List
    if ($caseId -eq 'D') {
        $checks = @(
            (Get-ReviewDistress 4 ($reviewRate - [decimal]0.01)).Price,
            (Get-ReviewDistress 4 ($reviewRate + [decimal]0.01)).Price,
            $valuation[4].D.Price,
            $valuation[4].D.Price
        )
    } else {
        $checks = @(
            (Get-ReviewGoingConcern $caseId 4 ($reviewRate - [decimal]0.01) $true $false).Price,
            (Get-ReviewGoingConcern $caseId 4 ($reviewRate + [decimal]0.01) $true $false).Price,
            (Get-ReviewGoingConcern $caseId 4 $reviewRate $false $false).Price,
            (Get-ReviewGoingConcern $caseId 4 $reviewRate $true $true).Price
        )
    }
    for ($column = 0; $column -lt 4; $column++) {
        Assert-Review (Round-Cent $checks[$column]) $publishedSens[$caseId][$column] 0 "Sensitivity $caseId $column"
    }
}

$refuteReport = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$compareReport = Get-Content -LiteralPath $comparePath -Raw -Encoding UTF8
$rowRegex = '(?m)^\|\s*(?<Id>[ABCD])\s*\|\s*(?<Name>[^|]+?)\s*\|\s*(?<Odds>0\.\d{2})\s*\|\s*\$(?<Value>\d+\.\d{2})\s*\|[ \t]*\r?$'
$reportRows = [regex]::Matches($compareReport, $rowRegex)
$refuteRows = [regex]::Matches($refuteReport, $rowRegex)
if ($reportRows.Count -ne 4 -or $refuteRows.Count -ne 4) { throw 'An earlier outcome table is incomplete.' }
$logRegex = '(?m)^\|\s*R(?<Finding>[1-4])\s*\|\s*(?<Id>[ABCD])\s*\|\s*(?<OldOdds>0\.\d{2})\s*→\s*(?<NewOdds>0\.\d{2})\s*\|\s*\$(?<Old>\d+\.\d{2})\s*→\s*\$(?<New>\d+\.\d{2})\s*\|[ \t]*\r?$'
$logRows = [regex]::Matches($refuteReport, $logRegex)
$verifiedLogs = @{}
foreach ($logRow in $logRows) {
    $finding = [int]$logRow.Groups['Finding'].Value
    $caseId = $logRow.Groups['Id'].Value
    $key = "$finding-$caseId"
    if ($verifiedLogs.ContainsKey($key)) { throw "Duplicate change log $key" }
    $verifiedLogs[$key] = $true
    $odds = if ($caseId -eq 'D') { $distress.Probability } else { $outcomes[$caseId].Probability }
    Assert-Review (Round-Cent $valuation[$finding-1][$caseId].Price) $logRow.Groups['Old'].Value 0 "Old value $key"
    Assert-Review (Round-Cent $valuation[$finding][$caseId].Price) $logRow.Groups['New'].Value 0 "New value $key"
    Assert-Review $odds $logRow.Groups['OldOdds'].Value 0 "Old probability $key"
    Assert-Review $odds $logRow.Groups['NewOdds'].Value 0 "New probability $key"
}
for ($finding = 1; $finding -le 4; $finding++) {
    foreach ($caseId in $reviewCases) {
        $hasChanged = [math]::Abs($valuation[$finding][$caseId].Price - $valuation[$finding-1][$caseId].Price) -gt [decimal]0.00000001
        if ($hasChanged -ne $verifiedLogs.ContainsKey("$finding-$caseId")) { throw "Unreconciled change log for R$finding $caseId." }
    }
}

$reportedOdds = [decimal]0
$displayWeighted = [decimal]0
$signedRows = [System.Collections.Generic.List[object]]::new()
$seen = @{}
for ($index = 0; $index -lt $reportRows.Count; $index++) {
    $row = $reportRows[$index].Groups
    $caseId = $row['Id'].Value
    if ($seen.ContainsKey($caseId)) { throw "Duplicate outcome $caseId." }
    $seen[$caseId] = $true
    if ($refuteRows[$index].Value -cne $reportRows[$index].Value) { throw "Refute and Compare differ on $caseId." }
    $name = $row['Name'].Value.Trim()
    $probability = [decimal]$row['Odds'].Value
    $cents = [decimal]$row['Value'].Value
    if ($caseId -eq 'D') { $expectedName = 'Credit Failure'; $expectedOdds = $distress.Probability }
    else { $expectedName = $outcomes[$caseId].Name; $expectedOdds = $outcomes[$caseId].Probability }
    if ($name -cne $expectedName -or $probability -lt 0 -or $probability -gt 1) { throw "Invalid outcome metadata $caseId." }
    $probabilityStep = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $probabilityStep = [decimal]0.01 }
    Assert-Review ($probability % $probabilityStep) 0 0 "Probability step $caseId"
    Assert-Review $probability $expectedOdds 0 "Outcome probability $caseId"
    Assert-Review $cents (Round-Cent $valuation[4][$caseId].Price) 0 "Outcome value $caseId"
    $reportedOdds += $probability
    $displayWeighted += $cents * $probability
    $signedRows.Add([pscustomobject]@{Name=$name; Probability=$probability; FairValue=$cents})
}
Assert-Review $reportedOdds 1 0.000000001 'Probability total'

$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$entries = foreach ($row in $signedRows) {
    $escapedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        $escapedName, $row.Probability.ToString('F2', $invariant), $row.FairValue.ToString('F2', $invariant)
}
$json = '[' + [Environment]::NewLine + ($entries -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$decoded = ConvertFrom-Json -InputObject $json -ErrorAction Stop
if ($decoded.Count -ne $signedRows.Count) { throw 'JSON array length differs from the outcome table.' }
$jsonWeighted = [decimal]0
for ($index = 0; $index -lt $decoded.Count; $index++) {
    $item = $decoded[$index]
    $fields = @($item.PSObject.Properties.Name)
    if (($fields -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $signedRows[$index].Name) {
        throw "Wrong fields or name in JSON object $index."
    }
    Assert-Review ([decimal]$item.probability) $signedRows[$index].Probability 0 "JSON probability $index"
    Assert-Review ([decimal]$item.fair_value) $signedRows[$index].FairValue 0 "JSON fair value $index"
    $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
Assert-Review $jsonWeighted $displayWeighted 0 'JSON weighted value'
$weightedRow = '(?m)^\|\s*\|\s*\*\*Probability-weighted value\*\*\s*\|\s*\*\*1\.00\*\*\s*\|\s*\*\*\$(?<Weighted>\d+\.\d{2})\*\*'
$oldSubtotal = [regex]::Match($compareReport, $weightedRow)
if (!$oldSubtotal.Success) { throw 'Missing previously reported weighted value.' }
$reportedSubtotal = [decimal]$oldSubtotal.Groups['Weighted'].Value
Assert-Review $reportedSubtotal (Round-Cent $oldWeight) 0 'Previous subtotal basis'
'Displayed subtotal correction: {0:F2} to {1:F2}' -f $reportedSubtotal, (Round-Cent $displayWeighted)
"All $($logRows.Count) earlier outcome changes reconcile. All 16 sensitivities reproduce to the cent."
'Probabilities {0:F12}. Display-weighted exact {1:F8}. Final report cents {2:F2}. Unrounded model {3:F10}.' -f
    $reportedOdds, $displayWeighted, (Round-Cent $displayWeighted), $oldWeight
$json

