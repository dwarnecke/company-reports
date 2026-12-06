param([switch]$Json)

$ErrorActionPreference = 'Stop'

# USD millions except the printed outcome values. Source inputs reviewed November 30.
$valuationDay = [datetime]'2026-11-30'
$reviewRate = 0.0493d + 0.0441d
$reviewShares = 120.103250d + 121.828d - 120.094d
$reviewLeverage = (12504d + 555d) / 31497d
$reviewExcess = 900d - 0.25d * (900d - 450d) - 12.5d
$reviewTolerance = 0.00000001d
$paymentPeriod = 3
$auditCashAtPayment = 0.50d * 130.922653d + 0.50d * 6.777385d
$pharmacyAdjustment = 0.005d
$revenueFY25 = 129664d
$revenue9M25 = 97149d
$revenue9M26 = 121670d
$reportedTrailingCommonIncome = 1188d + 2042d - 1984d

# Humana's final tender consideration table and the coupon terms of the notes.
$reviewTender = @(
    @{ Principal=248.416d; Price=0.85268d; Coupon=0.02150d; Paid='2026-08-03' }
    @{ Principal=172.052d; Price=0.94578d; Coupon=0.03125d; Paid='2026-08-15' }
    @{ Principal=388.310d; Price=0.96564d; Coupon=0.03700d; Paid='2026-09-23' }
    @{ Principal=210.634d; Price=0.98291d; Coupon=0.04875d; Paid='2026-10-01' }
    @{ Principal=238.532d; Price=0.99393d; Coupon=0.01350d; Paid='2026-08-03' }
    @{ Principal=109.877d; Price=0.99845d; Coupon=0.03950d; Paid='2026-09-15' }
    @{ Principal=198.661d; Price=0.98992d; Coupon=0.05375d; Paid='2026-10-15' }
)
$paymentDay = [datetime]'2026-11-18'

# Only the earnings drivers, interpolation and input conventions are reused below.
$reviewJsonRequested = $Json
$driverFile = Join-Path $PSScriptRoot '04-refute-dcf.ps1'
$null = . $driverFile -Json

function Test-Amount([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt $reviewTolerance) {
        throw "$label expected $expected, calculated $actual"
    }
}

function Published-Cents([decimal]$amount) {
    [decimal]::Round($amount, 2, [MidpointRounding]::AwayFromZero)
}

function Review-Factor([decimal]$rate, [int]$n) {
    $annualFactor = 1d / (1d + $rate)
    $factor = 1d
    for ($monthEnd = 1; $monthEnd -le $n; $monthEnd++) { $factor *= $annualFactor }
    $factor
}

Test-Amount (Review-Factor 0.25d 2) 0.64d 'Known discount calculation'
Test-Amount (Published-Cents 19.505d) 19.51d 'Known cent calculation'
Test-Amount $reviewRate $r 'Treasury plus ERP'
Test-Amount $reviewShares $shares 'Diluted share basis'
Test-Amount $reviewLeverage $bookLeverage 'Debt divided by invested capital'
Test-Amount $reviewExcess $excess 'Gentiva excess asset'

$principalPaid = 0d
$cleanSettlement = 0d
$interestAtSettlement = 0d
foreach ($instrument in $reviewTender) {
    $lastCoupon = [datetime]$instrument.Paid
    $days30 = 360 * ($paymentDay.Year - $lastCoupon.Year) + 30 * ($paymentDay.Month - $lastCoupon.Month) + $paymentDay.Day - $lastCoupon.Day
    $principalPaid += $instrument.Principal
    $cleanSettlement += $instrument.Principal * $instrument.Price
    $interestAtSettlement += $instrument.Principal * $instrument.Coupon * ($days30 / 360d)
}
Test-Amount $cleanSettlement 1499.99392731d 'Clean tender cost'
Test-Amount $principalPaid 1566.482d 'Tendered principal'
Test-Amount $interestAtSettlement $accruedCoupon 'R1 coupon'

$estimatedQ4Revenue = $fourth.IMA + $fourth.Group + $fourth.PDP + $fourth.State + $fourth.Other +
    $fourth.Fees + $fourth.ExtPharmacy + $fourth.ExtPrimary + $fourth.ExtHome + $fourth.Investment
$comparisonRevenue = $revenue9M26 + (2d * $estimatedQ4Revenue + $revenueFY25 - $revenue9M25) / 3d
Test-Amount $comparisonRevenue $openingNovemberSales 'R2 date-matched revenue denominator'
Test-Amount ($revenueFY25 + $revenue9M26 - $revenue9M25) $baseline.Revenue 'September trailing revenue'
Test-Amount $reportedTrailingCommonIncome $baseline.CommonNI 'September trailing net income to common'

$openingCashBeforeCoupon = $book.Liquidity + 2d / 3d * (2700d - 5383d - $fourth.Capex - $fourth.OtherInvestment) -
    0.885d * $basicShares + $tender.Revolver - $cleanSettlement
$openingDebt = $book.Debt + $tender.Revolver - $principalPaid
$reviewOpeningBook = $augmentedBook.Clone()
$reviewOpeningBook.Liquidity = $openingCashBeforeCoupon - $interestAtSettlement
$reviewOpeningBook.CurrentLiabilities = $book.CurrentLiabilities - $interestAtSettlement
$reviewOpeningBook.Debt = $openingDebt
Test-Amount $reviewOpeningBook.Liquidity $afterTenderCoupon.Liquidity 'R1 adjusted operating liquidity'
Test-Amount $reviewOpeningBook.CurrentLiabilities $afterTenderCoupon.CurrentLiabilities 'R1 accrued liabilities'
Test-Amount $reviewOpeningBook.Debt $afterTenderCoupon.Debt 'R1 financing balance'

function Review-Operating($assumptions, $fiscal, $opening, [decimal]$discountRate, [decimal]$newReturnSpread,
    [decimal]$auditCash, [decimal]$financingShare, $fixedRatios, [decimal]$lagRevenue) {
    $liquid = [decimal]$opening.Liquidity
    $working = $liquid + $opening.CurrentAssets + $opening.Receivables - $opening.Claims - $opening.CurrentLiabilities
    $longCapital = $opening.LongAssets - $opening.LongLiabilities
    $commonBook = [decimal]$opening.CommonEquity
    $debtOpening = [decimal]$opening.Debt
    $lastFiscal = $annualSeed
    $explicit = 0d
    $discount = 1d
    $annualFactor = 1d / (1d + $discountRate)
    $maximumBalanceGap = 0d
    $growthRate = [decimal]$assumptions.G
    $rows = @(for ($year = 1; $year -le 10; $year++) {
        $yearEnd = $valuationDay.AddYears($year)
        $currentFiscal = $fiscal[$year - 1]
        $november = @{}
        foreach ($line in $flowsToRoll) {
            $november[$line] = $season[$line] * [decimal]$lastFiscal[$line] + (1d - $season[$line]) * [decimal]$currentFiscal[$line]
        }
        $insuranceSales = $november.IMA + $november.Group + $november.PDP + $november.State + $november.Other + $november.Fees
        $coreSales = $insuranceSales + $november.ExtPharmacy + $november.ExtPrimary + $november.ExtHome
        $portfolioIncome = $liquid * (Year-Value $operatingLiquidYield $year) / 100d
        $salesAll = $coreSales + $portfolioIncome
        $costs = $november.Benefits + $november.Admin + $november.InsDA + $november.CorporateCost
        $opIncome = $insuranceSales + $november.CenterEBIT + $portfolioIncome - $costs
        $capexNow = $november.Capex
        $cashDA = $november.DA
        $workingClose = $currentFiscal.Core * (Curve $assumptions 'WC' $year)
        if ($null -ne $fixedRatios -and $year -gt $assumptions.PreFade) {
            $frozen = $fixedRatios[$assumptions.PreFade - 1]
            $opIncome = $frozen.EBIT / $frozen.Revenue * $salesAll
            $capexNow = $frozen.Capex / $frozen.Core * $coreSales
            $cashDA = $frozen.DA / $frozen.Core * $coreSales
            $workingClose = $frozen.WC / $frozen.FiscalCore * $currentFiscal.Core
        }
        $costOfDebt = Curve $assumptions 'DebtRate' $year
        $interest = $costOfDebt * $debtOpening
        $pretax = $opIncome + $november.JV - $interest
        $normalizedEarnings = $pretax - $taxRate * [math]::Max(0d, $pretax) - $annualNci
        $workingChange = $workingClose - $working
        $otherInvestment = $november.OtherCapital
        $netInvestment = $capexNow + $workingChange + $otherInvestment - $cashDA
        $capacityAddition = 0d
        if ($year -ge 8) {
            if ($null -ne $fixedRatios) {
                $capacityAddition = $fixedRatios[$year - 1].Capacity
            } else {
                $targetInvestment = $opIncome * (1d - $taxRate) * $growthRate / ($reviewRate + $newReturnSpread)
                $capacityAddition = [math]::Max(0d, $targetInvestment - $netInvestment) * ($year - 7d) / 3d
            }
        }
        $netInvestment += $capacityAddition
        $netBorrowing = $financingShare * $netInvestment
        $settlementCash = 0d
        if ($year -eq $paymentPeriod) { $settlementCash = $auditCash }
        $ownerPayout = $normalizedEarnings - $settlementCash - $netInvestment + $netBorrowing
        $commonBook += $normalizedEarnings - $settlementCash - $ownerPayout
        $longCapital += $cashDA * -1d + $capexNow + $otherInvestment + $capacityAddition
        $working = $workingClose
        $capitalScale = $currentFiscal.Core / $seedCore
        $liquid = $workingClose + $currentFiscal.Benefits * $operatingDays / 365d +
            $book.CurrentLiabilities * $capitalScale - ($book.Receivables + $augmentedBook.CurrentAssets) * $capitalScale
        $debtOpening += $netBorrowing
        $balanceGap = $working + $longCapital - $commonBook - $debtOpening - $reported.Noncontrolling
        $maximumBalanceGap = [math]::Max($maximumBalanceGap, [math]::Abs($balanceGap))
        Test-Amount $balanceGap 0d "$($assumptions.Name) balance at $yearEnd"
        $discount *= $annualFactor
        $explicit += $ownerPayout * $discount
        [pscustomobject]@{
            Date=$yearEnd; Revenue=$salesAll; Core=$coreSales; FiscalCore=$currentFiscal.Core; EBIT=$opIncome
            Growth=$salesAll/$lagRevenue-1d; NI=$normalizedEarnings; Interest=$interest; JV=$november.JV
            Capex=$capexNow; DA=$cashDA; WC=$workingClose; WCInvestment=$workingChange
            Other=$otherInvestment+$capacityAddition; Capacity=$capacityAddition; OwnerCash=$ownerPayout
            Borrowed=$netBorrowing; CloseDebt=$debtOpening; BorrowRate=$costOfDebt; Discount=$discount
        }
        $lastFiscal = $currentFiscal
        $lagRevenue = $salesAll
    })
    $year10 = $rows[9]
    $year11Ebit = $year10.EBIT * (1d + $growthRate)
    $terminalPretax = ($year10.EBIT + $year10.JV) * (1d + $growthRate) - $year10.CloseDebt * $year10.BorrowRate
    $year11NI = $terminalPretax - $taxRate * [math]::Max(0d, $terminalPretax) - $annualNci * (1d + $growthRate)
    $year11Nopat = $year11Ebit * (1d - $taxRate)
    $year11Investment = $growthRate / ($discountRate + $newReturnSpread) * $year11Nopat
    $year11Owner = $year11NI - $year11Investment * (1d - $financingShare)
    $terminal = $year11Owner / ($discountRate - $growthRate)
    $terminalPV = $terminal * $discount
    $raw = ($explicit + $terminalPV + $reviewExcess) / $reviewShares
    [pscustomobject]@{
        Rows=$rows; PVOperating=$explicit; PVTerminal=$terminalPV; Terminal=$terminal; TerminalNI=$year11NI
        TerminalNOPAT=$year11Nopat; TerminalInvestment=$year11Investment; TerminalOwnerCash=$year11Owner
        Value=[math]::Max(0d,$raw); BalanceGap=$maximumBalanceGap
    }
}

function Review-Runoff($start) {
    $liquidAndReceivables = $start.Liquidity * $recovery.Liquid + $start.Receivables * $recovery.Receivables
    $workingAssets = $start.CurrentAssets * $recovery.OtherCurrent
    $companyAssets = $reported.PPE * $recovery.PPE + $reported.Goodwill * $recovery.Goodwill
    $continuingInvestments = ($reported.EquityMethod - $gentiva.BookTaxBasis) * $recovery.RemainingJV
    $remainingLong = ($reported.OtherLongAssets + $start.LongAssets - $book.LongAssets) * $recovery.OtherLong
    $grossRecoverable = $liquidAndReceivables + $workingAssets + $companyAssets + $continuingInvestments + $remainingLong + $reviewExcess
    $seniorPayouts = $start.Claims * $recovery.ClaimsMultiple + $start.CurrentLiabilities + $start.LongLiabilities +
        $start.Debt + $reported.Noncontrolling + $recovery.IncrementalAuditAndRunoffCosts
    $raw = ($grossRecoverable - $seniorPayouts) * (Review-Factor $reviewRate $recovery.Period) / $reviewShares
    [pscustomobject]@{ Raw=$raw; Value=[math]::Max(0d,$raw) }
}

function Read-OutcomeRows([string]$markdown) {
    $records = [ordered]@{}
    $pattern = '(?m)^\| ([A-E]) \| ([^|\r\n]+?) \| (\d+\.\d+) \| \$(\d+\.\d{2}) \|\s*$'
    foreach ($match in [regex]::Matches($markdown, $pattern)) {
        $groups = $match.Groups
        $records[$groups[1].Value] = [pscustomobject]@{
            Name=$groups[2].Value; Probability=[decimal]$groups[3].Value; Value=[decimal]$groups[4].Value
        }
    }
    if ($records.Count -ne 5) { throw 'Expected five named outcome table rows.' }
    $records
}

$refuteMarkdown = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compareMarkdown = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$fromRefute = Read-OutcomeRows $refuteMarkdown
$fromCompare = Read-OutcomeRows $compareMarkdown
$changeRegex = '(?m)^\| (R1|R3|C1) \| ([A-E]) \| ([\d.]+) [^\d|]+ ([\d.]+) \| \$([\d.]+) [^\d|]+ \$([\d.]+) \|'
$logRows = @{}
foreach ($match in [regex]::Matches(($refuteMarkdown + [Environment]::NewLine + $compareMarkdown), $changeRegex)) {
    $g = $match.Groups
    $logRows[($g[1].Value + $g[2].Value)] = @([decimal]$g[3].Value,[decimal]$g[4].Value,[decimal]$g[5].Value,[decimal]$g[6].Value)
}

function Test-LoggedChange([string]$finding, [string]$id, [decimal]$probability, [decimal]$before, [decimal]$after) {
    $logged = $logRows[$finding+$id]
    if ($null -eq $logged -or $logged[0] -ne $probability -or $logged[1] -ne $probability -or
        $logged[2] -ne (Published-Cents $before) -or $logged[3] -ne (Published-Cents $after)) {
        throw "Change log mismatch for $finding in outcome $id"
    }
}

$reviewEffects = [ordered]@{ R1=0d; R2=0d; R3=0d; C1=0d }
$verification = [ordered]@{}
$reviewChangeSchedules = [ordered]@{}
$preciseWeightedTotal = 0d
$publicWeightedTotal = 0d
$totalProbability = 0d
$reviewedMaximumBalanceGap = 0d
foreach ($caseID in $cases.Keys) {
    $drivers = $cases[$caseID]
    $probability = [decimal]$drivers.Probability
    $fiscalYears = @(Build-OperatingYears $drivers)
    $baseSpread = [decimal]$drivers.RSpread
    $revisedSpread = $baseSpread
    if ($caseID -eq 'B') { $revisedSpread -= $pharmacyAdjustment }
    $original = Review-Operating $drivers $fiscalYears $augmentedBook $reviewRate $baseSpread 0d $reviewLeverage $null $fy26Sales
    $coupon = Review-Operating $drivers $fiscalYears $reviewOpeningBook $reviewRate $baseSpread 0d $reviewLeverage $null $comparisonRevenue
    $refuted = Review-Operating $drivers $fiscalYears $reviewOpeningBook $reviewRate $revisedSpread 0d $reviewLeverage $null $comparisonRevenue
    $compared = Review-Operating $drivers $fiscalYears $reviewOpeningBook $reviewRate $revisedSpread $auditCashAtPayment $reviewLeverage $null $comparisonRevenue
    $reviewEffects.R1 += $probability * ($coupon.Value - $original.Value)
    $reviewEffects.R3 += $probability * ($refuted.Value - $coupon.Value)
    $reviewEffects.C1 += $probability * ($compared.Value - $refuted.Value)
    Test-LoggedChange 'R1' $caseID $probability $original.Value $coupon.Value
    if ($caseID -eq 'B') { Test-LoggedChange 'R3' $caseID $probability $coupon.Value $refuted.Value }
    Test-LoggedChange 'C1' $caseID $probability $refuted.Value $compared.Value
    Test-Amount (Published-Cents $refuted.Value) $fromRefute[$caseID].Value "$caseID Refute value"
    Test-Amount (Published-Cents $compared.Value) $fromCompare[$caseID].Value "$caseID Compare value"
    Test-Amount $refuted.PVOperating $corrected[$caseID].PVExplicit "$caseID Refute PV through P10"
    Test-Amount $refuted.Terminal $corrected[$caseID].TV "$caseID Refute terminal value"
    Test-Amount $refuted.TerminalInvestment $corrected[$caseID].TerminalInvest "$caseID R3 terminal investment"
    Test-Amount ($refuted.PVOperating - $compared.PVOperating) ($auditCashAtPayment * (Review-Factor $reviewRate $paymentPeriod)) "$caseID C1 audit cash"
    Test-Amount $compared.PVTerminal $refuted.PVTerminal "$caseID C1 terminal PV"
    Test-Amount $probability $fromRefute[$caseID].Probability "$caseID Refute probability"
    Test-Amount $probability $fromCompare[$caseID].Probability "$caseID Compare probability"
    $rateDown = Review-Operating $drivers $fiscalYears $reviewOpeningBook ($reviewRate - 0.01d) $revisedSpread $auditCashAtPayment $reviewLeverage $null $comparisonRevenue
    $rateUp = Review-Operating $drivers $fiscalYears $reviewOpeningBook ($reviewRate + 0.01d) $revisedSpread $auditCashAtPayment $reviewLeverage $null $comparisonRevenue
    $unleveredGrowth = Review-Operating $drivers $fiscalYears $reviewOpeningBook $reviewRate $revisedSpread $auditCashAtPayment 0d $null $comparisonRevenue
    $ratiosHeld = Review-Operating $drivers $fiscalYears $reviewOpeningBook $reviewRate $revisedSpread $auditCashAtPayment $reviewLeverage $refuted.Rows $comparisonRevenue
    $reviewChangeSchedules[$caseID] = @($rateDown.Value,$rateUp.Value,$unleveredGrowth.Value,$ratiosHeld.Value)
    $sensitivityPattern = '(?m)^\| ' + $caseID + ' \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \|'
    $sensitivityMatch = [regex]::Match($compareMarkdown, $sensitivityPattern)
    if (-not $sensitivityMatch.Success) { throw "Missing Compare sensitivities for $caseID" }
    foreach ($column in 0..3) {
        Test-Amount (Published-Cents $reviewChangeSchedules[$caseID][$column]) ([decimal]$sensitivityMatch.Groups[$column+1].Value) "$caseID sensitivity $column"
    }
    foreach ($i in 0..9) {
        $auditAdjustment = 0d
        if ($i + 1 -eq $paymentPeriod) { $auditAdjustment = $auditCashAtPayment }
        Test-Amount $refuted.Rows[$i].Revenue $corrected[$caseID].Rows[$i].Sales "$caseID P$($i+1) operating revenue"
        Test-Amount $refuted.Rows[$i].NI $corrected[$caseID].Rows[$i].NI "$caseID P$($i+1) common income"
        Test-Amount $compared.Rows[$i].OwnerCash ($corrected[$caseID].Rows[$i].OwnerCash - $auditAdjustment) "$caseID P$($i+1) owner cash"
    }
    $reviewedMaximumBalanceGap = [math]::Max($reviewedMaximumBalanceGap, $compared.BalanceGap)
    $verification[$caseID] = [ordered]@{
        RefutePublished=$fromRefute[$caseID].Value; RefuteRecomputed=$refuted.Value
        ComparePublished=$fromCompare[$caseID].Value; CompareRecomputed=$compared.Value
        P1Growth=$compared.Rows[0].Growth; TerminalInvestment=$compared.TerminalInvestment
        TerminalOwnerCash=$compared.TerminalOwnerCash; PVOperating=$compared.PVOperating; PVTerminal=$compared.PVTerminal
    }
    $totalProbability += $probability
    $preciseWeightedTotal += $probability * $compared.Value
    $publicWeightedTotal += $probability * $fromCompare[$caseID].Value
}

$originalRunoff = Review-Runoff $augmentedBook
$revisedRunoff = Review-Runoff $reviewOpeningBook
Test-Amount $originalRunoff.Raw $unadjusted.E.Raw 'Original runoff recovery'
Test-Amount $revisedRunoff.Raw $corrected.E.Raw 'R1 runoff recovery'
Test-Amount $revisedRunoff.Value $fromCompare.E.Value 'E Compare cutoff'
Test-Amount $revisedRunoff.Value $fromRefute.E.Value 'E Refute cutoff'
Test-Amount $recovery.Probability $fromCompare.E.Probability 'E Compare probability'
Test-Amount $recovery.Probability $fromRefute.E.Probability 'E Refute probability'
$verification.E = [ordered]@{ BeforeCoupon=$originalRunoff.Raw; AfterCoupon=$revisedRunoff.Raw; Value=$revisedRunoff.Value }
$totalProbability += $recovery.Probability
$preciseWeightedTotal += $recovery.Probability * $revisedRunoff.Value
$publicWeightedTotal += $recovery.Probability * $fromCompare.E.Value

if ([math]::Abs($totalProbability - 1d) -gt 0.000000001d) { throw 'Probability sum is out of tolerance.' }
foreach ($entry in $fromCompare.Values) {
    $increment = 0.05d
    if ($entry.Probability -lt 0.10d) { $increment = 0.01d }
    if ($entry.Probability -le 0d -or $entry.Probability -gt 1d -or $entry.Probability % $increment -ne 0d) {
        throw "Invalid probability for $($entry.Name)."
    }
}
$publishedTotalMatch = [regex]::Match($compareMarkdown, '(?m)^\| \*\*Total\*\* \| \*\*Probability-weighted value\*\* \| \*\*1\.00\*\* \| \*\*\$(\d+\.\d{2})\*\* \|')
if (-not $publishedTotalMatch.Success) { throw 'Cannot read the published Compare weighted total.' }
Test-Amount (Published-Cents $publicWeightedTotal) ([decimal]$publishedTotalMatch.Groups[1].Value) 'Printed weighted valuation'
Test-Amount (Published-Cents $preciseWeightedTotal) (Published-Cents $publicWeightedTotal) 'Weighted value rounding'
Test-Amount $reviewEffects.R1 (-0.002223683310738638d) 'R1 weighted effect'
Test-Amount $reviewEffects.R2 0d 'R2 valuation effect'
Test-Amount $reviewEffects.R3 (-1.287847645834525615d) 'R3 weighted effect'
Test-Amount $reviewEffects.C1 (-0.423655494764655678d) 'C1 weighted effect'

# Validate the exact literal proposed for the final response, including field names.
$reviewOutcomeJson = @'
[
  {"name": "Underwriting Repair", "probability": 0.55, "fair_value": 467.28},
  {"name": "Integrated Advantage", "probability": 0.20, "fair_value": 687.15},
  {"name": "Network Erosion", "probability": 0.15, "fair_value": 122.95},
  {"name": "Payment Reset", "probability": 0.08, "fair_value": 177.66},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$checkedOutcomes = ConvertFrom-Json -InputObject $reviewOutcomeJson
$fieldNames = @('name','probability','fair_value')
if ($checkedOutcomes.Count -ne $fromCompare.Count -or $reviewOutcomeJson -notmatch '^\s*\[') {
    throw 'Expected a bare JSON array with one item per outcome.'
}
$position = 0
foreach ($row in $fromCompare.Values) {
    $item = $checkedOutcomes[$position]
    if (($item.PSObject.Properties.Name -join ',') -cne ($fieldNames -join ',') -or
        $item.name -cne $row.Name -or ($item.probability -is [string]) -or ($item.fair_value -is [string]) -or
        [decimal]$item.probability -ne $row.Probability -or [decimal]$item.fair_value -ne $row.Value) {
        throw "JSON outcome at index $position does not match the table."
    }
    $position++
}

$reviewOutput = [ordered]@{
    TenderAccruedInterest=$interestAtSettlement; TenderAllIn=$cleanSettlement+$interestAtSettlement
    P1ComparisonRevenue=$comparisonRevenue; AuditCash=$auditCashAtPayment
    AuditPV=$auditCashAtPayment*(Review-Factor $reviewRate $paymentPeriod)
    MaximumBalanceGap=$reviewedMaximumBalanceGap; SignedWeightedEffects=$reviewEffects
    Verification=$verification; ProbabilitySum=$totalProbability
    PreciseWeightedValue=$preciseWeightedTotal; WeightedFromPrinted=$publicWeightedTotal
    WeightedFairValue=(Published-Cents $publicWeightedTotal); JsonVerified=$true
}
if ($reviewJsonRequested) { $reviewOutput | ConvertTo-Json -Depth 8 -Compress } else { $reviewOutput | ConvertTo-Json -Depth 8 }
