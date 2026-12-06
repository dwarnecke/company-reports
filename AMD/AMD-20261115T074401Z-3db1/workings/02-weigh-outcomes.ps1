# AMD weigh-stage calculations. Currency amounts are USD millions unless noted.
# Inputs are filing or company-announcement facts except the outcome probabilities
# and owner-cash margin ranges, which are labeled judgments in the report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]::Round(($numerator / $denominator) * [decimal]100, 2)
}

# Required small known arithmetic test.
$arithmeticTest = [decimal]2 + [decimal]3
if ($arithmeticTest -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Research-stage TTM baseline.
$ttmRevenue = [decimal]45436
$ttmNetIncome = [decimal]7619
$ttmDandA = [decimal]3046
$ttmCapex = [decimal]2075
$ttmWorkingCapitalInvestment = [decimal]4164
$ttmNetBorrowing = [decimal]3851
$ttmLongTermInvestmentPurchases = [decimal]1152
$ttmCashAcquisitions = [decimal]173

$ownerCashBeforeOtherReinvestment = $ttmNetIncome + $ttmDandA - $ttmCapex -
    $ttmWorkingCapitalInvestment + $ttmNetBorrowing
$ownerCashAfterOtherReinvestment = $ownerCashBeforeOtherReinvestment -
    $ttmLongTermInvestmentPurchases - $ttmCashAcquisitions
$ownerCashExcludingNetBorrowing = $ownerCashAfterOtherReinvestment - $ttmNetBorrowing
$ownerCashBeforeOtherExcludingNetBorrowing = $ownerCashBeforeOtherReinvestment - $ttmNetBorrowing

# Current guidance and management's 2027 marker.
$nineMonth2026Revenue = [decimal]35166
$q4GuidanceMidpoint = [decimal]17000
$fy2026GuidanceMidpoint = $nineMonth2026Revenue + $q4GuidanceMidpoint
$management2027GrowthFloor = [decimal]0.80
$implied2027RevenueFloor = $fy2026GuidanceMidpoint * ([decimal]1 + $management2027GrowthFloor)
$implied2027DataCenterFloor = $implied2027RevenueFloor * [decimal]0.80

# Scale and financing facts.
$dilutedShareProxy = [decimal]1665.087251
$maximumWarrantShares = [decimal]320
$liquidAssets = [decimal]15776
$minimumOperatingLiquidity = [decimal]9000
$unconditionalPurchaseCommitments = [decimal]48761
$nearTermPurchaseCommitments = [decimal]33400
$cloudCapacityCommitments = [decimal]6175
$uncommencedDataCenterLeases = [decimal]13300
$maximumGuarantees = [decimal]8500
$conditionalEquityCommitments = [decimal]5100
$octoberPublicEquityInvestment = [decimal]1000
$q3Revenue = [decimal]13377
$q3CompanyFreeCashFlow = [decimal]554
$q3DataCenterRevenue = [decimal]8546
$q3DataCenterOperatingIncome = [decimal]2908

# Subjective unconditional outcome probabilities; deliberately chosen from the
# evidence and checked rather than mechanically rescaled.
$probabilities = [ordered]@{
    O1 = [decimal]0.30 # Open platform
    O2 = [decimal]0.43 # Co-designed supplier
    O3 = [decimal]0.17 # Subsidized scale
    O4 = [decimal]0.08 # Platform displacement
    O5 = [decimal]0.02 # Funding rupture
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum, not 1." }

# Judgmental mature owner-cash margin ranges. These use the required bridge:
# normalized common net income + D&A - capex - WC investment - other identified
# reinvestment + net borrowing. O5 has no going-concern mature margin.
$ownerCashMargins = [ordered]@{
    O1 = @([decimal]0.15, [decimal]0.20)
    O2 = @([decimal]0.09, [decimal]0.14)
    O3 = @([decimal]0.00, [decimal]0.06)
    O4 = @([decimal]0.02, [decimal]0.07)
}

# Repeated decimal multiplication for the analyst-day 35% CAGR illustration.
$threeYearFactor = [decimal]1
1..3 | ForEach-Object { $threeYearFactor *= [decimal]1.35 }
$fiveYearFactor = $threeYearFactor
4..5 | ForEach-Object { $fiveYearFactor *= [decimal]1.35 }
$fy2025Revenue = [decimal]34639

Write-Output "Decimal arithmetic test: 2 + 3 = $arithmeticTest"
Write-Output ''
Write-Output 'Current owner-cash reference (USD millions; reported, not normalized)'
Write-Output "Owner cash before other reinvestment, including net borrowing = $ownerCashBeforeOtherReinvestment"
Write-Output "Owner cash after identified other reinvestment, including net borrowing = $ownerCashAfterOtherReinvestment ($(Pct $ownerCashAfterOtherReinvestment $ttmRevenue)%)"
Write-Output "Owner cash before other reinvestment, excluding net borrowing = $ownerCashBeforeOtherExcludingNetBorrowing ($(Pct $ownerCashBeforeOtherExcludingNetBorrowing $ttmRevenue)%)"
Write-Output "Owner cash after identified other reinvestment, excluding net borrowing = $ownerCashExcludingNetBorrowing ($(Pct $ownerCashExcludingNetBorrowing $ttmRevenue)%)"
Write-Output ''
Write-Output 'Guidance reference'
Write-Output "FY2026 revenue midpoint = 9M revenue $nineMonth2026Revenue + Q4 midpoint $q4GuidanceMidpoint = $fy2026GuidanceMidpoint"
Write-Output "2027 revenue implied by greater-than-80% marker = greater than $implied2027RevenueFloor"
Write-Output "2027 Data Center revenue implied by greater-than-80% mix = greater than $implied2027DataCenterFloor"
Write-Output "FY2025 revenue compounded at 35% for 3 years = $([decimal]::Round($fy2025Revenue * $threeYearFactor, 2))"
Write-Output "FY2025 revenue compounded at 35% for 5 years = $([decimal]::Round($fy2025Revenue * $fiveYearFactor, 2))"
Write-Output ''
Write-Output 'Scale, cash-conversion and financing reference'
Write-Output "Q3 Data Center operating margin = $(Pct $q3DataCenterOperatingIncome $q3DataCenterRevenue)%"
Write-Output "Q3 company-reported free-cash-flow margin (not owner cash) = $(Pct $q3CompanyFreeCashFlow $q3Revenue)%"
Write-Output "Maximum customer warrants / diluted-share proxy = $(Pct $maximumWarrantShares $dilutedShareProxy)%"
Write-Output "Purchase commitments / TTM revenue = $(Pct $unconditionalPurchaseCommitments $ttmRevenue)%"
Write-Output "Liquid assets / near-term purchase commitments = $(Pct $liquidAssets $nearTermPurchaseCommitments)%"
Write-Output "Excess liquidity judgment / near-term purchase commitments = $(Pct ($liquidAssets - $minimumOperatingLiquidity) $nearTermPurchaseCommitments)%"
Write-Output "Separate disclosed exposures: cloud=$cloudCapacityCommitments; uncommenced leases=$uncommencedDataCenterLeases; guarantees=$maximumGuarantees; conditional equity=$conditionalEquityCommitments; October public equity investment=$octoberPublicEquityInvestment"
Write-Output ''
Write-Output 'Outcome probabilities and mature owner-cash margin judgments'
foreach ($id in $probabilities.Keys) {
    if ($ownerCashMargins.Contains($id)) {
        $range = $ownerCashMargins[$id]
        Write-Output "$id probability=$($probabilities[$id]); owner-cash margin=$(Pct $range[0] 1)% to $(Pct $range[1] 1)%"
    } else {
        Write-Output "$id probability=$($probabilities[$id]); owner-cash margin=not meaningful under restructuring"
    }
}
Write-Output "Probability sum=$probabilitySum"
