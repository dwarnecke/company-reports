$ErrorActionPreference = 'Stop'

# Review inputs from 02-weigh.md, 03-model.md, 04-refute.md and 05-compare.md.
$reviewOutcomes = @(
    [pscustomobject]@{ ID='A'; Name='Broad Brand Recovery'; Probability=[decimal]0.35; FairValue=[decimal]38.24 }
    [pscustomobject]@{ ID='B'; Name='Performance-Led Portfolio'; Probability=[decimal]0.45; FairValue=[decimal]22.15 }
    [pscustomobject]@{ ID='C'; Name='Shelf Space Erosion'; Probability=[decimal]0.15; FairValue=[decimal]10.09 }
    [pscustomobject]@{ ID='D'; Name='Financial Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0.00 }
)
$reviewStresses = @{
    A = @([decimal]45.21, [decimal]33.17, [decimal]35.69, [decimal]38.86)
    B = @([decimal]25.51, [decimal]19.65, [decimal]20.79, [decimal]21.64)
    C = @([decimal]11.05, [decimal]9.34, [decimal]9.77, [decimal]9.06)
}
$reviewDate = [datetime]'2026-11-30'
$reviewRate = [decimal]0.0934
$reviewPublishedWeighted = [decimal]24.87
$reviewProbabilityTolerance = [decimal]0.000000001
$reviewScheduleTolerance = [decimal]0.000001
$reviewInvariant = [System.Globalization.CultureInfo]::InvariantCulture

function Round-ReviewCents([decimal]$amount) {
    [decimal]::Round($amount, 2, [System.MidpointRounding]::AwayFromZero)
}

function Assert-ReviewNear([decimal]$actual, [decimal]$target, [decimal]$tolerance, [string]$label) {
    if ([math]::Abs($actual - $target) -gt $tolerance) {
        throw "$label failed: actual $actual, expected $target."
    }
}

if ([decimal]0.25 * [decimal]4.02 -ne [decimal]1.005 -or (Round-ReviewCents 1.005) -ne [decimal]1.01) {
    throw 'Decimal arithmetic or cent-rounding control failed.'
}

# The independent refute engine reads literal drivers only, then reruns the
# operating balance sheets, year-end owner flows and terminal calculations.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$reviewUnrounded = $weighted
$reviewIndependentRate = $r
$reviewOriginalGross = $cashPlusInvestments + $q2AfterTaxCfo - $q2CashCapex - $bondRepayment - $dividendLiability
$reviewOriginalExcess = $reviewOriginalGross - $reserve
Assert-ReviewNear $annualized.Revenue 45891 0 'Trailing revenue'
Assert-ReviewNear $annualized.EBIT 3758 0 'Trailing operating income'
Assert-ReviewNear $annualized.NetIncome 3093 0 'Trailing net income'
Assert-ReviewNear $reviewIndependentRate $reviewRate 0 'Independent discount rate'
Assert-ReviewNear $reviewOriginalGross 7040 0 'Original gross cash'
Assert-ReviewNear $cutoffCashGross 7045 0 'Corrected gross cash'
Assert-ReviewNear $remainingDistributionLiability 5 0 'Residual dividend payable'
Assert-ReviewNear $cutoffExcessNet 5040 0 'Corrected net excess assets'
Assert-ReviewNear (($cutoffExcessNet - $reviewOriginalExcess) / $shareCount) 0 0 'R1 equity effect per share'
Assert-ReviewNear $reviewUnrounded $expected $reviewProbabilityTolerance 'R1 and R2 combined weighted effect'

# Cross-check the independent reconstruction against the corrected model.
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') | Out-Null
if ($valuationDate -ne $reviewDate) { throw 'Valuation date changed.' }
Assert-ReviewNear $shareCount $shares 0 'Diluted shares'
Assert-ReviewNear $r $reviewIndependentRate 0 'Model discount rate'
Assert-ReviewNear $excess $cutoffExcessNet 0 'Model net excess assets'
Assert-ReviewNear $openCashSecurities $cutoffCashGross 0 'Model gross cash'
Assert-ReviewNear $remainingPriorDividendPayable $remainingDistributionLiability 0 'Model unpaid distribution'
Assert-ReviewNear $cutoffQ2Revenue $nov27Total $reviewScheduleTolerance 'Cutoff quarter sales'
Assert-ReviewNear $openingDebt $initialDebt 0 'Cutoff debt'
Assert-ReviewNear $dUnfloored $distressedUnfloored $reviewProbabilityTolerance 'Restructuring value before floor'
Assert-ReviewNear $weighted $reviewUnrounded $reviewProbabilityTolerance 'Unrounded weighted value'

$reviewP = [decimal]0
$reviewPrintedWeighted = [decimal]0
$reviewIDs = @{}
$reviewPriorTables = foreach ($reviewDocument in @('03-model.md', '04-refute.md', '05-compare.md')) {
    $reviewPath = Join-Path (Split-Path -Parent $PSScriptRoot) $reviewDocument
    $reviewText = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
    $reviewTable = [regex]::Matches($reviewText, '(?m)^\| ([A-D]) \| ([^|]+?) \| (\d\.\d{2}) \| \$(\d+\.\d{2}) \|')
    if ($reviewTable.Count -ne $reviewOutcomes.Count) { throw "Incomplete outcome table in $reviewDocument." }
    @{ Document = $reviewDocument; Rows = $reviewTable }
}
foreach ($reviewRow in $reviewOutcomes) {
    $reviewID = $reviewRow.ID
    if ([string]::IsNullOrWhiteSpace($reviewID) -or [string]::IsNullOrWhiteSpace($reviewRow.Name) -or
        $reviewIDs.ContainsKey($reviewID) -or $reviewRow.FairValue -lt 0) {
        throw 'Missing or invalid outcome field.'
    }
    $reviewIDs[$reviewID] = $true
    $reviewStep = [decimal]0.05
    if ($reviewRow.Probability -lt [decimal]0.10) { $reviewStep = [decimal]0.01 }
    if ($reviewRow.Probability -lt 0 -or $reviewRow.Probability -gt 1 -or $reviewRow.Probability % $reviewStep -ne 0) {
        throw "Invalid probability step for $reviewID."
    }
    Assert-ReviewNear $weight[$reviewID] $reviewRow.Probability 0 "$reviewID carried-forward probability"
    foreach ($reviewPriorTable in $reviewPriorTables) {
        $reviewMatches = @($reviewPriorTable.Rows | Where-Object { $_.Groups[1].Value -ceq $reviewID })
        if ($reviewMatches.Count -ne 1 -or $reviewMatches[0].Groups[2].Value -cne $reviewRow.Name) {
            throw "$reviewID outcome name differs in $($reviewPriorTable.Document)."
        }
        Assert-ReviewNear ([decimal]$reviewMatches[0].Groups[3].Value) $reviewRow.Probability 0 "$reviewID prior printed probability"
        Assert-ReviewNear ([decimal]$reviewMatches[0].Groups[4].Value) $reviewRow.FairValue 0 "$reviewID prior printed value"
    }
    $reviewP += $reviewRow.Probability
    $reviewPrintedWeighted += $reviewRow.Probability * $reviewRow.FairValue

    if ($reviewID -eq 'D') {
        Assert-ReviewNear $distressedValue $reviewRow.FairValue 0 'D displayed value'
        Assert-ReviewNear $distress.P $reviewRow.Probability 0 'D model probability'
        continue
    }

    $reviewAuditCase = $tables[$reviewID]
    $reviewModelCase = $base[$reviewID]
    if ($reviewModelCase.Name -cne $reviewRow.Name) { throw "$reviewID model outcome name differs." }
    Assert-ReviewNear $reviewModelCase.P $reviewRow.Probability 0 "$reviewID model probability"
    Assert-ReviewNear $reviewModelCase.PerShare $reviewAuditCase.Value $reviewProbabilityTolerance "$reviewID unrounded value"
    Assert-ReviewNear (Round-ReviewCents $reviewAuditCase.Value) $reviewRow.FairValue 0 "$reviewID displayed value"
    Assert-ReviewNear $reviewModelCase.Net11 $reviewAuditCase.NetInvest11 $reviewScheduleTolerance "$reviewID terminal investment"
    Assert-ReviewNear $reviewModelCase.Owner11 $reviewAuditCase.Owner11 $reviewScheduleTolerance "$reviewID terminal owner flow"
    Assert-ReviewNear $reviewModelCase.TVPV $reviewAuditCase.TerminalPV $reviewScheduleTolerance "$reviewID discounted terminal value"
    Assert-ReviewNear $reviewModelCase.PVCash $reviewAuditCase.PvOwner $reviewScheduleTolerance "$reviewID discounted explicit cash flow"
    $reviewDiscounted = [decimal]0
    for ($reviewYear = 1; $reviewYear -le 10; $reviewYear++) {
        $reviewAuditYear = $reviewAuditCase.Periods[$reviewYear - 1]
        $reviewModelYear = $reviewModelCase.Rows[$reviewYear - 1]
        if ($reviewModelYear.Ending -cne $reviewDate.AddYears($reviewYear).ToString('yyyy-MM-dd')) {
            throw "$reviewID period $reviewYear end date differs."
        }
        Assert-ReviewNear $reviewModelYear.Revenue $reviewAuditYear.Sales $reviewScheduleTolerance "$reviewID year $reviewYear revenue"
        Assert-ReviewNear $reviewModelYear.OwnerCF $reviewAuditYear.Owner $reviewScheduleTolerance "$reviewID year $reviewYear owner flow"
        Assert-ReviewNear ($reviewAuditYear.Capital - $reviewAuditYear.Debt - $reviewAuditYear.Equity) 0 $reviewScheduleTolerance "$reviewID year $reviewYear balance"
        $reviewDiscounted += $reviewAuditYear.Owner / (Discount $reviewRate $reviewYear)
    }
    Assert-ReviewNear $reviewDiscounted $reviewAuditCase.PvOwner $reviewScheduleTolerance "$reviewID year-end discounting"
    $reviewStress = $stresses | Where-Object ID -eq $reviewID
    $reviewActualStress = @($reviewStress.Low, $reviewStress.High, $reviewStress.NoNewDebt, $reviewStress.Freeze)
    for ($reviewTest = 0; $reviewTest -lt $reviewActualStress.Count; $reviewTest++) {
        Assert-ReviewNear (Round-ReviewCents $reviewActualStress[$reviewTest]) $reviewStresses[$reviewID][$reviewTest] 0 "$reviewID sensitivity $reviewTest"
    }
}
Assert-ReviewNear $reviewP 1 $reviewProbabilityTolerance 'Printed probability sum'
Assert-ReviewNear (Round-ReviewCents $reviewPrintedWeighted) $reviewPublishedWeighted 0 'Weighted value from displayed outcomes'

$reviewJsonRows = foreach ($reviewRow in $reviewOutcomes) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json -InputObject $reviewRow.Name -Compress),
        $reviewRow.Probability.ToString('0.00', $reviewInvariant),
        $reviewRow.FairValue.ToString('0.00', $reviewInvariant)
}
$reviewJson = "[`n" + ($reviewJsonRows -join ",`n") + "`n]"
$reviewParsed = ConvertFrom-Json -InputObject $reviewJson
if ($reviewJson -notmatch '^\[[\s\S]*\]$' -or $reviewParsed -isnot [array] -or
    $reviewParsed.Count -ne $reviewOutcomes.Count) { throw 'JSON array shape differs.' }
for ($reviewIndex = 0; $reviewIndex -lt $reviewParsed.Count; $reviewIndex++) {
    $reviewObject = $reviewParsed[$reviewIndex]
    $reviewRow = $reviewOutcomes[$reviewIndex]
    if (($reviewObject.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $reviewObject.name -isnot [string] -or $reviewObject.name -cne $reviewRow.Name -or
        $reviewObject.probability -is [string] -or [decimal]$reviewObject.probability -ne $reviewRow.Probability -or
        $reviewObject.fair_value -is [string] -or [decimal]$reviewObject.fair_value -ne $reviewRow.FairValue) {
        throw "JSON differs from outcome table at index $reviewIndex."
    }
}

foreach ($reviewRow in $reviewOutcomes) {
    $reviewRecomputed = $distressedValue
    if ($reviewRow.ID -ne 'D') { $reviewRecomputed = $tables[$reviewRow.ID].Value }
    '{0}: recorded {1}, independently recomputed {2}' -f $reviewRow.ID, $reviewRow.FairValue, $reviewRecomputed
}
"Probability sum: $reviewP"
"Unrounded model-weighted value: $reviewUnrounded"
"Exact weighted value from printed amounts: $reviewPrintedWeighted"
"Reported weighted value: $(Round-ReviewCents $reviewPrintedWeighted)"
$reviewJson
