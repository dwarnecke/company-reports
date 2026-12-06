$ErrorActionPreference = 'Stop'

# USD billions, from the FY2025 10-K and September 2026 10-Q consolidated
# statements. Each row is FY2025, nine months 2025 and nine months 2026.
$reviewHistorical = [ordered]@{
    Sales = 716.924d, 503.538d, 584.069d
    EBIT = 79.975d, 54.998d, 79.389d
    NetIncome = 77.670d, 56.478d, 113.587d
    CFO = 139.514d, 85.055d, 113.841d
}
$reviewTreasury = 0.0493d
$reviewERP = 0.0441d
$reviewAdsGrowth = 0.18d
$reviewFY24Overlap = 3.318d
$reviewFY24InvestmentTax = 2.133d
$reviewFY25InvestmentTax = 13.149d
$reviewMSFTCash = 76.843d
# Amazon September 2025 Form 10-Q, balance sheet, Notes 2-5 and market risks.
$reviewSeptember25Equity = 369.631d
$reviewSeptember25Debt = 50.742d + 3.997d + 0.220d + 11.765d + 0.281d + 7.2d
$reviewSeptember25Liquid = 94.197d
$reviewSeptember25TTMSales = 691.330d
$reviewSeptember25Portfolio = 46.9d
$reviewSeptember25Overlap = 3.220d
$reviewSeptember25InvestmentTax = (14.8d + 23.7d - 5.3d - 1.3d) * 0.24d
$reviewCulture = [System.Globalization.CultureInfo]::InvariantCulture

function Assert-Review([decimal]$actual, [decimal]$expected, [string]$subject,
    [decimal]$tolerance = 0.0000001d) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) {
        throw "$subject expected $expected, got $actual"
    }
}

function Review-Cents([decimal]$amount) {
    [decimal]::Round($amount, 2, [System.MidpointRounding]::AwayFromZero)
}

function Review-Discount([int]$year, [decimal]$rate) {
    $factor = 1d
    $annual = 1d / (1d + $rate)
    for ($index = 0; $index -lt $year; $index++) { $factor *= $annual }
    $factor
}

Assert-Review (121d * (Review-Discount 2 0.10d)) 100d 'Known discount'
Assert-Review (120d - 10d + 8d) 118d 'Known December splice'

$reviewModelFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$reviewText = (Get-Content -Raw -LiteralPath $reviewModelFile) -split '(?m)^\$present=\[ordered\]@\{\}', 2
if ($reviewText.Count -ne 2) { throw 'Original forecast source could not be isolated.' }
$reviewOriginalEngine = $reviewText[0]

# Rebuild from the original Model drivers and forecast functions. The amended
# engines enforce the known corrections on that branch of the model, without
# reading either subsequent stage's schedules as forecast inputs.
$reviewAdsEngine = $reviewOriginalEngine.Replace('$categoryScale =', @'
$targetQ4Ads = ($fy25Category[3] - $nine25Category[3]) * (1d + $reviewAdsGrowth)
$nonAdsBeforeScale = (Sum-Decimal $q4Categories) - $q4Categories[3]
$q4Categories[3] = $nonAdsBeforeScale * $targetQ4Ads / ($q4NA + $q4Intl - $targetQ4Ads)
$categoryScale =
'@.TrimEnd())
if ($reviewAdsEngine -eq $reviewOriginalEngine) { throw 'The advertising rebuild was not applied.' }

$reviewFinalEngine = $reviewAdsEngine
$reviewDecember = @(
    @{
        Old = '$keepNA = 1d-$q4NA/$fy26NA*(1d-$decemberStores)'
        New = '$keepNA = ($naRevenue - ($naRevenue * $q4NA / $fy26NA) * $decemberStores) / $naRevenue'
    }
    @{
        Old = '$keepIntl = 1d-$q4Intl/$fy26Intl*(1d-$decemberStores)'
        New = '$keepIntl = ($intlRevenue - ($intlRevenue * $q4Intl / $fy26Intl) * $decemberStores) / $intlRevenue'
    }
    @{
        Old = '$keepAWS = 1d-$q4AWS/$fy26AWS*(1d-$decemberAWS)'
        New = '$keepAWS = ($awsRevenue - ($awsRevenue * $q4AWS / $fy26AWS) * $decemberAWS) / $awsRevenue'
    }
)
foreach ($repair in $reviewDecember) {
    if (-not $reviewFinalEngine.Contains($repair.Old)) { throw 'A calendar input expression was missing.' }
    $reviewFinalEngine = $reviewFinalEngine.Replace($repair.Old, $repair.New)
}

function Get-ReviewValue([string]$id, $forecast, [decimal]$rate, [bool]$noNewDebt) {
    $case = $scenarios[$id]
    $openingDebt = $historyDebt
    $explicitPV = 0d
    foreach ($row in $forecast.Rows) {
        $i = [int]$row.Year
        $discountFactor = Review-Discount $i $rate
        $pbt = $row.EBIT - $openingDebt * (Get-Rate $case BorrowRate $i)
        $normalizedNI = $pbt * (1d - (Get-Rate $case TaxRate $i)) - $row.NonrecurringPayment
        $capital = $row.Capex - $row.DA + $row.WCInvestment + $row.OtherInvestment
        $borrowing = $L * $capital
        if ($noNewDebt -or ($id -eq 'W5' -and $i -in 2..4)) { $borrowing = 0d }
        $owner = $normalizedNI - $capital + $borrowing
        Assert-Review $row.NetIncomeToCommon $normalizedNI "$id P$i net income"
        Assert-Review $row.NetInvestment $capital "$id P$i reinvestment"
        Assert-Review $row.OwnerCF $owner "$id P$i owner cash flow"
        Assert-Review $row.DiscountFactor $discountFactor "$id P$i PV factor"
        Assert-Review $row.Debt ($openingDebt + $borrowing) "$id P$i borrowing"
        Assert-Review $row.OperatingAssets ($row.OperatingLiabilities + $row.Debt + $row.OperatingEquity) "$id P$i balance sheet"
        Assert-Review $row.Revenue ($row.NorthAmerica + $row.International + $row.AWS) "$id P$i segment sales"
        if ($row.Ends -ne $valuationDate.AddYears($i).ToString('yyyy-MM-dd')) { throw "$id P$i end date" }
        $explicitPV += $owner * $discountFactor
        $openingDebt = $row.Debt
    }
    $last = $forecast.Rows[-1]
    $afterTax = 1d - (Get-Rate $case TaxRate 10)
    $nopat = $last.Revenue * (1d + $case.Growth) * $last.Margin * $afterTax
    $invest = $case.Growth / $case.Return * $nopat
    $net = $nopat - $openingDebt * (Get-Rate $case BorrowRate 10) * $afterTax
    $tail = $net - $invest
    if (-not $noNewDebt) { $tail += $L * $invest }
    $terminalPV = $tail / ($rate - $case.Growth) * (Review-Discount 10 $rate)
    $strategic = $antBase * $case.Anthropic + $openAIBase * $case.OpenAI + $otherInvestments
    $taxableAnt = [math]::Max(0d, $antBase * $case.Anthropic - $anthropicBasis)
    $taxableOpenAI = [math]::Max(0d, $openAIBase * $case.OpenAI - $openAIBasis)
    $strategic -= ($taxableAnt + $taxableOpenAI) * $disposalTax
    $excess = $cashExcess + $strategic
    $facility = $anthropicFacility[$id][1] * (Review-Discount 4 $rate) -
        $anthropicFacility[$id][0] * (Review-Discount 2 $rate)
    $rawValue = ($explicitPV + $terminalPV + $excess + $facility) / $shares
    $value = [math]::Max(0d, $rawValue)
    Assert-Review $explicitPV $forecast.PV "$id explicit PV"
    Assert-Review $terminalPV $forecast.TerminalPV "$id terminal PV"
    Assert-Review $invest $forecast.Period11Net "$id P11 g/R times NOPAT"
    Assert-Review $value $forecast.Value "$id independent price"
    [pscustomobject]@{
        Value = $value; Unfloored = $rawValue; P1Rev = $forecast.Rows[0].Revenue
        P1Owner = $forecast.Rows[0].OwnerCF; P11NOPAT = $nopat; P11Investment = $invest
        P11Owner = $tail; ExplicitPV = $explicitPV; TerminalPV = $terminalPV; Excess = $excess
        FacilityPV = $facility; Strategic = $strategic
    }
}

function Get-ReviewRecovery($stress, [decimal]$strategic, [decimal]$rate) {
    $row = $stress.Rows[2]
    $estate = $row.OperatingCash + $distressedPPE * $row.PPE +
        $distressedReceivablesInventory * ($row.AR + $row.Inventory) +
        $distressedOther * ($row.OtherOperatingAssets - $historyGoodwill) + $distressedStrategic * $strategic
    $claims = $row.Debt + $row.TradePayables + $row.EquipmentPayables +
        $leaseClaimFraction * $row.OperatingLeases + $row.OtherOperatingLiab + $row.AdditionalOperatingDTL + $winddownCost
    $raw = ($estate - $claims) * (Review-Discount 3 $rate) / $shares
    [pscustomobject]@{ Value = [math]::Max(0d, $raw); Unfloored = $raw; Estate = $estate; Claims = $claims }
}

function Read-ReviewTable([string]$text) {
    $pattern = '(?m)^\| (W[1-6]) \| ([^|]+?) \| \*{0,2}(0\.\d+)\*{0,2} \| \*{0,2}\$([\d,.]+)\*{0,2} \|\s*$'
    $table = @{}
    foreach ($match in [regex]::Matches($text, $pattern)) {
        $id = $match.Groups[1].Value
        if ($table.ContainsKey($id)) { throw "Duplicate outcome $id" }
        $table[$id] = [pscustomobject]@{
            ID = $id; Name = $match.Groups[2].Value.Trim()
            Probability = [decimal]$match.Groups[3].Value; Value = [decimal]$match.Groups[4].Value
        }
    }
    if ($table.Count -ne 6) { throw "Expected six printed outcomes, got $($table.Count)." }
    $table
}

function Test-ReviewChangeLog([string]$text, [string]$finding, $before, $after, $odds) {
    foreach ($id in $odds.Keys) {
        if ((Review-Cents $before[$id].Value) -eq (Review-Cents $after[$id].Value)) { continue }
        $pattern = '(?m)^\| {0} \| {1} \| (0\.\d+) \u2192 (0\.\d+) \| \$([\d.]+) \u2192 \$([\d.]+) \|' -f $finding,$id
        $change = [regex]::Match($text, $pattern)
        if (-not $change.Success) { throw "Missing $finding change log for $id" }
        Assert-Review ([decimal]$change.Groups[1].Value) $odds[$id] "$finding $id before probability" 0d
        Assert-Review ([decimal]$change.Groups[2].Value) $odds[$id] "$finding $id after probability" 0d
        Assert-Review ([decimal]$change.Groups[3].Value) (Review-Cents $before[$id].Value) "$finding $id before fair value" 0d
        Assert-Review ([decimal]$change.Groups[4].Value) (Review-Cents $after[$id].Value) "$finding $id after fair value" 0d
    }
}

$reviewRate = $reviewTreasury + $reviewERP
$reviewStages = [ordered]@{ Model = $reviewOriginalEngine; Refute = $reviewAdsEngine; Compare = $reviewFinalEngine }
$reviewOut = [ordered]@{}
$reviewForecasts = [ordered]@{}
foreach ($reviewStage in $reviewStages.Keys) {
    . ([scriptblock]::Create($reviewStages[$reviewStage]))
    if ($reviewStage -ne 'Model') { $holdBeforeFade = 5 }
    $reviewOut[$reviewStage] = [ordered]@{}
    $reviewForecasts[$reviewStage] = [ordered]@{}
    Assert-Review $r $reviewRate 'Annual discount rate' 0d
    foreach ($reviewID in $scenarios.Keys) {
        $f = Get-DCF $reviewID $scenarios[$reviewID] $reviewRate $false $false
        $reviewForecasts[$reviewStage][$reviewID] = $f
        $reviewOut[$reviewStage][$reviewID] = Get-ReviewValue $reviewID $f $reviewRate $false
    }
    $reviewOut[$reviewStage]['W6'] = Get-ReviewRecovery $reviewForecasts[$reviewStage].W5 $reviewOut[$reviewStage].W5.Strategic $reviewRate
    $actualAds = $q4NAcategories[3] + $q4IntlCategories[3]
    "$reviewStage Q4 ads $actualAds, growth $($actualAds / ($fy25Category[3] - $nine25Category[3]) - 1d)"
}

foreach ($key in $reviewHistorical.Keys) {
    $inputs = $reviewHistorical[$key]
    $trailing = $inputs[0] - $inputs[1] + $inputs[2]
    "$key TTM $trailing"
}
Assert-Review ($reviewHistorical.Sales[0] - $reviewHistorical.Sales[1] + $reviewHistorical.Sales[2]) $ttmRevenue 'TTM revenue'
Assert-Review ($reviewHistorical.EBIT[0] - $reviewHistorical.EBIT[1] + $reviewHistorical.EBIT[2]) $ttmEbit 'TTM EBIT'
Assert-Review $historyDebt 204.553d 'Financing claims'
Assert-Review $investedCapital 494.0672d 'September invested capital'
Assert-Review $shares (10.813138306d + 10.929d - 10.797d) 'Diluted shares'
"September financing share $L, Q4 sales $q4Revenue, Q4 EBIT $q4Ebit, Q4 cash capex $q4CashCapex, Oct-Nov cash change $octNovCashMove"

$reviewCapital24 = 285.970d + (52.623d + 5.017d + 0.151d + 10.602d + 7.412d) -
    (101.202d - 637.959d * $minimumCashRatio + 22.1d - $reviewFY24Overlap - $reviewFY24InvestmentTax)
$reviewCapital25 = 411.065d + (65.648d + 2.748d + 0.455d + 12.286d + 8.158d) -
    (123.029d - 716.924d * $minimumCashRatio + 69.1d - 3.687d - $reviewFY25InvestmentTax)
$reviewSep25Capital = $reviewSeptember25Equity + $reviewSeptember25Debt -
    ($reviewSeptember25Liquid - $minimumCashRatio * $reviewSeptember25TTMSales + $reviewSeptember25Portfolio -
        $reviewSeptember25Overlap - $reviewSeptember25InvestmentTax)
$reviewMSStart = 343.479d + 40.152d + 2.999d + 46.172d - 94.565d - 15.405d
$reviewMSEnd = 442.387d + 31.067d + 9.227d + 66.594d - $reviewMSFTCash - 36.348d
"R2 FY24 capital $reviewCapital24 FY25 capital $reviewCapital25 FY25 ROIC $(79.975d * 0.78d / (($reviewCapital24 + $reviewCapital25) / 2d)) matched Sep25 capital $reviewSep25Capital TTM ROIC $($ttmEbit * 0.78d / (($reviewSep25Capital + $investedCapital) / 2d))"
"R3 Microsoft FY26 capital $reviewMSEnd ROIC $(155.237d * 0.79d / (($reviewMSStart + $reviewMSEnd) / 2d))"

$reviewRefuteText = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '../04-refute.md')
$reviewCompareText = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '../05-compare.md')
$reviewWeighText = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '../02-weigh.md')
$reviewOdds = [ordered]@{}
foreach ($reviewID in $scenarios.Keys) { $reviewOdds[$reviewID] = $scenarios[$reviewID].Probability }
$reviewOdds['W6'] = $w6Probability
Test-ReviewChangeLog $reviewRefuteText 'R1' $reviewOut.Model $reviewOut.Refute $reviewOdds
Test-ReviewChangeLog $reviewCompareText 'C1' $reviewOut.Refute $reviewOut.Compare $reviewOdds

$reviewWeighted = [ordered]@{}
foreach ($reviewStage in $reviewStages.Keys) {
    $weighted = 0d
    foreach ($reviewID in $reviewOdds.Keys) { $weighted += $reviewOdds[$reviewID] * $reviewOut[$reviewStage][$reviewID].Value }
    $reviewWeighted[$reviewStage] = $weighted
    "$reviewStage weighted $weighted, W6 raw $($reviewOut[$reviewStage].W6.Unfloored), estate $($reviewOut[$reviewStage].W6.Estate), claims $($reviewOut[$reviewStage].W6.Claims)"
}
"Effect R1 $($reviewWeighted.Refute - $reviewWeighted.Model), C1 $($reviewWeighted.Compare - $reviewWeighted.Refute)"

$reviewTables = [ordered]@{ Refute = Read-ReviewTable $reviewRefuteText; Compare = Read-ReviewTable $reviewCompareText }
$reviewFields = 'Revenue','NorthAmerica','International','AWS','EBIT','Interest','Tax','CashTax','NetIncomeToCommon','DA','Capex','WCInvestment','OtherInvestment','NetInvestment','NetBorrowing','OwnerCF','DiscountFactor','DiscountedOwnerCF','NOPAT','PPE','OperatingAssets','OperatingLiabilities','Debt','OperatingEquity','Ads'
$reviewFieldsChecked = 0
foreach ($reviewStage in $reviewTables.Keys) {
    $number = if ($reviewStage -eq 'Refute') { '04-refute' } else { '05-compare' }
    foreach ($reviewID in $reviewOdds.Keys) {
        $printed = $reviewTables[$reviewStage][$reviewID]
        Assert-Review $printed.Value (Review-Cents $reviewOut[$reviewStage][$reviewID].Value) "$reviewStage printed $reviewID" 0d
        Assert-Review $printed.Probability $reviewOdds[$reviewID] "$reviewStage probability $reviewID" 0d
        if ($reviewID -eq 'W6') { continue }
        $rows = Import-Csv (Join-Path $PSScriptRoot "$number-$reviewID-schedule.csv")
        if ($rows.Count -ne 10) { throw "$reviewStage $reviewID annual cash-flow count" }
        for ($i = 0; $i -lt $rows.Count; $i++) {
            $actual = $reviewForecasts[$reviewStage][$reviewID].Rows[$i]
            if ($rows[$i].Ends -ne $actual.Ends) { throw "$reviewStage $reviewID wrong printed dates." }
            foreach ($field in $reviewFields) {
                Assert-Review ([decimal]$rows[$i].$field) $actual.$field "$reviewStage $reviewID P$($i + 1) $field"
                $reviewFieldsChecked++
            }
        }
    }
}
"Annual fields verified against prior schedules: $reviewFieldsChecked"

# Verify the four sensitivities at both corrected vintages from the original
# model branch with each stage's input amendments and the audited P5 freeze.
foreach ($reviewStage in $reviewTables.Keys) {
    . ([scriptblock]::Create($reviewStages[$reviewStage]))
    $holdBeforeFade = 5
    $file = if ($reviewStage -eq 'Refute') { '04-refute-valuations.csv' } else { '05-compare-valuations.csv' }
    $saved = Import-Csv (Join-Path $PSScriptRoot $file)
    foreach ($record in $saved) {
        $id = $record.ID
        $case = $scenarios[$id]
        $low = Get-DCF $id $case ($r - 0.01d) $false $false
        $high = Get-DCF $id $case ($r + 0.01d) $false $false
        $noDebt = Get-DCF $id $case $r $true $false
        $freeze = Get-DCF $id $case $r $false $true
        if ($reviewStage -eq 'Refute') {
            Assert-Review $low.Value ([decimal]$record.RMinus100) "$reviewStage $id -100 bp"
            Assert-Review $high.Value ([decimal]$record.RPlus100) "$reviewStage $id +100 bp"
            Assert-Review $freeze.Value ([decimal]$record.FrozenP5) "$reviewStage $id P5 freeze"
        } else {
            Assert-Review $low.Value ([decimal]$record.RateMinus) "$reviewStage $id -100 bp"
            Assert-Review $high.Value ([decimal]$record.RatePlus) "$reviewStage $id +100 bp"
            Assert-Review $freeze.Value ([decimal]$record.FreezeP5) "$reviewStage $id P5 freeze"
        }
        Assert-Review $noDebt.Value ([decimal]$record.NoNewDebt) "$reviewStage $id no borrowing"
        if ($id -eq 'W5') {
            Assert-Review (Get-ReviewRecovery $low $reviewOut[$reviewStage].W5.Strategic ($r - 0.01d)).Value 0d "$reviewStage W6 -100 bp"
            Assert-Review (Get-ReviewRecovery $high $reviewOut[$reviewStage].W5.Strategic ($r + 0.01d)).Value 0d "$reviewStage W6 +100 bp"
            Assert-Review (Get-ReviewRecovery $noDebt $reviewOut[$reviewStage].W5.Strategic $r).Value 0d "$reviewStage W6 no borrowing"
            Assert-Review (Get-ReviewRecovery $freeze $reviewOut[$reviewStage].W5.Strategic $r).Value 0d "$reviewStage W6 P5 freeze"
        }
    }
}

$reviewPrintedTotal = 0d
$reviewProbabilityTotal = 0d
$reviewRows = foreach ($id in $reviewOdds.Keys) {
    $row = $reviewTables.Compare[$id]
    $p = $row.Probability
    if ($p -le 0d -or ($p -ge 0.10d -and $p % 0.05d -ne 0d) -or $p % 0.01d -ne 0d) {
        throw "$id invalid probability step $p"
    }
    $reviewPrintedTotal += $p * $row.Value
    $reviewProbabilityTotal += $p
    if ($id -ne 'W6' -and $row.Name -cne $scenarios[$id].Name) { throw "$id incorrect name" }
    $weighPattern = '(?m)^\| {0} \| {1} \| [^|]+ \| \*\*{2}\*\* \|' -f $id,
        ([regex]::Escape($row.Name)), ([regex]::Escape($p.ToString('0.00', $reviewCulture)))
    if (-not [regex]::IsMatch($reviewWeighText, $weighPattern)) { throw "$id differs from Weigh." }
    $row
}
Assert-Review $reviewProbabilityTotal 1d 'Printed probability sum' 0.000000001d
Assert-Review (Review-Cents $reviewPrintedTotal) (Review-Cents $reviewWeighted.Compare) 'Weighted value to the cent' 0d
"Printed weighted value $reviewPrintedTotal, probability $reviewProbabilityTotal"

$reviewEntries = foreach ($row in $reviewRows) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,
        $row.Probability.ToString('0.00', $reviewCulture), $row.Value.ToString('0.00', $reviewCulture)
}
$reviewJson = "[`n$($reviewEntries -join ",`n")`n]"
$reviewParsed = $reviewJson | ConvertFrom-Json
if ($reviewParsed.Count -ne $reviewRows.Count) { throw 'JSON count mismatch.' }
for ($i = 0; $i -lt $reviewParsed.Count; $i++) {
    $entry = $reviewParsed[$i]
    $tableRow = $reviewRows[$i]
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $entry.name -cne $tableRow.Name) {
        throw 'JSON fields or name mismatch.'
    }
    Assert-Review ([decimal]$entry.probability) $tableRow.Probability 'JSON probability' 0d
    Assert-Review ([decimal]$entry.fair_value) $tableRow.Value 'JSON value' 0d
}

foreach ($id in $reviewOdds.Keys) {
    $b = $reviewOut.Refute[$id]
    $c = $reviewOut.Compare[$id]
    [pscustomobject]@{
        ID = $id; Model = $reviewOut.Model[$id].Value; Refute = $b.Value; Compare = $c.Value
        P1Revenue = $c.P1Rev; P1Owner = $c.P1Owner; P11NOPAT = $c.P11NOPAT; P11Investment = $c.P11Investment
        P11Owner = $c.P11Owner; ExplicitPV = $c.ExplicitPV; TerminalPV = $c.TerminalPV; Excess = $c.Excess; FacilityPV = $c.FacilityPV
    } | Format-List
}
$reviewJson
