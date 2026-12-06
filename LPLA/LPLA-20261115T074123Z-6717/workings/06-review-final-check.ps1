# LPL Financial Holdings Inc. (LPLA) review-stage final recomputation.
# Units are USD millions except per-share amounts, percentages, dates and shares.

$ErrorActionPreference = 'Stop'

# Known-value decimal test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Load the recorded source inputs and outcome drivers, but independently rebuild
# each schedule below rather than accepting the refute-stage formulas.
. '.\04-refute-recompute.ps1' | Out-Null

function Review-Pct([decimal]$x) { $x / [decimal]100 }
function Review-Round2([decimal]$x) {
    [decimal]::Round($x, 2, [System.MidpointRounding]::AwayFromZero)
}
function Review-Discount([int]$period, [decimal]$rate) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    [decimal]1 / $factor
}
function Assert-Near([string]$label, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    $difference = $actual - $expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $tolerance) {
        throw "$label failed: actual=$actual expected=$expected difference=$difference tolerance=$tolerance"
    }
}

# Source/timing inputs behind the refute-stage correction:
# - 9/30/2026 reported client assets: $2,564,600m, including Commonwealth assets.
# - 9/30/2026 Commonwealth assets: approximately $340,000m, stated at 100% retention.
# - Expected Commonwealth retention at the 11/14/2026 conversion: approximately 83%.
# - Recorded 46-day stub factor: 1 + (4.5% NNA + 3.0% market) * 46/365.
$reviewStubFactor = [decimal]1 + ($stubNna + $stubMarket) * $stubDays / $stubYear
$reviewCommonwealthLossSep30 = $commonwealthAssetsSep30 * ([decimal]1 - $commonwealthExpectedRetention)
$reviewCommonwealthLossAtConversion = $reviewCommonwealthLossSep30 * $reviewStubFactor

# Refute subtracted the 9/30 loss after rolling all assets to valuation. Correct
# timing rolls the Commonwealth loss through the same stub before the 11/14 conversion.
$reviewOpeningAssets = $modeledOpeningAssets - $reviewCommonwealthLossAtConversion

Assert-Near 'Stub factor' $reviewStubFactor ([decimal]'1.0094520547945205479452054795') ([decimal]'0.0000000000000000000000000001')
Assert-Near 'Refute opening assets' $correctedOpeningAssets ([decimal]'2531040.7397260273972602739727') ([decimal]'0.0000000000000000000000000001')
Assert-Near 'Review opening assets' $reviewOpeningAssets ([decimal]'2530494.4109589041095890410960') ([decimal]'0.0000000000000000000000000001')

function Review-GoingConcern($scenario, [decimal]$openingAssets) {
    $assets = $openingAssets
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $pvExplicit = [decimal]0
    $maxBalanceError = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $growth = Review-Pct ([decimal]$scenario.Nna[$i] + [decimal]$scenario.Market[$i])
        $gpMargin = Review-Pct ([decimal]$scenario.GpMargin[$i])
        $ebitMargin = Review-Pct ([decimal]$scenario.EbitMargin[$i])
        $interestRate = Review-Pct ([decimal]$scenario.Interest[$i])
        $taxRate = Review-Pct ([decimal]$scenario.Tax[$i])

        $endAssets = $assets * ([decimal]1 + $growth)
        $averageAssets = ($assets + $endAssets) / [decimal]2
        $grossProfit = $averageAssets * [decimal]$scenario.Yield[$i] / [decimal]10000
        $revenue = $grossProfit / $gpMargin
        $ebit = $grossProfit * $ebitMargin
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax

        $danda = $grossProfit * (Review-Pct ([decimal]$scenario.DandA[$i]))
        $capex = $grossProfit * (Review-Pct ([decimal]$scenario.Capex[$i]))
        $workingCapital = $grossProfit * (Review-Pct ([decimal]$scenario.Wc[$i]))
        $loanCash = $grossProfit * (Review-Pct ([decimal]$scenario.LoanCash[$i]))
        $loanAmort = $grossProfit * (Review-Pct ([decimal]$scenario.LoanAmort[$i]))
        $other = $grossProfit * (Review-Pct ([decimal]$scenario.Other[$i]))
        $netInvestment = $capex - $danda + $workingCapital + $loanCash - $loanAmort + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $danda - $capex - $workingCapital - $loanCash + $loanAmort - $other + $netBorrowing

        $endDebt = $debt + $netBorrowing
        $endInvestedCapital = $investedCapital + $netInvestment
        $balanceError = ($endInvestedCapital - $endDebt) - (($investedCapital - $debt) + $netIncome - $ownerCash)
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $discountFactor = Review-Discount ($i + 1) $r
        $pvCash = $ownerCash * $discountFactor
        $pvExplicit = $pvExplicit + $pvCash
        $rows += [pscustomobject][ordered]@{
            Period = $i + 1
            End = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Assets = $endAssets
            Revenue = $revenue
            GP = $grossProfit
            EBIT = $ebit
            Interest = $interest
            NI = $netIncome
            DandA = $danda
            Capex = $capex
            WC = $workingCapital
            LoanCash = $loanCash
            LoanAmort = $loanAmort
            Other = $other
            NetInvestment = $netInvestment
            Borrowing = $netBorrowing
            OwnerCash = $ownerCash
            PV = $pvCash
            Debt = $endDebt
            IC = $endInvestedCapital
        }

        $assets = $endAssets
        $debt = $endDebt
        $investedCapital = $endInvestedCapital
    }

    $last = $rows[-1]
    $terminalTaxRate = Review-Pct ([decimal]$scenario.Tax[9])
    $terminalInterestRate = Review-Pct ([decimal]$scenario.Interest[9])
    $terminalGpMargin = Review-Pct ([decimal]$scenario.GpMargin[9])
    $terminalEbitMargin = Review-Pct ([decimal]$scenario.EbitMargin[9])
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalGp = $terminalRevenue * $terminalGpMargin
    $terminalEbit = $terminalGp * $terminalEbitMargin
    $terminalInterest = $last.Debt * $terminalInterestRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $terminalTaxRate } else { [decimal]0 }
    $terminalNi = $terminalPretax - $terminalTax
    $terminalDanda = $terminalGp * ($last.DandA / $last.GP)
    $terminalCapex = $terminalGp * ($last.Capex / $last.GP)
    $terminalWc = $terminalGp * ($last.WC / $last.GP)
    $terminalLoanCash = $terminalGp * ($last.LoanCash / $last.GP)
    $terminalLoanAmort = $terminalGp * ($last.LoanAmort / $last.GP)
    $terminalNetInvestment = $last.IC * $g
    $terminalOther = $terminalNetInvestment - ($terminalCapex - $terminalDanda + $terminalWc + $terminalLoanCash - $terminalLoanAmort)
    $terminalBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNi + $terminalDanda - $terminalCapex - $terminalWc - $terminalLoanCash + $terminalLoanAmort - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $g)
    $pvTerminal = $terminalValue * (Review-Discount 10 $r)
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets

    [pscustomobject][ordered]@{
        Rows = $rows
        PVExplicit = $pvExplicit
        TerminalRevenue = $terminalRevenue
        TerminalGP = $terminalGp
        TerminalEBIT = $terminalEbit
        TerminalNI = $terminalNi
        TerminalDandA = $terminalDanda
        TerminalCapex = $terminalCapex
        TerminalWC = $terminalWc
        TerminalLoanCash = $terminalLoanCash
        TerminalLoanAmort = $terminalLoanAmort
        TerminalOther = $terminalOther
        TerminalNetInvestment = $terminalNetInvestment
        TerminalBorrowing = $terminalBorrowing
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShare = $equityValue / $shares
        MaxBalanceError = $maxBalanceError
    }
}

function Review-FundingBreak([decimal]$openingAssets) {
    $assets = $openingAssets
    $debt = $openingDebt
    $pvExplicit = [decimal]0
    $rows = @()
    $nna = A '-12,-20'; $market = A '-10,-10'; $yield = A '20,16'; $gpMargin = A '28,25'
    $ebitMargin = A '5,-10'; $interestRate = A '8,12'; $dandaRatio = A '17.6,14'
    $capexRatio = A '8,4'; $wcRatio = A '-3,-5'; $loanCashRatio = A '2,0'
    $loanAmortRatio = A '8,10'; $otherRatio = A '20,25'

    for ($i = 0; $i -lt 2; $i++) {
        $growth = Review-Pct ($nna[$i] + $market[$i])
        $endAssets = $assets * ([decimal]1 + $growth)
        $gp = (($assets + $endAssets) / [decimal]2) * $yield[$i] / [decimal]10000
        $revenue = $gp / (Review-Pct $gpMargin[$i])
        $ebit = $gp * (Review-Pct $ebitMargin[$i])
        $interest = $debt * (Review-Pct $interestRate[$i])
        $ni = $ebit - $interest
        $danda = $gp * (Review-Pct $dandaRatio[$i])
        $capex = $gp * (Review-Pct $capexRatio[$i])
        $wc = $gp * (Review-Pct $wcRatio[$i])
        $loanCash = $gp * (Review-Pct $loanCashRatio[$i])
        $loanAmort = $gp * (Review-Pct $loanAmortRatio[$i])
        $other = $gp * (Review-Pct $otherRatio[$i])
        $netInvestment = $capex - $danda + $wc + $loanCash - $loanAmort + $other
        $ownerCash = $ni + $danda - $capex - $wc - $loanCash + $loanAmort - $other
        $pvCash = $ownerCash * (Review-Discount ($i + 1) $r)
        $pvExplicit = $pvExplicit + $pvCash
        $rows += [pscustomobject][ordered]@{
            Period = $i + 1
            End = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Assets = $endAssets
            Revenue = $revenue
            GP = $gp
            EBIT = $ebit
            Interest = $interest
            NI = $ni
            DandA = $danda
            Capex = $capex
            WC = $wc
            LoanCash = $loanCash
            LoanAmort = $loanAmort
            Other = $other
            NetInvestment = $netInvestment
            Borrowing = [decimal]0
            OwnerCash = $ownerCash
            PV = $pvCash
        }
        $assets = $endAssets
    }

    $unflooredEquity = $pvExplicit + $excessAssets
    [pscustomobject][ordered]@{
        Rows = $rows
        PVExplicit = $pvExplicit
        UnflooredEquity = $unflooredEquity
        UnflooredPerShare = $unflooredEquity / $shares
        PerShare = if ($unflooredEquity -gt 0) { $unflooredEquity / $shares } else { [decimal]0 }
    }
}

$reportedAfter = [ordered]@{
    O1 = [decimal]'528.07'
    O2 = [decimal]'376.29'
    O3 = [decimal]'287.12'
    O4 = [decimal]'132.64'
    O5 = [decimal]'0.00'
}
$reportedBefore = [ordered]@{
    O1 = [decimal]'541.47'
    O2 = [decimal]'386.25'
    O3 = [decimal]'295.18'
    O4 = [decimal]'137.24'
    O5 = [decimal]'0.00'
}

$reviewResults = @()
$weightedExact = [decimal]0
$weightedReportedAfter = [decimal]0
$weightedBefore = [decimal]0

foreach ($scenario in $scenarios) {
    $review = Review-GoingConcern $scenario $reviewOpeningAssets
    $refute = Review-GoingConcern $scenario $correctedOpeningAssets
    $original = Review-GoingConcern $scenario $modeledOpeningAssets

    Assert-Near "$($scenario.ID) refute value" (Review-Round2 $refute.PerShare) $reportedAfter[$scenario.ID] ([decimal]'0.0000001')
    Assert-Near "$($scenario.ID) original value" (Review-Round2 $original.PerShare) $reportedBefore[$scenario.ID] ([decimal]'0.0000001')
    if ($review.MaxBalanceError -gt [decimal]'0.0000001') { throw "$($scenario.ID) balance sheet failed." }

    $reviewResults += [pscustomobject][ordered]@{
        ID = $scenario.ID
        Name = $scenario.Name
        Probability = $scenario.Prob
        Before = $refute.PerShare
        After = $review.PerShare
        ReviewEffect = $review.PerShare - $refute.PerShare
        TotalEffect = $review.PerShare - $original.PerShare
        Schedule = $review
    }
    $weightedExact = $weightedExact + $scenario.Prob * $review.PerShare
    $weightedReportedAfter = $weightedReportedAfter + $scenario.Prob * $refute.PerShare
    $weightedBefore = $weightedBefore + $scenario.Prob * $original.PerShare
}

$o5Original = Review-FundingBreak $modeledOpeningAssets
$o5Refute = Review-FundingBreak $correctedOpeningAssets
$o5Review = Review-FundingBreak $reviewOpeningAssets
if ($o5Original.PerShare -ne 0 -or $o5Refute.PerShare -ne 0 -or $o5Review.PerShare -ne 0) { throw 'O5 equity floor failed.' }
$reviewResults += [pscustomobject][ordered]@{
    ID = 'O5'
    Name = 'Funding break'
    Probability = [decimal]'0.02'
    Before = $o5Refute.PerShare
    After = $o5Review.PerShare
    ReviewEffect = $o5Review.PerShare - $o5Refute.PerShare
    TotalEffect = $o5Review.PerShare - $o5Original.PerShare
    Schedule = $o5Review
}

$probabilitySum = ($reviewResults | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
Assert-Near 'Probability sum' $probabilitySum ([decimal]1) ([decimal]'0.000000001')
Assert-Near 'Refute weighted value' (Review-Round2 $weightedReportedAfter) ([decimal]'368.52') ([decimal]'0.0000001')
Assert-Near 'Original weighted value' (Review-Round2 $weightedBefore) ([decimal]'378.31') ([decimal]'0.0000001')
Assert-Near 'Review weighted value' (Review-Round2 $weightedExact) ([decimal]'368.42') ([decimal]'0.0000001')

# Verify that weighting the final table's rounded per-share values also gives $368.42.
$weightedRoundedTable = [decimal]0
foreach ($item in $reviewResults) {
    $weightedRoundedTable = $weightedRoundedTable + $item.Probability * (Review-Round2 $item.After)
}
Assert-Near 'Rounded-table weighted value' (Review-Round2 $weightedRoundedTable) ([decimal]'368.42') ([decimal]'0.0000001')

# Build and parse the exact final JSON form. It is intentionally a bare array with
# exactly name, probability and fair_value in each object.
$json = @'
[
  {"name": "Scaled flywheel", "probability": 0.24, "fair_value": 527.94},
  {"name": "Competitive balance", "probability": 0.45, "fair_value": 376.19},
  {"name": "Recruiting treadmill", "probability": 0.22, "fair_value": 287.04},
  {"name": "Service fracture", "probability": 0.07, "fair_value": 132.60},
  {"name": "Funding break", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw "JSON count is $($parsed.Count), expected 5." }
$requiredProperties = @('fair_value', 'name', 'probability')
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $actualProperties = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($actualProperties -join ',') -ne ($requiredProperties -join ',')) { throw "JSON fields failed at index $i." }
    $expected = $reviewResults[$i]
    if ($parsed[$i].name -ne $expected.Name) { throw "JSON name failed at index $i." }
    Assert-Near "JSON probability $i" ([decimal]$parsed[$i].probability) $expected.Probability ([decimal]'0.000000001')
    Assert-Near "JSON fair value $i" ([decimal]$parsed[$i].fair_value) (Review-Round2 $expected.After) ([decimal]'0.0000001')
}

"Known decimal test: 2 + 3 = $known"
"Stub factor=$reviewStubFactor"
"Refute Commonwealth loss=$reviewCommonwealthLossSep30; review-timed loss=$reviewCommonwealthLossAtConversion"
"Refute opening assets=$correctedOpeningAssets; review opening assets=$reviewOpeningAssets; correction=$($reviewOpeningAssets-$correctedOpeningAssets)"
"OUTCOME CHECK"
foreach ($item in $reviewResults) {
    "$($item.ID): prior-stage=$([decimal]::Round($item.Before,6)); review=$([decimal]::Round($item.After,6)); review-effect=$([decimal]::Round($item.ReviewEffect,6)); final-cent=$(Review-Round2 $item.After)"
}
"Weighted prior-stage=$([decimal]::Round($weightedReportedAfter,6)); review=$([decimal]::Round($weightedExact,6)); review-effect=$([decimal]::Round(($weightedExact-$weightedReportedAfter),6)); rounded-table=$([decimal]::Round($weightedRoundedTable,6))"
"O5 unfloored prior-stage=$([decimal]::Round($o5Refute.UnflooredPerShare,6)); review=$([decimal]::Round($o5Review.UnflooredPerShare,6))"
"SCHEDULES"
foreach ($item in $reviewResults) {
    "[$($item.ID)]"
    foreach ($row in $item.Schedule.Rows) {
        "$($row.Period)|$($row.End)|$(Review-Round2 $row.Assets)|$(Review-Round2 $row.Revenue)|$(Review-Round2 $row.GP)|$(Review-Round2 $row.EBIT)|$(Review-Round2 $row.Interest)|$(Review-Round2 $row.NI)|$(Review-Round2 $row.DandA)|$(Review-Round2 $row.Capex)|$(Review-Round2 $row.WC)|$(Review-Round2 $row.LoanCash)|$(Review-Round2 $row.LoanAmort)|$(Review-Round2 $row.Other)|$(Review-Round2 $row.NetInvestment)|$(Review-Round2 $row.Borrowing)|$(Review-Round2 $row.OwnerCash)|$(Review-Round2 $row.PV)"
    }
    if ($item.ID -ne 'O5') {
        $s = $item.Schedule
        "TERMINAL|PVExplicit=$(Review-Round2 $s.PVExplicit)|Revenue=$(Review-Round2 $s.TerminalRevenue)|GP=$(Review-Round2 $s.TerminalGP)|EBIT=$(Review-Round2 $s.TerminalEBIT)|NI=$(Review-Round2 $s.TerminalNI)|D&A=$(Review-Round2 $s.TerminalDandA)|Capex=$(Review-Round2 $s.TerminalCapex)|WC=$(Review-Round2 $s.TerminalWC)|LoanCash=$(Review-Round2 $s.TerminalLoanCash)|LoanAmort=$(Review-Round2 $s.TerminalLoanAmort)|Other=$(Review-Round2 $s.TerminalOther)|NetInv=$(Review-Round2 $s.TerminalNetInvestment)|Borrow=$(Review-Round2 $s.TerminalBorrowing)|OwnerCash=$(Review-Round2 $s.TerminalOwnerCash)|TV=$(Review-Round2 $s.TerminalValue)|PVTV=$(Review-Round2 $s.PVTerminal)|Equity=$(Review-Round2 $s.EquityValue)|PerShare=$(Review-Round2 $s.PerShare)|BalanceError=$($s.MaxBalanceError)"
    } else {
        "FLOOR|PVExplicit=$(Review-Round2 $item.Schedule.PVExplicit)|Excess=$(Review-Round2 $excessAssets)|UnflooredEquity=$(Review-Round2 $item.Schedule.UnflooredEquity)|UnflooredPerShare=$(Review-Round2 $item.Schedule.UnflooredPerShare)|ReportedPerShare=$(Review-Round2 $item.Schedule.PerShare)"
    }
}
"JSON CHECK: parsed=$($parsed.Count); fields exact; values match final table."
$json
